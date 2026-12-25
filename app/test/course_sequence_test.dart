import 'package:code_libre/data/catalog.dart';
import 'package:code_libre/data/progress.dart';
import 'package:flutter_test/flutter_test.dart';
import 'progress_test.dart' show MemoryStorage;

void main() {
  test(
    'HTML introduces each topic alongside its chapter, without restarting at basics',
    () {
      final ids = coursesById['html']!.lessons
          .map((lesson) => lesson.id)
          .toList();
      expect(ids.first, 'html-zero-introduction');
      expect(ids.indexOf('html-pro-1-10'), lessThan(ids.indexOf('html-lists')));
      expect(ids.indexOf('html-pro-2-3'), lessThan(ids.indexOf('html-lists')));
      expect(ids.indexOf('html-lists'), lessThan(ids.indexOf('html-pro-2-4')));
      expect(ids.indexOf('html-pro-5-10'), lessThan(ids.indexOf('html-form')));
      expect(ids.indexOf('html-form'), lessThan(ids.indexOf('html-pro-6-1')));
    },
  );

  test(
    'introductions to advanced topics follow earlier chapters in other courses',
    () {
      for (final (courseId, before, after) in [
        ('css', 'css-pro-3-10', 'css-flex'),
        ('java', 'java-pro-2-10', 'java-equality'),
        ('flutter', 'flutter-pro-2-10', 'flutter-state'),
        ('postgresql', 'postgresql-pro-5-10', 'pg-index'),
      ]) {
        final ids = coursesById[courseId]!.lessons
            .map((lesson) => lesson.id)
            .toList();
        expect(
          ids.indexOf(before),
          lessThan(ids.indexOf(after)),
          reason: courseId,
        );
      }
    },
  );

  test(
    'continuing an advanced lesson returns to the earliest unfinished step',
    () async {
      final controller = LearningController(MemoryStorage());
      await controller.selectCourse('python');
      await controller.complete('py-condition');
      final next = controller.nextLessonAfter('py-condition');
      expect(next?.lesson.id, 'python-zero-introduction');
      expect(controller.data.completed, {'py-condition'});
    },
  );
}
