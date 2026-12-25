import 'package:code_libre/data/catalog.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  for (final id in ['python', 'javascript', 'typescript']) {
    final course = coursesById[id]!;
    final workshops = expandedCurricula[id]!
        .where((lesson) => lesson.challenge != null)
        .toList();
    final chapters = workshops.map((lesson) => lesson.chapter).toSet();
    test(
      '${course.name}: 100 distinct workshops in ten progressive chapters',
      () {
        expect(workshops, hasLength(100));
        expect(chapters, hasLength(10));
        expect(workshops.map((lesson) => lesson.id).toSet(), hasLength(100));
        expect(workshops.map((lesson) => lesson.title).toSet(), hasLength(100));
        expect(
          workshops.map((lesson) => lesson.solution).toSet(),
          hasLength(100),
        );
        for (final chapter in chapters) {
          expect(
            workshops.where((lesson) => lesson.chapter == chapter),
            hasLength(10),
          );
        }
      },
    );
    for (final lesson in workshops) {
      test(
        '${lesson.id}: authored learning material and correction contract',
        () {
          expect(lesson.body.length, greaterThan(240));
          expect(lesson.objectives, hasLength(3));
          expect(lesson.sections.length, greaterThanOrEqualTo(3));
          expect(lesson.independentPractice.length, greaterThan(90));
          expect(lesson.questions, hasLength(3));
          for (final question in lesson.questions) {
            expect(
              question.answers.toSet(),
              hasLength(3),
              reason: question.prompt,
            );
            expect(question.correct, inInclusiveRange(0, 2));
            expect(question.explanation, isNotEmpty);
          }
          expect(lesson.challenge!.examples, hasLength(3));
          expect(lesson.check(''), everyElement(false));
          expect(lesson.check(lesson.starter), contains(false));
          expect(lesson.check(lesson.solution), everyElement(true));
          final comment = id == 'python' ? '#' : '//';
          expect(
            lesson.check(
              lesson.solution
                  .split('\n')
                  .map((line) => '$comment $line')
                  .join('\n'),
            ),
            everyElement(false),
            reason:
                'Une solution dans des commentaires ne valide pas un atelier.',
          );
        },
      );
    }
  }
}
