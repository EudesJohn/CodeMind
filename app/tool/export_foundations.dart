import 'dart:convert';
import 'dart:io';
import 'package:code_libre/data/catalog.dart';

void main(List<String> arguments) {
  if (arguments.length != 1) {
    stderr.writeln('Usage: dart run tool/export_foundations.dart sortie.json');
    exitCode = 2;
    return;
  }
  final output = File(arguments.single);
  output.parent.createSync(recursive: true);
  output.writeAsStringSync(
    const JsonEncoder.withIndent('  ').convert([
      for (final course in courses)
        {
          'id': course.id,
          'name': course.name,
          'topics': [
            for (final topic in courseFoundationTopics[course.id]!)
              {
                'id': '${course.id}-zero-${topic.id}',
                'title': topic.title,
                'language': topic.language,
                'example': topic.example,
                'starter': topic.starter,
                'documentTopics': topic.documentTopics,
              },
          ],
        },
    ]),
  );
  stdout.writeln(
    '${courses.length} cours, ${courseFoundationTopics.values.fold<int>(0, (sum, topics) => sum + topics.length)} étapes : ${output.absolute.path}',
  );
}
