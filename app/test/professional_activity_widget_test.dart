import 'package:code_libre/data/catalog.dart';
import 'package:code_libre/data/manuals.dart';
import 'package:code_libre/data/progress.dart';
import 'package:code_libre/main.dart';
import 'package:code_libre/ui/lesson_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'learning_helpers.dart';
import 'progress_test.dart' show MemoryStorage;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() => ManualCatalog.load(reload: true));
  final lesson = lessonsById['git-pro-1-1']!;

  test('all mandatory notebooks can be opened from their lessons', () {
    expect([
      for (final course in courses)
        for (final item in course.lessons)
          if (item.requiresPractice && item.independentPractice.trim().isEmpty)
            item.id,
    ], isEmpty);
  });

  Future<LearningController> open(
    WidgetTester tester,
    MemoryStorage storage, {
    Lesson? activity,
  }) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final controller = LearningController(storage);
    await controller.load();
    final target = activity ?? lesson;
    await controller.selectCourse(
      courses.singleWhere((c) => c.lessons.contains(target)).id,
    );
    await tester.pumpWidget(CodeLibreApp(controller: controller));
    Navigator.of(tester.element(find.byType(Scaffold).first)).push(
      MaterialPageRoute<void>(
        builder: (_) => LessonScreen(lesson: target, controller: controller),
      ),
    );
    await tester.pumpAndSettle();
    return controller;
  }

  Future<void> enterWork(WidgetTester tester, String notes) async {
    final tab = find.widgetWithText(Tab, 'Pratique');
    await tester.ensureVisible(tab);
    await tester.pumpAndSettle();
    await tester.tap(tab);
    await tester.pumpAndSettle();
    await showInList(
      tester,
      find.byKey(const Key('practice-notes')),
      'practice-workspace',
    );
    await tester.enterText(find.byKey(const Key('practice-notes')), notes);
  }

  Future<void> saveWork(WidgetTester tester) async {
    await showInList(
      tester,
      find.byKey(const Key('save-practice')),
      'practice-workspace',
    );
    await tester.tap(find.byKey(const Key('save-practice')));
    await tester.pumpAndSettle();
  }

  for (final id in [
    'html-final-dialog-modal-focus',
    'css-final-var-invalid-computed',
    'react-final-hydration-contract',
    'angular-final-reactive-form-owner',
    'vue-final-slot-scope',
    'nodejs-final-stream-pipeline-cancellation',
  ]) {
    testWidgets(
      '$id: quiz opens the notebook and saved work survives restart',
      (tester) async {
        final storage = MemoryStorage();
        final item = lessonsById[id]!;
        final controller = await open(tester, storage, activity: item);
        await passLessonQuiz(tester, item);
        expect(controller.data.completed, isEmpty);
        final action = find.byKey(const Key('quiz-to-practice'));
        await showInList(tester, action, 'quiz-workspace');
        await tester.tap(action);
        await tester.pumpAndSettle();
        expect(find.text(item.independentPractice), findsOneWidget);
        const notes = 'Essai 1, résultat obtenu et nouvelle hypothèse.';
        await showInList(
          tester,
          find.byKey(const Key('practice-notes')),
          'practice-workspace',
        );
        await tester.enterText(find.byKey(const Key('practice-notes')), notes);
        await saveWork(tester);
        final restored = LearningController(storage);
        await restored.load();
        expect(restored.data.completed, {id});
        expect(restored.data.drafts['$id:practice'], notes);
        expect(restored.data.xp, 20);
      },
    );
  }

  testWidgets(
    'quiz answers and a persisted work record required, with honest completion',
    (tester) async {
      final storage = MemoryStorage();
      final controller = await open(tester, storage);
      await passLessonQuiz(tester, lesson);
      expect(controller.data.completed, isEmpty);
      expect(controller.data.xp, 0);
      await showInList(
        tester,
        find.byKey(const Key('quiz-to-practice')),
        'quiz-workspace',
      );
      await tester.tap(find.byKey(const Key('quiz-to-practice')));
      await tester.pumpAndSettle();
      await saveWork(tester);
      expect(controller.data.completed, isEmpty);
      const notes =
          'Git local : fichier modifié après add ; diff --cached montre la version précédente. Essais relus.';
      await enterWork(tester, notes);
      storage.failNext = true;
      await saveWork(tester);
      expect(controller.data.completed, isEmpty);
      expect(controller.data.xp, 0);
      expect(find.text('Activité enregistrée'), findsNothing);
      await saveWork(tester);
      expect(find.text('Activité enregistrée'), findsOneWidget);
      expect(find.textContaining('travail déclaré'), findsWidgets);
      final restarted = LearningController(storage);
      await restarted.load();
      expect(restarted.data.completed, {lesson.id});
      expect(restarted.data.xp, 20);
      expect(restarted.data.drafts['${lesson.id}:practice'], notes);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'saving work before the quiz preserves notes without awarding XP',
    (tester) async {
      final storage = MemoryStorage();
      final controller = await open(tester, storage);
      await enterWork(
        tester,
        'Contrat : distinguer index et arbre de travail.',
      );
      await saveWork(tester);
      expect(controller.data.completed, isEmpty);
      expect(controller.data.xp, 0);
      // pumpAndSettle finishes the entrance animation, but not the snackbar's
      // display timer. Let this feedback expire before tapping near the bottom.
      await tester.pump(const Duration(seconds: 5));
      await tester.pumpAndSettle();
      await passLessonQuiz(tester, lesson);
      expect(controller.data.completed, {lesson.id});
      expect(find.text('Activité enregistrée'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'closing a draft saves notes without declaring the activity completed',
    (tester) async {
      final storage = MemoryStorage();
      await open(tester, storage);
      await enterWork(tester, 'Brouillon à compléter et vérifier.');
      await tester.tap(find.byTooltip('Fermer et sauvegarder le brouillon'));
      await tester.pumpAndSettle();
      final restarted = LearningController(storage);
      await restarted.load();
      expect(
        restarted.data.drafts['${lesson.id}:practice'],
        'Brouillon à compléter et vérifier.',
      );
      expect(restarted.data.completed, isEmpty);
      expect(restarted.data.xp, 0);
      expect(tester.takeException(), isNull);
    },
  );
}
