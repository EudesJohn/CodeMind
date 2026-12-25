import 'package:code_libre/data/catalog.dart';
import 'package:code_libre/data/progress.dart';
import 'package:code_libre/main.dart';
import 'package:code_libre/ui/lesson_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'learning_helpers.dart';
import 'progress_test.dart' show MemoryStorage;

void main() {
  for (final id in ['css','react']) {
    testWidgets('$id requires quiz, code and saved independent work', (tester) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final storage = MemoryStorage();
      final controller = LearningController(storage);
      final lesson = lessonsById['$id-pro-1-1']!;
      await tester.pumpWidget(CodeLibreApp(controller: controller));
      Navigator.of(tester.element(find.byType(Scaffold).first)).push(MaterialPageRoute<void>(
        builder: (_) => LessonScreen(lesson:lesson, controller:controller)));
      await tester.pumpAndSettle();
      await passLessonQuiz(tester, lesson);
      expect(controller.data.completed, isEmpty);
      await tester.tap(find.text('Code'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const Key('code-editor')), lesson.solution);
      await showInList(tester, find.byKey(const Key('check-code')), 'code-workspace');
      await tester.tap(find.byKey(const Key('check-code')));
      await tester.pumpAndSettle();
      expect(controller.data.completed, isEmpty);
      await showInList(tester, find.byKey(const Key('code-to-practice')), 'code-workspace');
      await tester.tap(find.byKey(const Key('code-to-practice')));
      await tester.pumpAndSettle();
      await showInList(tester, find.byKey(const Key('practice-notes')), 'practice-workspace');
      await tester.enterText(find.byKey(const Key('practice-notes')), 'Essais reproduits dans le navigateur, variante et résultat consignés.');
      await showInList(tester, find.byKey(const Key('save-practice')), 'practice-workspace');
      await tester.tap(find.byKey(const Key('save-practice')));
      await tester.pumpAndSettle();
      expect(find.text('Activité enregistrée'), findsOneWidget);
      final restarted = LearningController(storage);
      await restarted.load();
      expect(restarted.data.completed, {lesson.id});
      expect(restarted.data.xp, 20);
      expect(tester.takeException(), isNull);
    });
  }
}
