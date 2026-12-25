import 'dart:convert';
import 'dart:io';

import 'package:code_libre/data/catalog.dart';
import 'package:code_libre/data/progress.dart';
import 'package:flutter_test/flutter_test.dart';

import 'progress_test.dart' show MemoryStorage;

// All 172 topic IDs published before this completion pass. Preserve their
// relative order so saved lessons and drafts keep the same meaning.
const _publishedTopics = <String, String>{
  'python':
      'introduction environment values variables debugging conditions lists lists-loops counting functions',
  'javascript':
      'introduction environment web-files values variables conditions arrays iteration collections function-values functions',
  'typescript':
      'introduction environment javascript-values variables conditions annotations arrays loops functions javascript-objects objects unions',
  'java':
      'introduction environment values variables numeric-conditions conditions arrays-loops methods',
  'csharp':
      'introduction environment values variables conditions lists functions classes',
  'go':
      'introduction environment values variables conditions slices functions errors',
  'ruby':
      'introduction environment values variables conditions loops arrays arrays-blocks hashes methods',
  'kotlin':
      'introduction environment values variables conditions lists-loops functions nullability lambdas-filter',
  'lua':
      'introduction environment values variables conditions sequences tables functions',
  'luau':
      'introduction environment values variables conditions tables iteration functions',
  'c':
      'introduction environment values variables conditions arrays functions functions-pointers',
  'cpp':
      'introduction environment values variables conditions vectors functions references-functions resources',
  'rust':
      'introduction environment values variables conditions arrays loops functions ownership borrowing results',
  'assembly':
      'introduction environment bits-numbers registers memory-text branches loops procedures',
  'verilog':
      'introduction environment bits-vectors signals logic modules conditions clock',
  'solidity':
      'introduction environment javascript-bridge values state functions conditions loops caller',
  'swift':
      'introduction environment values variables conditions arrays functions functions-closures optionals',
  'dart':
      'introduction environment values variables conditions lists functions nullability futures',
  'cobol':
      'introduction environment structure pictures assignment calculations conditions perform paragraphs',
};

// Content-driven additions, not a minimum or a ceiling for future lessons.
const _addedTopics = <String, String>{
  'java': 'compiler-diagnostics array-basics instances',
  'csharp': 'list-basics shared-instance',
  'go': 'unused-diagnostics slice-basics slice-sharing',
  'ruby': 'string-interpolation each-block',
  'kotlin': 'list-basics safe-number',
  'cpp': 'string-values vector-basics block-lifetime',
  'rust': 'mutable-borrow option-values vectors',
  'swift': 'array-basics safe-number structures',
};

Iterable<({String course, FoundationTopic topic})> _additions() sync* {
  for (final entry in _addedTopics.entries) {
    for (final id in entry.value.split(' ')) {
      yield (
        course: entry.key,
        topic: languageFoundationTopics[entry.key]!.singleWhere(
          (topic) => topic.id == id,
        ),
      );
    }
  }
}

