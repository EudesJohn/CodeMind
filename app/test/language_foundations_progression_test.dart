import 'dart:convert';
import 'dart:io';

import 'package:code_libre/data/catalog.dart';
import 'package:code_libre/data/progress.dart';
import 'package:flutter_test/flutter_test.dart';

// Historical fixtures come from the 193-topic baseline and the earlier real
// catalog export, not a snapshot generated from the new implementation.
Map<String, dynamic> _proof(String name) =>
    jsonDecode(
          File(
            '../evidence/progression-0.10/languages/$name',
          ).readAsStringSync(),
        )
        as Map<String, dynamic>;

const _added = <String, String>{
  'python':
      'dictionaries input-conversion handled-exceptions text-files local-modules regression-assertions',
  'javascript':
      'keyed-maps handled-exceptions regression-checks async-results browser-modules',
  'typescript': 'unknown-validation discriminated-results generic-first',
  'java': 'encapsulation growable-lists handled-exceptions text-files',
  'csharp': 'dictionaries handled-exceptions text-files',
  'go': 'structures maps text-files unit-tests',
  'ruby': 'instances handled-exceptions text-files',
  'kotlin': 'data-classes when-values handled-exceptions',
  'lua': 'numeric-for keyed-tables protected-errors module-checks text-files',
  'luau': 'optional-dictionary protected-checks',
  'c':
      'bounded-strings structures owned-allocation file-status separate-compilation',
  'cpp': 'structures handled-exceptions',
  'rust': 'structures file-propagation unit-tests',
  'assembly': 'preserve-register',
  'verilog': 'separate-testbench',
  'solidity': 'mapping-presence transaction-events',
  'swift': 'enumerations dictionaries handled-errors',
  'dart': 'instances maps future-errors',
  'cobol': 'group-record size-error-path',
};

class _Storage implements ProgressStorage {
  _Storage(this.value);
  String value;
  var writes = 0;

  @override
  Future<String?> read() async => value;

  @override
  Future<void> write(String next) async {
    writes++;
    value = next;
  }
}

