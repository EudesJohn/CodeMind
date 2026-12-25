import 'dart:async';

import 'package:code_libre/platform/code_runner.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  if (!const bool.fromEnvironment('EDITOR_AUDIT_ISOLATED')) {
    throw StateError('Utiliser exclusivement le paquet séparé .editor_audit.');
  }
  final passed = <Map<String, Object?>>[];
  final cases = <(String, String, String)>[
    (
      'Python',
      'import math, sqlite3\nprint(math.factorial(6))\nprint("été 日本語 🐍")',
      '720\nété 日本語 🐍\n',
    ),
    (
      'JavaScript',
      'console.log("été 日本語 🐍 </script>");',
      'été 日本語 🐍 </script>\n',
    ),
    (
      'TypeScript',
      'const valeur: number = 6; console.log(valeur * 7);',
      '42\n',
    ),
    (
      'SQLite',
      'CREATE TABLE jeu(nom TEXT); INSERT INTO jeu VALUES (\'échecs\'); SELECT nom FROM jeu;',
      '1 ligne(s) modifiée(s)\nnom\néchecs\n',
    ),
  ];

  for (final (language, source, expected) in cases) {
    testWidgets(
      'Android exécute réellement $language depuis les assets du paquet',
      (tester) async {
        await tester.pumpWidget(
          MaterialApp(home: Scaffold(body: Text('Essai $language'))),
        );
        final runner = createCodeRunner();
        addTearDown(runner.dispose);
        final result = await tester.runAsync(
          () => runner.run(source, language),
        );
        expect(result!.status, CodeRunStatus.success, reason: result.error);
        expect(result.stdout, expected);
        passed.add({
          'language': language,
          'status': result.status.name,
          'stdout': result.stdout,
        });
      },
      timeout: const Timeout(Duration(minutes: 2)),
    );
  }

  testWidgets(
    'Android affiche une erreur Python puis accepte un nouvel essai',
    (tester) async {
      final runner = createCodeRunner();
      addTearDown(runner.dispose);
      await tester.pumpWidget(
        const MaterialApp(home: Scaffold(body: Text('Erreur et reprise'))),
      );
      final error = await tester.runAsync(
        () => runner.run('raise ValueError("essai volontaire")', 'Python'),
      );
      expect(error!.status, CodeRunStatus.error);
      expect('${error.stderr}\n${error.error}', contains('ValueError'));
      final next = await tester.runAsync(
        () => runner.run('print(21 * 2)', 'Python'),
      );
      expect(next!.status, CodeRunStatus.success, reason: next.error);
      expect(next.stdout, '42\n');
      passed.add({'case': 'python-error-recovery', 'status': 'passed'});
    },
    timeout: const Timeout(Duration(minutes: 2)),
  );

  testWidgets(
    'Android arrête une boucle en cours puis relance le moteur',
    (tester) async {
      final runner = createCodeRunner();
      addTearDown(runner.dispose);
      await tester.pumpWidget(
        const MaterialApp(home: Scaffold(body: Text('Arrêt et reprise'))),
      );
      await tester.runAsync(() async {
        final running = Completer<void>();
        final pending = runner.run(
          'while (true) {}',
          'JavaScript',
          onPhase: (phase) {
            if (phase == CodeRunnerPhase.running && !running.isCompleted) {
              running.complete();
            }
          },
        );
        await running.future.timeout(const Duration(seconds: 60));
        runner.cancel();
        expect((await pending).status, CodeRunStatus.cancelled);
        final next = await runner.run('console.log(42)', 'JavaScript');
        expect(next.status, CodeRunStatus.success, reason: next.error);
        expect(next.stdout, '42\n');
      });
      passed.add({'case': 'javascript-stop-recovery', 'status': 'passed'});
    },
    timeout: const Timeout(Duration(minutes: 2)),
  );

  tearDownAll(() {
    binding.reportData ??= {};
    binding.reportData!['runtimeAudit'] = passed;
  });
}
