import 'dart:convert';
import 'dart:io';
import 'package:code_libre/data/catalog.dart';

void main(List<String> arguments) {
  if (arguments.length != 1) {
    stderr.writeln('Usage: dart run tool/export_curriculum.dart sortie.json');
    exitCode = 2;
    return;
  }
  final output = File(arguments.single);
  output.parent.createSync(recursive: true);
  output.writeAsStringSync(
    const JsonEncoder.withIndent('  ').convert([
      for (final course in courses)
        if (course.chapters.isNotEmpty)
          {
            'id': course.id,
            'name': course.name,
            'chapters': course.chapters,
            'lessons': [
              for (final lesson in course.lessons)
                {
                  'id': lesson.id,
                  'title': lesson.title,
                  'chapter': lesson.chapter,
                  'solution': lesson.solution,
                  'typeChecks': lesson.typeChecks,
                  'starter': lesson.starter,
                  if (lesson.browserExercise case final browser?)
                    'browser': {
                      'kind': browser.kind,
                      'fixture': browser.fixture,
                      'selector': browser.selector,
                      'property': browser.property,
                      'expected': browser.expected,
                      'action': browser.action,
                      'width': browser.width,
                    },
                  'examples': [
                    for (final example
                        in lesson.challenge?.examples ?? <CodeExample>[])
                      {'input': example.input, 'expected': example.expected},
                  ],
                },
            ],
          },
    ]),
  );
  stdout.writeln(output.absolute.path);
}
