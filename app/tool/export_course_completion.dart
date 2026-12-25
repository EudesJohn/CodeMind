import 'dart:convert';
import 'dart:io';

import 'package:code_libre/data/catalog.dart';
import 'package:code_libre/data/example_environment.dart';
import 'package:crypto/crypto.dart';

String digest(String value) => sha256.convert(utf8.encode(value)).toString();

void main(List<String> arguments) {
  if (arguments.length != 1) {
    stderr.writeln('Usage: dart export_course_completion.dart sortie.json');
    exitCode = 2;
    return;
  }
  final app = File.fromUri(Platform.script).parent.parent;
  final root = app.parent;
  Map<String, String> sourceHashes() {
    final files = [
      ...Directory('${app.path}/lib/data')
          .listSync(recursive: true)
          .whereType<File>()
          .where((file) => file.path.endsWith('.dart')),
      File('${app.path}/lib/platform/code_runner_types.dart'),
      File.fromUri(Platform.script),
      File('${app.path}/pubspec.lock'),
    ]..sort((a, b) => a.path.compareTo(b.path));
    return {
      for (final file in files)
        file.path.substring(root.path.length + 1).replaceAll('\\', '/'): sha256
            .convert(file.readAsBytesSync())
            .toString(),
    };
  }

  final before = sourceHashes();
  final rows = [
    for (final course in courses)
      {
        'id': course.id,
        'name': course.name,
        'registeredLessonIds': [for (final lesson in course.lessons) lesson.id],
        'guidedLessonIds': [
          for (final lesson in course.learningLessons) lesson.id,
        ],
        'guidedLessons': [
          for (final lesson in course.learningLessons)
            {
              'id': lesson.id,
              'quizQuestions': lesson.questions
                  .where((question) => question.prompt.trim().isNotEmpty)
                  .length,
              'hasWorkspace': lesson.hasWorkspace,
              'hasWorkshopContract':
                  lesson.challenge != null ||
                  lesson.rules.isNotEmpty ||
                  lesson.browserExercise != null,
            },
        ],
        'supplementaryLessonIds': [
          for (final lesson in course.supplementaryLessons) lesson.id,
        ],
        'guidedQuizQuestions': course.learningLessons.fold<int>(
          0,
          (count, lesson) =>
              count +
              lesson.questions
                  .where((question) => question.prompt.trim().isNotEmpty)
                  .length,
        ),
        'guidedWorkspaces': course.learningLessons
            .where((lesson) => lesson.hasWorkspace)
            .length,
        'guidedWorkshopContracts': course.learningLessons
            .where(
              (lesson) =>
                  lesson.challenge != null ||
                  lesson.rules.isNotEmpty ||
                  lesson.browserExercise != null,
            )
            .length,
        'foundations': [
          for (final topic in courseFoundationTopics[course.id]!)
            {
              'id': '${course.id}-zero-${topic.id}',
              'title': topic.title,
              'documentTopics': topic.documentTopics,
              'exampleSha256': digest(topic.example),
              'starterSha256': digest(topic.starter),
              'hasExample': topic.example.trim().isNotEmpty,
              'hasStarter': topic.starter.trim().isNotEmpty,
              'language': topic.language,
              'localExecutionAvailable':
                  topic.example.trim().isNotEmpty &&
                  ExampleEnvironment.classify(
                    language: topic.language,
                    source: topic.example,
                    courseId: course.id,
                  ).allowsLocalExecution,
            },
        ],
      },
  ];
  if (jsonEncode(before) != jsonEncode(sourceHashes())) {
    stderr.writeln('Les sources ont changé pendant l’export. Relancer.');
    exitCode = 1;
    return;
  }
  final output = File(arguments.single).absolute;
  output.parent.createSync(recursive: true);
  output.writeAsStringSync(
    const JsonEncoder.withIndent('  ').convert({
      'schemaVersion': 1,
      'generatedAt': DateTime.now().toUtc().toIso8601String(),
      'sourceFiles': before,
      'courses': rows,
    }),
  );
  stdout.writeln('${rows.length} cours exportés : ${output.path}');
}
