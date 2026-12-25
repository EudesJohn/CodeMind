import 'package:code_libre/data/catalog.dart';
import 'package:code_libre/data/manuals.dart';
import 'package:code_libre/data/progress.dart';
import 'package:code_libre/main.dart';
import 'package:code_libre/ui/lesson_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'progress_test.dart' show MemoryStorage;
import 'learning_helpers.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() => ManualCatalog.load(reload: true));
  final lesson = lessonsById['py-function']!;

  Future<LearningController> open(
    WidgetTester tester,
    MemoryStorage storage, {
    Size size = const Size(360, 800),
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final controller = LearningController(storage);
    await controller.load();
    await controller.selectCourse('python');
    await tester.pumpWidget(CodeLibreApp(controller: controller));
    Navigator.of(tester.element(find.byType(Scaffold).first)).push(
      MaterialPageRoute<void>(
        builder: (_) => LessonScreen(lesson: lesson, controller: controller),
      ),
    );
    await tester.pumpAndSettle();
    return controller;
  }

  Future<void> checkCode(
    WidgetTester tester,
    String source, {
    MemoryStorage? failStorage,
  }) async {
    await tester.tap(find.text('Code'));
    await tester.pumpAndSettle();
    await showInList(
      tester,
      find.byKey(const Key('code-editor')),
      'code-workspace',
    );
    await tester.enterText(find.byKey(const Key('code-editor')), source);
    await showInList(
      tester,
      find.byKey(const Key('check-code')),
      'code-workspace',
    );
    // Scrolling can trigger autosave. Fail the explicit check's write itself.
    if (failStorage != null) failStorage.failNext = true;
    await tester.tap(find.byKey(const Key('check-code')));
    await tester.pumpAndSettle();
  }

  Future<void> passQuiz(WidgetTester tester) async {
    await passLessonQuiz(tester, lesson);
  }

  testWidgets(
    'Python shows expected examples, an editor and an explicit correction scope',
    (tester) async {
      await open(tester, MemoryStorage());
      expect(find.text('Vue web'), findsNothing);
      await tester.tap(find.text('Exemples'));
      await tester.pumpAndSettle();
      for (final example in lesson.challenge!.examples) {
        await showInList(tester, find.text(example.input), 'code-examples');
        expect(find.text(example.expected), findsWidgets);
      }
      expect(find.byType(AndroidView), findsNothing);
      await tester.tap(find.text('Code'));
      await tester.pumpAndSettle();
      expect(find.text('Python'), findsOneWidget);
      expect(
        tester
            .widget<TextField>(find.byKey(const Key('code-editor')))
            .controller!
            .text,
        lesson.starter,
      );
      await showInList(
        tester,
        find.byTooltip('Voir un indice'),
        'code-workspace',
      );
      await tester.tap(find.byTooltip('Voir un indice'));
      await tester.pumpAndSettle();
      expect(find.text(lesson.challenge!.hint), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'quiz and code both required; wrong code is reviewed and successful retry persists',
    (tester) async {
      final storage = MemoryStorage();
      final controller = await open(tester, storage);
      await passQuiz(tester);
      expect(controller.data.completed, isEmpty);
      await checkCode(tester, 'def double(n):\n    return n + 2');
      expect(controller.data.mistakes, {lesson.id});
      expect(controller.data.xp, 0);
      await checkCode(tester, lesson.solution);
      expect(find.text('Atelier terminé'), findsOneWidget);
      final restarted = LearningController(storage);
      await restarted.load();
      expect(restarted.data.completed, {lesson.id});
      expect(restarted.data.mistakes, isEmpty);
      expect(restarted.data.xp, 20);
      expect(restarted.data.drafts[lesson.id], lesson.solution);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'editing a previously checked program invalidates the check before quiz completion',
    (tester) async {
      final controller = await open(tester, MemoryStorage());
      await checkCode(tester, lesson.solution);
      expect(controller.data.completed, isEmpty);
      await showInList(
        tester,
        find.byKey(const Key('code-editor')),
        'code-workspace',
      );
      await tester.enterText(
        find.byKey(const Key('code-editor')),
        'def double(n):\n    return 0',
      );
      await passQuiz(tester);
      expect(controller.data.completed, isEmpty);
      expect(controller.data.xp, 0);
      await checkCode(tester, lesson.solution);
      expect(controller.data.completed, {lesson.id});
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('leaving and reopening restores the Python draft', (
    tester,
  ) async {
    final storage = MemoryStorage();
    final controller = await open(tester, storage);
    const draft = 'def double(n):\n    # reprendre ici\n    return n';
    await tester.tap(find.text('Code'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('code-editor')), draft);
    await tester.tap(find.byTooltip('Fermer et sauvegarder le brouillon'));
    await tester.pumpAndSettle();
    final restarted = LearningController(storage);
    await restarted.load();
    expect(restarted.data.drafts[lesson.id], draft);
    Navigator.of(tester.element(find.byType(Scaffold).first)).push(
      MaterialPageRoute<void>(
        builder: (_) => LessonScreen(lesson: lesson, controller: controller),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Code'));
    await tester.pumpAndSettle();
    expect(
      tester
          .widget<TextField>(find.byKey(const Key('code-editor')))
          .controller!
          .text,
      draft,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('storage failure cannot validate a workshop or award XP', (
    tester,
  ) async {
    final storage = MemoryStorage();
    final controller = await open(tester, storage);
    await passQuiz(tester);
    await checkCode(tester, lesson.solution, failStorage: storage);
    expect(controller.data.completed, isEmpty);
    expect(controller.data.xp, 0);
    expect(find.text('Atelier terminé'), findsNothing);
    ScaffoldMessenger.of(
      tester.element(find.byType(Scaffold).last),
    ).removeCurrentSnackBar();
    await tester.pumpAndSettle();
    await checkCode(tester, lesson.solution);
    expect(controller.data.completed, {lesson.id});
    expect(tester.takeException(), isNull);
  });

  testWidgets('one answer cannot complete a three-question workshop', (
    tester,
  ) async {
    final controller = await open(tester, MemoryStorage());
    await checkCode(tester, lesson.solution);
    await tester.tap(find.text('Quiz'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(lesson.answers[lesson.correct]));
    await tester.pump();
    await showInList(tester, find.text('VÉRIFIER'), 'quiz-workspace');
    await tester.tap(find.text('VÉRIFIER'));
    await tester.pumpAndSettle();
    expect(controller.data.completed, isEmpty);
    expect(controller.data.xp, 0);
    expect(find.text('Question 1 sur 3'), findsOneWidget);
    final next = find.byKey(const Key('next-question'));
    await showInList(tester, next, 'quiz-workspace');
    await tester.tap(next);
    await tester.pumpAndSettle();
    expect(find.text('Question 2 sur 3'), findsOneWidget);
    expect(controller.data.completed, isEmpty);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'completion opens autonomous practice and keeps its notes on return',
    (tester) async {
      final storage = MemoryStorage();
      await open(tester, storage);
      await passQuiz(tester);
      await checkCode(tester, lesson.solution);
      await tester.tap(find.byKey(const Key('continue-practice')));
      await tester.pumpAndSettle();
      await showInList(
        tester,
        find.byKey(const Key('practice-notes')),
        'practice-workspace',
      );
      await tester.enterText(
        find.byKey(const Key('practice-notes')),
        'Variante réalisée et testée sur zéro et un nombre négatif.',
      );
      await tester.tap(find.byTooltip('Fermer et sauvegarder le brouillon'));
      await tester.pumpAndSettle();
      final restarted = LearningController(storage);
      await restarted.load();
      expect(
        restarted.data.drafts['${lesson.id}:practice'],
        contains('Variante réalisée'),
      );
      expect(restarted.data.completed, contains(lesson.id));
      expect(restarted.data.xp, 20);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('autonomous work persists independently of quiz and XP', (
    tester,
  ) async {
    final storage = MemoryStorage();
    final controller = await open(tester, storage);
    await tester.ensureVisible(find.text('Pratique'));
    await tester.tap(find.text('Pratique'));
    await tester.pumpAndSettle();
    const notes = 'def triple(n):\n    return n * 3\n# Essais : 0 → 0, -2 → -6';
    await showInList(
      tester,
      find.byKey(const Key('practice-notes')),
      'practice-workspace',
    );
    await tester.enterText(find.byKey(const Key('practice-notes')), notes);
    await tester.tap(find.byTooltip('Fermer et sauvegarder le brouillon'));
    await tester.pumpAndSettle();
    final restarted = LearningController(storage);
    await restarted.load();
    expect(restarted.data.drafts['${lesson.id}:practice'], notes);
    expect(controller.data.completed, isEmpty);
    expect(restarted.data.xp, 0);
    expect(tester.takeException(), isNull);
  });

  testWidgets('code controls remain reachable with keyboard at 320 by 640', (
    tester,
  ) async {
    final controller = await open(
      tester,
      MemoryStorage(),
      size: const Size(320, 640),
    );
    tester.view.viewInsets = const FakeViewPadding(bottom: 240);
    addTearDown(tester.view.resetViewInsets);
    await checkCode(tester, lesson.starter);
    expect(tester.takeException(), isNull);
    expect(controller.data.mistakes, contains(lesson.id));
    await showInList(
      tester,
      find.byKey(const Key('check-code')),
      'code-workspace',
    );
    expect(find.byKey(const Key('check-code')).hitTestable(), findsOneWidget);
  });
}
