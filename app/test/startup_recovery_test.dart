import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:code_libre/main.dart';
import 'package:code_libre/data/inert_preview.dart';
import 'package:code_libre/data/progress.dart';
import 'package:html/parser.dart' as html;
import 'progress_test.dart' show MemoryStorage;

void main() {
  testWidgets(
    'a corrupt save can be exported byte-for-byte without resetting it',
    (tester) async {
      final storage = MemoryStorage()..value = '{corrupt original';
      final controller = LearningController(storage);
      const channel = MethodChannel('dev.coderebuild.code_libre/backups');
      String? exported;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (call) async {
            expect(call.method, 'export');
            exported = call.arguments as String;
            return true;
          });
      addTearDown(
        () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(channel, null),
      );
      await tester.pumpWidget(CodeLibreApp(controller: controller));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('export-raw-recovery')));
      await tester.pumpAndSettle();
      expect(exported, '{corrupt original');
      expect(storage.value, '{corrupt original');
      expect(
        find.textContaining('Copie de récupération exportée'),
        findsOneWidget,
      );
      expect(controller.data.xp, 0);
    },
  );

  test(
    'web preview blocks navigation and loads while retaining the original editor string',
    () {
      const source =
          '<base href="https://example.test/"><meta http-equiv="Refresh" content="0;url=https://example.test/">'
          '<a href="https://example.test/">Link</a><p>Kept</p><script>untrusted()</script>';
      final output = html.parse(inertPreviewHtml(source));
      expect(output.querySelector('base'), isNull);
      expect(output.querySelector('a')!.attributes['href'], isNull);
      expect(
        output.head!.children.first.attributes['content'],
        contains("default-src 'none'"),
      );
      expect(
        output
            .querySelectorAll('meta')
            .any((e) => e.attributes['http-equiv']?.toLowerCase() == 'refresh'),
        isFalse,
      );
      expect(output.querySelector('p')!.text, 'Kept');
      expect(source, contains('href="https://example.test/"'));
    },
  );
}
