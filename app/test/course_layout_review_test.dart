import 'package:code_libre/data/catalog.dart';
import 'package:code_libre/data/learning_paths.dart';
import 'package:code_libre/data/learning_route.dart';
import 'package:code_libre/data/manuals.dart';
import 'package:code_libre/data/progress.dart';
import 'package:code_libre/data/supplied_documents.dart';
import 'package:code_libre/ui/course_catalog.dart';
import 'package:code_libre/ui/course_outline.dart';
import 'package:code_libre/ui/home.dart';
import 'package:code_libre/ui/lesson_screen.dart';
import 'package:code_libre/ui/manuals_screen.dart';
import 'package:code_libre/ui/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'learning_helpers.dart';
import 'progress_test.dart' show MemoryStorage;

Future<void> mount(
  WidgetTester tester,
  Widget screen, {
  double width = 320,
  double textScale = 2,
}) async {
  tester.view.physicalSize = Size(width, 640);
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
      home: screen,
    ),
  );
  await tester.pumpAndSettle();
}

double contentY(WidgetTester tester, Finder target, String scrollKey) {
  final scrollable = tester.state<ScrollableState>(
    find
        .descendant(
          of: find.byKey(Key(scrollKey)),
          matching: find.byType(Scrollable),
        )
        .first,
  );
  return tester.getTopLeft(target).dy + scrollable.position.pixels;
}

Future<void> showAtEnd(
  WidgetTester tester,
  Finder target,
  String listKey,
) async {
  final scrollable = find
      .descendant(
        of: find.byKey(Key(listKey)),
        matching: find.byType(Scrollable),
      )
      .first;
  final position = tester.state<ScrollableState>(scrollable).position;
  for (var scan = 0; scan < 24; scan++) {
    final previousEnd = position.maxScrollExtent;
    position.jumpTo(previousEnd);
    await tester.pumpAndSettle();
    if ((position.maxScrollExtent - previousEnd).abs() < 1) break;
  }
  if (target.evaluate().isEmpty) {
    position.jumpTo(0);
    await tester.pumpAndSettle();
    for (var scan = 0; target.evaluate().isEmpty && scan < 1000; scan++) {
      final next = (position.pixels + 300).clamp(0.0, position.maxScrollExtent);
      if (next == position.pixels) break;
      position.jumpTo(next);
      await tester.pumpAndSettle();
    }
  }
  expect(target, findsOneWidget);
  await tester.ensureVisible(target);
  await tester.pumpAndSettle();
}

