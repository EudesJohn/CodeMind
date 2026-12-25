import 'package:html/parser.dart' as html;

part 'foundation_courses.dart';
part 'discovery_lessons.dart';
part 'language_practice.dart';
part 'curriculum.dart';
part 'lesson_references.dart';
part 'curricula/python.dart';
part 'curricula/javascript.dart';
part 'curricula/typescript.dart';
part 'professional_curriculum.dart';
part 'curricula/professional_web.dart';
part 'curricula/professional_languages.dart';
part 'curricula/professional_systems.dart';
part 'curricula/professional_mobile.dart';
part 'curricula/professional_data.dart';
part 'curricula/professional_operations.dart';
part 'curricula/professional_sciences.dart';
part 'browser_curriculum.dart';
part 'curricula/html_workshops.dart';
part 'curricula/css_workshops.dart';
part 'curricula/react_workshops.dart';
part 'beginner_courses.dart';
part 'course_foundations.dart';
part 'foundations_languages.dart';
part 'foundations_frameworks.dart';
part 'foundations_applied.dart';
part 'foundations_language_extensions_systems.dart';
part 'course_additions.dart';
part 'course_additions_registry.dart';
part 'course_additions_operations.dart';
part 'course_additions_core.dart';
part 'course_additions_data.dart';
part 'course_additions_extensions.dart';
part 'course_additions_mobile.dart';
part 'course_additions_libraries.dart';
part 'course_additions_supplements.dart';
part 'course_additions_operations_v4.dart';
part 'completions/web.dart';
part 'completions/languages.dart';
part 'completions/operations.dart';
part 'completions/core.dart';
part 'completions/data.dart';
part 'completions/web_extensions.dart';
part 'completions/operations_extensions.dart';
part 'completions/mobile_extensions.dart';
part 'completions/language_libraries.dart';
part 'completions/data_operations_supplements.dart';
part 'completions/csharp_json.dart';
part 'completions/operations_v4.dart';
part 'completions/web_v3.dart';
part 'course_additions_acceleration.dart';
part 'completions/acceleration_field_edits.dart';
part 'completions/acceleration_module_edits.dart';
part 'completions/acceleration_core.dart';
part 'completions/common_core_20261213.dart';
part 'completions/acceleration_web_browser.dart';
part 'completions/acceleration_web_backend.dart';
part 'completions/acceleration_systems_native.dart';
part 'completions/systems_native_continuation_20261210.dart';
part 'completions/systems_publication_20261211.dart';
part 'completions/hardware_persistence_20261211.dart';
part 'completions/hardware_continuation_v3_20261211.dart';
part 'completions/acceleration_csharp_bounded_stream.dart';
part 'completions/acceleration_languages_kotlin.dart';
part 'completions/acceleration_languages_java.dart';
part 'completions/acceleration_languages_go.dart';
part 'completions/acceleration_languages_ruby.dart';
part 'completions/acceleration_languages_csharp.dart';
part 'completions/acceleration_languages_lua.dart';
part 'completions/acceleration_languages_cobol.dart';
part 'completions/acceleration_mobile.dart';
part 'completions/acceleration_mobile_bom_v2.dart';
part 'completions/acceleration_operations.dart';
part 'completions/acceleration_sqlite.dart';
part 'completions/acceleration_ml_prerequisites_v3.dart';
part 'completions/acceleration_excel_prerequisite_v3.dart';
part 'completions/acceleration_sqlite_discovery_v5.dart';
part 'completions/acceleration_frameworks.dart';
part 'completions/acceleration_hardware.dart';
part 'completions/acceleration_games.dart';
part 'completions/acceleration_sciences_v2.dart';

enum CourseCategory {
  web('Web'),
  languages('Langages'),
  systems('Systèmes et matériel'),
  mobileGames('Mobile et jeux'),
  dataAi('Données et IA'),
  tools('Outils et DevOps'),
  sciences('Sciences et sécurité');

  const CourseCategory(this.label);
  final String label;
}

class HtmlRule {
  const HtmlRule(
    this.selector,
    this.label, {
    this.text,
    this.attribute,
    this.value,
    this.compatMode,
  });
  final String selector;
  final String label;
  final String? text;
  final String? attribute;
  final String? value;
  final String? compatMode;

  bool matches(String source) {
    final parser = html.HtmlParser(source);
    final elements = parser.parse().querySelectorAll(selector);
    if (compatMode != null &&
        (parser.compatMode == 'quirks' ? 'BackCompat' : 'CSS1Compat') !=
            compatMode) {
      return false;
    }
    return elements.any(
      (element) =>
          (text == null || element.text.trim() == text) &&
          (attribute == null || element.attributes[attribute] == value),
    );
  }
}

class CompletionExercise {
  const CompletionExercise(
    this.prompt,
    this.template,
    this.accepted,
    this.hint,
  );
  final String prompt, template, hint;
  final List<String> accepted;
  bool check(String answer) => accepted.contains(answer.trim());
}

class CodeCheck {
  const CodeCheck(this.label, this.pattern);
  final String label;
  final String pattern;

  bool matches(String source) =>
      RegExp(pattern, multiLine: true).hasMatch(source);
}

class CodeExample {
  const CodeExample(this.input, this.expected);
  final String input, expected;
}

class QuizQuestion {
  const QuizQuestion(this.prompt, this.answers, this.correct, this.explanation);
  final String prompt, explanation;
  final List<String> answers;
  final int correct;
}

class LessonSection {
  const LessonSection(this.title, this.text, {this.code = ''});
  final String title, text, code;
}

