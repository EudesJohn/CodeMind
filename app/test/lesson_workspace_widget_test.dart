import 'package:code_libre/data/catalog.dart';
import 'package:code_libre/data/progress.dart';
import 'package:code_libre/ui/lesson_screen.dart';
import 'package:code_libre/ui/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'learning_helpers.dart';
import 'progress_test.dart' show MemoryStorage;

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
    await controller.selectCourse('java');
    await tester.pumpWidget(
      MaterialApp(
        theme: learningTheme(0xff00b681),
        home: LessonScreen(
          lesson: lessonsById['java-types']!,
          controller: controller,
        ),
      ),
    );
    await tester.pumpAndSettle();
    return controller;
  }

  testWidgets('a clipboard failure leaves the code and editor available', (
    tester,
  ) async {
    final controller = await open(tester, MemoryStorage());
    await tester.tap(find.text('Code'));
    await tester.pumpAndSettle();
    const code = 'System.out.println("Je conserve mon essai 🌟");';
    final field = find.byKey(const Key('code-editor'));
    await tester.enterText(field, code);
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
      if (call.method == 'Clipboard.setData') {
        throw PlatformException(code: 'clipboard-unavailable');
      }
      return null;
    });
    addTearDown(
      () => messenger.setMockMethodCallHandler(SystemChannels.platform, null),
    );
    final copy = find.byKey(const Key('copy-workspace'));
    await showInList(tester, copy, 'code-workspace');
    await tester.tap(copy);
    await tester.pumpAndSettle();
    expect(find.textContaining('Copie indisponible'), findsOneWidget);
    await showInList(tester, field, 'code-workspace');
    expect(tester.widget<TextField>(field).controller!.text, code);
    expect(tester.widget<TextField>(field).readOnly, isFalse);
    expect(controller.data.completed, isEmpty);
    expect(controller.data.xp, 0);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'an example without a guided grader is editable and saves exactly',
    (tester) async {
      final storage = MemoryStorage();
      final controller = await open(tester, storage);
      final lesson = lessonsById['java-types']!;
      expect(lesson.hasCode, isFalse);
      expect(lesson.hasWorkspace, isTrue);
      await tester.tap(find.text('Code'));
      await tester.pumpAndSettle();
      final input = find.byKey(const Key('code-editor'));
      expect(tester.widget<TextField>(input).controller!.text, lesson.example);
      const code =
          'int points = 3;\n\tSystem.out.println("Étoiles 🌟 日本語 : " + points);';
      await tester.enterText(input, code);
      await showInList(
        tester,
        find.byKey(const Key('save-workspace')),
        'code-workspace',
      );
      await tester.tap(find.byKey(const Key('save-workspace')));
      await tester.pumpAndSettle();
      final reloaded = LearningController(storage);
      await reloaded.load();
      expect(reloaded.data.drafts[lesson.id], code);
      expect(controller.data.completed, isEmpty);
      expect(controller.data.xp, 0);
      expect(find.byKey(const Key('check-code')), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'finishing a quiz preserves edits made in its example workspace',
    (tester) async {
      final storage = MemoryStorage();
      await open(tester, storage);
      final lesson = lessonsById['java-types']!;
      await tester.tap(find.text('Code'));
      await tester.pumpAndSettle();
      const code = 'int points = 8;\nSystem.out.println(points);';
      await tester.enterText(find.byKey(const Key('code-editor')), code);
      await passLessonQuiz(tester, lesson);
      final reloaded = LearningController(storage);
      await reloaded.load();
      expect(reloaded.data.completed, contains(lesson.id));
      expect(reloaded.data.drafts[lesson.id], code);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'a failed workspace save keeps the current code available for retry',
    (tester) async {
      final storage = MemoryStorage();
      final controller = await open(tester, storage);
      await tester.tap(find.text('Code'));
      await tester.pumpAndSettle();
      const code = 'System.out.println("Je garde mon essai");';
      await tester.enterText(find.byKey(const Key('code-editor')), code);
      await showInList(
        tester,
        find.byKey(const Key('save-workspace')),
        'code-workspace',
      );
      storage.failNext = true;
      await tester.tap(find.byKey(const Key('save-workspace')));
      await tester.pumpAndSettle();
      expect(controller.data.drafts['java-types'], isNull);
      expect(
        tester
            .widget<TextField>(find.byKey(const Key('code-editor')))
            .controller!
            .text,
        code,
      );
      await tester.tap(find.byKey(const Key('save-workspace')));
      await tester.pumpAndSettle();
      expect(controller.data.drafts['java-types'], code);
      expect(controller.data.completed, isEmpty);
      expect(tester.takeException(), isNull);
    },
  );
}
