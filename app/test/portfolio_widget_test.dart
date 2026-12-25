import 'package:code_libre/data/assessment.dart';
import 'package:code_libre/data/progress.dart';
import 'package:code_libre/main.dart';
import 'package:code_libre/data/manuals.dart';
import 'package:code_libre/ui/professional_portfolio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'learning_helpers.dart';
import 'progress_test.dart' show MemoryStorage;

void main() {
  setUpAll(() => ManualCatalog.load(reload: true));
  testWidgets(
    'outline reaches projects, edits, saves, reloads and exports at phone width',
    (tester) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      String? clipboard;
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (call) async {
          if (call.method == 'Clipboard.setData') {
            clipboard = (call.arguments as Map)['text'] as String;
          }
          return null;
        },
      );
      addTearDown(
        () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          SystemChannels.platform,
          null,
        ),
      );
      final storage = MemoryStorage();
      final controller = LearningController(storage);
      await controller.selectCourse('react');
      await tester.pumpWidget(CodeLibreApp(controller: controller));
      await tester.pumpAndSettle();
      await showInList(
        tester,
        find.byKey(const Key('course-outline')),
        'home-path',
      );
      await tester.tap(find.byKey(const Key('course-outline')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('outline-portfolio')));
      await tester.pumpAndSettle();
      expect(find.byType(ProfessionalPortfolioScreen), findsOneWidget);
      final project = capstoneProjectsById['react-milestone-1']!;
      await showInList(
        tester,
        find.byKey(Key('project-${project.id}')),
        'portfolio-list',
      );
      await tester.tap(find.byKey(Key('project-${project.id}')));
      await tester.pumpAndSettle();
      await showInList(
        tester,
        find.byKey(const Key('evidence-contract')),
        'project-evidence-list',
      );
      await tester.enterText(
        find.byKey(const Key('evidence-contract')),
        'Contrat personnel avec deux cas et leurs résultats.',
      );
      await showInList(
        tester,
        find.byKey(const Key('export-project-evidence')),
        'project-evidence-list',
      );
      await tester.tap(find.byKey(const Key('export-project-evidence')));
      await tester.pumpAndSettle();
      expect(clipboard, contains('Contrat personnel'));
      expect(clipboard, contains('Preuve à compléter.'));
      expect(controller.data.completed, isEmpty);
      expect(controller.data.xp, 0);
      final restarted = LearningController(storage);
      await restarted.load();
      expect(
        restarted.data.portfolios[project.id]!.notes['contract'],
        contains('Contrat personnel'),
      );
      await tester.tap(find.byTooltip('Fermer et sauvegarder'));
      await tester.pumpAndSettle();
      await showInList(
        tester,
        find.byKey(Key('project-${project.id}')),
        'portfolio-list',
      );
      await tester.tap(find.byKey(Key('project-${project.id}')));
      await tester.pumpAndSettle();
      await showInList(
        tester,
        find.byKey(const Key('evidence-contract')),
        'project-evidence-list',
      );
      expect(
        tester
            .widget<TextField>(find.byKey(const Key('evidence-contract')))
            .controller!
            .text,
        contains('Contrat personnel'),
      );
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('a failed save prevents leaving and the draft survives a retry', (
    tester,
  ) async {
    final storage = MemoryStorage();
    final controller = LearningController(storage);
    final project = capstoneProjectsById['html-milestone-1']!;
    await tester.pumpWidget(CodeLibreApp(controller: controller));
    Navigator.of(tester.element(find.byType(Scaffold).first)).push(
      MaterialPageRoute<void>(
        builder: (_) =>
            ProjectEvidenceScreen(project: project, controller: controller),
      ),
    );
    await tester.pumpAndSettle();
    await showInList(
      tester,
      find.byKey(const Key('evidence-contract')),
      'project-evidence-list',
    );
    await tester.enterText(
      find.byKey(const Key('evidence-contract')),
      'Brouillon de preuve à conserver',
    );
    storage.failNext = true;
    await tester.tap(find.byTooltip('Fermer et sauvegarder'));
    await tester.pumpAndSettle();
    expect(find.byType(ProjectEvidenceScreen), findsOneWidget);
    expect(controller.data.portfolios, isEmpty);
    await tester.tap(find.byTooltip('Fermer et sauvegarder'));
    await tester.pumpAndSettle();
    expect(find.byType(ProjectEvidenceScreen), findsNothing);
    final restarted = LearningController(storage);
    await restarted.load();
    expect(
      restarted.data.portfolios[project.id]!.notes['contract'],
      'Brouillon de preuve à conserver',
    );
    expect(tester.takeException(), isNull);
  });
}
