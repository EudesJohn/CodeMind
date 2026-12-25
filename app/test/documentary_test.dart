import 'dart:convert';
import 'dart:io';
import 'package:crypto/crypto.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:code_libre/data/catalog.dart';
import 'package:code_libre/data/documentary.dart';
import 'package:code_libre/data/progress.dart';
import 'progress_test.dart' show MemoryStorage;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final encoded = File('assets/documentary/library.json').readAsStringSync();
  final library = DocumentLibrary.decode(encoded);

  String modify(void Function(Map<String, dynamic>) change) {
    final outer = jsonDecode(encoded) as Map<String, dynamic>;
    final data = jsonDecode(outer['payload'] as String) as Map<String, dynamic>;
    change(data);
    final payload = jsonEncode(data);
    return jsonEncode({
      'schemaVersion': 1,
      'payload': payload,
      'sha256': sha256.convert(utf8.encode(payload)).toString(),
    });
  }

  test('all catalogue courses have separate unapproved reference records', () {
    expect(
      library.sources.map((s) => s.courseId).toSet(),
      coursesById.keys.toSet(),
    );
    expect(library.sources, hasLength(56));
    expect(library.documents, hasLength(19));
    for (final source in library.sources) {
      expect(source.data['status'], 'reference_only');
      expect(source.data['reviewedAt'], isNull);
    }
  });

  test(
    'every retained original has sections, notices and authorized exact passages',
    () {
      for (final document in library.documents) {
        expect(document.blocks, isNotEmpty);
        expect(
          document.sections.expand((s) => s.blocks).toList(),
          document.blocks,
        );
        expect(document.noticeIds, everyElement(isIn(library.notices.keys)));
        expect(document.data['reviewedAt'], isNull);
        expect((document.data['rights'] as Map)['sendToModel'], isFalse);
        for (final block in document.blocks) {
          expect(isOriginalUrl(document.originalFor(block)), isTrue);
        }
      }
    },
  );

  test(
    'lexical retrieval returns exact traceable passages and abstains without evidence',
    () {
      final hits = library.search('fichier');
      expect(hits, isNotEmpty);
      for (final hit in hits) {
        expect(hit.document.blocks, contains(hit.block));
        expect(hit.block.searchText, contains('fichier'));
        expect(
          hit.document.originalFor(hit.block),
          startsWith(hit.document.url),
        );
      }
      expect(library.search('unobtainium_xyz_7823'), isEmpty);
      expect(library.search('le et la'), isEmpty);
      expect(library.search('fichier', courseId: 'html'), isNotEmpty);
      expect(library.search('fichier', courseId: 'css'), isEmpty);
      expect(library.search('fichier', limit: 2), hasLength(2));
    },
  );

  test(
    'envelope integrity, passage fidelity, rights and provenance fail closed',
    () {
      final badEnvelope = jsonDecode(encoded) as Map<String, dynamic>;
      badEnvelope['payload'] = '${badEnvelope['payload']} ';
      expect(
        () => DocumentLibrary.decode(jsonEncode(badEnvelope)),
        throwsFormatException,
      );
      for (final change in <void Function(Map<String, dynamic>)>[
        (data) => data['schemaVersion'] = 999,
        (data) => data['documents'][0]['blocks'][0]['text'] = 'tampered',
        (data) => data['documents'][0]['rights']['redistribute'] = false,
        (data) => data['documents'][0]['sourceId'] = 'missing',
        (data) => data['documents'][0]['noticeIds'] = ['missing'],
        (data) => data['sources'][0]['url'] = 'javascript:alert(1)',
        (data) => data['sources'][0]['status'] = 'verified',
        (data) => data['notices'][0]['text'] = 'tampered',
        (data) => data['documents'][0]['blocks'][1]['id'] =
            data['documents'][0]['blocks'][0]['id'],
      ]) {
        expect(
          () => DocumentLibrary.decode(modify(change)),
          throwsFormatException,
        );
      }
    },
  );

  test(
    'original opening rejects active URLs, credentials and local literals',
    () async {
      for (final url in [
        'file:///tmp/test',
        'javascript:alert(1)',
        'http://docs.python.org/',
        'https://user:password@docs.python.org/',
        'https://127.0.0.1/',
        'https://localhost/',
        'https://example.local/',
        'https://docs.python.org:444/',
        'https://docs.python.org/\nheader',
        'https://docs.python.org\\evil.test/',
      ]) {
        expect(isOriginalUrl(url), isFalse, reason: url);
      }
      const channel = MethodChannel('dev.coderebuild.code_libre/originals');
      MethodCall? observed;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (call) async {
            observed = call;
            return null;
          });
      addTearDown(
        () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(channel, null),
      );
      final url = library.documents.first.originalFor(
        library.documents.first.blocks.first,
      );
      await openOriginal(url);
      expect(observed?.method, 'open');
      expect(observed?.arguments, url);
    },
  );

  test(
    'v1 progress keeps source activity separate from quiz progress across restart and merge',
    () async {
      final storage = MemoryStorage()
        ..value =
            '{"version":1,"completed":["html-title"],"xp":20,"drafts":{"html-title":"kept"}}';
      final controller = LearningController(storage);
      await controller.load();
      final id = library.documents.first.id;
      await Future.wait([
        controller.markDocumentRead(id, true),
        controller.bookmarkSource(id, true),
        controller.noteSource(id, 'Local note'),
      ]);
      final restored = LearningController(storage);
      await restored.load();
      expect(restored.data.documentReads, {id});
      expect(restored.data.sourceBookmarks, {id});
      expect(restored.data.sourceNotes[id], 'Local note');
      expect(restored.data.xp, 20);
      expect(restored.data.completed, {'html-title'});
      expect(restored.todayCount, 0);
      expect(restored.data.drafts['html-title'], 'kept');
      final incoming = ProgressData(
        documentReads: {'other-version'},
        sourceNotes: {id: 'Imported note', 'new': 'New note'},
      );
      await restored.mergeBackup(incoming.encode());
      expect(restored.data.sourceNotes[id], 'Local note');
      expect(restored.data.sourceNotes['new'], 'New note');
      expect(restored.data.documentReads, {id, 'other-version'});
      await restored.markDocumentRead(id, false);
      await restored.bookmarkSource(id, false);
      expect(restored.data.documentReads, {'other-version'});
      expect(restored.data.sourceBookmarks, isEmpty);
    },
  );

  test(
    'a failed source note save keeps old data and permits a retry',
    () async {
      final storage = MemoryStorage();
      final controller = LearningController(storage);
      await controller.noteSource('document-version', 'Original');
      storage.failNext = true;
      await expectLater(
        controller.noteSource('document-version', 'New'),
        throwsStateError,
      );
      expect(controller.data.sourceNotes['document-version'], 'Original');
      await controller.noteSource('document-version', 'Retry');
      expect(
        ProgressData.decode(storage.value).sourceNotes['document-version'],
        'Retry',
      );
    },
  );
}