void main() {
  setUpAll(() async {
    await ManualCatalog.load(reload: true);
    await SuppliedDocuments.load();
  });

  testWidgets('home has one introduction action and separates the programme', (
    tester,
  ) async {
    final controller = LearningController(MemoryStorage());
    await mount(tester, LearningHome(controller: controller));
    final start = find.byKey(const Key('home-continue'));
    await showInList(tester, start, 'home-path');
    final startBottom =
        contentY(tester, start, 'home-path') + tester.getSize(start).height;
    expect(tester.getSize(start).height, greaterThanOrEqualTo(48));
    expect(find.byKey(const Key('home-introduction')), findsNothing);
    final programme = find.byKey(const Key('course-outline'));
    await showInList(tester, programme, 'home-path');
    expect(
      contentY(tester, programme, 'home-path') - startBottom,
      greaterThanOrEqualTo(24),
    );
    expect(tester.getSize(programme).height, greaterThanOrEqualTo(48));
    await showInList(tester, find.text('Tu débutes ? Bienvenue.'), 'home-path');
    expect(find.byKey(const Key('home-introduction')), findsNothing);
    expect(tester.takeException(), isNull);
    await showInList(tester, start, 'home-path');
    await tester.tap(start);
    await tester.pumpAndSettle();
    expect(
      tester.widget<LessonScreen>(find.byType(LessonScreen)).lesson.id,
      'html-zero-introduction',
    );
    expect(controller.data.completed, isEmpty);
  });

  testWidgets('outline starts once and puts documentation after the last step', (
    tester,
  ) async {
    final controller = LearningController(MemoryStorage());
    final course = coursesById['python']!;
    await mount(
      tester,
      CourseOutlineScreen(course: course, controller: controller),
    );
    expect(find.text('Ouvrir l’introduction'), findsNothing);
    final start = find.byKey(const Key('outline-continue'));
    await showInList(tester, start, 'outline-lessons');
    expect(tester.getSize(start).height, greaterThanOrEqualTo(48));
    final intro = find.byKey(Key('outline-${course.lessons.first.id}'));
    await showInList(tester, intro, 'outline-lessons');
    expect(find.textContaining('Étape 1 ·'), findsOneWidget);
    final catalog = await ManualCatalog.load();
    final route = buildLearningRoute(
      course: course,
      foundations: foundationLessonsFor(course.id),
      manualCourse: catalog.courses[course.id],
      sources: catalog.sources,
    );
    final lastNode = route.stages.expand((stage) => stage.nodes).last;
    final last = find.byKey(
      Key(
        'outline-${lastNode is LessonRouteNode ? lastNode.lesson.id : lastNode.id}',
      ),
    );
    await showAtEnd(tester, last, 'outline-lessons');
    final lastBottom =
        contentY(tester, last, 'outline-lessons') + tester.getSize(last).height;
    final documentation = find.byKey(const Key('outline-documentation'));
    await showAtEnd(tester, documentation, 'outline-lessons');
    expect(
      contentY(tester, documentation, 'outline-lessons') - lastBottom,
      greaterThanOrEqualTo(32),
    );
    final open = find.byKey(const Key('outline-manual-path'));
    await showInList(tester, open, 'outline-lessons');
    await tester.tap(open);
    await tester.pump();
    await tester.runAsync(() => SuppliedDocuments.load());
    await tester.pumpAndSettle();
    expect(find.byType(CourseDocumentationScreen), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('resume and introduction review keep different destinations', (
    tester,
  ) async {
    final controller = LearningController(MemoryStorage());
    final course = coursesById['python']!;
    await controller.change(
      (data) => data.completed.add(course.lessons.first.id),
    );
    await mount(
      tester,
      CourseOutlineScreen(course: course, controller: controller),
    );
    final resume = find.byKey(const Key('outline-continue'));
    await showInList(tester, resume, 'outline-lessons');
    await tester.tap(resume);
    await tester.pumpAndSettle();
    expect(
      tester.widget<LessonScreen>(find.byType(LessonScreen)).lesson.id,
      course.lessons[1].id,
    );
    await tester.tap(find.byTooltip('Fermer et sauvegarder le brouillon'));
    await tester.pumpAndSettle();
    final introduction = find.byKey(const Key('outline-introduction'));
    await showInList(tester, introduction, 'outline-lessons');
    await tester.tap(introduction);
    await tester.pumpAndSettle();
    expect(
      tester.widget<LessonScreen>(find.byType(LessonScreen)).lesson.id,
      course.lessons.first.id,
    );
    expect(controller.data.completed, {course.lessons.first.id});
    expect(tester.takeException(), isNull);
  });

  testWidgets('More keeps backup available without a documentation shortcut', (
    tester,
  ) async {
    final controller = LearningController(MemoryStorage());
    await mount(tester, Scaffold(body: MoreScreen(controller: controller)));
    final list = find.byType(Scrollable).first;
    await tester.scrollUntilVisible(
      find.text('Sauvegarde et restauration'),
      300,
      scrollable: list,
    );
    await tester.drag(list, const Offset(0, -1600));
    await tester.pumpAndSettle();
    expect(find.text('Documentation'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('all home destinations keep spaced targets with double text', (
    tester,
  ) async {
    final controller = LearningController(MemoryStorage());
    await mount(tester, LearningHome(controller: controller));
    for (var index = 0; index < 7; index++) {
      final target = find.byKey(Key('nav-$index'));
      await tester.ensureVisible(target);
      await tester.tap(target);
      await tester.pumpAndSettle();
      expect(tester.getSize(target).width, greaterThanOrEqualTo(48));
      expect(tester.getSize(target).height, greaterThanOrEqualTo(48));
      if (index > 0) {
        final previous = find.byKey(Key('nav-${index - 1}'));
        expect(
          tester.getTopLeft(target).dx - tester.getTopRight(previous).dx,
          greaterThanOrEqualTo(8),
        );
      }
      expect(tester.takeException(), isNull, reason: 'destination $index');
    }
  });

  testWidgets(
    'visual path scrolls from its header to a lesson with double text',
    (tester) async {
      final controller = LearningController(MemoryStorage());
      await mount(
        tester,
        Scaffold(
          appBar: AppBar(title: const Text('Parcours visuel')),
          body: LegacyPathScreen(controller: controller),
        ),
      );
      expect(tester.takeException(), isNull);
      final firstLesson = find.byKey(
        Key('lesson-${controller.course.lessons.first.id}'),
      );
      await showInList(tester, firstLesson, 'visual-path-content');
      expect(tester.getSize(firstLesson).height, greaterThanOrEqualTo(48));
      await tester.tap(firstLesson);
      await tester.pumpAndSettle();
      expect(
        tester.widget<LessonScreen>(find.byType(LessonScreen)).lesson.id,
        'html-zero-introduction',
      );
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('catalogue filters and course selection work with double text', (
    tester,
  ) async {
    final storage = MemoryStorage();
    final controller = LearningController(storage);
    await mount(
      tester,
      Scaffold(
        body: Builder(
          builder: (context) => TextButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute<void>(
                builder: (_) => CatalogScreen(controller: controller),
              ),
            ),
            child: const Text('Catalogue'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Catalogue'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const Key('catalog-search')),
      'postgresql',
    );
    await tester.pumpAndSettle();
    final course = find.text('PostgreSQL');
    await showInList(tester, course, 'catalog-content');
    final card = find.ancestor(of: course, matching: find.byType(Panel));
    expect(tester.getSize(card).width, lessThanOrEqualTo(288));
    expect(find.textContaining('manuels et références'), findsNothing);
    expect(tester.takeException(), isNull);
    await tester.tap(course);
    await tester.pumpAndSettle();
    final restored = LearningController(storage);
    await restored.load();
    expect(restored.course.id, 'postgresql');
    expect(find.byType(CatalogScreen), findsNothing);
  });

  for (final width in [320.0, 1200.0]) {
    testWidgets('catalogue and career controls remain usable at width $width', (
      tester,
    ) async {
      final controller = LearningController(MemoryStorage());
      await mount(tester, CatalogScreen(controller: controller), width: width);
      final careers = find.byKey(const Key('career-filter'));
      await showInList(tester, careers, 'catalog-content');
      expect(tester.getSize(careers).height, greaterThanOrEqualTo(48));
      await tester.tap(careers);
      await tester.pumpAndSettle();
      await showInList(tester, find.text('DevOps'), 'catalog-content');
      await tester.tap(find.text('DevOps'));
      await tester.pumpAndSettle();
      final start = find.byKey(const Key('start-path'));
      await showInList(tester, start, 'learning-path-content');
      expect(tester.getSize(start).height, greaterThanOrEqualTo(48));
      expect(tester.takeException(), isNull);
      await tester.tap(start);
      await tester.pumpAndSettle();
      expect(controller.learningPath, pathsById['devops']);
      expect(controller.course.id, 'terminal');
    });
  }
}
