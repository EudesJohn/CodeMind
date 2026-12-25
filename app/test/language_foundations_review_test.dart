import 'dart:convert';
import 'dart:io';

import 'package:code_libre/data/catalog.dart';
import 'package:code_libre/data/progress.dart';
import 'package:flutter_test/flutter_test.dart';

import 'progress_test.dart' show MemoryStorage;

// These IDs existed before the 0.9 review. New steps may be inserted between
// them, but removing or renaming one would orphan saved progress and drafts.
const _previousTopics = <String, String>{
  'python':
      'introduction environment values variables conditions lists-loops functions',
  'javascript':
      'introduction environment web-files values variables conditions collections functions',
  'typescript':
      'introduction environment javascript-values variables conditions annotations functions objects unions',
  'java':
      'introduction environment values variables conditions arrays-loops methods',
  'csharp':
      'introduction environment values variables conditions lists functions classes',
  'go':
      'introduction environment values variables conditions slices functions errors',
  'ruby':
      'introduction environment values variables conditions arrays-blocks hashes methods',
  'kotlin':
      'introduction environment values variables conditions lists-loops functions nullability lambdas-filter',
  'lua':
      'introduction environment values variables conditions tables functions',
  'luau':
      'introduction environment values variables conditions tables iteration functions',
  'c':
      'introduction environment values variables conditions arrays functions-pointers',
  'cpp':
      'introduction environment values variables conditions vectors references-functions resources',
  'rust':
      'introduction environment values variables conditions functions ownership borrowing results',
  'assembly':
      'introduction environment bits-numbers registers memory-text branches loops',
  'verilog':
      'introduction environment bits-vectors signals logic modules clock',
  'solidity':
      'introduction environment javascript-bridge values state functions conditions caller',
  'swift':
      'introduction environment values variables conditions arrays functions-closures optionals',
  'dart':
      'introduction environment values variables conditions lists functions nullability futures',
  'cobol':
      'introduction environment structure pictures assignment calculations conditions perform',
};

// The first 0.9 pass also introduced these IDs. Follow-up reviews must preserve
// their saved progress just like that of the older lessons above.
const _firstReviewAdditions = <String, String>{
  'python': 'debugging lists counting',
  'javascript': 'arrays iteration function-values',
  'typescript': 'arrays loops javascript-objects',
  'java': 'numeric-conditions',
  'ruby': 'arrays',
  'lua': 'sequences',
  'c': 'functions',
  'cpp': 'functions',
  'rust': 'arrays loops',
  'verilog': 'conditions',
  'swift': 'functions',
};

FoundationTopic _topic(String course, String id) =>
    languageFoundationTopics[course]!.singleWhere((topic) => topic.id == id);

void _before(String course, String prerequisite, String use) {
  final ids = languageFoundationTopics[course]!
      .map((topic) => topic.id)
      .toList();
  expect(ids, contains(prerequisite), reason: course);
  expect(ids, contains(use), reason: course);
  expect(
    ids.indexOf(prerequisite),
    lessThan(ids.indexOf(use)),
    reason: '$course needs $prerequisite before $use',
  );
}

