import 'package:code_libre/data/progress.dart';
import 'package:code_libre/ui/lesson_screen.dart';
import 'package:code_libre/ui/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'learning_helpers.dart';
import 'progress_test.dart' show MemoryStorage;

void main() {
  for (final courseId in [
    'django',
    'php',
    'typescript',
    'flutter',
    'machine-learning',
    'kubernetes',
  ]) {
    testWidgets(
      '$courseId begins with its own introduction on a narrow screen with larger text',
      (tester) async {
        tester.view.physicalSize = const Size(320, 640);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        final controller = LearningController(MemoryStorage());
        await controller.selectCourse(courseId);
        final course = controller.course;
        final lesson = course.lessons.first;
        await tester.pumpWidget(
          MaterialApp(
            theme: learningTheme(0xff26afe4),
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(textScaler: const TextScaler.linear(1.3)),
              child: child!,
            ),
            home: LessonScreen(lesson: lesson, controller: controller),
          ),
        );
        await tester.pumpAndSettle();
        expect(lesson.id, '$courseId-zero-introduction');
        expect(find.text(lesson.title), findsWidgets);
        await showInList(
          tester,
          find.text(lesson.body),
          'lesson-course-content',
        );
        expect(find.text(lesson.body), findsOneWidget);
        expect(
          find.text('Contenu hérité · provenance à documenter'),
          findsNothing,
        );
        expect(find.byTooltip('Sources de cette activité'), findsNothing);
        await passLessonQuiz(tester, lesson);
        expect(controller.data.completed, contains(lesson.id));
        await tester.tap(find.byKey(const Key('next-lesson')));
        await tester.pumpAndSettle();
        expect(find.text(course.lessons[1].title), findsWidgets);
        expect(tester.takeException(), isNull);
      },
    );
  }
}
