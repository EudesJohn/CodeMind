import 'package:flutter/services.dart';

import 'project_export_types.dart';

const _projects = MethodChannel('dev.coderebuild.code_libre/project_exports');

Future<ProjectExportResult> exportProjectZip(
  Uint8List bytes,
  String fileName,
) async {
  validateProjectExport(bytes, fileName);
  final saved = await _projects.invokeMethod<bool>('export', {
    'fileName': fileName,
    'bytes': bytes,
  });
  if (saved == null) {
    throw PlatformException(
      code: 'FILE',
      message: 'L’écriture du fichier n’a pas été confirmée.',
    );
  }
  return saved ? ProjectExportResult.saved : ProjectExportResult.cancelled;
}
