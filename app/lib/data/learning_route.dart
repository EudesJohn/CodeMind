import 'catalog.dart';

abstract class LearningRouteNode {
  const LearningRouteNode();
  String get id;
  String get title;
  String get detail;
}

class LessonRouteNode extends LearningRouteNode {
  const LessonRouteNode(this.lesson);
  final Lesson lesson;

  @override
  String get id => 'lesson:${lesson.id}';

  @override
  String get title => lesson.title;

  @override
  String get detail =>
      '${lesson.estimatedMinutes} min · '
      '${lesson.supplementaryPractice ? 'pratique complémentaire' : 'leçon guidée'}';
}

class ReadingRouteNode extends LearningRouteNode {
  const ReadingRouteNode({
    required this.id,
    required this.sourceId,
    required this.title,
    required this.source,
    required this.sectionIds,
    required this.manualStages,
    required this.sectionCount,
  });

  @override
  final String id;
  final String sourceId;
  @override
  final String title;
  final Map<String, dynamic>? source;
  final List<String>? sectionIds;
  final List<String>? manualStages;
  final int? sectionCount;

  @override
  String get detail {
    final count = sectionCount;
    if (source == null) return 'Source non configurée';
    if (source!['offline'] == true) {
      return count == null || count == 0
          ? 'Manuel hors connexion'
          : '$count sections · hors connexion';
    }
    return 'Référence externe · consulte le document original';
  }
}

class ProjectRouteNode extends LearningRouteNode {
  const ProjectRouteNode({required this.project, required this.source});

  final Map<String, dynamic> project;
  final Map<String, dynamic>? source;

  @override
  String get id => 'project:${project['id']}';

  @override
  String get title => project['title'] as String? ?? 'Projet';

  @override
  String get detail => source == null
      ? 'Consignes à vérifier'
      : 'Projet · ${source!['offline'] == true ? 'source hors connexion' : 'source originale'}';
}

class LearningRouteStage {
  const LearningRouteStage({
    required this.id,
    required this.title,
    required this.description,
    required this.nodes,
  });

  final String id;
  final String title;
  final String description;
  final List<LearningRouteNode> nodes;
}

class LearningRoute {
  const LearningRoute(this.courseId, this.stages);

  final String courseId;
  final List<LearningRouteStage> stages;
}

/// Combines the course's authored lessons and curated manual selections in
/// their declared order. Manual passages themselves remain in their source
/// outlines; the main path exposes one manageable node per curated reading.
LearningRoute buildLearningRoute({
  required Course course,
  required List<Lesson> foundations,
  required Map<String, dynamic>? manualCourse,
  required Map<String, Map<String, dynamic>> sources,
}) {
  final stageRows = (manualCourse?['stages'] as List? ?? const [])
      .cast<Map<String, dynamic>>();
  final mainLessons = course.learningLessons;
  final foundationsById = {for (final lesson in foundations) lesson.id};
  // Keep prerequisites inserted between foundation lessons beside their
  // authored anchors, including when a manual plan is partial or unavailable.
  final introductionEnd = mainLessons.lastIndexWhere(
    (lesson) => foundationsById.contains(lesson.id),
  );
  final introductionLessons = mainLessons.take(introductionEnd + 1).toList();
  final introductionIds = {for (final lesson in introductionLessons) lesson.id};
  final routeStages = <LearningRouteStage>[];
  var authoredAdded = false;

  void addAuthoredLessons() {
    final groups = <({String chapter, List<Lesson> lessons})>[];
    for (final lesson in mainLessons) {
      if (introductionIds.contains(lesson.id)) continue;
      final chapter = lesson.chapter.trim().isEmpty
          ? 'Ateliers guidés'
          : lesson.chapter;
      // Group consecutive lessons so historical introductions stay beside the
      // notion they introduce, even when their chapter occurs again later.
      if (groups.isEmpty || groups.last.chapter != chapter) {
        groups.add((chapter: chapter, lessons: <Lesson>[]));
      }
      groups.last.lessons.add(lesson);
    }
    final occurrences = <String, int>{};
    for (final group in groups) {
      final occurrence = occurrences.update(
        group.chapter,
        (count) => count + 1,
        ifAbsent: () => 1,
      );
      final suffix = occurrence == 1 ? '' : ':$occurrence';
      routeStages.add(
        LearningRouteStage(
          id: 'lessons:${course.id}:${group.chapter}$suffix',
          title: group.chapter,
          description: 'Leçons et exercices de ${course.name}.',
          nodes: List.unmodifiable(group.lessons.map(LessonRouteNode.new)),
        ),
      );
    }
    authoredAdded = true;
  }

  List<LearningRouteNode> readingNodes(Map<String, dynamic> stage) => [
    for (
      var index = 0;
      index < (stage['readings'] as List? ?? const []).length;
      index++
    )
      if ((stage['readings'] as List)[index]
          case final Map<String, dynamic> row)
        ReadingRouteNode(
          id: 'reading:${course.id}:${stage['id']}:${row['sourceId']}:$index',
          sourceId: row['sourceId'] as String? ?? '',
          title:
              row['title'] as String? ??
              sources[row['sourceId']]?['title'] as String? ??
              row['sourceId'] as String? ??
              'Document original',
          source: sources[row['sourceId'] as String?],
          sectionIds: (row['sectionIds'] as List?)?.cast<String>(),
          manualStages: (row['manualStages'] as List?)?.cast<String>(),
          sectionCount: row['sectionCount'] as int?,
        ),
  ];

  List<LearningRouteNode> projectNodes(Map<String, dynamic> stage) => [
    for (final raw in (stage['projects'] as List? ?? const []))
      if (raw case final Map<String, dynamic> project)
        ProjectRouteNode(
          project: Map.unmodifiable(project),
          source: sources[project['source'] as String?],
        ),
  ];

  final introductory = <LearningRouteNode>[
    for (final lesson in introductionLessons) LessonRouteNode(lesson),
    if (stageRows.isNotEmpty) ...readingNodes(stageRows.first),
    if (stageRows.isNotEmpty) ...projectNodes(stageRows.first),
  ];
  routeStages.add(
    LearningRouteStage(
      id: 'introduction',
      title: 'Introduction et premiers pas',
      description:
          'Découvre ce cours, ses outils et ses premières notions avant d’approfondir.',
      nodes: List.unmodifiable(introductory),
    ),
  );

  for (final stage in stageRows.skip(1)) {
    final nodes = [...readingNodes(stage), ...projectNodes(stage)];
    if (nodes.isNotEmpty) {
      routeStages.add(
        LearningRouteStage(
          id: stage['id'] as String,
          title: stage['title'] as String? ?? 'Étape du cours',
          description: stage['description'] as String? ?? '',
          nodes: List.unmodifiable(nodes),
        ),
      );
    }

    // Keep the established course activities in their original relative
    // order, but place them after the documented foundations and before
    // later practice, reference and library material.
    if (stage['id'] == 'foundations' && !authoredAdded) {
      addAuthoredLessons();
    }
  }

  // A partial or unavailable manual plan must keep all main lessons visible.
  if (!authoredAdded) addAuthoredLessons();

  return LearningRoute(course.id, List.unmodifiable(routeStages));
}
