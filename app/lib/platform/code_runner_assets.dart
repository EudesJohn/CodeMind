import 'package:flutter/services.dart';

/// Only trusted, bundled bytes cross into the sandbox before execution starts.
class CodeRunnerAssets {
  const CodeRunnerAssets(this.html, this.sources, this.files);

  final String html;
  final List<String> sources;
  final Map<String, Uint8List> files;

  static Future<CodeRunnerAssets> load(String language) async {
    final python = language == 'python' || language == 'sqlite';
    final scripts = [
      if (python) ...['pyodide.asm.js', 'pyodide.js'],
      if (language == 'typescript') 'typescript.js',
      'code_runner_worker.js',
    ];
    final binaryNames = [
      if (python) ...[
        'pyodide-lock.json',
        'pyodide.asm.wasm',
        'python_stdlib.zip',
        'sqlite3-1.0.0-cp312-cp312-pyodide_2024_0_wasm32.whl',
      ],
    ];
    // rootBundle is also the offline asset source on Flutter Web.
    final loads = await Future.wait<Object>([
      rootBundle.loadString('assets/runtime/code_runner_frame.html'),
      rootBundle.loadString('assets/runtime/code_runner_host.js'),
      for (final name in scripts) rootBundle.loadString('assets/runtime/$name'),
      for (final name in binaryNames) rootBundle.load('assets/runtime/$name'),
    ]);
    final host = (loads[1] as String).replaceAll(
      RegExp('</script', caseSensitive: false),
      r'<\/script',
    );
    final html = (loads[0] as String).replaceFirst(
      '<!--CODE_RUNNER_HOST-->',
      '<script>$host</script>',
    );
    final files = <String, Uint8List>{};
    for (var i = 0; i < binaryNames.length; i++) {
      final bytes = loads[i + 2 + scripts.length] as ByteData;
      files[binaryNames[i]] = bytes.buffer.asUint8List(
        bytes.offsetInBytes,
        bytes.lengthInBytes,
      );
    }
    return CodeRunnerAssets(html, [
      for (var i = 0; i < scripts.length; i++) '${loads[i + 2]}\n',
    ], files);
  }
}
