import 'package:code_libre/data/catalog.dart';
import 'package:code_libre/data/documentary.dart';
import 'package:code_libre/data/manuals.dart';
import 'package:code_libre/data/supplied_documents.dart';
import 'package:code_libre/data/progress.dart';
import 'package:code_libre/main.dart';
import 'package:code_libre/ui/example_workbench.dart';
import 'package:code_libre/ui/documentary_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'learning_helpers.dart';
import 'progress_test.dart' show MemoryStorage;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  // Resolve the cached asset future outside the widget test's fake clock.
  late DocumentLibrary readingLibrary;
  setUpAll(() async {
    await ManualCatalog.load(reload: true);
    await SuppliedDocuments.load();
    readingLibrary = await DocumentLibrary.load(reload: true);
  });

  Future<void> settleReading(WidgetTester tester) async {
    await tester.pump();
    // Asset decoding can use an isolate, outside the widget test's fake clock.
    await tester.runAsync(() => DocumentLibrary.load());
    await tester.pumpAndSettle();
  }

  Future<(LearningController, MemoryStorage)> start(
    WidgetTester tester,
    String courseId,
  ) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final storage = MemoryStorage();
    final controller = LearningController(storage);
    await controller.selectCourse(courseId);
    // These tests exercise the historical readings after the learner's first steps.
    await controller.change(
      (data) => data.completed.addAll(
        foundationLessonsFor(courseId).map((lesson) => lesson.id),
      ),
    );
    await tester.pumpWidget(CodeLibreApp(controller: controller));
    await tester.pumpAndSettle();
    await showInList(
      tester,
      find.byKey(const Key('course-outline')),
      'home-path',
    );
    await tester.tap(find.byKey(const Key('course-outline')));
    await tester.pumpAndSettle();
    final firstReading = beginnerLessons[courseId]!.first;
    await showInList(
      tester,
      find.byKey(const Key('outline-search')),
      'outline-lessons',
    );
    await tester.enterText(
      find.byKey(const Key('outline-search')),
      firstReading.title,
    );
    await tester.pumpAndSettle();
    await showInList(
      tester,
      find.byKey(Key('outline-${firstReading.id}')),
      'outline-lessons',
    );
    await tester.tap(find.byKey(Key('outline-${firstReading.id}')));
    await settleReading(tester);
    return (controller, storage);
  }

  testWidgets('a new HTML learner reads the role of markup before any quiz', (
    tester,
  ) async {
    final (controller, _) = await start(tester, 'html');
    expect(find.text('Découvrir HTML et les pages web'), findsWidgets);
    expect(find.textContaining('est un langage de balisage'), findsOneWidget);
    expect(find.text('Quiz'), findsNothing);
    await showInList(
      tester,
      find.text('<p>Mon chat est très grincheux</p>'),
      'reading-lesson-content',
    );
    expect(find.text('<p>Mon chat est très grincheux</p>'), findsOneWidget);
    final codeBlock = readingLibrary
        .resolveReading(beginnerLessons['html']!.first.reading!)
        .expand((excerpt) => excerpt.blocks)
        .firstWhere((block) => block.kind == 'code');
    final tryCode = find.byKey(Key('reading-try-code-${codeBlock.id}'));
    await showInList(tester, tryCode, 'reading-lesson-content');
    expect(
      tester.getTopLeft(tryCode).dy -
          tester
              .getBottomLeft(find.byKey(Key('reading-block-${codeBlock.id}')))
              .dy,
      greaterThanOrEqualTo(16),
    );
    await tester.tap(tryCode);
    await tester.pumpAndSettle();
    final workbench = tester.widget<ExampleWorkbench>(
      find.byType(ExampleWorkbench),
    );
    expect(workbench.initialCode, codeBlock.text);
    expect(workbench.studyId, 'reading-code:${codeBlock.id}');
    expect(workbench.language, 'HTML');
    await tester.tap(find.byTooltip('Enregistrer et fermer le laboratoire'));
    await tester.pumpAndSettle();
    expect(
      controller.data.completed,
      foundationLessonsFor('html').map((lesson) => lesson.id).toSet(),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'Python goes through every explanation before its first coding task',
    (tester) async {
      final (controller, storage) = await start(tester, 'python');
      for (final lesson in beginnerLessons['python']!) {
        expect(find.text(lesson.title), findsWidgets);
        expect(find.text('Code'), findsNothing);
        for (final excerpt in readingLibrary.resolveReading(lesson.reading!)) {
          for (final block in excerpt.blocks.where((block) => block.adapted)) {
            final example = find.byKey(Key('reading-block-${block.id}'));
            await showInList(tester, example, 'reading-lesson-content');
            expect(tester.widget<SelectableText>(example).data, block.text);
            expect(find.text(block.original.text), findsNothing);
            if (block.explanation.isNotEmpty) {
              await showInList(
                tester,
                find.text(block.explanation),
                'reading-lesson-content',
              );
            }
          }
        }
        final next = find.byKey(const Key('continue-reading-lesson'));
        await showInList(tester, next, 'reading-lesson-content');
        await tester.tap(next);
        await settleReading(tester);
        expect(tester.takeException(), isNull, reason: lesson.id);
      }
      expect(
        find.text('Nommer une valeur et rendre un résultat'),
        findsWidgets,
      );
      expect(find.text('Code'), findsOneWidget);
      expect(controller.data.completed, {
        ...foundationLessonsFor('python').map((lesson) => lesson.id),
        ...beginnerLessons['python']!.map((lesson) => lesson.id),
      });
      expect(controller.data.xp, 0);
      expect(controller.todayCount, 0);
      final restarted = LearningController(storage);
      await restarted.load();
      expect(
        restarted.nextLessonAfter('py-start-return')?.lesson.id,
        'py-variable',
      );
    },
    timeout: const Timeout(Duration(minutes: 2)),
  );

  testWidgets('a reading stays open when saving fails and can be retried', (
    tester,
  ) async {
    final (controller, storage) = await start(tester, 'html');
    storage.failNext = true;
    final next = find.byKey(const Key('continue-reading-lesson'));
    await showInList(tester, next, 'reading-lesson-content');
    await tester.tap(next);
    await settleReading(tester);
    expect(
      controller.data.completed,
      foundationLessonsFor('html').map((lesson) => lesson.id).toSet(),
    );
    expect(find.text('Découvrir HTML et les pages web'), findsWidgets);
    await tester.drag(find.byType(SnackBar), const Offset(0, 200));
    await tester.pumpAndSettle();
    await tester.tap(next);
    await settleReading(tester);
    expect(controller.data.completed, {
      ...foundationLessonsFor('html').map((lesson) => lesson.id),
      'html-start-web',
    });
    expect(find.text('Comprendre une balise et son contenu'), findsWidgets);
    expect(controller.data.xp, 0);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'HTML keeps notices in the course Documentation instead of repeating them in a reading',
    (tester) async {
      await start(tester, 'html');
      expect(find.text('SOURCE ET LICENCE'), findsNothing);
      expect(find.text('Mozilla Contributors · MDN Web Docs'), findsNothing);
      await showInList(
        tester,
        find.byKey(const Key('continue-reading-lesson')),
        'reading-lesson-content',
      );
      expect(find.byKey(const Key('reading-documentation')), findsNothing);
      await tester.pageBack();
      await tester.pumpAndSettle();
      final documentation = find.byKey(const Key('outline-manual-path'));
      await showInList(tester, documentation, 'outline-lessons');
      await tester.tap(documentation);
      await tester.pump();
      await tester.runAsync(() => SuppliedDocuments.load());
      await tester.pumpAndSettle();
      final library = find.byKey(const Key('documentation-sources'));
      await showInList(tester, library, 'course-documentation-content');
      await tester.tap(library);
      await tester.pump();
      await tester.runAsync(() => DocumentLibrary.load());
      await tester.pumpAndSettle();
      final document = readingLibrary
          .resolveReading(beginnerLessons['html']!.first.reading!)
          .first
          .document;
      final source = find.byKey(Key('document-${document.id}'));
      await showInList(tester, source, 'documentary-content');
      await tester.tap(source);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('document-info')));
      await tester.pumpAndSettle();
      expect(find.byType(DocumentInfoScreen), findsOneWidget);
      expect(find.text('Provenance et licence'), findsOneWidget);
      expect(find.text('Mozilla Contributors · MDN Web Docs'), findsOneWidget);
      expect(find.textContaining('Python Capture'), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );
}
