import 'dart:convert';
import 'dart:io';

import 'package:code_libre/data/catalog.dart';
import 'package:code_libre/data/progress.dart';
import 'package:code_libre/platform/code_runner_types.dart';
import 'package:flutter_test/flutter_test.dart';

import 'course_foundations_test.dart' show reviewedFoundationPrefix;

// This fixture predates this progression review, including all twenty earlier
// 0.10 additions. Run from app/, as for the repository's other Flutter tests.
const _evidence = '../evidence/progression-0.10/applied';
const _releaseEvidence = '../evidence/course-completion-0.12/applied';
final _releaseCorrections =
    (jsonDecode(
              File(
                '$_releaseEvidence/field-corrections.json',
              ).readAsStringSync(),
            )
            as List)
        .cast<Map<String, dynamic>>();
const _codesysEnvironmentReferences = [
  'https://content.helpme-codesys.com/en/CODESYS%20Development%20System/_cds_creating_standard_project.html',
  'https://content.helpme-codesys.com/en/CODESYS%20Development%20System/_cds_cmd_simulation.html',
  'https://content.helpme-codesys.com/en/CODESYS%20Development%20System/_cds_testing_in_simulation_mode.html',
];
const _qaSuffixes = <String, Map<String, String>>{
  'sqlite/integrite': {
    'walkthrough':
        ' Pour l’essai suivant, UPDATE jeux_controles désigne la table à modifier ; SET exemplaires = -1 demande d’attribuer -1 à sa colonne exemplaires ; WHERE id = 1 limite cette écriture au jeu 1. Dans SET, = donne la nouvelle valeur ; dans WHERE, = compare l’identifiant. Sans WHERE, toutes les lignes seraient visées. Le CHECK doit refuser cette quantité négative.',
  },
  'power-bi/erreur-conversion': {
    'task':
        ' Enregistre controle-ventes.pbix pour garder cet exercice, puis utilise Fichier → Ouvrir pour revenir à fete.pbix, créé au début du parcours. Dans la vue Table, vérifie que Ventes possède les colonnes Produit et Quantite et les trois ventes Jus 2, Eau 1, Jus 3 avant de poursuivre. SaisieControle ne contient pas Produit et ne sert pas au graphique suivant.',
  },
};
const _qaPrefixes = <String, Map<String, String>>{
  'power-bi/premier-visuel': {
    'explanation':
        'Pour ce graphique, ouvre fete.pbix avec Fichier → Ouvrir si controle-ventes.pbix est encore actif ; conserve ce dernier fichier comme exercice séparé. Dans la vue Table de fete.pbix, vérifie Ventes, ses colonnes Produit et Quantite et ses trois ventes Jus 2, Eau 1, Jus 3. ',
  },
};

Map<String, dynamic> _afterQa(String course, Map<String, dynamic> published) {
  final expected = {...published};
  final key = '$course/${published['id']}';
  for (final field in (_qaSuffixes[key] ?? <String, String>{}).entries) {
    expected[field.key] = '${published[field.key]}${field.value}';
  }
  for (final field in (_qaPrefixes[key] ?? <String, String>{}).entries) {
    expected[field.key] = '${field.value}${published[field.key]}';
  }
  if (key == 'plc/environnement') {
    expected['documentTopics'] = _codesysEnvironmentReferences;
  }
  for (final correction in _releaseCorrections.where(
    (row) => '${row['course']}/${row['id']}' == key,
  )) {
    expected[correction['field'] as String] = correction['after'];
  }
  // Exact reference corrections integrated on 7 December. All other fields of
  // each historical topic remain compared, including every example and task.
  final references = _integratedReferenceCorrections[key];
  if (references != null) expected['documentTopics'] = references;
  return expected;
}

const _integratedReferenceCorrections = <String, List<String>>{
  'ai-prompts/introduction': ['openai-prompting-88670eba8fe52a890e02'],
  'ai-prompts/format-validation': [
    'openai-cookbook-43b4edb7cb8a6378cc7f',
    'openai-cookbook-a3daf5656a0dfc8cc4cc',
  ],
  'docker/introduction': [
    'docker-manual-6909c91d8494533dd1eb',
    'https://docs.docker.com/engine/containers/run/',
  ],
  'docker/environnement': [
    'docker-start-bbe447ce9c18a4eacc49',
    'docker-manual: docker container run / Description',
    'professional_curriculum: Images et conteneurs',
  ],
  'docker/premier-conteneur': [
    'docker-manual: docker container run / Description',
    'docker-manual: docker container run / Options',
    'docker-start-c889c556e578f480e336',
  ],
  'docker/volume': [
    'docker-manual: docker container run / Add bind mounts or volumes using the --mount flag',
    'docker-manual-6909c91d8494533dd1eb',
    'docker-manual-6b69a4846d93a6963700',
    'professional_curriculum: Volumes et persistance',
  ],
  'kubernetes/application-conteneur': [
    'docker-start-5a85a3f9179f3dbd1335',
    'docker-manual: docker container run / Publish or expose port (-p, --expose)',
    'kubernetes-manual: Pods de Kubernetes',
  ],
};

