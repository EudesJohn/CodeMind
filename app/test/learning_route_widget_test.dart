import 'package:code_libre/data/catalog.dart';
import 'package:code_libre/data/manuals.dart';
import 'package:code_libre/data/progress.dart';
import 'package:code_libre/data/supplied_documents.dart';
import 'package:code_libre/ui/course_outline.dart';
import 'package:code_libre/ui/lesson_screen.dart';
import 'package:code_libre/ui/manuals_screen.dart';
import 'package:code_libre/ui/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'learning_helpers.dart';
import 'progress_test.dart' show MemoryStorage;

Future<void> mountOutline(
  WidgetTester tester,
  Course course,
  LearningController controller, {
  double textScale = 1,
}) async {
  tester.view.physicalSize = const Size(320, 640);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(
    MaterialApp(
      theme: learningTheme(0xFF26AFE4),
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(
          context,
        ).copyWith(textScaler: TextScaler.linear(textScale)),
        child: child!,
      ),
      home: CourseOutlineScreen(course: course, controller: controller),
    ),
  );
  await tester.pumpAndSettle();
}

ScrollableState outlineScroll(WidgetTester tester) =>
    tester.state<ScrollableState>(
      find
          .descendant(
            of: find.byKey(const Key('outline-lessons')),
            matching: find.byType(Scrollable),
          )
          .first,
    );

Future<List<String>> scanOutline(
  WidgetTester tester,
  Set<String> expectedKeys,
) async {
  final position = outlineScroll(tester).position;
  final offsets = <String, double>{};
  position.jumpTo(0);
  await tester.pumpAndSettle();
  for (var scan = 0; scan < 1000; scan++) {
    for (final panel in tester.widgetList<Panel>(find.byType(Panel))) {
      final key = panel.key;
      if (key is! ValueKey<String> || !expectedKeys.contains(key.value)) {
        continue;
      }
      final target = find.byKey(key);
      expect(target, findsOneWidget, reason: key.value);
      final box = tester.renderObject<RenderBox>(target);
      if (!box.hasSize) continue;
      final rect = box.localToGlobal(Offset.zero) & box.size;
      if (!rect.overlaps(
        tester.getRect(find.byKey(const Key('outline-lessons'))),
      )) {
        continue;
      }
      final offset = rect.top + position.pixels;
      expect(
        offset,
        closeTo(offsets.putIfAbsent(key.value, () => offset), 1),
        reason: 'A step must not appear at two positions: ${key.value}',
      );
      expect(tester.getSize(target).width, lessThanOrEqualTo(288));
      if (key.value != 'outline-documentation') {
        expect(tester.getSize(target).height, greaterThanOrEqualTo(48));
        expect(
          find.descendant(
            of: target,
            matching: find.byWidgetPredicate(
              (widget) => widget is ButtonStyleButton,
            ),
          ),
          findsNothing,
          reason: 'The card itself is the single action',
        );
      }
    }
    expect(tester.takeException(), isNull);
    if (position.extentAfter < 1) break;
    position.jumpTo(
      (position.pixels + position.viewportDimension * .65).clamp(
        0.0,
        position.maxScrollExtent,
      ),
    );
    await tester.pumpAndSettle();
  }
  expect(offsets.keys.toSet(), expectedKeys);
  final ordered = offsets.entries.toList()
    ..sort((left, right) => left.value.compareTo(right.value));
  return ordered.map((entry) => entry.key).toList();
}

Future<void> searchOutline(WidgetTester tester, String text) async {
  final search = find.byKey(const Key('outline-search'));
  await showInList(tester, search, 'outline-lessons');
  await tester.enterText(search, text);
  tester.testTextInput.hide();
  await tester.pumpAndSettle();
}

Future<void> selectChapter(WidgetTester tester, String title) async {
  final chapter = find.byKey(const Key('outline-chapter'));
  await showInList(tester, chapter, 'outline-lessons');
  await tester.tap(chapter);
  await tester.pumpAndSettle();
  final option = find.text(title);
  final menu = find.byType(Scrollable).last;
  tester.state<ScrollableState>(menu).position.jumpTo(0);
  await tester.pumpAndSettle();
  await tester.scrollUntilVisible(option, 200, scrollable: menu);
  await tester.ensureVisible(option.last);
  await tester.pumpAndSettle();
  await tester.tap(option.last);
  await tester.pumpAndSettle();
}

