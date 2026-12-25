import 'dart:io';

import 'package:flutter_tools/src/base/template.dart';
import 'package:flutter_tools/src/cache.dart';
import 'package:flutter_tools/src/context_runner.dart';
import 'package:flutter_tools/src/isolated/mustache_template.dart';
import 'package:flutter_tools/src/project.dart';

/// Uses the installed SDK's own generator after the offline dependency check.
/// Flutter's --no-pub flag also skips platform registration in this SDK; calling
/// this generator directly keeps release registration independent of pub/network.
Future<void> main(List<String> arguments) async {
  if (arguments.length != 1) {
    throw ArgumentError('Usage: prepare_android_release.dart <Flutter SDK>');
  }
  final sdk = Directory(arguments.single).absolute;
  if (!File('${sdk.path}/packages/flutter_tools/pubspec.yaml').existsSync()) {
    throw ArgumentError('Flutter SDK absent: ${sdk.path}');
  }
  Cache.flutterRoot = sdk.path;
  await runInContext<void>(() async {
    await FlutterProject.current().ensureReadyForPlatformSpecificTooling(
      releaseMode: true,
      androidPlatform: true,
    );
  }, overrides: {TemplateRenderer: () => const MustacheTemplateRenderer()});
  stdout.writeln('Android release plugin registration generated without pub.');
}
