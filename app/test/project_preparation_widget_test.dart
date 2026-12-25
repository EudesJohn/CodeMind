import 'dart:convert';

import 'package:code_libre/data/manuals.dart';
import 'package:code_libre/data/progress.dart';
import 'package:code_libre/ui/manuals_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'progress_test.dart' show MemoryStorage;
import 'learning_helpers.dart' show showInList;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('dev.coderebuild.code_libre/originals');
  final cases = [
    (
      course: 'docker',
      id: 'workshop',
      original:
          'https://github.com/docker/getting-started/blob/2fc666a7bcdcf7b80624926413bdc2013849e728/docs/tutorial/index.md',
      expected:
          'https://docs.docker.com/learn/paths/get-started-with-docker-containers/',
      title: 'Retrouver les fichiers de cet atelier historique',
    ),
    (
      course: 'kubernetes',
      id: 'deployment',
      original: 'https://kubernetes.io/fr/docs/tutorials/kubernetes-basics/',
      expected: 'https://kubernetes.io/docs/tutorials/hello-minikube/',
      title: 'Réaliser les manipulations dans le cluster local',
    ),
    (
      course: 'pyspark',
      id: 'dataframes',
      original:
          'https://spark.apache.org/docs/latest/api/python/getting_started/quickstart_df.html',
      expected:
          'https://spark.apache.org/docs/4.0.1/api/python/getting_started/quickstart_df.html',
      title: 'Choisir le projet PySpark 4.0.1',
    ),
  ];
  for (final example in cases) {
    testWidgets('${example.course} opens the usable project preparation', (
      tester,
    ) async {
      final opened = <String>[];
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (call) async {
            opened.add(call.arguments as String);
            return null;
          });
      addTearDown(
        () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(channel, null),
      );
      final project = {
        'id': example.id,
        'title': 'Projet à réaliser',
        'source': 'source',
        'url': example.original,
      };
      final catalog = ManualCatalog.decode(
        jsonEncode({
          'schemaVersion': 1,
          'sources': [
            {'id': 'source', 'url': example.original, 'offline': false},
          ],
          'courses': [
            {
              'id': example.course,
              'sources': ['source'],
            },
          ],
        }),
      );
      final controller = LearningController(MemoryStorage());
      addTearDown(controller.dispose);
      await tester.pumpWidget(
        MaterialApp(
          home: ManualProjectScreen(
            courseId: example.course,
            project: project,
            catalog: catalog,
            controller: controller,
          ),
        ),
      );
      await tester.pumpAndSettle();
      final button = find.byKey(const Key('project-preparation-reference'));
      await showInList(tester, button, 'manual-project-content');
      expect(button.hitTestable(), findsOneWidget);
      await tester.tap(button);
      await tester.pumpAndSettle();
      expect(opened, [example.expected]);
      expect(project['url'], example.original);
      expect(controller.data.sourceNotes, isEmpty);
      expect(controller.data.completed, isEmpty);
      expect(tester.takeException(), isNull);
    });
  }
}
