import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../data/catalog.dart';
import '../data/progress.dart';
import '../data/learning_paths.dart';
import '../data/assessment.dart';
import 'lesson_screen.dart';
import 'theme.dart';
import 'course_catalog.dart';
import 'course_outline.dart';
import 'backup_screen.dart';
import 'professional_portfolio.dart';
import 'practice_modes.dart';

class LearningHome extends StatefulWidget {
  const LearningHome({super.key, required this.controller});
  final LearningController controller;
  @override
  State<LearningHome> createState() => _LearningHomeState();
}

class _LearningHomeState extends State<LearningHome> {
  int tab = 0;
  final ScrollController navigationScrollController = ScrollController();
  LearningController get controller => widget.controller;
  static const navigation = <({String label, IconData icon, Color color})>[
    (label: 'Parcours', icon: Icons.route_rounded, color: Color(0xFFD5B26D)),
    (
      label: 'Entraînement',
      icon: Icons.fitness_center_rounded,
      color: Color(0xFFF2AE2C),
    ),
    (label: 'Missions', icon: Icons.flag_rounded, color: Color(0xFFF38A48)),
    (
      label: 'Ligue',
      icon: Icons.emoji_events_rounded,
      color: Color(0xFFFFCD37),
    ),
    (
      label: 'Personnalisation',
      icon: Icons.storefront_rounded,
      color: Color(0xFFEA8561),
    ),
    (label: 'Guide', icon: Icons.smart_toy_outlined, color: Color(0xFFAF83D7)),
    (label: 'Plus', icon: Icons.more_horiz_rounded, color: Color(0xFF2BCDB1)),
  ];

