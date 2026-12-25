import 'package:flutter/material.dart';
import '../data/catalog.dart';
import '../data/documentary.dart' show openOriginal;
import '../data/manuals.dart';
import '../data/manual_project_preparation.dart';
import '../data/progress.dart';
import 'course_catalog.dart' show searchKey;
import 'lesson_screen.dart';
import 'example_workbench.dart';
import 'supplied_documents_screen.dart';
import 'theme.dart';
import 'documentary_screen.dart' show openDocumentaryLibrary;
import 'foundation_references_screen.dart';
import 'manual_provenance.dart';

Future<void> openManualPath(
  BuildContext context,
  Course course,
  LearningController controller,
) => Navigator.push<void>(
  context,
  MaterialPageRoute(
    builder: (_) => ManualPathScreen(course: course, controller: controller),
  ),
);

Future<void> openCourseDocumentation(
  BuildContext context,
  Course course,
  LearningController controller,
) => Navigator.push<void>(
  context,
  MaterialPageRoute(
    builder: (_) =>
        CourseDocumentationScreen(course: course, controller: controller),
  ),
);

class CourseDocumentationScreen extends StatelessWidget {
  const CourseDocumentationScreen({
    super.key,
    required this.course,
    required this.controller,
  });
  final Course course;
  final LearningController controller;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Documentation')),
    body: LayoutBuilder(
      builder: (context, constraints) => ListView(
        key: const Key('course-documentation-content'),
        padding: EdgeInsets.symmetric(
          horizontal: constraints.maxWidth > 840
              ? (constraints.maxWidth - 800) / 2
              : 20,
          vertical: 24,
        ),
        children: [
          SectionTitle(
            'Pour aller plus loin',
            subtitle:
                'Les ressources de ${course.name}, réunies au même endroit.',
          ),
          SuppliedDocumentsSection(courseId: course.id, controller: controller),
          const SizedBox(height: 28),
          Panel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Icon(Icons.menu_book_outlined, color: green, size: 32),
                const SizedBox(height: 16),
                Text(
                  'Manuels et lectures',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                const Text(
                  'Retrouve les premiers pas du cours, puis les lectures complètes, les références et les projets. Ton carnet conserve tes essais.',
                ),
                const SizedBox(height: 20),
                FilledButton.icon(
                  key: const Key('documentation-manuals'),
                  onPressed: () => openManualPath(context, course, controller),
                  icon: const Icon(Icons.auto_stories_outlined),
                  label: const Text('Manuels et parcours pas à pas'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Panel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Sources des leçons',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                const Text(
                  'Recherche une leçon ou un chapitre pour retrouver les passages du manuel et les références en ligne.',
                ),
                const SizedBox(height: 20),
                OutlinedButton.icon(
                  key: const Key('documentation-foundations'),
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (_) => FoundationReferencesScreen(
                        course: course,
                        controller: controller,
                      ),
                    ),
                  ),
                  icon: const Icon(Icons.bookmarks_outlined),
                  label: const Text('Retrouver un passage'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Panel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Icon(
                  Icons.local_library_outlined,
                  color: muted,
                  size: 32,
                ),
                const SizedBox(height: 16),
                Text(
                  'Sources et licences',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                const Text(
                  'Consulte les originaux, leur provenance et les notices exactes de chaque document, y compris les textes disponibles hors connexion.',
                ),
                const SizedBox(height: 20),
                OutlinedButton.icon(
                  key: const Key('documentation-sources'),
                  onPressed: () => openDocumentaryLibrary(
                    context,
                    controller,
                    courseId: course.id,
                  ),
                  icon: const Icon(Icons.source_outlined),
                  label: const Text('Bibliothèque et notices'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          TextButton.icon(
            key: const Key('app-licenses'),
            onPressed: () => showLicensePage(
              context: context,
              applicationName: 'Code Libre Dev',
            ),
            icon: const Icon(Icons.description_outlined),
            label: const Text('Licences de l’application'),
          ),
        ],
      ),
    ),
  );
}

Future<void> _original(BuildContext context, String url) async {
  await reportAction(context, () => openOriginal(url));
}

String _manualCourseId(ManualDocument manual) {
  final explicit = manual.data['courseId'];
  if (explicit is String) return explicit;
  const aliases = {
    'mdn-html': 'html',
    'mdn-css': 'css',
    'mdn-js-guide': 'javascript',
    'bash-manual': 'terminal',
    'pro-git': 'git',
    'gnu-c': 'c',
    'gnucobol-manual': 'cobol',
    'sklearn': 'machine-learning',
    'pytorch': 'machine-learning',
    'numpy': 'python',
    'pandas': 'python',
    'matplotlib': 'python',
    'scipy': 'python',
    'pytest': 'python',
    'requests': 'python',
    'flask': 'python',
    'fastapi': 'python',
  };
  return aliases[manual.id] ??
      courses
          .where(
            (course) =>
                manual.id == course.id || manual.id.startsWith('${course.id}-'),
          )
          .firstOrNull
          ?.id ??
      '';
}

class ManualPathScreen extends StatefulWidget {
  const ManualPathScreen({
    super.key,
    required this.course,
    required this.controller,
  });
  final Course course;
  final LearningController controller;
  @override
  State<ManualPathScreen> createState() => _ManualPathScreenState();
}

class _ManualPathScreenState extends State<ManualPathScreen> {
  late Future<ManualCatalog> loading = ManualCatalog.load();
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(
        '${widget.course.name} · pas à pas',
        overflow: TextOverflow.ellipsis,
      ),
    ),
    body: AnimatedBuilder(
      animation: widget.controller,
      builder: (context, _) => LayoutBuilder(
        builder: (context, constraints) => ListView(
          key: const Key('manual-path-list'),
          padding: EdgeInsets.symmetric(
            horizontal: constraints.maxWidth > 840
                ? (constraints.maxWidth - 800) / 2
                : 20,
            vertical: 24,
          ),
          children: [
            const SectionTitle(
              'Apprendre dans l’ordre',
              subtitle:
                  'Les premiers pas, la pratique, puis les lectures pour approfondir.',
            ),
            const Panel(
              child: Text(
                'Tu peux commencer ici sans avoir suivi un autre cours. Les notions et les outils nécessaires sont présentés dans les premiers pas, avant les lectures plus avancées.',
              ),
            ),
            const SizedBox(height: 28),
            Text(
              '01 · Introduction et premiers pas',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            const Text(
              'Comprends à quoi sert ce cours et prends tes repères avec des exemples guidés.',
            ),
            const SizedBox(height: 16),
            for (final lesson in foundationLessonsFor(widget.course.id))
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Panel(
                  key: Key('manual-foundation-${lesson.id}'),
                  padding: 16,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (_) => LessonScreen(
                        lesson: lesson,
                        controller: widget.controller,
                      ),
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        widget.controller.data.completed.contains(lesson.id)
                            ? Icons.check_circle_rounded
                            : Icons.explore_outlined,
                        color: green,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              lesson.title,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              '${lesson.estimatedMinutes} min · ${widget.controller.data.completed.contains(lesson.id) ? "Terminée" : "Explication et pratique"}',
                              style: const TextStyle(color: muted),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.chevron_right, size: 20, color: muted),
                    ],
                  ),
                ),
              ),
            const SizedBox(height: 28),
            Text(
              '02 · Lectures et projets',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            const Text(
              'Continue avec les manuels à ton rythme. Essaie leurs exemples et conserve tes résultats dans le carnet de chaque lecture.',
            ),
            const SizedBox(height: 24),
            FutureBuilder<ManualCatalog>(
              future: loading,
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return FilledButton(
                    onPressed: () => setState(
                      () => loading = ManualCatalog.load(reload: true),
                    ),
                    child: const Text('Recharger les manuels'),
                  );
                }
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                final catalog = snapshot.data!;
                final path = catalog.courses[widget.course.id];
                if (path == null) {
                  return const Text(
                    'Les lectures complémentaires de ce cours restent à intégrer. Les premiers pas sont disponibles ci-dessus.',
                  );
                }
                final specializations = (path['specializations'] as List)
                    .cast<Map<String, dynamic>>();
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (final stage
                        in (path['stages'] as List? ?? [])
                            .cast<Map<String, dynamic>>()) ...[
                      Text(
                        stage['title'] as String,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 8),
                      Text(stage['description'] as String),
                      const SizedBox(height: 12),
                      for (final entry
                          in (stage['readings'] as List)
                              .cast<Map<String, dynamic>>()) ...[
                        _ManualSourceCard(
                          courseId: widget.course.id,
                          source: catalog.sources[entry['sourceId']]!,
                          catalog: catalog,
                          controller: widget.controller,
                          title: entry['title'] as String?,
                          manualStages: (entry['manualStages'] as List?)
                              ?.cast<String>(),
                          sectionCount: entry['sectionCount'] as int?,
                          sectionIds: (entry['sectionIds'] as List?)
                              ?.cast<String>(),
                          requires:
                              specializations
                                      .where(
                                        (row) => row['id'] == entry['sourceId'],
                                      )
                                      .firstOrNull?['requires']
                                  as List? ??
                              const [],
                        ),
                        const SizedBox(height: 16),
                      ],
                      if (stage['id'] == 'practice')
                        const Padding(
                          padding: EdgeInsets.only(bottom: 16),
                          child: Text(
                            'Chaque lecture possède un carnet pour conserver ton code, tes résultats et tes questions. Les exercices originaux restent dans le manuel.',
                          ),
                        ),
                      if (stage['id'] == 'libraries' &&
                          (stage['readings'] as List).isEmpty)
                        const Text(
                          'Les manuels des bibliothèques de ce cours restent à intégrer.',
                        ),
                      if (stage['id'] == 'projects' &&
                          (stage['projects'] as List).isEmpty)
                        const Text(
                          'Les projets documentés de ce cours restent à intégrer.',
                        ),
                      for (final project
                          in (stage['projects'] as List)
                              .cast<Map<String, dynamic>>())
                        ListTile(
                          key: Key('manual-project-${project['id']}'),
                          contentPadding: EdgeInsets.zero,
                          leading: const Icon(Icons.construction_outlined),
                          title: Text(project['title'] as String),
                          subtitle: const Text(
                            'Un projet pour mettre les notions en pratique',
                          ),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute<void>(
                              builder: (_) => ManualProjectScreen(
                                courseId: widget.course.id,
                                project: project,
                                catalog: catalog,
                                controller: widget.controller,
                              ),
                            ),
                          ),
                        ),
                      const SizedBox(height: 24),
                    ],
                  ],
                );
              },
            ),
            const SizedBox(height: 8),
            Panel(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Documentation',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Les sources et leurs notices sont réunies dans la bibliothèque.',
                  ),
                  const SizedBox(height: 16),
                  OutlinedButton.icon(
                    key: const Key('manual-path-documentation'),
                    onPressed: () => openDocumentaryLibrary(
                      context,
                      widget.controller,
                      courseId: widget.course.id,
                    ),
                    icon: const Icon(Icons.local_library_outlined),
                    label: const Text('Sources et licences'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class _ManualSourceCard extends StatelessWidget {
  const _ManualSourceCard({
    required this.courseId,
    required this.source,
    required this.catalog,
    required this.controller,
    required this.requires,
    this.title,
    this.manualStages,
    this.sectionCount,
    this.sectionIds,
  });
  final Map<String, dynamic> source;
  final String courseId;
  final ManualCatalog catalog;
  final LearningController controller;
  final List requires;
  final String? title;
  final List<String>? manualStages;
  final int? sectionCount;
  final List<String>? sectionIds;
  @override
  Widget build(BuildContext context) {
    final offline = source['offline'] == true;
    return Panel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            title ?? source['title'] as String,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Text(
            offline
                ? '${sectionCount ?? source['sectionCount']} sections${manualStages != null || sectionIds != null ? ' dans cette étape' : ' · ${source['pages']} pages'} · hors connexion${source['coverage'] == 'partial_snapshot' ? ' · copie partielle' : ''}'
                : source['status'] == 'accessed'
                ? 'Manuel repéré · lecture sur le site original · intégration du cours à poursuivre'
                : 'Accès à vérifier · ce contenu reste à intégrer',
          ),
          if (requires.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                'Repères à revoir au fil du parcours : ${requires.map((id) => catalog.sources[id]?['title'] ?? coursesById[id]?.name ?? id).join(', ')}.',
              ),
            ),
          if (source['coverage'] == 'partial_snapshot')
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                '${source['failedPages'] ?? 0} pages en échec · ${source['pendingPages'] ?? 0} pages en attente d’intégration.',
              ),
            ),
          if (source['scopeDescription'] case final String scope)
            Padding(padding: const EdgeInsets.only(top: 8), child: Text(scope)),
          const SizedBox(height: 12),
          if (offline)
            FilledButton.icon(
              key: Key('open-manual-${source['id']}'),
              icon: const Icon(Icons.menu_book_outlined),
              label: const Text('ÉTUDIER LE MANUEL'),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ManualOutlineScreen(
                    source: source,
                    courseId: courseId,
                    catalog: catalog,
                    controller: controller,
                    manualStages: manualStages,
                    title: title,
                    sectionIds: sectionIds,
                  ),
                ),
              ),
            ),
          if (!offline &&
              ((source['sections'] as List? ?? []).isNotEmpty ||
                  (source['links'] as List? ?? []).isNotEmpty))
            OutlinedButton.icon(
              key: Key('manual-source-plan-${source['id']}'),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ManualReferenceScreen(source: source),
                ),
              ),
              icon: const Icon(Icons.list_alt),
              label: const Text('VOIR LE PLAN DU MANUEL'),
            ),
          const SizedBox(height: 12),
          TextButton.icon(
            onPressed: () => _original(context, source['url'] as String),
            icon: const Icon(Icons.open_in_new),
            label: const Text('CONSULTER L’ORIGINAL'),
          ),
        ],
      ),
    );
  }
}