const _newTopics = <String, String>{
  'sqlite': 'retrait-conditionnel supprimer-cible',
  'postgresql': 'transaction-en-erreur sauvegarde-relue',
  'r': 'selection-controlee import-csv',
  'excel': 'division-controlee',
  'power-bi': 'erreur-conversion',
  'machine-learning': 'tester-mesure experience-rejouable',
  'ai-prompts': 'journal-comparaison',
  'terminal': 'statut-flux pipeline-erreur',
  'git': 'retirer-selection',
  'docker': 'copie-volume-verifiee',
  'kubernetes': 'retour-deploiement',
  'ai-engineering': 'tests-recherche decoder-contrat-json',
  'chemistry':
      'configuration-electronique electrons-valence lewis-molecules concentration reactif-limitant',
  'physics':
      'confronter-modele travail-bilan temperature-transfert chaleur-massique courant-tension-resistance loi-ohm',
  'cybersecurity': 'tests-regle-acces',
  'plc': 'arret-prioritaire',
  'powershell': 'copie-empreinte',
  'pyspark': 'tester-resultat',
};

// Only these reference lists and the explicit QA text fields above may change.
// All other existing data must remain identical to the initial snapshot.
const _referenceCorrections = <String, List<String>>{
  'sqlite/transaction': [
    'sqlite-manual-81638b22c6453547caaf',
    'sqlite-manual-0a657f325e9ec8cf4d9e',
    'https://www.sqlite.org/lang_update.html',
  ],
  'postgresql/transactions': ['postgresql-manual-02a492d4825a5df26dea'],
  'r/vecteurs': [
    'r-intro-f5d0336c45a9ee8be86a',
    'r-intro-5cf856759651be99fe84',
  ],
  'r/absences': ['r-intro-7cc0c61366907ac5a13c'],
  'r/tableau': ['r-intro-1ad754a93a136ebc2c70', 'r-intro-6d5f7ddba40b3e01a7f7'],
  'ai-prompts/evaluer-frontieres': [
    'https://platform.openai.com/docs/guides/evaluation-best-practices',
  ],
  'ai-engineering/valider': [
    'https://platform.openai.com/docs/guides/evaluation-best-practices',
  ],
  'ai-engineering/erreurs': [
    'python-manual-3e8ef1fd3c0c5fd9bba9',
    'https://github.com/openai/openai-python#handling-errors',
  ],
  'physics/vitesse': ['physics-book-aa83a3163321839d9cc7'],
  'physics/energie': ['physics-book-1bef33ef0e6b76080373'],
  'cybersecurity/autorisation': [
    'https://cheatsheetseries.owasp.org/cheatsheets/Authorization_Cheat_Sheet.html',
  ],
  'plc/temporisation': [
    'https://content.helpme-codesys.com/en/libs/Standard/Current/Timer/TON.html',
  ],
  'plc/environnement': _codesysEnvironmentReferences,
  'powershell/json': [
    'https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.utility/convertto-json?view=powershell-7.5',
    'https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.utility/convertfrom-json?view=powershell-7.5',
  ],
};

Map<String, Object?> _snapshot(FoundationTopic topic) => {
  'id': topic.id,
  'title': topic.title,
  'explanation': topic.explanation,
  'example': topic.example,
  'walkthrough': topic.walkthrough,
  'task': topic.task,
  'question': topic.question,
  'answers': topic.answers,
  'correct': topic.correct,
  'feedback': topic.feedback,
  'documentTopics': topic.documentTopics,
  'language': topic.language,
  'starter': topic.starter,
  'solution': topic.solution,
  'checks': [
    for (final check in topic.checks)
      {'label': check.label, 'pattern': check.pattern},
  ],
};

class _ProgressStorage implements ProgressStorage {
  _ProgressStorage(this.value);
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
  final before =
      jsonDecode(File('$_evidence/before.json').readAsStringSync())
          as Map<String, dynamic>;

