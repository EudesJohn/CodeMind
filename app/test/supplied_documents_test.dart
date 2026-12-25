import 'dart:convert';
import 'package:code_libre/data/supplied_documents.dart';
import 'package:crypto/crypto.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const asset = 'assets/documentary/course_documents/fixture-1.json';
  const digest =
      '0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef';
  final part = jsonEncode({
    'schemaVersion': 1,
    'documentId': 'fixture',
    'pages': [
      {'number': 1, 'text': 'Une valeur est un nombre ou un texte.'},
      {'number': 2, 'text': 'Un nom permet de retrouver une valeur.'},
    ],
  });
  Map<String, dynamic> payload() => {
    'schemaVersion': 1,
    'documents': [
      {
        'id': 'fixture',
        'title': 'Mes premiers programmes',
        'file': 'cours.pdf',
        'sha256': digest,
        'pages': 2,
        'courseIds': ['python'],
        'chapters': [
          {'id': 'introduction', 'title': 'Introduction', 'page': 1},
          {'id': 'variables', 'title': 'Les variables', 'page': 2},
        ],
        'parts': [
          {
            'asset': asset,
            'sha256': sha256.convert(utf8.encode(part)).toString(),
            'firstPage': 1,
            'lastPage': 2,
          },
        ],
      },
    ],
  };

  test(
    'framework documentation exposes prerequisite passages without inventing a framework PDF',
    () {
      final data = payload();
      data['supportMappings'] = [
        {
          'courseId': 'django',
          'role': 'prerequisite_only',
          'orderedSectionRefs': ['fixture/introduction', 'fixture/variables'],
        },
      ];
      final library = SuppliedDocuments.decode(jsonEncode(data));
      expect(library.forCourse('django').single.id, 'fixture');
      expect(library.forCourse('django').single.courseIds, ['python']);
      expect(library.passage('fixture/variables')?.page, 2);
      expect(library.passage('fixture-p0002')?.title, 'Page 2');
      expect(library.passage('fixture/Les variables'), isNull);
      expect(library.passage('fixture-p0003'), isNull);
      data['supportMappings'][0]['orderedSectionRefs'] = ['fixture/unknown'];
      expect(
        () => SuppliedDocuments.decode(jsonEncode(data)),
        throwsFormatException,
      );
    },
  );

  test(
    'chapters point to existing pages and each course selects its own document',
    () {
      final library = SuppliedDocuments.decode(jsonEncode(payload()));
      final document = library.forCourse('python').single;
      expect(library.forCourse('php'), isEmpty);
      expect(document.chapters.map((c) => c.page), [1, 2]);
      expect(document.readingKey(2), 'supplied:${digest.substring(0, 16)}:2');
    },
  );

  test(
    'incomplete, unsafe and contradictory document indexes are rejected',
    () {
      for (final mutate in <void Function(Map<String, dynamic>)>[
        (data) => data['schemaVersion'] = 99,
        (data) => data['documents'][0]['parts'][0]['asset'] =
            'assets/../secrets.json',
        (data) => data['documents'][0]['parts'][0]['sha256'] = 'changed',
        (data) => data['documents'][0]['parts'][0]['firstPage'] = 2,
        (data) => data['documents'][0]['parts'][0]['lastPage'] = 1,
        (data) => data['documents'][0]['chapters'][0]['page'] = 3,
        (data) => data['documents'][0]['chapters'][1]['id'] = 'introduction',
        (data) => data['documents'][0]['chapters'][0]['lastPage'] = 3,
        (data) => data['documents'].add(data['documents'][0]),
      ]) {
        final data = payload();
        mutate(data);
        expect(
          () => SuppliedDocuments.decode(jsonEncode(data)),
          throwsFormatException,
        );
      }
    },
  );

  test(
    'modified page bytes are refused and an intact part can be retried',
    () async {
      var damaged = true;
      final messenger =
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      messenger.setMockMessageHandler('flutter/assets', (message) async {
        final key = utf8.decode(
          message!.buffer.asUint8List(
            message.offsetInBytes,
            message.lengthInBytes,
          ),
        );
        return key == asset
            ? ByteData.sublistView(
                Uint8List.fromList(utf8.encode(damaged ? '{}' : part)),
              )
            : null;
      });
      addTearDown(() {
        rootBundle.evict(asset);
        messenger.setMockMessageHandler('flutter/assets', null);
      });
      final document = SuppliedDocuments.decode(
        jsonEncode(payload()),
      ).documents.single;
      await expectLater(document.page(1), throwsFormatException);
      damaged = false;
      expect(
        (await document.page(1)).text,
        'Une valeur est un nombre ou un texte.',
      );
      expect((await document.page(2)).number, 2);
      await expectLater(document.page(3), throwsFormatException);
    },
  );

  test(
    'a page render keeps verified bytes and can recover from a failed load',
    () async {
      const imageAsset =
          'assets/documentary/course_document_pages/fixture-p0001.png';
      final imageBytes = base64Decode(
        'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mP8/x8AAwMCAO+j26kAAAAASUVORK5CYII=',
      );
      final page = SuppliedPage(
        1,
        'Texte de la page',
        render: {
          'asset': imageAsset,
          'sha256': sha256.convert(imageBytes).toString(),
          'width': 1,
          'height': 1,
        },
      );
      var broken = true;
      final messenger =
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      messenger.setMockMessageHandler('flutter/assets', (message) async {
        final key = utf8.decode(
          message!.buffer.asUint8List(
            message.offsetInBytes,
            message.lengthInBytes,
          ),
        );
        if (key != imageAsset) return null;
        return ByteData.sublistView(
          broken ? Uint8List.fromList([0, 1]) : imageBytes,
        );
      });
      addTearDown(() {
        rootBundle.evict(imageAsset);
        messenger.setMockMessageHandler('flutter/assets', null);
      });
      await expectLater(page.image(), throwsFormatException);
      broken = false;
      expect(await page.image(), imageBytes);
      final unsafe = SuppliedPage(
        1,
        '',
        render: {
          'asset': 'assets/../other.png',
          'sha256': sha256.convert(imageBytes).toString(),
        },
      );
      await expectLater(unsafe.image(), throwsFormatException);
    },
  );
}
