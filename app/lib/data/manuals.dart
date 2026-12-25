import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart' show compute, SynchronousFuture;
import 'documentary.dart' show isOriginalUrl, documentSearchKey;

class ManualBlock {
  const ManualBlock(this.kind, this.text);
  final String kind, text;
}

Map<String, List<ManualBlock>> _decodeManualPart(String text) {
  final data = jsonDecode(text) as Map<String, dynamic>;
  if (data['schemaVersion'] != 1) {
    throw const FormatException('Partie inconnue.');
  }
  final result = <String, List<ManualBlock>>{};
  for (final row in (data['sections'] as List).cast<Map<String, dynamic>>()) {
    final id = row['id'] as String;
    final blocks = <ManualBlock>[];
    for (final block in (row['blocks'] as List).cast<Map<String, dynamic>>()) {
      if (!{'text', 'heading', 'code'}.contains(block['kind']) ||
          (block['text'] as String).trim().isEmpty) {
        throw const FormatException('Passage invalide.');
      }
      blocks.add(ManualBlock(block['kind'] as String, block['text'] as String));
    }
    if (blocks.isEmpty || result.containsKey(id)) {
      throw const FormatException('Passage absent ou dupliqué.');
    }
    result[id] = List.unmodifiable(blocks);
  }
  return result;
}

class ManualSection {
  ManualSection(
    this.id,
    this.title,
    this.stage,
    this.url,
    this.blocks, {
    this.depth = 1,
    this.part,
    String excerpt = '',
  }) : searchText = documentSearchKey('$title $stage $excerpt');
  final String id, title, stage, url;
  final String searchText;
  final List<ManualBlock> blocks;
  final int depth;
  final String? part;
}

class ManualDocument {
  ManualDocument._(this.data, this.sections);
  final Map<String, dynamic> data;
  final List<ManualSection> sections;
  final _partCache = <String, Future<Map<String, List<ManualBlock>>>>{};
  String get id => data['id'] as String;
  String get title => data['title'] as String;
  String get url => data['url'] as String;
  String get license => data['license'] as String;
  String get licenseText => data['licenseText'] as String;
  String get snapshot => data['snapshot'] as String;
  int get pages => data['pages'] as int;
  List<String> get stages => sections.map((row) => row.stage).toSet().toList();
  List<String> get limitations =>
      List<String>.from(data['limitations'] as List? ?? []);
  bool get partial =>
      (data['failedPages'] as List? ?? []).isNotEmpty ||
      (data['pendingPages'] as List? ?? []).isNotEmpty;
  String get scopeDescription => data['scopeDescription'] as String? ?? '';
  String? get publisher => data['publisher'] as String?;

  Future<List<ManualBlock>> blocksFor(ManualSection section) async {
    if (section.part == null) return section.blocks;
    final asset = section.part!;
    var loading = _partCache.remove(asset);
    loading ??= () async {
      final text = await rootBundle.loadString(asset);
      final entry = (data['parts'] as List)
          .cast<Map<String, dynamic>>()
          .firstWhere((row) => row['asset'] == asset);
      if (sha256.convert(utf8.encode(text)).toString() != entry['sha256']) {
        throw const FormatException('Passages du manuel modifiés.');
      }
      return compute(_decodeManualPart, text);
    }();
    _partCache[asset] = loading;
    final pending = loading;
    pending.then<void>(
      (_) {},
      onError: (Object error, StackTrace stack) {
        if (identical(_partCache[asset], pending)) _partCache.remove(asset);
        rootBundle.evict(asset);
      },
    );
    while (_partCache.length > 3) {
      _partCache.remove(_partCache.keys.first);
    }
    final part = await loading;
    return part[section.id] ??
        (throw const FormatException('Passage absent de la copie locale.'));
  }

  String readKey(ManualSection section) {
    final retained = data['readingSnapshots'] as Map<String, dynamic>?;
    final revision = retained?[section.id] as String? ?? snapshot;
    return 'manual:${revision.substring(0, 16)}:${section.id}';
  }

  ManualSection? nextUnread(Set<String> read) =>
      sections.where((row) => !read.contains(readKey(row))).firstOrNull;

  List<ManualSection> forStages(List<String>? names) => names == null
      ? sections
      : sections.where((row) => names.contains(row.stage)).toList();

  List<ManualSection> select({List<String>? stages, List<String>? ids}) {
    final available = forStages(stages);
    if (ids == null) return available;
    final byId = {for (final section in available) section.id: section};
    final selected = <ManualSection>[];
    for (final id in ids) {
      final section = byId.remove(id);
      if (section != null) selected.add(section);
    }
    return selected;
  }

