import 'dart:convert';
import 'dart:io';

import 'package:code_libre/data/catalog.dart';

Map<String, Object?> lessonRow(Lesson lesson) => {
  'id': lesson.id,
  'title': lesson.title,
  'body': lesson.body,
  'question': lesson.question,
  'answers': lesson.answers,
  'correct': lesson.correct,
  'explanation': lesson.explanation,
  'starter': lesson.starter,
  'solution': lesson.solution,
  'task': lesson.task,
  'example': lesson.example,
  'chapter': lesson.chapter,
  'objectives': lesson.objectives,
  'sections': [
    for (final section in lesson.sections)
      {'title': section.title, 'text': section.text, 'code': section.code},
  ],
  'additionalQuestions': [
    for (final question in lesson.additionalQuestions)
      {
        'prompt': question.prompt,
        'answers': question.answers,
        'correct': question.correct,
        'explanation': question.explanation,
      },
  ],
  'independentPractice': lesson.independentPractice,
  'estimatedMinutes': lesson.estimatedMinutes,
  'typeChecks': lesson.typeChecks,
  'requiresPractice': lesson.requiresPractice,
  'supplementaryPractice': lesson.supplementaryPractice,
  'codeLanguage': lesson.codeLanguage,
  'documentTopics': lesson.documentTopics,
};

void main(List<String> arguments) {
  if (arguments.length != 1) {
    stderr.writeln(
      'Usage: dart run tool/export_lesson_details.dart output.json',
    );
    exitCode = 2;
    return;
  }
  final output = File(arguments.single);
  output.parent.createSync(recursive: true);
  output.writeAsStringSync(
    const JsonEncoder.withIndent('  ').convert({
      'generatedAt': DateTime.now().toUtc().toIso8601String(),
      'courses': [
        for (final course in courses)
          {
            'id': course.id,
            'name': course.name,
            'lessons': [for (final lesson in course.lessons) lessonRow(lesson)],
          },
      ],
    }),
  );
  stdout.writeln('${courses.length} cours exportés : ${output.absolute.path}');
}
