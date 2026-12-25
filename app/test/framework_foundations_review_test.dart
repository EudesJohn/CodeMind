import 'dart:convert';
import 'dart:io';

import 'package:code_libre/data/catalog.dart';
import 'package:code_libre/data/progress.dart';
import 'package:flutter_test/flutter_test.dart';

import 'progress_test.dart' show MemoryStorage;

// Published IDs before this second review. Inserting a prerequisite must keep
// every saved activity and draft addressable, in its previous relative order.
const _previousTopics = <String, String>{
  'html': 'introduction environnement elements listes liens regions formulaire',
  'css':
      'introduction environnement regles classes-cascade boites flexbox responsive',
  'php':
      'introduction environnement html valeurs-variables conditions fonctions tableaux-associatifs cle-optionnelle verifier-texte echappement-html formulaire-html requete-get texte-non-vide formulaire-post post-validation',
  'react':
      'introduction environnement html javascript-valeurs fonctions composant-jsx props evenements etat listes-conditions',
  'nextjs':
      'introduction environnement web-html javascript react-jsx composant-props routes layout-navigation client-etat',
  'django':
      'introduction environnement python-valeurs python-conditions-boucles python-fonctions-imports python-arguments python-classes web-html-http environnement-virtuel projet application vue route gabarit modele-orm migrations donnees-shell liste-depuis-base liste-gabarit',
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

void main() {
  void before(String course, String prerequisite, String use) {
    final topics = frameworkFoundationTopics[course]!;
    final prerequisiteIndex = topics.indexWhere((t) => t.id == prerequisite);
    final useIndex = topics.indexWhere((t) => t.id == use);
    expect(prerequisiteIndex, greaterThanOrEqualTo(0));
    expect(
      useIndex,
      greaterThan(prerequisiteIndex),
      reason: '$course doit enseigner $prerequisite avant $use',
    );
  }

  test('all published framework foundation activity IDs remain resolvable', () {
    expect(
      frameworkFoundationTopics.keys.toSet(),
      _previousTopics.keys.toSet(),
    );
    for (final entry in _previousTopics.entries) {
      final ids = entry.value
          .split(' ')
          .map((id) => '${entry.key}-zero-$id')
          .toList();
      expect(lessonsById.keys, containsAll(ids));
      final current = foundationLessonsFor(entry.key).map((l) => l.id).toList();
      expect(current.first, '${entry.key}-zero-introduction');
      expect(current.toSet().length, current.length, reason: entry.key);
      expect(current.where(ids.contains), orderedEquals(ids));
    }
  });

  test('framework prerequisites precede the feature that needs them', () {
    before('php', 'terminal-fichiers', 'environnement');
    before('php', 'html', 'diagnostic');
    before('php', 'diagnostic', 'valeurs-variables');
    before('php', 'tableaux-associatifs', 'cle-optionnelle');
    before('php', 'cle-optionnelle', 'requete-get');
    before('php', 'verifier-texte', 'requete-get');
    before('php', 'echappement-html', 'requete-get');
    before('php', 'texte-non-vide', 'post-validation');
    before('php', 'formulaire-post', 'post-validation');
    before('django', 'terminal-fichiers', 'environnement');
    before('django', 'python-valeurs', 'python-erreurs');
    before('django', 'python-erreurs', 'python-conditions-boucles');
    before('django', 'python-fonctions-imports', 'python-arguments');
    before('django', 'python-arguments', 'route');
    before('django', 'python-classes', 'environnement-virtuel');
    before('django', 'python-classes', 'modele-orm');
    before('django', 'web-html-http', 'environnement-virtuel');
    before('django', 'web-html-http', 'vue');
    before('django', 'modele-orm', 'migrations');
    before('django', 'migrations', 'donnees-shell');
    before('django', 'donnees-shell', 'liste-depuis-base');
    before('django', 'liste-depuis-base', 'liste-gabarit');
    before('pygame', 'python-conditions', 'python-boucles');
    before('pygame', 'python-boucles', 'fenetre-boucle');
    before('flutter', 'dart-fonctions-callbacks', 'etat');
    before('roblox', 'conditions', 'contact-unique');
    before('arduino', 'conditions', 'bouton');
  });

  test(
    'precise documentary anchors resolve without guessing ambiguous titles',
    () {
      final reviewedTopics = {
        for (final course in ['html', 'css', 'php', 'django'])
          course: frameworkFoundationTopics[course]!.map((topic) => topic.id),
        'flutter': ['dart-fonctions-callbacks'],
        'pygame': ['python-conditions', 'python-boucles'],
      };
      final manualSections = <String>{};
      for (final manual in [
        'php-manual',
        'python-manual',
        'django-manual',
        'dart-language',
        'mdn-html',
        'mdn-css',
      ]) {
        final data =
            jsonDecode(File('assets/manuals/$manual.json').readAsStringSync())
                as Map<String, dynamic>;
        manualSections.addAll(
          (data['sections'] as List).map((section) => section['id'] as String),
        );
      }
      final documents =
          jsonDecode(
                File(
                  'assets/documentary/course_documents.json',
                ).readAsStringSync(),
              )
              as Map<String, dynamic>;
      final chapterIds = <String>{
        for (final document in documents['documents'] as List)
          for (final chapter in document['chapters'] as List)
            '${document['id']}/${chapter['id']}',
      };
      final pageIds = <String>{
        for (final document in documents['documents'] as List)
          for (var page = 1; page <= (document['pages'] as int); page++)
            '${document['id']}-p${page.toString().padLeft(4, '0')}',
      };
      for (final entry in reviewedTopics.entries) {
        for (final id in entry.value) {
          final topic = frameworkFoundationTopics[entry.key]!.singleWhere(
            (topic) => topic.id == id,
          );
          final precise = topic.documentTopics.where(
            (anchor) =>
                anchor.contains('-manual-') ||
                anchor.startsWith('dart-language-') ||
                anchor.startsWith('mdn-html-') ||
                anchor.startsWith('mdn-css-') ||
                anchor.startsWith('php-mysql-2020/') ||
                anchor.startsWith('python-2022/') ||
                anchor.startsWith('html-css-2020/') ||
                RegExp(
                  r'^(php-mysql-2020|python-2022|html-css-2020)-p\d{4}$',
                ).hasMatch(anchor),
          );
          expect(precise, isNotEmpty, reason: '${entry.key}/$id');
          for (final anchor in precise) {
            expect(
              manualSections.contains(anchor) ||
                  chapterIds.contains(anchor) ||
                  pageIds.contains(anchor),
              isTrue,
              reason: '${entry.key}/$id : $anchor',
            );
          }
        }
      }
    },
  );

  test('POST examples each belong to a single file', () {
    final topics = frameworkFoundationTopics['php']!;
    final form = topics.singleWhere((topic) => topic.id == 'formulaire-post');
    final receiver = topics.singleWhere(
      (topic) => topic.id == 'post-validation',
    );
    final html = HtmlRule(
      'form[action="proposition.php"][method="post"]',
      'Formulaire POST avec le bon destinataire',
    );
    expect(form.language, 'HTML');
    expect(html.matches(form.example), isTrue);
    expect(form.example, isNot(contains('<?php')));
    expect(receiver.language, 'PHP');
    expect(receiver.example.trimLeft(), startsWith('<?php'));
    expect(receiver.example, isNot(contains('<form')));
  });

  test(
    'old PHP and Django saves retain drafts and discover inserted basics',
    () async {
      for (final course in ['php', 'django']) {
        final completed = _previousTopics[course]!
            .split(' ')
            .map((id) => '$course-zero-$id')
            .toList();
        final savedId = '$course-zero-environnement';
        const draft = '// Essai conservé : Québec, 東京, 🧭\nTexte personnel';
        final storage = MemoryStorage()
          ..value = jsonEncode({
            'version': 1,
            'course': course,
            'xp': 70,
            'completed': completed,
            'drafts': {savedId: draft},
          });
        final controller = LearningController(storage);
        addTearDown(controller.dispose);
        await controller.load();
        expect(
          controller.data.completed,
          containsAll(completed),
          reason: course,
        );
        expect(controller.data.drafts[savedId], draft, reason: course);
        expect(controller.data.xp, 70, reason: course);
        expect(
          controller.nextLessonAfter(completed.last)?.lesson.id,
          '$course-zero-terminal-fichiers',
          reason: course,
        );
        expect(lessonsById[savedId], isNotNull);
      }
    },
  );
}