  /// Resolve a project to the original passages already present in the book.
  /// A URL without a matching passage remains an external reference.
  List<ManualSection> forProject(String url, {String? scope, String? until}) {
    final target = Uri.parse(scope ?? url);
    final fragment = target.fragment;
    final page = target.removeFragment().toString();
    if (fragment.isNotEmpty) {
      final start = sections.indexWhere((row) => row.url == target.toString());
      if (start < 0) return const [];
      if (until != null) {
        final end = sections.indexWhere((row) => row.url == until, start + 1);
        return end > start ? sections.sublist(start, end) : const [];
      }
      final result = <ManualSection>[sections[start]];
      for (final row in sections.skip(start + 1)) {
        if (Uri.parse(row.url).removeFragment().toString() != page ||
            row.depth <= sections[start].depth) {
          break;
        }
        result.add(row);
      }
      return result;
    }
    final prefix = page.endsWith('index.html')
        ? page.substring(0, page.length - 'index.html'.length)
        : page;
    return sections.where((row) {
      final candidate = Uri.parse(row.url).removeFragment().toString();
      return candidate == page ||
          (prefix.endsWith('/') && candidate.startsWith(prefix));
    }).toList();
  }

  factory ManualDocument.decode(String source) {
    final data = jsonDecode(source) as Map<String, dynamic>;
    if (!{1, 2}.contains(data['schemaVersion']) ||
        !isOriginalUrl(data['url'] as String? ?? '') ||
        !isOriginalUrl(data['licenseUrl'] as String? ?? '') ||
        !RegExp(
          r'^[a-f0-9]{64}$',
        ).hasMatch(data['snapshot'] as String? ?? '') ||
        (data['licenseText'] as String? ?? '').isEmpty) {
      throw const FormatException('Manuel ou provenance invalide.');
    }
    final ids = <String>{};
    final sections = <ManualSection>[];
    final parts = <String>{};
    for (final row
        in (data['parts'] as List? ?? []).cast<Map<String, dynamic>>()) {
      final asset = row['asset'] as String? ?? '';
      if (!RegExp(r'^assets/manuals/parts/[a-z0-9-]+\.json$').hasMatch(asset) ||
          !RegExp(r'^[a-f0-9]{64}$').hasMatch(row['sha256'] as String? ?? '') ||
          !parts.add(asset)) {
        throw const FormatException('Partie de manuel invalide.');
      }
    }
    for (final value in data['sections'] as List) {
      final row = value as Map<String, dynamic>;
      final id = row['id'] as String;
      if (id.isEmpty || !ids.add(id) || !isOriginalUrl(row['url'] as String)) {
        throw const FormatException('Section de manuel invalide.');
      }
      final blocks = <ManualBlock>[];
      if (row['part'] != null && !parts.contains(row['part'])) {
        throw const FormatException('Partie du passage inconnue.');
      }
      for (final value in row['blocks'] as List? ?? []) {
        final block = value as Map<String, dynamic>;
        if (!{'text', 'heading', 'code'}.contains(block['kind']) ||
            (block['text'] as String).trim().isEmpty) {
          throw const FormatException('Passage de manuel invalide.');
        }
        blocks.add(
          ManualBlock(block['kind'] as String, block['text'] as String),
        );
      }
      if (blocks.isEmpty &&
          (data['schemaVersion'] != 2 || !parts.contains(row['part']))) {
        throw const FormatException('Section vide.');
      }
      sections.add(
        ManualSection(
          id,
          row['title'] as String,
          row['stage'] as String,
          row['url'] as String,
          List.unmodifiable(blocks),
          depth:
              row['depth'] as int? ??
              (row['blocks'] as List? ?? [])
                      .cast<Map<String, dynamic>>()
                      .where((block) => block['kind'] == 'heading')
                      .firstOrNull?['depth']
                  as int? ??
              1,
          part: row['part'] as String?,
          excerpt: row['searchExcerpt'] as String? ?? '',
        ),
      );
    }
    if (sections.isEmpty) throw const FormatException('Manuel sans contenu.');
    // An append-only acquisition can keep the identity of passages whose
    // verified bytes were not changed. New and rewritten passages use their
    // current snapshot and cannot inherit a reading from an older version.
    final retained = data['readingSnapshots'];
    if (retained != null &&
        (retained is! Map<String, dynamic> ||
            retained.entries.any(
              (entry) =>
                  !ids.contains(entry.key) ||
                  entry.value is! String ||
                  !RegExp(r'^[a-f0-9]{64}$').hasMatch(entry.value as String),
            ))) {
      throw const FormatException('Identité de lecture invalide.');
    }
    return ManualDocument._(
      Map.unmodifiable(data),
      List.unmodifiable(sections),
    );
  }
}

