import 'package:code_libre/data/catalog.dart';
import 'package:code_libre/data/progress.dart';
import 'package:code_libre/data/learning_paths.dart';
import 'package:code_libre/data/terminal_practice.dart';
import 'package:code_libre/platform/code_runner.dart';
import 'package:code_libre/ui/home.dart';
import 'package:code_libre/ui/practice_modes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'progress_test.dart' show MemoryStorage;

class TestRunner implements CodeRunner {
  String output = '';
  @override
  CodeRunnerCapability supports(String language) =>
      codeRunnerCapability(language);
  @override
  Future<CodeRunResult> run(
    String source,
    String language, {
    Duration timeout = const Duration(seconds: 5),
    void Function(CodeRunnerPhase)? onPhase,
  }) async => CodeRunResult(status: CodeRunStatus.success, stdout: output);
  @override
  void cancel() {}
  @override
  void dispose() {}
}

void main() {
  test('terminal requires each step and reads back both lines', () {
    final game = TerminalPractice();
    expect(() => game.submit('cd ..'), throwsFormatException);
    expect(game.step, 0);
    final outputs = TerminalPractice.goals
        .map((goal) => game.submit(goal.$2))
        .toList();
    expect(outputs[4], 'salle du coffre');
    expect(outputs[8], 'Le coffre est bleu\nIl se trouve au nord\n');
    expect(game.directory, '/atelier/chasse');
    expect(game.finished, isTrue);
  });
  test('each guided sequence reaches its end without optional activities', () {
    final c = LearningController(MemoryStorage());
    for (final course in courses) {
      final done = <String>{};
      for (final lesson in course.learningLessons) {
        expect(course.nextLearningLesson(done), lesson);
        expect(done.add(lesson.id), isTrue);
      }
      expect(course.nextLearningLesson(done), isNull);
      c.data.completed.addAll(done);
    }
    expect(c.completedLearningLessonCount, c.learningLessonCount);
    for (final path in learningPaths) {
      c.data.path = path.id;
      final last = path.learningLessons.last;
      expect(c.nextLessonAfter(last.id), isNull);
      c.data.completed.remove(last.id);
      expect(c.nextLessonAfter(path.learningLessons.first.id)?.lesson, last);
      c.data.completed.add(last.id);
    }
  });
  testWidgets('terminal persists success and rolls back failed writes', (
    tester,
  ) async {
    final storage = MemoryStorage();
    final c = LearningController(storage);
    await tester.pumpWidget(MaterialApp(home: TerminalScreen(controller: c)));
    storage.failNext = true;
    await tester.enterText(find.byType(TextField), 'pwd');
    await tester.tap(find.text('Vérifier la commande'));
    await tester.pumpAndSettle();
    expect(find.textContaining('0/10'), findsOneWidget);
    await tester.tap(find.text('Vérifier la commande'));
    await tester.pumpAndSettle();
    final restored = LearningController(storage);
    await restored.load();
    await tester.pumpWidget(
      MaterialApp(
        home: TerminalScreen(key: UniqueKey(), controller: restored),
      ),
    );
    expect(find.textContaining('1/10'), findsOneWidget);
    expect(restored.data.xp, 0);
  });
  testWidgets('interview incorrect output, edit, retry, finish and reopen', (
    tester,
  ) async {
    final storage = MemoryStorage();
    final c = LearningController(storage);
    final runner = TestRunner();
    await tester.pumpWidget(
      MaterialApp(
        home: InterviewScreen(controller: c, runner: runner),
      ),
    );
    Future<void> tap(String text) async {
      final f = find.text(text).first;
      await tester.ensureVisible(f);
      await tester.tap(f);
      await tester.pumpAndSettle();
    }

    await tap('Commencer en Python');
    await tap('Tester mon code');
    expect(find.textContaining('Résultat différent'), findsOneWidget);
    for (final id in interviewSeries['Python']!) {
      final lesson = lessonsById[id]!;
      await tester.enterText(find.byType(TextField), lesson.solution);
      runner.output = lesson.challenge!.examples
          .map((e) => e.expected)
          .join('\n');
      await tap('Tester mon code');
      if (id == 'py-variable') {
        await tester.enterText(find.byType(TextField), 'pass');
        await tester.pump();
        expect(find.text('Problème suivant'), findsNothing);
        await tester.enterText(find.byType(TextField), lesson.solution);
        await tap('Tester mon code');
      }
      await tap(id == 'py-arithmetic' ? 'Voir le bilan' : 'Problème suivant');
    }
    expect(find.text('Série Python terminée'), findsOneWidget);
    expect(
      ProgressData.decode(storage.value).drafts['interview:v1:Python'],
      '3',
    );
    expect(c.data.completed, isEmpty);
    expect(c.data.xp, 0);
  });
  testWidgets('course end links all three milestones and next course', (
    tester,
  ) async {
    final c = LearningController(MemoryStorage());
    await c.selectPath(learningPaths.first.id);
    c.data.completed.addAll(c.course.learningLessons.map((l) => l.id));
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(body: PathScreen(controller: c)),
      ),
    );
    expect(find.textContaining('preuves renseignées'), findsNWidgets(3));
    expect(find.byKey(const Key('home-next-course')), findsOneWidget);
  });
}