  @override
  void dispose() {
    navigationScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: controller,
    builder: (context, _) => Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 16,
                runSpacing: 8,
                children: [
                  IconButton(
                    tooltip: 'Choisir un parcours',
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute<void>(
                        builder: (_) => CatalogScreen(controller: controller),
                      ),
                    ),
                    icon: const Icon(
                      Icons.route_outlined,
                      color: Color(0xFFF4B22F),
                    ),
                  ),
                  _stat(
                    '${controller.streak}',
                    Icons.local_fire_department_rounded,
                    const Color(0xFFF57732),
                    'Jours de série',
                  ),
                  _stat(
                    '${controller.data.xp}',
                    Icons.diamond_rounded,
                    const Color(0xFFFFC527),
                    'Points d’expérience',
                  ),
                  _stat(
                    '∞',
                    Icons.bolt_rounded,
                    const Color(0xFF9E85DC),
                    'Énergie illimitée',
                  ),
                ],
              ),
            ),
            Expanded(
              child: switch (tab) {
                0 => PathScreen(controller: controller),
                1 => TrainingScreen(controller: controller),
                2 => MissionScreen(controller: controller),
                3 => LeagueScreen(controller: controller),
                4 => PersonalizationScreen(controller: controller),
                5 => GuideScreen(controller: controller),
                _ => MoreScreen(controller: controller),
              },
            ),
            Container(
              decoration: const BoxDecoration(
                border: Border(top: BorderSide(color: outline, width: 2)),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              child: Scrollbar(
                controller: navigationScrollController,
                thumbVisibility: true,
                child: SingleChildScrollView(
                  controller: navigationScrollController,
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      for (var i = 0; i < navigation.length; i++) ...[
                        Tooltip(
                          message: navigation[i].label,
                          child: Semantics(
                            button: true,
                            selected: i == tab,
                            label: navigation[i].label,
                            child: InkWell(
                              key: Key('nav-$i'),
                              borderRadius: BorderRadius.circular(12),
                              onTap: () => setState(() => tab = i),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 160),
                                curve: Curves.easeOut,
                                constraints: const BoxConstraints(
                                  minHeight: 48,
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: i == tab
                                      ? surface
                                      : Colors.transparent,
                                  border: Border.all(
                                    color: i == tab
                                        ? Theme.of(context).colorScheme.primary
                                        : Colors.transparent,
                                    width: 1.5,
                                  ),
                                ),
                                child: ExcludeSemantics(
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        navigation[i].icon,
                                        size: 22,
                                        color: navigation[i].color,
                                      ),
                                      const SizedBox(width: 8),
                                      Text(
                                        navigation[i].label,
                                        style: Theme.of(context)
                                            .textTheme
                                            .labelLarge
                                            ?.copyWith(
                                              color: i == tab
                                                  ? Theme.of(
                                                      context,
                                                    ).colorScheme.onSurface
                                                  : muted,
                                              fontWeight: i == tab
                                                  ? FontWeight.w700
                                                  : FontWeight.w500,
                                            ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        if (i < navigation.length - 1) const SizedBox(width: 8),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );

  Widget _stat(String text, IconData icon, Color color, String label) =>
      Semantics(
        label: '$label : $text',
        child: ExcludeSemantics(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                text,
                style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.w700,
                  fontSize: 18,
                ),
              ),
              const SizedBox(width: 6),
              Icon(icon, color: color, size: 28),
            ],
          ),
        ),
      );
}

void openLesson(
  BuildContext context,
  LearningController controller,
  Lesson lesson,
) {
  Navigator.push(
    context,
    MaterialPageRoute<void>(
      builder: (_) => LessonScreen(lesson: lesson, controller: controller),
    ),
  );
}

class PathScreen extends StatelessWidget {
  const PathScreen({super.key, required this.controller});
  final LearningController controller;
  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: controller,
    builder: (context, _) {
      final course = controller.course;
      final lessons = course.learningLessons;
      final completed = course.completedLearningLessonCount(
        controller.data.completed,
      );
      final introduction =
          lessons
              .where((lesson) => lesson.id == '${course.id}-zero-introduction')
              .firstOrNull ??
          lessons.first;
      final next = course.nextLearningLesson(controller.data.completed);
      final continuation = next == null
          ? controller.nextLessonAfter(lessons.last.id)
          : null;
      final path = controller.learningPath;
      final allDone =
          next == null &&
          controller.completedLearningLessonCount ==
              controller.learningLessonCount;
      return LayoutBuilder(
        builder: (context, constraints) => ListView(
          key: const Key('home-path'),
          padding: EdgeInsets.symmetric(
            horizontal: constraints.maxWidth > 840
                ? (constraints.maxWidth - 800) / 2
                : 20,
            vertical: 20,
          ),
          children: [
            if (controller.learningPath case final path?) ...[
              Text(
                path.name,
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(color: muted),
              ),
              const SizedBox(height: 16),
            ],
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: Color(course.color).withValues(alpha: .12),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  alignment: Alignment.center,
                  child: Icon(
                    Icons.route_rounded,
                    color: Color(course.color),
                    size: 28,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'TON COURS',
                        style: TextStyle(
                          color: muted,
                          fontSize: 12,
                          letterSpacing: 1.4,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        course.name,
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(course.subtitle, style: const TextStyle(color: muted)),
            const SizedBox(height: 24),
            Panel(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    allDone
                        ? 'Bravo, les ${courses.length} cours sont terminés !'
                        : next == null && path != null && continuation == null
                        ? 'Parcours terminé · ${path.name}'
                        : next == null
                        ? 'Bravo, leçons guidées terminées !'
                        : completed == 0
                        ? 'Tout commence ici'
                        : 'On continue ?',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    next?.title ??
                        'Les leçons guidées sont terminées. Passe aux projets et à leurs jalons, ou consulte les lectures du programme.',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  if (next == introduction) ...[
                    const SizedBox(height: 12),
                    const Text(
                      'Première étape : découvre le cours et son mode d’emploi. Aucun autre cours à terminer avant de te lancer.',
                      style: TextStyle(color: muted),
                    ),
                  ],
                  const SizedBox(height: 20),
                  LinearProgressIndicator(
                    value: completed / lessons.length,
                    minHeight: 8,
                    borderRadius: BorderRadius.circular(8),
                    backgroundColor: outline,
                    semanticsLabel: 'Progression des leçons guidées',
                    semanticsValue: '$completed sur ${lessons.length}',
                  ),
                  const SizedBox(height: 12),
                  Text(
                    '$completed/${lessons.length} leçons guidées terminées',
                    style: const TextStyle(color: muted),
                  ),
                  const SizedBox(height: 24),
                  if (next == null &&
                      professionalPrograms.containsKey(course.id)) ...[
                    _MilestoneSummary(controller: controller, course: course),
                    if (continuation != null)
                      FilledButton.icon(
                        key: const Key('home-next-course'),
                        onPressed: () async {
                          final saved = await reportAction(
                            context,
                            () => controller.selectCourse(
                              continuation.course.id,
                              pathId: path?.id,
                            ),
                          );
                          if (saved && context.mounted) {
                            openLesson(
                              context,
                              controller,
                              continuation.lesson,
                            );
                          }
                        },
                        icon: const Icon(Icons.arrow_forward),
                        label: Text(
                          'Poursuivre avec ${continuation.course.name}',
                        ),
                      )
                    else
                      OutlinedButton.icon(
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute<void>(
                            builder: (_) =>
                                CatalogScreen(controller: controller),
                          ),
                        ),
                        icon: const Icon(Icons.explore_outlined),
                        label: const Text('Explorer les parcours'),
                      ),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      key: const Key('home-final-projects'),
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder: (_) => ProfessionalPortfolioScreen(
                            course: course,
                            controller: controller,
                          ),
                        ),
                      ),
                      icon: const Icon(Icons.flag_outlined),
                      label: const Text('Passer aux projets et aux jalons'),
                    ),
                    const SizedBox(height: 12),
                  ],
                  FilledButton.icon(
                    key: const Key('home-continue'),
                    onPressed: () =>
                        openLesson(context, controller, next ?? introduction),
                    icon: Icon(
                      next == null
                          ? Icons.replay_rounded
                          : Icons.play_arrow_rounded,
                    ),
                    label: Text(
                      next == null
                          ? 'Revoir les leçons guidées'
                          : completed == 0
                          ? 'Commencer le cours'
                          : 'Continuer le cours',
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Panel(
              key: const Key('course-outline'),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (_) => CourseOutlineScreen(
                    course: course,
                    controller: controller,
                  ),
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.list_alt_rounded, color: muted),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Voir le programme',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Retrouve une notion ou choisis une étape à revoir.',
                          style: TextStyle(color: muted),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(Icons.chevron_right, color: muted),
                ],
              ),
            ),
            const SizedBox(height: 24),
            if (next != null)
              Panel(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Tu débutes ? Bienvenue.',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Lis une explication, explore l’exemple, puis essaie par toi-même. Tu peux modifier ton code, te tromper et recommencer à ton rythme.',
                    ),
                    if (next != introduction) ...[
                      const SizedBox(height: 16),
                      TextButton.icon(
                        key: const Key('home-introduction'),
                        onPressed: () =>
                            openLesson(context, controller, introduction),
                        icon: const Icon(Icons.explore_outlined),
                        label: const Text('Introduction et mode d’emploi'),
                      ),
                    ],
                  ],
                ),
              ),
            const SizedBox(height: 20),
            TextButton.icon(
              key: const Key('legacy-activities'),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (_) => Scaffold(
                    appBar: AppBar(title: const Text('Parcours visuel')),
                    body: LegacyPathScreen(controller: controller),
                  ),
                ),
              ),
              icon: const Icon(Icons.route_outlined),
              label: const Text('Explorer le parcours visuel'),
            ),
            const SizedBox(height: 12),
          ],
        ),
      );
    },
  );
}

