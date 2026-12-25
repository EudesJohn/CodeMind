import 'package:code_libre/data/catalog.dart';
import 'package:code_libre/data/progress.dart';
import 'package:flutter_test/flutter_test.dart';
import 'progress_test.dart' show MemoryStorage;

// The reviewed data/AI v5 plan inserts these prerequisites at these exact
// anchors. All other foundation lessons retain their original prefix order.
List<String> reviewedFoundationPrefix(String courseId, Iterable<String> ids) =>
    [
      for (final id in ids) ...[
        id,
        if (courseId == 'machine-learning' &&
            id == 'machine-learning-zero-reference')
          'machine-learning-v3-linear-combination',
        if (courseId == 'machine-learning' &&
            id == 'machine-learning-zero-tester-mesure')
          'machine-learning-v3-training-scale',
      ],
    ];

void main() {
  test(
    'every course owns its introduction, tools and elementary explanations',
    () {
      expect(courseFoundationTopics.keys.toSet(), coursesById.keys.toSet());
      for (final course in courses) {
        final topics = courseFoundationTopics[course.id]!;
        expect(topics.first.id, 'introduction', reason: course.id);
        expect(topics.first.title.toLowerCase(), contains('introduction'));
        expect(topics.length, greaterThan(2), reason: course.id);
        expect(topics.map((t) => t.id).toSet().length, topics.length);
        final lessons = foundationLessonsFor(course.id);
        final expectedPrefix = reviewedFoundationPrefix(
          course.id,
          lessons.map((lesson) => lesson.id),
        );
        expect(
          course.lessons.take(expectedPrefix.length).map((l) => l.id),
          expectedPrefix,
        );
        for (final topic in topics) {
          expect(
            lessons
                .firstWhere(
                  (lesson) => lesson.id == '${course.id}-zero-${topic.id}',
                )
                .documentTopics,
            topic.documentTopics,
          );
          expect(
            topic.explanation.trim(),
            isNotEmpty,
            reason: '${course.id}/${topic.id}',
          );
          expect(topic.walkthrough.trim(), isNotEmpty);
          expect(topic.task.trim(), isNotEmpty);
          expect(topic.documentTopics, isNotEmpty);
          expect(topic.answers.toSet(), hasLength(3));
          expect(topic.correct, inInclusiveRange(0, 2));
          expect(topic.feedback.trim(), isNotEmpty);
        }
      }
    },
  );

  test(
    'a learner can begin any course without completing another course',
    () async {
      final controller = LearningController(MemoryStorage());
      for (final course in courses) {
        await controller.selectCourse(course.id);
        expect(controller.data.completed, isEmpty);
        expect(
          controller.nextLessonAfter(course.lessons.first.id)?.lesson.id,
          '${course.id}-zero-introduction',
        );
      }
    },
  );

  test(
    'new basics remain visible when an older saved activity is complete',
    () async {
      final storage = MemoryStorage()
        ..value =
            '{"version":1,"course":"django","xp":20,"completed":["django-mvt"],"drafts":{"django-mvt:practice":"Mon premier essai"}}';
      final controller = LearningController(storage);
      await controller.load();
      expect(controller.course.lessons.first.id, 'django-zero-introduction');
      expect(controller.data.completed, contains('django-mvt'));
      expect(
        controller.data.drafts['django-mvt:practice'],
        'Mon premier essai',
      );
      expect(controller.data.xp, 20);
      final next = controller.nextLessonAfter(
        controller.course.lessons.last.id,
      );
      expect(next?.lesson.id, 'django-zero-introduction');
    },
  );
}
