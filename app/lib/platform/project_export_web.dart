import 'dart:js_interop';
import 'dart:typed_data';

import 'package:web/web.dart' as web;

import 'project_export_types.dart';

Future<ProjectExportResult> exportProjectZip(
  Uint8List bytes,
  String fileName,
) async {
  validateProjectExport(bytes, fileName);
  final body = web.document.body;
  if (body == null) throw StateError('Page indisponible.');
  final blob = web.Blob(
    [bytes.toJS].toJS,
    web.BlobPropertyBag(type: 'application/zip'),
  );
  final anchor = web.HTMLAnchorElement()..download = fileName;
  final url = web.URL.createObjectURL(blob);
  try {
    anchor.href = url;
    anchor.style.display = 'none';
    body.appendChild(anchor);
    anchor.click();
    // Keep the URL alive while the browser begins consuming the binary Blob.
    await Future<void>.delayed(const Duration(seconds: 1));
    return ProjectExportResult.downloadStarted;
  } finally {
    anchor.remove();
    web.URL.revokeObjectURL(url);
  }
}