/// References exact blocks of a fixed original, rather than generated prose.
class ReadingExcerpt {
  const ReadingExcerpt(this.documentId, this.blockIndexes);
  final String documentId;
  final List<int> blockIndexes;
}

class LessonReading {
  const LessonReading(this.excerpts);
  final List<ReadingExcerpt> excerpts;
}

class CodeChallenge {
  const CodeChallenge({
    required this.language,
    required this.starter,
    required this.hint,
    required this.review,
    required this.checks,
    this.examples = const [],
  });

  final String language, starter, hint, review;
  final List<CodeCheck> checks;
  final List<CodeExample> examples;

  List<bool> check(String source) {
    final code = language == 'Python'
        ? _pythonSourceForChecks(source)
        : language == 'JavaScript' ||
              language == 'TypeScript' ||
              language == 'React'
        ? _javascriptSourceForChecks(source)
        : language == 'CSS'
        ? _cssSourceForChecks(source)
        : source;
    return checks.map((criterion) => criterion.matches(code)).toList();
  }
}

String _cssSourceForChecks(String source) {
  final output = StringBuffer();
  String? quote;
  var index = 0;
  while (index < source.length) {
    final character = source[index];
    if (quote != null) {
      output.write(character);
      if (character == '\\' && index + 1 < source.length) {
        output.write(source[++index]);
      } else if (character == quote) {
        quote = null;
      }
      index++;
    } else if (source.startsWith('/*', index)) {
      index += 2;
      output.write(' ');
      while (index < source.length && !source.startsWith('*/', index)) {
        if (source[index] == '\n') output.write('\n');
        index++;
      }
      if (index < source.length) index += 2;
    } else {
      if (character == '"' || character == "'") quote = character;
      output.write(character);
      index++;
    }
  }
  return output.toString();
}

String _javascriptSourceForChecks(String source) {
  final output = StringBuffer();
  String? quote;
  var index = 0;
  while (index < source.length) {
    final character = source[index];
    if (quote != null) {
      output.write(character);
      if (character == '\\' && index + 1 < source.length) {
        output.write(source[++index]);
      } else if (character == quote) {
        quote = null;
      }
      index++;
    } else if (source.startsWith('//', index)) {
      while (index < source.length && source[index] != '\n') {
        index++;
      }
    } else if (source.startsWith('/*', index)) {
      index += 2;
      output.write(' ');
      while (index < source.length && !source.startsWith('*/', index)) {
        if (source[index] == '\n') output.write('\n');
        index++;
      }
      if (index < source.length) index += 2;
    } else {
      if (character == '"' || character == "'" || character == '`') {
        quote = character;
      }
      output.write(character);
      index++;
    }
  }
  return output.toString();
}

// These are guided structural checks, not a Python interpreter. Ignore comments
// and triple-quoted text so a pasted solution in prose cannot satisfy a check.
String _pythonSourceForChecks(String source) {
  final code = source.replaceAll('\r\n', '\n').replaceAll('\r', '\n');
  final output = StringBuffer();
  String? quote;
  var triple = false;
  var index = 0;
  while (index < code.length) {
    final character = code[index];
    if (quote != null) {
      if (character == '\\' && index + 1 < code.length) {
        output.write(triple ? ' ' : character);
        final next = code[++index];
        output.write(triple && next != '\n' ? ' ' : next);
        index++;
      } else if (code.startsWith(quote, index)) {
        output.write(triple ? ' ' * quote.length : quote);
        index += quote.length;
        quote = null;
      } else {
        output.write(triple && character != '\n' ? ' ' : character);
        index++;
      }
    } else if (character == '#') {
      while (index < code.length && code[index] != '\n') {
        index++;
      }
    } else if (character == '"' || character == "'") {
      triple = code.startsWith(character * 3, index);
      quote = triple ? character * 3 : character;
      output.write(triple ? ' ' * quote.length : quote);
      index += quote.length;
    } else {
      output.write(character);
      index++;
    }
  }
  return output.toString();
}

class Lesson {
  const Lesson.reading({
    required this.id,
    required this.title,
    required this.body,
    required LessonReading source,
    this.estimatedMinutes = 10,
    this.chapter = '00 · Commencer depuis le début',
    this.supplementaryPractice = false,
  }) : reading = source,
       question = '',
       answers = const [],
       correct = -1,
       explanation = '',
       _starter = '',
       solution = '',
       task = '',
       example = '',
       rules = const [],
       exercise = null,
       challenge = null,
       objectives = const [],
       sections = const [],
       additionalQuestions = const [],
       independentPractice = '',
       typeChecks = '',
       codeLanguage = '',
       documentTopics = const [],
       requiresPractice = false,
       browserExercise = null;

  const Lesson.quiz(
    this.id,
    this.title,
    this.body,
    this.example,
    this.question,
    this.answers,
    this.correct,
    this.explanation, {
    this.exercise,
    this.challenge,
    String starter = '',
    this.solution = '',
    this.task = '',
    this.chapter = '',
    this.objectives = const [],
    this.sections = const [],
    this.additionalQuestions = const [],
    this.independentPractice = '',
    this.estimatedMinutes = 15,
    this.typeChecks = '',
    this.requiresPractice = false,
    this.browserExercise,
    this.codeLanguage = '',
    this.documentTopics = const [],
    this.supplementaryPractice = false,
  }) : reading = null,
       _starter = starter,
       rules = const [];

