import 'package:flutter/material.dart';
import '../data/catalog.dart';
import '../data/learning_route.dart';
import '../data/manuals.dart';
import '../data/progress.dart';
import 'course_catalog.dart' show searchKey;
import 'lesson_screen.dart';
import 'manuals_screen.dart';
import 'professional_portfolio.dart';
import 'theme.dart';

class CourseOutlineScreen extends StatefulWidget {
  const CourseOutlineScreen({
    super.key,
    required this.course,
    required this.controller,
  });
  final Course course;
  final LearningController controller;
  @override
  State<CourseOutlineScreen> createState() => _CourseOutlineScreenState();
}

class _CourseOutlineScreenState extends State<CourseOutlineScreen> {
  late Future<ManualCatalog> loading = ManualCatalog.load();
  String query = '';
  String? chapter;
  bool unfinishedOnly = false;
  bool showSupplementaryPractice = false;

  void open(Lesson lesson) => Navigator.push(
    context,
    MaterialPageRoute<void>(
      builder: (_) =>
          LessonScreen(lesson: lesson, controller: widget.controller),
    ),
  );

  VoidCallback? openStep(LearningRouteNode node, ManualCatalog? catalog) {
    if (node is LessonRouteNode) return () => open(node.lesson);
    if (catalog == null) return null;
    if (node is ReadingRouteNode) {
      final source = node.source;
      if (source == null) return null;
      return () => Navigator.push<void>(
        context,
        MaterialPageRoute(
          builder: (_) => source['offline'] == true
              ? ManualOutlineScreen(
                  source: source,
                  courseId: widget.course.id,
                  catalog: catalog,
                  controller: widget.controller,
                  title: node.title,
                  manualStages: node.manualStages,
                  sectionIds: node.sectionIds,
                )
              : ManualReferenceScreen(source: source),
        ),
      );
    }
    if (node is ProjectRouteNode && node.source != null) {
      return () => Navigator.push<void>(
        context,
        MaterialPageRoute(
          builder: (_) => ManualProjectScreen(
            courseId: widget.course.id,
            project: node.project,
            catalog: catalog,
            controller: widget.controller,
          ),
        ),
      );
    }
    return null;
  }

