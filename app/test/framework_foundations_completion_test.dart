import 'dart:convert';
import 'dart:io';

import 'package:code_libre/data/catalog.dart';
import 'package:code_libre/data/progress.dart';
import 'package:flutter_test/flutter_test.dart';

// Snapshot of the 178 published foundation IDs at the start of this pass.
// It protects addresses used by drafts, completed activities and backups.
const _published = <String, String>{
  'html': 'introduction environnement elements listes liens regions formulaire',
  'css':
      'introduction environnement regles classes-cascade boites flexbox responsive',
  'php':
      'introduction terminal-fichiers environnement html diagnostic valeurs-variables conditions fonctions tableaux-associatifs cle-optionnelle verifier-texte echappement-html formulaire-html requete-get texte-non-vide formulaire-post post-validation',
  'react':
      'introduction environnement html javascript-valeurs fonctions composant-jsx props evenements etat listes-conditions',
  'nextjs':
      'introduction environnement web-html javascript react-jsx composant-props routes layout-navigation client-etat',
  'django':
      'introduction terminal-fichiers environnement python-valeurs python-erreurs python-conditions-boucles python-fonctions-imports python-arguments python-classes web-html-http environnement-virtuel projet application vue route gabarit modele-orm migrations donnees-shell liste-depuis-base liste-gabarit',
  'angular':
      'introduction environnement html javascript typescript-classe composant signal-evenement condition-liste',
  'vue':
      'introduction environnement html javascript reactivite clic saisie-condition',
  'nodejs':
      'introduction environnement javascript-valeurs fonctions-modules fichier-asynchrone http-html serveur',
  'aspnet-core':
      'introduction environnement csharp-valeurs fonctions http-html premiere-route reponse-html json-route',
  'tailwindcss':
      'introduction environnement html-css utilitaires disposition responsive etats',
  'swiftui':
      'introduction environnement swift-valeurs fonctions-structures vue disposition etat-bouton liaison-saisie',
  'flutter':
      'introduction environnement dart-valeurs dart-fonctions-classes dart-fonctions-callbacks premiers-widgets widget-personnalise disposition etat saisie',
  'unity':
      'introduction environnement scene-coordonnees premier-script csharp-valeurs-fonctions mouvement-temps physique-contact prefab',
  'godot':
      'introduction environnement image-coordonnees script valeurs-fonctions mouvement entrees signal-bouton',
  'gdscript':
      'introduction environnement noeud-coordonnees valeurs-types fonctions conditions tableaux-boucles mouvement-entree',
  'pygame':
      'introduction environnement python python-conditions python-boucles fenetre-boucle coordonnees-dessin temps-mouvement clavier collision',
  'roblox':
      'introduction environnement espace-objets valeurs script-parent fonctions conditions clic-evenement contact-unique',
  'arduino':
      'introduction environnement cycle-fonctions clignotement variables-fonction serie conditions bouton temps-sans-blocage',
};

const _inserted = <String, List<String>>{
  'php': ['tableaux-boucles', 'projet-local'],
  'react': ['environnement-local', 'saisie-controlee', 'projet-local'],
  'nextjs': ['compteur-parametrable', 'projet-local'],
  'django': ['projet-local', 'tests-http'],
  'angular': ['saisie', 'projet-local'],
  'flutter': ['dart-listes-boucles', 'projet-local'],
};

class _Storage implements ProgressStorage {
  _Storage(this.value);
  String value;
  int writes = 0;

  @override
  Future<String?> read() async => value;

  @override
  Future<void> write(String next) async {
    writes++;
    value = next;
  }
}

