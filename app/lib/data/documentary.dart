import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:flutter/services.dart';
import '../platform/services.dart' as platform;
import 'catalog.dart' show LessonReading;

String documentSearchKey(String text) {
  var result = text.toLowerCase();
  const accents = {
    'à': 'a',
    'â': 'a',
    'ä': 'a',
    'é': 'e',
    'è': 'e',
    'ê': 'e',
    'ë': 'e',
    'î': 'i',
    'ï': 'i',
    'ô': 'o',
    'ö': 'o',
    'ù': 'u',
    'û': 'u',
    'ü': 'u',
    'ç': 'c',
    'œ': 'oe',
  };
  for (final entry in accents.entries) {
    result = result.replaceAll(entry.key, entry.value);
  }
  return result;
}

bool isOriginalUrl(String value) {
  if (value.contains(RegExp(r'[\x00-\x20\x7f\\]'))) return false;
  final uri = Uri.tryParse(value);
  return uri != null &&
      uri.scheme == 'https' &&
      uri.userInfo.isEmpty &&
      uri.host.contains('.') &&
      uri.port == 443 &&
      !uri.host.endsWith('.local') &&
      !uri.host.endsWith('.localhost') &&
      !RegExp(r'^[0-9.:]+$').hasMatch(uri.host);
}

Future<void> openOriginal(String value) {
  if (!isOriginalUrl(value)) {
    throw const FormatException('Adresse originale invalide.');
  }
  return platform.openOriginal(value);
}

String _digest(String value) => sha256.convert(utf8.encode(value)).toString();
Map<String, dynamic> _object(dynamic value) {
  if (value is! Map<String, dynamic>) {
    throw const FormatException('Objet documentaire invalide.');
  }
  return value;
}

List<dynamic> _list(dynamic value) {
  if (value is! List) {
    throw const FormatException('Collection documentaire invalide.');
  }
  return value;
}

String _text(Map<String, dynamic> value, String key) {
  final text = value[key];
  if (text is! String || text.isEmpty) {
    throw FormatException('Champ documentaire manquant : $key');
  }
  return text;
}

class DocumentarySource {
  DocumentarySource._(this.data);
  final Map<String, dynamic> data;
  String get id => data['id'] as String;
  String get courseId => data['courseId'] as String;
  String get courseName => data['courseName'] as String;
  String get title => data['title'] as String;
  String get url => data['url'] as String;
  String get domain => data['domain'] as String;
  String? get accessedAt => data['accessedAt'] as String?;
  bool get accessed => data['accessStatus'] == 'consulted';
}

class DocumentBlock {
  DocumentBlock._(this.id, this.kind, this.text, this.anchor, this.heading)
    : searchText = documentSearchKey('$heading $text');
  final String id, kind, text, anchor, heading, searchText;
}

class ReadingBlock {
  const ReadingBlock(this.original, {String? frenchCode, this.explanation = ''})
    : _frenchCode = frenchCode;

  final DocumentBlock original;
  final String? _frenchCode;
  final String explanation;
  String get id => original.id;
  String get kind => original.kind;
  String get text => _frenchCode ?? original.text;
  bool get adapted => _frenchCode != null;
}

class DocumentSection {
  const DocumentSection(this.title, this.blocks);
  final String title;
  final List<DocumentBlock> blocks;
}

class OriginalDocument {
  OriginalDocument._(this.data, this.blocks) {
    final grouped = <DocumentSection>[];
    var current = <DocumentBlock>[];
    var title = this.title;
    for (final block in blocks) {
      if (block.kind == 'heading' && current.isNotEmpty) {
        grouped.add(DocumentSection(title, List.unmodifiable(current)));
        current = [];
      }
      if (block.kind == 'heading') title = block.text;
      current.add(block);
    }
    if (current.isNotEmpty) {
      grouped.add(DocumentSection(title, List.unmodifiable(current)));
    }
    sections = List.unmodifiable(grouped);
  }
  final Map<String, dynamic> data;
  final List<DocumentBlock> blocks;
  late final List<DocumentSection> sections;
  String get id => data['id'] as String;
  String get sourceId => data['sourceId'] as String;
  String get courseId => data['courseId'] as String;
  String get title => data['title'] as String;
  String get url => data['url'] as String;
  String get edition => data['edition'] as String;
  String get versionLabel => courseId == 'python' ? 'Python $edition' : edition;
  String get publisher => data['publisher'] as String;
  String get accessedAt => data['accessedAt'] as String;
  String get rawSha256 => data['rawSha256'] as String;
  String get license => data['license'] as String;
  String get transformation => data['transformation'] as String;
  List<String> get noticeIds => List<String>.from(data['noticeIds'] as List);
  String originalFor(DocumentBlock block) => block.anchor.isEmpty
      ? url
      : Uri.parse(url).replace(fragment: block.anchor).toString();
}

