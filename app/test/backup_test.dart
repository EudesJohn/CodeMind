import 'dart:convert';
import 'package:code_libre/data/assessment.dart';
import 'package:code_libre/data/progress.dart';
import 'package:flutter_test/flutter_test.dart';
import 'progress_test.dart' show MemoryStorage;

void main() {
  test(
    'restore merges all work, preserves local conflicts and is idempotent',
    () async {
      final storage = MemoryStorage();
      final controller = LearningController(storage);
      await controller.complete('html-title');
      await controller.draft('local', 'garder');
      await controller.project('Site', '<h1>Local</h1>');
      await controller.saveProjectEvidence(
        'html-milestone-1',
        ProjectEvidence(
          notes: {'tests': 'essais locaux'},
          reviewNotes: 'Revue locale',
        ),
      );
      final incoming = ProgressData(
        xp: 40,
        completed: {'html-title', 'css-rule'},
        mistakes: {'html-title', 'react-state'},
        drafts: {'local': 'autre texte', 'nouveau': 'autre travail'},
        projects: {'Site': '<h1>Importé</h1>'},
        portfolios: {
          'html-milestone-1': ProjectEvidence(
            notes: {'tests': 'autres essais', 'contract': 'contrat importé'},
            reviewNotes: 'Revue importée',
          ),
        },
        daily: {
          '2026-12-05': ['html-title', 'css-rule'],
        },
        cards: {'debug'},
      );
      await controller.mergeBackup(incoming.encode());
      final once = controller.data.encode();
      await controller.mergeBackup(incoming.encode());
      expect(jsonDecode(controller.data.encode()), jsonDecode(once));
      final restarted = LearningController(storage);
      await restarted.load();
      expect(restarted.data.completed, {'html-title', 'css-rule'});
      expect(restarted.data.mistakes, {'react-state'});
      expect(restarted.data.drafts, {
        'local': 'garder',
        'nouveau': 'autre travail',
      });
      expect(restarted.data.projects['Site'], '<h1>Local</h1>');
      expect(restarted.data.projects['Site (restauré 1)'], '<h1>Importé</h1>');
      expect(restarted.data.portfolios['html-milestone-1']!.notes, {
        'tests': 'essais locaux',
        'contract': 'contrat importé',
      });
      expect(
        restarted.data.portfolios['html-milestone-1']!.reviewNotes,
        'Revue locale\n\nRevue importée',
      );
      expect(restarted.data.xp, 40);
      expect(restarted.data.cards, {'debug'});
    },
  );

  test('invalid or unwritable restore cannot replace local data', () async {
    final storage = MemoryStorage();
    final controller = LearningController(storage);
    await controller.draft('important', 'travail');
    final before = storage.value;
    expect(() => controller.mergeBackup('{invalide'), throwsFormatException);
    expect(
      () => controller.mergeBackup('{"version":999}'),
      throwsFormatException,
    );
    expect(
      () => controller.mergeBackup('{"version":1,"xp":-1}'),
      throwsFormatException,
    );
    expect(storage.value, before);
    storage.failNext = true;
    await expectLater(
      controller.mergeBackup(
        ProgressData(drafts: {'nouveau': 'test'}).encode(),
      ),
      throwsStateError,
    );
    expect(controller.data.drafts, {'important': 'travail'});
    expect(storage.value, before);
  });
}