class _MilestoneSummary extends StatelessWidget {
  const _MilestoneSummary({required this.controller, required this.course});
  final LearningController controller;
  final Course course;

  @override
  Widget build(BuildContext context) {
    final projects = capstoneProjects.where((p) => p.courseId == course.id);
    return Column(
      children: [
        for (final p in projects)
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(p.title.split(' · ').first),
            subtitle: Text(
              '${controller.data.portfolios[p.id]?.documentedCount(p) ?? 0}/${p.criteria.length} preuves renseignées',
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute<void>(
                builder: (_) =>
                    ProjectEvidenceScreen(project: p, controller: controller),
              ),
            ),
          ),
        const SizedBox(height: 12),
      ],
    );
  }
}

class LegacyPathScreen extends StatelessWidget {
  const LegacyPathScreen({super.key, required this.controller});
  final LearningController controller;
  @override
  Widget build(BuildContext context) {
    final course = controller.course;
    final lessons = course.learningLessons;
    final next =
        course.nextLearningLesson(controller.data.completed) ?? lessons.first;
    final path = controller.learningPath;
    final complete = lessons.every(
      (lesson) => controller.data.completed.contains(lesson.id),
    );
    if (MediaQuery.sizeOf(context).width < 400 ||
        MediaQuery.textScalerOf(context).scale(16) > 20) {
      return CustomScrollView(
        key: const Key('visual-path-content'),
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 24, 16, 24),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SectionTitle(course.name, subtitle: course.subtitle),
                  Text(
                    complete
                        ? 'Module terminé · Revoir les leçons'
                        : next.title,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    key: const Key('home-manual-path'),
                    onPressed: () => openLesson(context, controller, next),
                    icon: const Icon(Icons.play_arrow_rounded),
                    label: const Text('Continuer le cours'),
                  ),
                  if (path != null) ...[
                    const SizedBox(height: 24),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(path.name),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder: (_) => LearningPathScreen(
                            path: path,
                            controller: controller,
                          ),
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(height: 24),
                  OutlinedButton.icon(
                    key: const Key('course-outline'),
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute<void>(
                        builder: (_) => CourseOutlineScreen(
                          course: course,
                          controller: controller,
                        ),
                      ),
                    ),
                    icon: const Icon(Icons.list_alt_rounded),
                    label: const Text('Voir le programme'),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    '${math.min(controller.todayCount, 3)}/3 aujourd’hui',
                    style: const TextStyle(color: muted),
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverList.builder(
              itemCount: lessons.length,
              itemBuilder: (context, index) {
                final lesson = lessons[index];
                final done = controller.data.completed.contains(lesson.id);
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Panel(
                    key: Key('lesson-${lesson.id}'),
                    onTap: () => openLesson(context, controller, lesson),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomPaint(
                          painter: _HexPainter(
                            done
                                ? green
                                : lesson == next
                                ? Theme.of(context).colorScheme.primary
                                : muted,
                          ),
                          child: SizedBox(
                            width: 64,
                            height: 88,
                            child: Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: Icon(
                                done ? Icons.check_rounded : Icons.code_rounded,
                                color: background,
                                size: 28,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          lesson.title,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Étape ${index + 1} · ${done
                              ? "Terminée"
                              : lesson == next
                              ? "Prochaine étape"
                              : "Disponible"}',
                          style: TextStyle(
                            color: done || lesson == next ? green : muted,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SliverPadding(
            padding: EdgeInsets.fromLTRB(16, 16, 16, 32),
            sliver: SliverToBoxAdapter(
              child: Text(
                'Toutes les leçons sont accessibles gratuitement. Reviens quand tu veux, à ton rythme.',
                style: TextStyle(color: muted),
              ),
            ),
          ),
        ],
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(18, 0, 18, 8),
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  key: const Key('home-manual-path'),
                  onPressed: () => openLesson(context, controller, next),
                  icon: const Icon(Icons.play_arrow_rounded),
                  label: const Text('Continuer le cours'),
                ),
              ),
            ],
          ),
        ),
        if (path != null)
          ListTile(
            dense: true,
            leading: const Icon(Icons.route_rounded, color: green),
            title: Text(path.name),
            subtitle: Text(
              '${path.learningLessons.where((lesson) => controller.data.completed.contains(lesson.id)).length}/${path.learningLessons.length} leçons validées',
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute<void>(
                builder: (_) =>
                    LearningPathScreen(path: path, controller: controller),
              ),
            ),
          ),
        InkWell(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute<void>(
              builder: (_) => CatalogScreen(controller: controller),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 6, 14, 16),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${course.name} › ${course.chapters.isEmpty ? "Les fondamentaux" : "${lessons.length} ${course.lessonLabel}"}',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.primary,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        complete
                            ? 'Module terminé · Revoir les leçons'
                            : next.title,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right, color: muted),
              ],
            ),
          ),
        ),
        if (course.chapters.isNotEmpty)
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 0, 18, 10),
            child: OutlinedButton.icon(
              key: const Key('course-outline'),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (_) => CourseOutlineScreen(
                    course: course,
                    controller: controller,
                  ),
                ),
              ),
              icon: const Icon(Icons.list_alt),
              label: Text('PROGRAMME · ${course.chapters.length} CHAPITRES'),
            ),
          ),
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
          child: Panel(
            padding: 10,
            child: Row(
              children: [
                const Icon(Icons.track_changes_rounded, color: green),
                const SizedBox(width: 10),
                for (var i = 0; i < 3; i++)
                  Expanded(
                    child: Container(
                      height: 8,
                      margin: const EdgeInsets.only(right: 5),
                      decoration: BoxDecoration(
                        color: controller.todayCount > i ? green : outline,
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                  ),
                const SizedBox(width: 8),
                Text(
                  '${math.min(controller.todayCount, 3)}/3 aujourd’hui',
                  style: const TextStyle(color: muted, fontSize: 12),
                ),
              ],
            ),
          ),
        ),
        const Divider(height: 2, thickness: 2),
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth;
              final positions = List<Offset>.generate(
                lessons.length,
                (i) => Offset(
                  width * (.5 + .20 * math.sin(i * 1.8)),
                  72 + i * 150.0,
                ),
              );
              return SingleChildScrollView(
                key: ValueKey(course.id),
                child: SizedBox(
                  height: lessons.length * 150.0 + 110,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: CustomPaint(
                          painter: _PathPainter(
                            positions,
                            controller.data.completed,
                            lessons,
                          ),
                        ),
                      ),
                      for (var i = 0; i < positions.length; i++)
                        Positioned(
                          left: positions[i].dx - 55,
                          top: positions[i].dy - 40,
                          width: 110,
                          child: Column(
                            children: [
                              Semantics(
                                label:
                                    '${lessons[i].title}, ${controller.data.completed.contains(lessons[i].id) ? "terminée" : "disponible"}',
                                button: true,
                                child: InkWell(
                                  key: Key('lesson-${lessons[i].id}'),
                                  borderRadius: BorderRadius.circular(28),
                                  onTap: () => openLesson(
                                    context,
                                    controller,
                                    lessons[i],
                                  ),
                                  child: ExcludeSemantics(
                                    child: CustomPaint(
                                      painter: _HexPainter(
                                        controller.data.completed.contains(
                                              lessons[i].id,
                                            )
                                            ? green
                                            : lessons[i] == next
                                            ? Theme.of(
                                                context,
                                              ).colorScheme.primary
                                            : const Color(0xFF555F61),
                                      ),
                                      child: SizedBox(
                                        width: 86,
                                        height: 88,
                                        child: Padding(
                                          padding: const EdgeInsets.only(
                                            bottom: 8,
                                          ),
                                          child: Icon(
                                            controller.data.completed.contains(
                                                  lessons[i].id,
                                                )
                                                ? Icons.check_rounded
                                                : i == positions.length - 1
                                                ? Icons.emoji_events_outlined
                                                : Icons.code_rounded,
                                            color: Colors.white,
                                            size: 33,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 9),
                              Text(
                                lessons[i].title,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: lessons[i] == next
                                      ? Theme.of(context).colorScheme.primary
                                      : muted,
                                ),
                              ),
                            ],
                          ),
                        ),
                      Positioned(
                        bottom: 18,
                        left: 20,
                        right: 20,
                        child: const Text(
                          'Toutes les leçons sont accessibles gratuitement.\nReviens quand tu veux, à ton rythme.',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: muted, fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _PathPainter extends CustomPainter {
  _PathPainter(this.points, this.completed, this.lessons);
  final List<Offset> points;
  final Set<String> completed;
  final List<Lesson> lessons;
  @override
  void paint(Canvas canvas, Size size) {
    for (var i = 1; i < points.length; i++) {
      final a = points[i - 1], b = points[i];
      final path = Path()
        ..moveTo(a.dx, a.dy)
        ..cubicTo(a.dx, a.dy + 80, b.dx, b.dy - 80, b.dx, b.dy);
      canvas.drawPath(
        path,
        Paint()
          ..color = completed.contains(lessons[i - 1].id)
              ? const Color(0xFF398D6B)
              : outline
          ..style = PaintingStyle.stroke
          ..strokeWidth = 10
          ..strokeCap = StrokeCap.round,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _PathPainter oldDelegate) => true;
}

class _HexPainter extends CustomPainter {
  _HexPainter(this.color);
  final Color color;
  Path hex(Size size, double dy) => Path()
    ..moveTo(size.width * .5, dy + 2)
    ..lineTo(size.width - 5, dy + 18)
    ..quadraticBezierTo(size.width, dy + 21, size.width - 3, dy + 28)
    ..lineTo(size.width - 3, dy + 53)
    ..quadraticBezierTo(size.width - 2, dy + 59, size.width - 9, dy + 62)
    ..lineTo(size.width * .5 + 5, dy + 77)
    ..quadraticBezierTo(size.width * .5, dy + 80, size.width * .5 - 5, dy + 77)
    ..lineTo(9, dy + 62)
    ..quadraticBezierTo(2, dy + 59, 3, dy + 53)
    ..lineTo(3, dy + 28)
    ..quadraticBezierTo(0, dy + 21, 5, dy + 18)
    ..close();
  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawPath(
      hex(size, 8),
      Paint()..color = Color.lerp(color, Colors.black, .55)!,
    );
    canvas.drawPath(hex(size, 0), Paint()..color = color);
    canvas.drawPath(
      hex(size, 0),
      Paint()
        ..color = Colors.white.withValues(alpha: .12)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
  }

  @override
  bool shouldRepaint(covariant _HexPainter oldDelegate) =>
      oldDelegate.color != color;
}

class TrainingScreen extends StatelessWidget {
  const TrainingScreen({super.key, required this.controller});
  final LearningController controller;
  @override
  Widget build(BuildContext context) {
    final mistakes = controller.data.mistakes
        .map((id) => lessonsById[id])
        .whereType<Lesson>()
        .toList();
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const SectionTitle(
          'Entraînement',
          subtitle:
              'Pratique autant que tu veux. Chaque erreur devient une occasion de progresser.',
        ),
        Panel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(
                Icons.fitness_center_rounded,
                color: Color(0xFFF2AE2C),
                size: 48,
              ),
              const SizedBox(height: 18),
              Text(
                'Ta pratique personnalisée',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 10),
              Text(
                mistakes.isEmpty
                    ? 'Aucune erreur à revoir pour le moment. Reprends une leçon ou découvre un nouveau sujet.'
                    : '${mistakes.length} leçon(s) à revoir d’après tes réponses.',
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () => openLesson(
                    context,
                    controller,
                    mistakes.isNotEmpty
                        ? mistakes.first
                        : controller.course.nextLearningLesson(
                                controller.data.completed,
                              ) ??
                              controller.course.learningLessons.first,
                  ),
                  child: const Text('COMMENCER À PRATIQUER'),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        PracticeModes(controller: controller),
        const SizedBox(height: 16),
        OutlinedButton.icon(
          key: const Key('training-course-outline'),
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute<void>(
              builder: (_) => CourseOutlineScreen(
                course: controller.course,
                controller: controller,
              ),
            ),
          ),
          icon: const Icon(Icons.route_outlined),
          label: const Text('Choisir une étape à pratiquer'),
        ),
        const SizedBox(height: 28),
        Text(
          mistakes.isEmpty ? 'Revoir les fondamentaux' : 'Mes erreurs à revoir',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 12),
        for (final lesson
            in mistakes.isNotEmpty
                ? mistakes
                : controller.course.learningLessons)
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.replay_rounded, color: green),
            title: Text(lesson.title),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => openLesson(context, controller, lesson),
          ),
        const SizedBox(height: 20),
        const Text(
          'Un exercice rapporte 20 XP à sa première validation. Les lectures ne rapportent pas de XP. Refaire une étape est libre.',
          style: TextStyle(color: muted, fontSize: 13),
        ),
      ],
    );
  }
}

class MissionScreen extends StatelessWidget {
  const MissionScreen({super.key, required this.controller});
  final LearningController controller;
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(20),
    children: [
      const SectionTitle(
        'Missions quotidiennes',
        subtitle: 'Des objectifs simples, sans énergie à acheter.',
      ),
      DailyChallenge(controller: controller),
      const SizedBox(height: 16),
      for (final target in [1, 2, 3])
        Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Panel(
            child: Row(
              children: [
                Icon(
                  controller.todayCount >= target
                      ? Icons.check_circle_rounded
                      : Icons.flag_outlined,
                  color: controller.todayCount >= target
                      ? green
                      : const Color(0xFFFFCD37),
                  size: 36,
                ),
                const SizedBox(width: 18),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Valider $target activité${target > 1 ? "s" : ""}',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 10),
                      LinearProgressIndicator(
                        value: math.min(controller.todayCount / target, 1),
                        color: green,
                        backgroundColor: outline,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '${math.min(controller.todayCount, target)}/$target aujourd’hui',
                        style: const TextStyle(color: muted),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      const Text(
        'Les objectifs suivent la date locale du téléphone. Une même activité compte une seule fois par jour, y compris en pratique complémentaire.',
        style: TextStyle(color: muted),
      ),
    ],
  );
}

class LeagueScreen extends StatelessWidget {
  const LeagueScreen({super.key, required this.controller});
  final LearningController controller;
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(20),
    children: [
      const SectionTitle(
        'Ta progression',
        subtitle: 'Avance à ton rythme et mesure ce que tu as appris.',
      ),
      Panel(
        child: Column(
          children: [
            const Icon(
              Icons.emoji_events_rounded,
              size: 72,
              color: Color(0xFFFFCD37),
            ),
            const SizedBox(height: 16),
            Text(
              '${controller.data.xp} XP',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 8),
            Text(
              '${controller.completedLearningLessonCount} leçons validées · ${controller.streak} jours de série',
            ),
          ],
        ),
      ),
      const SizedBox(height: 24),
      for (final course in courses)
        ListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(course.name),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 10),
            child: LinearProgressIndicator(
              value:
                  course.learningLessons
                      .where(
                        (lesson) =>
                            controller.data.completed.contains(lesson.id),
                      )
                      .length /
                  course.learningLessons.length,
              color: Color(course.color),
              backgroundColor: outline,
            ),
          ),
          trailing: Text(
            '${course.completedLearningLessonCount(controller.data.completed)}/${course.learningLessons.length}',
          ),
        ),
      const SizedBox(height: 24),
      const Text(
        'Le classement en ligne, les amis et les escouades ne sont pas encore connectés dans cette version.',
        style: TextStyle(color: muted),
      ),
    ],
  );
}

class PersonalizationScreen extends StatelessWidget {
  const PersonalizationScreen({super.key, required this.controller});
  final LearningController controller;
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(20),
    children: [
      const SectionTitle(
        'À ton image',
        subtitle: 'Tous les thèmes sont gratuits. Aucun coffre à acheter.',
      ),
      Panel(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Couleur de l’interface',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 20),
            Wrap(
              spacing: 14,
              runSpacing: 14,
              children: [
                for (final color in [
                  0xFF26AFE4,
                  0xFF00B681,
                  0xFFB894F2,
                  0xFFF5A142,
                ])
                  Semantics(
                    label:
                        'Thème ${color == 0xFF26AFE4
                            ? "bleu"
                            : color == 0xFF00B681
                            ? "vert"
                            : color == 0xFFB894F2
                            ? "violet"
                            : "orange"}',
                    selected: controller.data.accent == color,
                    button: true,
                    child: InkWell(
                      onTap: () => reportAction(
                        context,
                        () => controller.selectAccent(color),
                      ),
                      borderRadius: BorderRadius.circular(30),
                      child: CircleAvatar(
                        radius: 27,
                        backgroundColor: Color(color),
                        child: controller.data.accent == color
                            ? const Icon(Icons.check, color: Colors.black)
                            : null,
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
      const SizedBox(height: 20),
      Panel(
        child: Row(
          children: [
            const Icon(Icons.all_inclusive, color: green, size: 38),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                'Énergie illimitée\nAccès libre aux ${controller.learningLessonCount} leçons et à la pratique complémentaire.',
              ),
            ),
          ],
        ),
      ),
    ],
  );
}

class GuideScreen extends StatefulWidget {
  const GuideScreen({super.key, required this.controller});
  final LearningController controller;
  @override
  State<GuideScreen> createState() => _GuideScreenState();
}

class _GuideScreenState extends State<GuideScreen> {
  String query = '';
  @override
  Widget build(BuildContext context) {
    final found = lessonsById.values
        .where(
          (lesson) =>
              !lesson.supplementaryPractice &&
              '${lesson.title} ${lesson.body}'.toLowerCase().contains(query),
        )
        .toList();
    return CustomScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
          sliver: SliverToBoxAdapter(
            child: Column(
              children: [
                const SectionTitle(
                  'Ton guide de code',
                  subtitle:
                      'Retrouve une explication dans les leçons, même hors connexion.',
                ),
                TextField(
                  onChanged: (value) =>
                      setState(() => query = value.toLowerCase().trim()),
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.search),
                    hintText: 'Listes, variables, liens…',
                  ),
                ),
              ],
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          sliver: SliverList.builder(
            itemCount: found.length,
            itemBuilder: (context, index) {
              final lesson = found[index];
              return ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.menu_book_outlined, color: green),
                title: Text(lesson.title),
                subtitle: Text(
                  lesson.body,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                onTap: () => openLesson(context, widget.controller, lesson),
              );
            },
          ),
        ),
        if (found.isEmpty)
          const SliverPadding(
            padding: EdgeInsets.all(20),
            sliver: SliverToBoxAdapter(
              child: Text('Aucune fiche trouvée. Essaie un autre mot.'),
            ),
          ),
        const SliverPadding(
          padding: EdgeInsets.all(20),
          sliver: SliverToBoxAdapter(
            child: Text(
              'Ce guide recherche les fiches locales. L’assistant conversationnel IA sera une fonctionnalité distincte à développer.',
              style: TextStyle(color: muted),
            ),
          ),
        ),
      ],
    );
  }
}

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key, required this.controller});
  final LearningController controller;
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(20),
    children: [
      const SectionTitle(
        'Plus',
        subtitle: 'Tes outils pour apprendre et créer.',
      ),
      PracticeModes(controller: controller),
      const SizedBox(height: 16),
      for (final item
          in <({String title, String subtitle, IconData icon, Widget screen})>[
            (
              title: 'Tous les parcours',
              subtitle:
                  '${courses.length} cours et ${learningPaths.length} parcours de spécialité',
              icon: Icons.route_rounded,
              screen: CatalogScreen(controller: controller),
            ),
            (
              title: 'Mes projets',
              subtitle: 'Créer et conserver des pages HTML / CSS',
              icon: Icons.folder_open_rounded,
              screen: ProjectsScreen(controller: controller),
            ),
            (
              title: 'Cartes de savoir',
              subtitle: 'Une collection à découvrir sans quota',
              icon: Icons.style_outlined,
              screen: KnowledgeScreen(controller: controller),
            ),
            (
              title: 'Mon profil',
              subtitle: 'Progression conservée sur ce téléphone',
              icon: Icons.person_outline,
              screen: ProfileScreen(controller: controller),
            ),
            (
              title: 'Sauvegarde et restauration',
              subtitle: 'Exporter et fusionner progression, code et dossiers',
              icon: Icons.save_alt,
              screen: BackupScreen(controller: controller),
            ),
          ])
        Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: Panel(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute<void>(builder: (_) => item.screen),
            ),
            child: Row(
              children: [
                Icon(
                  item.icon,
                  color: Theme.of(context).colorScheme.primary,
                  size: 30,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(item.subtitle, style: const TextStyle(color: muted)),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right),
              ],
            ),
          ),
        ),
      const SizedBox(height: 16),
      const Text(
        'CODE LIBRE DEV · HORS CONNEXION',
        style: TextStyle(color: muted, fontSize: 12, letterSpacing: 1.5),
      ),
      const SizedBox(height: 8),
      const Text(
        'Application indépendante et gratuite. Les fonctions sociales et l’assistant IA ne sont pas encore disponibles. Aucun compte Coddy n’est utilisé.',
        style: TextStyle(color: muted, fontSize: 13),
      ),
    ],
  );
}

