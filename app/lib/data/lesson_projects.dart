import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';

/// The offline packages associated with lessons, independent of progression.
class LessonProjects {
  LessonProjects._(this.projects, this._byLesson);

  static const indexAsset = 'assets/projects/index.json';
  final List<LessonProject> projects;
  final Map<String, List<LessonProject>> _byLesson;

  factory LessonProjects.decode(String source) {
    final value = jsonDecode(source);
    if (value is! Map<String, dynamic> ||
        value['schemaVersion'] is! int ||
        value['schemaVersion'] != 1 ||
        value['projects'] is! List) {
      throw const FormatException('Index de projets invalide.');
    }
    final projects = <LessonProject>[];
    final ids = <String>{};
    final byLesson = <String, List<LessonProject>>{};
    for (final entry in value['projects'] as List) {
      final project = LessonProject._decode(entry);
      if (!ids.add(project.id)) {
        throw const FormatException('Identifiant de projet répété.');
      }
      projects.add(project);
      for (final lessonId in project.lessonIds) {
        byLesson.putIfAbsent(lessonId, () => []).add(project);
      }
    }
    return LessonProjects._(
      List.unmodifiable(projects),
      Map.unmodifiable({
        for (final entry in byLesson.entries)
          entry.key: List<LessonProject>.unmodifiable(entry.value),
      }),
    );
  }

  List<LessonProject> forLesson(String lessonId) =>
      _byLesson[lessonId] ?? const <LessonProject>[];
}

class LessonProject {
  const LessonProject._({
    required this.id,
    required this.title,
    required this.asset,
    required this.sha256Hex,
    required this.byteLength,
    required this.lessonIds,
  });

  final String id, title, asset, sha256Hex;
  final int byteLength;
  final List<String> lessonIds;
  String get fileName => '$id.zip';

  factory LessonProject._decode(dynamic value) {
    if (value is! Map<String, dynamic>) {
      throw const FormatException('Projet invalide.');
    }
    final id = value['id'];
    final title = value['title'];
    final asset = value['asset'];
    final digest = value['sha256'];
    final byteLength = value['byteLength'];
    final lessonIds = value['lessonIds'];
    if (id is! String ||
        !RegExp(r'^[a-z0-9][a-z0-9_-]{0,119}$').hasMatch(id) ||
        title is! String ||
        title.trim().isEmpty ||
        asset != 'assets/projects/$id.zip' ||
        digest is! String ||
        !RegExp(r'^[a-fA-F0-9]{64}$').hasMatch(digest) ||
        byteLength is! int ||
        byteLength <= 0 ||
        lessonIds is! List ||
        lessonIds.isEmpty ||
        lessonIds.any((id) => id is! String || id.isEmpty || id.trim() != id) ||
        lessonIds.toSet().length != lessonIds.length) {
      throw const FormatException('Description de projet invalide.');
    }
    final lessonIdList = List<String>.from(lessonIds);
    return LessonProject._(
      id: id,
      title: title,
      asset: asset as String,
      sha256Hex: digest.toLowerCase(),
      byteLength: byteLength,
      lessonIds: List<String>.unmodifiable(lessonIdList),
    );
  }

  /// Check the actual asset slice, including a possible ByteData offset.
  /// No file picker should be opened before these checks succeed.
  Uint8List verifiedBytes(ByteData data) {
    if (data.lengthInBytes != byteLength) {
      throw const FormatException('Taille du projet incorrecte.');
    }
    final bytes = data.buffer.asUint8List(
      data.offsetInBytes,
      data.lengthInBytes,
    );
    if (sha256.convert(bytes).toString() != sha256Hex) {
      throw const FormatException('Empreinte du projet incorrecte.');
    }
    return bytes;
  }
}
