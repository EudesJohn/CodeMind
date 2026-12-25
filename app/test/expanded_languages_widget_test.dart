import 'package:code_libre/data/catalog.dart';
import 'package:code_libre/data/progress.dart';
import 'package:code_libre/main.dart';
import 'package:code_libre/ui/lesson_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'learning_helpers.dart';
import 'progress_test.dart' show MemoryStorage;

void main() {
  for (final id in ['javascript', 'typescript']) {
    testWidgets(
      '$id: course, three questions, guided code and persisted progress',
      (tester) async {
        tester.view.physicalSize = const Size(360, 800);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        // Keep exercising the historical workshop after the new first steps.
        final lesson = expandedCurricula[id]!.firstWhere(
          (lesson) => lesson.challenge != null,
        );
        expect(lesson.questions, hasLength(3));
        final storage = MemoryStorage();
        final controller = LearningController(storage);
        await controller.selectCourse(id);
        await tester.pumpWidget(CodeLibreApp(controller: controller));
        Navigator.of(tester.element(find.byType(Scaffold).first)).push(
          MaterialPageRoute<void>(
            builder: (_) =>
                LessonScreen(lesson: lesson, controller: controller),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.text('Cours'), findsOneWidget);
        await passLessonQuiz(tester, lesson);
        expect(controller.data.completed, isEmpty);
        await tester.tap(find.text('Code'));
        await tester.pumpAndSettle();
        await tester.enterText(
          find.byKey(const Key('code-editor')),
          '// ${lesson.solution}',
        );
        await showInList(
          tester,
          find.byKey(const Key('check-code')),
          'code-workspace',
        );
        await tester.tap(find.byKey(const Key('check-code')));
        await tester.pumpAndSettle();
        expect(controller.data.completed, isEmpty);
        await showInList(
          tester,
          find.byKey(const Key('code-editor')),
          'code-workspace',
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
        expect(find.text('Atelier terminé'), findsOneWidget);
        final restarted = LearningController(storage);
        await restarted.load();
        expect(restarted.data.completed, {lesson.id});
        expect(restarted.data.xp, 20);
        expect(restarted.data.mistakes, isEmpty);
        expect(tester.takeException(), isNull);
      },
    );
  }
}
