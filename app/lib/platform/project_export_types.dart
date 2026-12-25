import 'dart:typed_data';

/// A browser download cannot confirm that the user saved a file to disk.
enum ProjectExportResult { saved, cancelled, downloadStarted }

typedef ProjectExporter =
    Future<ProjectExportResult> Function(Uint8List bytes, String fileName);

void validateProjectExport(Uint8List bytes, String fileName) {
  if (bytes.isEmpty ||
      !RegExp(r'^[a-z0-9][a-z0-9_-]{0,119}\.zip$').hasMatch(fileName)) {
    throw const FormatException('Fichiers du projet invalides.');
  }
}