  const Lesson({
    required this.id,
    required this.title,
    required this.body,
    required this.question,
    required this.answers,
    required this.correct,
    required this.explanation,
    String starter = '',
    this.solution = '',
    this.task = '',
    this.example = '',
    this.rules = const [],
    this.exercise,
    this.challenge,
    this.chapter = '',
    this.objectives = const [],
    this.sections = const [],
    this.additionalQuestions = const [],
    this.independentPractice = '',
    this.estimatedMinutes = 15,
    this.typeChecks = '',
    this.requiresPractice = false,
    this.browserExercise,
    this.codeLanguage = '',
    this.documentTopics = const [],
    this.supplementaryPractice = false,
  }) : reading = null,
       _starter = starter;
  final String id, title, body, question, explanation, _starter, solution, task;
  final String example;
  final List<String> answers;
  final int correct;
  final List<HtmlRule> rules;
  final CompletionExercise? exercise;
  final CodeChallenge? challenge;
  final String chapter, independentPractice;
  final List<String> objectives;
  final List<LessonSection> sections;
  final List<QuizQuestion> additionalQuestions;
  final int estimatedMinutes;
  final String typeChecks;

  /// A saved production is an activity record, not an automatically graded work.
  final bool requiresPractice;

  /// Available on request, with its original ID and saves, outside the main
  /// sequence and its completion counts.
  final bool supplementaryPractice;
  final BrowserExercise? browserExercise;
  final LessonReading? reading;
  final String codeLanguage;

  /// Documentary locators, displayed together in the course documentation.
  final List<String> documentTopics;
  List<QuizQuestion> get questions => reading != null
      ? const []
      : [
          QuizQuestion(question, answers, correct, explanation),
          ...additionalQuestions,
        ];
  String get starter => challenge?.starter ?? _starter;
  bool get hasHtmlPreview => rules.isNotEmpty;
  bool get hasCode => hasHtmlPreview || challenge != null;
  bool get hasWorkspace => reading == null && (hasCode || example.isNotEmpty);
  List<String> get checkLabels => challenge == null
      ? rules.map((rule) => rule.label).toList()
      : challenge!.checks.map((criterion) => criterion.label).toList();
  List<bool> check(String source) => challenge == null
      ? rules.map((rule) => rule.matches(source)).toList()
      : challenge!.check(source);
}

class Course {
  const Course(
    this.id,
    this.name,
    this.subtitle,
    this.symbol,
    this.color,
    this.lessons, {
    this.category = CourseCategory.web,
    this.discovery = false,
  });
  final String id, name, subtitle, symbol;
  final CourseCategory category;
  final bool discovery;
  final int color;

  /// Complete activity registry, including optional practice and historical IDs.
  final List<Lesson> lessons;

  /// The single selection used for guided progression and lesson counts.
  List<Lesson> get learningLessons => lessons
      .where((lesson) => !lesson.supplementaryPractice)
      .toList(growable: false);
  List<Lesson> get supplementaryLessons => lessons
      .where((lesson) => lesson.supplementaryPractice)
      .toList(growable: false);
  Lesson? nextLearningLesson(Set<String> completed) => learningLessons
      .where((lesson) => !completed.contains(lesson.id))
      .firstOrNull;
  int completedLearningLessonCount(Set<String> completed) =>
      learningLessons.where((lesson) => completed.contains(lesson.id)).length;
  String get format => lessons.any((lesson) => lesson.hasHtmlPreview)
      ? 'Fiches, quiz, exercices HTML et pratique autonome'
      : browserWorkshops.containsKey(id)
      ? 'Fiches, quiz, ateliers de code et pratique autonome'
      : professionalStudyCourseIds.contains(id)
      ? 'Fiches, quiz et carnet de pratique'
      : lessons.any((lesson) => lesson.challenge != null)
      ? 'Fiches, quiz et ateliers de code guidés'
      : lessons.any((lesson) => lesson.exercise != null)
      ? 'Fiches, quiz et exercices guidés'
      : 'Fiches et quiz corrigés';
  String get coverage =>
      'Introduction, bases expliquées, pratique et projets · ${learningLessons.length} leçons';
  List<String> get chapters => learningLessons
      .map((lesson) => lesson.chapter)
      .where((chapter) => chapter.isNotEmpty)
      .toSet()
      .toList();
  String get lessonLabel => 'leçons';
}