class ManualReferenceScreen extends StatelessWidget {
  const ManualReferenceScreen({super.key, required this.source});
  final Map<String, dynamic> source;
  @override
  Widget build(BuildContext context) {
    final seen = <String>{};
    final rows = <Map<String, dynamic>>[];
    for (final raw in [
      ...source['sections'] as List,
      ...source['links'] as List,
    ]) {
      final row = raw as Map<String, dynamic>;
      final url = row['url'] as String;
      if (url.startsWith('https://') && seen.add(url)) rows.add(row);
    }
    return Scaffold(
      appBar: AppBar(title: Text(source['title'] as String)),
      body: ListView.builder(
        padding: const EdgeInsets.all(18),
        itemCount: rows.length + 1,
        itemBuilder: (context, index) {
          if (index == 0) {
            return const Padding(
              padding: EdgeInsets.only(bottom: 18),
              child: Text(
                'Plan observé dans la documentation originale. Les passages s’ouvrent dans le navigateur. Leur adaptation en leçons et exercices reste à réaliser ; aucune lecture n’est validée automatiquement.',
              ),
            );
          }
          final row = rows[index - 1];
          return ListTile(
            leading: Text('$index'),
            title: Text(row['title'] as String),
            trailing: const Icon(Icons.open_in_new),
            onTap: () => _original(context, row['url'] as String),
          );
        },
      ),
    );
  }
}