Map<String, dynamic> manualStage(
  ManualCatalog catalog,
  String courseId,
  String stageId,
) => (catalog.courses[courseId]!['stages'] as List)
    .cast<Map<String, dynamic>>()
    .singleWhere((stage) => stage['id'] == stageId);

Map<String, dynamic> firstReading(
  ManualCatalog catalog,
  String courseId,
  String stageId,
) =>
    (manualStage(catalog, courseId, stageId)['readings'] as List).first
        as Map<String, dynamic>;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late ManualCatalog catalog;
  setUpAll(() async {
    catalog = await ManualCatalog.load(reload: true);
    await SuppliedDocuments.load();
  });

  testWidgets(
    'the real TypeScript programme keeps every workshop once in order at 320px with double text',
    (tester) async {
      final course = coursesById['typescript']!;
      final controller = LearningController(MemoryStorage());
      final foundations = foundationLessonsFor(course.id);
      final foundationIds = foundations.map((lesson) => lesson.id).toSet();
      final expected = [
        for (final lesson in foundations) 'outline-${lesson.id}',
        'outline-reading:typescript:start:typescript-handbook:0',
        'outline-reading:typescript:foundations:typescript-handbook:0',
        for (final lesson in course.lessons)
          if (!foundationIds.contains(lesson.id)) 'outline-${lesson.id}',
        'outline-reading:typescript:practice:typescript-handbook:0',
        'outline-reading:typescript:reference:typescript-handbook:0',
        'outline-reading:typescript:reference:typescript-reference:1',
        'outline-reading:typescript:projects:typescript-dom-project:0',
        'outline-project:typed-dom',
        'outline-documentation',
      ];
      await mountOutline(tester, course, controller, textScale: 2);
      expect(find.text('Ouvrir l’introduction'), findsNothing);
      final start = find.byKey(const Key('outline-continue'));
      await showInList(tester, start, 'outline-lessons');
      expect(start, findsOneWidget);
      expect(find.byKey(const Key('outline-introduction')), findsOneWidget);
      expect(tester.getSize(start).height, greaterThanOrEqualTo(48));
      expect(
        tester
            .widget<LinearProgressIndicator>(
              find.byType(LinearProgressIndicator),
            )
            .semanticsLabel,
        'Progression des leçons guidées',
      );
      expect(await scanOutline(tester, expected.toSet()), expected);
      final list = tester.widget<SliverList>(
        find.byType(SliverList, skipOffstage: false),
      );
      expect(list.delegate.estimatedChildCount, expected.length - 1);
      expect(find.byKey(const Key('outline-sources')), findsNothing);
      expect(find.byKey(const Key('manual-source-notice')), findsNothing);
      expect(controller.data.completed, isEmpty);
      expect(controller.data.documentReads, isEmpty);
      expect(controller.data.xp, 0);
      final documentation = find.byKey(const Key('outline-manual-path'));
      await showInList(tester, documentation, 'outline-lessons');
      await tester.tap(documentation);
      await tester.pump();
      await tester.runAsync(() => SuppliedDocuments.load());
      await tester.pumpAndSettle();
      expect(find.byType(CourseDocumentationScreen), findsOneWidget);
      await showInList(
        tester,
        find.byKey(const Key('documentation-sources')),
        'course-documentation-content',
      );
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'every local TypeScript reading opens its declared original section sequence',
    (tester) async {
      final controller = LearningController(MemoryStorage());
      await mountOutline(tester, coursesById['typescript']!, controller);
      for (final stageId in [
        'start',
        'foundations',
        'practice',
        'reference',
        'projects',
      ]) {
        final reading = firstReading(catalog, 'typescript', stageId);
        final sourceId = reading['sourceId'] as String;
        final manual = (await tester.runAsync(
          () => catalog.document(sourceId),
        ))!;
        await searchOutline(tester, sourceId);
        expect(
          find.text(
            sourceId == 'typescript-handbook'
                ? '4 étapes affichées'
                : '1 étape affichée',
          ),
          findsOneWidget,
        );
        final ids = (reading['sectionIds'] as List).cast<String>();
        final target = find.byKey(
          Key('outline-reading:typescript:$stageId:$sourceId:0'),
        );
        await showInList(tester, target, 'outline-lessons');
        await tester.tap(target);
        await tester.pump();
        await tester.runAsync(() => catalog.document(sourceId));
        await tester.pumpAndSettle();
        final screen = tester.widget<ManualOutlineScreen>(
          find.byType(ManualOutlineScreen),
        );
        expect(screen.source, same(catalog.sources[sourceId]));
        expect(screen.courseId, 'typescript');
        expect(screen.catalog, same(catalog));
        expect(screen.controller, same(controller));
        expect(screen.sectionIds, orderedEquals(ids));
        expect(screen.manualStages, reading['manualStages']);
        final selected = manual.select(
          ids: screen.sectionIds,
          stages: screen.manualStages,
        );
        expect(selected.map((section) => section.id), orderedEquals(ids));
        expect(selected, hasLength(reading['sectionCount'] as int));
        final position = tester
            .state<ScrollableState>(
              find
                  .descendant(
                    of: find.byKey(const Key('manual-sections')),
                    matching: find.byType(Scrollable),
                  )
                  .first,
            )
            .position;
        final first = find.byKey(Key('section-${ids.first}'));
        await showInList(tester, first, 'manual-sections');
        final firstY = tester.getTopLeft(first).dy + position.pixels;
        final second = find.byKey(Key('section-${ids[1]}'));
        await showInList(tester, second, 'manual-sections');
        expect(
          tester.getTopLeft(second).dy + position.pixels,
          greaterThan(firstY),
        );
        expect(tester.takeException(), isNull, reason: stageId);
        await tester.pageBack();
        await tester.pumpAndSettle();
      }
      expect(controller.data.completed, isEmpty);
      expect(controller.data.documentReads, isEmpty);
      expect(controller.data.xp, 0);
    },
  );

  testWidgets('Python readings retain their authored manual stage filters', (
    tester,
  ) async {
    final manual = (await tester.runAsync(
      () => catalog.document('python-manual'),
    ))!;
    final reading = firstReading(catalog, 'python', 'foundations');
    final stages = (reading['manualStages'] as List).cast<String>();
    final ids = (reading['sectionIds'] as List?)?.cast<String>();
    await mountOutline(
      tester,
      coursesById['python']!,
      LearningController(MemoryStorage()),
    );
    final target = find.byKey(
      const Key('outline-reading:python:foundations:python-manual:0'),
    );
    await showInList(tester, target, 'outline-lessons');
    await tester.tap(target);
    await tester.pump();
    await tester.runAsync(() => catalog.document('python-manual'));
    await tester.pumpAndSettle();
    final screen = tester.widget<ManualOutlineScreen>(
      find.byType(ManualOutlineScreen),
    );
    expect(screen.manualStages, orderedEquals(stages));
    expect(screen.sectionIds, ids);
    expect(screen.title, reading['title']);
    expect(screen.courseId, 'python');
    final sequence = manual.select(
      stages: screen.manualStages,
      ids: screen.sectionIds,
    );
    expect(sequence, hasLength(reading['sectionCount'] as int));
    expect(sequence.every((section) => stages.contains(section.stage)), isTrue);
    expect(sequence.length, lessThan(manual.sections.length));
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'Django chapter and search filters reach the real testing passages',
    (tester) async {
      final manual = (await tester.runAsync(
        () => catalog.document('django-tutorial'),
      ))!;
      final course = coursesById['django']!;
      await mountOutline(tester, course, LearningController(MemoryStorage()));
      await searchOutline(tester, 'django-tutorial');
      expect(find.text('5 étapes affichées'), findsOneWidget);
      final practice = manualStage(catalog, course.id, 'practice');
      await selectChapter(tester, practice['title'] as String);
      expect(find.text('1 étape affichée'), findsOneWidget);
      final target = find.byKey(
        const Key('outline-reading:django:practice:django-tutorial:0'),
      );
      await showInList(tester, target, 'outline-lessons');
      expect(
        find.byKey(
          const Key('outline-reading:django:foundations:django-tutorial:0'),
        ),
        findsNothing,
      );
      await tester.tap(target);
      await tester.pump();
      await tester.runAsync(() => catalog.document('django-tutorial'));
      await tester.pumpAndSettle();
      final screen = tester.widget<ManualOutlineScreen>(
        find.byType(ManualOutlineScreen),
      );
      final ids =
          (firstReading(catalog, 'django', 'practice')['sectionIds'] as List)
              .cast<String>();
      expect(screen.sectionIds, orderedEquals(ids));
      expect(ids, contains('django-manual-6ec22476d75ae3c559e2'));
      expect(ids, isNot(contains('django-manual-a207e4fec07eac99b45b')));
      expect(
        manual.select(ids: screen.sectionIds).map((section) => section.id),
        orderedEquals(ids),
      );
      await tester.pageBack();
      await tester.pumpAndSettle();
      await selectChapter(tester, 'Tous les chapitres');
      expect(find.text('5 étapes affichées'), findsOneWidget);
      await searchOutline(tester, 'zzzz-no-match');
      await showInList(
        tester,
        find.textContaining('Aucune leçon pour ces filtres.'),
        'outline-lessons',
      );
      await showInList(
        tester,
        find.byKey(const Key('outline-manual-path')),
        'outline-lessons',
      );
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'reading an original section preserves lesson progress, XP and guided resume',
    (tester) async {
      final manual = (await tester.runAsync(
        () => catalog.document('typescript-handbook'),
      ))!;
      final reading = firstReading(catalog, 'typescript', 'start');
      final ids = (reading['sectionIds'] as List).cast<String>();
      final sections = manual.select(ids: ids);
      await tester.runAsync(() async {
        await manual.blocksFor(sections[0]);
        await manual.blocksFor(sections[1]);
      });
      final course = coursesById['typescript']!;
      final storage = MemoryStorage();
      final controller = LearningController(storage);
      await controller.complete(course.lessons.first.id);
      final xp = controller.data.xp;
      await mountOutline(tester, course, controller);
      final target = find.byKey(
        const Key('outline-reading:typescript:start:typescript-handbook:0'),
      );
      await showInList(tester, target, 'outline-lessons');
      await tester.tap(target);
      await tester.pump();
      await tester.runAsync(() => catalog.document('typescript-handbook'));
      await tester.pumpAndSettle();
      final resume = find.byKey(const Key('resume-manual'));
      await showInList(tester, resume, 'manual-sections');
      await tester.tap(resume);
      await tester.pump();
      await tester.runAsync(() => manual.blocksFor(sections[0]));
      await tester.pumpAndSettle();
      final first = tester.widget<ManualReadingScreen>(
        find.byType(ManualReadingScreen),
      );
      expect(first.section.id, ids.first);
      expect(first.sequence!.map((section) => section.id), orderedEquals(ids));
      expect(first.courseId, 'typescript');
      final next = find.byKey(const Key('manual-continue'));
      await showInList(tester, next, 'manual-reading-content');
      await tester.tap(next);
      await tester.pump();
      await tester.runAsync(() => manual.blocksFor(sections[1]));
      await tester.pumpAndSettle();
      expect(
        tester
            .widget<ManualReadingScreen>(find.byType(ManualReadingScreen))
            .section
            .id,
        ids[1],
      );
      final restored = LearningController(storage);
      await restored.load();
      expect(restored.data.documentReads, {manual.readKey(sections.first)});
      expect(restored.data.completed, {course.lessons.first.id});
      expect(restored.data.xp, xp);
      await tester.pageBack();
      await tester.pumpAndSettle();
      await tester.pageBack();
      await tester.pumpAndSettle();
      await showInList(
        tester,
        find.byType(LinearProgressIndicator),
        'outline-lessons',
      );
      final indicator = tester.widget<LinearProgressIndicator>(
        find.byType(LinearProgressIndicator),
      );
      expect(indicator.value, 1 / course.lessons.length);
      expect(indicator.semanticsValue, '1 sur ${course.lessons.length}');
      final continueLesson = find.byKey(const Key('outline-continue'));
      await showInList(tester, continueLesson, 'outline-lessons');
      await tester.tap(continueLesson);
      await tester.pumpAndSettle();
      expect(
        tester.widget<LessonScreen>(find.byType(LessonScreen)).lesson.id,
        course.lessons[1].id,
      );
      expect(controller.data.xp, xp);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'unfinished keeps manual study separate when all guided lessons are complete',
    (tester) async {
      final course = coursesById['typescript']!;
      final controller = LearningController(MemoryStorage());
      await controller.change(
        (data) =>
            data.completed.addAll(course.lessons.map((lesson) => lesson.id)),
      );
      await mountOutline(tester, course, controller, textScale: 2);
      expect(find.text('Leçons guidées terminées'), findsOneWidget);
      expect(find.text('Parcours terminé'), findsNothing);
      expect(
        tester
            .widget<LinearProgressIndicator>(
              find.byType(LinearProgressIndicator),
            )
            .value,
        1,
      );
      await showInList(
        tester,
        find.byKey(const Key('outline-unfinished')),
        'outline-lessons',
      );
      await tester.tap(find.text('À terminer seulement'));
      await tester.pumpAndSettle();
      expect(find.text('7 étapes affichées'), findsOneWidget);
      final expected = {
        'outline-reading:typescript:start:typescript-handbook:0',
        'outline-reading:typescript:foundations:typescript-handbook:0',
        'outline-reading:typescript:practice:typescript-handbook:0',
        'outline-reading:typescript:reference:typescript-handbook:0',
        'outline-reading:typescript:reference:typescript-reference:1',
        'outline-reading:typescript:projects:typescript-dom-project:0',
        'outline-project:typed-dom',
        'outline-documentation',
      };
      expect(await scanOutline(tester, expected), hasLength(8));
      expect(
        find.byKey(Key('outline-${course.lessons.first.id}')),
        findsNothing,
      );
      expect(controller.data.documentReads, isEmpty);
      expect(controller.data.xp, 0);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('an external Rust reference opens its original plan', (
    tester,
  ) async {
    final controller = LearningController(MemoryStorage());
    await mountOutline(tester, coursesById['rust']!, controller);
    await searchOutline(tester, 'rust-std');
    expect(find.text('1 étape affichée'), findsOneWidget);
    final target = find.byKey(
      const Key('outline-reading:rust:reference:rust-std:1'),
    );
    await showInList(tester, target, 'outline-lessons');
    await tester.tap(target);
    await tester.pumpAndSettle();
    expect(
      tester
          .widget<ManualReferenceScreen>(find.byType(ManualReferenceScreen))
          .source,
      same(catalog.sources['rust-std']),
    );
    expect(find.byType(ManualOutlineScreen), findsNothing);
    expect(controller.data.completed, isEmpty);
    expect(controller.data.documentReads, isEmpty);
    expect(controller.data.xp, 0);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'a catalogue project opens its original brief and saves its notebook',
    (tester) async {
      final manual = (await tester.runAsync(
        () => catalog.document('typescript-dom-project'),
      ))!;
      final reading = firstReading(catalog, 'typescript', 'projects');
      expect(reading['sourceId'], 'typescript-dom-project');
      final ids = (reading['sectionIds'] as List).cast<String>();
      final sections = manual.select(ids: ids);
      expect(sections.map((section) => section.id), orderedEquals(ids));
      expect(sections, hasLength(reading['sectionCount'] as int));
      final storage = MemoryStorage();
      final controller = LearningController(storage);
      await mountOutline(tester, coursesById['typescript']!, controller);
      await searchOutline(tester, 'Manipuler une page avec le DOM typé');
      expect(find.text('1 étape affichée'), findsOneWidget);
      final target = find.byKey(const Key('outline-project:typed-dom'));
      await showInList(tester, target, 'outline-lessons');
      await tester.tap(target);
      await tester.pump();
      await tester.runAsync(() => catalog.document('typescript-dom-project'));
      await tester.pumpAndSettle();
      final project = tester.widget<ManualProjectScreen>(
        find.byType(ManualProjectScreen),
      );
      expect(project.courseId, 'typescript');
      expect(project.project['id'], 'typed-dom');
      expect(project.project['source'], 'typescript-dom-project');
      expect(
        project.project['url'],
        'https://www.typescriptlang.org/docs/handbook/dom-manipulation.html',
      );
      expect(project.catalog, same(catalog));
      expect(
        manual
            .forProject(
              project.project['url'] as String,
              scope: project.project['scope'] as String?,
              until: project.project['until'] as String?,
            )
            .map((section) => section.id),
        orderedEquals(ids),
      );
      final notebook = find.byKey(const Key('project-notebook'));
      await showInList(tester, notebook, 'manual-project-content');
      await tester.tap(notebook);
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byKey(const Key('manual-notes-editor')),
        'Bouton typé : vérifier le résultat et les cas sans élément DOM.',
      );
      await tester.tap(find.byTooltip('Enregistrer et fermer le carnet'));
      await tester.pumpAndSettle();
      final restored = LearningController(storage);
      await restored.load();
      expect(
        restored.data.sourceNotes['manual-project:typescript:typed-dom'],
        'Bouton typé : vérifier le résultat et les cas sans élément DOM.',
      );
      expect(restored.data.completed, isEmpty);
      expect(restored.data.documentReads, isEmpty);
      expect(restored.data.xp, 0);
      expect(tester.takeException(), isNull);
    },
  );
}
