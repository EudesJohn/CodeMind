// Read-only export of catalogue data for the documentary audit.
// No user progress, files from the phone, or network access is involved.
import 'dart:convert';
import 'dart:io';
import 'package:code_libre/data/catalog.dart';
import 'package:code_libre/data/assessment.dart';
import 'package:code_libre/data/learning_paths.dart';

void main(List<String> arguments) {
  if (arguments.length != 1) {
    stderr.writeln(
      'Usage: dart run tool/export_documentary_audit.dart output.json',
    );
    exitCode = 2;
    return;
  }
  final output = File(arguments.single);
  output.parent.createSync(recursive: true);
  final report = {
    'exportVersion': 2,
    'exportedAt': DateTime.now().toUtc().toIso8601String(),
    'scope':
        'Current embedded catalogue; no learner data; no publication approval.',
    'modelEvidence': {
      'lessonModel': 'app/lib/data/catalog.dart:235-317',
      'explicitProvenanceFields': <String>[],
      'interpretation':
          'The current Lesson model has no source, passage, licence or editorial review fields. URLs found in text are declarations only.',
    },
    'courses': [
      for (final course in courses)
        {
          'id': course.id,
          'name': course.name,
          'domain': course.category.label,
          'prerequisitesDeclared':
              professionalPrograms[course.id]?.prerequisites ?? [],
          'programReferenceDeclared':
              professionalPrograms[course.id]?.reference,
          'environmentDeclared': professionalPrograms[course.id]?.environment,
          'projectDeclared': professionalPrograms[course.id]?.project,
          'requirementsDeclared':
              professionalPrograms[course.id]?.requirements ?? [],
          'modules': [
            for (final module
                in professionalPrograms[course.id]?.modules ??
                    <ProfessionalModule>[])
              {
                'title': module.title,
                'principle': module.principle,
                'example': module.example,
                'assignment': module.assignment,
                'pitfall': module.pitfall,
              },
          ],
          'lessons': [
            for (final lesson in course.lessons)
              {
                'id': lesson.id,
                'title': lesson.title,
                'chapter': lesson.chapter,
                'body': lesson.body,
                'explanation': lesson.explanation,
                'objectives': lesson.objectives,
                'example': lesson.example,
                'task': lesson.task,
                'solution': lesson.solution,
                'independentPractice': lesson.independentPractice,
                'requiresPractice': lesson.requiresPractice,
                'hasGuidedCodeChecks': lesson.hasCode,
                'hasCompletionExercise': lesson.exercise != null,
                'hasBrowserReference': lesson.browserExercise != null,
                'referenceCases': lesson.challenge?.examples.length ?? 0,
                'questions': [
                  for (final question in lesson.questions)
                    {
                      'prompt': question.prompt,
                      'answers': question.answers,
                      'correct': question.correct,
                      'explanation': question.explanation,
                    },
                ],
                'sections': [
                  for (final section in lesson.sections)
                    {
                      'title': section.title,
                      'text': section.text,
                      'code': section.code,
                    },
                ],
                'documentaryStatus': 'unmapped',
              },
          ],
        },
    ],
    'projects': [
      for (final project in capstoneProjects)
        {
          'id': project.id,
          'courseId': project.courseId,
          'title': project.title,
          'brief': project.brief,
          'documentaryStatus': 'unmapped',
          'criteria': project.criteria.length,
        },
    ],
    'paths': [
      for (final path in learningPaths)
        {
          'id': path.id,
          'title': path.name,
          'courseIds': path.courseIds,
          'documentaryStatus': 'unmapped',
        },
    ],
    'knowledgeCards': [
      for (final card in knowledgeCards)
        {
          'id': card.id,
          'title': card.title,
          'body': card.body,
          'question': card.question,
          'answers': card.answers,
          'correct': card.correct,
          'documentaryStatus': 'unmapped',
        },
    ],
  };
  output.writeAsStringSync(jsonEncode(report));
  stdout.writeln(
    jsonEncode({
      'output': output.path,
      'courses': courses.length,
      'lessons': courses.fold<int>(
        0,
        (total, course) => total + course.lessons.length,
      ),
      'projects': capstoneProjects.length,
      'paths': learningPaths.length,
    }),
  );
}
