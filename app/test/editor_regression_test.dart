import 'package:code_libre/data/catalog.dart';
import 'package:code_libre/data/progress.dart';
import 'package:code_libre/ui/lesson_screen.dart';
import 'package:code_libre/ui/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'learning_helpers.dart';
import 'progress_test.dart' show MemoryStorage;

void main() {
  test('every quiz answer has visible text, including empty HTML values', () {
    for (final course in courses) {
      for (final lesson in course.lessons) {
        for (final question in lesson.questions) {
          expect(
            question.answers.every((answer) => answer.trim().isNotEmpty),
            isTrue,
            reason: '${course.name}/${lesson.id}',
          );
        }
      }
    }
  });

  testWidgets(
    'a completed lesson remains a working sandbox without awarding more XP',
    (tester) async {
      final lesson = lessonsById['py-variable']!;
      final controller = LearningController(MemoryStorage());
      await controller.load();
      await tester.pumpWidget(
        MaterialApp(
          theme: learningTheme(0xFF26AFE4),
          home: LessonScreen(lesson: lesson, controller: controller),
        ),
      );
      await tester.pumpAndSettle();
      await passLessonQuiz(tester, lesson);
      await tester.tap(find.text('Code'));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byKey(const Key('code-editor')),
        lesson.solution,
      );
      await showInList(
        tester,
        find.byKey(const Key('check-code')),
        'code-workspace',
      );
      await tester.tap(find.byKey(const Key('check-code')));
      await tester.pumpAndSettle();
      expect(controller.data.completed, {lesson.id});
      Navigator.of(tester.element(find.byType(AlertDialog))).pop();
      await tester.pumpAndSettle();
      expect(
        tester.widget<TextField>(find.byKey(const Key('code-editor'))).readOnly,
        isFalse,
      );
      await showInList(tester, find.text('Réinitialiser'), 'code-workspace');
      expect(
        tester
            .widget<TextButton>(
              find.widgetWithText(TextButton, 'Réinitialiser'),
            )
            .onPressed,
        isNotNull,
      );
      await tester.tap(find.text('Réinitialiser'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('RÉINITIALISER'));
      await tester.pumpAndSettle();
      expect(
        tester
            .widget<TextField>(find.byKey(const Key('code-editor')))
            .controller!
            .text,
        lesson.starter,
      );
      await tester.enterText(
        find.byKey(const Key('code-editor')),
        lesson.solution,
      );
      await showInList(
        tester,
        find.byKey(const Key('check-code')),
        'code-workspace',
      );
      await tester.tap(find.byKey(const Key('check-code')));
      await tester.pumpAndSettle();
      expect(controller.data.completed, {lesson.id});
      expect(controller.data.xp, 20);
      expect(find.byType(AlertDialog), findsNothing);
    },
  );
}