  bool matches(_OutlineStep step, Set<String> completed) {
    final node = step.node;
    final lesson = node is LessonRouteNode ? node.lesson : null;
    if (chapter != null &&
        step.stage.title != chapter &&
        lesson?.chapter != chapter) {
      return false;
    }
    // Manual sections keep their own documentReads; opening a reading or a
    // project does not complete a guided lesson.
    if (unfinishedOnly && lesson != null && completed.contains(lesson.id)) {
      return false;
    }
    return searchKey(
      '${node.title} ${step.stage.title} ${step.stage.description} '
      '${lesson?.chapter ?? ''} ${lesson?.body ?? ''} '
      '${node is ReadingRouteNode ? '${node.sourceId} ${node.source?['title'] ?? ''}' : ''}',
    ).contains(query);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('Programme', overflow: TextOverflow.ellipsis),
      actions: [
        if (professionalPrograms.containsKey(widget.course.id))
          IconButton(
            key: const Key('outline-portfolio'),
            tooltip: 'Projets et preuves',
            icon: const Icon(Icons.folder_open_outlined),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute<void>(
                builder: (_) => ProfessionalPortfolioScreen(
                  course: widget.course,
                  controller: widget.controller,
                ),
              ),
            ),
          ),
        if (professionalPrograms[widget.course.id] case final program?)
          IconButton(
            key: const Key('course-study-plan'),
            tooltip: 'Préparer ce parcours',
            icon: const Icon(Icons.info_outline),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute<void>(
                builder: (_) => CourseStudyPlanScreen(
                  course: widget.course,
                  program: program,
                ),
              ),
            ),
          ),
      ],
    ),
    body: AnimatedBuilder(
      animation: widget.controller,
      builder: (context, _) => FutureBuilder<ManualCatalog>(
        future: loading,
        builder: (context, snapshot) {
          final course = widget.course;
          final lessons = course.learningLessons;
          final supplementary = course.supplementaryLessons;
          final catalog = snapshot.data;
          final foundationIds = foundationLessonsFor(
            course.id,
          ).map((lesson) => lesson.id).toSet();
          final route = buildLearningRoute(
            course: course,
            foundations: lessons
                .where((lesson) => foundationIds.contains(lesson.id))
                .toList(),
            manualCourse: catalog?.courses[course.id],
            sources: catalog?.sources ?? const {},
          );
          final steps = <_OutlineStep>[];
          for (final stage in route.stages) {
            for (final node in stage.nodes) {
              steps.add(_OutlineStep(stage, node, steps.length + 1));
            }
          }
          if (showSupplementaryPractice && supplementary.isNotEmpty) {
            final stage = LearningRouteStage(
              id: 'supplementary:${course.id}',
              title: 'Pratique complémentaire',
              description:
                  'Approfondis une manipulation au choix. Retrouve ici tes '
                  'anciens carnets et leurs activités enregistrées. '
                  'Ces activités sont facultatives.',
              nodes: supplementary.map(LessonRouteNode.new).toList(),
            );
            for (final node in stage.nodes) {
              steps.add(_OutlineStep(stage, node, steps.length + 1));
            }
          }
          final readingCount = steps
              .where((step) => step.node is ReadingRouteNode)
              .length;
          final projectCount = steps
              .where((step) => step.node is ProjectRouteNode)
              .length;
          final chapters = <String>{};
          for (final step in steps) {
            final node = step.node;
            final name = node is LessonRouteNode
                ? node.lesson.chapter
                : step.stage.title;
            if (name.isNotEmpty) chapters.add(name);
          }
          final completed = widget.controller.data.completed;
          final doneCount = course.completedLearningLessonCount(completed);
          final introduction =
              lessons
                  .where(
                    (lesson) => lesson.id == '${course.id}-zero-introduction',
                  )
                  .firstOrNull ??
              lessons.first;
          final next = course.nextLearningLesson(completed);
          final filtered = steps
              .where((step) => matches(step, completed))
              .toList();
          return LayoutBuilder(
            builder: (context, constraints) {
              final inset = constraints.maxWidth > 880
                  ? (constraints.maxWidth - 840) / 2
                  : 16.0;
              return CustomScrollView(
                key: const Key('outline-lessons'),
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                slivers: [
                  SliverPadding(
                    padding: EdgeInsets.fromLTRB(inset, 16, inset, 24),
                    sliver: SliverToBoxAdapter(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            'TON PARCOURS',
                            style: Theme.of(context).textTheme.titleSmall
                                ?.copyWith(color: muted, letterSpacing: 1.4),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            course.name,
                            style: Theme.of(context).textTheme.headlineMedium,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            course.subtitle,
                            style: const TextStyle(color: muted),
                          ),
                          const SizedBox(height: 24),
                          Panel(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Text(
                                  next == null
                                      ? 'Leçons guidées terminées'
                                      : 'Tes leçons guidées',
                                  style: Theme.of(context).textTheme.titleLarge,
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  '$doneCount/${lessons.length} leçons guidées terminées',
                                ),
                                const SizedBox(height: 12),
                                LinearProgressIndicator(
                                  value: doneCount / lessons.length,
                                  minHeight: 8,
                                  borderRadius: BorderRadius.circular(8),
                                  backgroundColor: outline,
                                  semanticsLabel:
                                      'Progression des leçons guidées',
                                  semanticsValue:
                                      '$doneCount sur ${lessons.length}',
                                ),
                                const SizedBox(height: 20),
                                Text(
                                  next?.title ??
                                      'Retrouve les lectures et les projets dans le programme ci-dessous.',
                                  style: Theme.of(
                                    context,
                                  ).textTheme.titleMedium,
                                ),
                                if (next == introduction) ...[
                                  const SizedBox(height: 12),
                                  const Text(
                                    'Introduction et mode d’emploi : découvre les repères du cours, puis essaie par toi-même. Aucun autre cours à terminer avant de commencer.',
                                    style: TextStyle(color: muted),
                                  ),
                                ],
                                const SizedBox(height: 16),
                                KeyedSubtree(
                                  key: next == introduction || next == null
                                      ? const Key('outline-introduction')
                                      : null,
                                  child: FilledButton.icon(
                                    key: const Key('outline-continue'),
                                    onPressed: () => open(next ?? introduction),
                                    icon: Icon(
                                      next == null
                                          ? Icons.replay_rounded
                                          : Icons.play_arrow_rounded,
                                    ),
                                    label: Text(
                                      next == null
                                          ? 'Revoir les leçons guidées'
                                          : doneCount == 0
                                          ? 'Commencer les leçons guidées'
                                          : 'Continuer les leçons guidées',
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (next != null && next != introduction) ...[
                            const SizedBox(height: 24),
                            Panel(
                              key: const Key('outline-introduction-card'),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  const Icon(
                                    Icons.explore_outlined,
                                    color: green,
                                    size: 28,
                                  ),
                                  const SizedBox(height: 12),
                                  Text(
                                    'Revenir aux premiers pas',
                                    style: Theme.of(
                                      context,
                                    ).textTheme.titleLarge,
                                  ),
                                  const SizedBox(height: 8),
                                  const Text(
                                    'Besoin d’un repère ? Retrouve à quoi sert ce cours, ses mots essentiels et son mode d’emploi.',
                                  ),
                                  const SizedBox(height: 16),
                                  TextButton.icon(
                                    key: const Key('outline-introduction'),
                                    onPressed: () => open(introduction),
                                    icon: const Icon(
                                      Icons.waving_hand_outlined,
                                    ),
                                    label: const Text('Ouvrir l’introduction'),
                                  ),
                                ],
                              ),
                            ),
                          ],
                          const SizedBox(height: 32),
                          Text(
                            'Les étapes du cours',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '${lessons.length} ${course.lessonLabel} · ${course.chapters.length} chapitres',
                            style: const TextStyle(color: muted),
                          ),
                          if (readingCount > 0 || projectCount > 0) ...[
                            const SizedBox(height: 8),
                            Text(
                              '$readingCount lectures · $projectCount projets documentés',
                              key: const Key('outline-reading-count'),
                              style: const TextStyle(color: muted),
                            ),
                            const SizedBox(height: 12),
                            const Text(
                              'Suis les étapes dans l’ordre : premiers pas, lectures de base, ateliers guidés, puis approfondissements et projets. La reprise ci-dessus concerne les leçons guidées. Les lectures se suivent section par section dans chaque manuel, sans XP.',
                            ),
                          ],
                          if (!snapshot.hasData) ...[
                            const SizedBox(height: 16),
                            if (snapshot.hasError)
                              Panel(
                                key: const Key('outline-readings-error'),
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    const Text(
                                      'Les lectures ne sont pas disponibles pour le moment. Les leçons guidées restent accessibles.',
                                    ),
                                    const SizedBox(height: 12),
                                    TextButton(
                                      onPressed: () => setState(
                                        () => loading = ManualCatalog.load(
                                          reload: true,
                                        ),
                                      ),
                                      child: const Text(
                                        'Recharger les lectures',
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            else
                              const Text('Chargement des lectures…'),
                          ],
                          const SizedBox(height: 20),
                          TextField(
                            key: const Key('outline-search'),
                            onChanged: (value) =>
                                setState(() => query = searchKey(value.trim())),
                            decoration: const InputDecoration(
                              prefixIcon: Icon(Icons.search),
                              labelText: 'Rechercher dans ce cours',
                              hintText: 'Une notion, une leçon, un manuel…',
                            ),
                          ),
                          const SizedBox(height: 16),
                          DropdownButtonFormField<String>(
                            key: const Key('outline-chapter'),
                            initialValue: chapters.contains(chapter)
                                ? chapter
                                : null,
                            isExpanded: true,
                            itemHeight: null,
                            decoration: const InputDecoration(
                              labelText: 'Chapitre',
                            ),
                            items: [
                              const DropdownMenuItem(
                                value: null,
                                child: Text('Tous les chapitres'),
                              ),
                              for (final value in chapters)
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
                                setState(() => chapter = value),
                          ),
                          const SizedBox(height: 12),
                          SwitchListTile.adaptive(
                            key: const Key('outline-unfinished'),
                            contentPadding: EdgeInsets.zero,
                            title: const Text('À terminer seulement'),
                            value: unfinishedOnly,
                            onChanged: (value) =>
                                setState(() => unfinishedOnly = value),
                          ),
                          if (supplementary.isNotEmpty) ...[
                            const SizedBox(height: 8),
                            SwitchListTile.adaptive(
                              key: const Key('outline-supplementary'),
                              contentPadding: EdgeInsets.zero,
                              title: const Text('Pratique complémentaire'),
                              subtitle: const Text(
                                'Afficher les activités facultatives et leurs '
                                'anciens carnets. La progression suit les '
                                'leçons principales.',
                              ),
                              value: showSupplementaryPractice,
                              onChanged: (value) => setState(
                                () => showSupplementaryPractice = value,
                              ),
                            ),
                          ],
                          if (readingCount > 0 || projectCount > 0)
                            const Text(
                              'Ce filtre masque les leçons guidées terminées. Les lectures et les projets restent accessibles ; les sections lues se retrouvent dans chaque manuel.',
                              style: TextStyle(color: muted),
                            ),
                          const SizedBox(height: 8),
                          Text(
                            '${filtered.length} étape${filtered.length > 1 ? "s" : ""} affichée${filtered.length > 1 ? "s" : ""}',
                            style: const TextStyle(color: muted),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (filtered.isEmpty)
                    SliverPadding(
                      padding: EdgeInsets.fromLTRB(inset, 0, inset, 24),
                      sliver: const SliverToBoxAdapter(
                        child: Panel(
                          child: Text(
                            'Aucune leçon pour ces filtres. Aucune lecture ni aucun projet ne correspond non plus. Essaie un autre mot ou un autre chapitre.',
                          ),
                        ),
                      ),
                    ),
                  SliverPadding(
                    padding: EdgeInsets.symmetric(horizontal: inset),
                    sliver: SliverList.builder(
                      itemCount: filtered.length,
                      itemBuilder: (context, index) {
                        final step = filtered[index];
                        final node = step.node;
                        final lesson = node is LessonRouteNode
                            ? node.lesson
                            : null;
                        final done =
                            lesson != null && completed.contains(lesson.id);
                        final isNext = lesson != null && lesson.id == next?.id;
                        final startsStage =
                            index == 0 ||
                            filtered[index - 1].stage.id != step.stage.id;
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            if (startsStage) ...[
                              if (index != 0) const SizedBox(height: 20),
                              Text(
                                step.stage.title,
                                key: Key('outline-stage-${step.stage.id}'),
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                              if (step.stage.description.isNotEmpty) ...[
                                const SizedBox(height: 8),
                                Text(
                                  step.stage.description,
                                  style: const TextStyle(color: muted),
                                ),
                              ],
                              const SizedBox(height: 16),
                            ],
                            Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: Panel(
                                key: Key('outline-${lesson?.id ?? node.id}'),
                                padding: 16,
                                onTap: openStep(node, catalog),
                                child: LayoutBuilder(
                                  builder: (context, constraints) {
                                    final stacked =
                                        constraints.maxWidth < 300 ||
                                        MediaQuery.textScalerOf(
                                              context,
                                            ).scale(16) >
                                            20;
                                    final status = Icon(
                                      done
                                          ? Icons.check_circle_rounded
                                          : node is ReadingRouteNode
                                          ? Icons.menu_book_outlined
                                          : node is ProjectRouteNode
                                          ? Icons.construction_outlined
                                          : isNext
                                          ? Icons.play_circle_outline_rounded
                                          : Icons.circle_outlined,
                                      color: done || isNext ? green : muted,
                                      size: 24,
                                    );
                                    final details = Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          node.title,
                                          style: Theme.of(
                                            context,
                                          ).textTheme.titleMedium,
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                          lesson?.supplementaryPractice == true
                                              ? 'Facultatif · ${node.detail}'
                                              : 'Étape ${step.number} · ${node.detail}',
                                          style: const TextStyle(color: muted),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          done
                                              ? 'Terminée'
                                              : isNext
                                              ? 'Prochaine leçon guidée'
                                              : lesson?.supplementaryPractice ==
                                                    true
                                              ? 'Pratique complémentaire · au choix'
                                              : node is ReadingRouteNode
                                              ? node.source == null
                                                    ? 'Lecture indisponible'
                                                    : 'Lecture · suivi dans le manuel'
                                              : node is ProjectRouteNode
                                              ? node.source == null
                                                    ? 'Projet indisponible'
                                                    : 'À réaliser · carnet de projet'
                                              : lesson?.reading != null
                                              ? 'Lecture expliquée'
                                              : lesson?.hasWorkspace == true
                                              ? 'Comprendre et pratiquer'
                                              : 'Explication et quiz',
                                          style: TextStyle(
                                            color: done || isNext
                                                ? green
                                                : muted,
                                            fontSize: 14,
                                          ),
                                        ),
                                      ],
                                    );
                                    if (stacked) {
                                      return Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              status,
                                              const Spacer(),
                                              const Icon(
                                                Icons.chevron_right,
                                                color: muted,
                                                size: 20,
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 12),
                                          details,
                                        ],
                                      );
                                    }
                                    return Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        status,
                                        const SizedBox(width: 12),
                                        Expanded(child: details),
                                        const SizedBox(width: 8),
                                        const Icon(
                                          Icons.chevron_right,
                                          color: muted,
                                          size: 20,
                                        ),
                                      ],
                                    );
                                  },
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                  SliverPadding(
                    padding: EdgeInsets.fromLTRB(inset, 32, inset, 32),
                    sliver: SliverToBoxAdapter(
                      child: Panel(
                        key: const Key('outline-documentation'),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const Icon(
                              Icons.local_library_outlined,
                              color: muted,
                              size: 28,
                            ),
                            const SizedBox(height: 12),
                            Text(
                              'Documentation',
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Retrouve tous les documents de ce cours, leurs sources et leurs notices de licence.',
                            ),
                            if (professionalPrograms[course.id]
                                case final program?) ...[
                              const SizedBox(height: 16),
                              ExpansionTile(
                                tilePadding: EdgeInsets.zero,
                                title: const Text('Références du parcours'),
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 12,
                                    ),
                                    child: SelectableText(program.reference),
                                  ),
                                ],
                              ),
                            ],
                            const SizedBox(height: 16),
                            OutlinedButton.icon(
                              key: const Key('outline-manual-path'),
                              onPressed: () => openCourseDocumentation(
                                context,
                                course,
                                widget.controller,
                              ),
                              icon: const Icon(Icons.menu_book_outlined),
                              label: const Text('Ouvrir la documentation'),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    ),
  );
}

class _OutlineStep {
  const _OutlineStep(this.stage, this.node, this.number);

  final LearningRouteStage stage;
  final LearningRouteNode node;
  final int number;
}

class CourseStudyPlanScreen extends StatelessWidget {
  const CourseStudyPlanScreen({
    super.key,
    required this.course,
    required this.program,
  });
  final Course course;
  final ProfessionalProgram program;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text('Préparer ${course.name}', overflow: TextOverflow.ellipsis),
    ),
    body: ListView(
      key: const Key('study-plan-content'),
      padding: const EdgeInsets.all(20),
      children: [
        SectionTitle('Avant de commencer', subtitle: course.subtitle),
        Text('Prérequis', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 8),
        const Text(
          'Aucun autre cours à terminer. L’introduction et les premiers pas reprennent les repères nécessaires avant les activités plus avancées.',
        ),
        if (program.prerequisites.isNotEmpty) ...[
          const SizedBox(height: 12),
          Text(
            'Repères que tu retrouveras dans ce parcours : ${program.prerequisites.map((id) => coursesById[id]?.name ?? id).join(', ')}.',
            style: const TextStyle(color: muted),
          ),
        ],
        const SizedBox(height: 24),
        Text('Environnement', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 8),
        Text(program.environment),
        const SizedBox(height: 24),
        Text(
          'Projet : ${program.project}',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 12),
        for (final requirement in program.requirements)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Text('• $requirement'),
          ),
        if (professionalStudyCourseIds.contains(course.id)) ...[
          const SizedBox(height: 12),
          const Panel(
            child: Text(
              'Chaque notion possède une leçon principale et un carnet commun. '
              'Lecture, reconstruction, cas limite, diagnostic, tests et '
              'intégration y sont proposés en sous-étapes selon les besoins '
              'de ta production. La pratique complémentaire du programme '
              'permet d’approfondir une manipulation au choix. Exécute ou '
              'simule ta production, puis fais-la relire pour en vérifier '
              'la qualité.',
            ),
          ),
        ],
        const SizedBox(height: 24),
        const Text(
          'La progression suit les leçons principales terminées. '
          'Consigne les versions, commandes, résultats et limites de tes '
          'essais ; la qualité de la production se vérifie par les essais '
          'et la revue.',
          style: TextStyle(color: muted),
        ),
      ],
    ),
  );
}
