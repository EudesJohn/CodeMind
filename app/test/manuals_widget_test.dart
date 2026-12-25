import 'dart:convert';
import 'package:code_libre/data/manuals.dart';
import 'package:code_libre/data/catalog.dart';
import 'package:code_libre/data/progress.dart';
import 'package:code_libre/ui/home.dart';
import 'package:code_libre/ui/lesson_screen.dart';
import 'package:code_libre/ui/example_workbench.dart';
import 'package:code_libre/ui/manuals_screen.dart';
import 'package:code_libre/ui/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'progress_test.dart' show MemoryStorage;
import 'learning_helpers.dart';

void main() {
  setUpAll(() => ManualCatalog.load(reload: true));
  testWidgets(
    'a failed notebook save keeps the learner’s work and does not close the screen',
    (tester) async {
      final storage = MemoryStorage();
      final controller = LearningController(storage);
      await tester.pumpWidget(
        MaterialApp(
          theme: learningTheme(0xFF26AFE4),
          home: Scaffold(
            body: Builder(
              builder: (context) => FilledButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (_) => ManualNotesScreen(
                      studyId: 'manual:topic',
                      title: 'Mon projet',
                      controller: controller,
                    ),
                  ),
                ),
                child: const Text('Ouvrir'),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Ouvrir'));
      await tester.pumpAndSettle();
      const text = 'prix = 3\nprint(prix * 2)\nRésultat observé : 6';
      await tester.enterText(
        find.byKey(const Key('manual-notes-editor')),
        text,
      );
      storage.failNext = true;
      await tester.tap(find.byTooltip('Enregistrer et fermer le carnet'));
      await tester.pumpAndSettle();
      expect(find.byType(ManualNotesScreen), findsOneWidget);
      expect(
        tester
            .widget<TextField>(find.byKey(const Key('manual-notes-editor')))
            .controller!
            .text,
        text,
      );
      expect(controller.data.sourceNotes, isEmpty);
      await tester.tap(find.byTooltip('Enregistrer et fermer le carnet'));
      await tester.pumpAndSettle();
      expect(find.byType(ManualNotesScreen), findsNothing);
      final restored = LearningController(storage);
      await restored.load();
      expect(restored.data.sourceNotes['manual:topic'], text);
      expect(restored.data.completed, isEmpty);
      expect(tester.takeException(), isNull);
    },
  );
  testWidgets(
    'the primary course path starts with an interactive introduction and offers its program',
    (tester) async {
      final controller = LearningController(MemoryStorage());
      await controller.selectCourse('python');
      await tester.pumpWidget(
        MaterialApp(
          theme: learningTheme(0xFF26AFE4),
          home: Scaffold(body: PathScreen(controller: controller)),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byType(ManualPathScreen), findsNothing);
      expect(find.byKey(const Key('course-outline')), findsOneWidget);
      await showInList(
        tester,
        find.byKey(const Key('home-continue')),
        'home-path',
      );
      await tester.tap(find.byKey(const Key('home-continue')));
      await tester.pumpAndSettle();
      expect(
        tester.widget<LessonScreen>(find.byType(LessonScreen)).lesson.id,
        'python-zero-introduction',
      );
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'source sections advance in order and a failed save cannot skip a concept',
    (tester) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final storage = MemoryStorage();
      final controller = LearningController(storage);
      final manual = ManualDocument.decode(
        jsonEncode({
          'schemaVersion': 1,
          'id': 'python',
          'title': 'Python pas à pas',
          'url': 'https://docs.python.org/fr/3.14/',
          'license': 'PSF-2.0',
          'licenseUrl': 'https://docs.python.org/fr/3.14/license.html',
          'licenseText': 'Notice de licence',
          'snapshot': 'a' * 64,
          'pages': 2,
          'sections': [
            {
              'id': 'numbers',
              'title': 'Calculer avant les fonctions',
              'stage': '01 · Bases',
              'url':
                  'https://docs.python.org/fr/3.14/tutorial/introduction.html',
              'blocks': [
                {
                  'kind': 'text',
                  'text': 'Lire une expression puis afficher le résultat.',
                },
                {'kind': 'code', 'text': 'prix = 3\nprint(prix * 2)'},
              ],
            },
            {
              'id': 'functions',
              'title': 'Comprendre une fonction',
              'stage': '02 · Fonctions',
              'url':
                  'https://docs.python.org/fr/3.14/tutorial/controlflow.html',
              'blocks': [
                {
                  'kind': 'text',
                  'text': 'Définir une fonction après les bases.',
                },
              ],
            },
          ],
        }),
      );
      await tester.pumpWidget(
        MaterialApp(
          theme: learningTheme(0xFF26AFE4),
          home: ManualReadingScreen(
            manual: manual,
            section: manual.sections.first,
            controller: controller,
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('prix = 3\nprint(prix * 2)'), findsOneWidget);
      final tryCode = find.byKey(const Key('manual-try-code-1'));
      await showInList(tester, tryCode, 'manual-reading-content');
      await tester.tap(tryCode);
      await tester.pumpAndSettle();
      final workbench = tester.widget<ExampleWorkbench>(
        find.byType(ExampleWorkbench),
      );
      expect(
        workbench.studyId,
        'manual-code:${manual.readKey(manual.sections.first)}:1',
      );
      expect(workbench.initialCode, 'prix = 3\nprint(prix * 2)');
      expect(workbench.language, 'Python');
      await tester.tap(find.byTooltip('Enregistrer et fermer le laboratoire'));
      await tester.pumpAndSettle();
      final next = find.byKey(const Key('manual-continue'));
      await tester.scrollUntilVisible(
        next,
        200,
        scrollable: find.byType(Scrollable).first,
      );
      storage.failNext = true;
      await tester.tap(next);
      await tester.pumpAndSettle();
      expect(controller.data.documentReads, isEmpty);
      expect(find.text('Calculer avant les fonctions'), findsWidgets);
      ScaffoldMessenger.of(
        tester.element(find.byType(Scaffold)),
      ).removeCurrentSnackBar();
      await tester.pumpAndSettle();
      await tester.tap(next);
      await tester.pumpAndSettle();
      expect(find.text('Comprendre une fonction'), findsWidgets);
      final restored = LearningController(storage);
      await restored.load();
      expect(restored.data.documentReads, {
        manual.readKey(manual.sections.first),
      });
      expect(restored.data.completed, isEmpty);
      expect(restored.data.xp, 0);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'manual path presents the course foundations before reading and requires no other course',
    (tester) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final controller = LearningController(MemoryStorage());
      final course = coursesById['react']!;
      final foundations = foundationLessonsFor(course.id);
      await tester.pumpWidget(
        MaterialApp(
          theme: learningTheme(0xFF26AFE4),
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(2)),
            child: child!,
          ),
          home: ManualPathScreen(course: course, controller: controller),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byTooltip('Bibliothèque de sources'), findsNothing);
      await showInList(
        tester,
        find.textContaining('sans avoir suivi un autre cours'),
        'manual-path-list',
      );
      expect(
        find.textContaining('sans avoir suivi un autre cours'),
        findsOneWidget,
      );
      final intro = find.byKey(
        Key('manual-foundation-${foundations.first.id}'),
      );
      await showInList(tester, intro, 'manual-path-list');
      await tester.tap(intro);
      await tester.pumpAndSettle();
      expect(
        tester.widget<LessonScreen>(find.byType(LessonScreen)).lesson.id,
        'react-zero-introduction',
      );
      await tester.tap(find.byTooltip('Fermer et sauvegarder le brouillon'));
      await tester.pumpAndSettle();
      final lastFoundation = find.byKey(
        Key('manual-foundation-${foundations.last.id}'),
      );
      await showInList(tester, lastFoundation, 'manual-path-list');
      final scrollable = tester.state<ScrollableState>(
        find
            .descendant(
              of: find.byKey(const Key('manual-path-list')),
              matching: find.byType(Scrollable),
            )
            .first,
      );
      final foundationTop =
          tester.getTopLeft(lastFoundation).dy + scrollable.position.pixels;
      await showInList(
        tester,
        find.text('02 · Lectures et projets'),
        'manual-path-list',
      );
      expect(
        foundationTop,
        lessThan(
          tester.getTopLeft(find.text('02 · Lectures et projets')).dy +
              scrollable.position.pixels,
        ),
      );
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'manual reading keeps practice actions separate and notices in their dedicated screen',
    (tester) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final manual = ManualDocument.decode(
        jsonEncode({
          'schemaVersion': 1,
          'id': 'sample',
          'title':
              'Mon manuel de pratique pour comprendre, modifier et expliquer un programme pas à pas',
          'url': 'https://example.org/manual/',
          'license': 'Licence du manuel',
          'licenseUrl': 'https://example.org/license/',
          'licenseText': 'Notice exacte : auteur, droits et conditions.',
          'snapshot': 'b' * 64,
          'pages': 1,
          'limitations': ['Copie de la section de démarrage uniquement.'],
          'sections': [
            {
              'id': 'first',
              'title':
                  'Comprendre un exemple complet avant de modifier son premier programme',
              'stage':
                  'Les bases et le vocabulaire pour commencer depuis le début',
              'url': 'https://example.org/manual/first',
              'blocks': [
                {
                  'kind': 'text',
                  'text': 'Une explication pour découvrir la pratique.',
                },
                {
                  'kind': 'code',
                  'text':
                      'print("Une longue ligne de code qui doit rester lisible en faisant défiler horizontalement son exemple.")',
                },
                {'kind': 'code', 'text': 'print(3 + 4)'},
              ],
            },
          ],
        }),
      );
      await tester.pumpWidget(
        MaterialApp(
          theme: learningTheme(0xFF26AFE4),
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(2)),
            child: child!,
          ),
          home: ManualReadingScreen(
            manual: manual,
            section: manual.sections.first,
            controller: LearningController(MemoryStorage()),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byTooltip('Source et licence'), findsNothing);
      expect(find.text(manual.licenseText), findsNothing);
      for (final index in [1, 2]) {
        final tryCode = find.byKey(Key('manual-try-code-$index'));
        await showInList(tester, tryCode, 'manual-reading-content');
        expect(tryCode, findsOneWidget);
        expect(tester.getSize(tryCode).height, greaterThanOrEqualTo(48));
        expect(tester.takeException(), isNull);
      }
      final notebook = find.byKey(const Key('manual-notebook'));
      await showInList(tester, notebook, 'manual-reading-content');
      expect(notebook, findsOneWidget);
      expect(find.text('Mon carnet de pratique'), findsOneWidget);
      expect(
        find.descendant(of: find.byType(AppBar), matching: notebook),
        findsNothing,
      );
      final scrollable = tester.state<ScrollableState>(
        find
            .descendant(
              of: find.byKey(const Key('manual-reading-content')),
              matching: find.byType(Scrollable),
            )
            .first,
      );
      final notebookBottom =
          tester.getBottomLeft(notebook).dy + scrollable.position.pixels;
      final continueButton = find.byKey(const Key('manual-continue'));
      await showInList(tester, continueButton, 'manual-reading-content');
      expect(
        tester.getTopLeft(continueButton).dy +
            scrollable.position.pixels -
            notebookBottom,
        greaterThanOrEqualTo(12),
      );
      expect(find.byKey(const Key('manual-documentation')), findsNothing);
      expect(find.text('Source et licence'), findsNothing);
      await tester.pumpWidget(
        MaterialApp(
          theme: learningTheme(0xFF26AFE4),
          home: ManualInfoScreen(manual: manual),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byType(ManualInfoScreen), findsOneWidget);
      await showInList(
        tester,
        find.text(manual.licenseText),
        'manual-info-content',
      );
      expect(find.text(manual.licenseText), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('project requirements and output are readable before its notebook', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final catalog = ManualCatalog.decode(jsonEncode({
      'schemaVersion': 1,
      'courses': [
        {'id': 'tailwindcss', 'name': 'Tailwind CSS', 'sources': ['guide'], 'stages': []},
        {'id': 'css', 'name': 'CSS', 'sources': [], 'stages': []},
      ],
      'sources': [
        {'id': 'guide', 'title': 'Cours original', 'url': 'https://example.org/course/', 'offline': false},
      ],
    }));
    await tester.pumpWidget(MaterialApp(
      theme: learningTheme(0xFF26AFE4),
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(2)),
        child: child!,
      ),
      home: ManualProjectScreen(
        courseId: 'tailwindcss',
        project: {
          'id': 'historic-interface', 'title': 'Créer une interface', 'source': 'guide',
          'url': 'https://example.org/course/project', 'requires': ['css', 'tailwindcss'],
          'review': {
            'deliverable': 'Une page responsive avec ses fichiers de styles.',
            'learnerRequirements': ['La série utilise Tailwind CSS 1. Prépare cette version pour suivre ses étapes.'],
          },
        },
        catalog: catalog,
        controller: LearningController(MemoryStorage()),
      ),
    ));
    await tester.pumpAndSettle();
    for (final text in [
      'Une page responsive avec ses fichiers de styles.',
      'Notions utiles : CSS, Tailwind CSS.',
      'La série utilise Tailwind CSS 1. Prépare cette version pour suivre ses étapes.',
    ]) {
      await showInList(tester, find.text(text), 'manual-project-content');
      expect(find.text(text), findsOneWidget);
      expect(tester.takeException(), isNull);
    }
    await showInList(tester, find.byKey(const Key('project-notebook')), 'manual-project-content');
    expect(tester.getSize(find.byKey(const Key('project-notebook'))).height,
        greaterThanOrEqualTo(48));
    expect(tester.takeException(), isNull);
  });
}
