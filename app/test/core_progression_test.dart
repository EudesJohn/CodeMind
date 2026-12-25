import 'package:code_libre/data/catalog.dart';
import 'package:code_libre/data/learning_paths.dart';
import 'package:code_libre/data/learning_route.dart';
import 'package:code_libre/data/manuals.dart';
import 'package:code_libre/data/progress.dart';
import 'package:code_libre/ui/course_catalog.dart';
import 'package:code_libre/ui/course_outline.dart';
import 'package:code_libre/ui/home.dart';
import 'package:code_libre/ui/lesson_screen.dart';
import 'package:code_libre/ui/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'learning_helpers.dart';
import 'progress_test.dart' show MemoryStorage;

Set<String> completedThrough(Course course, String id) {
  final lessons = course.learningLessons;
  final index = lessons.indexWhere((lesson) => lesson.id == id);
  if (index < 0) throw ArgumentError('Unknown main lesson: $id');
  return lessons.take(index + 1).map((lesson) => lesson.id).toSet();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async {
    await ManualCatalog.load();
  });

  test('one main lesson per authored module retains every historical ID', () {
    for (final id in professionalStudyCourseIds) {
      if (browserWorkshops.containsKey(id)) continue;
      final course = coursesById[id]!;
      final program = professionalPrograms[id]!;
      final mainIds = course.learningLessons.map((lesson) => lesson.id).toSet();
      for (var module = 1; module <= program.modules.length; module++) {
        final primaryId = '$id-pro-$module-1';
        expect(mainIds, contains(primaryId));
        final primary = lessonsById[primaryId]!;
        expect(primary.title, program.modules[module - 1].title);
        expect(primary.independentPractice, contains('1. Définir le contrat'));
        expect(
          primary.independentPractice,
          contains('10. Soutenir et consolider'),
        );
        for (var stage = 2; stage <= 10; stage++) {
          final historicalId = '$id-pro-$module-$stage';
          expect(lessonsById[historicalId]!.supplementaryPractice, isTrue);
          expect(
            course.lessons.map((lesson) => lesson.id),
            contains(historicalId),
          );
          expect(mainIds, isNot(contains(historicalId)));
        }
      }
      expect(
        course.learningLessons.length + course.supplementaryLessons.length,
        course.lessons.length,
      );
    }
  });

  test(
    'distinct browser and language workshops all remain in the main sequence',
    () {
      for (final id in [
        'html',
        'css',
        'react',
        'python',
        'javascript',
        'typescript',
      ]) {
        final course = coursesById[id]!;
        expect(course.supplementaryLessons, isEmpty, reason: id);
        expect(
          course.learningLessons.map((lesson) => lesson.id),
          course.lessons.map((lesson) => lesson.id),
          reason: id,
        );
      }
    },
  );

  test(
    'the main route goes from module one to module two without optional repeats',
    () {
      final course = coursesById['git']!;
      final route = buildLearningRoute(
        course: course,
        foundations: foundationLessonsFor(course.id),
        manualCourse: null,
        sources: const {},
      );
      final ids = route.stages
          .expand((stage) => stage.nodes)
          .whereType<LessonRouteNode>()
          .map((node) => node.lesson.id)
          .toList();
      expect(ids, course.learningLessons.map((lesson) => lesson.id));
      expect(ids[ids.indexOf('git-pro-1-1') + 1], 'git-pro-2-1');
      expect(ids, isNot(contains('git-pro-1-2')));
    },
  );

  test(
    'every main route preserves lesson order with complete or partial manual plans',
    () {
      for (final course in courses) {
        for (final manual in <Map<String, dynamic>?>[
          null,
          {
            'stages': [
              {'id': 'start', 'readings': [], 'projects': []},
            ],
          },
          {
            'stages': [
              {'id': 'start', 'readings': [], 'projects': []},
              {'id': 'foundations', 'readings': [], 'projects': []},
            ],
          },
        ]) {
          final route = buildLearningRoute(
            course: course,
            foundations: foundationLessonsFor(course.id),
            manualCourse: manual,
            sources: const {},
          );
          expect(
            route.stages
                .expand((stage) => stage.nodes)
                .whereType<LessonRouteNode>()
                .map((node) => node.lesson.id),
            course.learningLessons.map((lesson) => lesson.id),
            reason: course.id,
          );
          expect(
            route.stages.map((stage) => stage.id).toSet().length,
            route.stages.length,
          );
        }
      }
    },
  );

  test(
    'a version-one backup resumes main lessons and preserves optional work and XP',
    () async {
      final course = coursesById['git']!;
      final completed = {
        ...completedThrough(course, 'git-pro-1-1'),
        'git-pro-1-3',
      };
      final storage = MemoryStorage()
        ..value = ProgressData(
          course: course.id,
          xp: 137,
          completed: completed,
          drafts: {
            'git-pro-1-2': 'git status --short',
            'git-pro-1-2:practice': 'Ancienne trace de travail.',
            'git-pro-1-3:practice': 'Reconstruction conservée.',
          },
        ).encode();
      final controller = LearningController(storage);
      await controller.load();
      expect(
        controller.nextLessonAfter('git-pro-1-1')?.lesson.id,
        'git-pro-2-1',
      );
      expect(
        controller.nextLessonAfter('git-pro-1-2')?.lesson.id,
        'git-pro-2-1',
      );
      expect(controller.data.completed, completed);
      expect(controller.data.xp, 137);
      final restored = LearningController(MemoryStorage());
      await restored.mergeBackup(controller.data.encode());
      expect(restored.data.completed, completed);
      expect(restored.data.drafts, controller.data.drafts);
      expect(restored.data.xp, 137);
      expect(restored.nextLessonAfter('git-pro-1-2')?.lesson.id, 'git-pro-2-1');
    },
  );

  test(
    'optional completion keeps its notebook and XP without changing main counts',
    () async {
      final storage = MemoryStorage();
      final controller = LearningController(storage);
      final course = coursesById['git']!;
      await controller.selectCourse(course.id);
      final count = controller.completedLearningLessonCount;
      const id = 'git-pro-1-2';
      await expectLater(controller.complete(id), throwsStateError);
      await controller.draft(id, 'git diff');
      await controller.draft('$id:practice', 'Trace commentée et observation.');
      await controller.complete(id);
      await controller.complete(id);
      final restored = LearningController(storage);
      await restored.load();
      expect(restored.data.completed, {id});
      expect(restored.data.xp, 20);
      expect(restored.todayCount, 1);
      expect(restored.data.drafts[id], 'git diff');
      expect(restored.data.drafts['$id:practice'], contains('Trace commentée'));
      expect(restored.completedLearningLessonCount, count);
      expect(course.completedLearningLessonCount(restored.data.completed), 0);
      expect(
        restored.nextLessonAfter(id)?.lesson.id,
        course.learningLessons.first.id,
      );
    },
  );

  test(
    'career resume crosses a course boundary with every optional lesson unfinished',
    () async {
      final controller = LearningController(MemoryStorage());
      final lua = coursesById['lua']!;
      await controller.change((data) {
        data.completed.addAll(lua.learningLessons.map((lesson) => lesson.id));
      });
      expect(lua.nextLearningLesson(controller.data.completed), isNull);
      expect(lua.supplementaryLessons, isNotEmpty);
      expect(controller.nextLessonAfter('lua-pro-1-2'), isNull);
      await controller.selectPath('roblox-dev');
      expect(controller.course.id, 'luau');
      expect(controller.nextLessonAfter('lua-pro-1-1')?.course.id, 'luau');
      expect(
        controller.nextLessonAfter('lua-pro-1-2')?.lesson.id,
        'luau-zero-introduction',
      );
      expect(
        pathsById['roblox-dev']!.learningLessons.any(
          (lesson) => lesson.supplementaryPractice,
        ),
        isFalse,
      );
    },
  );

  testWidgets(
    'home, catalogue and programme share main counts and module-two resume',
    (tester) async {
      final course = coursesById['git']!;
      final controller = LearningController(MemoryStorage());
      final completed = completedThrough(course, 'git-pro-1-1');
      await controller.change((data) {
        data.course = course.id;
        data.completed.addAll({...completed, 'git-pro-1-2'});
      });
      await tester.pumpWidget(
        MaterialApp(
          theme: learningTheme(0xFF26AFE4),
          home: PathScreen(controller: controller),
        ),
      );
      await tester.pumpAndSettle();
      void expectMainProgress() {
        final progress = tester.widget<LinearProgressIndicator>(
          find.byType(LinearProgressIndicator),
        );
        expect(
          progress.value,
          completed.length / course.learningLessons.length,
        );
        expect(
          progress.semanticsValue,
          '${completed.length} sur ${course.learningLessons.length}',
        );
      }

      expectMainProgress();
      await showInList(
        tester,
        find.byKey(const Key('home-continue')),
        'home-path',
      );
      await tester.tap(find.byKey(const Key('home-continue')));
      await tester.pumpAndSettle();
      expect(
        tester.widget<LessonScreen>(find.byType(LessonScreen)).lesson.id,
        'git-pro-2-1',
      );
      await tester.tap(find.byTooltip('Fermer et sauvegarder le brouillon'));
      await tester.pumpAndSettle();
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pumpWidget(
        MaterialApp(
          theme: learningTheme(0xFF26AFE4),
          home: Scaffold(
            body: CoursePanel(
              course: course,
              controller: controller,
              onTap: () {},
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expectMainProgress();
      await tester.pumpWidget(
        MaterialApp(
          theme: learningTheme(0xFF26AFE4),
          home: CourseOutlineScreen(course: course, controller: controller),
        ),
      );
      await tester.pumpAndSettle();
      expectMainProgress();
      await showInList(
        tester,
        find.byKey(const Key('outline-continue')),
        'outline-lessons',
      );
      await tester.tap(find.byKey(const Key('outline-continue')));
      await tester.pumpAndSettle();
      expect(
        tester.widget<LessonScreen>(find.byType(LessonScreen)).lesson.id,
        'git-pro-2-1',
      );
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'optional practice opens on request with its previous code and notebook',
    (tester) async {
      final course = coursesById['git']!;
      final optional = lessonsById['git-pro-1-2']!;
      final controller = LearningController(MemoryStorage());
      await controller.draft(optional.id, 'git status --short');
      await controller.draft(
        '${optional.id}:practice',
        'Carnet avant la mise à jour.',
      );
      await tester.pumpWidget(
        MaterialApp(
          theme: learningTheme(0xFF26AFE4),
          home: CourseOutlineScreen(course: course, controller: controller),
        ),
      );
      await tester.pumpAndSettle();
      final search = find.byKey(const Key('outline-search'));
      await showInList(tester, search, 'outline-lessons');
      await tester.enterText(search, optional.title);
      tester.testTextInput.hide();
      await tester.pumpAndSettle();
      expect(find.text('0 étape affichée'), findsOneWidget);
      final toggle = find.byKey(const Key('outline-supplementary'));
      await showInList(tester, toggle, 'outline-lessons');
      await tester.tap(toggle);
      await tester.pumpAndSettle();
      expect(find.text('1 étape affichée'), findsOneWidget);
      final card = find.byKey(Key('outline-${optional.id}'));
      await showInList(tester, card, 'outline-lessons');
      await tester.tap(card);
      await tester.pumpAndSettle();
      expect(
        tester.widget<LessonScreen>(find.byType(LessonScreen)).lesson.id,
        optional.id,
      );
      expect(find.byKey(const Key('lesson-supplementary')), findsOneWidget);
      await tester.tap(find.widgetWithText(Tab, 'Code'));
      await tester.pumpAndSettle();
      expect(
        tester
            .widget<TextField>(find.byKey(const Key('code-editor')))
            .controller!
            .text,
        'git status --short',
      );
      final practiceTab = find.widgetWithText(Tab, 'Pratique');
      await tester.ensureVisible(practiceTab);
      await tester.tap(practiceTab);
      await tester.pumpAndSettle();
      await showInList(
        tester,
        find.byKey(const Key('practice-notes')),
        'practice-workspace',
      );
      expect(
        tester
            .widget<TextField>(find.byKey(const Key('practice-notes')))
            .controller!
            .text,
        'Carnet avant la mise à jour.',
      );
      expect(controller.data.completed, isEmpty);
      expect(controller.data.xp, 0);
      expect(tester.takeException(), isNull);
    },
  );
}
