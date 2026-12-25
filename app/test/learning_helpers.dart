import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:code_libre/data/catalog.dart';

Future<void> showInList(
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
  // Lazy lists may have disposed a target above the current offset. Start a
  // bounded scan from the beginning, using the outer list rather than dragging
  // through a nested editor or code/result scroll view.
  if (target.evaluate().isEmpty) {
    position.jumpTo(0);
    await tester.pumpAndSettle();
  }
  for (var step = 0; target.evaluate().isEmpty && step < 200; step++) {
    final next = (position.pixels + 280).clamp(0.0, position.maxScrollExtent);
    if (next == position.pixels) break;
    position.jumpTo(next);
    await tester.pumpAndSettle();
  }
  expect(target, findsOneWidget, reason: 'Control not found in $listKey');
  await tester.ensureVisible(target);
  await tester.pumpAndSettle();
}

Future<void> passLessonQuiz(WidgetTester tester, Lesson lesson) async {
  final tab = find.widgetWithText(Tab, 'Quiz');
  await tester.ensureVisible(tab);
  await tester.pumpAndSettle();
  await tester.tap(tab);
  await tester.pumpAndSettle();
  for (var i = 0; i < lesson.questions.length; i++) {
    final question = lesson.questions[i];
    final answer = find.text(question.answers[question.correct]);
    await showInList(tester, answer, 'quiz-workspace');
    await tester.tap(answer);
    await tester.pump();
    await showInList(tester, find.text('VÉRIFIER'), 'quiz-workspace');
    await tester.tap(find.text('VÉRIFIER'));
    await tester.pumpAndSettle();
    if (i < lesson.questions.length - 1) {
      final next = find.byKey(const Key('next-question'));
      await showInList(tester, next, 'quiz-workspace');
      await tester.tap(next);
      await tester.pumpAndSettle();
    }
  }
}