class ManualOutlineScreen extends StatefulWidget {
  const ManualOutlineScreen({
    super.key,
    required this.source,
    required this.catalog,
    required this.controller,
    this.manualStages,
    this.title,
    this.sectionIds,
    this.courseId,
  });
  final Map<String, dynamic> source;
  final ManualCatalog catalog;
  final LearningController controller;
  final List<String>? manualStages;
  final String? title;
  final List<String>? sectionIds;
  final String? courseId;
  @override
  State<ManualOutlineScreen> createState() => _ManualOutlineScreenState();
}

class _ManualOutlineScreenState extends State<ManualOutlineScreen> {
  late final loading = widget.catalog.document(widget.source['id'] as String);
  String query = '';
  String? stage;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(
        widget.title ?? widget.source['title'] as String,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    ),
    body: FutureBuilder<ManualDocument>(
      future: loading,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return const Center(
            child: Text('Cette copie du manuel est indisponible.'),
          );
        }
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        final manual = snapshot.data!;
        return AnimatedBuilder(
          animation: widget.controller,
          builder: (context, _) {
            final sequence = manual.select(
              stages: widget.manualStages,
              ids: widget.sectionIds,
            );
            final next = sequence
                .where(
                  (row) => !widget.controller.data.documentReads.contains(
                    manual.readKey(row),
                  ),
                )
                .firstOrNull;
            final filtered = sequence
                .where(
                  (row) =>
                      (stage == null || row.stage == stage) &&
                      row.searchText.contains(query),
                )
                .toList();
            void open(ManualSection section) => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ManualReadingScreen(
                  manual: manual,
                  section: section,
                  controller: widget.controller,
                  sequence: sequence,
                  courseId: widget.courseId,
                ),
              ),
            );
            return LayoutBuilder(
              builder: (context, constraints) {
                final inset = constraints.maxWidth > 840
                    ? (constraints.maxWidth - 800) / 2
                    : 16.0;
                return CustomScrollView(
                  key: const Key('manual-sections'),
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  slivers: [
                    SliverPadding(
                      padding: EdgeInsets.fromLTRB(inset, 20, inset, 24),
                      sliver: SliverToBoxAdapter(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              '${sequence.length} sections originales · ${manual.pages} pages dans le manuel',
                            ),
                            if (manual.partial) ...[
                              const SizedBox(height: 12),
                              const Text(
                                'Cette copie est partielle : des pages de la source restent à intégrer.',
                                style: TextStyle(color: Colors.orange),
                              ),
                            ],
                            if (next != null) ...[
                              const SizedBox(height: 20),
                              FilledButton.icon(
                                key: const Key('resume-manual'),
                                onPressed: () => open(next),
                                icon: const Icon(Icons.play_arrow),
                                label: const Text(
                                  'Reprendre la première section à lire',
                                ),
                              ),
                            ],
                            const SizedBox(height: 20),
                            TextField(
                              key: const Key('manual-search'),
                              onChanged: (value) =>
                                  setState(() => query = searchKey(value)),
                              decoration: const InputDecoration(
                                labelText: 'Rechercher dans le manuel',
                                prefixIcon: Icon(Icons.search),
                              ),
                            ),
                            const SizedBox(height: 16),
                            DropdownButtonFormField<String>(
                              key: const Key('manual-stage'),
                              initialValue: stage,
                              isExpanded: true,
                              itemHeight: null,
                              decoration: const InputDecoration(
                                labelText: 'Partie du parcours',
                              ),
                              items: [
                                const DropdownMenuItem(
                                  value: null,
                                  child: Text('Toutes les parties'),
                                ),
                                for (final value
                                    in sequence.map((row) => row.stage).toSet())
                                  DropdownMenuItem(
                                    value: value,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 8,
                                      ),
                                      child: Text(
                                        value,
                                        maxLines: 3,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ),
                              ],
                              onChanged: (value) =>
                                  setState(() => stage = value),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SliverPadding(
                      padding: EdgeInsets.symmetric(horizontal: inset),
                      sliver: SliverList.builder(
                        itemCount: filtered.length,
                        itemBuilder: (context, index) {
                          final section = filtered[index];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: Panel(
                              key: Key('section-${section.id}'),
                              padding: 16,
                              onTap: () => open(section),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Icon(
                                    widget.controller.data.documentReads
                                            .contains(manual.readKey(section))
                                        ? Icons.check_circle
                                        : Icons.menu_book_outlined,
                                    color: green,
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          section.title,
                                          style: Theme.of(
                                            context,
                                          ).textTheme.titleMedium,
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                          section.stage,
                                          style: const TextStyle(color: muted),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    if (filtered.isEmpty)
                      SliverPadding(
                        padding: EdgeInsets.fromLTRB(inset, 0, inset, 20),
                        sliver: const SliverToBoxAdapter(
                          child: Text('Aucune section pour ces filtres.'),
                        ),
                      ),
                    SliverPadding(
                      padding: EdgeInsets.fromLTRB(inset, 16, inset, 32),
                      sliver: SliverToBoxAdapter(
                        child: _ManualDocumentation(manual: manual),
                      ),
                    ),
                  ],
                );
              },
            );
          },
        );
      },
    ),
  );
}

class ManualReadingScreen extends StatefulWidget {
  const ManualReadingScreen({
    super.key,
    required this.manual,
    required this.section,
    required this.controller,
    this.sequence,
    this.courseId,
  });
  final ManualDocument manual;
  final ManualSection section;
  final LearningController controller;
  final List<ManualSection>? sequence;
  final String? courseId;
  @override
  State<ManualReadingScreen> createState() => _ManualReadingScreenState();
}

class _ManualReadingScreenState extends State<ManualReadingScreen> {
  bool busy = false;
  late Future<List<ManualBlock>> loading = widget.manual.blocksFor(
    widget.section,
  );
  Future<void> next() async {
    if (busy) return;
    setState(() => busy = true);
    final saved = await reportAction(
      context,
      () => widget.controller.markDocumentRead(
        widget.manual.readKey(widget.section),
        true,
      ),
    );
    if (!mounted) return;
    if (!saved) {
      setState(() => busy = false);
      return;
    }
    final sequence = widget.sequence ?? widget.manual.sections;
    final index = sequence.indexOf(widget.section);
    if (index + 1 < sequence.length) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute<void>(
          builder: (_) => ManualReadingScreen(
            manual: widget.manual,
            section: sequence[index + 1],
            controller: widget.controller,
            sequence: sequence,
            courseId: widget.courseId,
          ),
        ),
      );
    } else {
      Navigator.pop(context);
    }
  }

