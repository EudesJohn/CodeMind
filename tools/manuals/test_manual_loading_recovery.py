"""Run the actual Dart manual cache against a controllable in-memory bundle.

No Flutter, Gradle, package resolution or shared generated output is used. The
widget/runtime test remains in app/test/manual_loading_recovery_test.dart.
"""
from __future__ import annotations

import json
import os
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest


ROOT = Path(__file__).resolve().parents[2]
DART = os.environ.get('MANUALS_DART') or shutil.which('dart')
APPROVED_TEMP = Path(tempfile.gettempdir()) / 'opencode'
TEMP_ROOT = APPROVED_TEMP if APPROVED_TEMP.is_dir() else None

PREAMBLE = r'''
import 'dart:async';
import 'dart:convert';
import 'package:crypto/crypto.dart';

// Substitute only Flutter's transport and scheduling; all manual/cache methods
// below are copied verbatim from the production source for this run.
class MemoryBundle {
  final files = <String, String>{};
  final cache = <String, Future<String>>{};
  final reads = <String, int>{};
  final once = <String, Future<String> Function()>{};
  Future<String> loadString(String asset) => cache.putIfAbsent(asset, () {
    reads.update(asset, (count) => count + 1, ifAbsent: () => 1);
    final override = once.remove(asset);
    return override != null ? override() : Future.value(files[asset]!);
  });
  void evict(String asset) => cache.remove(asset);
}
final rootBundle = MemoryBundle();
Future<T> SynchronousFuture<T>(T value) => Future.value(value);
Future<R> compute<Q, R>(R Function(Q) function, Q value) =>
    Future.sync(() => function(value));
bool isOriginalUrl(String value) => value.startsWith('https://');
String documentSearchKey(String value) => value.toLowerCase();
'''