class ProjectsScreen extends StatefulWidget {
  const ProjectsScreen({super.key, required this.controller});
  final LearningController controller;
  @override
  State<ProjectsScreen> createState() => _ProjectsScreenState();
}

class _ProjectsScreenState extends State<ProjectsScreen> {
  Future<void> create() async {
    final input = TextEditingController();
    String? error;
    final name = await showDialog<String>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, update) => AlertDialog(
          title: const Text('Nouveau projet'),
          content: TextField(
            controller: input,
            autofocus: true,
            maxLength: 60,
            decoration: InputDecoration(
              labelText: 'Nom du projet',
              errorText: error,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('ANNULER'),
            ),
            FilledButton(
              onPressed: () {
                final name = input.text.trim();
                if (name.isEmpty ||
                    widget.controller.data.projects.containsKey(name)) {
                  update(
                    () => error = name.isEmpty
                        ? 'Choisis un nom.'
                        : 'Ce projet existe déjà.',
                  );
                  return;
                }
                Navigator.pop(context, name);
              },
              child: const Text('CRÉER'),
            ),
          ],
        ),
      ),
    );
    // The dialog route may still animate with its text field attached.
    if (!mounted || name == null) return;
    final saved = await reportAction(
      context,
      () => widget.controller.project(
        name,
        '<!doctype html>\n<html lang="fr">\n<head>\n  <meta charset="utf-8">\n  <style>body { font-family: sans-serif; padding: 24px; }</style>\n</head>\n<body>\n  <h1>Mon projet</h1>\n  <p>Tout commence ici.</p>\n</body>\n</html>',
      ),
    );
    if (saved && mounted) {
      await Navigator.push(
        context,
        MaterialPageRoute<void>(
          builder: (_) =>
              ProjectEditor(name: name, controller: widget.controller),
        ),
      );
    }
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Mes projets')),
    floatingActionButton: FloatingActionButton.extended(
      onPressed: create,
      icon: const Icon(Icons.add),
      label: const Text('Nouveau projet'),
    ),
    body: AnimatedBuilder(
      animation: widget.controller,
      builder: (context, _) => ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 110),
        children: [
          const SectionTitle(
            'Ton atelier',
            subtitle: 'Des pages HTML / CSS enregistrées sur ton téléphone.',
          ),
          if (widget.controller.data.projects.isEmpty)
            const Panel(
              child: Column(
                children: [
                  Icon(Icons.code_rounded, size: 52, color: green),
                  SizedBox(height: 16),
                  Text('Ton premier projet t’attend.'),
                  SizedBox(height: 8),
                  Text(
                    'Crée une page, écris ton code et ouvre l’aperçu local.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: muted),
                  ),
                ],
              ),
            ),
          for (final name in widget.controller.data.projects.keys)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.html_rounded, color: Color(0xFFE8793F)),
              title: Text(name),
              subtitle: const Text('HTML / CSS · local'),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (_) =>
                      ProjectEditor(name: name, controller: widget.controller),
                ),
              ),
              trailing: IconButton(
                tooltip: 'Supprimer $name',
                icon: const Icon(Icons.delete_outline),
                onPressed: () async {
                  final confirmed = await showDialog<bool>(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Supprimer ce projet ?'),
                      content: Text(
                        'Le projet « $name » sera supprimé du téléphone.',
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context, false),
                          child: const Text('ANNULER'),
                        ),
                        TextButton(
                          onPressed: () => Navigator.pop(context, true),
                          child: const Text('SUPPRIMER'),
                        ),
                      ],
                    ),
                  );
                  if (confirmed == true && context.mounted) {
                    await reportAction(
                      context,
                      () => widget.controller.removeProject(name),
                    );
                  }
                },
              ),
            ),
        ],
      ),
    ),
  );
}

