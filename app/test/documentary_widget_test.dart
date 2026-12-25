import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:code_libre/data/documentary.dart';
import 'package:code_libre/data/progress.dart';
import 'package:code_libre/ui/documentary_screen.dart';
import 'package:code_libre/ui/theme.dart';
import 'learning_helpers.dart';
import 'progress_test.dart' show MemoryStorage;

void main() {
  final library = DocumentLibrary.decode(
    File('assets/documentary/library.json').readAsStringSync(),
  );
  Future<LearningController> start(
    WidgetTester tester, {
    String? courseId,
    Future<DocumentLibrary> Function()? loader,
  }) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final controller = LearningController(MemoryStorage());
    await controller.load();
    await tester.pumpWidget(
      MaterialApp(
        theme: learningTheme(0xFF26AFE4),
        home: DocumentaryScreen(
          controller: controller,
          courseId: courseId,
          loadLibrary: loader ?? () async => library,
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.widgetWithText(AppBar, 'Documentation'), findsOneWidget);
    return controller;
  }

  testWidgets(
    'Documentation reads a source, bookmarks it and exposes licence information',
    (tester) async {
      final controller = await start(tester);
      final document = library.documents.first;
      await showInList(
        tester,
        find.byKey(Key('document-${document.id}')),
        'documentary-content',
      );
      await tester.tap(find.byKey(Key('bookmark-${document.id}')));
      await tester.pumpAndSettle();
      expect(controller.data.sourceBookmarks, {document.id});
      await tester.tap(find.byKey(Key('document-${document.id}')));
      await tester.pumpAndSettle();
      expect(find.text('Lecture documentaire'), findsOneWidget);
      await tester.tap(find.byKey(const Key('document-info')));
      await tester.pumpAndSettle();
      expect(find.text('Provenance et licence'), findsOneWidget);
      expect(find.text('Python ${document.edition}'), findsOneWidget);
      expect(controller.data.xp, 0);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('search returns a passage and opens its original section', (
    tester,
  ) async {
    await start(tester);
    await showInList(
      tester,
      find.byKey(const Key('documentary-search')),
      'documentary-content',
    );
    await tester.enterText(
      find.byKey(const Key('documentary-search')),
      'fichier',
    );
    await tester.pumpAndSettle();
    final hit = library.search('fichier').first;
    final result = find.byKey(Key('passage-${hit.block.id}'));
    await showInList(tester, result, 'documentary-content');
    await tester.tap(result);
    await tester.pumpAndSettle();
    expect(find.text('Lecture documentaire'), findsOneWidget);
    expect(find.byKey(Key('block-${hit.block.id}')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'no evidence shows an explicit empty state instead of a generated answer',
    (tester) async {
      await start(tester);
      await showInList(
        tester,
        find.byKey(const Key('documentary-search')),
        'documentary-content',
      );
      await tester.enterText(
        find.byKey(const Key('documentary-search')),
        'unobtainium_xyz_7823',
      );
      await tester.pumpAndSettle();
      await showInList(
        tester,
        find.byKey(const Key('documentary-empty')),
        'documentary-content',
      );
      expect(
        find.textContaining('Aucun passage ne soutient cette recherche'),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'a course without licensed text links to its reference with unknown rights',
    (tester) async {
      await start(tester, courseId: 'css');
      await showInList(
        tester,
        find.byKey(const Key('documentary-empty')),
        'documentary-content',
      );
      expect(
        find.textContaining('Aucun document embarqué pour ce cours'),
        findsOneWidget,
      );
      final referencesButton = find.text('CONSULTER LES RÉFÉRENCES');
      await showInList(tester, referencesButton, 'documentary-content');
      await tester.tap(referencesButton);
      await tester.pumpAndSettle();
      final tile = find.byKey(const Key('source-reference-css'));
      await showInList(tester, tile, 'documentary-content');
      await tester.tap(tile);
      await tester.pumpAndSettle();
      expect(find.text('Source · CSS'), findsOneWidget);
      expect(find.text('Non réalisées'), findsNothing);
      final validationLabel = find.text(
        'Validation pédagogique',
        skipOffstage: false,
      );
      await tester.scrollUntilVisible(
        validationLabel,
        300,
        scrollable: find.byType(Scrollable).first,
      );
      expect(validationLabel, findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'an unreadable package can be retried without touching learner data',
    (tester) async {
      var attempt = 0;
      final controller = await start(
        tester,
        loader: () async {
          if (attempt++ == 0) throw const FormatException('bad package');
          return library;
        },
      );
      expect(
        find.textContaining('Bibliothèque indisponible ou altérée'),
        findsOneWidget,
      );
      await tester.tap(find.text('RÉESSAYER'));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('documentary-search')), findsOneWidget);
      expect(controller.data.xp, 0);
    },
  );

  testWidgets(
    'source notes persist on return and original opening failures offer a copied link',
    (tester) async {
      final controller = LearningController(MemoryStorage());
      await controller.load();
      final document = library.documents.first;
      await tester.pumpWidget(
        MaterialApp(
          theme: learningTheme(0xFF26AFE4),
          home: DocumentNotesScreen(document: document, controller: controller),
        ),
      );
      await tester.enterText(
        find.byKey(const Key('source-notes-editor')),
        'Mes essais personnels',
      );
      await tester.ensureVisible(find.byKey(const Key('save-source-notes')));
      await tester.tap(find.byKey(const Key('save-source-notes')));
      await tester.pumpAndSettle();
      expect(controller.data.sourceNotes[document.id], 'Mes essais personnels');
      // Clear the notes-saved snackbar so the original-opening failure is not
      // queued behind it in the shared ScaffoldMessenger.
      await tester.pump(const Duration(seconds: 5));
      await tester.pumpAndSettle();
      const channel = MethodChannel('dev.coderebuild.code_libre/originals');
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(
            channel,
            (_) async => throw PlatformException(code: 'ORIGINAL'),
          );
      addTearDown(
        () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(channel, null),
      );
      await tester.pumpWidget(
        MaterialApp(
          theme: learningTheme(0xFF26AFE4),
          home: SourceDetailScreen(
            source: library.sources.first,
            library: library,
            controller: controller,
          ),
        ),
      );
      await tester.scrollUntilVisible(
        find.byKey(const Key('open-original')),
        400,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(find.byKey(const Key('open-original')));
      // Let the asynchronous platform failure display its snackbar, but don't
      // settle through the snackbar's four-second auto-dismissal.
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('COPIER'), findsOneWidget);
      expect(find.textContaining('Ouverture impossible'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}
