import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/experience.dart';
import 'package:myportofolio_mobile/screens/experience_form.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/services/auth_state.dart';
import 'package:myportofolio_mobile/widgets/auth_guard.dart';
import 'package:provider/provider.dart';

class ExperienceDetailScreen extends StatefulWidget {
  final Experience experience;

  const ExperienceDetailScreen({super.key, required this.experience});

  @override
  State<ExperienceDetailScreen> createState() => _ExperienceDetailScreenState();
}

class _ExperienceDetailScreenState extends State<ExperienceDetailScreen> {
  late Experience _experience;
  bool _isDeleting = false;
  bool _changed = false;

  @override
  void initState() {
    super.initState();
    _experience = widget.experience;
  }

  Future<void> _editExperience() async {
    final allowed = await ensureLoggedIn(context);
    if (!allowed || !mounted) return;

    final updated = await Navigator.push<Experience>(
      context,
      MaterialPageRoute(
        builder: (context) =>
            ExperienceFormPage(initialExperience: _experience),
      ),
    );

    if (updated != null && mounted) {
      setState(() {
        _experience = updated;
        _changed = true;
      });
    }
  }

  Future<void> _deleteExperience() async {
    final id = _experience.id;
    if (id == null || id.isEmpty) return;

    final allowed = await ensureLoggedIn(context);
    if (!allowed || !mounted) return;

    final confirm = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete Experience?'),
        content: Text(
          'Are you sure you want to delete "${_experience.role}" at ${_experience.organization}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirm != true || !mounted) return;

    final messenger = ScaffoldMessenger.of(context);
    final apiClient = context.read<ApiClient>();
    final authState = context.read<AuthState>();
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
      _isDeleting = true;
    });

    try {
      await apiClient.deleteExperience(id, token: token);
      if (!mounted) return;

      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(const SnackBar(content: Text('Experience deleted.')));
      Navigator.pop(context, true);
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
                'Failed to delete experience (${e.statusCode}): ${e.message}',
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
          _isDeleting = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final period =
        _experience.dateDisplay != null &&
            _experience.dateDisplay!.trim().isNotEmpty
        ? _experience.dateDisplay!
        : (_experience.isOngoing ? 'Ongoing' : 'Completed');

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          Navigator.pop(context, _changed);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(_experience.role),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.pop(context, _changed),
          ),
          actions: [
            IconButton(
              tooltip: 'Edit',
              icon: const Icon(Icons.edit),
              onPressed: _isDeleting ? null : _editExperience,
            ),
            IconButton(
              tooltip: 'Delete',
              icon: _isDeleting
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.delete_outline),
              onPressed: _isDeleting ? null : _deleteExperience,
            ),
          ],
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _experience.role,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text('Organization: ${_experience.organization}'),
              const SizedBox(height: 6),
              Text('Category: ${_experience.category}'),
              const SizedBox(height: 6),
              Text('Period: $period'),
              if (_experience.documentationUrl != null &&
                  _experience.documentationUrl!.trim().isNotEmpty) ...[
                const SizedBox(height: 6),
                Text('Documentation: ${_experience.documentationUrl}'),
              ],
              const SizedBox(height: 12),
              const Text(
                'Description',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(_experience.description),
            ],
          ),
        ),
      ),
    );
  }
}
