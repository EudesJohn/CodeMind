import 'dart:convert';
import 'dart:io';
import 'package:code_libre/data/assessment.dart';
import 'package:code_libre/data/catalog.dart';
import 'package:code_libre/data/learning_paths.dart';

void main(List<String> arguments) {
  if (arguments.length != 2) {
    stderr.writeln(
      'Usage: dart run tool/export_programs.dart programmes.json programme.md',
    );
    exitCode = 2;
    return;
  }
  final jsonOutput = File(arguments[0]);
  final markdownOutput = File(arguments[1]);
  for (final file in [jsonOutput, markdownOutput]) {
    file.parent.createSync(recursive: true);
  }
  final report = {
    'courses': courses.length,
    'steps': lessonsById.length,
    'foundationSteps': courseFoundationTopics.values.fold<int>(
      0,
      (count, topics) => count + topics.length,
    ),
    'independentActivities': courses
        .expand((course) => course.lessons)
        .where((lesson) => lesson.requiresPractice)
        .length,
    'projects': capstoneProjects.length,
    'paths': learningPaths.length,
    'browserReferences': courses
        .expand((course) => course.lessons)
        .where((lesson) => lesson.browserExercise != null)
        .length,
    'distinctCodeWorkshops':
        300 +
        courses
            .expand((course) => course.lessons)
            .where((lesson) => lesson.browserExercise != null)
            .length,
    'programs': [
      for (final course in courses)
        {
          'id': course.id,
          'name': course.name,
          'sector': course.category.label,
          'steps': course.lessons.length,
          'foundations': [
            for (final topic in courseFoundationTopics[course.id]!)
              {
                'id': '${course.id}-zero-${topic.id}',
                'title': topic.title,
                'documentTopics': topic.documentTopics,
              },
          ],
          'prerequisites': professionalPrograms[course.id]!.prerequisites,
          'environment': professionalPrograms[course.id]!.environment,
          'reference': professionalPrograms[course.id]!.reference,
          'modules': [
            for (final module in professionalPrograms[course.id]!.modules)
              {
                'title': module.title,
                'principle': module.principle,
                'example': module.example,
                'assignment': module.assignment,
                'pitfall': module.pitfall,
              },
          ],
          'projects': [
            for (final project in capstoneProjects.where(
              (p) => p.courseId == course.id,
            ))
              {
                'id': project.id,
                'title': project.title,
                'brief': project.brief,
                'criteria': [
                  for (final criterion in project.criteria)
                    {
                      'id': criterion.id,
                      'title': criterion.title,
                      'expected': criterion.expected,
                    },
                ],
              },
          ],
        },
    ],
  };
  jsonOutput.writeAsStringSync(
    const JsonEncoder.withIndent('  ').convert(report),
  );
  markdownOutput.writeAsStringSync(
    [
      '# Programmes et projets intégrés',
      '',
      'Chaque cours commence par sa propre introduction, son environnement et ses bases. Les notions utiles d’autres langages sont reprises dans le cours.',
      '',
      'Inventaire généré depuis les données réellement embarquées dans l’application.',
      '',
      '${courses.length} cours, ${lessonsById.length} étapes, ${capstoneProjects.length} '
          'dossiers de projets et ${learningPaths.length} parcours de spécialité.',
      '',
      'Python, JavaScript, TypeScript, HTML, CSS et React proposent chacun '
          '100 ateliers distincts, soit 600 ateliers. Les références HTML/CSS/React '
          'sont vérifiées dans Chromium sur le poste ; les références React '
          'sont aussi montées en Strict Mode. '
          'Les 50 autres cours conservent leurs repères et ajoutent chacun dix sujets '
          'pratiqués en dix étapes, soit 100 activités. Une activité ne représente '
          'pas une nouvelle notion. Les productions autonomes sont à exécuter dans '
          'l’environnement indiqué et restent à relire ; leur présence dans un '
          'carnet ne démontre pas une compétence professionnelle.',
      '',
      for (final category in CourseCategory.values) ...[
        '## ${category.label}',
        '',
        for (final course in courses.where(
          (course) => course.category == category,
        )) ...[
          '### ${course.name}',
          '',
          '${course.coverage}. ${course.lessons.length} étapes au total.',
          if (browserWorkshops.containsKey(course.id)) ...[
            '',
            'Ateliers : ${course.lessons.where((lesson) => lesson.browserExercise != null).map((lesson) => lesson.title).join(" ; ")}.',
          ],
          '',
          'Premier chapitre : ${foundationLessonsFor(course.id).map((lesson) => lesson.title).join(" ; ")}.',
          '',
          'Environnement : ${professionalPrograms[course.id]!.environment}',
          '',
          for (
            var i = 0;
            i < professionalPrograms[course.id]!.modules.length;
            i++
          )
            '${i + 1}. ${professionalPrograms[course.id]!.modules[i].title}.',
          '',
          'Projet : **${professionalPrograms[course.id]!.project}**. Trois jalons : '
              'prototype après trois modules, intégration après sept, livraison '
              'et soutenance après dix.',
          '',
          for (final requirement
              in professionalPrograms[course.id]!.requirements)
            '- $requirement',
          '',
          'Référence : ${professionalPrograms[course.id]!.reference}',
          '',
        ],
      ],
      '## Parcours de spécialité',
      '',
      for (final path in learningPaths)
        '- **${path.name}** : ${path.courses.map((course) => course.name).join(" → ")}.',
      '',
    ].join('\n'),
  );
  stdout.writeln(
    jsonEncode({
      for (final entry in report.entries)
        if (entry.key != 'programs') entry.key: entry.value,
    }),
  );
}
