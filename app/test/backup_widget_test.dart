import 'dart:convert';
import 'package:code_libre/data/progress.dart';
import 'package:code_libre/main.dart';
import 'package:code_libre/ui/backup_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'progress_test.dart' show MemoryStorage;

void main() {
  testWidgets('export uses a snapshot and restore previews before merging', (tester) async {
    const channel = MethodChannel('dev.coderebuild.code_libre/backups');
    final storage = MemoryStorage();
    final controller = LearningController(storage);
    await controller.draft('local', 'code conservé');
    String? exported;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (call) async {
      if (call.method == 'export') { exported = call.arguments as String; return true; }
      return ProgressData(completed:{'html-title'}, xp:20, drafts:{'autre':'importé'}).encode();
    });
    addTearDown(() => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, null));
    await tester.pumpWidget(CodeLibreApp(controller: controller));
    Navigator.of(tester.element(find.byType(Scaffold).first)).push(MaterialPageRoute<void>(
      builder: (_) => BackupScreen(controller: controller)));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('export-backup')));
    await tester.pumpAndSettle();
    expect(jsonDecode(exported!)['drafts']['local'], 'code conservé');
    await tester.tap(find.byKey(const Key('import-backup')));
    await tester.pumpAndSettle();
    expect(controller.data.completed, isEmpty);
    await tester.tap(find.byKey(const Key('confirm-restore')));
    await tester.pumpAndSettle();
    expect(controller.data.completed, {'html-title'});
    expect(controller.data.drafts, {'local':'code conservé','autre':'importé'});
    expect(tester.takeException(), isNull);
  });
}