const baseCourses = <Course>[
  Course('html', 'HTML', 'Construire ses premières pages', '</>', 0xFFE8793F, [
    Lesson(
      id: 'html-title',
      title: 'Ta première page',
      body:
          'HTML décrit la structure d’une page. Les balises entourent un contenu : '
          '<h1> présente le titre principal, et <p> un paragraphe. '
          'Le navigateur transforme cette structure en une page visible.',
      question: 'Quelle balise représente le titre principal d’une page ?',
      answers: ['<p>', '<h1>', '<title>'],
      correct: 1,
      explanation:
          '<h1> est le titre principal visible. <title> nomme l’onglet du navigateur.',
      starter:
          '<!doctype html>\n<html lang="fr">\n<body>\n  <!-- Ajoute ton titre et ton texte -->\n</body>\n</html>',
      task:
          'Ajoute un titre h1 « Mon atelier » et un paragraphe « Je crée ma première page. ».',
      solution: '<h1>Mon atelier</h1>\n<p>Je crée ma première page.</p>',
      rules: [
        HtmlRule('h1', 'Titre principal : Mon atelier', text: 'Mon atelier'),
        HtmlRule('p', 'Paragraphe demandé', text: 'Je crée ma première page.'),
      ],
    ),
    Lesson(
      id: 'html-lists',
      title: 'Travailler avec les listes',
      body:
          'Une liste non ordonnée utilise <ul>. Une liste numérotée utilise <ol>. '
          'Dans les deux cas, chaque élément est un <li>. '
          'Une sous-liste se place à l’intérieur d’un élément <li>.',
      question: 'Quel couple permet de créer une liste numérotée ?',
      answers: ['<ul> et <p>', '<ol> et <li>', '<li> et <h1>'],
      correct: 1,
      explanation:
          '<ol> définit l’ordre ; ses enfants <li> contiennent les éléments.',
      starter: '<h1>Mon sac de code</h1>\n<!-- Crée la liste ici -->',
      task:
          'Crée une liste ul avec deux éléments : « Carnet » puis « Clavier ».',
      solution: '<ul>\n  <li>Carnet</li>\n  <li>Clavier</li>\n</ul>',
      rules: [
        HtmlRule(
          'ul > li:first-child',
          'Premier élément : Carnet',
          text: 'Carnet',
        ),
        HtmlRule(
          'ul > li:first-child + li',
          'Deuxième élément : Clavier',
          text: 'Clavier',
        ),
      ],
    ),
    Lesson(
      id: 'html-links',
      title: 'Relier les pages',
      body:
          'La balise <a> crée un lien. L’attribut href contient sa destination. '
          'Un texte de lien précis aide le lecteur à comprendre où il va.',
      question: 'Quel attribut indique la destination d’un lien ?',
      answers: ['src', 'class', 'href'],
      correct: 2,
      explanation:
          'href désigne la destination d’une ancre <a>. src sert notamment aux images.',
      starter: '<p>Mes ressources</p>\n<!-- Ajoute le lien -->',
      task: 'Crée un lien « Mes notes » vers /notes.',
      solution: '<a href="/notes">Mes notes</a>',
      rules: [
        HtmlRule('a', 'Texte du lien : Mes notes', text: 'Mes notes'),
        HtmlRule(
          'a',
          'Destination du lien : /notes',
          text: 'Mes notes',
          attribute: 'href',
          value: '/notes',
        ),
      ],
    ),
    Lesson(
      id: 'html-images',
      title: 'Décrire une image',
      body:
          'Une image utilise <img>, une balise sans fermeture. src indique son fichier. '
          'alt fournit un texte alternatif. Une image décorative reçoit un alt vide ; '
          'une image informative reçoit une description utile.',
      question: 'À quoi sert principalement le texte alt ?',
      answers: [
        'À agrandir l’image',
        'À fournir une alternative textuelle',
        'À nommer le dossier',
      ],
      correct: 1,
      explanation:
          'alt donne accès au sens de l’image lorsqu’elle n’est pas visible.',
      starter: '<!-- Ajoute une image informative -->',
      task:
          'Ajoute une image avec src="atelier.png" et alt="Un atelier de programmation".',
      solution: '<img src="atelier.png" alt="Un atelier de programmation">',
      rules: [
        HtmlRule('img[src="atelier.png"]', 'Fichier de l’image : atelier.png'),
        HtmlRule(
          'img[src="atelier.png"]',
          'Alternative textuelle complète',
          attribute: 'alt',
          value: 'Un atelier de programmation',
        ),
      ],
    ),
    Lesson(
      id: 'html-semantic',
      title: 'Donner du sens',
      body:
          '<main> identifie le contenu principal. <nav> regroupe les liens de navigation. '
          '<header> et <footer> organisent l’introduction et le pied d’un document ou d’une section.',
      question: 'Où placer le contenu principal unique de la page ?',
      answers: ['Dans <main>', 'Dans <nav>', 'Dans <meta>'],
      correct: 0,
      explanation:
          '<main> rend le contenu principal identifiable, notamment par les outils d’assistance.',
      starter: '<!-- Structure ton contenu principal -->',
      task: 'Place un h1 « Mon journal » à l’intérieur de main.',
      solution: '<main>\n  <h1>Mon journal</h1>\n</main>',
      rules: [
        HtmlRule('main > h1', 'Titre contenu dans main', text: 'Mon journal'),
      ],
    ),
    Lesson(
      id: 'html-form',
      title: 'Un premier formulaire',
      body:
          '<label> donne un nom compréhensible à un champ. Son attribut for correspond '
          'à l’id de l’élément <input>. type="email" indique une adresse électronique. '
          'Le formulaire utilise name comme clé pour transmettre la valeur saisie.',
      question: 'Comment associer explicitement un label à un champ ?',
      answers: [
        'Avec la même couleur',
        'Avec for et un id correspondant',
        'Avec un saut de ligne',
      ],
      correct: 1,
      explanation:
          'Le for du label et l’id du champ doivent avoir exactement la même valeur.',
      starter: '<form>\n  <!-- Ajoute un label et un champ -->\n</form>',
      task:
          'Dans form, ajoute un label « Ton email » avec for="email", puis un input de type email avec id="email" et name="email". '
          'Dans un navigateur, clique sur le libellé et saisis mina@example.org. Dans la console, exécute [...new FormData(document.querySelector("form"))]. '
          'Retrouve la paire email et mina@example.org. Retire seulement name et recommence. Le libellé active toujours le champ, mais la liste est vide. Rétablis name.',
      solution:
          '<form>\n  <label for="email">Ton email</label>\n  <input id="email" name="email" type="email">\n</form>',
      rules: [
        HtmlRule(
          'form label[for="email"]',
          'Label relié au champ',
          text: 'Ton email',
        ),
        HtmlRule(
          'form input#email[type="email"][name="email"]',
          'Champ email identifié et transmis sous la clé email',
        ),
      ],
    ),
  ]),
  Course('css', 'CSS', 'Mettre les pages en forme · quiz', '{ }', 0xFF5DA7EF, [
    Lesson(
      id: 'css-rule',
      title: 'Une règle CSS',
      body:
          'Une règle CSS associe un sélecteur à des déclarations. '
          'Dans p { color: coral; }, p sélectionne les paragraphes et color règle la couleur du texte.',
      codeLanguage: 'CSS',
      example:
          '.carte { background: beige; color: navy; }\np { color: coral; }',
      sections: [
        LessonSection(
          'Changer une seule cible',
          'Le titre hérite du bleu de la carte. La règle p donne sa propre couleur au paragraphe. Dans l’aperçu, remplace p par h1. Le titre devient corail et le paragraphe reprend le bleu. Essaie ensuite #carte à la place de .carte. Le fond beige disparaît car la carte porte une classe et aucun identifiant.',
        ),
      ],
      question: 'Que sélectionne .carte en CSS ?',
      answers: [
        'Les éléments de classe carte',
        'La balise <carte>',
        'L’élément d’id carte',
      ],
      correct: 0,
      explanation:
          'Le point cible une classe. Le signe # cible un identifiant.',
    ),
    Lesson(
      id: 'css-box',
      title: 'Le modèle de boîte',
      body:
          'Un élément comprend un contenu, du padding, une bordure et des marges. '
          'Le padding ajoute de l’espace à l’intérieur de la bordure ; margin agit à l’extérieur.',
      codeLanguage: 'CSS',
      example:
          'p {\n  box-sizing: content-box;\n  width: 120px;\n  padding: 10px;\n  border: 2px solid navy;\n  margin: 0;\n  background: lightblue;\n}',
      sections: [
        LessonSection(
          'Prédire la largeur du paragraphe',
          'Avec content-box, les 120 pixels mesurent le contenu. Ajoute deux fois 10 pixels de remplissage et deux fois 2 pixels de bordure. La boîte mesure 144 pixels. Passe à border-box pour inclure ces 24 pixels dans les 120 annoncés. Il reste 96 pixels au texte. Change ensuite margin à 8px et observe le déplacement de la bordure sans changement de largeur.',
        ),
      ],
      question: 'Quelle propriété espace le contenu et sa bordure ?',
      answers: ['margin', 'padding', 'font-size'],
      correct: 1,
      explanation:
          'padding crée l’espace intérieur. margin sépare la boîte des éléments voisins.',
    ),
    Lesson(
      id: 'css-flex',
      title: 'Aligner avec Flexbox',
      body:
          'display: flex crée un conteneur flexible. justify-content distribue l’espace sur l’axe principal et align-items aligne sur l’axe transversal. Avec row et un mode d’écriture horizontal, le premier axe est horizontal ; les axes changent avec flex-direction et le mode d’écriture.',
      codeLanguage: 'CSS',
      example:
          '.carte {\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  gap: 12px;\n}\nh1, p { margin: 0; }\nul { display: none; }',
      sections: [
        LessonSection(
          'Mesurer deux intervalles',
          'La colonne empile le titre, le paragraphe et le bouton. Les marges du titre et du paragraphe sont à zéro pour isoler l’effet de gap. Passe de 12px à 0, puis à 24px. Avec trois éléments, les deux intervalles occupent ensemble 24, 0 puis 48 pixels. Remplace center par flex-start pour aligner les éléments à gauche dans cet aperçu.',
        ),
      ],
      question: 'Que fait gap dans un conteneur flex ?',
      answers: [
        'Il cache les éléments',
        'Il règle leur police',
        'Il définit leur espacement',
      ],
      correct: 2,
      explanation:
          'gap ajoute un espacement entre les éléments, sans marge extérieure supplémentaire.',
    ),
  ]),
  Course(
    'python',
    'Python',
    'Parcours pratique · des bases aux projets',
    'Py',
    0xFFF3C852,
    [
      Lesson(
        id: 'py-variable',
        title: 'Stocker une valeur',
        body:
            'Une variable permet de retrouver une valeur par son nom. '
            'En Python, points = 7 lie le nom points au nombre 7. print(points) affiche cette valeur.',
        question: 'Quelle valeur affiche print(3 + 4) ?',
        answers: ['34', '7', '3 + 4'],
        correct: 1,
        explanation:
            'Avec deux nombres, + effectue une addition. Le résultat est 7.',
        example:
            'prix = 12.5\nquantite = 3\ntotal = prix * quantite\nprint(total)',
        task:
            'Écris une fonction calculer_total(prix, quantite) qui renvoie le total d’une commande. Ajoute une remise de 10 % à partir de 5 articles. Retourne un nombre ; ne te contente pas de l’afficher.',
        starter:
            'def calculer_total(prix, quantite):\n    # Calcule le sous-total puis applique la remise\n    pass\n',
        solution:
            'def calculer_total(prix, quantite):\n    total = prix * quantite\n    if quantite >= 5:\n        total *= 0.9\n    return total',
        challenge: CodeChallenge(
          language: 'Python',
          starter:
              'def calculer_total(prix, quantite):\n    # Calcule le sous-total puis applique la remise\n    pass\n',
          hint:
              'Calcule prix multiplié par quantite. Modifie le total seulement si la quantité atteint le seuil, puis renvoie-le.',
          review:
              'Le seuil est inclus : cinq articles bénéficient de la remise. Vérifie 4, 5 et 6 articles, ainsi qu’un prix décimal. L’application vérifie ici la structure du code ; elle ne l’exécute pas.',
          examples: [
            CodeExample('calculer_total(10, 4)', '40'),
            CodeExample('calculer_total(10, 5)', '45'),
            CodeExample('calculer_total(2.5, 6)', '13.5'),
          ],
          checks: [
            CodeCheck(
              'La fonction reçoit le prix et la quantité',
              r'def\s+calculer_total\s*\(\s*prix\s*,\s*quantite\s*\)',
            ),
            CodeCheck(
              'Le sous-total utilise les deux paramètres',
              r'total\s*=\s*prix\s*\*\s*quantite',
            ),
            CodeCheck(
              'La remise commence au seuil de cinq articles',
              r'quantite\s*>=\s*5',
            ),
            CodeCheck(
              'Un résultat est renvoyé à l’appelant',
              r'return\s+total',
            ),
          ],
        ),
      ),
      Lesson(
        id: 'py-condition',
        title: 'Choisir une branche',
        body:
            'Une condition exécute un bloc si son expression est vraie. '
            'if score >= 10: vérifie que score vaut au moins 10. L’indentation délimite le bloc.',
        question: 'Quel opérateur teste l’égalité de deux valeurs ?',
        answers: ['=', '==', '!='],
        correct: 1,
        explanation:
            '== compare deux valeurs. = affecte une valeur et != teste leur différence.',
        example:
            'if score >= 10:\n    resultat = "réussi"\nelse:\n    resultat = "à revoir"',
        task:
            'Écris classer_temperature(celsius) : renvoie "gel" sous 0, "frais" de 0 inclus à 18 exclu, et "doux" à partir de 18. Refuse les valeurs qui ne sont pas des nombres.',
        starter:
            'def classer_temperature(celsius):\n    # Vérifie le type et classe la valeur\n    pass\n',
        solution:
            'def classer_temperature(celsius):\n    if not isinstance(celsius, (int, float)):\n        raise TypeError("La température doit être un nombre.")\n    if celsius < 0:\n        return "gel"\n    if celsius < 18:\n        return "frais"\n    return "doux"',
        challenge: CodeChallenge(
          language: 'Python',
          starter:
              'def classer_temperature(celsius):\n    # Vérifie le type et classe la valeur\n    pass\n',
          hint:
              'Traite d’abord le type invalide, puis les seuils dans l’ordre. Les bornes 0 et 18 sont incluses dans la branche qui commence à cette valeur.',
          review:
              'Teste -1, 0, 17.9 et 18 : ce sont les frontières des règles. Le contrôle confirme des seuils, pas le résultat d’une exécution.',
          examples: [
            CodeExample('classer_temperature(-1)', 'gel'),
            CodeExample(
              'classer_temperature(0), classer_temperature(17.9)',
              'frais, frais',
            ),
            CodeExample('classer_temperature(18)', 'doux'),
          ],
          checks: [
            CodeCheck(
              'La fonction classe une température',
              r'def\s+classer_temperature\s*\(\s*celsius\s*\)',
            ),
            CodeCheck(
              'Le type de l’entrée est vérifié',
              r'isinstance\s*\(\s*celsius',
            ),
            CodeCheck(
              'Les seuils zéro et dix-huit sont traités',
              r'celsius\s*<\s*0[\s\S]*celsius\s*<\s*18',
            ),
            CodeCheck(
              'Les branches produisent et renvoient leurs résultats',
              r'''return\s+["']gel["'][\s\S]*return\s+["']frais["'][\s\S]*return\s+["']doux["']''',
            ),
          ],
        ),
      ),
      Lesson(
        id: 'py-loop',
        title: 'Répéter une action',
        body:
            'Une boucle for parcourt une collection. range(3) produit successivement 0, 1 et 2. '
            'La borne finale est exclue.',
        question:
            'Combien de fois le corps de for i in range(4): est-il exécuté ?',
        answers: ['3 fois', '5 fois', '4 fois'],
        correct: 2,
        explanation: 'range(4) fournit 0, 1, 2 et 3 : quatre itérations.',
        example:
            'total = 0\nfor valeur in [2, 3, 4]:\n    total += valeur\n# total vaut 9',
        task:
            'Écris sommes_cumulees(nombres) qui renvoie une liste de sommes progressives. Pour [2, 3, 4], le résultat attendu est [2, 5, 9]. La liste vide doit renvoyer une liste vide.',
        starter:
            'def sommes_cumulees(nombres):\n    total = 0\n    resultat = []\n    # Parcours les nombres et ajoute chaque somme\n    return resultat\n',
        solution:
            'def sommes_cumulees(nombres):\n    total = 0\n    resultat = []\n    for nombre in nombres:\n        total += nombre\n        resultat.append(total)\n    return resultat',
        challenge: CodeChallenge(
          language: 'Python',
          starter:
              'def sommes_cumulees(nombres):\n    total = 0\n    resultat = []\n    # Parcours les nombres et ajoute chaque somme\n    return resultat\n',
          hint:
              'À chaque tour, ajoute le nombre au total courant, puis ajoute ce nouveau total dans resultat.',
          review:
              'Les mises à jour doivent rester dans la boucle. La séquence vide ne passe jamais dans le corps et renvoie bien []. Vérifie aussi les valeurs négatives.',
          examples: [
            CodeExample('sommes_cumulees([2, 3, 4])', '[2, 5, 9]'),
            CodeExample('sommes_cumulees([])', '[]'),
            CodeExample('sommes_cumulees([5, -2])', '[5, 3]'),
          ],
          checks: [
            CodeCheck(
              'La fonction parcourt la liste',
              r'def\s+sommes_cumulees\s*\(\s*nombres\s*\)[\s\S]*for\s+\w+\s+in\s+nombres',
            ),
            CodeCheck(
              'Un accumulateur reçoit chaque nombre',
              r'total\s*\+=\s*\w+|total\s*=\s*total\s*\+\s*\w+',
            ),
            CodeCheck(
              'Chaque somme intermédiaire est ajoutée au résultat',
              r'resultat\.append\s*\(\s*total\s*\)',
            ),
            CodeCheck('La liste résultat est renvoyée', r'return\s+resultat'),
          ],
        ),
      ),
      ...pythonPracticeLessons,
    ],
    category: CourseCategory.languages,
  ),
  Course('javascript', 'JavaScript', 'Comprendre les bases · quiz', 'JS', 0xFFF0CD4B, [
    Lesson(
      id: 'js-const',
      title: 'Nommer ses données',
      body:
          'const déclare une liaison que l’on ne peut pas réaffecter. '
          'let autorise la réaffectation. Une chaîne de caractères est placée entre des guillemets.',
      question:
          'Quelle déclaration convient à un compteur que l’on incrémente ?',
      answers: [
        'let compteur = 0;',
        'const compteur = 0;',
        'fixed compteur = 0;',
      ],
      correct: 0,
      explanation:
          'let permet une réaffectation, telle que compteur = compteur + 1.',
      task:
          'Écris creerCompteur(depart) qui renvoie un objet avec deux fonctions : ajouter() augmente le compteur et renvoie sa nouvelle valeur ; lire() renvoie la valeur actuelle. Le compteur ne doit pas être modifiable directement de l’extérieur.',
      starter:
          'function creerCompteur(depart) {\n  let valeur = depart;\n  // Retourne les opérations publiques\n}\n',
      solution:
          'function creerCompteur(depart) {\n  let valeur = depart;\n  return {\n    ajouter() { valeur += 1; return valeur; },\n    lire() { return valeur; },\n  };\n}',
      challenge: CodeChallenge(
        language: 'JavaScript',
        starter:
            'function creerCompteur(depart) {\n  let valeur = depart;\n  // Retourne les opérations publiques\n}\n',
        hint:
            'Retourne un objet de méthodes. Les deux fonctions peuvent lire la variable valeur grâce à leur closure.',
        review:
            'La fermeture garde un état privé entre appels. Vérifie départ négatif, lire avant incrément puis lire après plusieurs incréments. Cette correction structurelle ne lance pas JavaScript.',
        examples: [
          CodeExample('Départ 0, un ajout, lire()', '1'),
          CodeExample('Départ 4, trois ajouts, lire()', '7'),
          CodeExample('Départ -1, lire()', '-1'),
        ],
        checks: [
          CodeCheck(
            'La fabrique reçoit une valeur de départ',
            r'function\s+creerCompteur\s*\(\s*depart\s*\)',
          ),
          CodeCheck(
            'Un état local mutable est initialisé',
            r'let\s+valeur\s*=\s*depart',
          ),
          CodeCheck(
            'Une opération incrémente l’état',
            r'valeur\s*\+=\s*1|valeur\s*=\s*valeur\s*\+\s*1',
          ),
          CodeCheck(
            'L’état est exposé par des méthodes, sans innerHTML',
            r'ajouter\s*\([\s\S]*lire\s*\([\s\S]*return\s+valeur',
          ),
        ],
      ),
    ),
    Lesson(
      id: 'js-array',
      title: 'Grouper des valeurs',
      body:
          'Un tableau stocke des éléments dans un ordre. Les indices commencent à zéro. '
          'Pour const outils = ["stylo", "clavier"], outils[0] vaut "stylo".',
      question: 'Quel est le premier indice d’un tableau JavaScript ?',
      answers: ['1', '-1', '0'],
      correct: 2,
      explanation:
          'Le premier élément est à l’indice 0. La longueur n’est pas un indice valide.',
      task:
          'Écris chercherPremierPair(nombres) qui renvoie le premier nombre pair, ou null si aucun n’existe. Utilise une boucle et n’altère pas le tableau.',
      starter:
          'function chercherPremierPair(nombres) {\n  // Parcours et retourne le premier pair\n}\n',
      solution:
          'function chercherPremierPair(nombres) {\n  for (const nombre of nombres) {\n    if (nombre % 2 === 0) return nombre;\n  }\n  return null;\n}',
      challenge: CodeChallenge(
        language: 'JavaScript',
        starter:
            'function chercherPremierPair(nombres) {\n  // Parcours et retourne le premier pair\n}\n',
        hint:
            'Parcours avec for...of. Dès que le reste modulo 2 vaut zéro, retourne le nombre. Après la boucle, retourne null.',
        review:
            'Une liste vide et une liste sans pair doivent donner null ; une liste avec plusieurs pairs renvoie le premier dans l’ordre. Le tableau reste inchangé.',
        examples: [
          CodeExample('chercherPremierPair([1, 4, 6])', '4'),
          CodeExample('chercherPremierPair([])', 'null'),
          CodeExample('chercherPremierPair([1, 3, 5])', 'null'),
        ],
        checks: [
          CodeCheck(
            'La fonction accepte le tableau nombres',
            r'function\s+chercherPremierPair\s*\(\s*nombres\s*\)',
          ),
          CodeCheck(
            'Une boucle parcourt les éléments',
            r'for\s*\([^)]*\s+of\s+nombres\s*\)',
          ),
          CodeCheck('La parité est testée avec modulo', r'%\s*2\s*===?\s*0'),
          CodeCheck(
            'Les cas pair et sans résultat sont retournés',
            r'return\s+nombre[\s\S]*return\s+null',
          ),
        ],
      ),
    ),
    Lesson(
      id: 'js-function',
      title: 'Réutiliser une opération',
      body:
          'Une fonction peut recevoir des paramètres et renvoyer un résultat avec return. '
          'function double(n) { return n * 2; } renvoie le double du nombre fourni.',
      question: 'Que renvoie double(6) avec cette fonction ?',
      answers: ['6', '12', '"66"'],
      correct: 1,
      explanation: 'Le paramètre n vaut 6 ; 6 multiplié par 2 donne 12.',
      task:
          'Écris factorielle(n) avec une boucle. Accepte les entiers de 0 à 12, où 0! vaut 1 ; refuse le reste avec RangeError. Retourne le résultat calculé.',
      starter:
          'function factorielle(n) {\n  // Valide puis calcule avec une boucle\n}\n',
      solution:
          'function factorielle(n) {\n  if (!Number.isInteger(n) || n < 0 || n > 12) {\n    throw new RangeError("n doit être un entier entre 0 et 12");\n  }\n  let resultat = 1;\n  for (let facteur = 2; facteur <= n; facteur += 1) {\n    resultat *= facteur;\n  }\n  return resultat;\n}',
      challenge: CodeChallenge(
        language: 'JavaScript',
        starter:
            'function factorielle(n) {\n  // Valide puis calcule avec une boucle\n}\n',
        hint:
            'La valeur de départ 1 rend le cas 0 correct. Vérifie l’entier et les bornes, puis multiplie les facteurs de 2 jusqu’à n.',
        review:
            'Teste 0, 1, 5, une fraction et 13. Cette borne évite les très grands nombres et les dépassements du calcul exact JavaScript pour l’exercice.',
        examples: [
          CodeExample('factorielle(0), factorielle(1)', '1, 1'),
          CodeExample('factorielle(5)', '120'),
          CodeExample('factorielle(2.5), factorielle(13)', 'RangeError'),
        ],
        checks: [
          CodeCheck(
            'La fonction factorielle prend n',
            r'function\s+factorielle\s*\(\s*n\s*\)',
          ),
          CodeCheck(
            'Les entiers hors domaine sont rejetés',
            r'Number\.isInteger\s*\(\s*n\s*\)[\s\S]*n\s*<\s*0[\s\S]*n\s*>\s*12[\s\S]*RangeError',
          ),
          CodeCheck(
            'Une boucle multiplie les facteurs',
            r'for\s*\([\s\S]*facteur\s*<=\s*n[\s\S]*resultat\s*\*=',
          ),
          CodeCheck('Le résultat calculé est retourné', r'return\s+resultat'),
        ],
      ),
    ),
    ...javascriptPracticeLessons,
  ]),
  ...foundationCourses,
];

