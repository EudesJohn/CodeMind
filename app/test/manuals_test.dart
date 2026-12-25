import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:flutter/services.dart';
import 'package:code_libre/data/manuals.dart';
import 'package:code_libre/data/progress.dart';
import 'package:flutter_test/flutter_test.dart';
import 'progress_test.dart' show MemoryStorage;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const snapshot =
      '0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef';
  Map<String, Object?> payload() => {
    'schemaVersion': 1,
    'id': 'python',
    'title': 'Manuel Python',
    'url': 'https://docs.python.org/fr/3.14/',
    'license': 'PSF-2.0',
    'licenseUrl': 'https://docs.python.org/fr/3.14/license.html',
    'licenseText': 'Notice originale',
    'snapshot': snapshot,
    'accessedAt': '2026-12-06',
    'pages': 2,
    'sections': [
      {
        'id': 'numbers',
        'title': 'Calculer',
        'stage': '01 · Bases',
        'url':
            'https://docs.python.org/fr/3.14/tutorial/introduction.html#numbers',
        'blocks': [
          {'kind': 'text', 'text': 'Commencer par une expression.'},
          {'kind': 'code', 'text': 'prix = 3\nprint(prix * 2)'},
        ],
      },
      {
        'id': 'functions',
        'title': 'Définir une fonction',
        'stage': '02 · Fonctions',
        'url':
            'https://docs.python.org/fr/3.14/tutorial/controlflow.html#defining-functions',
        'blocks': [
          {'kind': 'text', 'text': 'Une fonction reçoit des arguments.'},
        ],
      },
    ],
  };

  test(
    'a complete manual keeps source chronology and resumes the first unread section',
    () {
      final manual = ManualDocument.decode(jsonEncode(payload()));
      expect(manual.sections.map((row) => row.id), ['numbers', 'functions']);
      expect(manual.nextUnread({})?.id, 'numbers');
      expect(
        manual.nextUnread({manual.readKey(manual.sections.first)})?.id,
        'functions',
      );
      expect(
        manual.sections.first.blocks.last.text,
        'prix = 3\nprint(prix * 2)',
      );
      expect(
        manual.nextUnread(manual.sections.map(manual.readKey).toSet()),
        isNull,
      );
    },
  );

  test('lazy original passages verify their bytes, retry a failed part and retain reading identity', () async {
    const asset = 'assets/manuals/parts/fixture-lazy.json';
    final original = payload();
    final body = jsonEncode({'schemaVersion': 1, 'manualId': 'python', 'sections': (original['sections'] as List).map((row) => {'id': (row as Map)['id'], 'blocks': row['blocks']}).toList()});
    final data = payload()..['schemaVersion'] = 2;
    data['parts'] = [{'asset': asset, 'sha256': sha256.convert(utf8.encode(body)).toString()}];
    for (final row in data['sections'] as List) {
      (row as Map).remove('blocks');
      row['part'] = asset;
    }
    var damaged = true;
    final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMessageHandler('flutter/assets', (message) async {
      final key = utf8.decode(message!.buffer.asUint8List(message.offsetInBytes, message.lengthInBytes));
      if (key != asset) return null;
      return ByteData.sublistView(Uint8List.fromList(utf8.encode(damaged ? '{}' : body)));
    });
    addTearDown(() { rootBundle.evict(asset); messenger.setMockMessageHandler('flutter/assets', null); });
    final manual = ManualDocument.decode(jsonEncode(data));
    expect(manual.sections.first.blocks, isEmpty);
    await expectLater(manual.blocksFor(manual.sections.first), throwsFormatException);
    damaged = false;
    final blocks = await manual.blocksFor(manual.sections.first);
    expect(blocks.last.text, 'prix = 3\nprint(prix * 2)');
    expect(manual.readKey(manual.sections.first), ManualDocument.decode(jsonEncode(original)).readKey(ManualDocument.decode(jsonEncode(original)).sections.first));
  });

  test(
    'changed source versions do not inherit a reading that was never done',
    () {
      final first = ManualDocument.decode(jsonEncode(payload()));
      final revised = payload()..['snapshot'] = 'a' * 64;
      final second = ManualDocument.decode(jsonEncode(revised));
      expect(
        second.nextUnread({first.readKey(first.sections.first)})?.id,
        'numbers',
      );
    },
  );

  test(
    'manual reading persists without awarding workshop XP or completion',
    () async {
      final manual = ManualDocument.decode(jsonEncode(payload()));
      final storage = MemoryStorage();
      final controller = LearningController(storage);
      await controller.markDocumentRead(
        manual.readKey(manual.sections.first),
        true,
      );
      final restored = LearningController(storage);
      await restored.load();
      expect(manual.nextUnread(restored.data.documentReads)?.id, 'functions');
      expect(restored.data.xp, 0);
      expect(restored.data.completed, isEmpty);
    },
  );

  test(
    'duplicate sections and unsafe originals are rejected before rendering',
    () {
      final duplicate = payload();
      final rows = duplicate['sections']! as List;
      rows.add(rows.first);
      expect(
        () => ManualDocument.decode(jsonEncode(duplicate)),
        throwsFormatException,
      );
      final unsafe = payload()..['url'] = 'javascript:alert(1)';
      expect(
        () => ManualDocument.decode(jsonEncode(unsafe)),
        throwsFormatException,
      );
    },
  );

  test(
    'a project anchored in a reference keeps its own subsections and stops at the next topic',
    () {
      final data = payload();
      data['sections'] = [
        for (final (id, depth) in [
          ('tutorial', 2),
          ('create', 3),
          ('query', 3),
          ('reference', 2),
        ])
          {
            'id': id,
            'title': id,
            'stage': 'SQLite',
            'url': 'https://docs.python.org/fr/3.14/library/sqlite3.html#$id',
            'blocks': [
              {'kind': 'heading', 'text': id, 'depth': depth},
              {'kind': 'text', 'text': 'Original passage'},
            ],
          },
      ];
      final manual = ManualDocument.decode(jsonEncode(data));
      expect(
        manual
            .forProject(
              'https://docs.python.org/fr/3.14/library/sqlite3.html#tutorial',
            )
            .map((row) => row.id),
        ['tutorial', 'create', 'query'],
      );
      expect(
        manual.forProject(
          'https://docs.python.org/fr/3.14/library/missing.html',
        ),
        isEmpty,
      );
      expect(
        manual.forProject(
          'https://docs.python.org/fr/3.14/library/sqlite3.html#missing',
        ),
        isEmpty,
      );
      expect(manual.forStages(['Different stage']), isEmpty);
    },
  );

  test(
    'manual practice notes persist without awarding a lesson or a verdict',
    () async {
      final storage = MemoryStorage();
      final controller = LearningController(storage);
      await controller.saveManualStudy(
        'manual:version:topic',
        'prix = 3\nprint(prix * 2)\nRésultat : 6',
      );
      final restored = LearningController(storage);
      await restored.load();
      expect(
        restored.data.sourceNotes['manual:version:topic'],
        contains('Résultat : 6'),
      );
      expect(restored.data.documentReads, isEmpty);
      expect(restored.data.completed, isEmpty);
      expect(restored.data.xp, 0);
      storage.failNext = true;
      await expectLater(
        restored.saveManualStudy(
          'manual:version:topic',
          'nouvel essai',
          read: true,
        ),
        throwsStateError,
      );
      expect(restored.data.documentReads, isEmpty);
      expect(
        restored.data.sourceNotes['manual:version:topic'],
        contains('Résultat : 6'),
      );
    },
  );

  test('project directory and index URLs select their original child pages', () {
    final data = payload();
    final sections = (data['sections'] as List).cast<Map<String, Object?>>();
    sections[0]['url'] = 'https://docs.python.org/fr/3.14/tutorial/first.html#numbers';
    sections[1]['url'] = 'https://docs.python.org/fr/3.14/tutorial/second.html';
    final manual = ManualDocument.decode(jsonEncode(data));
    for (final scope in [
      'https://docs.python.org/fr/3.14/tutorial/',
      'https://docs.python.org/fr/3.14/tutorial/index.html',
    ]) {
      expect(manual.forProject(scope).map((section) => section.id),
          ['numbers', 'functions']);
    }
    expect(manual.forProject('https://docs.python.org/fr/3.14/library/'), isEmpty);
  });
}