  test(
    'progression preserves every published topic and its non-reference data',
    () {
      expect(appliedFoundationTopics.keys, orderedEquals(before.keys));
      for (final entry in before.entries) {
        final old = (entry.value as List).cast<Map<String, dynamic>>();
        final oldIds = old.map((topic) => topic['id'] as String).toList();
        final current = appliedFoundationTopics[entry.key]!;
        final ids = current.map((topic) => topic.id).toList();
        expect(ids.first, 'introduction');
        expect(ids.toSet(), hasLength(ids.length));
        expect(
          ids.where(oldIds.contains),
          orderedEquals(oldIds),
          reason: entry.key,
        );
        expect(
          ids.where((id) => !oldIds.contains(id)),
          orderedEquals(_newTopics[entry.key]!.split(' ')),
          reason: entry.key,
        );
        for (final published in old) {
          final topic = current.firstWhere(
            (item) => item.id == published['id'],
          );
          final expected = _afterQa(entry.key, published);
          final correction = _referenceCorrections['${entry.key}/${topic.id}'];
          if (correction != null) expected['documentTopics'] = correction;
          expect(
            _snapshot(topic),
            expected,
            reason: '${entry.key}/${topic.id}',
          );
        }
        final fullIds = ids.map((id) => '${entry.key}-zero-$id');
        final expectedPrefix = reviewedFoundationPrefix(entry.key, fullIds);
        expect(
          coursesById[entry.key]!.lessons
              .take(expectedPrefix.length)
              .map((lesson) => lesson.id),
          orderedEquals(expectedPrefix),
        );
        expect(fullIds.every(lessonsById.containsKey), isTrue);
      }
    },
  );

  test('QA and final corrections preserve the other fields of 184 topics', () {
    expect(
      _releaseCorrections.map(
        (row) => '${row['course']}/${row['id']}.${row['field']}',
      ),
      unorderedEquals([
        'plc/introduction.documentTopics',
        'plc/front.documentTopics',
        'pyspark/environnement.documentTopics',
        'pyspark/environnement.explanation',
        'pyspark/environnement.task',
        'pyspark/environnement.walkthrough',
      ]),
    );
    final stable =
        jsonDecode(File('$_evidence/before-qa.json').readAsStringSync())
            as Map<String, dynamic>;
    expect(appliedFoundationTopics.keys, orderedEquals(stable.keys));
    for (final entry in stable.entries) {
      final old = (entry.value as List).cast<Map<String, dynamic>>();
      final current = appliedFoundationTopics[entry.key]!;
      final oldIds = old.map((row) => row['id']).toSet();
      expect(
        current.map((topic) => topic.id).where(oldIds.contains),
        orderedEquals(old.map((row) => row['id'])),
      );
      for (final published in old) {
        final topic = current.singleWhere(
          (topic) => topic.id == published['id'],
        );
        expect(
          _snapshot(topic),
          _afterQa(entry.key, published),
          reason: '${entry.key}/${topic.id}',
        );
      }
    }
  });

  test('new and corrected references identify passages actually consulted', () {
    final localIds =
        (jsonDecode(File('$_evidence/read-passages.json').readAsStringSync())
                as List)
            .map((row) => (row as Map)['id'] as String)
            .toSet();
    final urls =
        (jsonDecode(File('$_evidence/official-sources.json').readAsStringSync())
                as List)
            .where((row) => (row as Map)['status'] == 200)
            .map((row) => (row as Map)['url'] as String)
            .toSet();
    for (final row
        in jsonDecode(
              File(
                '$_releaseEvidence/official-sources.json',
              ).readAsStringSync(),
            )
            as List) {
      expect(row['status'], 200);
      final page = Uri.parse(row['url'] as String);
      urls.add(page.toString());
      urls.addAll([
        for (final anchor in row['anchorIds'] as List)
          page.replace(fragment: anchor as String).toString(),
      ]);
    }
    final manuals = <String, Map<String, dynamic>>{};
    for (final entry in appliedFoundationTopics.entries) {
      final added = _newTopics[entry.key]!.split(' ');
      for (final topic in entry.value.where(
        (topic) =>
            added.contains(topic.id) ||
            _referenceCorrections.containsKey('${entry.key}/${topic.id}') ||
            _releaseCorrections.any(
              (row) => row['course'] == entry.key && row['id'] == topic.id,
            ),
      )) {
        expect(topic.documentTopics, isNotEmpty);
        for (final locator in topic.documentTopics) {
          if (locator.startsWith('https://')) {
            final uri = Uri.parse(locator);
            expect(uri.hasAuthority, isTrue);
            expect(urls, contains(locator));
          } else {
            expect(localIds, contains(locator));
            final manualId = locator.replaceFirst(
              RegExp(r'-[a-f0-9]{20}(?:-\d+)?$'),
              '',
            );
            final manual = manuals.putIfAbsent(manualId, () {
              final source = File(
                'assets/manuals/$manualId.json',
              ).readAsStringSync();
              return jsonDecode(source) as Map<String, dynamic>;
            });
            expect(
              (manual['sections'] as List).any(
                (row) => (row as Map)['id'] == locator,
              ),
              isTrue,
              reason: locator,
            );
          }
        }
        expect(topic.answers.toSet(), hasLength(3));
        expect(topic.correct, inInclusiveRange(0, 2));
        expect(topic.example.trim(), isNotEmpty);
        expect(topic.task.trim(), isNotEmpty);
        expect(topic.feedback.trim(), isNotEmpty);
      }
    }
  });

