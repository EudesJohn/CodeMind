import 'package:code_libre/data/progress.dart';
import 'package:integration_test/integration_test.dart';
import 'package:flutter_test/flutter_test.dart';
import '../test/editor_audit_scenarios.dart';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  if (!const bool.fromEnvironment('EDITOR_AUDIT_ISOLATED')) {
    throw StateError(
      'Les essais doivent utiliser le paquet Android séparé .editor_audit.',
    );
  }
  const selection = String.fromEnvironment('EDITOR_AUDIT_COURSES');
  var convertedSurface = false;
  final passed = registerEditorAudit(
    onDevice: true,
    backingStorage: DeviceStorage.new,
    courseIds: selection.isEmpty ? null : selection.split(',').toSet(),
    capture: (name, tester) async {
      if (!convertedSurface) {
        await binding.convertFlutterSurfaceToImage();
        convertedSurface = true;
      }
      await tester.pumpAndSettle();
      await binding.takeScreenshot(name);
    },
  );
  tearDownAll(() {
    binding.reportData ??= {};
    binding.reportData!['editorAudit'] = passed;
  });
}
