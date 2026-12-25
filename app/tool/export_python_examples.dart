import 'dart:convert';
import 'dart:io';

import 'package:code_libre/data/catalog.dart';

void main(List<String> arguments) {
  if (arguments.length != 1) {
    stderr.writeln(
      'Usage: dart run tool/export_python_examples.dart sortie.json',
    );
    exitCode = 2;
    return;
  }
  final output = File(arguments.single);
  output.parent.createSync(recursive: true);
  output.writeAsStringSync(
    '${const JsonEncoder.withIndent('  ').convert([
      for (final lesson in coursesById['python']!.lessons)
        if (lesson.challenge != null) {
            'id': lesson.id,
            'solution': lesson.solution,
            'examples': [
              for (final example in lesson.challenge!.examples) {'input': example.input, 'expected': example.expected},
            ],
          },
    ])}\n',
  );
  stdout.writeln(output.absolute.path);
}