  void notes() => Navigator.push(
    context,
    MaterialPageRoute<void>(
      builder: (_) => ManualNotesScreen(
        studyId: widget.manual.readKey(widget.section),
        title: widget.section.title,
        controller: widget.controller,
      ),
    ),
  );

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(
        widget.section.title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(fontSize: 17),
      ),
    ),
    body: FutureBuilder<List<ManualBlock>>(
      future: loading,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(
            child: FilledButton(
              onPressed: () => setState(
                () => loading = widget.manual.blocksFor(widget.section),
              ),
              child: const Text('RÉESSAYER LE CHARGEMENT DU PASSAGE'),
            ),
          );
        }
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        return LayoutBuilder(
          builder: (context, constraints) => ListView(
            key: const Key('manual-reading-content'),
            padding: EdgeInsets.symmetric(
              horizontal: constraints.maxWidth > 840
                  ? (constraints.maxWidth - 800) / 2
                  : 20,
              vertical: 24,
            ),
            children: [
              Text(widget.section.stage, style: const TextStyle(color: muted)),
              const SizedBox(height: 12),
              Text(
                widget.section.title,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 16),
              for (final (index, block) in snapshot.data!.indexed)
                Padding(
                  padding: const EdgeInsets.only(bottom: 18),
                  child: block.kind == 'code'
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Panel(
                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: SelectableText(
                                  block.text,
                                  style: const TextStyle(
                                    fontFamily: 'monospace',
                                    fontSize: 14,
                                    height: 1.6,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                            OutlinedButton.icon(
                              key: Key('manual-try-code-$index'),
                              onPressed: () => Navigator.push(
                                context,
                                MaterialPageRoute<void>(
                                  builder: (_) => ExampleWorkbench(
                                    title: widget.section.title,
                                    studyId:
                                        'manual-code:${widget.manual.readKey(widget.section)}:$index',
                                    initialCode: block.text,
                                    courseId:
                                        widget.courseId ??
                                        _manualCourseId(widget.manual),
                                    language: exampleLanguage(
                                      widget.courseId ??
                                          _manualCourseId(widget.manual),
                                      block.text,
                                    ),
                                    controller: widget.controller,
                                  ),
                                ),
                              ),
                              icon: const Icon(Icons.code_rounded),
                              label: const Text('Essayer cet exemple'),
                            ),
                          ],
                        )
                      : SelectableText(
                          block.text,
                          style: block.kind == 'heading'
                              ? Theme.of(context).textTheme.titleLarge
                              : Theme.of(context).textTheme.bodyLarge,
                        ),
                ),
              const Text(
                'Enregistrer cette lecture suit ton avancement. Essaie les exemples et réalise les exercices pour vérifier ta compréhension.',
                style: TextStyle(color: muted),
              ),
              const SizedBox(height: 16),
              OutlinedButton.icon(
                key: const Key('manual-notebook'),
                onPressed: notes,
                icon: const Icon(Icons.code),
                label: const Text('Mon carnet de pratique'),
              ),
              const SizedBox(height: 12),
              FilledButton.icon(
                key: const Key('manual-continue'),
                onPressed: busy ? null : next,
                icon: const Icon(Icons.arrow_forward),
                label: const Text('J’ai lu, section suivante'),
              ),
            ],
          ),
        );
      },
    ),
  );
}