final _extendedCourses = <Course>[
  for (final course in baseCourses)
    if (expandedCurricula.containsKey(course.id))
      Course(
        course.id,
        course.name,
        'Manuels, bases, bibliothèques et projets · progression par contenu',
        course.symbol,
        course.color,
        [...?beginnerLessons[course.id], ...expandedCurricula[course.id]!],
        category: course.category,
        discovery: course.discovery,
      )
    else if (!discoveryExtensions.containsKey(course.id))
      course
    else
      Course(
        course.id,
        course.name,
        course.subtitle,
        course.symbol,
        course.color,
        [...course.lessons, ...discoveryExtensions[course.id]!],
        category: course.category,
        discovery: course.discovery,
      ),
];

// Each course owns its prerequisites. Starting a framework never relies on a
// previous course having been completed, and existing activity IDs stay intact.
final courses = <Course>[
  for (final course in _extendedCourses)
    Course(
      course.id,
      course.name,
      'Depuis les premiers pas, à ton rythme',
      course.symbol,
      course.color,
      _withCourseAdditions(course.id, [
        ...foundationLessonsFor(course.id),
        ...course.lessons,
      ]),
      category: course.category,
      discovery: course.discovery,
    ),
];

final lessonsById = {
  for (final course in courses)
    for (final lesson in course.lessons) lesson.id: lesson,
};