void main() {
  test('published language foundations retain their IDs and order', () {
    expect(
      languageFoundationTopics.keys.toSet(),
      _publishedTopics.keys.toSet(),
    );
    for (final entry in _publishedTopics.entries) {
      final published = entry.value.split(' ');
      final current = languageFoundationTopics[entry.key]!;
      final ids = current.map((topic) => topic.id).toList();
      expect(ids.first, 'introduction', reason: entry.key);
      expect(ids.toSet(), hasLength(ids.length), reason: entry.key);
      expect(ids.where(published.contains), orderedEquals(published));
      for (final id in published) {
        expect(lessonsById, contains('${entry.key}-zero-$id'));
      }
    }
  });

  test('new prerequisites precede the first activities that combine them', () {
    for (final (course, prerequisite, use) in [
      ('java', 'variables', 'compiler-diagnostics'),
      ('java', 'array-basics', 'arrays-loops'),
      ('java', 'methods', 'instances'),
      ('csharp', 'list-basics', 'lists'),
      ('csharp', 'classes', 'shared-instance'),
      ('go', 'variables', 'unused-diagnostics'),
      ('go', 'slice-basics', 'slices'),
      ('go', 'slices', 'slice-sharing'),
      ('ruby', 'variables', 'string-interpolation'),
      ('ruby', 'arrays', 'each-block'),
      ('ruby', 'each-block', 'arrays-blocks'),
      ('kotlin', 'list-basics', 'lists-loops'),
      ('kotlin', 'nullability', 'safe-number'),
      ('cpp', 'string-values', 'conditions'),
      ('cpp', 'vector-basics', 'vectors'),
      ('cpp', 'block-lifetime', 'resources'),
      ('rust', 'borrowing', 'mutable-borrow'),
      ('rust', 'option-values', 'vectors'),
      ('rust', 'vectors', 'results'),
      ('swift', 'array-basics', 'arrays'),
      ('swift', 'optionals', 'safe-number'),
      ('swift', 'variables', 'structures'),
    ]) {
      final ids = languageFoundationTopics[course]!
          .map((topic) => topic.id)
          .toList();
      expect(ids, containsAll([prerequisite, use]), reason: course);
      expect(
        ids.indexOf(prerequisite),
        lessThan(ids.indexOf(use)),
        reason: '$course: $prerequisite before $use',
      );
    }
  });

  test('added steps retain complete practice without runtime grading', () {
    for (final entry in _additions()) {
      final topic = entry.topic;
      final id = '${entry.course}-zero-${topic.id}';
      expect(topic.explanation.trim(), isNotEmpty, reason: id);
      expect(topic.example.trim(), isNotEmpty, reason: id);
      expect(topic.walkthrough.trim(), isNotEmpty, reason: id);
      expect(topic.task.trim(), isNotEmpty, reason: id);
      expect(topic.question.trim(), isNotEmpty, reason: id);
      expect(topic.answers.toSet(), hasLength(3), reason: id);
      expect(topic.correct, inInclusiveRange(0, 2), reason: id);
      expect(topic.feedback.trim(), isNotEmpty, reason: id);
      expect(topic.language, isNotEmpty, reason: id);
      expect(topic.checks, isEmpty, reason: id);
      final lesson = lessonsById[id]!;
      expect(lesson.example, topic.example, reason: id);
      expect(lesson.codeLanguage, topic.language, reason: id);
      expect(lesson.challenge, isNull, reason: id);
    }
  });

  test('added anchors resolve to local bodies or explicit URLs', () {
    final manifests = <String, Map<String, dynamic>>{};
    final parts = <String, Map<String, dynamic>>{};
    for (final entry in _additions()) {
      expect(entry.topic.documentTopics, isNotEmpty, reason: entry.topic.id);
      for (final anchor in entry.topic.documentTopics) {
        if (anchor.startsWith('https://')) {
          final uri = Uri.parse(anchor);
          expect(uri.host, isIn(['docs.oracle.com', 'eel.is']));
          expect(uri.path, isNot('/'));
          continue;
        }
        final match = RegExp(r'^(.+)-[0-9a-f]{20}$').firstMatch(anchor);
        expect(match, isNotNull, reason: 'Exact locator required: $anchor');
        final manual = match!.group(1)!;
        final manifest = manifests.putIfAbsent(
          manual,
          () =>
              jsonDecode(File('assets/manuals/$manual.json').readAsStringSync())
                  as Map<String, dynamic>,
        );
        final section = (manifest['sections'] as List).singleWhere(
          (section) => section['id'] == anchor,
        );
        final path = section['part'] as String;
        final part = parts.putIfAbsent(
          path,
          () =>
              jsonDecode(File(path).readAsStringSync()) as Map<String, dynamic>,
        );
        expect(part['manualId'], manual);
        final body = (part['sections'] as List).singleWhere(
          (section) => section['id'] == anchor,
        );
        expect(
          (body['blocks'] as List).any(
            (block) =>
                block['kind'] != 'heading' &&
                (block['text'] as String).trim().isNotEmpty,
          ),
          isTrue,
          reason: 'A title alone is not a source body: $anchor',
        );
      }
    }
  });

  test('old saves resume new steps and retain drafts and XP', () async {
    for (final entry in _addedTopics.entries) {
      final published = _publishedTopics[entry.key]!.split(' ');
      final completed = published.map((id) => '${entry.key}-zero-$id').toSet();
      final drafts = {
        for (final id in completed) id: 'Brouillon conservé — $id\n  essai = 3',
      };
      final storage = MemoryStorage()
        ..value = jsonEncode({
          'version': 1,
          'course': entry.key,
          'xp': 137,
          'completed': completed.toList(),
          'drafts': drafts,
        });
      final controller = LearningController(storage);
      addTearDown(controller.dispose);
      await controller.load();
      final next = controller.nextLessonAfter(completed.last);
      expect(
        next?.lesson.id,
        '${entry.key}-zero-${entry.value.split(' ').first}',
      );
      expect(controller.data.completed, completed, reason: entry.key);
      expect(controller.data.drafts, drafts, reason: entry.key);
      expect(controller.data.xp, 137, reason: entry.key);

      // A normal save must keep the old payload too, not merely decode it.
      await controller.selectCourse(entry.key);
      final reloaded = ProgressData.decode(storage.value);
      expect(reloaded.completed, completed, reason: entry.key);
      expect(reloaded.drafts, drafts, reason: entry.key);
      expect(reloaded.xp, 137, reason: entry.key);
    }
  });
}
