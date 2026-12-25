import 'package:code_libre/data/catalog.dart';
import 'package:code_libre/data/progress.dart';
import 'package:flutter_test/flutter_test.dart';
import 'progress_test.dart' show MemoryStorage;
import 'fixtures/integrated_lesson_ids.dart';

void main() {
  test('all courses have a work plan with valid, acyclic prerequisites', () {
    expect(professionalPrograms.keys.toSet(), coursesById.keys.toSet());
    expect(professionalStudyCourseIds, hasLength(53));
    final visited = <String>{};
    final visiting = <String>{};
    void visit(String id) {
      expect(
        visiting,
        isNot(contains(id)),
        reason: 'Prérequis cyclique pour $id',
      );
      if (visited.contains(id)) return;
      visiting.add(id);
      final program = professionalPrograms[id]!;
      expect(
        program.prerequisites.toSet().length,
        program.prerequisites.length,
      );
      expect(program.environment, isNotEmpty, reason: id);
      expect(program.project, isNotEmpty, reason: id);
      expect(program.requirements, hasLength(4), reason: id);
      expect(Uri.parse(program.reference).scheme, 'https', reason: id);
      expect(program.modules, isNotEmpty, reason: id);
      expect(
        program.modules.map((module) => module.title).toSet(),
        hasLength(program.modules.length),
        reason: id,
      );
      for (final prerequisite in program.prerequisites) {
        expect(
          coursesById.containsKey(prerequisite),
          isTrue,
          reason: '$id → $prerequisite',
        );
        visit(prerequisite);
      }
      visiting.remove(id);
      visited.add(id);
    }

    for (final id in coursesById.keys) {
      visit(id);
    }
  });

  for (final id in professionalStudyCourseIds) {
    test(
      '$id: historical activities stay registered and main subjects follow the authored content',
      () {
        final course = coursesById[id]!;
        final program = professionalPrograms[id]!;
        final activities = course.lessons
            .where(
              (lesson) =>
                  lesson.requiresPractice && lesson.id.startsWith('$id-pro-'),
            )
            .toList();
        final browser = browserWorkshops[id];
        final activityCount = browser?.length ?? program.modules.length * 10;
        final historicalActivityIds = [
          for (var index = 0; index < activityCount; index++)
            '$id-pro-${index ~/ 10 + 1}-${index % 10 + 1}',
        ];
        expect(activities, hasLength(activityCount));
        expect(
          activities.map((lesson) => lesson.id),
          orderedEquals(historicalActivityIds),
        );
        expect(
          activities.map((lesson) => lesson.id).toSet(),
          hasLength(activityCount),
        );
        expect(
          activities.map((lesson) => lesson.title).toSet(),
          hasLength(activityCount),
        );
        final practiceChapters = activities
            .map((lesson) => lesson.chapter)
            .toSet();
        expect(practiceChapters, hasLength(program.modules.length));
        expect(
          course.learningLessons.where(
            (lesson) =>
                lesson.requiresPractice && lesson.id.startsWith('$id-pro-'),
          ),
          hasLength(browser?.length ?? program.modules.length),
        );
        expect(
          course.supplementaryLessons,
          hasLength(browser == null ? program.modules.length * 9 : 0),
        );
        final existing = baseCourses.firstWhere((course) => course.id == id);
        final existingIds = [
          ...existing.lessons.map((lesson) => lesson.id),
          ...?discoveryExtensions[id]?.map((lesson) => lesson.id),
        ];
        expect(
          course.lessons.map((lesson) => lesson.id),
          containsAll(existingIds),
        );
        final registeredIds = course.lessons
            .map((lesson) => lesson.id)
            .toList();
        expect(registeredIds.toSet(), hasLength(registeredIds.length));
        final expectedIds = {
          ...historicalActivityIds,
          ...existingIds,
          ...?beginnerLessons[id]?.map((lesson) => lesson.id),
          ...foundationLessonsFor(id).map((lesson) => lesson.id),
          ...?integratedLessonIds[id],
        };
        expect(
          registeredIds.toSet(),
          expectedIds,
          reason: 'Registre historique et ajouts intégrés explicites pour $id',
        );
        expect(registeredIds, hasLength(expectedIds.length));
        for (final module in program.modules) {
          expect(
            module.principle.length,
            greaterThan(100),
            reason: module.title,
          );
          expect(module.example, isNotEmpty, reason: module.title);
          expect(module.assignment, isNotEmpty, reason: module.title);
          expect(module.pitfall, isNotEmpty, reason: module.title);
        }
        for (final chapter in practiceChapters) {
          expect(
            activities.where((lesson) => lesson.chapter == chapter),
            hasLength(10),
          );
        }
        for (final lesson in activities) {
          expect(lesson.hasCode, browserWorkshops.containsKey(id));
          expect(lesson.exercise, isNull);
          expect(lesson.independentPractice, contains(program.project));
          if (browser == null) {
            final moduleIndex =
                int.parse(
                  lesson.id.substring('$id-pro-'.length).split('-').first,
                ) -
                1;
            final authoredQuestions = program.modules[moduleIndex].questions;
            expect(authoredQuestions, isNotEmpty, reason: lesson.id);
            expect(
              lesson.questions,
              hasLength(authoredQuestions.length),
              reason: lesson.id,
            );
            for (var index = 0; index < authoredQuestions.length; index++) {
              final actual = lesson.questions[index];
              final authored = authoredQuestions[index];
              expect(actual.prompt, authored.prompt, reason: lesson.id);
              expect(actual.answers, authored.answers, reason: lesson.id);
              expect(actual.correct, authored.correct, reason: lesson.id);
              expect(
                actual.explanation,
                authored.explanation,
                reason: lesson.id,
              );
            }
          } else {
            expect(lesson.questions, hasLength(3), reason: lesson.id);
            for (final question in lesson.questions) {
              expect(question.answers.toSet(), hasLength(3), reason: lesson.id);
            }
          }
        }
        for (final lesson in course.lessons.where(
          (lesson) => lesson.requiresPractice,
        )) {
          expect(lesson.questions, isNotEmpty, reason: lesson.id);
          for (final question in lesson.questions) {
            expect(question.prompt, isNotEmpty, reason: lesson.id);
            expect(
              question.answers.length,
              greaterThanOrEqualTo(2),
              reason: lesson.id,
            );
            expect(
              question.answers.toSet(),
              hasLength(question.answers.length),
              reason: lesson.id,
            );
            expect(
              question.correct,
              inInclusiveRange(0, question.answers.length - 1),
              reason: lesson.id,
            );
            expect(question.explanation, isNotEmpty, reason: lesson.id);
          }
        }
      },
    );
  }

  test(
    'a practice activity needs saved work and retains it after restart',
    () async {
      final storage = MemoryStorage();
      final controller = LearningController(storage);
      const id = 'git-pro-1-1';
      await expectLater(controller.complete(id), throwsStateError);
      await controller.draft('$id:practice', '  \n  ');
      await expectLater(controller.complete(id), throwsStateError);
      expect(controller.data.xp, 0);
      expect(controller.data.completed, isEmpty);
      await controller.draft(
        '$id:practice',
        'Essai : index distinct du fichier modifié ; diff relevé.',
      );
      storage.failNext = true;
      await expectLater(controller.complete(id), throwsStateError);
      expect(controller.data.completed, isEmpty);
      expect(controller.data.xp, 0);
      await controller.complete(id);
      await controller.complete(id);
      final restarted = LearningController(storage);
      await restarted.load();
      expect(restarted.data.completed, {id});
      expect(restarted.data.xp, 20);
      expect(restarted.data.drafts['$id:practice'], contains('Essai :'));
    },
  );
}
