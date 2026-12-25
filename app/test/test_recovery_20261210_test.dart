import 'dart:convert';
import 'dart:io';

import 'package:code_libre/data/catalog.dart';
import 'package:code_libre/data/learning_route.dart';
import 'package:code_libre/data/manuals.dart';
import 'package:code_libre/data/progress.dart';
import 'package:code_libre/ui/lesson_screen.dart';
import 'package:code_libre/ui/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fixtures/integrated_lesson_ids.dart';
import 'learning_helpers.dart';
import 'progress_test.dart' show MemoryStorage;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'HTML standards mode requires a parsed doctype, including hostile imitations',
    () {
      final lesson = lessonsById['html-pro-1-1']!;
      for (final source in [
        '',
        lesson.starter,
        'doctype html CSS1Compat',
        '<!-- <!doctype html> -->',
        '<html lang="fr"><head><title>Atelier</title></head><body>Atelier</body></html>',
        '&lt;!doctype html&gt;<html lang="fr"></html>',
        '<script>"<!doctype html>"</script>',
        'Texte avant le doctype<!doctype html><html></html>',
        '<!doctype other><html></html>',
      ]) {
        expect(lesson.check(source), contains(false), reason: source);
      }
      for (final source in [
        lesson.solution,
        '<!DOCTYPE HTML><html></html>',
        '\n <!-- commentaire --> <!doctype html><html lang="fr"></html>',
      ]) {
        expect(lesson.check(source), everyElement(true), reason: source);
      }
      const rule = HtmlRule(
        'html',
        'Mode et langue',
        attribute: 'lang',
        value: 'fr',
        compatMode: 'CSS1Compat',
      );
      expect(rule.matches('<!doctype html><html lang="en"></html>'), isFalse);
      expect(rule.matches('<html lang="fr"></html>'), isFalse);
      expect(rule.matches('<!doctype html><html lang="fr"></html>'), isTrue);
    },
  );

  testWidgets(
    'invalid HTML records a mistake without completing or awarding XP',
    (tester) async {
      final storage = MemoryStorage();
      final controller = LearningController(storage);
      addTearDown(controller.dispose);
      const id = 'html-pro-1-1';
      await tester.pumpWidget(
        MaterialApp(
          theme: learningTheme(0xFF26AFE4),
          home: LessonScreen(lesson: lessonsById[id]!, controller: controller),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(Tab, 'Code'));
      await tester.pumpAndSettle();
      await showInList(
        tester,
        find.byKey(const Key('code-editor')),
        'code-workspace',
      );
      await tester.enterText(find.byKey(const Key('code-editor')), '');
      tester.testTextInput.hide();
      await tester.pumpAndSettle();
      await showInList(
        tester,
        find.byKey(const Key('check-code')),
        'code-workspace',
      );
      await tester.tap(find.byKey(const Key('check-code')));
      await tester.pumpAndSettle();
      expect(controller.data.mistakes, contains(id));
      expect(controller.data.completed, isEmpty);
      expect(controller.data.xp, 0);
    },
  );

  test(
    'all route plans keep the complete authored sequence and exact ML anchors',
    () async {
      final manuals = await ManualCatalog.load();
      for (final course in courses) {
        for (final plan in <Map<String, dynamic>?>[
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
          manuals.courses[course.id],
        ]) {
          final route = buildLearningRoute(
            course: course,
            foundations: foundationLessonsFor(course.id),
            manualCourse: plan,
            sources: manuals.sources,
          );
          final ids = route.stages
              .expand((stage) => stage.nodes)
              .whereType<LessonRouteNode>()
              .map((node) => node.lesson.id)
              .toList();
          expect(
            ids,
            orderedEquals(course.learningLessons.map((lesson) => lesson.id)),
            reason: course.id,
          );
          expect(ids.toSet(), hasLength(ids.length), reason: course.id);
          if (course.id == 'machine-learning') {
            expect(
              ids[ids.indexOf('machine-learning-zero-reference') + 1],
              'machine-learning-v3-linear-combination',
            );
            expect(
              ids[ids.indexOf('machine-learning-zero-tester-mesure') + 1],
              'machine-learning-v3-training-scale',
            );
          }
        }
      }
    },
  );

  test(
    '6548 historical lesson IDs remain ordered with exactly 263 reviewed insertions',
    () {
      final baseline =
          jsonDecode(
                File(
                  '../evidence/course-finish-20261207/baseline/inventory/index.json',
                ).readAsStringSync(),
              )
              as Map<String, dynamic>;
      var oldCount = 0;
      var newCount = 0;
      for (final row
          in (baseline['courses'] as List).cast<Map<String, dynamic>>()) {
        final previous =
            jsonDecode(File('../${row['path']}').readAsStringSync())
                as Map<String, dynamic>;
        final oldIds = (previous['registeredLessonIds'] as List).cast<String>();
        final courseId = row['courseId'] as String;
        final ids = coursesById[courseId]!.lessons
            .map((lesson) => lesson.id)
            .toList();
        expect(
          ids.where(oldIds.contains),
          orderedEquals(oldIds),
          reason: courseId,
        );
        final additions = ids.where((id) => !oldIds.contains(id)).toList();
        expect(
          additions,
          unorderedEquals(integratedLessonIds[courseId] ?? const <String>[]),
          reason: courseId,
        );
        oldCount += oldIds.length;
        newCount += additions.length;
      }
      expect(oldCount, 6548);
      expect(newCount, 263);
      expect(courses.expand((course) => course.lessons), hasLength(6811));
    },
  );
}
