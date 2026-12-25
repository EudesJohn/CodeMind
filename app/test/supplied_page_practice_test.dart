import 'dart:convert';

import 'package:code_libre/data/progress.dart';
import 'package:code_libre/data/supplied_documents.dart';
import 'package:code_libre/ui/example_workbench.dart';
import 'package:code_libre/ui/supplied_documents_screen.dart';
import 'package:code_libre/ui/theme.dart';
import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'learning_helpers.dart';
import 'progress_test.dart' show MemoryStorage;

void main() {
  test('historical errors are explained without rewriting supplied pages', () {
    final python = SuppliedDocument({'id': 'python-2022'});
    expect(python.learningNote(6)!.text, contains('Python 2'));
    expect(python.learningNote(6)!.text, contains('UTF-8 par défaut'));
    expect(
      python.learningNote(8)!.code,
      contains('\n    somme = somme + i\nprint(somme)'),
    );
    expect(python.learningNote(8)!.text, contains('55'));
    final typescript = SuppliedDocument({'id': 'typescript-2021'});
    expect(typescript.learningNote(5)!.text, contains('--noEmitOnError'));
    expect(
      typescript.learningNote(25)!.text,
      contains('reprend le this du contexte'),
    );
  });

  testWidgets(
    'a supplied page opens its own editable practice without marking it read',
    (tester) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final raw = jsonEncode({
        'schemaVersion': 1,
        'documentId': 'html-css-2020',
        'pages': [
          {
            'number': 1,
            'text': 'Une page contient du HTML et peut recevoir du CSS.',
          },
        ],
      });
      const asset = 'assets/documentary/course_documents/practice-fixture.json';
      const digest =
          '0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef';
      final document = SuppliedDocument({
        'id': 'html-css-2020',
        'title': 'Mon document HTML et CSS',
        'sha256': digest,
        'pages': 1,
        'courseIds': ['html', 'css'],
        'parts': [
          {
            'asset': asset,
            'sha256': sha256.convert(utf8.encode(raw)).toString(),
            'firstPage': 1,
            'lastPage': 1,
          },
        ],
      });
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
            ? ByteData.sublistView(Uint8List.fromList(utf8.encode(raw)))
            : null;
      });
      addTearDown(() {
        rootBundle.evict(asset);
        messenger.setMockMessageHandler('flutter/assets', null);
      });
      final controller = LearningController(MemoryStorage());
      await controller.selectCourse('css');
      await tester.pumpWidget(
        MaterialApp(
          theme: learningTheme(0xff26afe4),
          home: SuppliedDocumentReader(
            document: document,
            pageNumber: 1,
            controller: controller,
          ),
        ),
      );
      await tester.pumpAndSettle();
      await showInList(
        tester,
        find.byKey(const Key('practice-supplied-page')),
        'supplied-document-reading',
      );
      await tester.tap(find.byKey(const Key('practice-supplied-page')));
      await tester.pumpAndSettle();
      final workbench = tester.widget<ExampleWorkbench>(
        find.byType(ExampleWorkbench),
      );
      expect(workbench.language, 'CSS');
      expect(
        workbench.studyId,
        'supplied-code:${digest.substring(0, 16)}:css:1',
      );
      await tester.enterText(
        find.byKey(const Key('example-code-editor')),
        'p { color: coral; }',
      );
      await tester.tap(find.byTooltip('Enregistrer et fermer le laboratoire'));
      await tester.pumpAndSettle();
      expect(
        controller.data.sourceNotes[workbench.studyId],
        'p { color: coral; }',
      );
      expect(controller.data.documentReads, isEmpty);
      expect(controller.data.completed, isEmpty);
      expect(controller.data.xp, 0);
      expect(find.byType(SuppliedDocumentReader), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}
