import 'dart:async';

import 'package:code_libre/data/catalog.dart';
import 'package:code_libre/data/progress.dart';
import 'package:code_libre/ui/lesson_screen.dart';
import 'package:code_libre/ui/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'learning_helpers.dart';
import 'progress_test.dart' show MemoryStorage;

class _SlowStorage extends MemoryStorage {
  Completer<void>? gate;

  @override
  Future<void> write(String source) async {
    await gate?.future;
    await super.write(source);
  }
}

void main() {
  Future<LearningController> open(
    WidgetTester tester,
    MemoryStorage storage,
  ) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final controller = LearningController(storage);
    await tester.pumpWidget(
      MaterialApp(
        theme: learningTheme(0xff26afe4),
        home: LessonScreen(
          lesson: lessonsById['java-types']!,
          controller: controller,
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Code'));
    await tester.pumpAndSettle();
    return controller;
  }

  testWidgets('automatic drafts preserve typing made during a slow write', (
    tester,
  ) async {
    final storage = _SlowStorage();
    final controller = await open(tester, storage);
    storage.gate = Completer<void>();
    final field = find.byKey(const Key('code-editor'));
    await tester.enterText(field, 'System.out.println("premier");');
    await tester.pump(const Duration(milliseconds: 700));
    expect(tester.widget<TextField>(field).readOnly, isFalse);
    const latest = '\tSystem.out.println("été 🌟 日本語 e\u0301");\n';
    await tester.enterText(field, latest);
    storage.gate!.complete();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 700));
    await tester.pumpAndSettle();
    final restored = LearningController(storage);
    await restored.load();
    expect(restored.data.drafts['java-types'], latest);
    expect(controller.data.completed, isEmpty);
    expect(controller.data.xp, 0);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'a failed automatic save retains the code and can be retried explicitly',
    (tester) async {
      final storage = MemoryStorage();
      final controller = await open(tester, storage);
      const source = 'System.out.println("Je garde mon essai");';
      await tester.enterText(find.byKey(const Key('code-editor')), source);
      storage.failNext = true;
      await tester.pump(const Duration(milliseconds: 700));
      await tester.pumpAndSettle();
      expect(controller.data.drafts['java-types'], isNull);
      await showInList(
        tester,
        find.byKey(const Key('workspace-save-status')),
        'code-workspace',
      );
      expect(find.textContaining('Brouillon non enregistré'), findsOneWidget);
      await showInList(
        tester,
        find.byKey(const Key('save-workspace')),
        'code-workspace',
      );
      await tester.tap(find.byKey(const Key('save-workspace')));
      await tester.pumpAndSettle();
      expect(controller.data.drafts['java-types'], source);
      expect(controller.data.completed, isEmpty);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'backgrounding the application flushes the current code before the debounce',
    (tester) async {
      final storage = MemoryStorage();
      final controller = await open(tester, storage);
      const source = 'System.out.println("Pause");';
      await tester.enterText(find.byKey(const Key('code-editor')), source);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      await tester.pumpAndSettle();
      expect(controller.data.drafts['java-types'], source);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await tester.pumpAndSettle();
      expect(controller.data.xp, 0);
    },
  );
}
