"""Check the shipped reading paths, their local passages and safe refresh command."""
from collections import Counter
from contextlib import redirect_stdout
import copy
import hashlib
import io
import json
import os
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest
from unittest.mock import patch
from urllib.parse import urlsplit

from curriculum_paths import STAGES, navigation_groups
import refresh_navigation


ROOT = Path(__file__).resolve().parents[2]
REVIEWED = {
    'html': 'mdn-html', 'css': 'mdn-css', 'javascript': 'mdn-js-guide',
    'typescript': 'typescript-handbook', 'django': 'django-manual',
    'java': 'java-learn', 'verilog': 'iverilog-manual',
    'solidity': 'solidity-manual',
    'c': 'gnu-c', 'flutter': 'flutter-manual', 'kotlin': 'kotlin-manual',
}
DART = os.environ.get('MANUALS_DART') or shutil.which('dart')
_TEMP_ROOT = Path(tempfile.gettempdir()) / 'opencode'
TEMP_ROOT = _TEMP_ROOT if _TEMP_ROOT.is_dir() else None


class PublishedCurriculumTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        index = json.loads((ROOT / 'app/assets/manuals/index.json').read_text(encoding='utf-8'))
        cls.sources = {row['id']: row for row in index['sources']}
        cls.courses = {row['id']: row for row in index['courses']}
        cls.manuals = {}
        cls.sequences = {}
        for course_id, manual_id in REVIEWED.items():
            cls.manuals[manual_id] = json.loads(
                (ROOT / f'app/assets/manuals/{manual_id}.json').read_text(encoding='utf-8'))
            cls.sequences[course_id] = [
                key for stage in cls.courses[course_id]['stages']
                for reading in stage['readings']
                if cls.sources[reading['sourceId']].get('documentId', reading['sourceId']) == manual_id
                for key in reading['sectionIds']
            ]

    def assert_before(self, course_id, earlier, later):
        sequence = self.sequences[course_id]
        self.assertIn(earlier, sequence)
        self.assertIn(later, sequence)
        self.assertLess(sequence.index(earlier), sequence.index(later), course_id)

    def test_shipped_html_puts_text_before_cors(self):
        self.assert_before('html', 'mdn-html-de98ddaa8ef40d60994b',
                           'mdn-html-70b9319075fa63c09d4e')
        self.assert_before('html', 'mdn-html-70b9319075fa63c09d4e',
                           'mdn-html-38e76b2d9ca9dd35b18e')

    def test_shipped_css_puts_syntax_before_shapes_and_scroll_anchoring(self):
        for later in ['mdn-css-e7f0f71ebed9ce8643ba', 'mdn-css-0b6524c91532f05a4110']:
            self.assert_before('css', 'mdn-css-19ebbf007e2090e44adb', later)

    def test_shipped_javascript_puts_variables_before_events_and_network(self):
        for later in ['mdn-js-guide-a07f3254df4a4c7cb9a7', 'mdn-js-guide-dab715869e198de8238a']:
            self.assert_before('javascript', 'mdn-js-guide-42807697eb8644966f66', later)
        self.assert_before('javascript', 'mdn-js-guide-1ba169547e24c85d820b',
                           'mdn-js-guide-dab715869e198de8238a')
        foundations = next(s for s in self.courses['javascript']['stages'] if s['id'] == 'foundations')
        self.assertIn('mdn-js-guide-dab715869e198de8238a',
                      [key for r in foundations['readings'] for key in r['sectionIds']])

    def test_shipped_typescript_puts_new_programmer_before_advanced_types(self):
        for later in ['typescript-handbook-04d3c6af259090f3b312',
                      'typescript-handbook-7f44fbc927b9a4331b91']:
            self.assert_before('typescript', 'typescript-handbook-d2a71742b1a5c4db341d', later)

    def test_shipped_django_puts_tests_before_asgi(self):
        self.assert_before('django', 'django-manual-6ec22476d75ae3c559e2',
                           'django-manual-a207e4fec07eac99b45b')

    def test_shipped_selections_match_generator_and_preserve_every_section_once(self):
        for course_id, manual_id in REVIEWED.items():
            with self.subTest(course=course_id):
                manual = self.manuals[manual_id]
                before = copy.deepcopy(manual)
                expected = navigation_groups(manual)
                self.assertEqual(manual, before)
                actual = {}
                for stage in self.courses[course_id]['stages']:
                    ids = []
                    for reading in stage['readings']:
                        source = self.sources[reading['sourceId']]
                        if source.get('documentId', source['id']) == manual_id:
                            ids.extend(reading['sectionIds'])
                            self.assertEqual(reading['sectionCount'], len(reading['sectionIds']))
                    actual[stage['id']] = ids
                self.assertEqual(actual, expected, 'Run refresh_navigation.py to publish the new order')
                self.assertEqual(Counter(self.sequences[course_id]),
                                 Counter(row['id'] for row in manual['sections']))

    def test_every_explicit_page_is_present_in_the_local_snapshot(self):
        from curriculum_paths import PAGE_SEQUENCES, _page_identity
        for manual_id, stages in PAGE_SEQUENCES.items():
            document = self.manuals.get(manual_id)
            if document is None:
                document = json.loads((ROOT / f'app/assets/manuals/{manual_id}.json')
                                      .read_text(encoding='utf-8'))
            available = {_page_identity(manual_id, row['url'])
                         for row in document['sections']}
            for pages in stages.values():
                self.assertFalse({page.lower() for page in pages} - available, manual_id)

    @unittest.skipUnless(DART, 'Set MANUALS_DART to run the real Dart selection without Flutter')
    def test_actual_dart_reader_obeys_shipped_order_and_filters(self):
        # Execute the actual two methods in a small Dart harness. Flutter's
        # services/asset bundle is outside this test; neither method needs it.
        source = (ROOT / 'app/lib/data/manuals.dart').read_text(encoding='utf-8')
        start = source.index('  List<ManualSection> forStages(')
        end = source.index('  /// Resolve a project', start)
        methods = source[start:end]
        script = r"""
import 'dart:convert';
import 'dart:io';
class ManualSection {
  ManualSection(this.id, this.stage);
  final String id, stage;
}
class ManualDocument {
  ManualDocument(this.sections);
  final List<ManualSection> sections;
__METHODS__
}
void check(bool value, String message) {
  if (!value) throw StateError(message);
}
void main(List<String> args) {
  final example = ManualDocument([
    ManualSection('a', 'one'), ManualSection('b', 'two'), ManualSection('c', 'one'),
  ]);
  String ids(List<ManualSection> rows) => rows.map((r) => r.id).join(',');
  check(ids(example.select()) == 'a,b,c', 'Default must keep the original order');
  check(ids(example.select(stages: ['one'])) == 'a,c', 'Stage filter');
  check(ids(example.select(ids: ['c', 'a', 'c', 'missing'])) == 'c,a',
    'Explicit order, deduplication and missing IDs');
  check(ids(example.select(stages: ['one'], ids: ['c', 'b', 'a'])) == 'c,a',
    'Combined stage and ID filters');
  check(example.select(ids: []).isEmpty, 'Empty selection');
  final fixtures = jsonDecode(File(args.single).readAsStringSync()) as List;
  var count = 0;
  for (final fixture in fixtures) {
    final manual = ManualDocument([
      for (final row in fixture['sections']) ManualSection(row[0], row[1]),
    ]);
    final selected = List<String>.from(fixture['sequence']);
    check(ids(manual.select(ids: selected)) == selected.join(','),
      'Published reading order: ${fixture['course']}');
    count += selected.length;
  }
  print('Verified ${fixtures.length} published paths, $count sections and selection filters.');
}
""".replace('__METHODS__', methods)
        fixtures = [
            {'course': course_id, 'sections': [[row['id'], row['stage']]
              for row in self.manuals[manual_id]['sections']], 'sequence': self.sequences[course_id]}
            for course_id, manual_id in REVIEWED.items()
        ]
        with tempfile.TemporaryDirectory(dir=TEMP_ROOT) as folder:
            script_path = Path(folder) / 'manual_selection.dart'
            fixture_path = Path(folder) / 'published.json'
            script_path.write_text(script, encoding='utf-8')
            fixture_path.write_text(json.dumps(fixtures), encoding='utf-8')
            result = subprocess.run([DART, str(script_path), str(fixture_path)],
                                    capture_output=True, text=True, encoding='utf-8', timeout=60)
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        section_count = sum(len(fixture['sequence']) for fixture in fixtures)
        self.assertIn(f'Verified {len(fixtures)} published paths, {section_count} sections', result.stdout)

    def test_each_page_keeps_its_original_internal_order_and_stays_together(self):
        for course_id, manual_id in REVIEWED.items():
            manual = self.manuals[manual_id]
            pages, by_id = {}, {row['id']: row for row in manual['sections']}
            for row in manual['sections']:
                page = row['url'].split('#', 1)[0]
                pages.setdefault(page, []).append(row['id'])
            sequence = self.sequences[course_id]
            positions = {key: n for n, key in enumerate(sequence)}
            for page, ids in pages.items():
                with self.subTest(course=course_id, page=urlsplit(page).path):
                    start = positions[ids[0]]
                    self.assertEqual(sequence[start:start + len(ids)], ids)
                    self.assertEqual([by_id[key]['url'].split('#', 1)[0]
                                      for key in sequence[start:start + len(ids)]], [page] * len(ids))

    def test_reviewed_passages_have_their_original_bytes_and_local_blocks(self):
        for manual_id, manual in self.manuals.items():
            sources = [s for s in self.sources.values()
                       if s.get('offline') and s.get('documentId', s['id']) == manual_id]
            digest = hashlib.sha256((ROOT / f'app/assets/manuals/{manual_id}.json').read_bytes()).hexdigest()
            self.assertTrue(sources, manual_id)
            for source in sources:
                self.assertEqual(source['assetSha256'], digest)
            section_ids = []
            for part in manual['parts']:
                raw = (ROOT / 'app' / part['asset']).read_bytes()
                self.assertEqual(hashlib.sha256(raw).hexdigest(), part['sha256'])
                payload = json.loads(raw)
                self.assertEqual(payload['manualId'], manual_id)
                for row in payload['sections']:
                    section_ids.append(row['id'])
                    self.assertTrue(row['blocks'])
            self.assertEqual(Counter(section_ids), Counter(row['id'] for row in manual['sections']))


