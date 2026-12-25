import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:flutter/services.dart';

class SuppliedChapter {
  const SuppliedChapter(this.title, this.page, {this.id = '', this.lastPage});
  final String title;
  final int page;
  final String id;
  final int? lastPage;
}

class SuppliedPassage {
  const SuppliedPassage(this.document, this.page, this.title);
  final SuppliedDocument document;
  final int page;
  final String title;
}

class DocumentLearningNote {
  const DocumentLearningNote(this.title, this.text, {this.code = ''});
  final String title, text;
  final String code;
}

// Keep the supplied pages intact. These explicit teaching notes explain a
// historical behavior or a known typo before a learner tries the original code.
const suppliedDocumentLearningNotes = <String, Map<int, DocumentLearningNote>>{
  'python-2022': {
    5: DocumentLearningNote(
      'Avant de lancer une commande',
      'La commande pip installe un paquet depuis le terminal. Pour ton Python actuel, utilise python -m pip install teachpyx afin d’installer dans le même interpréteur. L’installation demande une connexion. Tu peux travailler les premiers calculs, variables et boucles sans ce paquet. Le laboratoire de l’application exécute les exemples Python simples ; il n’installe pas de paquets.',
    ),
    6: DocumentLearningNote(
      'Les accents avec Python 3',
      'Le passage sur les accents décrit un ancien contexte Python 2. Avec Python 3, les fichiers source sont lus en UTF-8 par défaut : print("été") est valide dans un fichier enregistré en UTF-8. Une déclaration d’encodage n’est donc pas nécessaire pour commencer. Une erreur de décodage peut signaler qu’un fichier a été enregistré avec un autre encodage.',
    ),
    8: DocumentLearningNote(
      'Garder les espaces de la boucle',
      'Dans ce calcul, la ligne somme = somme + i appartient à la boucle : elle commence par quatre espaces. La dernière ligne print(somme) revient au bord gauche et affiche 55 après les dix additions. Le texte sélectionnable peut perdre ces décalages ; la page agrandie et l’exemple ci-dessous les conservent. Le laboratoire reprend cet exemple prêt à essayer.',
      code:
          'n = 11\nsomme = 0\nfor i in range(1, n):\n    somme = somme + i\nprint(somme)',
    ),
  },
  'typescript-2021': {
    5: DocumentLearningNote(
      'Une configuration complète avant de compiler',
      'La ligne outDir de cette page est tronquée. Pour tes premiers essais, pars d’un fichier bonjour.ts et lance tsc bonjour.ts --strict --noEmitOnError, puis node bonjour.js uniquement si la compilation réussit. outDir sert ensuite à choisir le dossier des fichiers JavaScript produits ; sa valeur doit être une chaîne complète, par exemple "outDir": "./dist" dans compilerOptions de tsconfig.json.',
    ),
    25: DocumentLearningNote(
      'Ce que signifie this dans une fonction fléchée',
      'Une fonction fléchée peut utiliser this : elle reprend le this du contexte où elle est créée. Elle ne reçoit pas un nouveau this lors de son appel. La phrase qui le dit « inutilisable » est donc à corriger ainsi : utilise une fonction classique lorsqu’une méthode doit recevoir son propre this selon l’objet qui l’appelle.',
    ),
  },
};

class SuppliedPage {
  SuppliedPage(this.number, this.text, {this.render});
  final int number;
  final String text;
  final Map<String, dynamic>? render;
  Future<Uint8List>? _image;

  Future<Uint8List> image() {
    final loading = _image ??= _loadImage();
    loading.then<void>(
      (_) {},
      onError: (Object error, StackTrace stack) {
        if (identical(_image, loading)) _image = null;
        if (render?['asset'] case final String asset) rootBundle.evict(asset);
      },
    );
    return loading;
  }

