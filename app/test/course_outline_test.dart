import 'package:code_libre/data/catalog.dart';
import 'package:code_libre/data/progress.dart';
import 'package:code_libre/data/supplied_documents.dart';
import 'package:code_libre/main.dart';
import 'package:code_libre/data/manuals.dart';
import 'package:code_libre/ui/course_outline.dart';
import 'package:code_libre/ui/lesson_screen.dart';
import 'package:code_libre/ui/manuals_screen.dart';
import 'package:code_libre/ui/theme.dart';
import 'package:code_libre/ui/supplied_documents_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'learning_helpers.dart';
import 'progress_test.dart' show MemoryStorage;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async {
    // Resolve asset decoding outside the widget test's fake clock.
    await ManualCatalog.load(reload: true);
    await SuppliedDocuments.load();
  });
  Future<LearningController> open(WidgetTester tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final controller = LearningController(MemoryStorage());
    await controller.selectCourse('python');
    await tester.pumpWidget(CodeLibreApp(controller: controller));
    await tester.pumpAndSettle();
    await showInList(
      tester,
      find.byKey(const Key('course-outline')),
      'home-path',
    );
    await tester.tap(find.byKey(const Key('course-outline')));
    await tester.pumpAndSettle();
    return controller;
  }

  testWidgets(
    'search opens a late historical lesson after the first steps at small width',
    (tester) async {
      await open(tester);
      expect(find.byType(CourseOutlineScreen), findsOneWidget);
      final course = coursesById['python']!;
      await showInList(
        tester,
        find.byKey(const Key('outline-search')),
        'outline-lessons',
      );
      expect(
        find.text(
          '${course.learningLessons.length} leçons · ${course.chapters.length} chapitres',
        ),
        findsOneWidget,
      );
      await tester.enterText(
        find.byKey(const Key('outline-search')),
        'remplacer un fichier',
      );
      await tester.pumpAndSettle();
      await showInList(
        tester,
        find.byKey(const Key('outline-py-atomic')),
        'outline-lessons',
      );
      await tester.tap(find.byKey(const Key('outline-py-atomic')));
      await tester.pumpAndSettle();
      expect(
        find.text('Remplacer un fichier après écriture complète'),
        findsWidgets,
      );
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('outline reaches the final project and hides completed lessons', (
    tester,
  ) async {
    final controller = await open(tester);
    await controller.complete('py-variable');
    await tester.pumpAndSettle();
    await showInList(
      tester,
      find.byKey(const Key('outline-unfinished')),
      'outline-lessons',
    );
    await tester.tap(find.text('À terminer seulement'));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('outline-py-variable')), findsNothing);
    final last = coursesById['python']!.lessons.last;
    await showInList(
      tester,
      find.byKey(Key('outline-${last.id}')),
      'outline-lessons',
    );
    expect(find.byKey(Key('outline-${last.id}')).hitTestable(), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'work plan exposes preparation and keeps references in the final Documentation',
    (tester) async {
      await open(tester);
      await tester.tap(find.byKey(const Key('course-study-plan')));
      await tester.pumpAndSettle();
      final program = professionalPrograms['python']!;
      expect(find.text('Prérequis'), findsOneWidget);
      await showInList(
        tester,
        find.text(program.environment),
        'study-plan-content',
      );
      expect(find.text(program.environment), findsOneWidget);
      await showInList(
        tester,
        find.text('Projet : ${program.project}'),
        'study-plan-content',
      );
      expect(find.text('Projet : ${program.project}'), findsOneWidget);
      await tester.pageBack();
      await tester.pumpAndSettle();
      await showInList(
        tester,
        find.text('Références du parcours'),
        'outline-lessons',
      );
      await tester.tap(find.text('Références du parcours'));
      await tester.pumpAndSettle();
      await showInList(tester, find.text(program.reference), 'outline-lessons');
      expect(
        find.descendant(
          of: find.byKey(const Key('outline-documentation')),
          matching: find.text(program.reference),
        ),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'resume opens the first missing step while introduction stays available',
    (tester) async {
      final controller = await open(tester);
      final foundations = foundationLessonsFor('python');
      await controller.change(
        (data) =>
            data.completed.addAll({foundations.first.id, foundations[2].id}),
      );
      await tester.pumpAndSettle();
      await showInList(
        tester,
        find.byKey(const Key('outline-continue')),
        'outline-lessons',
      );
      await tester.tap(find.byKey(const Key('outline-continue')));
      await tester.pumpAndSettle();
      expect(
        tester.widget<LessonScreen>(find.byType(LessonScreen)).lesson.id,
        foundations[1].id,
      );
      await tester.tap(find.byTooltip('Fermer et sauvegarder le brouillon'));
      await tester.pumpAndSettle();
      await showInList(
        tester,
        find.byKey(const Key('outline-introduction')),
        'outline-lessons',
      );
      await tester.tap(find.byKey(const Key('outline-introduction')));
      await tester.pumpAndSettle();
      expect(
        tester.widget<LessonScreen>(find.byType(LessonScreen)).lesson.id,
        foundations.first.id,
      );
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'whole outline scrolls with large text and documentation survives empty search',
    (tester) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final controller = LearningController(MemoryStorage());
      final course = coursesById['python']!;
      await tester.pumpWidget(
        MaterialApp(
          theme: learningTheme(0xFF26AFE4),
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(2)),
            child: child!,
          ),
          home: CourseOutlineScreen(course: course, controller: controller),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('outline-sources')), findsNothing);
      await showInList(
        tester,
        find.byKey(const Key('outline-introduction')),
        'outline-lessons',
      );
      expect(tester.takeException(), isNull);
      await showInList(
        tester,
        find.byKey(const Key('outline-search')),
        'outline-lessons',
      );
      await tester.enterText(
        find.byKey(const Key('outline-search')),
        'zzzz-no-match',
      );
      await tester.pumpAndSettle();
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
      await tester.tap(find.byKey(const Key('outline-manual-path')));
      await tester.pump();
      await tester.runAsync(() => SuppliedDocuments.load());
      await tester.pumpAndSettle();
      expect(find.byType(CourseDocumentationScreen), findsOneWidget);
      await showInList(
        tester,
        find.byType(SuppliedDocumentsSection),
        'course-documentation-content',
      );
      expect(
        tester
            .widget<SuppliedDocumentsSection>(
              find.byType(SuppliedDocumentsSection),
            )
            .courseId,
        'python',
      );
      await showInList(
        tester,
        find.byKey(const Key('documentation-manuals')),
        'course-documentation-content',
      );
      await tester.tap(find.byKey(const Key('documentation-manuals')));
      await tester.pumpAndSettle();
      expect(find.byType(ManualPathScreen), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}