class _ManualDocumentation extends StatelessWidget {
  const _ManualDocumentation({required this.manual});
  final ManualDocument manual;

  @override
  Widget build(BuildContext context) => Panel(
    padding: 0,
    child: ExpansionTile(
      key: const Key('manual-documentation'),
      tilePadding: const EdgeInsets.all(16),
      childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
      title: const Text('Documentation'),
      subtitle: const Text('Origine du manuel et notices'),
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(manual.title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              key: const Key('manual-source-notice'),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (_) => ManualInfoScreen(manual: manual),
                ),
              ),
              icon: const Icon(Icons.description_outlined),
              label: const Text('Source et licence'),
            ),
          ],
        ),
      ],
    ),
  );
}

class ManualInfoScreen extends StatelessWidget {
  const ManualInfoScreen({super.key, required this.manual});
  final ManualDocument manual;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Source et licence')),
    body: LayoutBuilder(
      builder: (context, constraints) => ListView(
        key: const Key('manual-info-content'),
        padding: EdgeInsets.symmetric(
          horizontal: constraints.maxWidth > 840
              ? (constraints.maxWidth - 800) / 2
              : 20,
          vertical: 24,
        ),
        children: [
          SectionTitle(manual.title),
          if (manual.publisher != null) ...[
            Text(manual.publisher!),
            const SizedBox(height: 16),
          ],
          SelectableText(manual.url),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: () => _original(context, manual.url),
            icon: const Icon(Icons.open_in_new),
            label: const Text('Consulter le manuel original'),
          ),
          ManualProvenance(
            data: manual.data,
            onOpenOriginal: (url) => _original(context, url),
          ),
          const SizedBox(height: 24),
          Text(
            'Périmètre de la copie',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          Text(
            '${manual.sections.length} sections · ${manual.pages} pages${manual.partial ? " · copie partielle" : ""}',
          ),
          if (manual.scopeDescription.isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(manual.scopeDescription),
          ],
          for (final limit in manual.limitations)
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Text(limit),
            ),
          const SizedBox(height: 24),
          Text(
            'Empreinte de la copie',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          SelectableText(manual.snapshot),
          const SizedBox(height: 32),
          Text(manual.license, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 16),
          SelectableText(manual.licenseText),
          const SizedBox(height: 20),
          TextButton.icon(
            onPressed: () =>
                _original(context, manual.data['licenseUrl'] as String),
            icon: const Icon(Icons.open_in_new),
            label: const Text('Notice sur le site original'),
          ),
        ],
      ),
    ),
  );
}

