import 'dart:convert';
import 'dart:io';

import 'package:code_libre/data/catalog.dart';
import 'package:code_libre/data/progress.dart';
import 'package:flutter_test/flutter_test.dart';

// The 191 IDs already published after the completion pass, including its
// 13 additions. The progression pass must preserve all their saved addresses.
const _existing = <String, String>{
  'html': 'introduction environnement elements listes liens regions formulaire',
  'css':
      'introduction environnement regles classes-cascade boites flexbox responsive',
  'php':
      'introduction terminal-fichiers environnement html diagnostic valeurs-variables conditions fonctions tableaux-associatifs cle-optionnelle verifier-texte echappement-html tableaux-boucles formulaire-html requete-get texte-non-vide formulaire-post post-validation projet-local',
  'react':
      'introduction environnement environnement-local html javascript-valeurs fonctions composant-jsx props evenements etat listes-conditions saisie-controlee projet-local',
  'nextjs':
      'introduction environnement web-html javascript react-jsx composant-props routes layout-navigation client-etat compteur-parametrable projet-local',
  'django':
      'introduction terminal-fichiers environnement python-valeurs python-erreurs python-conditions-boucles python-fonctions-imports python-arguments python-classes web-html-http environnement-virtuel projet application vue route gabarit modele-orm migrations donnees-shell liste-depuis-base liste-gabarit projet-local tests-http',
  'angular':
      'introduction environnement html javascript typescript-classe composant signal-evenement condition-liste saisie projet-local',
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
      'introduction environnement dart-valeurs dart-fonctions-classes dart-fonctions-callbacks dart-listes-boucles premiers-widgets widget-personnalise disposition etat saisie projet-local',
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

const _added = <String, String>{
  'html': 'validation-formulaire',
  'css': 'diagnostic-debordement',
  'php': 'validation-reutilisable tests-validation',
  'react': 'liste-modifiable chargement-json',
  'nextjs': 'route-json tests-api',
  'django':
      'formulaire-validation gabarit-formulaire creation-post tests-creation',
  'angular': 'tests-composant',
  'vue': 'environnement-local projet-liste',
  'nodejs': 'donnees-json serveur-donnees tests-donnees',
  'aspnet-core': 'collection-missions',
  'tailwindcss': 'construction-locale',
  'swiftui': 'liste-validee',
  'flutter': 'tests-widget',
  'unity': 'reference-cible',
  'godot': 'projet-reprise',
  'gdscript': 'tests-indices',
  'pygame': 'tests-collision',
  'roblox': 'attente-bornee',
  'arduino': 'appui-stable',
};

const _readPages = {
  'https://developer.mozilla.org/fr/docs/Web/API/Fetch_API/Using_Fetch',
  'https://developer.mozilla.org/en-US/docs/Web/API/AbortSignal/timeout_static',
  'https://nextjs.org/docs/app/getting-started/route-handlers',
  'https://docs.djangoproject.com/fr/5.2/ref/request-response/#django.http.HttpResponseNotAllowed',
  'https://angular.dev/guide/testing/components-basics',
  'https://angular.dev/guide/testing',
  'https://angular.dev/guide/testing/components-scenarios',
  'https://developer.mozilla.org/fr/docs/Web/JavaScript/Reference/Global_Objects/JSON/parse',
  'https://developer.mozilla.org/fr/docs/Web/JavaScript/Guide/Control_flow_and_error_handling',
  'https://learn.microsoft.com/en-us/dotnet/csharp/tour-of-csharp/tutorials/arrays-and-collections',
  'https://learn.microsoft.com/en-us/aspnet/core/tutorials/min-web-api?view=aspnetcore-10.0',
  'https://tailwindcss.com/docs/installation/tailwind-cli',
  'https://developer.apple.com/tutorials/data/tutorials/swiftui/building-lists-and-navigation.json',
  'https://developer.apple.com/tutorials/data/documentation/foundation/nsstring/trimmingcharacters(in:).json',
  'https://docs.flutter.dev/cookbook/testing/widget/tap-drag',
  'https://docs.unity3d.com/6000.0/Documentation/ScriptReference/Vector3.MoveTowards.html',
  'https://docs.unity3d.com/6000.0/Documentation/ScriptReference/Debug.LogError.html',
  'https://docs.unity3d.com/6000.0/Documentation/ScriptReference/Behaviour-enabled.html',
  'https://docs.godotengine.org/fr/4.5/tutorials/scripting/nodes_and_scene_instances.html',
  'https://docs.godotengine.org/fr/4.5/tutorials/scripting/gdscript/gdscript_basics.html#assert-keyword',
  'https://www.pygame.org/docs/ref/rect.html#pygame.Rect.colliderect',
  'https://docs.python.org/fr/3.12/library/unittest.html#basic-example',
  'https://create.roblox.com/docs/reference/engine/classes/Instance#WaitForChild',
  'https://raw.githubusercontent.com/Roblox/creator-docs/main/content/en-us/reference/engine/classes/Instance.yaml',
  'https://raw.githubusercontent.com/arduino/arduino-examples/main/examples/02.Digital/Debounce/Debounce.ino',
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
  test('191 published framework addresses retain their relative order', () {
    expect(frameworkFoundationTopics.keys, orderedEquals(_existing.keys));
    expect(
      _existing.values.expand((value) => value.split(' ')),
      hasLength(191),
    );
    for (final entry in _existing.entries) {
      final previous = entry.value.split(' ');
      final current = frameworkFoundationTopics[entry.key]!;
      expect(
        current.map((topic) => topic.id).toSet(),
        hasLength(current.length),
      );
      expect(
        current.map((topic) => topic.id).where(previous.contains),
        orderedEquals(previous),
        reason: entry.key,
      );
      for (final id in previous) {
        expect(lessonsById['${entry.key}-zero-$id'], isNotNull);
      }
    }
  });

  test('data validation and tests follow their local prerequisites', () {
    void before(String course, String prerequisite, String use) {
      final topics = frameworkFoundationTopics[course]!;
      final first = topics.indexWhere((topic) => topic.id == prerequisite);
      final second = topics.indexWhere((topic) => topic.id == use);
      expect(first, greaterThanOrEqualTo(0), reason: '$course/$prerequisite');
      expect(second, greaterThan(first), reason: '$course/$use');
    }

    for (final entry in _added.entries) {
      final additions = entry.value.split(' ');
      before(entry.key, _existing[entry.key]!.split(' ').last, additions.first);
      for (var i = 1; i < additions.length; i++) {
        before(entry.key, additions[i - 1], additions[i]);
      }
    }
    before('php', 'verifier-texte', 'validation-reutilisable');
    before('react', 'saisie-controlee', 'liste-modifiable');
    before('react', 'listes-conditions', 'chargement-json');
    before('nextjs', 'routes', 'route-json');
    before('django', 'migrations', 'creation-post');
    before('django', 'tests-http', 'tests-creation');
    before('angular', 'saisie', 'tests-composant');
    before('nodejs', 'fichier-asynchrone', 'serveur-donnees');
    before('flutter', 'dart-listes-boucles', 'tests-widget');
    before('gdscript', 'tableaux-boucles', 'tests-indices');
    before('arduino', 'temps-sans-blocage', 'appui-stable');
  });

  test('new activities carry exact references and usable lesson contracts', () {
    final anchors = <String>{};
    for (final manual in [
      'mdn-html',
      'mdn-css',
      'php-manual',
      'react-learn',
      'django-manual',
      'vue-manual',
      'nodejs-manual',
      'swift-book',
      'godot-manual',
    ]) {
      final data =
          jsonDecode(File('assets/manuals/$manual.json').readAsStringSync())
              as Map<String, dynamic>;
      anchors.addAll(
        (data['sections'] as List).map((section) => section['id'] as String),
      );
    }
    for (final entry in _added.entries) {
      for (final id in entry.value.split(' ')) {
        final topic = frameworkFoundationTopics[entry.key]!.singleWhere(
          (topic) => topic.id == id,
        );
        final address = '${entry.key}-zero-$id';
        final lesson = lessonsById[address]!;
        for (final text in [
          topic.explanation,
          topic.example,
          topic.walkthrough,
          topic.task,
          topic.question,
          topic.feedback,
        ]) {
          expect(text.trim(), isNotEmpty, reason: address);
        }
        expect(topic.answers.toSet(), hasLength(3), reason: address);
        expect(topic.correct, inInclusiveRange(0, 2));
        expect(topic.documentTopics, isNotEmpty);
        for (final reference in topic.documentTopics) {
          expect(
            anchors.contains(reference) || _readPages.contains(reference),
            isTrue,
            reason: '$address: $reference',
          );
          if (reference.startsWith('https://')) {
            expect(Uri.parse(reference).host, isNotEmpty);
            expect(reference, isNot(contains(' | ')));
          }
        }
        expect(lesson.body, topic.explanation);
        expect(lesson.example, topic.example);
        expect(lesson.documentTopics, topic.documentTopics);
        expect(
          lesson.challenge,
          isNull,
          reason: 'External execution is required',
        );
      }
    }
  });

  test(
    'published saves keep drafts and XP while discovering new work',
    () async {
      for (final entry in _existing.entries) {
        final completed = entry.value
            .split(' ')
            .map((id) => '${entry.key}-zero-$id')
            .toList();
        final drafts = {
          for (final id in completed)
            id: 'Mon essai $id : Québec, 東京, 🧭\nÀ reprendre',
        };
        final storage = _Storage(
          jsonEncode({
            'version': 1,
            'course': entry.key,
            'xp': 510,
            'completed': completed,
            'drafts': drafts,
          }),
        );
        final controller = LearningController(storage);
        addTearDown(controller.dispose);
        await controller.load();
        expect(controller.data.completed, unorderedEquals(completed));
        expect(controller.data.drafts, drafts);
        expect(controller.data.xp, 510);
        expect(storage.writes, 0);
        final firstNew = _added[entry.key]!.split(' ').first;
        expect(
          controller.nextLessonAfter(completed.last)?.lesson.id,
          '${entry.key}-zero-$firstNew',
        );
        expect(
          controller.data.completed.intersection(
            _added[entry.key]!
                .split(' ')
                .map((id) => '${entry.key}-zero-$id')
                .toSet(),
          ),
          isEmpty,
        );
      }
    },
  );
}