class DocumentNotice {
  const DocumentNotice(this.id, this.title, this.url, this.text);
  final String id, title, url, text;
}

class DocumentHit {
  const DocumentHit(this.document, this.block, this.score);
  final OriginalDocument document;
  final DocumentBlock block;
  final int score;
}

class DocumentLibrary {
  DocumentLibrary._(
    this.sources,
    this.documents,
    this.notices,
    this.generatedAt,
    this._frenchReadingCode,
  );
  final List<DocumentarySource> sources;
  final List<OriginalDocument> documents;
  final Map<String, DocumentNotice> notices;
  final String generatedAt;
  final Map<String, ReadingBlock> _frenchReadingCode;
  static Future<DocumentLibrary>? _cached;

  List<({OriginalDocument document, List<ReadingBlock> blocks})> resolveReading(
    LessonReading reading,
  ) => [
    for (final excerpt in reading.excerpts)
      _resolveExcerpt(excerpt.documentId, excerpt.blockIndexes),
  ];

  ({OriginalDocument document, List<ReadingBlock> blocks}) _resolveExcerpt(
    String documentId,
    List<int> indexes,
  ) {
    final document = documents.where((d) => d.id == documentId).firstOrNull;
    if (document == null ||
        indexes.isEmpty ||
        indexes.toSet().length != indexes.length ||
        indexes.any((i) => i < 0 || i >= document.blocks.length)) {
      throw const FormatException('Passage d’introduction indisponible.');
    }
    return (
      document: document,
      blocks: [
        for (final i in indexes)
          _frenchReadingCode[document.blocks[i].id] ??
              ReadingBlock(document.blocks[i]),
      ],
    );
  }

  static Future<DocumentLibrary> load({bool reload = false}) {
    if (reload) _cached = null;
    return _cached ??=
        Future.wait([
          rootBundle.loadString('assets/documentary/library.json'),
          rootBundle.loadString('assets/documentary/lesson_code_fr.json'),
        ]).then(
          (assets) => DocumentLibrary.decode(
            assets[0],
            lessonCodeTranslations: assets[1],
          ),
        );
  }