class ManualCatalog {
  ManualCatalog._(this.courses, this.sources);
  final Map<String, Map<String, dynamic>> courses, sources;
  static Future<ManualCatalog>? _cached;
  final _documents = <String, Future<ManualDocument>>{};

  static Future<ManualCatalog> load({bool reload = false}) {
    const asset = 'assets/manuals/index.json';
    if (reload) {
      _cached = null;
      rootBundle.evict(asset);
    }
    if (_cached case final cached?) return cached;
    final loading = rootBundle.loadString(asset).then(ManualCatalog.decode);
    _cached = loading;
    loading.then<void>(
      (catalog) {
        if (identical(_cached, loading)) {
          _cached = SynchronousFuture(catalog);
        }
      },
      onError: (Object error, StackTrace stack) {
        // A failed load must be retryable, including a decoded but damaged
        // string retained by the asset bundle. Older requests cannot clear a
        // catalog or its bytes after an explicit refresh has replaced them.
        if (identical(_cached, loading)) {
          _cached = null;
          rootBundle.evict(asset);
        }
      },
    );
    return loading;
  }

  factory ManualCatalog.decode(String source) {
    final data = jsonDecode(source) as Map<String, dynamic>;
    if (data['schemaVersion'] != 1) {
      throw const FormatException('Catalogue de manuels inconnu.');
    }
    Map<String, Map<String, dynamic>> keyed(List rows) {
      final result = <String, Map<String, dynamic>>{};
      for (final row in rows.cast<Map<String, dynamic>>()) {
        if (result.containsKey(row['id'])) {
          throw const FormatException('Identifiant de manuel dupliqué.');
        }
        result[row['id'] as String] = Map.unmodifiable(row);
      }
      return Map.unmodifiable(result);
    }

    final courses = keyed(data['courses'] as List);
    final sources = keyed(data['sources'] as List);
    for (final entry in sources.values) {
      if (!isOriginalUrl(entry['url'] as String)) {
        throw const FormatException('Source de manuel invalide.');
      }
      if (entry['offline'] == true &&
          (entry['asset'] !=
                  'assets/manuals/${entry['documentId'] ?? entry['id']}.json' ||
              !RegExp(
                r'^[a-f0-9]{64}$',
              ).hasMatch(entry['assetSha256'] as String? ?? ''))) {
        throw const FormatException('Copie de manuel invalide.');
      }
    }
    for (final course in courses.values) {
      if (!(course['sources'] as List).every(sources.containsKey)) {
        throw const FormatException('Manuel de cours absent.');
      }
      final stageIds = <String>{};
      for (final raw in course['stages'] as List? ?? []) {
        final stage = raw as Map<String, dynamic>;
        if (!stageIds.add(stage['id'] as String)) {
          throw const FormatException('Étape du parcours dupliquée.');
        }
        for (final entry
            in (stage['readings'] as List).cast<Map<String, dynamic>>()) {
          if (!(course['sources'] as List).contains(entry['sourceId'])) {
            throw const FormatException('Lecture absente du parcours.');
          }
        }
      }
    }
    return ManualCatalog._(courses, sources);
  }

  Future<ManualDocument> document(String id) {
    final entry = sources[id];
    if (entry == null || entry['offline'] != true) {
      throw const FormatException('Manuel hors connexion indisponible.');
    }
    final existing = _documents.remove(id);
    if (existing != null) {
      _documents[id] = existing;
      return existing;
    }
    final loading = () async {
      final text = await rootBundle.loadString(entry['asset'] as String);
      if (sha256.convert(utf8.encode(text)).toString() !=
          entry['assetSha256']) {
        throw const FormatException('Intégrité du manuel incorrecte.');
      }
      final document = await compute(ManualDocument.decode, text);
      if (document.id != (entry['documentId'] ?? id) ||
          document.sections.isEmpty) {
        throw const FormatException('Le manuel ne correspond pas à la source.');
      }
      return document;
    }();
    _documents[id] = loading;
    loading.then<void>(
      (_) {},
      onError: (Object error, StackTrace stack) {
        if (identical(_documents[id], loading)) {
          _documents.remove(id);
          rootBundle.evict(entry['asset'] as String);
        }
      },
    );
    // Long manuals are opened on demand. Keep a few recent books without
    // retaining the full text of every course for the lifetime of the app.
    while (_documents.length > 3) {
      _documents.remove(_documents.keys.first);
    }
    return loading;
  }
}
