import 'dart:typed_data';

import 'project_export_native.dart'
    if (dart.library.js_interop) 'project_export_web.dart'
    as platform;
import 'project_export_types.dart';

export 'project_export_types.dart';

Future<ProjectExportResult> exportProjectZip(
  Uint8List bytes,
  String fileName,
) => platform.exportProjectZip(bytes, fileName);
