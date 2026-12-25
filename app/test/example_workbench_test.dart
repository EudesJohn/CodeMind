import 'dart:async';

import 'package:code_libre/data/progress.dart';
import 'package:code_libre/ui/example_workbench.dart';
import 'package:code_libre/ui/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'learning_helpers.dart';
import 'progress_test.dart' show MemoryStorage;

class _DelayedStorage extends MemoryStorage {
  final firstWrite = Completer<void>();
  bool _first = true;

  @override
  Future<void> write(String source) async {
    if (_first) {
      _first = false;
      await firstWrite.future;
    }
    await super.write(source);
  }
}

class _UnavailableStorage extends MemoryStorage {
  bool unavailable = false;

  @override
  Future<void> write(String source) async {
    if (unavailable) throw StateError('disk full');
    await super.write(source);
  }
}

void main() {
  test(
    'interactive Python inputs become source while results stay in the reading',
    () {
      const transcript =
          '>>> points = 2\n>>> for tour in range(2):\n...     print(points + tour)\n...\n2\n3\n>>> print("Le marqueur >>> reste du texte")\nLe marqueur >>> reste du texte';
      expect(
        exampleSource(transcript, 'Python'),
        'points = 2\nfor tour in range(2):\n    print(points + tour)\n\nprint("Le marqueur >>> reste du texte")',
      );
      expect(
        exampleSource('print("Bonjour")\n', 'Python'),
        'print("Bonjour")\n',
      );
      expect(exampleSource(transcript, 'Texte'), transcript);
    },
  );

  test(
    'a shell setup command is distinguished from the Python it launches',
    () {
      expect(exampleLanguage('django', 'python -m venv .venv\n'), 'Terminal');
      expect(exampleLanguage('django', 'print("Mon site")'), 'Python');
      expect(exampleLanguage('php', '<h1>Mon site</h1>'), 'HTML');
      expect(exampleLanguage('php', '<?php echo "Mon site";'), 'PHP');
    },
  );

  testWidgets(
    'a documentary example has its own saved editable code without marking a reading done',
    (tester) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final storage = _UnavailableStorage();
      final controller = LearningController(storage);
      const key = 'reading-code:fixed-document:block-17';
      await tester.pumpWidget(
        MaterialApp(
          theme: learningTheme(0xff00b681),
          home: ExampleWorkbench(
            title: 'Essayer une variable',
            studyId: key,
            initialCode: 'int points = 2;',
            language: 'Java',
            controller: controller,
          ),
        ),
      );
      await tester.pumpAndSettle();
      const code = 'int points = 4;\n// Encore un essai 🌟';
      storage.unavailable = true;
      await tester.enterText(
        find.byKey(const Key('example-code-editor')),
        code,
      );
      await showInList(
        tester,
        find.byKey(const Key('save-example-code')),
        'example-workbench',
      );
      await tester.tap(find.byKey(const Key('save-example-code')));
      await tester.pumpAndSettle();
      expect(controller.data.sourceNotes[key], isNull);
      await showInList(
        tester,
        find.byKey(const Key('example-code-editor')),
        'example-workbench',
      );
      expect(
        tester
            .widget<TextField>(find.byKey(const Key('example-code-editor')))
            .controller!
            .text,
        code,
      );
      await showInList(
        tester,
        find.byKey(const Key('save-example-code')),
        'example-workbench',
      );
      storage.unavailable = false;
      await tester.tap(find.byKey(const Key('save-example-code')));
      await tester.pumpAndSettle();
      final restored = LearningController(storage);
      await restored.load();
      expect(restored.data.sourceNotes[key], code);
      expect(restored.data.completed, isEmpty);
      expect(restored.data.documentReads, isEmpty);
      expect(restored.data.xp, 0);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'an example autosaves under its existing study id and restores it',
    (tester) async {
      final storage = MemoryStorage();
      final controller = LearningController(storage);
      const studyId = 'reading-code:existing-document:block-42';
      await controller.saveManualStudy(studyId, 'print("ancien brouillon")');
      await tester.pumpWidget(
        MaterialApp(
          home: ExampleWorkbench(
            title: 'Un essai',
            studyId: studyId,
            initialCode: 'print("départ")',
            language: 'Python',
            controller: controller,
          ),
        ),
      );
      await tester.pumpAndSettle();
      final editor = find.byKey(const Key('example-code-editor'));
      expect(
        tester.widget<TextField>(editor).controller!.text,
        'print("ancien brouillon")',
      );
      const revision = 'print("été 日本語 🐍")';
      await tester.enterText(editor, revision);
      await tester.pump(const Duration(milliseconds: 800));
      await tester.pumpAndSettle();
      final restored = LearningController(storage);
      await restored.load();
      expect(restored.data.sourceNotes[studyId], revision);
      expect(restored.data.completed, isEmpty);
      expect(restored.data.documentReads, isEmpty);
      expect(restored.data.xp, 0);
    },
  );

  testWidgets(
    'external examples keep one copy action and preserve their draft',
    (tester) async {
      final storage = MemoryStorage();
      final controller = LearningController(storage);
      const studyId = 'reading-code:existing-document:block-node';
      await tester.pumpWidget(
        MaterialApp(
          home: ExampleWorkbench(
            title: 'Un exemple Node.js',
            studyId: studyId,
            initialCode: 'console.log(42);',
            language: 'JavaScript',
            courseId: 'nodejs',
            controller: controller,
          ),
        ),
      );
      final editor = find.byKey(const Key('example-code-editor'));
      const revision = 'const fs = require("node:fs");\nconsole.log(fs);';
      await tester.enterText(editor, revision);
      await tester.pump(const Duration(milliseconds: 800));
      await tester.pumpAndSettle();
      await showInList(tester, find.text('Copier'), 'example-workbench');
      expect(find.text('Copier'), findsOneWidget);
      expect(find.text('Copier le code'), findsNothing);
      await showInList(
        tester,
        find.textContaining('modules ou fichiers du projet'),
        'example-workbench',
      );
      expect(find.text('Exécuter'), findsNothing);
      expect(
        find.textContaining('modules ou fichiers du projet'),
        findsOneWidget,
      );
      final restored = LearningController(storage);
      await restored.load();
      expect(restored.data.sourceNotes[studyId], revision);
      expect(restored.data.completed, isEmpty);
      expect(restored.data.documentReads, isEmpty);
      expect(restored.data.xp, 0);
    },
  );

  testWidgets('backgrounding flushes an example before its autosave delay', (
    tester,
  ) async {
    final storage = MemoryStorage();
    final controller = LearningController(storage);
    const studyId = 'reading-code:existing-document:block-43';
    await tester.pumpWidget(
      MaterialApp(
        home: ExampleWorkbench(
          title: 'Un essai',
          studyId: studyId,
          initialCode: 'const n = 2;',
          language: 'JavaScript',
          controller: controller,
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const Key('example-code-editor')),
      'const n = 43;',
    );
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    await tester.pump();
    await tester.pump();
    expect(controller.data.sourceNotes[studyId], 'const n = 43;');
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets(
    'autosave drains edits made while the previous write is pending',
    (tester) async {
      final storage = _DelayedStorage();
      final controller = LearningController(storage);
      const studyId = 'manual-code:stable-document:7';
      await tester.pumpWidget(
        MaterialApp(
          home: ExampleWorkbench(
            title: 'Un essai',
            studyId: studyId,
            initialCode: 'print(1)',
            language: 'Python',
            controller: controller,
          ),
        ),
      );
      await tester.pumpAndSettle();
      final editor = find.byKey(const Key('example-code-editor'));
      await tester.enterText(editor, 'print(2)');
      await tester.pump(const Duration(milliseconds: 800));
      expect(tester.widget<TextField>(editor).readOnly, isFalse);
      await tester.enterText(editor, 'print(3)');
      storage.firstWrite.complete();
      await tester.pumpAndSettle();
      final restored = LearningController(storage);
      await restored.load();
      expect(restored.data.sourceNotes[studyId], 'print(3)');
      await tester.pumpWidget(const SizedBox.shrink());
    },
  );

  testWidgets('failed save keeps the route and a second back action saves it', (
    tester,
  ) async {
    final storage = MemoryStorage();
    final controller = LearningController(storage);
    const studyId = 'reading-code:stable-document:block-44';
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () => Navigator.of(context).push<void>(
                MaterialPageRoute(
                  builder: (_) => ExampleWorkbench(
                    title: 'Un essai',
                    studyId: studyId,
                    initialCode: 'print(1)',
                    language: 'Python',
                    controller: controller,
                  ),
                ),
              ),
              child: const Text('Ouvrir l’exemple'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Ouvrir l’exemple'));
    await tester.pumpAndSettle();
    final editor = find.byKey(const Key('example-code-editor'));
    await tester.enterText(editor, 'print(44)');
    storage.failNext = true;
    final back = find.byTooltip('Enregistrer et fermer le laboratoire');
    await tester.tap(back);
    await tester.pumpAndSettle();
    expect(find.byType(ExampleWorkbench), findsOneWidget);
    expect(tester.widget<TextField>(editor).controller!.text, 'print(44)');
    expect(controller.data.sourceNotes[studyId], isNull);
    await tester.tap(back);
    await tester.pumpAndSettle();
    expect(find.byType(ExampleWorkbench), findsNothing);
    final restored = LearningController(storage);
    await restored.load();
    expect(restored.data.sourceNotes[studyId], 'print(44)');
  });
}
