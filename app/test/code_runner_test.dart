import 'dart:async';

import 'package:code_libre/data/example_environment.dart';
import 'package:code_libre/platform/code_runner.dart';
import 'package:code_libre/ui/code_runner_panel.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

const _channel = MethodChannel('dev.coderebuild.code_libre/code_runner');

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  tearDown(() {
    messenger.setMockMethodCallHandler(_channel, null);
    debugDefaultTargetPlatformOverride = null;
  });

  test('capabilities advertise real engines and explicit limits', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    final runner = createCodeRunner();
    addTearDown(runner.dispose);
    expect(runner.supports('Python').supported, isTrue);
    expect(runner.supports('JS').language, 'javascript');
    expect(
      runner.supports('TypeScript').description,
      contains('Sans vérification complète des types'),
    );
    expect(runner.supports('SQLite').supported, isTrue);
    for (final language in ['PHP', 'Java', 'React', 'SQL', 'HTML']) {
      expect(runner.supports(language).supported, isFalse, reason: language);
    }
    expect(runner.supports('PHP').description, contains('php main.php'));
    expect(runner.supports('Java').description, contains('javac Main.java'));
    expect(runner.supports('PostgreSQL').description, contains('psql'));
    expect(runner.supports('React').description, contains('DOM'));
    debugDefaultTargetPlatformOverride = TargetPlatform.linux;
    expect(runner.supports('Python').supported, isFalse);
  });

  test(
    'source classification keeps bundled sys and TypeScript generics local',
    () {
      for (final (language, source) in [
        ('Python', 'import sys\nprint(sys.version)'),
        (
          'TypeScript',
          'function identity<T>(value: T): T { return value; }\nconsole.log(identity(42));',
        ),
        ('JavaScript', 'console.log("document process <div>");'),
        ('JavaScript', 'console.log({export: 42}.export);'),
      ]) {
        final environment = ExampleEnvironment.classify(
          language: language,
          source: source,
          courseId: '',
        );
        expect(environment.allowsLocalExecution, isTrue, reason: source);
        expect(environment.source, source);
      }
      for (final language in ['JavaScript', 'TypeScript']) {
        expect(
          ExampleEnvironment.classify(
            language: language,
            source: 'export const valeur = 42;',
            courseId: '',
          ).allowsLocalExecution,
          isFalse,
          reason: language,
        );
      }
      for (final source in [
        'document.querySelector("h1").textContent = "Salut";',
        'window.alert("Salut");',
        'localStorage.setItem("essai", "42");',
        'const App = () => <main>Salut</main>;',
        'console.log(process.version);',
      ]) {
        expect(
          ExampleEnvironment.classify(
            language: 'JavaScript',
            source: source,
            courseId: '',
          ).allowsLocalExecution,
          isFalse,
          reason: source,
        );
      }
    },
  );

  test('source reaches native interpreter unchanged only on run', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    final calls = <MethodCall>[];
    messenger.setMockMethodCallHandler(_channel, (call) async {
      calls.add(call);
      return {
        'status': 'success',
        'stdout': 'été 日本語 🐍\n',
        'stderr': '',
        'error': '',
      };
    });
    final runner = createCodeRunner();
    addTearDown(runner.dispose);
    expect(calls, isEmpty);
    const source = 'print("été 日本語 🐍 </script>")\n';
    final result = await runner.run(source, 'Python');
    expect(calls.single.method, 'run');
    final args = calls.single.arguments as Map;
    expect(args['source'], source);
    expect(args['language'], 'python');
    expect(args['timeoutMs'], 5000);
    expect(result.status, CodeRunStatus.success);
    expect(result.stdout, 'été 日本語 🐍\n');
  });

  test(
    'rejects empty, oversized and unsupported programs before invoking native',
    () async {
      var calls = 0;
      messenger.setMockMethodCallHandler(_channel, (_) async {
        calls++;
        return null;
      });
      final runner = createCodeRunner();
      addTearDown(runner.dispose);
      expect((await runner.run('  ', 'Python')).status, CodeRunStatus.error);
      expect(
        (await runner.run('x' * 131073, 'JavaScript')).status,
        CodeRunStatus.error,
      );
      expect(
        (await runner.run('echo "bonjour";', 'PHP')).status,
        CodeRunStatus.unsupported,
      );
      expect(calls, 0);
    },
  );

  test(
    'cancel completes immediately and ignores a later native result',
    () async {
      final native = Completer<Map<String, Object?>>();
      final calls = <MethodCall>[];
      messenger.setMockMethodCallHandler(_channel, (call) async {
        calls.add(call);
        if (call.method == 'run') return native.future;
        return null;
      });
      final runner = createCodeRunner();
      addTearDown(runner.dispose);
      final pending = runner.run('while True: pass', 'Python');
      await Future<void>.delayed(Duration.zero);
      runner.cancel();
      expect((await pending).status, CodeRunStatus.cancelled);
      await Future<void>.delayed(Duration.zero);
      expect(calls.map((c) => c.method), ['run', 'cancel']);
      native.complete({'status': 'success', 'stdout': 'stale'});
      await Future<void>.delayed(Duration.zero);
    },
  );

  testWidgets('a silent native transport times out and permits a fresh run', (
    tester,
  ) async {
    final native = Completer<Map<String, Object?>>();
    final calls = <MethodCall>[];
    messenger.setMockMethodCallHandler(_channel, (call) async {
      calls.add(call);
      if (call.method == 'run' && calls.length == 1) return native.future;
      if (call.method == 'run') {
        return {'status': 'success', 'stdout': '42\n'};
      }
      return null;
    });
    final runner = createCodeRunner();
    addTearDown(runner.dispose);
    CodeRunResult? result;
    unawaited(
      runner
          .run('for (;;) {}', 'JavaScript', timeout: const Duration(seconds: 1))
          .then((value) => result = value),
    );
    await tester.pump();
    await tester.pump(const Duration(seconds: 49));
    expect(result?.status, CodeRunStatus.timeout);
    expect(calls.map((call) => call.method), ['run', 'cancel']);
    final recovered = await runner.run('console.log(42)', 'JavaScript');
    expect(recovered.status, CodeRunStatus.success);
    expect(recovered.stdout, '42\n');
    native.complete({'status': 'success', 'stdout': 'ancien résultat'});
    await tester.pump();
    expect(result?.status, CodeRunStatus.timeout);
  });

  test(
    'cancelling on the loading phase does not launch an orphan native run',
    () async {
      final calls = <MethodCall>[];
      messenger.setMockMethodCallHandler(_channel, (call) async {
        calls.add(call);
        return {'status': 'success'};
      });
      final runner = createCodeRunner();
      addTearDown(runner.dispose);
      final result = await runner.run(
        'console.log(42)',
        'JavaScript',
        onPhase: (_) => runner.cancel(),
      );
      await Future<void>.delayed(Duration.zero);
      expect(result.status, CodeRunStatus.cancelled);
      expect(calls.where((call) => call.method == 'run'), isEmpty);
    },
  );

  testWidgets('editing a running source cancels it and ignores its result', (
    tester,
  ) async {
    final native = Completer<Map<String, Object?>>();
    final results = <CodeRunResult>[];
    final calls = <MethodCall>[];
    messenger.setMockMethodCallHandler(_channel, (call) async {
      calls.add(call);
      return call.method == 'run' ? native.future : null;
    });
    final controller = TextEditingController(text: 'print(42)');
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: CodeRunnerPanel(
              controller: controller,
              language: 'Python',
              onResult: results.add,
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Exécuter'));
    await tester.pump();
    controller.text = 'print(43)';
    await tester.pumpAndSettle();
    expect(calls.map((call) => call.method), ['run', 'cancel']);
    expect(find.text('Console locale'), findsOneWidget);
    native.complete({'status': 'success', 'stdout': '42\n'});
    await tester.pumpAndSettle();
    expect(results, isEmpty);
    expect(find.text('42\n'), findsNothing);
  });

  testWidgets('mounting a console never starts a runtime or an AndroidView', (
    tester,
  ) async {
    var calls = 0;
    messenger.setMockMethodCallHandler(_channel, (_) async {
      calls++;
      return null;
    });
    final controller = TextEditingController(text: 'print(42)');
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CodeRunnerPanel(controller: controller, language: 'Python'),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Exécuter'), findsOneWidget);
    expect(find.byType(AndroidView), findsNothing);
    expect(calls, 0);
  });

  testWidgets(
    'execution mode follows edits and respects an existing copy action',
    (tester) async {
      final calls = <MethodCall>[];
      messenger.setMockMethodCallHandler(_channel, (call) async {
        calls.add(call);
        return {'status': 'success', 'stdout': '42\n'};
      });
      final controller = TextEditingController(
        text: 'console.log(process.version);',
      );
      addTearDown(controller.dispose);
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: CodeRunnerPanel(
                controller: controller,
                language: 'JavaScript',
                courseId: 'nodejs',
                showCopyAction: false,
              ),
            ),
          ),
        ),
      );
      expect(find.text('Exécuter'), findsNothing);
      expect(find.text('Copier le code'), findsNothing);
      expect(find.textContaining('les API Node.js process'), findsOneWidget);
      expect(calls, isEmpty);

      controller.text = 'console.log(42);';
      await tester.pump();
      expect(find.text('Exécuter'), findsOneWidget);
      await tester.tap(find.text('Exécuter'));
      await tester.pumpAndSettle();
      expect(find.text('42\n'), findsOneWidget);
      expect((calls.single.arguments as Map)['source'], controller.text);

      controller.text = 'document.body.textContent = "Salut";';
      await tester.pump();
      expect(find.text('Exécuter'), findsNothing);
      expect(find.text('42\n'), findsNothing);
      expect(
        find.textContaining('les API de page web document'),
        findsOneWidget,
      );
      expect(calls, hasLength(1));
    },
  );

  testWidgets('SQL uses the course context and never substitutes PostgreSQL', (
    tester,
  ) async {
    final calls = <MethodCall>[];
    messenger.setMockMethodCallHandler(_channel, (call) async {
      calls.add(call);
      return {'status': 'success', 'stdout': 'resultat\n42\n'};
    });
    final controller = TextEditingController(text: 'SELECT 6 * 7 AS resultat;');
    addTearDown(controller.dispose);
    Widget panel(String courseId) => MaterialApp(
      home: Scaffold(
        body: SingleChildScrollView(
          child: CodeRunnerPanel(
            controller: controller,
            language: 'SQL',
            courseId: courseId,
          ),
        ),
      ),
    );
    await tester.pumpWidget(panel('sqlite'));
    await tester.tap(find.text('Exécuter'));
    await tester.pumpAndSettle();
    expect((calls.single.arguments as Map)['language'], 'sqlite');
    expect(find.text('resultat\n42\n'), findsOneWidget);

    await tester.pumpWidget(panel('postgresql'));
    expect(find.text('Exécuter'), findsNothing);
    expect(find.text('resultat\n42\n'), findsNothing);
    expect(find.textContaining('pas un serveur PostgreSQL'), findsOneWidget);
    expect(calls, hasLength(1));
  });

  testWidgets('prints actual native output and clears it when source changes', (
    tester,
  ) async {
    final results = <CodeRunResult>[];
    messenger.setMockMethodCallHandler(
      _channel,
      (_) async => {
        'status': 'success',
        'stdout': 'résultat réel : 42\n',
        'stderr': '',
        'error': '',
      },
    );
    final controller = TextEditingController(text: 'print(42)');
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: CodeRunnerPanel(
              controller: controller,
              language: 'Python',
              onResult: results.add,
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Exécuter'));
    await tester.pumpAndSettle();
    expect(find.text('Exécution terminée'), findsOneWidget);
    expect(find.text('résultat réel : 42\n'), findsOneWidget);
    expect(results.single.stdout, 'résultat réel : 42\n');
    expect(results.single.status, CodeRunStatus.success);
    controller.text = 'print(43)';
    await tester.pump();
    expect(find.text('résultat réel : 42\n'), findsNothing);
    expect(find.text('Console locale'), findsOneWidget);
  });

  testWidgets('stop works during startup and late completion stays hidden', (
    tester,
  ) async {
    final results = <CodeRunResult>[];
    final native = Completer<Map<String, Object?>>();
    messenger.setMockMethodCallHandler(
      _channel,
      (call) async => call.method == 'run' ? native.future : null,
    );
    final controller = TextEditingController(text: 'for (;;) {}');
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: CodeRunnerPanel(
              controller: controller,
              language: 'JavaScript',
              onResult: results.add,
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Exécuter'));
    await tester.pump();
    expect(find.text('Chargement du moteur local…'), findsOneWidget);
    await tester.tap(find.text('Arrêter'));
    await tester.pumpAndSettle();
    expect(find.text('Exécution arrêtée'), findsOneWidget);
    native.complete({'status': 'success', 'stdout': 'ne doit pas apparaître'});
    await tester.pumpAndSettle();
    expect(find.textContaining('ne doit pas apparaître'), findsNothing);
    expect(results.single.status, CodeRunStatus.cancelled);
  });

  testWidgets(
    'unsupported language gives a useful export path and disabled panel cannot run',
    (tester) async {
      final controller = TextEditingController(text: 'echo 42;');
      addTearDown(controller.dispose);
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CodeRunnerPanel(
              controller: controller,
              language: 'PHP',
              enabled: false,
            ),
          ),
        ),
      );
      expect(find.text('Exécuter'), findsNothing);
      expect(find.text('Copier le code'), findsOneWidget);
      expect(
        tester.widget<OutlinedButton>(find.byType(OutlinedButton)).onPressed,
        isNull,
      );
      expect(find.textContaining('pas de moteur embarqué'), findsOneWidget);
    },
  );
}