final coursesById = {for (final course in courses) course.id: course};

const knowledgeCards =
    <
      ({
        String id,
        String title,
        String body,
        String question,
        List<String> answers,
        int correct,
      })
    >[
      (
        id: 'semantic',
        title: 'Le sens avant l’apparence',
        body:
            'HTML structure le sens du contenu. CSS en règle la présentation. Une page reste plus facile à comprendre lorsque ses titres, listes et liens utilisent les bonnes balises.',
        question: 'Quel langage décrit la structure d’une page ?',
        answers: ['HTML', 'CSS', 'SQL'],
        correct: 0,
      ),
      (
        id: 'index',
        title: 'Le premier élément est zéro',
        body:
            'En Python et en JavaScript, les tableaux et les listes sont indexés à partir de zéro. Une collection de trois éléments possède les indices 0, 1 et 2.',
        question: 'Quel indice désigne le deuxième élément ?',
        answers: ['0', '1', '2'],
        correct: 1,
      ),
      (
        id: 'debug',
        title: 'Réduire avant de corriger',
        body:
            'Pour comprendre un bug, conserve le plus petit exemple qui le reproduit. Compare ensuite le résultat obtenu au résultat attendu en ne changeant qu’une chose à la fois.',
        question: 'Quel premier pas aide à analyser un bug ?',
        answers: [
          'Tout réécrire',
          'Reproduire un exemple minimal',
          'Changer toutes les variables',
        ],
        correct: 1,
      ),
    ];
