import 'package:code_libre/data/catalog.dart';
import 'package:flutter_test/flutter_test.dart';
import 'fixtures/integrated_lesson_ids.dart';

void main() {
  final python = coursesById['python']!;
  final practical = expandedCurricula['python']!.where(
    (lesson) => lesson.challenge != null,
  );

  test(
    'Python preserves existing lesson identifiers in its expanded curriculum',
    () {
      final expectedIds = {
        ...foundationLessonsFor('python').map((lesson) => lesson.id),
        ...beginnerLessons['python']!.map((lesson) => lesson.id),
        ...expandedCurricula['python']!.map((lesson) => lesson.id),
        ...?integratedLessonIds['python'],
      };
      expect(python.lessons.map((lesson) => lesson.id).toSet(), expectedIds);
      expect(python.lessons, hasLength(expectedIds.length));
      expect(
        python.lessons.map((lesson) => lesson.id),
        containsAll(['py-variable', 'py-condition', 'py-loop']),
      );
      expect(practical, hasLength(100));
      expect(python.format, 'Fiches, quiz et ateliers de code guidés');
      expect(coursesById['html']!.format, contains('HTML'));
    },
  );

  for (final lesson in practical) {
    test(
      '${lesson.id}: workshop has a failing model and a checked solution',
      () {
        final challenge = lesson.challenge!;
        expect(lesson.hasCode, isTrue);
        expect(lesson.hasHtmlPreview, isFalse);
        expect(lesson.starter, challenge.starter);
        expect(lesson.starter, isNotEmpty);
        expect(lesson.task, isNotEmpty);
        expect(lesson.body.length, greaterThan(100));
        expect(lesson.example, isNotEmpty);
        expect(challenge.hint, isNotEmpty);
        expect(challenge.checks.length, greaterThanOrEqualTo(2));
        expect(challenge.examples, hasLength(3));
        expect(lesson.checkLabels, hasLength(challenge.checks.length));
        expect(lesson.check(''), everyElement(isFalse));
        expect(lesson.check(lesson.starter), contains(false));
        expect(lesson.check(lesson.solution), everyElement(isTrue));
        expect(
          lesson.check(lesson.solution.replaceAll('\n', '\r\n')),
          everyElement(isTrue),
        );
        expect(
          lesson.check(
            lesson.solution.split('\n').map((line) => '# $line').join('\n'),
          ),
          everyElement(isFalse),
        );
        expect(
          lesson.check("'''\n${lesson.solution}\n'''"),
          everyElement(isFalse),
        );
      },
    );
  }

  test('guided checks distinguish the requested operations', () {
    final lesson = lessonsById['py-function']!;
    expect(lesson.check('def double(n):\n    return n + 2'), [true, false]);
    expect(lesson.check('def triple(n):\n    return n * 2'), [false, false]);
    expect(lesson.check('def double(n):\n    # return n * 2\n    return 0'), [
      true,
      false,
    ]);
    expect(
      lesson.check('def double(n):\n    return n * 2  # conserver le double'),
      everyElement(isTrue),
    );
  });

  test(
    'strings containing comment markers stay available to guided checks',
    () {
      const challenge = CodeChallenge(
        language: 'Python',
        starter: '',
        hint: '',
        review: '',
        checks: [CodeCheck('Mot-dièse', r'^mot = "#code"[ \t]*$')],
        examples: [
          CodeExample('normal', 'ok'),
          CodeExample('limite', 'ok'),
          CodeExample('invalide', 'erreur'),
        ],
      );
      expect(challenge.check('mot = "#code" # un commentaire'), [true]);
      expect(challenge.check("'''\nmot = \"#code\"\n'''"), [false]);
      expect(challenge.check('mot = "autre"'), [false]);
    },
  );
}