  Future<Uint8List> _loadImage() async {
    final metadata = render;
    if (metadata == null ||
        !RegExp(
          r'^assets/documentary/course_document_pages/[a-z0-9-]+\.(webp|png)$',
        ).hasMatch(metadata['asset'] as String? ?? '')) {
      throw const FormatException('Rendu de page indisponible.');
    }
    final data = await rootBundle.load(metadata['asset'] as String);
    final bytes = data.buffer.asUint8List(
      data.offsetInBytes,
      data.lengthInBytes,
    );
    if (sha256.convert(bytes).toString() != metadata['sha256']) {
      throw const FormatException('Rendu du document modifié.');
    }
    return bytes;
  }
}

class SuppliedDocument {
  SuppliedDocument(this.data);
  final Map<String, dynamic> data;
  String get id => data['id'] as String;
  String get title => data['title'] as String;
  String get snapshot => data['sha256'] as String;
  int get pageCount => data['pages'] as int;
  DocumentLearningNote? learningNote(int page) =>
      suppliedDocumentLearningNotes[id]?[page];
  List<String> get courseIds => (data['courseIds'] as List).cast<String>();
  List<SuppliedChapter> get chapters => [
    for (final row in (data['chapters'] as List).cast<Map<String, dynamic>>())
      SuppliedChapter(
        row['title'] as String,
        row['page'] as int,
        id: row['id'] as String? ?? '',
        lastPage: row['lastPage'] as int?,
      ),
  ];
  final _parts = <String, Future<List<SuppliedPage>>>{};

  String readingKey(int page) => 'supplied:${snapshot.substring(0, 16)}:$page';

  Future<SuppliedPage> page(int number) async {
    if (number < 1 || number > pageCount) {
      throw const FormatException('Page inconnue.');
    }
    final metadata = (data['parts'] as List)
        .cast<Map<String, dynamic>>()
        .where((row) => number >= row['firstPage'] && number <= row['lastPage'])
        .firstOrNull;
    if (metadata == null) {
      throw const FormatException('Page absente de la copie locale.');
    }
    final asset = metadata['asset'] as String;
    final loading = _parts.putIfAbsent(asset, () async {
      final raw = await rootBundle.loadString(asset);
      if (sha256.convert(utf8.encode(raw)).toString() != metadata['sha256']) {
        throw const FormatException('Le texte du document a été modifié.');
      }
      final part = jsonDecode(raw) as Map<String, dynamic>;
      if (part['schemaVersion'] != 1 || part['documentId'] != id) {
        throw const FormatException('Partie de document inconnue.');
      }
      final pages = [
        for (final row in (part['pages'] as List).cast<Map<String, dynamic>>())
          SuppliedPage(
            row['number'] as int,
            row['text'] as String,
            render: (row['render'] as Map?)?.cast<String, dynamic>(),
          ),
      ];
      if (pages.length !=
          (metadata['lastPage'] as int) - (metadata['firstPage'] as int) + 1) {
        throw const FormatException('Partie de document incomplète.');
      }
      for (var index = 0; index < pages.length; index++) {
        if (pages[index].number != (metadata['firstPage'] as int) + index) {
          throw const FormatException('Ordre des pages invalide.');
        }
      }
      return pages;
    });
    try {
      final pages = await loading;
      return pages.firstWhere((row) => row.number == number);
    } catch (_) {
      if (identical(_parts[asset], loading)) _parts.remove(asset);
      rootBundle.evict(asset);
      rethrow;
    }
  }
}

class SuppliedDocuments {
  SuppliedDocuments._(this.documents, this.supportMappings);
  final List<SuppliedDocument> documents;
  final Map<String, List<String>> supportMappings;
  static Future<SuppliedDocuments> load() async => SuppliedDocuments.decode(
    await rootBundle.loadString('assets/documentary/course_documents.json'),
  );

  List<SuppliedDocument> forCourse(String courseId) => documents
      .where(
        (document) =>
            document.courseIds.contains(courseId) ||
            (supportMappings[courseId] ?? const []).any(
              (reference) => reference.startsWith('${document.id}/'),
            ),
      )
      .toList();