class ManualProjectScreen extends StatefulWidget {
  const ManualProjectScreen({
    super.key,
    required this.courseId,
    required this.project,
    required this.catalog,
    required this.controller,
  });
  final String courseId;
  final Map<String, dynamic> project;
  final ManualCatalog catalog;
  final LearningController controller;
  @override
  State<ManualProjectScreen> createState() => _ManualProjectScreenState();
}

class _ManualProjectScreenState extends State<ManualProjectScreen> {
  late final source = widget.catalog.sources[widget.project['source']]!;
  late final Future<ManualDocument?> loading = source['offline'] == true
      ? widget.catalog.document(source['id'] as String)
      : Future.value();

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(widget.project['title'] as String)),
    body: FutureBuilder<ManualDocument?>(
      future: loading,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator());
        }
        final manual = snapshot.data;
        final review = widget.project['review'] as Map<String, dynamic>?;
        final preparation = preparationForManualProject(
          widget.courseId,
          widget.project,
        );
        final prerequisites = [
          for (final id in widget.project['requires'] as List? ?? [])
            if (widget.catalog.courses[id]?['name'] ??
                    widget.catalog.sources[id]?['title']
                case final String name)
              name,
        ];
        final requirements = List<String>.from(
          review?['learnerRequirements'] as List? ?? [],
        );
        final projectSections =
            manual?.forProject(
              widget.project['url'] as String,
              scope: widget.project['scope'] as String?,
              until: widget.project['until'] as String?,
            ) ??
            <ManualSection>[];
        final setupIds = (widget.project['setupSectionIds'] as List?)
            ?.cast<String>();
        final setupSections = setupIds == null
            ? <ManualSection>[]
            : manual?.select(ids: setupIds) ?? <ManualSection>[];
        final seen = <String>{};
        final sections = [
          for (final section in [...setupSections, ...projectSections])
            if (seen.add(section.id)) section,
        ];
        return ListView(
          key: const Key('manual-project-content'),
          padding: const EdgeInsets.all(20),
          children: [
            SectionTitle(
              widget.project['title'] as String,
              subtitle: 'Mets les notions de ce parcours en pratique.',
            ),
            Text(
              'Commence par les premiers pas de ce parcours, puis retrouve les notions utiles dans les lectures ci-dessous.',
            ),
            if (widget.project['accessStatus'] == 'unavailable')
              const Padding(
                padding: EdgeInsets.only(top: 12),
                child: Text(
                  'La source de ce projet n’a pas pu être consultée lors du dernier contrôle. Sa disponibilité reste à vérifier.',
                ),
              ),
            const SizedBox(height: 16),
            const Text(
              'Suis les consignes originales, réalise le projet dans son environnement et conserve ton code, tes essais et tes explications dans le carnet.',
            ),
            if (review?['deliverable'] case final String deliverable) ...[
              const SizedBox(height: 20),
              Text(
                'Résultat à produire',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              Text(deliverable),
            ],
            if (prerequisites.isNotEmpty) ...[
              const SizedBox(height: 16),
              Text('Notions utiles : ${prerequisites.join(', ')}.'),
            ],
            for (final requirement in requirements)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text(requirement),
              ),
            if (preparation != null) ...[
              const SizedBox(height: 20),
              Text(
                preparation.title,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              Text(preparation.text),
              const SizedBox(height: 12),
              SelectableText(preparation.commands),
              const SizedBox(height: 8),
              TextButton.icon(
                key: const Key('project-preparation-reference'),
                onPressed: () => _original(context, preparation.referenceUrl),
                icon: const Icon(Icons.open_in_new),
                label: Text(preparation.referenceLabel),
              ),
            ],
            const SizedBox(height: 16),
            FilledButton.icon(
              key: const Key('project-notebook'),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (_) => ManualNotesScreen(
                    studyId:
                        'manual-project:${widget.courseId}:${widget.project['id']}',
                    title: widget.project['title'] as String,
                    controller: widget.controller,
                  ),
                ),
              ),
              icon: const Icon(Icons.edit_note),
              label: const Text('MON CARNET DE PROJET'),
            ),
            const SizedBox(height: 12),
            TextButton.icon(
              onPressed: () =>
                  _original(context, widget.project['url'] as String),
              icon: const Icon(Icons.open_in_new),
              label: const Text('CONSIGNES ORIGINALES'),
            ),
            const SizedBox(height: 16),
            if (sections.isEmpty)
              Text(
                snapshot.hasError
                    ? 'La copie locale ne peut pas être ouverte. Les consignes originales restent accessibles.'
                    : 'Les consignes de ce projet se consultent sur le site original. Leur texte reste à intégrer hors connexion.',
              ),
            for (final section in sections)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.menu_book_outlined),
                title: Text(section.title),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (_) => ManualReadingScreen(
                      manual: manual!,
                      section: section,
                      sequence: sections,
                      courseId: widget.courseId,
                      controller: widget.controller,
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    ),
  );
}