void main() {
  final baseline = _proof('baseline.json').map(
    (course, topics) =>
        MapEntry(course, (topics as Map).keys.cast<String>().toList()),
  );

  test('193 published addresses, examples and draft defaults survive', () {
    final oldExport =
        _proof('previous-export-languages.json')['courses'] as Map;
    expect(languageFoundationTopics.keys, orderedEquals(baseline.keys));
    for (final entry in baseline.entries) {
      final topics = languageFoundationTopics[entry.key]!;
      final ids = topics.map((topic) => topic.id).toList();
      expect(ids.toSet(), hasLength(ids.length), reason: entry.key);
      expect(ids.where(entry.value.contains), orderedEquals(entry.value));
      final expected = {
        for (final old in oldExport[entry.key] as List)
          old['id']: [
            old['title'],
            old['language'],
            old['example'],
            old['starter'],
          ],
      };
      final actual = {
        for (final topic in topics.where(
          (topic) => entry.value.contains(topic.id),
        ))
          '${entry.key}-zero-${topic.id}': [
            topic.title,
            topic.language,
            topic.example,
            topic.starter,
          ],
      };
      expect(actual, expected, reason: 'Historical content: ${entry.key}');
      expect(expected.keys.every(lessonsById.containsKey), isTrue);
    }
  });

  test('new combined activities follow their local prerequisites', () {
    for (final (course, chain) in [
      (
        'python',
        'functions input-conversion handled-exceptions text-files local-modules regression-assertions',
      ),
      (
        'javascript',
        'functions handled-exceptions regression-checks async-results browser-modules',
      ),
      (
        'typescript',
        'unions unknown-validation discriminated-results generic-first',
      ),
      (
        'java',
        'instances encapsulation growable-lists handled-exceptions text-files',
      ),
      ('csharp', 'shared-instance dictionaries handled-exceptions text-files'),
      ('go', 'errors structures maps text-files unit-tests'),
      ('ruby', 'methods instances handled-exceptions text-files'),
      ('kotlin', 'safe-number data-classes when-values handled-exceptions'),
      (
        'lua',
        'functions numeric-for keyed-tables protected-errors module-checks text-files',
      ),
      ('luau', 'functions optional-dictionary protected-checks'),
      (
        'c',
        'functions-pointers bounded-strings structures owned-allocation file-status separate-compilation',
      ),
      ('cpp', 'resources structures handled-exceptions'),
      ('rust', 'results structures file-propagation unit-tests'),
      ('assembly', 'procedures preserve-register'),
      ('verilog', 'clock separate-testbench'),
      ('solidity', 'caller mapping-presence transaction-events'),
      ('swift', 'structures enumerations dictionaries handled-errors'),
      ('dart', 'futures instances maps future-errors'),
      ('cobol', 'paragraphs group-record size-error-path'),
    ]) {
      final ids = languageFoundationTopics[course]!
          .map((topic) => topic.id)
          .toList();
      final required = chain.split(' ');
      final positions = required.map(ids.indexOf).toList();
      expect(
        positions.every((position) => position >= 0),
        isTrue,
        reason: course,
      );
      expect(
        positions
            .skip(1)
            .indexed
            .every((entry) => entry.$2 > positions[entry.$1]),
        isTrue,
        reason: '$course: $chain',
      );
    }
    final firstPython = languageFoundationTopics['python']!.takeWhile(
      (topic) => topic.id != 'functions',
    );
    expect(firstPython.any((topic) => topic.example.contains('def ')), isFalse);
  });

  test('new lessons publish their pedagogy without invented execution', () {
    for (final entry in _added.entries) {
      for (final id in entry.value.split(' ')) {
        final topic = languageFoundationTopics[entry.key]!.singleWhere(
          (topic) => topic.id == id,
        );
        final address = '${entry.key}-zero-$id';
        final lesson = lessonsById[address]!;
        expect(
          [
            topic.explanation,
            topic.example,
            topic.walkthrough,
            topic.task,
            topic.question,
            topic.feedback,
            topic.language,
          ].every((text) => text.trim().isNotEmpty),
          isTrue,
          reason: address,
        );
        expect(topic.answers.toSet(), hasLength(3), reason: address);
        expect(topic.correct, inInclusiveRange(0, 2));
        expect(
          [lesson.body, lesson.example, lesson.task, lesson.question],
          [topic.explanation, topic.example, topic.task, topic.question],
          reason: address,
        );
        expect(
          lesson.sections.map((section) => section.text),
          contains(topic.walkthrough),
        );
        expect(lesson.documentTopics, topic.documentTopics);
        expect(topic.checks, isEmpty);
        expect(
          lesson.challenge,
          isNull,
          reason: 'No simulated runtime: $address',
        );
      }
    }
  });

  test('new references have exact bodies or witnessed external URLs', () {
    final manifests = <String, Map<String, dynamic>>{};
    final parts = <String, Map<String, dynamic>>{};
    final web = _proof('web-sources.json')['pages'] as List;
    final witnessed = {
      for (final page in web.where((page) => page['result'] == 'readable'))
        for (final entry in (page['fragmentExists'] as Map).entries)
          if (entry.value == true) entry.key as String,
    };
    final bodyTexts = <String, String>{};
    for (final entry in _added.entries) {
      for (final id in entry.value.split(' ')) {
        final topic = languageFoundationTopics[entry.key]!.singleWhere(
          (topic) => topic.id == id,
        );
        expect(topic.documentTopics, isNotEmpty, reason: '${entry.key}/$id');
        for (final reference in topic.documentTopics) {
          if (reference.startsWith('https://')) {
            expect(witnessed, contains(reference), reason: reference);
            continue;
          }
          final match = RegExp(
            r'^(.+)-[0-9a-f]{20}(?:-\d+)?$',
          ).firstMatch(reference);
          expect(
            match,
            isNotNull,
            reason: 'A title is not a locator: $reference',
          );
          final manual = match!.group(1)!;
          final manifest = manifests.putIfAbsent(
            manual,
            () =>
                jsonDecode(
                      File('assets/manuals/$manual.json').readAsStringSync(),
                    )
                    as Map<String, dynamic>,
          );
          final section = (manifest['sections'] as List).singleWhere(
            (section) => section['id'] == reference,
          );
          final path = section['part'] as String;
          final part = parts.putIfAbsent(
            path,
            () =>
                jsonDecode(File(path).readAsStringSync())
                    as Map<String, dynamic>,
          );
          expect(part['manualId'], manual);
          final body = (part['sections'] as List).singleWhere(
            (section) => section['id'] == reference,
          );
          final texts = (body['blocks'] as List)
              .where((block) => block['kind'] != 'heading')
              .map((block) => block['text'] as String)
              .where((text) => text.trim().isNotEmpty);
          expect(
            texts,
            isNotEmpty,
            reason: 'Supporting prose/code required: $reference',
          );
          bodyTexts[reference] = texts.join('\n');
          expect(Uri.parse(section['url'] as String).scheme, 'https');
        }
      }
    }
    // A few discriminating source contracts, independent from the course wording.
    for (final (reference, markers) in [
      ('python-manual-3e8ef1fd3c0c5fd9bba9', ['int(input(', 'ValueError']),
      (
        'typescript-handbook-2f99a3883fe1168a04f3',
        ['firstElement<Type>', 'Type | undefined'],
      ),
      ('kotlin-manual-1a271a46a83244730d2a', ['shallow copy', 'MutableList']),
      (
        'lua-manual-7cc9f401dfbee292fb6d-273',
        ['pcall', 'false', 'error object'],
      ),
      ('gnu-c-4c64af4481eb9e5f6172', ['copies array fields', 'contents']),
      ('rust-book-c9eb74a2b60d5390a354', ['File::open', '?', 'Err']),
      (
        'iverilog-manual-6a1d41e2072d7a60f78e',
        ['counter_tb.v counter.v', '-s main'],
      ),
      (
        'solidity-manual-a399b9d385705e81494b',
        ["transaction’s log", 'not accessible from within contracts'],
      ),
      (
        'dart-language-d2c174038fdb19f93aa2',
        ['await fetchUserOrder()', 'catch (err)'],
      ),
    ]) {
      expect(
        markers.every((marker) => bodyTexts[reference]!.contains(marker)),
        isTrue,
        reason: reference,
      );
    }
  });

  test(
    'version 1 saves retain drafts and XP through discovery and write',
    () async {
      for (final entry in baseline.entries) {
        final completed = entry.value
            .map((id) => '${entry.key}-zero-$id')
            .toList();
        final drafts = {
          for (final id in completed)
            id: 'Essai conservé : Québec, 東京, 🧭\n  code = 3',
        };
        final storage = _Storage(
          jsonEncode({
            'version': 1,
            'course': entry.key,
            'xp': 137,
            'completed': completed,
            'drafts': drafts,
            'projects': {
              'ancien-carnet': 'Production personnelle\nÀ reprendre',
            },
          }),
        );
        final controller = LearningController(storage);
        addTearDown(controller.dispose);
        await controller.load();
        expect(storage.writes, 0);
        expect(
          controller.nextLessonAfter(completed.last)?.lesson.id,
          '${entry.key}-zero-${_added[entry.key]!.split(' ').first}',
        );
        expect(controller.data.completed, unorderedEquals(completed));
        expect(controller.data.drafts, drafts);
        expect(controller.data.xp, 137);
        await controller.selectCourse(entry.key);
        final restored = ProgressData.decode(storage.value);
        expect(storage.writes, 1);
        expect(restored.completed, unorderedEquals(completed));
        expect(restored.drafts, drafts);
        expect(
          restored.projects['ancien-carnet'],
          'Production personnelle\nÀ reprendre',
        );
        expect(restored.xp, 137);
        // A still-unfinished old lesson must remain ahead of the newly added work.
        controller.data.completed.remove(completed.last);
        expect(
          controller.nextLessonAfter(completed.last)?.lesson.id,
          completed.last,
        );
      }
    },
  );
}
