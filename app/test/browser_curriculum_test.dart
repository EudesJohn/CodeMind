import 'package:code_libre/data/catalog.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  for (final id in ['html', 'css', 'react']) {
    test(
      '$id contains one hundred distinct code workshops with failing starters',
      () {
        final workshops = coursesById[id]!.lessons
            .where((lesson) => lesson.browserExercise != null)
            .toList();
        expect(workshops, hasLength(100));
        expect(workshops.map((l) => l.title).toSet(), hasLength(100));
        expect(workshops.map((l) => l.solution).toSet(), hasLength(100));
        for (final lesson in workshops) {
          expect(lesson.hasCode, isTrue, reason: lesson.id);
          expect(lesson.check(''), contains(false), reason: lesson.id);
          expect(
            lesson.check(lesson.starter),
            contains(false),
            reason: lesson.id,
          );
          expect(
            lesson.check(lesson.solution),
            everyElement(true),
            reason: lesson.id,
          );
          final commented = id == 'html'
              ? '<!-- ${lesson.solution} -->'
              : id == 'css'
              ? '/* ${lesson.solution} */'
              : lesson.solution
                    .split('\n')
                    .map((line) => '// $line')
                    .join('\n');
          expect(lesson.check(commented), contains(false), reason: lesson.id);
          expect(lesson.independentPractice, isNotEmpty);
          expect(lesson.browserExercise!.expected, isNotNull);
          expect(lesson.questions, hasLength(3));
          for (final question in lesson.questions) {
            expect(question.answers.toSet(), hasLength(3), reason: lesson.id);
          }
        }
      },
    );
  }

  test('CSS comment stripping preserves quoted comment characters', () {
    const challenge = CodeChallenge(
      language: 'CSS',
      starter: '',
      hint: '',
      review: '',
      checks: [CodeCheck('texte', r'content:\s*"/\* texte \*/"')],
    );
    expect(challenge.check('p { content: "/* texte */"; }'), [true]);
    expect(challenge.check('/* p { content: "texte"; } */'), [false]);
  });
}