  /// Resolve only an explicit chapter ID or physical page, never a fuzzy title.
  SuppliedPassage? passage(String reference) {
    for (final document in documents) {
      if (reference.startsWith('${document.id}/')) {
        final id = reference.substring(document.id.length + 1);
        final chapter = document.chapters
            .where((row) => row.id == id)
            .firstOrNull;
        if (chapter != null) {
          return SuppliedPassage(document, chapter.page, chapter.title);
        }
      }
      final match = RegExp(
        '^${RegExp.escape(document.id)}-p([0-9]{4})\$',
      ).firstMatch(reference);
      if (match != null) {
        final page = int.parse(match.group(1)!);
        if (page >= 1 && page <= document.pageCount) {
          return SuppliedPassage(document, page, 'Page $page');
        }
      }
    }
    return null;
  }

  factory SuppliedDocuments.decode(String raw) {
    final data = jsonDecode(raw) as Map<String, dynamic>;
    if (data['schemaVersion'] != 1) {
      throw const FormatException('Catalogue de documents inconnu.');
    }
    final documents = <SuppliedDocument>[];
    final seen = <String>{};
    for (final row
        in (data['documents'] as List).cast<Map<String, dynamic>>()) {
      final id = row['id'] as String;
      final count = row['pages'] as int;
      if (!seen.add(id) ||
          !RegExp(r'^[a-z0-9-]+$').hasMatch(id) ||
          count < 1 ||
          (row['title'] as String).trim().isEmpty ||
          !RegExp(r'^[a-f0-9]{64}$').hasMatch(row['sha256'] as String)) {
        throw const FormatException('Document invalide.');
      }
      var nextPage = 1;
      for (final part in (row['parts'] as List).cast<Map<String, dynamic>>()) {
        if (!RegExp(
              r'^assets/documentary/course_documents/[a-z0-9-]+\.json$',
            ).hasMatch(part['asset'] as String) ||
            !RegExp(r'^[a-f0-9]{64}$').hasMatch(part['sha256'] as String) ||
            part['firstPage'] != nextPage ||
            (part['lastPage'] as int) < nextPage) {
          throw const FormatException('Partie du document invalide.');
        }
        nextPage = (part['lastPage'] as int) + 1;
      }
      if (nextPage != count + 1) {
        throw const FormatException('Document incomplet.');
      }
      final chapterIds = <String>{};
      for (final chapter
          in (row['chapters'] as List).cast<Map<String, dynamic>>()) {
        final chapterId = chapter['id'] as String?;
        final lastPage = chapter['lastPage'] as int?;
        if ((chapter['page'] as int) < 1 ||
            (chapter['page'] as int) > count ||
            (chapter['title'] as String).trim().isEmpty ||
            (chapterId != null &&
                (chapterId.isEmpty || !chapterIds.add(chapterId))) ||
            (lastPage != null &&
                (lastPage < (chapter['page'] as int) || lastPage > count))) {
          throw const FormatException('Chapitre invalide.');
        }
      }
      documents.add(SuppliedDocument(Map.unmodifiable(row)));
    }
    final supports = <String, List<String>>{};
    final library = SuppliedDocuments._(List.unmodifiable(documents), supports);
    for (final row
        in (data['supportMappings'] as List? ?? const [])
            .cast<Map<String, dynamic>>()) {
      final courseId = row['courseId'] as String;
      final references = (row['orderedSectionRefs'] as List).cast<String>();
      if (supports.containsKey(courseId) ||
          references.toSet().length != references.length ||
          references.any((reference) => library.passage(reference) == null)) {
        throw const FormatException('Rappel documentaire inconnu ou ambigu.');
      }
      supports[courseId] = List.unmodifiable(references);
    }
    return SuppliedDocuments._(
      List.unmodifiable(documents),
      Map.unmodifiable(supports),
    );
  }
}
