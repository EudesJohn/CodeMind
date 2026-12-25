import 'package:code_libre/data/catalog.dart';
import 'package:code_libre/data/learning_route.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('the learning route starts with course-owned foundations', () {
    final course = coursesById['django']!;
    final foundations = foundationLessonsFor(course.id);
    final route = buildLearningRoute(
      course: course,
      foundations: foundations,
      manualCourse: {
        'stages': [
          {
            'id': 'start',
            'title': '01 · Introduction',
            'description': 'Découvrir le framework.',
            'readings': [
              {
                'sourceId': 'django-tutorial',
                'sectionIds': ['welcome'],
                'sectionCount': 1,
              },
            ],
            'projects': [],
          },
          {
            'id': 'foundations',
            'title': '02 · Premiers pas',
            'description': 'Lire le tutoriel original.',
            'readings': [
              {
                'sourceId': 'django-tutorial',
                'sectionIds': ['setup', 'request-response'],
                'sectionCount': 2,
              },
            ],
            'projects': [],
          },
          {
            'id': 'projects',
            'title': '06 · Projet',
            'description': 'Mettre en pratique.',
            'readings': [],
            'projects': [
              {
                'id': 'first-site',
                'title': 'Un premier site',
                'source': 'django-tutorial',
                'requires': ['django-tutorial'],
              },
            ],
          },
        ],
      },
      sources: {
        'django-tutorial': {
          'id': 'django-tutorial',
          'title': 'Tutoriel Django',
          'offline': true,
          'sectionCount': 100,
        },
      },
    );

    expect(route.stages.first.id, 'introduction');
    expect(
      route.stages.first.nodes.whereType<LessonRouteNode>().map(
        (node) => node.lesson.id,
      ),
      foundations.map((lesson) => lesson.id),
    );
    expect(
      route.stages.first.nodes.whereType<ReadingRouteNode>().single.sourceId,
      'django-tutorial',
    );
    expect(route.stages[1].id, 'foundations');
    expect(route.stages[1].nodes.single, isA<ReadingRouteNode>());
    expect((route.stages[1].nodes.single as ReadingRouteNode).sectionIds, [
      'setup',
      'request-response',
    ]);

    final routedLessonIds = route.stages
        .expand((stage) => stage.nodes)
        .whereType<LessonRouteNode>()
        .map((node) => node.lesson.id)
        .toList();
    expect(routedLessonIds, course.learningLessons.map((lesson) => lesson.id));
    expect(routedLessonIds.toSet(), hasLength(routedLessonIds.length));
    expect(route.stages.last.id, 'projects');
    expect(route.stages.last.nodes.single, isA<ProjectRouteNode>());
  });

  test('an unavailable source is not silently presented as a manual', () {
    final route = buildLearningRoute(
      course: coursesById['html']!,
      foundations: foundationLessonsFor('html'),
      manualCourse: {
        'stages': [
          {
            'id': 'start',
            'title': '01 · Introduction',
            'description': 'Découvrir HTML.',
            'readings': [
              {'sourceId': 'unregistered'},
            ],
            'projects': [],
          },
        ],
      },
      sources: const {},
    );

    final reading = route.stages.first.nodes
        .whereType<ReadingRouteNode>()
        .single;
    expect(reading.source, isNull);
    expect(reading.sourceId, 'unregistered');
  });

  test('an empty manual foundation stage does not hide authored lessons', () {
    final course = coursesById['php']!;
    final route = buildLearningRoute(
      course: course,
      foundations: foundationLessonsFor(course.id),
      manualCourse: {
        'stages': [
          {
            'id': 'start',
            'title': 'Introduction',
            'readings': [],
            'projects': [],
          },
          {
            'id': 'foundations',
            'title': 'Bases',
            'readings': [],
            'projects': [],
          },
        ],
      },
      sources: const {},
    );
    expect(
      route.stages
          .expand((stage) => stage.nodes)
          .whereType<LessonRouteNode>()
          .map((node) => node.lesson.id),
      course.learningLessons.map((lesson) => lesson.id),
    );
  });
}
