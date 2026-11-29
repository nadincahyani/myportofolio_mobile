import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/experience.dart';
import 'package:myportofolio_mobile/screens/experience_detail_screen.dart';
import 'package:myportofolio_mobile/screens/experience_form.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/widgets/auth_guard.dart';
import 'package:provider/provider.dart';

class ExperienceListScreen extends StatefulWidget {
  const ExperienceListScreen({super.key});

  @override
  State<ExperienceListScreen> createState() => _ExperienceListScreenState();
}

class _ExperienceListScreenState extends State<ExperienceListScreen> {
  List<Experience> _experiences = const <Experience>[];
  bool _isLoading = true;
  Object? _error;

  @override
  void initState() {
    super.initState();
    _refreshExperiences();
  }

  Future<void> _refreshExperiences() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final items = await context.read<ApiClient>().fetchExperiences();
      if (!mounted) return;
      setState(() {
        _experiences = items;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e;
        _isLoading = false;
      });
    }
  }

  Future<void> _openAddExperienceForm() async {
    final allowed = await ensureLoggedIn(context);
    if (!allowed || !mounted) return;

    final created = await Navigator.push<Experience>(
      context,
      MaterialPageRoute(builder: (context) => const ExperienceFormPage()),
    );
    if (created != null && mounted) {
      setState(() {
        _experiences = [created, ..._experiences];
      });
      await _refreshExperiences();
    }
  }

  Future<void> _openDetail(Experience exp) async {
    final changed = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => ExperienceDetailScreen(experience: exp),
      ),
    );
    if (changed == true && mounted) {
      if (exp.id != null) {
        setState(() {
          _experiences = _experiences
              .where((item) => item.id != exp.id)
              .toList();
        });
      }
      await _refreshExperiences();
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget body;
    if (_isLoading && _experiences.isEmpty) {
      body = const Center(child: CircularProgressIndicator());
    } else if (_error != null && _experiences.isEmpty) {
      body = ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Failed to load experience: $_error',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: _refreshExperiences,
                  child: const Text('Retry'),
                ),
              ],
            ),
          ),
        ],
      );
    } else if (_experiences.isEmpty) {
      body = ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: const [
          Padding(
            padding: EdgeInsets.all(24),
            child: Center(child: Text('No experience entries found.')),
          ),
        ],
      );
    } else {
      body = ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(12),
        itemCount: _experiences.length,
        separatorBuilder: (_, _) => const SizedBox(height: 8),
        itemBuilder: (context, index) {
          final exp = _experiences[index];
          return Card(
            child: ListTile(
              title: Text(exp.role),
              subtitle: Text(
                '${exp.organization} • ${exp.dateDisplay ?? exp.category}',
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _openDetail(exp),
            ),
          );
        },
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Experience')),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddExperienceForm,
        child: const Icon(Icons.add),
      ),
      body: RefreshIndicator(onRefresh: _refreshExperiences, child: body),
    );
  }
}
