import 'package:flutter_test/flutter_test.dart';
import 'package:code_libre/data/catalog.dart';
import 'package:code_libre/data/learning_paths.dart';
import 'package:code_libre/data/progress.dart';
import 'progress_test.dart' show MemoryStorage;

void main() {
  const discoveryNames = {
    'AI Engineering',
    'Angular',
    'Arduino',
    'ASP.NET Core',
    'Chemistry',
    'COBOL Programming',
    'Cybersecurity',
    'Django',
    'Flutter',
    'Node.js',
    'Physics',
    'PLC Programming',
    'PostgreSQL',
    'Power BI',
    'PowerShell',
    'PySpark',
    'Tailwind CSS',
    'Vue',
  };
  test(
    'all 56 observed courses exist once, including all 18 discovery courses',
    () {
      const expected = {
        'HTML',
        'CSS',
        'JavaScript',
        'TypeScript',
        'React',
        'Next.js',
        'PHP',
        'Python',
        'Java',
        'C#',
        'Go',
        'Ruby',
        'Kotlin',
        'Lua',
        'C',
        'C++',
        'Rust',
        'Assembly',
        'Verilog',
        'Solidity',
        'Swift',
        'SwiftUI',
        'Dart',
        'C# for Unity',
        'Godot',
        'Pygame',
        'GDScript',
        'Roblox',
        'Luau',
        'SQLite',
        'R',
        'Excel',
        'Machine Learning',
        'AI Prompts',
        'Terminal',
        'Git',
        'Docker',
        'Kubernetes',
        ...discoveryNames,
      };
      expect(courses, hasLength(56));
      expect(courses.map((course) => course.id).toSet(), hasLength(56));
      expect(courses.map((course) => course.name).toSet(), expected);
      expect(
        courses
            .where((course) => course.discovery)
            .map((course) => course.name)
            .toSet(),
        discoveryNames,
      );
    },
  );

  test(
    'discovery courses preserve six fundamentals and three original guided exercises each',
    () {
      final exercisePrompts = <String>{};
      for (final course in courses.where((course) => course.discovery)) {
        final fundamentals = course.lessons.where(
          (lesson) => !lesson.requiresPractice && !lesson.id.contains('-zero-'),
        );
        expect(fundamentals, hasLength(6), reason: course.name);
        final practical = course.lessons.where(
          (lesson) => lesson.exercise != null,
        );
        expect(practical, hasLength(3), reason: course.name);
        for (final lesson in fundamentals) {
          expect(lesson.body.length, greaterThan(100), reason: lesson.id);
          expect(lesson.example, isNotEmpty, reason: lesson.id);
        }
        for (final lesson in practical) {
          final exercise = lesson.exercise!;
          expect(exercise.template, contains('____'), reason: lesson.id);
          expect(exercise.check(''), isFalse, reason: lesson.id);
          expect(
            exercise.check('not a valid answer'),
            isFalse,
            reason: lesson.id,
          );
          for (final answer in exercise.accepted) {
            expect(exercise.check(' $answer '), isTrue, reason: lesson.id);
          }
          expect(
            exercisePrompts.add(exercise.prompt),
            isTrue,
            reason: lesson.id,
          );
        }
      }
      expect(exercisePrompts, hasLength(54));
    },
  );

  test(
    'career paths cover every course without invalid or duplicated references',
    () {
      expect(learningPaths, hasLength(24));
      expect(pathsById, hasLength(24));
      expect(
        learningPaths.expand((path) => path.courseIds).toSet(),
        coursesById.keys.toSet(),
      );
      for (final path in learningPaths) {
        expect(path.courseIds.length, path.courseIds.toSet().length);
        expect(
          path.courseIds.every(coursesById.containsKey),
          isTrue,
          reason: path.name,
        );
        expect(path.lessons, isNotEmpty);
      }
    },
  );

  test(
    'selecting a career resumes first unfinished course and persists shared progress',
    () async {
      final storage = MemoryStorage();
      final controller = LearningController(storage);
      for (final lesson in coursesById['lua']!.learningLessons) {
        if (lesson.requiresPractice) {
          await controller.draft(
            '${lesson.id}:practice',
            'Contrat et essais consignés pour ${lesson.id}.',
          );
        }
        await controller.complete(lesson.id);
      }
      await controller.selectPath('roblox-dev');
      expect(controller.course.id, 'luau');
      expect(controller.learningPath?.id, 'roblox-dev');
      final restarted = LearningController(storage);
      await restarted.load();
      expect(restarted.learningPath?.id, 'roblox-dev');
      expect(restarted.data.completed, contains('lua-function'));
      await restarted.selectCourse('flutter');
      expect(restarted.learningPath, isNull);
      expect(
        restarted.course.lessons,
        hasLength(110 + foundationLessonsFor('flutter').length),
      );
      expect(
        restarted.course.lessons
            .where(
              (lesson) =>
                  lesson.id.contains('-finish-') ||
                  lesson.id.contains('-accel-'),
            )
            .map((lesson) => lesson.id),
        orderedEquals([
          'flutter-finish-focus-lifetime',
          'flutter-finish-future-prerequisite',
          'flutter-finish-save-confirmation',
          'flutter-accel-reconcile-after-write',
        ]),
      );
    },
  );

  test('next lesson follows a career across a course boundary', () async {
    final controller = LearningController(MemoryStorage());
    await controller.selectCourse('lua', pathId: 'roblox-dev');
    for (final lesson in coursesById['lua']!.learningLessons) {
      if (lesson.requiresPractice) {
        await controller.draft(
          '${lesson.id}:practice',
          'Contrat et essais consignés pour ${lesson.id}.',
        );
      }
      await controller.complete(lesson.id);
    }
    final next = controller.nextLessonAfter('lua-function');
    expect(next?.course.id, 'luau');
    expect(next?.lesson.id, 'luau-zero-introduction');
  });

  test('invalid course or career cannot overwrite selection', () async {
    final controller = LearningController(MemoryStorage());
    await expectLater(controller.selectCourse('invented'), throwsArgumentError);
    await expectLater(controller.selectPath('invented'), throwsArgumentError);
    await expectLater(
      controller.selectCourse('html', pathId: 'roblox-dev'),
      throwsArgumentError,
    );
    expect(controller.course.id, 'html');
    expect(controller.learningPath, isNull);
  });

  test(
    'existing version-one saves keep HTML validation, drafts and XP',
    () async {
      final storage = MemoryStorage()
        ..value =
            '{"version":1,"course":"python","xp":20,"completed":["html-title"],"drafts":{"html-title":"<h1>Brouillon</h1>"}}';
      final controller = LearningController(storage);
      await controller.load();
      await controller.selectCourse('postgresql');
      await controller.complete('pg-capstone');
      final restarted = LearningController(storage);
      await restarted.load();
      expect(restarted.data.completed, {'html-title', 'pg-capstone'});
      expect(restarted.data.xp, 40);
      expect(restarted.data.drafts['html-title'], '<h1>Brouillon</h1>');
      expect(restarted.course.id, 'postgresql');
    },
  );
}