class KnowledgeScreen extends StatelessWidget {
  const KnowledgeScreen({super.key, required this.controller});
  final LearningController controller;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Cartes de savoir')),
    body: AnimatedBuilder(
      animation: controller,
      builder: (context, _) => ListView(
        padding: const EdgeInsets.all(20),
        children: [
          SectionTitle(
            'Ta collection',
            subtitle:
                '${controller.data.cards.length}/${knowledgeCards.length} cartes découvertes · aucune limite quotidienne',
          ),
          for (final card in knowledgeCards)
            Padding(
              padding: const EdgeInsets.only(bottom: 18),
              child: Panel(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      controller.data.cards.contains(card.id)
                          ? Icons.auto_awesome
                          : Icons.style_outlined,
                      color: const Color(0xFFF3C852),
                      size: 36,
                    ),
                    const SizedBox(height: 14),
                    Text(
                      controller.data.cards.contains(card.id)
                          ? card.title
                          : 'Une idée à découvrir',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 12),
                    if (controller.data.cards.contains(card.id)) ...[
                      Text(
                        card.body,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      const SizedBox(height: 16),
                      OutlinedButton(
                        onPressed: () => showDialog<void>(
                          context: context,
                          builder: (context) => _KnowledgeQuiz(card: card),
                        ),
                        child: const Text('ME TESTER'),
                      ),
                    ] else
                      FilledButton(
                        onPressed: () => reportAction(
                          context,
                          () => controller.reveal(card.id),
                        ),
                        child: const Text('RÉVÉLER LA CARTE'),
                      ),
                  ],
                ),
              ),
            ),
        ],
      ),
    ),
  );
}

