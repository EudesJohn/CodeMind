import 'dart:convert';

import 'package:code_libre/data/catalog.dart';
import 'package:code_libre/data/progress.dart';
import 'package:code_libre/platform/code_runner_types.dart';
import 'package:flutter_test/flutter_test.dart';

import 'course_foundations_test.dart' show reviewedFoundationPrefix;

// Identifiers published before the 0.10 additions. New lessons can be inserted,
// but an old save must still address the same activities in the same order.
const _publishedTopics = <String, String>{
  'sqlite':
      'introduction environnement table select filtrer totaux relations transaction',
  'postgresql':
      'introduction environnement table inserer-lire filtre-bilan relations transactions',
  'r': 'introduction environnement vecteurs absences tableau graphique',
  'excel':
      'introduction environnement contenu-format formules references somme tableau-filtre',
  'power-bi':
      'introduction environnement grain-types power-query premier-visuel mesure contexte-filtre relations',
  'machine-learning':
      'introduction environnement nombres listes-tableaux separation reference modele erreur pipeline',
  'ai-prompts':
      'introduction environnement tache-contexte exemples format-validation evaluer-frontieres',
  'terminal': 'introduction environnement chemins fichier variables pipeline',
  'git':
      'introduction environnement initialiser fichier-status index commit-historique branche',
  'docker':
      'introduction environnement premier-conteneur observer dockerfile ports volume',
  'kubernetes':
      'introduction environnement application-conteneur cluster deployment observer-pods service copies',
  'ai-engineering':
      'introduction environnement valeurs collections fonction construire-prompt recherche-locale api valider erreurs',
  'chemistry':
      'introduction environnement mesures atomes formules mole equilibrer',
  'physics':
      'introduction environnement incertitude position vitesse acceleration forces energie',
  'cybersecurity':
      'introduction environnement frontieres identite autorisation session texte-donnees reprise',
  'plc':
      'introduction environnement variables cycle logique front temporisation',
  'powershell':
      'introduction environnement decouverte variables fichiers objets filtrer json',
  'pyspark':
      'introduction environnement python-nombres python-lignes session dataframe-schema selection-filtre paresse-actions groupes sql ecrire-relire',
};

class _SavedAppliedProgress implements ProgressStorage {
  _SavedAppliedProgress(this.value);
  String value;
  int writes = 0;

  @override
  Future<String?> read() async => value;

  @override
  Future<void> write(String source) async {
    value = source;
    writes++;
  }
}

void main() {
  test('published applied activities remain addressable and ordered', () {
    expect(appliedFoundationTopics.keys, orderedEquals(_publishedTopics.keys));
    for (final entry in _publishedTopics.entries) {
      final oldIds = entry.value.split(' ');
      final topics = appliedFoundationTopics[entry.key]!;
      final ids = topics.map((topic) => topic.id).toList();
      expect(ids.first, 'introduction', reason: entry.key);
      expect(ids.toSet(), hasLength(ids.length), reason: entry.key);
      expect(
        ids.where(oldIds.contains),
        orderedEquals(oldIds),
        reason: entry.key,
      );
      for (final id in oldIds) {
        expect(lessonsById, contains('${entry.key}-zero-$id'));
      }
      final expectedPrefix = reviewedFoundationPrefix(
        entry.key,
        ids.map((id) => '${entry.key}-zero-$id'),
      );
      expect(
        coursesById[entry.key]!.lessons
            .take(expectedPrefix.length)
            .map((l) => l.id),
        orderedEquals(expectedPrefix),
      );
    }
  });

  test('external workshops keep their execution boundary', () {
    for (final topic in appliedFoundationTopics['sqlite']!.skip(1)) {
      expect(topic.language, 'SQLite', reason: topic.id);
      expect(codeRunnerCapability(topic.language).supported, isTrue);
      final source = topic.starter.isEmpty ? topic.example : topic.starter;
      expect(
        RegExp(r'^\s*(?:sqlite3\b|\.)', multiLine: true).hasMatch(source),
        isFalse,
        reason: topic.id,
      );
    }
    for (final courseId in [
      'postgresql',
      'git',
      'docker',
      'kubernetes',
      'powershell',
      'excel',
      'power-bi',
    ]) {
      for (final topic in appliedFoundationTopics[courseId]!) {
        expect(
          codeRunnerCapability(topic.language).supported,
          isFalse,
          reason: '$courseId/${topic.id}',
        );
      }
    }
  });

  test('older backups keep XP and find new lessons', () async {
    final completed = <String>[
      for (final entry in _publishedTopics.entries)
        for (final id in entry.value.split(' ')) '${entry.key}-zero-$id',
    ];
    final storage = _SavedAppliedProgress(
      jsonEncode({
        'version': 1,
        'course': 'sqlite',
        'xp': 2760,
        'completed': completed,
        'drafts': {'sqlite-zero-transaction:practice': 'Mon essai conserve'},
        'sourceBookmarks': ['sqlite-manual-610574b1bbd03ba274b1'],
        'sourceNotes': {'sqlite-manual-610574b1bbd03ba274b1': 'Ma note'},
      }),
    );
    final controller = LearningController(storage);
    addTearDown(controller.dispose);
    await controller.load();
    expect(storage.writes, 0);
    expect(controller.data.completed, unorderedEquals(completed));
    expect(controller.data.xp, 2760);
    expect(
      controller.data.drafts['sqlite-zero-transaction:practice'],
      'Mon essai conserve',
    );
    expect(controller.data.sourceNotes.values, contains('Ma note'));
    for (final entry in _publishedTopics.entries) {
      final old = entry.value.split(' ');
      final added = appliedFoundationTopics[entry.key]!.where(
        (topic) => !old.contains(topic.id),
      );
      if (added.isEmpty) continue;
      final next = controller.nextLessonAfter('${entry.key}-zero-${old.last}');
      expect(
        next?.lesson.id,
        '${entry.key}-zero-${added.first.id}',
        reason: entry.key,
      );
      for (final topic in added) {
        expect(
          controller.data.completed,
          isNot(contains('${entry.key}-zero-${topic.id}')),
        );
      }
    }
    await controller.complete('sqlite-zero-introduction');
    final reloaded = ProgressData.decode(storage.value);
    expect(reloaded.xp, 2760);
    expect(reloaded.completed, unorderedEquals(completed));
    expect(reloaded.drafts, controller.data.drafts);
    expect(reloaded.sourceBookmarks, controller.data.sourceBookmarks);
    expect(reloaded.sourceNotes, controller.data.sourceNotes);
  });
}
