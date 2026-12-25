"""Exercise the real 0.10 deliveries together, without publishing shared files.

The existing importer tests validate each delivery separately. These tests feed
their unchanged JSON into the coordinator and check the resulting public route.
Only a temporary copy of manifest/index/manual metadata is writable. Set
MANUALS_DART to the standalone SDK executable to exercise the real project
selection method; no Flutter command or package resolution is used.
"""
from __future__ import annotations

from collections import Counter
from copy import deepcopy
import hashlib
import json
import os
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest
from urllib.parse import urldefrag

from integrate_parallel import integrate


ROOT = Path(__file__).resolve().parents[2]
IMPORTS = [ROOT / 'tools/manuals' / name for name in (
    'missing_languages_sources.json', 'missing_tools_sources.json',
)]
EXTENSION = ROOT / 'tools/manuals/course_projects_extension.json'
DART = os.environ.get('MANUALS_DART') or shutil.which('dart')
_APPROVED_TEMP = Path(tempfile.gettempdir()) / 'opencode'
TEMP_ROOT = _APPROVED_TEMP if _APPROVED_TEMP.is_dir() else None


def load(path):
    return json.loads(path.read_text(encoding='utf-8-sig'))


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def projects_in(index):
    return {(course['id'], project['id']): project
            for course in index['courses']
            for stage in course['stages']
            for project in stage['projects']}


def proposals(extension):
    result = {(owner, row['id']) for owner, rows in extension['courseProjects'].items()
              for row in rows}
    result.update((addition['courseId'], row['id'])
                  for addition in extension['sourceAdditions']
                  for row in addition['projects'])
    return result


class ParallelDeliveryContractTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        # Copy large immutable metadata once. Each test gets its own manifest
        # and index; hard links below point only to this disposable baseline,
        # never to files in the user's checkout.
        temporary = tempfile.TemporaryDirectory(prefix='parallel-delivery-baseline-', dir=TEMP_ROOT)
        cls.addClassCleanup(temporary.cleanup)
        cls.baseline = Path(temporary.name)
        cls.baseline_assets = cls.baseline / 'app/assets/manuals'
        cls.baseline_assets.mkdir(parents=True)
        (cls.baseline / 'docs/manuals').mkdir(parents=True)
        shutil.copyfile(ROOT / 'docs/manuals/sources.json',
                        cls.baseline / 'docs/manuals/sources.json')
        for path in (ROOT / 'app/assets/manuals').glob('*.json'):
            shutil.copyfile(path, cls.baseline_assets / path.name)

    def setUp(self):
        temporary = tempfile.TemporaryDirectory(prefix='parallel-delivery-qa-', dir=TEMP_ROOT)
        self.addCleanup(temporary.cleanup)
        self.root = Path(temporary.name)
        self.assets = self.root / 'app/assets/manuals'
        self.assets.mkdir(parents=True)
        (self.root / 'docs/manuals').mkdir(parents=True)
        shutil.copyfile(self.baseline / 'docs/manuals/sources.json',
                        self.root / 'docs/manuals/sources.json')
        # The coordinator only reads manual metadata. No publication command
        # runs, and large passage parts remain untouched in the real checkout.
        for path in self.baseline_assets.glob('*.json'):
            destination = self.assets / path.name
            if path.name == 'index.json':
                shutil.copyfile(path, destination)
            else:
                try:
                    destination.hardlink_to(path)
                except OSError:
                    shutil.copyfile(path, destination)
        self.before_manifest = load(self.root / 'docs/manuals/sources.json')
        self.before_index = load(self.assets / 'index.json')

    def publish_copy(self, *, with_projects=False):
        integrate(self.root, IMPORTS, EXTENSION if with_projects else None)
        return load(self.assets / 'index.json')

    def test_delivered_extension_is_consumed_idempotently_and_preserves_addresses(self):
        unchanged = {path: digest(path) for path in self.assets.glob('*.json')
                     if path.name != 'index.json'}
        extension = load(EXTENSION)
        first = self.publish_copy(with_projects=True)
        first_manifest = load(self.root / 'docs/manuals/sources.json')
        published = projects_in(first)
        expected = proposals(extension) | set(projects_in(self.before_index))
        self.assertTrue(expected <= set(published), sorted(expected - set(published)))
        self.assertEqual([row['id'] for row in first['courses']],
                         [row['id'] for row in self.before_index['courses']])
        for course in first['courses']:
            with self.subTest(course=course['id']):
                stage_ids = [row['id'] for stage in course['stages'] for row in stage['projects']]
                self.assertEqual(Counter(stage_ids), Counter(row['id'] for row in course['projects']))
                self.assertEqual(len(stage_ids), len(set(stage_ids)))
        second = self.publish_copy(with_projects=True)
        first.pop('generatedAt', None)
        second.pop('generatedAt', None)
        self.assertEqual(second, first)
        self.assertEqual(load(self.root / 'docs/manuals/sources.json'), first_manifest)
        self.assertEqual({path: digest(path) for path in unchanged}, unchanged,
                         'Navigation must not change passage IDs or readingSnapshots')

    def test_an_unavailable_project_keeps_its_published_consultation_warning(self):
        index = deepcopy(self.before_index)
        project = projects_in(index)[('python', 'sqlite-movies')]
        evidence = {'accessStatus': 'unavailable', 'accessedAt': '2026-12-06T12:00:00+00:00',
                    'error': 'HTTP 503', 'sha256': 'a' * 64, 'observedTitle': 'Recorded source'}
        project.update(evidence)
        (self.assets / 'index.json').write_text(json.dumps(index), encoding='utf-8')
        published = projects_in(self.publish_copy())[('python', 'sqlite-movies')]
        self.assertEqual({key: published.get(key) for key in evidence}, evidence,
                         'Importing a book does not recheck an unavailable project URL')

    @unittest.skipUnless(DART, 'Set MANUALS_DART to check the real Dart project reader')
    def test_existing_and_new_projects_open_the_corresponding_bundled_passages(self):
        index = self.publish_copy(with_projects=True)
        projects = projects_in(index)
        sources = {row['id']: row for row in index['sources']}
        cases = {
            ('java', 'first-application'): ('java-learn', '/learn/getting-started/'),
            ('solidity', 'voting'): ('solidity-manual', '/en/v0.8.30/solidity-by-example.html'),
            ('docker', 'workshop'): ('docker-start', '/docs/tutorial/'),
            ('aspnet-core', 'todo-api'): ('aspnet-start', '/tutorials/first-web-api?view=aspnetcore-10.0'),
            ('arduino', 'blink'): ('arduino-blink-source', '/01.Basics/Blink/Blink.ino'),
            ('typescript', 'typed-dom'): ('typescript-dom-project', '/docs/handbook/dom-manipulation.html'),
            ('angular', 'first-app'): ('angular-homes-project', '/tutorials/first-app/'),
            ('flutter', 'first-app'): ('flutter-manual', '/learn/pathway/tutorial/create-an-app'),
            ('roblox', 'first-experience'): ('roblox-tutorial', '/tutorials/curriculums/'),
            ('power-bi', 'financial-excel-report'): ('powerbi-start', '/create-reports/desktop-excel-stunning-report.md'),
            ('plc', 'iec-counter'): ('plc-manual', '/plc-ide/tutorials/02.plc-programming-introduction/content.md'),
        }
        fixtures = []
        for key, (manual_id, _) in cases.items():
            project = projects[key]
            source = sources[project['source']]
            self.assertTrue(source.get('offline'), key)
            self.assertEqual(source.get('documentId', source['id']), manual_id, key)
            manual = load(self.root / 'app' / source['asset'])
            fixtures.append({'key': ':'.join(key), 'project': project, 'sections': manual['sections']})

        # Execute production selection code, rather than a Python imitation of
        # URI handling, exact anchors, exclusive bounds and trailing slashes.
        source = (ROOT / 'app/lib/data/manuals.dart').read_text(encoding='utf-8')
        start = source.index('  List<ManualSection> forProject(')
        end = source.index('  factory ManualDocument.decode(', start)
        method = source[start:end]
        script = r'''
import 'dart:convert';
import 'dart:io';
class ManualSection {
  ManualSection(Map<String, dynamic> row)
      : id = row['id'] as String, url = row['url'] as String,
        depth = row['depth'] as int? ?? 1;
  final String id, url;
  final int depth;
}
class ManualDocument {
  ManualDocument(this.sections);
  final List<ManualSection> sections;
__METHOD__
}
void main(List<String> args) {
  final fixtures = jsonDecode(File(args.single).readAsStringSync()) as List;
  final result = <String, List<Map<String, String>>>{};
  for (final fixture in fixtures) {
    final project = fixture['project'] as Map<String, dynamic>;
    final document = ManualDocument([
      for (final row in fixture['sections'] as List)
        ManualSection(row as Map<String, dynamic>),
    ]);
    result[fixture['key'] as String] = [
      for (final section in document.forProject(project['url'] as String,
          scope: project['scope'] as String?, until: project['until'] as String?))
        {'id': section.id, 'url': section.url},
    ];
  }
  print(jsonEncode(result));
}
'''.replace('__METHOD__', method)
        dart_path = self.root / 'project_reader.dart'
        fixture_path = self.root / 'projects.json'
        dart_path.write_text(script, encoding='utf-8')
        fixture_path.write_text(json.dumps(fixtures), encoding='utf-8')
        process = subprocess.run([DART, str(dart_path), str(fixture_path)],
                                 capture_output=True, text=True, encoding='utf-8', timeout=60)
        self.assertEqual(process.returncode, 0, process.stdout + process.stderr)
        selected = json.loads(process.stdout)
        for key, (_, expected_location) in cases.items():
            with self.subTest(project=':'.join(key)):
                rows = selected[':'.join(key)]
                self.assertTrue(rows, 'A bundled project must not claim its text remains external')
                self.assertTrue(all(expected_location in urldefrag(row['url'])[0] for row in rows))
                if key == ('docker', 'workshop'):
                    original = next(row for row in fixtures if row['key'] == 'docker:workshop')
                    self.assertEqual({row['id'] for row in rows},
                                     {row['id'] for row in original['sections']})

    def test_beginner_routes_do_not_promote_advanced_imports_to_first_steps(self):
        index = self.publish_copy()
        courses = {row['id']: row for row in index['courses']}
        sources = {row['id']: row for row in index['sources']}

        def sequence(course_id, document_id):
            manual = load(self.assets / (document_id + '.json'))
            sections = {row['id']: row for row in manual['sections']}
            return [(stage['id'], sections[key])
                    for stage in courses[course_id]['stages'] for reading in stage['readings']
                    if sources[reading['sourceId']].get('documentId', reading['sourceId']) == document_id
                    for key in reading.get('sectionIds', [])]

        java = sequence('java', 'java-learn')
        java_pages = [urldefrag(row['url'])[0] for _, row in java]
        basics = java_pages.index('https://dev.java/learn/language-basics/variables/')
        for advanced in ('introduction_to_java_reflection', 'introduction_to_method_handles'):
            with self.subTest(java=advanced):
                page = 'https://dev.java/learn/' + advanced + '/'
                self.assertGreater(java_pages.index(page), basics)
                self.assertTrue(all(stage != 'start' for stage, row in java
                                    if urldefrag(row['url'])[0] == page))
        with self.subTest(solidity='internals'):
            internals = [(stage, row) for stage, row in sequence('solidity', 'solidity-manual')
                         if '/internals/' in row['url']]
            self.assertTrue(internals)
            self.assertTrue(all(stage == 'reference' for stage, _ in internals))
        with self.subTest(arduino='language reference'):
            reference = sequence('arduino', 'arduino-manual')
            self.assertTrue(reference)
            self.assertTrue(all(stage == 'reference' for stage, _ in reference))
        with self.subTest(roblox='account before first building exercise'):
            roblox = [urldefrag(row['url'])[0] for _, row in sequence('roblox', 'roblox-tutorial')]
            account = next(i for i, url in enumerate(roblox) if '/studio/create-account.md' in url)
            building = next(i for i, url in enumerate(roblox) if '/building/get-started.md' in url)
            self.assertLess(account, building)

    def test_public_statuses_keep_partial_queues_and_unlicensed_sources_external(self):
        index = self.publish_copy()
        sources = {row['id']: row for row in index['sources']}
        for manual_id in ('java-learn', 'cpp-reference'):
            with self.subTest(partial=manual_id):
                manual = load(self.assets / (manual_id + '.json'))
                source = sources[manual_id]
                self.assertTrue(source['offline'])
                self.assertEqual(source['coverage'],
                                 'partial_snapshot' if manual.get('pendingPages') or manual.get('failedPages') else 'snapshot')
                self.assertEqual(source['pendingPages'], len(manual['pendingPages']))
                if manual_id == 'java-learn':
                    self.assertGreater(source['pendingPages'], 0)
                self.assertEqual(source['license'], manual['license'])
        for source_id in ('java-spec', 'cpp-draft', 'tailwind-manual', 'pygame-start', 'pygame-reference'):
            with self.subTest(external=source_id):
                self.assertFalse(sources[source_id].get('offline'))


if __name__ == '__main__':
    unittest.main()
