import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/experience.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/services/auth_state.dart';
import 'package:myportofolio_mobile/widgets/auth_guard.dart';
import 'package:provider/provider.dart';

class ExperienceFormPage extends StatefulWidget {
  final Experience? initialExperience;
  const ExperienceFormPage({super.key, this.initialExperience});
  bool get isEditing => initialExperience != null;

  @override
  State<ExperienceFormPage> createState() => _ExperienceFormPageState();
}

class _ExperienceFormPageState extends State<ExperienceFormPage> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _roleController;
  late final TextEditingController _organizationController;
  late final TextEditingController _dateDisplayController;
  late final TextEditingController _documentationUrlController;
  late final TextEditingController _descriptionController;

  late String _category;
  late bool _isOngoing;
  bool _isSubmitting = false;

  static const List<String> _categories = [
    'organization',
    'committee',
    'teaching-assistant',
    'volunteer',
  ];

  @override
  void initState() {
    super.initState();
    final exp = widget.initialExperience;
    _roleController = TextEditingController(text: exp?.role ?? '');
    _organizationController = TextEditingController(
      text: exp?.organization ?? '',
    );
    _dateDisplayController = TextEditingController(
      text: exp?.dateDisplay ?? '',
    );
    _documentationUrlController = TextEditingController(
      text: exp?.documentationUrl ?? '',
    );
    _descriptionController = TextEditingController(
      text: exp?.description ?? '',
    );

    _category = _categories.contains(exp?.category)
        ? exp!.category
        : 'organization';
    _isOngoing = exp?.isOngoing ?? true;
  }

  @override
  void dispose() {
    _roleController.dispose();
    _organizationController.dispose();
    _dateDisplayController.dispose();
    _documentationUrlController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final messenger = ScaffoldMessenger.of(context);
    final apiClient = context.read<ApiClient>();
    final authState = context.read<AuthState>();

    final allowed = await ensureLoggedIn(context);
    if (!allowed || !mounted) return;

    final token = authState.token;
    if (token == null || token.isEmpty) {
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(content: Text('Authentication token not found.')),
        );
      return;
    }

    setState(() {
      _isSubmitting = true;
    });

    final role = _roleController.text.trim();
    final organization = _organizationController.text.trim();
    final dateDisplay = _dateDisplayController.text.trim();
    final documentationUrl = _documentationUrlController.text.trim();
    final description = _descriptionController.text.trim();

    final payload = Experience(
      id: widget.initialExperience?.id,
      role: role,
      organization: organization,
      category: _category,
      dateDisplay: dateDisplay.isEmpty ? null : dateDisplay,
      documentationUrl: documentationUrl.isEmpty ? null : documentationUrl,
      isOngoing: _isOngoing,
      description: description,
    );

    try {
      final saved = widget.isEditing
          ? await apiClient.updateExperience(payload, token: token)
          : await apiClient.createExperience(payload, token: token);
      if (!mounted) return;

      await showDialog<void>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text(
            widget.isEditing ? 'Experience updated!' : 'Experience added!',
          ),
          content: Text('${saved.role} at ${saved.organization} saved.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('OK'),
            ),
          ],
        ),
      );

      if (!mounted) return;
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(
              widget.isEditing
                  ? 'Experience "${saved.role}" updated!'
                  : 'Experience "${saved.role}" added!',
            ),
          ),
        );
      Navigator.pop(context, saved);
    } on ApiException catch (e) {
      if (!mounted) return;
      if (e.statusCode == 401) {
        await authState.logout();
        if (!mounted) return;
        messenger
          ..hideCurrentSnackBar()
          ..showSnackBar(
            const SnackBar(
              content: Text('Session expired (401). Please log in again.'),
            ),
          );
        await ensureLoggedIn(context);
      } else {
        messenger
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(
                widget.isEditing
                    ? 'Failed to update experience (${e.statusCode}): ${e.message}'
                    : 'Failed to create experience (${e.statusCode}): ${e.message}',
              ),
            ),
          );
      }
    } catch (e) {
      if (!mounted) return;
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text('Unexpected error: $e')));
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isEditing ? 'Edit Experience' : 'Add Experience'),
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              TextFormField(
                controller: _roleController,
                decoration: const InputDecoration(
                  labelText: 'Role *',
                  border: OutlineInputBorder(),
                ),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? 'Role cannot be empty!'
                    : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _organizationController,
                decoration: const InputDecoration(
                  labelText: 'Organization *',
                  border: OutlineInputBorder(),
                ),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? 'Organization cannot be empty!'
                    : null,
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: _category,
                decoration: const InputDecoration(
                  labelText: 'Category',
                  border: OutlineInputBorder(),
                ),
                items: _categories
                    .map(
                      (c) => DropdownMenuItem<String>(value: c, child: Text(c)),
                    )
                    .toList(),
                onChanged: (val) {
                  if (val != null) setState(() => _category = val);
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _dateDisplayController,
                decoration: const InputDecoration(
                  labelText: 'Date Display (e.g. May 2026 - Present)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _documentationUrlController,
                decoration: const InputDecoration(
                  labelText: 'Documentation URL (Optional)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              SwitchListTile(
                title: const Text('Ongoing'),
                value: _isOngoing,
                onChanged: (val) => setState(() => _isOngoing = val),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _descriptionController,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: 'Description *',
                  border: OutlineInputBorder(),
                ),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? 'Description cannot be empty!'
                    : null,
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isSubmitting ? null : _submit,
                  child: _isSubmitting
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(widget.isEditing ? 'Update' : 'Save'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