void main() {
  test('all 178 published addresses keep their relative order', () {
    expect(frameworkFoundationTopics.keys, orderedEquals(_published.keys));
    for (final entry in _published.entries) {
      final previous = entry.value.split(' ');
      final current = frameworkFoundationTopics[entry.key]!
          .map((topic) => topic.id)
          .toList();
      expect(current.toSet().length, current.length, reason: entry.key);
      expect(current.where(previous.contains), orderedEquals(previous));
      for (final id in previous) {
        expect(lessonsById['${entry.key}-zero-$id'], isNotNull);
      }
    }
  });

  test('new projects follow their own local prerequisites', () {
    void before(String course, String prerequisite, String use) {
      final topics = frameworkFoundationTopics[course]!;
      final first = topics.indexWhere((topic) => topic.id == prerequisite);
      final second = topics.indexWhere((topic) => topic.id == use);
      expect(first, greaterThanOrEqualTo(0), reason: '$course/$prerequisite');
      expect(second, greaterThan(first), reason: '$course/$use');
    }

    before('php', 'echappement-html', 'tableaux-boucles');
    before('php', 'post-validation', 'projet-local');
    before('react', 'environnement', 'environnement-local');
    before('react', 'environnement-local', 'saisie-controlee');
    before('react', 'etat', 'saisie-controlee');
    before('react', 'props', 'projet-local');
    before('react', 'saisie-controlee', 'projet-local');
    before('nextjs', 'client-etat', 'compteur-parametrable');
    before('nextjs', 'compteur-parametrable', 'projet-local');
    before('django', 'liste-gabarit', 'projet-local');
    before('django', 'projet-local', 'tests-http');
    before('angular', 'signal-evenement', 'saisie');
    before('angular', 'saisie', 'projet-local');
    before('flutter', 'dart-fonctions-callbacks', 'dart-listes-boucles');
    before('flutter', 'dart-listes-boucles', 'projet-local');
    before('flutter', 'saisie', 'projet-local');
  });

  test(
    'new references resolve to real local passages or precise official URLs',
    () {
      final anchors = <String>{};
      for (final manual in [
        'php-manual',
        'react-learn',
        'nextjs-manual',
        'django-manual',
        'angular-manual',
        'flutter-manual',
        'dart-language',
        'mdn-html',
        'mdn-js-guide',
      ]) {
        final index =
            jsonDecode(File('assets/manuals/$manual.json').readAsStringSync())
                as Map<String, dynamic>;
        for (final section in index['sections'] as List) {
          anchors.add(section['id'] as String);
        }
      }
      final documents =
          jsonDecode(
                File(
                  'assets/documentary/course_documents.json',
                ).readAsStringSync(),
              )
              as Map<String, dynamic>;
      for (final document in documents['documents'] as List) {
        for (final chapter in document['chapters'] as List) {
          anchors.add('${document['id']}/${chapter['id']}');
        }
        for (var page = 1; page <= (document['pages'] as int); page++) {
          anchors.add('${document['id']}-p${page.toString().padLeft(4, '0')}');
        }
      }
      const online = {
        'https://angular.dev/guide/templates/two-way-binding#two-way-binding-with-form-controls',
        'https://vite.dev/guide/#scaffolding-your-first-vite-project',
      };
      for (final entry in _inserted.entries) {
        for (final id in entry.value) {
          final topic = frameworkFoundationTopics[entry.key]!.singleWhere(
            (topic) => topic.id == id,
          );
          expect(topic.documentTopics.where(anchors.contains), isNotEmpty);
          for (final anchor in topic.documentTopics) {
            expect(
              anchors.contains(anchor) || online.contains(anchor),
              isTrue,
              reason: '${entry.key}/$id: $anchor',
            );
          }
        }
      }
    },
  );

  test(
    'existing saves retain drafts, completions and XP when projects appear',
    () async {
      for (final entry in _published.entries) {
        final completed = entry.value
            .split(' ')
            .map((id) => '${entry.key}-zero-$id')
            .toList();
        final drafts = {
          for (final id in completed)
            id: 'Essai $id : Québec, 東京, 🧭\nPersonnel',
        };
        final storage = _Storage(
          jsonEncode({
            'version': 1,
            'course': entry.key,
            'xp': 470,
            'completed': completed,
            'drafts': drafts,
          }),
        );
        final controller = LearningController(storage);
        addTearDown(controller.dispose);
        await controller.load();
        expect(controller.data.completed, unorderedEquals(completed));
        expect(controller.data.drafts, equals(drafts));
        expect(controller.data.xp, 470);
        expect(
          storage.writes,
          0,
          reason: 'load must not rewrite a saved backup',
        );
        final additions = _inserted[entry.key];
        if (additions != null) {
          expect(
            controller.nextLessonAfter(completed.last)?.lesson.id,
            '${entry.key}-zero-${additions.first}',
          );
          expect(
            controller.data.completed.intersection(
              additions.map((id) => '${entry.key}-zero-$id').toSet(),
            ),
            isEmpty,
          );
        }
      }
    },
  );
}
