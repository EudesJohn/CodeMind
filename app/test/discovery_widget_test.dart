import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:code_libre/main.dart';
import 'package:code_libre/data/catalog.dart';
import 'package:code_libre/data/progress.dart';
import 'package:code_libre/ui/lesson_screen.dart';
import 'learning_helpers.dart';
import 'progress_test.dart' show MemoryStorage;

void main() {
  for (final course in courses.where((course) => course.discovery)) {
    testWidgets(
      '${course.name}: quiz and guided exercise required, errors and progress saved',
      (tester) async {
        tester.view.physicalSize = const Size(360, 800);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        final storage = MemoryStorage();
        final controller = LearningController(storage);
        await controller.selectCourse(course.id);
        await tester.pumpWidget(CodeLibreApp(controller: controller));
        final context = tester.element(find.byType(Scaffold).first);
        final lesson = course.lessons.firstWhere(
          (lesson) => lesson.exercise != null,
        );
        Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) =>
                LessonScreen(lesson: lesson, controller: controller),
          ),
        );
        await tester.pumpAndSettle();
        await passLessonQuiz(tester, lesson);
        expect(find.text('Bonne réponse !'), findsOneWidget);
        expect(controller.data.completed, isEmpty);
        final exerciseTab = find.widgetWithText(Tab, 'Exercice');
        await tester.ensureVisible(exerciseTab);
        await tester.tap(exerciseTab);
        await tester.pumpAndSettle();
        await tester.ensureVisible(find.byKey(const Key('exercise-answer')));
        await tester.enterText(
          find.byKey(const Key('exercise-answer')),
          'incorrect',
        );
        await tester.ensureVisible(find.byKey(const Key('check-exercise')));
        await tester.tap(find.byKey(const Key('check-exercise')));
        await tester.pumpAndSettle();
        expect(controller.data.mistakes, contains(lesson.id));
        expect(controller.data.completed, isEmpty);
        await tester.ensureVisible(find.byKey(const Key('exercise-answer')));
        await tester.enterText(
          find.byKey(const Key('exercise-answer')),
          lesson.exercise!.accepted.first,
        );
        await tester.ensureVisible(find.byKey(const Key('check-exercise')));
        await tester.tap(find.byKey(const Key('check-exercise')));
        await tester.pumpAndSettle();
        expect(find.text('Leçon validée !'), findsOneWidget);
        final restarted = LearningController(storage);
        await restarted.load();
        expect(restarted.data.completed, {lesson.id});
        expect(restarted.data.xp, 20);
        expect(restarted.data.mistakes, isEmpty);
        expect(tester.takeException(), isNull);
      },
    );
  }
}