void main() {
  test('all reviewed languages retain their previous saved lesson IDs', () {
    expect(languageFoundationTopics.keys.toSet(), _previousTopics.keys.toSet());
    for (final entry in _previousTopics.entries) {
      final previous = entry.value.split(' ');
      final current = languageFoundationTopics[entry.key]!
          .map((topic) => topic.id)
          .toList();
      expect(current.first, 'introduction', reason: entry.key);
      expect(current.toSet().length, current.length, reason: entry.key);
      expect(
        current.where(previous.contains),
        orderedEquals(previous),
        reason: entry.key,
      );
      final retained = [
        ...previous,
        ...?_firstReviewAdditions[entry.key]?.split(' '),
      ];
      for (final id in retained) {
        expect(current, contains(id), reason: entry.key);
        expect(lessonsById, contains('${entry.key}-zero-$id'));
      }
    }
  });

  test(
    'every language explains how to learn and where to run its examples',
    () {
      for (final entry in languageFoundationTopics.entries) {
        final introduction = entry.value.first;
        final guide = '${introduction.explanation} ${introduction.walkthrough}';
        expect(guide, contains('prédis'), reason: entry.key);
        expect(guide.toLowerCase(), contains('quiz'), reason: entry.key);
        _before(entry.key, 'introduction', 'environment');
        expect(_topic(entry.key, 'environment').example, isNotEmpty);
      }
    },
  );

  test('Python teaches useful programs before asking for a function', () {
    final topics = languageFoundationTopics['python']!;
    final firstDefinition = topics.indexWhere(
      (topic) => RegExp(r'^def\s', multiLine: true).hasMatch(topic.example),
    );
    expect(topics[firstDefinition].id, 'functions');
    for (final topic in topics.take(firstDefinition)) {
      expect(topic.starter, isNot(contains('def ')), reason: topic.id);
      expect(topic.task, isNot(contains('fonction')), reason: topic.id);
    }
    _before('python', 'variables', 'debugging');
    _before('python', 'lists', 'lists-loops');
    _before('python', 'lists-loops', 'counting');
    _before('python', 'counting', 'functions');
    expect(_topic('python', 'counting').example, contains('range(1, 4)'));
  });

  test('collection and function prerequisites precede their combined uses', () {
    for (final (course, prerequisite, use) in [
      ('javascript', 'arrays', 'iteration'),
      ('javascript', 'iteration', 'collections'),
      ('javascript', 'function-values', 'functions'),
      ('typescript', 'annotations', 'arrays'),
      ('typescript', 'arrays', 'loops'),
      ('typescript', 'loops', 'functions'),
      ('typescript', 'javascript-objects', 'objects'),
      ('java', 'numeric-conditions', 'conditions'),
      ('ruby', 'conditions', 'loops'),
      ('ruby', 'loops', 'arrays-blocks'),
      ('ruby', 'arrays', 'arrays-blocks'),
      ('lua', 'sequences', 'tables'),
      ('c', 'functions', 'functions-pointers'),
      ('cpp', 'functions', 'references-functions'),
      ('rust', 'arrays', 'loops'),
      ('rust', 'loops', 'ownership'),
      ('assembly', 'loops', 'procedures'),
      ('verilog', 'conditions', 'clock'),
      ('solidity', 'functions', 'loops'),
      ('solidity', 'conditions', 'loops'),
      ('solidity', 'loops', 'caller'),
      ('swift', 'functions', 'functions-closures'),
      ('cobol', 'calculations', 'paragraphs'),
      ('cobol', 'perform', 'paragraphs'),
    ]) {
      _before(course, prerequisite, use);
    }
    for (final course in ['c', 'cpp']) {
      final example = _topic(course, 'functions').example;
      expect(example, contains('return nombre;'));
      expect(example, isNot(contains('&stock')));
      expect(example, isNot(contains('int&')));
    }
    expect(_topic('swift', 'functions').example, isNot(contains('.map')));
  });

  test(
    'tool guidance distinguishes current results from old or local state',
    () {
      final typescript = _topic('typescript', 'environment');
      expect(typescript.example, contains('--noEmitOnError'));
      expect(typescript.walkthrough, contains('ancien bonjour.js'));
      expect(
        typescript.walkthrough,
        contains('vérification complète des types'),
      );
      final javascript = _topic('javascript', 'environment');
      expect(javascript.walkthrough, contains('relance le bloc entier'));
      expect(javascript.walkthrough, contains('ne supprime pas ses variables'));
      final solidity = _topic('solidity', 'environment');
      expect(solidity.walkthrough, contains('nouvelle instance'));
      expect(solidity.walkthrough, contains('ne modifie pas une instance'));
    },
  );

  test('stable manual section anchors added in this review exist locally', () {
    final verifiedManuals = <String, Set<String>>{};
    for (final topics in languageFoundationTopics.values) {
      for (final topic in topics) {
        for (final anchor in topic.documentTopics) {
          final match = RegExp(
            r'^(.+)-[0-9a-f]{20}(?:-\d+)?$',
          ).firstMatch(anchor);
          if (match == null) continue;
          final manual = match.group(1)!;
          final sections = verifiedManuals.putIfAbsent(manual, () {
            final document =
                jsonDecode(
                      File('assets/manuals/$manual.json').readAsStringSync(),
                    )
                    as Map<String, dynamic>;
            return (document['sections'] as List)
                .map((section) => section['id'] as String)
                .toSet();
          });
          expect(sections, contains(anchor), reason: topic.id);
        }
      }
    }
    expect(verifiedManuals, isNotEmpty);
  });

  test('Python, JavaScript and TypeScript use exact documentary locators', () {
    final references = <String>{};
    for (final manual in [
      'python-manual',
      'mdn-js-guide',
      'typescript-handbook',
    ]) {
      final document =
          jsonDecode(File('assets/manuals/$manual.json').readAsStringSync())
              as Map<String, dynamic>;
      references.addAll(
        (document['sections'] as List).map(
          (section) => section['id'] as String,
        ),
      );
    }
    final supplied =
        jsonDecode(
              File(
                'assets/documentary/course_documents.json',
              ).readAsStringSync(),
            )
            as Map<String, dynamic>;
    for (final document in supplied['documents'] as List) {
      final id = document['id'] as String;
      for (final chapter in document['chapters'] as List) {
        references.add('$id/${chapter['id']}');
      }
      for (var page = 1; page <= (document['pages'] as int); page++) {
        references.add('$id-p${page.toString().padLeft(4, '0')}');
      }
    }
    final consultations =
        jsonDecode(
              File(
                '../evidence/course-completion-0.12/relay/source-consultations.json',
              ).readAsStringSync(),
            )
            as Map<String, dynamic>;
    for (final page in consultations['pages'] as List) {
      expect(page['result'], 'readable');
      for (final entry in (page['fragmentExists'] as Map).entries) {
        expect(entry.value, isTrue, reason: entry.key as String);
        references.add(entry.key as String);
      }
    }
    for (final course in ['python', 'javascript', 'typescript']) {
      for (final topic in languageFoundationTopics[course]!) {
        expect(topic.documentTopics, isNotEmpty, reason: topic.id);
        for (final reference in topic.documentTopics) {
          expect(
            references,
            contains(reference),
            reason: '$course/${topic.id}: $reference',
          );
        }
      }
    }
  });

  test('added quizzes have complete feedback and documentary metadata', () {
    for (final entry in languageFoundationTopics.entries) {
      final previous = _previousTopics[entry.key]!.split(' ');
      for (final topic in entry.value.where(
        (topic) => !previous.contains(topic.id),
      )) {
        expect(topic.example.trim(), isNotEmpty, reason: topic.id);
        expect(topic.walkthrough.trim(), isNotEmpty, reason: topic.id);
        expect(topic.task.trim(), isNotEmpty, reason: topic.id);
        expect(topic.answers.toSet(), hasLength(3), reason: topic.id);
        expect(topic.correct, inInclusiveRange(0, 2), reason: topic.id);
        expect(topic.feedback.trim(), isNotEmpty, reason: topic.id);
        expect(topic.documentTopics, isNotEmpty, reason: topic.id);
        expect(topic.checks, isEmpty, reason: 'No pretend runtime grading');
        final lesson = lessonsById['${entry.key}-zero-${topic.id}']!;
        expect(lesson.codeLanguage, topic.language);
      }
    }
  });

  test('old Python progress exposes new steps and retains its draft', () async {
    const draft = 'objets = ["clé", "carte"]\nprint(objets)';
    final completed = _previousTopics['python']!
        .split(' ')
        .map((id) => 'python-zero-$id')
        .toList();
    final storage = MemoryStorage()
      ..value = jsonEncode({
        'version': 1,
        'course': 'python',
        'xp': 20,
        'completed': completed,
        'drafts': {'python-zero-lists-loops': draft},
      });
    final controller = LearningController(storage);
    await controller.load();
    expect(controller.data.completed, containsAll(completed));
    expect(controller.data.drafts['python-zero-lists-loops'], draft);
    expect(controller.data.xp, 20);
    expect(
      controller.nextLessonAfter('python-zero-functions')?.lesson.id,
      'python-zero-debugging',
    );
  });
}