  test('SQL and external tools keep their actual execution boundary', () {
    for (final topic in appliedFoundationTopics['sqlite']!.skip(1)) {
      expect(topic.language, 'SQLite');
      expect(codeRunnerCapability(topic.language).supported, isTrue);
      final source = topic.starter.isEmpty ? topic.example : topic.starter;
      expect(
        RegExp(r'^\s*(?:sqlite3\b|\.)', multiLine: true).hasMatch(source),
        isFalse,
      );
    }
    for (final id in [
      'postgresql',
      'git',
      'docker',
      'kubernetes',
      'powershell',
      'excel',
      'power-bi',
      'r',
      'plc',
    ]) {
      for (final topic in appliedFoundationTopics[id]!) {
        expect(
          codeRunnerCapability(topic.language).supported,
          isFalse,
          reason: '$id/${topic.id}',
        );
      }
    }
  });

  test(
    'a 0.10 backup resumes new lessons without losing or awarding old work',
    () async {
      final completed = <String>[
        for (final entry in before.entries)
          for (final row in entry.value as List)
            '${entry.key}-zero-${(row as Map)['id']}',
      ];
      final storage = _ProgressStorage(
        jsonEncode({
          'version': 1,
          'course': 'sqlite',
          'xp': 3160,
          'completed': completed,
          'drafts': {
            'sqlite-zero-transaction:practice': 'Mon essai SQL conserve',
          },
          'projects': {'Carnet': 'Mon projet conserve'},
          'sourceBookmarks': ['sqlite-manual-81638b22c6453547caaf'],
          'sourceNotes': {
            'sqlite-manual-81638b22c6453547caaf': 'Ma lecture conservee',
          },
          'documentReads': ['lecture-conservee'],
        }),
      );
      final controller = LearningController(
        storage,
        clock: () => DateTime(2026, 12, 6),
      );
      addTearDown(controller.dispose);
      await controller.load();
      expect(storage.writes, 0);
      expect(controller.data.xp, 3160);
      expect(controller.data.completed, unorderedEquals(completed));
      for (final entry in before.entries) {
        final old = entry.value as List;
        final last = '${entry.key}-zero-${(old.last as Map)['id']}';
        expect(
          controller.nextLessonAfter(last)?.lesson.id,
          entry.key == 'machine-learning'
              ? 'machine-learning-v3-linear-combination'
              : '${entry.key}-zero-${_newTopics[entry.key]!.split(' ').first}',
        );
      }
      expect(
        controller.data.completed,
        isNot(contains('machine-learning-v3-linear-combination')),
      );
      expect(
        controller.data.completed,
        isNot(contains('machine-learning-v3-training-scale')),
      );
      final first = 'sqlite-zero-${_newTopics['sqlite']!.split(' ').first}';
      expect(controller.data.completed, isNot(contains(first)));
      await controller.complete('sqlite-zero-introduction');
      expect(controller.data.xp, 3160);
      await controller.draft('$first:practice', 'Mes resultats observes');
      await controller.complete(first);
      expect(controller.data.xp, 3180);
      await controller.complete(first);
      expect(controller.data.xp, 3180);
      final reloaded = LearningController(_ProgressStorage(storage.value));
      addTearDown(reloaded.dispose);
      await reloaded.load();
      expect(reloaded.data.completed, unorderedEquals([...completed, first]));
      expect(
        reloaded.data.drafts['sqlite-zero-transaction:practice'],
        'Mon essai SQL conserve',
      );
      expect(reloaded.data.drafts['$first:practice'], 'Mes resultats observes');
      expect(reloaded.data.projects['Carnet'], 'Mon projet conserve');
      expect(
        reloaded.data.sourceNotes.values,
        contains('Ma lecture conservee'),
      );
      expect(
        reloaded.data.sourceBookmarks,
        contains('sqlite-manual-81638b22c6453547caaf'),
      );
      expect(reloaded.data.documentReads, contains('lecture-conservee'));
      expect(
        reloaded.nextLessonAfter(first)?.lesson.id,
        'sqlite-zero-supprimer-cible',
      );
      expect(reloaded.data.xp, 3180);
    },
  );
}