class RefreshNavigationTest(unittest.TestCase):
    def test_refresh_only_writes_index_and_preserves_sources_projects_and_metadata(self):
        with tempfile.TemporaryDirectory(dir=TEMP_ROOT) as folder:
            root = Path(folder)
            assets = root / 'app/assets/manuals'
            docs = root / 'docs/manuals'
            assets.mkdir(parents=True)
            docs.mkdir(parents=True)
            manual = {'id': 'mdn-html', 'sections': [
                {'id': 'syntax', 'stage': 'Original', 'title': 'Syntaxe',
                 'url': 'https://developer.mozilla.org/fr/docs/Learn_web_development/Core/Structuring_content/Basic_HTML_syntax'},
            ]}
            source = {'id': 'mdn-html', 'offline': True, 'asset': 'assets/manuals/mdn-html.json',
                      'assetSha256': 'unchanged', 'license': 'original licence'}
            project = {'id': 'page', 'source': 'mdn-html', 'requires': [], 'url': 'https://example.org/page'}
            manifest = {'courses': [{'id': 'html', 'sources': [['mdn-html']]}],
                        'pythonEcosystem': [], 'pythonProjects': [], 'courseProjects': {'html': [project]}}
            stages = [{**stage, 'readings': [], 'projects': []} for stage in STAGES]
            stages[-1]['projects'] = [{**project, 'accessStatus': 'accessed', 'sha256': 'original-project'}]
            index = {'schemaVersion': 1, 'generatedAt': 'original-date', 'policy': 'original-policy',
                     'sources': [source], 'courses': [{'id': 'html', 'sources': ['mdn-html'],
                     'stages': stages, 'name': 'HTML', 'prerequisites': ['local foundations']}]}
            (assets / 'index.json').write_text(json.dumps(index), encoding='utf-8')
            (assets / 'mdn-html.json').write_text(json.dumps(manual), encoding='utf-8')
            (assets / 'untouched-part.json').write_bytes(b'original passages')
            (docs / 'sources.json').write_text(json.dumps(manifest), encoding='utf-8')
            before = {p.relative_to(root): p.read_bytes() for p in root.rglob('*') if p.is_file()}
            # This small fixture omits the other 55 courses. The complete
            # catalogue validation is exercised by verify_manuals.py.
            with (patch.object(refresh_navigation, 'ROOT', root),
                  patch.object(refresh_navigation, 'validate_manifest'),
                  redirect_stdout(io.StringIO())):
                refresh_navigation.main()
                first = (assets / 'index.json').read_bytes()
                refresh_navigation.main()
            self.assertEqual((assets / 'index.json').read_bytes(), first, 'Refresh must be idempotent')
            after = {p.relative_to(root): p.read_bytes() for p in root.rglob('*') if p.is_file()}
            changed = [p.as_posix() for p in after if after[p] != before[p]]
            self.assertEqual(changed, ['app/assets/manuals/index.json'])
            self.assertEqual(set(before), set(after))
            published = json.loads(first)
            self.assertEqual(published['sources'], index['sources'])
            for key in ['schemaVersion', 'generatedAt', 'policy']:
                self.assertEqual(published[key], index[key])
            course = published['courses'][0]
            self.assertEqual(course['prerequisites'], ['local foundations'])
            self.assertEqual(course['stages'][1]['readings'][0]['sectionIds'], ['syntax'])
            self.assertEqual(course['stages'][-1]['projects'][0]['sha256'], 'original-project')


if __name__ == '__main__':
    unittest.main()