class _KnowledgeQuiz extends StatefulWidget {
  const _KnowledgeQuiz({required this.card});
  final ({
    String id,
    String title,
    String body,
    String question,
    List<String> answers,
    int correct,
  })
  card;
  @override
  State<_KnowledgeQuiz> createState() => _KnowledgeQuizState();
}

class _KnowledgeQuizState extends State<_KnowledgeQuiz> {
  int? answer;
  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(widget.card.question),
    content: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < widget.card.answers.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => setState(() => answer = i),
                child: Text(widget.card.answers[i]),
              ),
            ),
          ),
        if (answer != null)
          Text(
            answer == widget.card.correct
                ? 'Exactement !'
                : 'Pas tout à fait. Relis la carte et réessaie.',
            style: TextStyle(
              color: answer == widget.card.correct ? green : Colors.orange,
            ),
          ),
      ],
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('FERMER'),
      ),
    ],
  );
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.controller});
  final LearningController controller;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Mon profil')),
    body: AnimatedBuilder(
      animation: controller,
      builder: (context, _) => ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Center(
            child: CircleAvatar(
              radius: 44,
              backgroundColor: surface,
              child: Icon(Icons.person_outline, size: 48, color: green),
            ),
          ),
          const SizedBox(height: 20),
          const Center(
            child: Text(
              'Mon espace local',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
            ),
          ),
          const SizedBox(height: 24),
          Panel(
            child: Column(
              children: [
                ListTile(
                  title: const Text('Leçons validées'),
                  trailing: Text(
                    '${controller.completedLearningLessonCount} / ${controller.learningLessonCount}',
                  ),
                ),
                ListTile(
                  title: const Text('Expérience'),
                  trailing: Text('${controller.data.xp} XP'),
                ),
                ListTile(
                  title: const Text('Série actuelle'),
                  trailing: Text('${controller.streak} jours'),
                ),
                ListTile(
                  title: const Text('Projets sauvegardés'),
                  trailing: Text('${controller.data.projects.length}'),
                ),
                ListTile(
                  title: const Text('Erreurs à revoir'),
                  trailing: Text('${controller.data.mistakes.length}'),
                ),
                ListTile(
                  title: const Text('Lectures documentaires terminées'),
                  trailing: Text('${controller.data.documentReads.length}'),
                ),
                ListTile(
                  title: const Text('Sources favorites'),
                  trailing: Text('${controller.data.sourceBookmarks.length}'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Aucune inscription nécessaire. Les activités et les lectures restent locales. '
            'Exporte une sauvegarde pour les conserver en dehors de l’application. '
            'Les scores et lectures terminées ne constituent pas une certification.',
            style: TextStyle(color: muted),
          ),
          TextButton.icon(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute<void>(
                builder: (_) => BackupScreen(controller: controller),
              ),
            ),
            icon: const Icon(Icons.save_alt),
            label: const Text('SAUVEGARDE ET RESTAURATION'),
          ),
        ],
      ),
    ),
  );
}
