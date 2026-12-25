import 'dart:async';
import 'dart:convert';

import 'package:code_libre/data/manuals.dart';
import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart' show FlutterError;
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

const _indexAsset = 'assets/manuals/index.json';

String _book(String id) => jsonEncode({
  'schemaVersion': 1,
  'id': id,
  'title': 'Manuel $id',
  'url': 'https://example.org/$id',
  'license': 'CC BY 4.0',
  'licenseUrl': 'https://creativecommons.org/licenses/by/4.0/',
  'licenseText': 'Notice de la fixture de transport.',
  'snapshot': 'a' * 64,
  'pages': 1,
  'sections': [
    {
      'id': '$id-start',
      'title': 'Commencer',
      'stage': 'Bases',
      'url': 'https://example.org/$id#start',
      'blocks': [
        {'kind': 'text', 'text': 'Un passage original lisible.'},
      ],
    },
  ],
});

String _index({String title = 'Première édition'}) => jsonEncode({
  'schemaVersion': 1,
  'sources': [
    for (final id in ['book', 'second', 'third', 'fourth'])
      {
        'id': id,
        'title': 'Manuel $id',
        'url': 'https://example.org/$id',
        'offline': true,
        'asset': 'assets/manuals/$id.json',
        'assetSha256': sha256.convert(utf8.encode(_book(id))).toString(),
      },
  ],
  'courses': [
    {
      'id': 'course',
      'title': title,
      'sources': ['book', 'second', 'third', 'fourth'],
      'stages': [],
    },
  ],
});

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  late Map<String, String> files;
  late Map<String, int> reads;
  late Map<String, Future<ByteData?> Function()> once;

  setUp(() {
    files = {
      _indexAsset: _index(),
      for (final id in ['book', 'second', 'third', 'fourth'])
        'assets/manuals/$id.json': _book(id),
    };
    reads = {};
    once = {};
    for (final asset in files.keys) {
      rootBundle.evict(asset);
    }
    messenger.setMockMessageHandler('flutter/assets', (message) async {
      final key = utf8.decode(
        message!.buffer.asUint8List(
          message.offsetInBytes,
          message.lengthInBytes,
        ),
      );
      reads.update(key, (count) => count + 1, ifAbsent: () => 1);
      if (once.remove(key) case final override?) return override();
      final text = files[key];
      return text == null
          ? null
          : ByteData.sublistView(Uint8List.fromList(utf8.encode(text)));
    });
  });

  tearDown(() {
    for (final asset in files.keys) {
      rootBundle.evict(asset);
    }
    messenger.setMockMessageHandler('flutter/assets', null);
  });

  test(
    'a transient catalog failure is shared and a later call retries',
    () async {
      once[_indexAsset] = () async => null;
      final first = ManualCatalog.load(reload: true);
      final second = ManualCatalog.load();
      expect(second, same(first));
      await Future.wait([
        expectLater(first, throwsA(isA<FlutterError>())),
        expectLater(second, throwsA(isA<FlutterError>())),
      ]);

      final recovered = await ManualCatalog.load();
      expect(recovered.courses.keys, ['course']);
      expect(reads[_indexAsset], 2);
      expect(await ManualCatalog.load(), same(recovered));
      expect(reads[_indexAsset], 2);
    },
  );

  test(
    'a malformed catalog does not poison the decoded or byte cache',
    () async {
      for (final invalid in ['broken json', '{"schemaVersion":9}']) {
        files[_indexAsset] = invalid;
        await expectLater(
          ManualCatalog.load(reload: true),
          throwsFormatException,
        );
        files[_indexAsset] = _index(title: 'Index réparé');
        final repaired = await ManualCatalog.load();
        expect(repaired.courses['course']!['title'], 'Index réparé');
      }
      expect(reads[_indexAsset], 4);
    },
  );

  test('explicit catalog refresh replaces cached asset bytes', () async {
    final first = await ManualCatalog.load(reload: true);
    files[_indexAsset] = _index(title: 'Nouvelle édition');
    expect(await ManualCatalog.load(), same(first));
    expect(reads[_indexAsset], 1);

    final latest = await ManualCatalog.load(reload: true);
    expect(latest.courses['course']!['title'], 'Nouvelle édition');
    expect(reads[_indexAsset], 2);
  });

  test(
    'an old failure cannot clear a more recent successful refresh',
    () async {
      final pending = Completer<ByteData?>();
      once[_indexAsset] = () => pending.future;
      final stale = ManualCatalog.load(reload: true);
      final rejected = expectLater(stale, throwsStateError);
      files[_indexAsset] = _index(title: 'Chargement récent');
      final latest = await ManualCatalog.load(reload: true);

      pending.completeError(StateError('Ancien transport interrompu'));
      await rejected;
      expect(await ManualCatalog.load(), same(latest));
      expect(await rootBundle.loadString(_indexAsset), files[_indexAsset]);
      expect(reads[_indexAsset], 2);
    },
  );

  test('an old success cannot replace a more recent catalog', () async {
    final pending = Completer<ByteData?>();
    once[_indexAsset] = () => pending.future;
    final stale = ManualCatalog.load(reload: true);
    files[_indexAsset] = _index(title: 'Chargement récent');
    final latest = await ManualCatalog.load(reload: true);

    pending.complete(
      ByteData.sublistView(Uint8List.fromList(utf8.encode(_index()))),
    );
    expect((await stale).courses['course']!['title'], 'Première édition');
    expect(await ManualCatalog.load(), same(latest));
    expect(latest.courses['course']!['title'], 'Chargement récent');
  });

  test(
    'a transient manual failure can be reopened in the same catalog',
    () async {
      final catalog = await ManualCatalog.load(reload: true);
      const asset = 'assets/manuals/book.json';
      once[asset] = () async => null;
      final first = catalog.document('book');
      final second = catalog.document('book');
      expect(second, same(first));
      await Future.wait([
        expectLater(first, throwsA(isA<FlutterError>())),
        expectLater(second, throwsA(isA<FlutterError>())),
      ]);

      final recovered = await catalog.document('book');
      expect(recovered.sections.single.id, 'book-start');
      expect(reads[asset], 2);
      expect(await catalog.document('book'), same(recovered));
      expect(reads[asset], 2);
    },
  );

  test(
    'manual checksum rejection remains strict and permits a repaired retry',
    () async {
      final catalog = await ManualCatalog.load(reload: true);
      const asset = 'assets/manuals/book.json';
      files[asset] = '${_book('book')} ';
      await expectLater(catalog.document('book'), throwsFormatException);
      files[asset] = _book('book');

      final repaired = await catalog.document('book');
      expect(
        repaired.sections.single.blocks.single.text,
        'Un passage original lisible.',
      );
      expect(
        repaired.readKey(repaired.sections.single),
        'manual:${'a' * 16}:book-start',
      );
      expect(reads[asset], 2);
    },
  );

  test(
    'a stale manual failure cannot evict a newer manual after LRU turnover',
    () async {
      final catalog = await ManualCatalog.load(reload: true);
      const asset = 'assets/manuals/book.json';
      final pending = Completer<ByteData?>();
      once[asset] = () => pending.future;
      final stale = catalog.document('book');
      final rejected = expectLater(stale, throwsStateError);
      for (final id in ['second', 'third', 'fourth']) {
        await catalog.document(id);
      }
      // A separate asset consumer may invalidate a pending transport after its
      // book has left the document LRU. Its replacement must survive that failure.
      rootBundle.evict(asset);
      final latest = await catalog.document('book');
      pending.completeError(StateError('Ancien transport interrompu'));
      await rejected;

      expect(await catalog.document('book'), same(latest));
      expect(await rootBundle.loadString(asset), _book('book'));
      expect(reads[asset], 2);
    },
  );
}
