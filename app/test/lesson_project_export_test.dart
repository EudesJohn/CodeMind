import 'dart:async';
import 'dart:convert';

import 'package:code_libre/data/lesson_projects.dart';
import 'package:code_libre/platform/project_export.dart';
import 'package:code_libre/ui/lesson_project_button.dart';
import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

class _MemoryAssetBundle extends AssetBundle {
  _MemoryAssetBundle(this.values);

  final Map<String, List<int>> values;

  @override
  Future<ByteData> load(String key) async {
    final bytes = Uint8List.fromList(values[key]!);
    return ByteData.view(bytes.buffer);
  }
}

void main() {
  final bytes = Uint8List.fromList(const [1, 2, 3, 4]);
  final digest = sha256.convert(bytes).toString();

  String index() => jsonEncode({
    'schemaVersion': 1,
    'projects': [
      {
        'id': 'hello-project',
        'title': 'Projet Hello',
        'asset': 'assets/projects/hello-project.zip',
        'sha256': digest,
        'byteLength': bytes.length,
        'lessonIds': ['lesson-one', 'lesson-two'],
      },
    ],
  });

  _MemoryAssetBundle bundle({bool damaged = false}) => _MemoryAssetBundle({
    LessonProjects.indexAsset: utf8.encode(index()),
    'assets/projects/hello-project.zip': damaged ? [1, 2, 3, 5] : bytes,
  });

  Future<void> showButton(
    WidgetTester tester, {
    ProjectExporter? exporter,
    bool damaged = false,
  }) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: LessonProjectButton(
            lessonId: 'lesson-one',
            bundle: bundle(damaged: damaged),
            exporter: exporter,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  test(
    'maps every lesson and verifies size plus SHA-256 on the byte slice',
    () {
      final projects = LessonProjects.decode(index());
      expect(projects.forLesson('lesson-one').single.id, 'hello-project');
      expect(projects.forLesson('lesson-missing'), isEmpty);

      final backing = Uint8List.fromList([99, ...bytes, 100]);
      final verified = projects.projects.single.verifiedBytes(
        ByteData.view(backing.buffer, 1, bytes.length),
      );
      expect(verified, orderedEquals(bytes));
      expect(
        () => projects.projects.single.verifiedBytes(
          ByteData.view(Uint8List.fromList([1, 2, 3]).buffer),
        ),
        throwsA(isA<FormatException>()),
      );
      expect(
        () => projects.projects.single.verifiedBytes(
          ByteData.view(Uint8List.fromList([1, 2, 3, 5]).buffer),
        ),
        throwsA(isA<FormatException>()),
      );
    },
  );

  testWidgets('shows no export action for an unrelated lesson', (tester) async {
    final bundle = _MemoryAssetBundle({
      LessonProjects.indexAsset: utf8.encode(index()),
    });
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: LessonProjectButton(lessonId: 'lesson-missing', bundle: bundle),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('export-lesson-project')), findsNothing);
  });

  testWidgets('maps Android channel cancellation to visible cancellation', (
    tester,
  ) async {
    const channel = MethodChannel('dev.coderebuild.code_libre/project_exports');
    var calls = 0;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (
      call,
    ) async {
      expect(call.method, 'export');
      final arguments = call.arguments as Map;
      expect(arguments['fileName'], 'hello-project.zip');
      expect(arguments['bytes'], isA<Uint8List>());
      expect(arguments['bytes'], orderedEquals(bytes));
      calls++;
      return false;
    });
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        channel,
        null,
      ),
    );
    final bundle = _MemoryAssetBundle({
      LessonProjects.indexAsset: utf8.encode(index()),
      'assets/projects/hello-project.zip': bytes,
    });
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: LessonProjectButton(lessonId: 'lesson-one', bundle: bundle),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('export-lesson-project')));
    await tester.pumpAndSettle();
    expect(calls, 1);
    expect(find.text('Export annulé.'), findsOneWidget);
  });

  testWidgets('does not announce success or launch twice while writing', (
    tester,
  ) async {
    final written = Completer<ProjectExportResult>();
    var calls = 0;
    await showButton(
      tester,
      exporter: (source, fileName) {
        calls++;
        return written.future;
      },
    );
    final finder = find.byKey(const Key('export-lesson-project'));
    final callback = tester.widget<OutlinedButton>(finder).onPressed!;
    callback();
    callback();
    await tester.pump();
    expect(calls, 1);
    expect(tester.widget<OutlinedButton>(finder).onPressed, isNull);
    expect(find.byKey(const Key('lesson-project-feedback')), findsNothing);
    await tester.tap(finder);
    await tester.pump();
    expect(calls, 1);
    written.complete(ProjectExportResult.saved);
    await tester.pumpAndSettle();
    expect(
      find.text('Projet écrit dans le fichier ZIP choisi.'),
      findsOneWidget,
    );
  });

  testWidgets('a damaged package never reaches the file picker', (
    tester,
  ) async {
    var calls = 0;
    await showButton(
      tester,
      damaged: true,
      exporter: (source, fileName) async {
        calls++;
        return ProjectExportResult.saved;
      },
    );
    await tester.tap(find.byKey(const Key('export-lesson-project')));
    await tester.pumpAndSettle();
    expect(calls, 0);
    expect(find.textContaining('incomplets ou endommagés'), findsOneWidget);
  });

  testWidgets('a channel error is not displayed as cancellation or success', (
    tester,
  ) async {
    const channel = MethodChannel('dev.coderebuild.code_libre/project_exports');
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      channel,
      (call) async => throw PlatformException(code: 'FILE'),
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        channel,
        null,
      ),
    );
    await showButton(tester);
    await tester.tap(find.byKey(const Key('export-lesson-project')));
    await tester.pumpAndSettle();
    expect(
      find.textContaining('Impossible d’exporter le projet.'),
      findsOneWidget,
    );
    expect(find.text('Export annulé.'), findsNothing);
  });

  testWidgets('a missing channel result is an error, not cancellation', (
    tester,
  ) async {
    const channel = MethodChannel('dev.coderebuild.code_libre/project_exports');
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      channel,
      (call) async => null,
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        channel,
        null,
      ),
    );
    await expectLater(
      exportProjectZip(bytes, 'hello-project.zip'),
      throwsA(isA<PlatformException>()),
    );
  });

  testWidgets('browser result describes a started download', (tester) async {
    await showButton(
      tester,
      exporter: (source, fileName) async => ProjectExportResult.downloadStarted,
    );
    await tester.tap(find.byKey(const Key('export-lesson-project')));
    await tester.pumpAndSettle();
    expect(find.textContaining('Téléchargement du ZIP lancé.'), findsOneWidget);
    expect(find.text('Projet écrit dans le fichier ZIP choisi.'), findsNothing);
  });

  testWidgets('multiple projects require an explicit choice before export', (
    tester,
  ) async {
    final value = jsonDecode(index()) as Map<String, dynamic>;
    final first = (value['projects'] as List).single as Map<String, dynamic>;
    (value['projects'] as List).add({
      ...first,
      'id': 'second-project',
      'title': 'Second projet',
      'asset': 'assets/projects/second-project.zip',
    });
    final assets = _MemoryAssetBundle({
      LessonProjects.indexAsset: utf8.encode(jsonEncode(value)),
      'assets/projects/hello-project.zip': bytes,
      'assets/projects/second-project.zip': bytes,
    });
    final exports = <String>[];
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: LessonProjectButton(
            lessonId: 'lesson-one',
            bundle: assets,
            exporter: (source, fileName) async {
              exports.add(fileName);
              return ProjectExportResult.cancelled;
            },
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('export-lesson-project')));
    await tester.pumpAndSettle();
    expect(exports, isEmpty);
    await tester.tap(find.text('ANNULER'));
    await tester.pumpAndSettle();
    expect(exports, isEmpty);
    await tester.tap(find.byKey(const Key('export-lesson-project')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Second projet'));
    await tester.pumpAndSettle();
    expect(exports, ['second-project.zip']);
  });

  testWidgets('index errors stay visible without an export action', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: LessonProjectButton(
            lessonId: 'lesson-one',
            bundle: _MemoryAssetBundle({
              LessonProjects.indexAsset: [123],
            }),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('export-lesson-project')), findsNothing);
    expect(find.byKey(const Key('lesson-project-index-error')), findsOneWidget);
    expect(find.text('RÉESSAYER'), findsOneWidget);
  });
}
