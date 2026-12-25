import 'dart:convert';
import 'dart:io';
import 'package:code_libre/data/catalog.dart';

void main(List<String> arguments) {
  if (arguments.length != 1) {
    stderr.writeln('Usage : dart run tool/audit_editors.dart rapport.json');
    exitCode = 2;
    return;
  }
  final failures = <Map<String, String>>[];
  void require(bool passed, String course, String lesson, String check) {
    if (!passed) {
      failures.add({'course': course, 'lesson': lesson, 'check': check});
    }
  }

  final inventory = [
    for (final course in courses)
      () {
        var questions = 0;
        for (final lesson in course.lessons) {
          require(
            lesson.title.trim().isNotEmpty,
            course.id,
            lesson.id,
            'titre',
          );
          require(lesson.body.trim().isNotEmpty, course.id, lesson.id, 'cours');
          for (final question in lesson.questions) {
            questions++;
            require(
              question.prompt.trim().isNotEmpty &&
                  question.answers.length >= 2 &&
                  question.answers.toSet().length == question.answers.length &&
                  question.answers.every(
                    (answer) => answer.trim().isNotEmpty,
                  ) &&
                  question.correct >= 0 &&
                  question.correct < question.answers.length &&
                  question.explanation.trim().isNotEmpty,
              course.id,
              lesson.id,
              'contrat du quiz',
            );
          }
          if (lesson.hasCode) {
            require(
              lesson.starter.isNotEmpty &&
                  lesson.solution.isNotEmpty &&
                  lesson.task.isNotEmpty &&
                  lesson.checkLabels.isNotEmpty,
              course.id,
              lesson.id,
              'modèle, solution, consigne et critères',
            );
            require(
              lesson.check(lesson.solution).every((value) => value),
              course.id,
              lesson.id,
              'solution acceptée',
            );
            for (final (name, source) in [
              ('code vide', ''),
              ('modèle incomplet', lesson.starter),
              (
                'solution commentée',
                course.id == 'html'
                    ? '<!-- ${lesson.solution} -->'
                    : course.id == 'css'
                    ? '/* ${lesson.solution} */'
                    : lesson.solution
                          .split('\n')
                          .map(
                            (line) =>
                                '${course.id == 'python' ? '#' : '//'} $line',
                          )
                          .join('\n'),
              ),
            ]) {
              require(
                lesson.check(source).contains(false),
                course.id,
                lesson.id,
                '$name refusé',
              );
            }
          }
          final exercise = lesson.exercise;
          if (exercise != null) {
            require(
              exercise.prompt.isNotEmpty &&
                  exercise.template.contains('____') &&
                  exercise.hint.isNotEmpty &&
                  exercise.accepted.isNotEmpty,
              course.id,
              lesson.id,
              'consigne et réponses de l’exercice',
            );
            require(
              exercise.accepted.every((answer) => exercise.check(' $answer ')),
              course.id,
              lesson.id,
              'réponses guidées acceptées',
            );
            require(
              !exercise.check('') && !exercise.check('réponse incorrecte 7823'),
              course.id,
              lesson.id,
              'réponses guidées invalides refusées',
            );
          }
          if (lesson.requiresPractice) {
            require(
              lesson.independentPractice.trim().isNotEmpty,
              course.id,
              lesson.id,
              'consigne de pratique',
            );
          }
        }
        final code = course.lessons.where((lesson) => lesson.hasCode).toList();
        final practice = course.lessons
            .where((lesson) => lesson.independentPractice.isNotEmpty)
            .toList();
        return {
          'id': course.id,
          'name': course.name,
          'lessons': course.lessons.length,
          'questions': questions,
          'readings': course.lessons
              .where((lesson) => lesson.reading != null)
              .length,
          'codeEditors': course.lessons
              .where((lesson) => lesson.hasWorkspace)
              .length,
          'guidedCodeEditors': code.length,
          'exampleCodeEditors': course.lessons
              .where((lesson) => lesson.hasWorkspace && !lesson.hasCode)
              .length,
          'codeLessonIds': code.map((lesson) => lesson.id).toList(),
          'htmlPreviews': code.where((lesson) => lesson.hasHtmlPreview).length,
          'guidedExercises': course.lessons
              .where((lesson) => lesson.exercise != null)
              .length,
          'guidedExerciseIds': course.lessons
              .where((lesson) => lesson.exercise != null)
              .map((lesson) => lesson.id)
              .toList(),
          'practiceEditors': practice.length,
          'practiceLessonIds': practice.map((lesson) => lesson.id).toList(),
          'browserReferences': course.lessons
              .where((lesson) => lesson.browserExercise != null)
              .length,
          'executableReferenceCases': course.lessons
              .where((lesson) => lesson.browserExercise == null)
              .fold<int>(
                0,
                (total, lesson) =>
                    total + (lesson.challenge?.examples.length ?? 0),
              ),
          'preview': const {'html', 'css'}.contains(course.id)
              ? 'aperçu local sans JavaScript ni réseau'
              : 'console selon les capacités du langage dans le laboratoire',
          'assessment': code.isNotEmpty
              ? 'critères structurels guidés, quiz et éventuellement carnet'
              : 'quiz, exercices à compléter éventuels et carnet déclaratif',
        };
      }(),
  ];
  final report = {
    'schemaVersion': 1,
    'generatedAt': DateTime.now().toUtc().toIso8601String(),
    'status': failures.isEmpty ? 'passed' : 'failed',
    'scope':
        'Contrats de toutes les leçons et inventaire réel des éditeurs ; aucune validation pédagogique inventée.',
    'courses': inventory,
    'failures': failures,
  };
  final output = File(arguments.single);
  output.parent.createSync(recursive: true);
  output.writeAsStringSync(
    '${const JsonEncoder.withIndent('  ').convert(report)}\n',
  );
  stdout.writeln(
    jsonEncode({
      'status': report['status'],
      'courses': inventory.length,
      'codeCourses': inventory
          .where((course) => (course['codeEditors'] as int) > 0)
          .length,
      'codeEditors': inventory.fold<int>(
        0,
        (sum, course) => sum + (course['codeEditors'] as int),
      ),
      'practiceEditors': inventory.fold<int>(
        0,
        (sum, course) => sum + (course['practiceEditors'] as int),
      ),
      'guidedExercises': inventory.fold<int>(
        0,
        (sum, course) => sum + (course['guidedExercises'] as int),
      ),
      'failures': failures,
      'output': output.path,
    }),
  );
  if (failures.isNotEmpty) exitCode = 1;
}
