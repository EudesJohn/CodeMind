// Standalone Flutter target for testing the conditional Dart transports only.
// flutter build web --target=test/code_runner_platform_smoke.dart ...
// flutter run --target=test/code_runner_platform_smoke.dart -d <android-device>
import 'dart:convert';

import 'package:code_libre/platform/code_runner.dart';
import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MaterialApp(home: _SmokeScreen()));
}

class _SmokeScreen extends StatefulWidget {
  const _SmokeScreen();
  @override
  State<_SmokeScreen> createState() => _SmokeScreenState();
}

class _SmokeScreenState extends State<_SmokeScreen> {
  final _runner = createCodeRunner();
  final _lines = <String>[];

  @override
  void initState() {
    super.initState();
    _verify();
  }

  Future<void> _verify() async {
    final cases = <(String, String, String)>[
      (
        'JavaScript',
        'console.log("été 日本語 🐍 </script>");',
        'été 日本語 🐍 </script>\n',
      ),
      ('TypeScript', 'const n: number = 6; console.log(n * 7);', '42\n'),
      (
        'Python',
        'import math, sqlite3\nprint(math.factorial(10))\nprint("été 日本語 🐍")',
        '3628800\nété 日本語 🐍\n',
      ),
      ('SQLite', 'SELECT 6 * 7 AS resultat;', 'resultat\n42\n'),
    ];
    var success = true;
    for (final (language, source, expected) in cases) {
      final result = await _runner.run(source, language);
      final passed =
          result.status == CodeRunStatus.success && result.stdout == expected;
      success = success && passed;
      final line = jsonEncode({
        'language': language,
        'passed': passed,
        'status': result.status.name,
        'stdout': result.stdout,
        'error': result.error,
      });
      debugPrint('CODE_RUNNER_PLATFORM_CASE $line');
      if (mounted) {
        setState(
          () => _lines.add(
            '$language : ${passed ? "PASS" : "FAIL"} (${result.status.name})',
          ),
        );
      }
    }
    final loop = _runner.run('for (;;) {}', 'JavaScript');
    await Future<void>.delayed(const Duration(milliseconds: 300));
    _runner.cancel();
    final stopped = await loop;
    success = success && stopped.status == CodeRunStatus.cancelled;
    final afterStop = await _runner.run('console.log(42);', 'JavaScript');
    success =
        success &&
        afterStop.stdout == '42\n' &&
        afterStop.status == CodeRunStatus.success;
    debugPrint(
      success
          ? 'CODE_RUNNER_PLATFORM_SMOKE_PASS'
          : 'CODE_RUNNER_PLATFORM_SMOKE_FAIL',
    );
    if (mounted) setState(() => _lines.add(success ? 'PASS' : 'FAIL'));
  }

  @override
  void dispose() {
    _runner.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: ListView(children: [for (final line in _lines) Text(line)]),
    ),
  );
}
