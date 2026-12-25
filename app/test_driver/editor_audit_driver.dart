import 'dart:io';
import 'package:integration_test/integration_test_driver.dart';

Future<void> main() => integrationDriver(
  timeout: const Duration(minutes: 30),
  writeResponseOnFailure: true,
  responseDataCallback: (data) async {
    final output = Directory(
      Platform.environment['EDITOR_AUDIT_EVIDENCE'] ??
          '../evidence/editor-audit/device',
    );
    await output.create(recursive: true);
    final report = Map<String, dynamic>.from(data ?? {});
    final screenshots = <String>[];
    for (final screenshot in report.remove('screenshots') as List? ?? []) {
      final name = screenshot['screenshotName'] as String;
      if (!RegExp(r'^[a-z0-9-]+$').hasMatch(name)) {
        throw StateError('Nom de capture invalide.');
      }
      await File(
        '${output.path}/$name.png',
      ).writeAsBytes(List<int>.from(screenshot['bytes'] as List));
      screenshots.add('$name.png');
    }
    report['screenshots'] = screenshots;
    await writeResponseData(
      report,
      testOutputFilename: 'device-editor-results',
      destinationDirectory: output.path,
    );
  },
);
