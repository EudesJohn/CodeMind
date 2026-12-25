import 'dart:convert';
import 'dart:io';
import 'package:crypto/crypto.dart';
import 'package:code_libre/data/catalog.dart';
import 'package:code_libre/data/manuals.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final catalog = ManualCatalog.decode(
    File('assets/manuals/index.json').readAsStringSync(),
  );
  test('every course has an explicit ordered manual route', () {
    expect(catalog.courses.keys.toSet(), coursesById.keys.toSet());
    for (final path in catalog.courses.values) {
      expect(path['sources'], isNotEmpty, reason: path['id'] as String);
      expect(
        (path['sources'] as List).every(catalog.sources.containsKey),
        isTrue,
      );
      final stages = (path['stages'] as List).cast<Map<String, dynamic>>();
      expect(stages.map((row) => row['id']), [
        'start',
        'foundations',
        'practice',
        'reference',
        'libraries',
        'projects',
      ]);
      for (final stage in stages) {
        for (final entry
            in (stage['readings'] as List).cast<Map<String, dynamic>>()) {
          expect(path['sources'], contains(entry['sourceId']));
          if (entry['sectionIds'] case final List ids) {
            expect(ids.toSet().length, ids.length);
            expect(entry['sectionCount'], ids.length);
          }
        }
      }
    }
  });
  for (final source in catalog.sources.values.where(
    (row) => row['offline'] == true,
  )) {
    test(
      '${source['id']}: every integrated source section decodes and matches its recorded bytes',
      () {
        final text = File(source['asset'] as String).readAsStringSync();
        expect(
          sha256.convert(utf8.encode(text)).toString(),
          source['assetSha256'],
        );
        final manual = ManualDocument.decode(text);
        expect(manual.sections.length, source['sectionCount']);
        expect(manual.sections, isNotEmpty);
        expect(manual.licenseText, isNotEmpty);
      },
    );
  }
  test(
    'Python teaches simple expressions and flow control before function definitions',
    () {
      final manual = ManualDocument.decode(
        File('assets/manuals/python-manual.json').readAsStringSync(),
      );
      final urls = manual.sections.map((row) => row.url).toList();
      final numbers = urls.indexWhere(
        (url) => url.endsWith('introduction.html#numbers'),
      );
      final conditions = urls.indexWhere(
        (url) => url.endsWith('controlflow.html#if-statements'),
      );
      final functions = urls.indexWhere(
        (url) => url.endsWith('controlflow.html#defining-functions'),
      );
      expect(numbers, greaterThanOrEqualTo(0));
      expect(conditions, greaterThan(numbers));
      expect(functions, greaterThan(conditions));
      expect(
        manual.sections
            .where((row) => row.stage.contains('Bibliothèque standard'))
            .length,
        greaterThan(100),
      );
      final branches = (catalog.courses['python']!['specializations'] as List)
          .cast<Map<String, dynamic>>()
          .map((row) => row['id']);
      expect(
        branches,
        containsAll([
          'numpy',
          'pandas',
          'matplotlib',
          'scipy',
          'sklearn',
          'pytorch',
        ]),
      );
      expect(catalog.courses['python']!['projects'], isNotEmpty);
    },
  );
}
