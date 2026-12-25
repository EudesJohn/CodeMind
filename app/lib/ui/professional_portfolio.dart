import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../data/assessment.dart';
import '../data/catalog.dart';
import '../data/progress.dart';
import 'theme.dart';
import 'documentary_screen.dart' show openDocumentaryLibrary;

class ProfessionalPortfolioScreen extends StatelessWidget {
  const ProfessionalPortfolioScreen({
    super.key,
    required this.course,
    required this.controller,
  });
  final Course course;
  final LearningController controller;

  @override
  Widget build(BuildContext context) {
    final program = professionalPrograms[course.id]!;
    final projects = capstoneProjects.where(
      (project) => project.courseId == course.id,
    );
    return Scaffold(
      appBar: AppBar(title: Text('Projets ${course.name}')),
      body: AnimatedBuilder(
        animation: controller,
        builder: (context, _) => ListView(
          key: const Key('portfolio-list'),
          padding: const EdgeInsets.all(18),
          children: [
            const SectionTitle(
              'Construire et démontrer',
              subtitle:
                  'Trois jalons progressifs, des preuves et une soutenance.',
            ),
            Text(
              program.project,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            Text(
              program.prerequisites.isEmpty
                  ? 'Commence par les premiers pas de ce cours avant de construire ton projet.'
                  : 'Les bases de ${program.prerequisites.map((id) => coursesById[id]!.name).join(", ")} nécessaires sont reprises au début de ce cours.',
            ),
            const SizedBox(height: 12),
            Text(program.environment),
            const SizedBox(height: 20),
            const Text(
              'Les preuves que tu consignes restent à exécuter et à relire. '
              'Un dossier renseigné indique le travail déclaré ; il ne décerne '
              'ni note de compétence ni certification professionnelle.',
            ),
            const SizedBox(height: 24),
            for (final project in projects) ...[
              Panel(
                key: Key('project-${project.id}'),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (_) => ProjectEvidenceScreen(
                      project: project,
                      controller: controller,
                    ),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Jalon ${project.stage} · après ${project.moduleCount} modules',
                      style: const TextStyle(color: muted),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      project.title,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(project.brief),
                    const SizedBox(height: 12),
                    Text(
                      '${controller.data.portfolios[project.id]?.documentedCount(project) ?? 0}/${project.criteria.length} preuves renseignées',
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'OUVRIR LE DOSSIER →',
                      style: TextStyle(color: green),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
            ],
            Text(
              'Programme de compétences',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            for (var i = 0; i < program.modules.length; i++)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: CircleAvatar(child: Text('${i + 1}')),
                title: Text(program.modules[i].title),
                subtitle: Text(program.modules[i].assignment),
              ),
            const SizedBox(height: 24),
            OutlinedButton.icon(
              onPressed: () => openDocumentaryLibrary(
                context,
                controller,
                courseId: course.id,
              ),
              icon: const Icon(Icons.menu_book_outlined),
              label: const Text('Documentation'),
            ),
          ],
        ),
      ),
    );
  }
}

class ProjectEvidenceScreen extends StatefulWidget {
  const ProjectEvidenceScreen({
    super.key,
    required this.project,
    required this.controller,
  });
  final CapstoneProject project;
  final LearningController controller;
  @override
  State<ProjectEvidenceScreen> createState() => _ProjectEvidenceScreenState();
}

class _ProjectEvidenceScreenState extends State<ProjectEvidenceScreen> {
  late final Map<String, TextEditingController> editors;
  late final TextEditingController review;
  late String savedValue;
  bool busy = false;
  CapstoneProject get project => widget.project;
  ProjectEvidence get evidence => ProjectEvidence(
    notes: editors.map((key, value) => MapEntry(key, value.text)),
    reviewNotes: review.text,
  );

  @override
  void initState() {
    super.initState();
    final previous =
        widget.controller.data.portfolios[project.id] ?? ProjectEvidence();
    editors = {
      for (final criterion in project.criteria)
        criterion.id: TextEditingController(
          text: previous.notes[criterion.id] ?? '',
        ),
    };
    review = TextEditingController(text: previous.reviewNotes);
    savedValue = evidence.export(project);
  }

  @override
  void dispose() {
    for (final editor in editors.values) {
      editor.dispose();
    }
    review.dispose();
    super.dispose();
  }

  Future<bool> save({bool feedback = false}) async {
    if (busy) return false;
    final current = evidence;
    setState(() => busy = true);
    final saved = await reportAction(
      context,
      () => widget.controller.saveProjectEvidence(project.id, current),
    );
    if (!mounted) return saved;
    setState(() {
      busy = false;
      if (saved) savedValue = current.export(project);
    });
    if (saved && feedback) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Dossier enregistré.')));
    }
    return saved;
  }

  Future<void> leave() async {
    if (busy) return;
    if (evidence.export(project) != savedValue && !await save()) return;
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: false,
    onPopInvokedWithResult: (didPop, _) {
      if (!didPop) leave();
    },
    child: Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Fermer et sauvegarder',
          onPressed: leave,
          icon: const Icon(Icons.arrow_back),
        ),
        title: Text('Dossier · jalon ${project.stage}'),
      ),
      body: ListView(
        key: const Key('project-evidence-list'),
        padding: const EdgeInsets.all(18),
        children: [
          SectionTitle(project.title, subtitle: project.brief),
          const Text(
            'Pour chaque critère, garde le lien ou le code de ta production, '
            'la commande ou procédure d’essai, l’attendu et l’obtenu. '
            'Ces éléments sont déclarés par toi et restent à vérifier par une revue.',
          ),
          const SizedBox(height: 20),
          for (final criterion in project.criteria) ...[
            Text(
              criterion.title,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(criterion.expected),
            const SizedBox(height: 12),
            TextField(
              key: Key('evidence-${criterion.id}'),
              controller: editors[criterion.id],
              readOnly: busy,
              minLines: 4,
              maxLines: null,
              autocorrect: false,
              decoration: const InputDecoration(
                labelText: 'Preuves et résultats observés',
              ),
            ),
            const SizedBox(height: 24),
          ],
          Text(
            'Retours de revue à vérifier',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          const Text(
            'Consigne auteur, date, questions, défauts observés et corrections à refaire. '
            'L’application ne vérifie pas l’identité du relecteur ni son jugement.',
          ),
          const SizedBox(height: 12),
          TextField(
            key: const Key('project-review'),
            controller: review,
            readOnly: busy,
            minLines: 4,
            maxLines: null,
            decoration: const InputDecoration(
              labelText: 'Revue et points à reprendre',
            ),
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            key: const Key('save-project-evidence'),
            onPressed: busy ? null : () => save(feedback: true),
            icon: const Icon(Icons.save_outlined),
            label: const Text('ENREGISTRER LE DOSSIER'),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            key: const Key('export-project-evidence'),
            onPressed: busy
                ? null
                : () async {
                    final text = evidence.export(project);
                    if (!await save() || !mounted) return;
                    try {
                      await Clipboard.setData(ClipboardData(text: text));
                      if (!context.mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Dossier Markdown copié.'),
                        ),
                      );
                    } catch (_) {
                      if (!context.mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Copie impossible. Ton dossier reste enregistré.',
                          ),
                        ),
                      );
                    }
                  },
            icon: const Icon(Icons.copy_outlined),
            label: const Text('COPIER POUR UNE REVUE'),
          ),
          const SizedBox(height: 20),
          const Text(
            'Prépare une soutenance : reproduire une vérification, diagnostiquer '
            'un défaut inédit et réaliser une variante. La fin des activités et '
            'la présence de preuves ne prouvent pas une maîtrise professionnelle.',
          ),
        ],
      ),
    ),
  );
}
