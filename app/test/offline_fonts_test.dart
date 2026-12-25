import 'package:code_libre/data/font_licenses.dart';
import 'package:code_libre/data/progress.dart';
import 'package:code_libre/data/supplied_documents.dart';
import 'package:code_libre/ui/home.dart';
import 'package:code_libre/ui/manuals_screen.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'learning_helpers.dart';
import 'progress_test.dart' show MemoryStorage;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  // Cache the document index before navigating under the widget's fake clock.
  setUpAll(() => SuppliedDocuments.load());
  // Keep the SDK's isolate-based licence collector outside fake-async UI tests.
  setUp(LicenseRegistry.reset);
  tearDown(LicenseRegistry.reset);

  test('the original font licences are bundled and registered', () async {
    registerFontLicenses();
    final licenses = await LicenseRegistry.licenses.toList();
    for (final font in [
      'Roboto',
      'Noto Sans',
      'Noto Sans Symbols',
      'Noto Sans Symbols 2',
      'Noto Emoji',
      'Noto Sans JP',
    ]) {
      final license = licenses.singleWhere(
        (entry) => entry.packages.contains(font),
      );
      final text = license.paragraphs
          .map((paragraph) => paragraph.text)
          .join('\n');
      expect(
        text,
        contains(font == 'Roboto' ? 'Apache License' : 'SIL OPEN FONT LICENSE'),
      );
    }
  });

  testWidgets(
    'bundled font licences can be opened from the course Documentation',
    (tester) async {
      final controller = LearningController(MemoryStorage());
      await controller.selectCourse('python');
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(body: PathScreen(controller: controller)),
        ),
      );
      await tester.pumpAndSettle();
      final outline = find.byKey(const Key('course-outline'));
      await showInList(tester, outline, 'home-path');
      await tester.tap(outline);
      await tester.pumpAndSettle();
      final documentation = find.byKey(const Key('outline-manual-path'));
      await showInList(tester, documentation, 'outline-lessons');
      await tester.tap(documentation);
      await tester.pump();
      await tester.runAsync(() => SuppliedDocuments.load());
      await tester.pumpAndSettle();
      expect(find.byType(CourseDocumentationScreen), findsOneWidget);
      final licenses = find.byKey(const Key('app-licenses'));
      await showInList(tester, licenses, 'course-documentation-content');
      await tester.tap(licenses);
      await tester.pumpAndSettle();
      expect(find.byType(LicensePage), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}