SCENARIOS = r'''
const indexAsset = 'assets/manuals/index.json';
const bookAsset = 'assets/manuals/book.json';
var assertions = 0;
void verify(bool condition, String message) {
  assertions++;
  if (!condition) throw StateError(message);
}
Future<void> rejects(Future<Object?> future, String message) async {
  try {
    await future;
  } catch (_) {
    assertions++;
    return;
  }
  throw StateError(message);
}
String book() => jsonEncode({
  'schemaVersion': 1, 'id': 'book', 'title': 'Manuel',
  'url': 'https://example.org/book', 'license': 'CC BY 4.0',
  'licenseUrl': 'https://creativecommons.org/licenses/by/4.0/',
  'licenseText': 'Fixture de transport', 'snapshot': 'a' * 64, 'pages': 1,
  'sections': [{
    'id': 'book-start', 'title': 'Début', 'stage': 'start',
    'url': 'https://example.org/book#start',
    'blocks': [{'kind': 'text', 'text': 'Une leçon lisible.'}],
  }],
});
String index(String title) => jsonEncode({
  'schemaVersion': 1,
  'sources': [{
    'id': 'book', 'title': 'Manuel', 'url': 'https://example.org/book',
    'offline': true, 'asset': bookAsset,
    'assetSha256': sha256.convert(utf8.encode(book())).toString(),
  }],
  'courses': [{'id': 'course', 'title': title, 'sources': ['book'], 'stages': []}],
});
void reset() {
  rootBundle.files.clear();
  rootBundle.cache.clear();
  rootBundle.reads.clear();
  rootBundle.once.clear();
  rootBundle.files[indexAsset] = index('Première édition');
  rootBundle.files[bookAsset] = book();
}
Future<void> main() async {
  reset();
  rootBundle.once[indexAsset] = () => Future.error(StateError('transport'));
  final first = ManualCatalog.load(reload: true);
  final second = ManualCatalog.load();
  verify(identical(first, second), 'Concurrent catalog requests must coalesce');
  await rejects(first, 'Transport failure must reach caller');
  await rejects(second, 'Both callers must receive the failure');
  final recovered = await ManualCatalog.load();
  verify(recovered.courses.containsKey('course'), 'Index must recover after transient failure');
  verify(rootBundle.reads[indexAsset] == 2, 'Recovery must reread the index');
  verify(identical(await ManualCatalog.load(), recovered), 'Healthy catalog must stay cached');

  reset();
  rootBundle.files[indexAsset] = 'broken json';
  await rejects(ManualCatalog.load(reload: true), 'Broken index must fail decoding');
  rootBundle.files[indexAsset] = index('Réparé');
  final decoded = await ManualCatalog.load();
  verify(decoded.courses['course']!['title'] == 'Réparé', 'A repaired index must be reread');

  rootBundle.files[indexAsset] = index('Nouvelle édition');
  final refreshed = await ManualCatalog.load(reload: true);
  verify(refreshed.courses['course']!['title'] == 'Nouvelle édition', 'Explicit reload must invalidate bundle bytes');

  reset();
  final catalog = await ManualCatalog.load(reload: true);
  rootBundle.once[bookAsset] = () => Future.error(StateError('transport'));
  final missing = catalog.document('book');
  final alsoMissing = catalog.document('book');
  verify(identical(missing, alsoMissing), 'Concurrent book requests must coalesce');
  await rejects(missing, 'Missing manual must fail');
  await rejects(alsoMissing, 'Second manual caller must see failure');
  final loaded = await catalog.document('book');
  verify(loaded.sections.single.id == 'book-start', 'Manual must recover after transient failure');
  verify(rootBundle.reads[bookAsset] == 2, 'Manual must be loaded again after failure');
  verify(identical(await catalog.document('book'), loaded), 'Healthy manual must stay cached');

  reset();
  final verified = await ManualCatalog.load(reload: true);
  rootBundle.files[bookAsset] = '${book()} ';
  await rejects(verified.document('book'), 'Changed manual bytes must remain rejected');
  rootBundle.files[bookAsset] = book();
  final repaired = await verified.document('book');
  verify(repaired.id == 'book', 'A repaired manual must load with the original checksum');
  verify(rootBundle.reads[bookAsset] == 2, 'Checksum failure must not poison bundle cache');

  reset();
  final pending = Completer<String>();
  rootBundle.once[indexAsset] = () => pending.future;
  final stale = ManualCatalog.load(reload: true);
  final staleError = rejects(stale, 'Old pending load must report its failure');
  rootBundle.files[indexAsset] = index('Chargement récent');
  final latest = await ManualCatalog.load(reload: true);
  pending.completeError(StateError('old transport'));
  await staleError;
  verify(identical(await ManualCatalog.load(), latest), 'Stale failure must not clear newer catalog');
  verify(rootBundle.cache.containsKey(indexAsset), 'Stale failure must not evict newer bundle bytes');
  print(jsonEncode({'scenarios': 6, 'assertions': assertions, 'status': 'passed'}));
}
'''


@unittest.skipUnless(DART, 'Set MANUALS_DART to the standalone Dart SDK executable')
class ManualLoadingRecoveryTest(unittest.TestCase):
    def test_real_manual_cache_recovers_without_weakening_integrity(self):
        raw = (ROOT / 'app/lib/data/manuals.dart').read_text(encoding='utf-8')
        production = raw[raw.index('class ManualBlock {'):]
        with tempfile.TemporaryDirectory(prefix='manual-loading-recovery-', dir=TEMP_ROOT) as folder:
            script = Path(folder) / 'recovery.dart'
            script.write_text(PREAMBLE + production + SCENARIOS, encoding='utf-8')
            result = subprocess.run([
                DART, '--packages=' + str(ROOT / 'app/.dart_tool/package_config.json'), str(script),
            ], capture_output=True, text=True, encoding='utf-8', timeout=45, cwd=ROOT)
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        outcome = json.loads(result.stdout)
        self.assertEqual(outcome['scenarios'], 6)
        self.assertGreaterEqual(outcome['assertions'], 20)


if __name__ == '__main__':
    unittest.main()
