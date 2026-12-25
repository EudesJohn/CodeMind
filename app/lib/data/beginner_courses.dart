part of 'catalog.dart';

// Internal reading order. Text and examples are loaded from the fixed originals
// in library.json, not rewritten here. Original block IDs include their version.
const _pythonIntroFr = 'python-introduction-fr-35f7410fd26f3ffd';
const _pythonIntro = 'python-introduction-2d33b159c3113b8e';
const _pythonControl = 'python-controlflow-26b535094ab423c8';
const _htmlSyntax = 'mdn-html-syntax-68ccc480ae59caab';
const _htmlHeadings = 'mdn-html-headings-0a00651585dfba1c';

const beginnerLessons = <String, List<Lesson>>{
  'python': [
    Lesson.reading(
      id: 'py-start-language',
      title: 'Découvrir Python',
      body: 'Découverte du langage, de ses usages et de son interpréteur.',
      source: LessonReading([
        ReadingExcerpt('python-appetite-18a1c1ff0e369ebe', [
          1,
          7,
          8,
          9,
          10,
          11,
        ]),
      ]),
    ),
    Lesson.reading(
      id: 'py-start-interpreter',
      title: 'Lancer Python et lire un premier exemple',
      body: 'Démarrage de Python, mode interactif, saisie et résultats.',
      source: LessonReading([
        ReadingExcerpt('python-interpreter-55bfcf8ce88b85d1', [5, 6, 8]),
        ReadingExcerpt(_pythonIntro, [1]),
      ]),
    ),
    Lesson.reading(
      id: 'py-start-numbers',
      title: 'Faire ses premiers calculs',
      body: 'Lecture des nombres, des opérations et de leurs résultats.',
      source: LessonReading([
        ReadingExcerpt(_pythonIntroFr, [7, 9, 10, 11, 12, 13]),
      ]),
    ),
    Lesson.reading(
      id: 'py-start-variables',
      title: 'Comprendre une variable',
      body: 'Affectation, utilisation d’un nom et première erreur expliquée.',
      source: LessonReading([
        ReadingExcerpt(_pythonIntro, [16, 17, 18, 19, 20, 21]),
      ]),
    ),
    Lesson.reading(
      id: 'py-start-text',
      title: 'Écrire du texte entre guillemets',
      body: 'Chaînes de caractères, guillemets et assemblage de texte.',
      source: LessonReading([
        ReadingExcerpt(_pythonIntroFr, [27, 28, 38, 39]),
      ]),
    ),
    Lesson.reading(
      id: 'py-start-print',
      title: 'Afficher un résultat avec print',
      body: 'Lecture de print, de ses arguments et de la sortie affichée.',
      source: LessonReading([
        ReadingExcerpt(_pythonIntroFr, [29, 30]),
        ReadingExcerpt(_pythonIntro, [112, 113]),
      ]),
    ),
    Lesson.reading(
      id: 'py-start-comments',
      title: 'Reconnaître un commentaire',
      body: 'Commentaires et distinction entre explications et instructions.',
      source: LessonReading([
        ReadingExcerpt(_pythonIntro, [3, 4, 5]),
      ]),
    ),
    Lesson.reading(
      id: 'py-start-lists',
      title: 'Regrouper des valeurs dans une liste',
      body: 'Listes, crochets, indices et modification d’un élément.',
      source: LessonReading([
        ReadingExcerpt(_pythonIntro, [85, 86, 87, 88, 91, 92]),
        ReadingExcerpt(_pythonIntroFr, [95, 96]),
      ]),
    ),
    Lesson.reading(
      id: 'py-start-blocks',
      title: 'Lire un bloc indenté et une boucle',
      body: 'Lecture pas à pas de l’indentation, des comparaisons et de while.',
      source: LessonReading([
        ReadingExcerpt(_pythonIntro, [106, 107, 108, 109, 110, 111]),
      ]),
      estimatedMinutes: 15,
    ),
    Lesson.reading(
      id: 'py-start-functions',
      title: 'Comprendre une fonction avant d’en écrire',
      body: 'Définition d’une fonction : def, nom, paramètres, corps et appel.',
      source: LessonReading([
        ReadingExcerpt(_pythonControl, [82, 80, 81, 83, 86, 87]),
      ]),
      estimatedMinutes: 15,
    ),
    Lesson.reading(
      id: 'py-start-return',
      title: 'Distinguer afficher et renvoyer un résultat',
      body: 'Lecture de return et comparaison entre résultat et affichage.',
      source: LessonReading([
        ReadingExcerpt(_pythonControl, [88, 89, 90, 91, 92, 93]),
      ]),
      estimatedMinutes: 15,
    ),
  ],
  'html': [
    Lesson.reading(
      id: 'html-start-web',
      title: 'Découvrir HTML et les pages web',
      body: 'Rôle du HTML, navigateur, contenu et fichiers .html.',
      source: LessonReading([
        ReadingExcerpt(_htmlSyntax, [11, 12, 13, 14, 15, 18, 19]),
      ]),
    ),
    Lesson.reading(
      id: 'html-start-tags',
      title: 'Comprendre une balise et son contenu',
      body: 'Balise ouvrante, contenu, balise fermante et imbrication.',
      source: LessonReading([
        ReadingExcerpt(_htmlSyntax, [
          15,
          21,
          23,
          24,
          25,
          26,
          37,
          38,
          39,
          40,
          41,
          42,
          43,
          44,
        ]),
      ]),
      estimatedMinutes: 15,
    ),
    Lesson.reading(
      id: 'html-start-attributes',
      title: 'Lire un attribut et sa valeur',
      body: 'Attributs, espaces, signe égal et valeurs entre guillemets.',
      source: LessonReading([
        ReadingExcerpt(_htmlSyntax, [51, 53, 54, 55, 56, 57, 86, 94]),
      ]),
    ),
    Lesson.reading(
      id: 'html-start-document',
      title: 'Comprendre la structure d’une page',
      body: 'Document complet : doctype, html, head, title et body.',
      source: LessonReading([
        ReadingExcerpt(_htmlSyntax, [
          103,
          104,
          105,
          106,
          107,
          110,
          111,
          112,
          113,
          114,
          115,
        ]),
      ]),
      estimatedMinutes: 15,
    ),
    Lesson.reading(
      id: 'html-start-file',
      title: 'Créer un fichier et l’ouvrir dans le navigateur',
      body: 'Éditeur, enregistrement de index.html et ouverture de la page.',
      source: LessonReading([
        ReadingExcerpt(_htmlSyntax, [118, 119, 120, 122, 124]),
      ]),
    ),
    Lesson.reading(
      id: 'html-start-headings',
      title: 'Comprendre les titres et les paragraphes',
      body: 'Paragraphes, rôle de h1 et niveaux de titres expliqués.',
      source: LessonReading([
        ReadingExcerpt(_htmlHeadings, [
          13,
          14,
          15,
          16,
          17,
          18,
          19,
          20,
          21,
          22,
          23,
          24,
          25,
          26,
        ]),
      ]),
      estimatedMinutes: 15,
    ),
  ],
};
