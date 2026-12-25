import 'dart:async';
import 'dart:js_interop';
import 'package:web/web.dart' as web;

const _key = 'dev.coderebuild.code_libre/progress-v1';

Future<String?> readProgress() async => web.window.localStorage.getItem(_key);
Future<void> writeProgress(String value) async =>
    web.window.localStorage.setItem(_key, value);

Future<bool> exportBackup(String source) async {
  final blob = web.Blob(
    [source.toJS].toJS,
    web.BlobPropertyBag(type: 'application/json;charset=utf-8'),
  );
  final url = web.URL.createObjectURL(blob);
  final anchor = web.HTMLAnchorElement()
    ..href = url
    ..download = 'code-libre-sauvegarde.json';
  try {
    web.document.body!.appendChild(anchor);
    anchor.click();
    return true;
  } finally {
    anchor.remove();
    web.URL.revokeObjectURL(url);
  }
}

Future<String?> pickBackup() {
  final result = Completer<String?>();
  final input = web.HTMLInputElement()
    ..type = 'file'
    ..accept = '.json,application/json';
  input.style.display = 'none';
  input.addEventListener(
    'cancel',
    ((web.Event _) {
      input.remove();
      if (!result.isCompleted) result.complete(null);
    }).toJS,
  );
  input.addEventListener(
    'change',
    ((web.Event _) {
      () async {
        try {
          final files = input.files;
          if (files == null || files.length == 0) {
            result.complete(null);
          } else {
            final file = files.item(0)!;
            if (file.size > 16 * 1024 * 1024) {
              throw const FormatException('Fichier trop volumineux.');
            }
            result.complete((await file.text().toDart).toDart);
          }
        } catch (error, stack) {
          if (!result.isCompleted) result.completeError(error, stack);
        } finally {
          input.remove();
        }
      }();
    }).toJS,
  );
  web.document.body!.appendChild(input);
  input.click();
  return result.future;
}

Future<void> openOriginal(String url) async {
  web.window.open(url, '_blank', 'noopener,noreferrer');
}
