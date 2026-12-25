import 'dart:convert';

import 'package:code_libre/data/manuals.dart';
import 'package:flutter_test/flutter_test.dart';

Map<String, Object?> fixture(String snapshot) => {
  'schemaVersion': 1,
  'id': 'guide',
  'title': 'Guide',
  'url': 'https://example.org/guide/',
  'license': 'MIT',
  'licenseUrl': 'https://example.org/license',
  'licenseText': 'Notice originale',
  'snapshot': snapshot,
  'pages': 1,
  'sections': [
    {
      'id': 'values',
      'title': 'Valeurs',
      'stage': 'Bases',
      'url': 'https://example.org/guide/values',
      'blocks': [
        {'kind': 'text', 'text': 'Un passage original inchangé.'},
      ],
    },
    {
      'id': 'loops',
      'title': 'Boucles',
      'stage': 'Bases',
      'url': 'https://example.org/guide/loops',
      'blocks': [
        {'kind': 'text', 'text': 'Un passage nouvellement acquis.'},
      ],
    },
  ],
};

void main() {
  test(
    'an unchanged passage keeps its reading after an append-only import',
    () {
      final before = ManualDocument.decode(jsonEncode(fixture('a' * 64)));
      final updated = fixture('b' * 64)
        ..['readingSnapshots'] = {'values': 'a' * 64};
      final after = ManualDocument.decode(jsonEncode(updated));
      final read = {before.readKey(before.sections.first)};
      expect(after.readKey(after.sections.first), read.single);
      expect(after.nextUnread(read)?.id, 'loops');
      expect(after.readKey(after.sections.last), 'manual:${'b' * 16}:loops');
    },
  );

  test('a changed passage still belongs to its new source revision', () {
    final before = ManualDocument.decode(jsonEncode(fixture('a' * 64)));
    final after = ManualDocument.decode(jsonEncode(fixture('b' * 64)));
    expect(
      after.nextUnread({before.readKey(before.sections.first)})?.id,
      'values',
    );
  });

  test('invalid or foreign retained reading identities are rejected', () {
    for (final history in [
      ['values'],
      {'missing': 'a' * 64},
      {'values': 'short'},
      {'values': 123},
    ]) {
      final data = fixture('b' * 64)..['readingSnapshots'] = history;
      expect(
        () => ManualDocument.decode(jsonEncode(data)),
        throwsFormatException,
      );
    }
  });
}
