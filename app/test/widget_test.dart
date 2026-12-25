import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:code_libre/main.dart';
import 'package:code_libre/data/progress.dart';
import 'package:code_libre/data/catalog.dart';
import 'package:code_libre/data/documentary.dart';
import 'package:code_libre/data/manuals.dart';
import 'package:code_libre/ui/home.dart';
import 'package:code_libre/ui/theme.dart';
import 'progress_test.dart' show MemoryStorage;
import 'learning_helpers.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() => DocumentLibrary.load(reload: true));
  setUpAll(() => ManualCatalog.load(reload: true));

  Future<LearningController> start(
    WidgetTester tester, {
    Size size = const Size(432, 900),
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final controller = LearningController(MemoryStorage());
    await tester.pumpWidget(CodeLibreApp(controller: controller));
    await tester.pump();
    await tester.runAsync(() => ManualCatalog.load());
    await tester.pumpAndSettle();
    return controller;
  }

  testWidgets('seven navigation destinations display at phone widths', (
    tester,
  ) async {
    await start(tester, size: const Size(320, 640));
    expect(find.text('HTML'), findsOneWidget);
    expect(find.byKey(const Key('home-continue')), findsOneWidget);
    for (var i = 0; i < 7; i++) {
      await tester.ensureVisible(find.byKey(Key('nav-$i')));
      await tester.tap(find.byKey(Key('nav-$i')));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: 'destination $i');
    }
  });

  testWidgets('catalog search and selection update the learning path', (
    tester,
  ) async {
    final controller = await start(tester);
    await tester.tap(find.byTooltip('Choisir un parcours'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'python');
    await tester.pumpAndSettle();
    expect(find.text('HTML'), findsNothing);
    await tester.tap(find.text('Python'));
    await tester.pumpAndSettle();
    expect(controller.course.id, 'python');
    expect(find.text('Python'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('quiz mistakes are saved and successful retry earns XP', (
    tester,
  ) async {
    final controller = await start(tester);
    await controller.selectCourse('python');
    await tester.pumpAndSettle();
    await showInList(
      tester,
      find.byKey(const Key('course-outline')),
      'home-path',
    );
    await tester.tap(find.byKey(const Key('course-outline')));
    await tester.pumpAndSettle();
    await showInList(
      tester,
      find.byKey(const Key('outline-search')),
      'outline-lessons',
    );
    await tester.enterText(
      find.byKey(const Key('outline-search')),
      'Nommer une valeur',
    );
    await tester.pumpAndSettle();
    await showInList(
      tester,
      find.byKey(const Key('outline-py-variable')),
      'outline-lessons',
    );
    await tester.tap(find.byKey(const Key('outline-py-variable')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Quiz'));
    await tester.pumpAndSettle();
    final lesson = lessonsById['py-variable']!;
    final wrongAnswer = find.text(
      lesson.answers[(lesson.correct + 1) % lesson.answers.length],
    );
    await showInList(tester, wrongAnswer, 'quiz-workspace');
    await tester.tap(wrongAnswer);
    await tester.pump();
    await showInList(tester, find.text('VÉRIFIER'), 'quiz-workspace');
    await tester.tap(find.text('VÉRIFIER'));
    await tester.pumpAndSettle();
    expect(controller.data.mistakes, {'py-variable'});
    expect(find.text('Essaie encore'), findsOneWidget);
    await passLessonQuiz(tester, lesson);
    expect(controller.data.completed, isEmpty);
    await tester.tap(find.text('Code'));
    await tester.pumpAndSettle();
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
    expect(controller.data.xp, 20);
    expect(controller.data.mistakes, isEmpty);
    await tester.tap(find.text('RETOUR AU PARCOURS'));
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();
    await showInList(
      tester,
      find.byKey(const Key('home-continue')),
      'home-path',
    );
    expect(find.text(controller.course.lessons.first.title), findsWidgets);
    expect(tester.takeException(), isNull);
  });

  testWidgets('search with no matches has an explicit empty state', (
    tester,
  ) async {
    await start(tester);
    await tester.ensureVisible(find.byKey(const Key('nav-5')));
    await tester.tap(find.byKey(const Key('nav-5')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'zzzz-no-match');
    await tester.pumpAndSettle();
    expect(
      find.text('Aucune fiche trouvée. Essaie un autre mot.'),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('discovery filter and accent-free search find PostgreSQL', (
    tester,
  ) async {
    await start(tester, size: const Size(360, 800));
    await tester.tap(find.byTooltip('Choisir un parcours'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('discovery-filter')));
    await tester.pumpAndSettle();
    expect(
      find.text('18 cours trouvés · 18 programmes avec projets'),
      findsOneWidget,
    );
    await tester.enterText(
      find.byKey(const Key('catalog-search')),
      'postgresql',
    );
    await tester.pumpAndSettle();
    await showInList(tester, find.text('PostgreSQL'), 'catalog-content');
    await tester.tap(find.text('PostgreSQL'));
    await tester.pumpAndSettle();
    expect(find.text('PostgreSQL'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('career can be selected and resumed from its detail screen', (
    tester,
  ) async {
    final controller = await start(tester);
    await tester.tap(find.byTooltip('Choisir un parcours'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('career-filter')));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('DevOps'));
    await tester.tap(find.text('DevOps'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('start-path')));
    await tester.pumpAndSettle();
    expect(controller.learningPath?.id, 'devops');
    expect(controller.course.id, 'terminal');
    expect(find.text('DevOps'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'next lesson button opens actual next lesson without losing progress',
    (tester) async {
      final controller = await start(tester);
      await controller.selectCourse('python');
      await tester.pumpAndSettle();
      await showInList(
        tester,
        find.byKey(const Key('course-outline')),
        'home-path',
      );
      await tester.tap(find.byKey(const Key('course-outline')));
      await tester.pumpAndSettle();
      await showInList(
        tester,
        find.byKey(const Key('outline-search')),
        'outline-lessons',
      );
      await tester.enterText(
        find.byKey(const Key('outline-search')),
        'Nommer une valeur',
      );
      await tester.pumpAndSettle();
      await showInList(
        tester,
        find.byKey(const Key('outline-py-variable')),
        'outline-lessons',
      );
      await tester.tap(find.byKey(const Key('outline-py-variable')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Quiz'));
      await tester.pumpAndSettle();
      final lesson = lessonsById['py-variable']!;
      await passLessonQuiz(tester, lesson);
      await tester.tap(find.text('Code'));
      await tester.pumpAndSettle();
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
      await tester.tap(find.byKey(const Key('next-lesson')));
      await tester.pump();
      await tester.runAsync(() => DocumentLibrary.load());
      await tester.pumpAndSettle();
      expect(find.text(controller.course.lessons.first.title), findsWidgets);
      expect(controller.data.completed, {'py-variable'});
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'home keeps separate touch targets and a scrollable course at double text size',
    (tester) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final controller = LearningController(MemoryStorage());
      await tester.pumpWidget(
        MaterialApp(
          theme: learningTheme(0xFF26AFE4),
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(2)),
            child: child!,
          ),
          home: LearningHome(controller: controller),
        ),
      );
      await tester.pumpAndSettle();
      final continueButton = find.byKey(const Key('home-continue'));
      final outline = find.byKey(const Key('course-outline'));
      final position = tester
          .state<ScrollableState>(
            find
                .descendant(
                  of: find.byKey(const Key('home-path')),
                  matching: find.byType(Scrollable),
                )
                .first,
          )
          .position;
      await showInList(tester, continueButton, 'home-path');
      final continueBottom =
          tester.getBottomLeft(continueButton).dy + position.pixels;
      await showInList(tester, outline, 'home-path');
      expect(
        tester.getTopLeft(outline).dy + position.pixels - continueBottom,
        greaterThanOrEqualTo(12),
      );
      for (var i = 0; i < 7; i++) {
        final target = find.byKey(Key('nav-$i'));
        expect(tester.getSize(target).width, greaterThanOrEqualTo(48));
        expect(tester.getSize(target).height, greaterThanOrEqualTo(48));
      }
      await tester.tap(outline);
      await tester.pumpAndSettle();
      expect(find.text('Programme'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}