  factory DocumentLibrary.decode(
    String source, {
    String? lessonCodeTranslations,
  }) {
    if (source.length > 8 * 1024 * 1024) {
      throw const FormatException('Bibliothèque trop volumineuse.');
    }
    final envelope = _object(jsonDecode(source));
    final payload = _text(envelope, 'payload');
    if (envelope['schemaVersion'] != 1 ||
        _digest(payload) != envelope['sha256']) {
      throw const FormatException('Intégrité de la bibliothèque incorrecte.');
    }
    final data = _object(jsonDecode(payload));
    if (data['schemaVersion'] != 1) {
      throw const FormatException('Version documentaire non prise en charge.');
    }
    final identifiers = <String>{};
    Map<String, dynamic> entry(dynamic value) {
      final item = _object(value);
      if (!identifiers.add(_text(item, 'id')) ||
          !isOriginalUrl(_text(item, 'url'))) {
        throw const FormatException(
          'Identifiant ou adresse documentaire invalide.',
        );
      }
      return Map.unmodifiable(item);
    }

    final sources = _list(data['sources'])
        .map((value) {
          final item = entry(value);
          for (final field in ['courseId', 'courseName', 'title', 'domain']) {
            _text(item, field);
          }
          if (item['status'] != 'reference_only' ||
              item['reviewedAt'] != null) {
            throw const FormatException(
              'Une référence ne constitue pas une validation.',
            );
          }
          return DocumentarySource._(item);
        })
        .toList(growable: false);
    final notices = <String, DocumentNotice>{};
    for (final value in _list(data['notices'])) {
      final item = entry(value);
      final text = _text(item, 'text');
      if (_digest(text) != item['sha256']) {
        throw const FormatException('Notice altérée.');
      }
      final notice = DocumentNotice(
        _text(item, 'id'),
        _text(item, 'title'),
        _text(item, 'url'),
        text,
      );
      notices[notice.id] = notice;
    }
    final sourceIds = sources.map((s) => s.id).toSet();
    final documents = _list(data['documents'])
        .map((value) {
          final item = entry(value);
          final rights = _object(item['rights']);
          if (item['status'] != 'original_capture' ||
              item['reviewedAt'] != null ||
              !sourceIds.contains(item['sourceId']) ||
              [
                'retainText',
                'redistribute',
                'lexicalIndex',
              ].any((key) => rights[key] != true) ||
              _list(item['noticeIds']).isEmpty ||
              _list(item['noticeIds']).any((id) => !notices.containsKey(id))) {
            throw const FormatException(
              'Provenance ou droits documentaires incomplets.',
            );
          }
          for (final field in [
            'title',
            'courseId',
            'edition',
            'publisher',
            'accessedAt',
            'rawSha256',
            'license',
            'transformation',
          ]) {
            _text(item, field);
          }
          final blocks = _list(item['blocks'])
              .map((value) {
                final block = _object(value);
                final id = _text(block, 'id');
                final text = _text(block, 'text');
                final kind = _text(block, 'kind');
                if (!identifiers.add(id) ||
                    _digest(text) != block['sha256'] ||
                    !{'heading', 'text', 'code'}.contains(kind) ||
                    block['anchor'] is! String ||
                    block['heading'] is! String) {
                  throw const FormatException('Passage documentaire altéré.');
                }
                return DocumentBlock._(
                  id,
                  kind,
                  text,
                  block['anchor'] as String,
                  block['heading'] as String,
                );
              })
              .toList(growable: false);
          if (blocks.isEmpty) {
            throw const FormatException('Document sans passage.');
          }
          return OriginalDocument._(item, List.unmodifiable(blocks));
        })
        .toList(growable: false);
    final frenchCode = <String, ReadingBlock>{};
    if (lessonCodeTranslations != null) {
      final translations = _object(jsonDecode(lessonCodeTranslations));
      if (translations['schemaVersion'] != 1 ||
          translations['language'] != 'fr') {
        throw const FormatException('Version des exemples français invalide.');
      }
      final originals = {
        for (final document in documents)
          for (final block in document.blocks) block.id: block,
      };
      for (final value in _list(translations['blocks'])) {
        final item = _object(value);
        final blockId = _text(item, 'sourceBlockId');
        final original = originals[blockId];
        if (original == null ||
            original.kind != 'code' ||
            _digest(original.text) != item['sourceSha256'] ||
            frenchCode.containsKey(blockId) ||
            (item['explanation'] != null && item['explanation'] is! String)) {
          throw const FormatException(
            'La source d’un exemple français ne correspond plus à l’original.',
          );
        }
        frenchCode[blockId] = ReadingBlock(
          original,
          frenchCode: _text(item, 'text'),
          explanation: item['explanation'] as String? ?? '',
        );
      }
    }
    return DocumentLibrary._(
      List.unmodifiable(sources),
      List.unmodifiable(documents),
      Map.unmodifiable(notices),
      _text(data, 'generatedAt'),
      Map.unmodifiable(frenchCode),
    );
  }

  /// Lexical search only. Every result is an exact passage; no generated answer.
  List<DocumentHit> search(String query, {String? courseId, int limit = 30}) {
    const stop = {
      'le',
      'la',
      'les',
      'un',
      'une',
      'des',
      'de',
      'du',
      'dans',
      'en',
      'et',
      'ou',
      'est',
      'ce',
      'ces',
      'avec',
      'pour',
      'sur',
      'comment',
      'que',
      'qui',
      'the',
      'of',
      'to',
      'a',
      'an',
    };
    final tokens = RegExp(r'[a-z0-9_]+')
        .allMatches(documentSearchKey(query))
        .map((m) => m.group(0)!)
        .where((t) => t.length > 1 && !stop.contains(t))
        .toSet();
    if (tokens.isEmpty) return [];
    final hits = <DocumentHit>[];
    for (final document in documents) {
      if (courseId != null && document.courseId != courseId) continue;
      for (final block in document.blocks) {
        if (block.kind == 'heading' ||
            !tokens.every(block.searchText.contains)) {
          continue;
        }
        final heading = documentSearchKey(block.heading);
        final score = tokens.fold<int>(
          0,
          (s, token) => s + (heading.contains(token) ? 4 : 1),
        );
        hits.add(DocumentHit(document, block, score));
      }
    }
    hits.sort((a, b) {
      final score = b.score.compareTo(a.score);
      return score != 0 ? score : a.block.id.compareTo(b.block.id);
    });
    return List.unmodifiable(hits.take(limit));
  }
}
