import 'package:flutter/services.dart';

const _storage = MethodChannel('dev.coderebuild.code_libre/storage');
const _backups = MethodChannel('dev.coderebuild.code_libre/backups');
const _originals = MethodChannel('dev.coderebuild.code_libre/originals');

Future<String?> readProgress() => _storage.invokeMethod<String>('read');
Future<void> writeProgress(String value) =>
    _storage.invokeMethod<void>('write', value);
Future<bool> exportBackup(String source) async =>
    await _backups.invokeMethod<bool>('export', source) ?? false;
Future<String?> pickBackup() => _backups.invokeMethod<String>('import');
Future<void> openOriginal(String url) =>
    _originals.invokeMethod<void>('open', url);
