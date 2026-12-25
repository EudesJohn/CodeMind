import 'package:flutter_test/flutter_test.dart';
import 'package:code_libre/data/catalog.dart';
import 'package:code_libre/data/progress.dart';

import 'fixtures/integrated_lesson_ids.dart';

class MemoryStorage implements ProgressStorage {
  String? value;
  bool failNext = false;
  @override
  Future<String?> read() async => value;
  @override
  Future<void> write(String source) async {
    await Future<void>.value();
    if (failNext) {
      failNext = false;
      throw StateError('disk full');
    }
    value = source;
  }
}

void main() {
  late MemoryStorage storage;
  late LearningController controller;
  var now = DateTime(2026, 12, 4, 10);
  setUp(() {
    storage = MemoryStorage();
    now = DateTime(2026, 12, 4, 10);
    controller = LearningController(storage, clock: () => now);
  });

  test('fresh installation has no invented XP or completions', () async {
    await controller.load();
    expect(controller.data.xp, 0);
    expect(controller.data.completed, isEmpty);
    expect(controller.streak, 0);
    expect(controller.todayCount, 0);
  });
  test('completion persists and awards XP only once', () async {
    await controller.complete('html-title');
    await controller.complete('html-title');
    expect(controller.data.xp, 20);
    expect(controller.todayCount, 1);
    final restarted = LearningController(storage, clock: () => now);
    await restarted.load();
    expect(restarted.data.completed, {'html-title'});
    expect(restarted.data.xp, 20);
    expect(restarted.streak, 1);
  });
  test('wrong answer becomes review, completion removes it', () async {
    await controller.wrong('html-title');
    expect(controller.data.mistakes, {'html-title'});
    await controller.complete('html-title');
    expect(controller.data.mistakes, isEmpty);
  });
  test('simultaneous writes do not lose changes', () async {
    await Future.wait([
      controller.complete('html-title'),
      controller.complete('html-lists'),
      controller.selectAccent(0xFF00B681),
      controller.draft('html-title', '<h1>Draft</h1>'),
      controller.selectCourse('python'),
    ]);
    final restarted = LearningController(storage);
    await restarted.load();
    expect(restarted.data.xp, 40);
    expect(restarted.data.completed.length, 2);
    expect(restarted.data.accent, 0xFF00B681);
    expect(restarted.data.drafts['html-title'], '<h1>Draft</h1>');
    expect(restarted.course.id, 'python');
  });
  test(
    'failed persistence leaves old state intact and queue recovers',
    () async {
      storage.failNext = true;
      await expectLater(controller.complete('html-title'), throwsStateError);
      expect(controller.data.xp, 0);
      expect(controller.data.completed, isEmpty);
      await controller.complete('html-lists');
      expect(controller.data.completed, {'html-lists'});
      expect(controller.data.xp, 20);
    },
  );
  test('unknown lesson cannot earn XP', () async {
    await expectLater(controller.complete('invented-id'), throwsArgumentError);
    expect(controller.data.xp, 0);
  });
  test('daily missions reset without losing total progression', () async {
    await controller.complete('html-title');
    now = DateTime(2026, 12, 5, 1);
    expect(controller.todayCount, 0);
    expect(controller.streak, 1);
    await controller.complete('html-title');
    expect(controller.todayCount, 1);
    expect(controller.data.xp, 20);
    expect(controller.streak, 2);
  });
  test('streak expires after a missed day', () async {
    await controller.complete('html-title');
    now = DateTime(2026, 12, 6);
    expect(controller.streak, 0);
    await controller.complete('html-lists');
    expect(controller.streak, 1);
  });
  test('streak crosses month and year boundaries', () async {
    now = DateTime(2026, 12, 31);
    await controller.complete('html-title');
    now = DateTime(2027, 1, 1);
    await controller.complete('html-lists');
    expect(controller.streak, 2);
  });
  test('projects and card collection survive restart', () async {
    await controller.project('Mon atelier', '<h1>Bonjour</h1>');
    await controller.reveal('semantic');
    final restarted = LearningController(storage);
    await restarted.load();
    expect(restarted.data.projects['Mon atelier'], '<h1>Bonjour</h1>');
    expect(restarted.data.cards, {'semantic'});
    await restarted.removeProject('Mon atelier');
    expect(restarted.data.projects, isEmpty);
  });
  test(
    'corrupt or unsupported save is rejected rather than overwritten',
    () async {
      storage.value = '{broken';
      await expectLater(controller.load(), throwsFormatException);
      expect(storage.value, '{broken');
      storage.value = '{"version":999}';
      await expectLater(controller.load(), throwsFormatException);
      expect(storage.value, '{"version":999}');
    },
  );

  test(
    'catalog keeps distinct identifiers and valid quiz or reading contracts',
    () {
      final lessons = courses.expand((course) => course.lessons).toList();
      final integratedIds = integratedLessonIds.values
          .expand((ids) => ids)
          .toSet();
      expect(integratedIds, hasLength(263));
      expect(
        lessons
            .where((lesson) => integratedIds.contains(lesson.id))
            .map((lesson) => lesson.id),
        unorderedEquals(integratedIds),
      );
      expect(
        lessons.where((lesson) => !integratedIds.contains(lesson.id)),
        hasLength(6548),
      );
      expect(
        lessons.length,
        5833 +
            courseFoundationTopics.values.fold<int>(
              0,
              (count, topics) => count + topics.length,
            ) +
            263,
      );
      expect(lessons.map((lesson) => lesson.id).toSet().length, lessons.length);
      for (final lesson in lessons) {
        if (lesson.reading != null) {
          expect(lesson.questions, isEmpty);
          expect(lesson.reading!.excerpts, isNotEmpty);
          continue;
        }
        expect(lesson.correct, inInclusiveRange(0, lesson.answers.length - 1));
        expect(lesson.body, isNotEmpty);
        expect(lesson.explanation, isNotEmpty);
      }
    },
  );
  for (final lesson in courses.first.lessons.where(
    (lesson) => lesson.hasHtmlPreview,
  )) {
    test('${lesson.id}: starter fails, authored solution passes', () {
      expect(lesson.check(lesson.starter), contains(false));
      expect(lesson.check(lesson.solution), everyElement(isTrue));
    });
  }
  test('HTML correction checks DOM and attributes, not text snippets', () {
    final lesson = lessonsById['html-links']!;
    expect(
      lesson.check('<!-- <a href="/notes">Mes notes</a> -->'),
      everyElement(isFalse),
    );
    expect(lesson.check('<a href="/other">Mes notes</a>'), [true, false]);
    expect(
      lesson.check('<a HREF="/notes">Mes notes</a>'),
      everyElement(isTrue),
    );
    expect(
      lesson.check('<a href="/notes">Autre nom</a>'),
      everyElement(isFalse),
    );
  });
  test('nested elements must have the required parent', () {
    expect(
      lessonsById['html-semantic']!.check('<main></main><h1>Mon journal</h1>'),
      [false],
    );
    expect(
      lessonsById['html-form']!.check(
        '<label for="email">Ton email</label><input id="email" type="email">',
      ),
      everyElement(isFalse),
    );
  });
  test('a labelled email must also be part of the submitted form data', () {
    final lesson = lessonsById['html-form']!;
    final missingName = lesson.solution.replaceFirst('name="email"', '');
    expect(lesson.check(missingName), [true, false]);
    expect(lesson.check(lesson.solution), everyElement(isTrue));
  });
  test('list correction ignores indentation and checks item order', () {
    final lesson = lessonsById['html-lists']!;
    expect(
      lesson.check('<ul><li>Carnet</li><li>Clavier</li></ul>'),
      everyElement(isTrue),
    );
    expect(
      lesson.check('<ul>\n  <li>Carnet</li>\n  <li>Clavier</li>\n</ul>'),
      everyElement(isTrue),
    );
    expect(
      lesson.check('<ul><li>Clavier</li><li>Carnet</li></ul>'),
      everyElement(isFalse),
    );
  });
}