class ManualNotesScreen extends StatefulWidget {
  const ManualNotesScreen({
    super.key,
    required this.studyId,
    required this.title,
    required this.controller,
  });
  final String studyId, title;
  final LearningController controller;
  @override
  State<ManualNotesScreen> createState() => _ManualNotesScreenState();
}

class _ManualNotesScreenState extends State<ManualNotesScreen> {
  late final editor = TextEditingController(
    text: widget.controller.data.sourceNotes[widget.studyId] ?? '',
  );
  bool busy = false;

  @override
  void dispose() {
    editor.dispose();
    super.dispose();
  }

  Future<bool> save() async {
    if (busy) return false;
    setState(() => busy = true);
    // Freeze editing while this exact revision is being persisted. A failed
    // write leaves both the text and the screen available for another attempt.
    final text = editor.text;
    final saved = await reportAction(
      context,
      () => widget.controller.saveManualStudy(widget.studyId, text),
    );
    if (mounted) setState(() => busy = false);
    return saved;
  }

  Future<void> close() async {
    if (busy) return;
    if (editor.text ==
            (widget.controller.data.sourceNotes[widget.studyId] ?? '') ||
        await save()) {
      if (mounted) Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: false,
    onPopInvokedWithResult: (didPop, _) {
      if (!didPop) close();
    },
    child: Scaffold(
      appBar: AppBar(
        title: const Text('Mon carnet de pratique'),
        leading: IconButton(
          tooltip: 'Enregistrer et fermer le carnet',
          onPressed: busy ? null : close,
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          SectionTitle(
            widget.title,
            subtitle:
                'Code, résultats, erreurs rencontrées et questions. Ton travail est conservé dans ta sauvegarde.',
          ),
          TextField(
            key: const Key('manual-notes-editor'),
            controller: editor,
            readOnly: busy,
            minLines: 10,
            maxLines: 24,
            maxLength: 100000,
            decoration: const InputDecoration(
              labelText: 'Mes essais et observations',
              alignLabelWithHint: true,
            ),
          ),
          const SizedBox(height: 16),
          FilledButton(
            key: const Key('save-manual-notes'),
            onPressed: busy
                ? null
                : () async {
                    if (await save() && context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Carnet enregistré.')),
                      );
                    }
                  },
            child: const Text('ENREGISTRER MON CARNET'),
          ),
        ],
      ),
    ),
  );
}
