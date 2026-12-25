"""Validate the proposed project catalogue without writing shared registries.

Run: python -m unittest discover -s tools/manuals -p test_project_extension.py -v
The network is not called: consultation receipts are checked as dated evidence,
not as a claim that a publisher's URL will remain available forever.
"""
from copy import deepcopy
from datetime import datetime
import hashlib
import json
from pathlib import Path
import re
import unittest
from urllib.parse import urldefrag, urlsplit

from curriculum_paths import ALIASES, validate_manifest
from integrate_parallel import canonical_project


ROOT = Path(__file__).resolve().parents[2]
EXTENSION = ROOT / 'tools/manuals/course_projects_extension.json'
EVIDENCE = ROOT / 'evidence/parallel-0.10/projects'
TARGETS = {
    'ruby', 'kotlin', 'lua', 'c', 'cpp', 'assembly', 'verilog', 'swift',
    'dart', 'unity', 'luau', 'r', 'excel', 'ai-prompts', 'terminal', 'git',
    'ai-engineering', 'chemistry', 'cobol', 'cybersecurity', 'nodejs',
    'physics', 'plc', 'power-bi', 'powershell', 'tailwindcss',
}
PROJECT_FIELDS = {'id', 'title', 'url', 'scope', 'until', 'requires', 'source'}
REQUIRED_FIELDS = {'id', 'title', 'url', 'requires', 'source'}
IDENTIFIER = re.compile(r'^[a-z0-9]+(?:-[a-z0-9]+)*$')


def load(path):
    return json.loads(path.read_text(encoding='utf-8'))


def proposals(extension):
    for owner, projects in extension['courseProjects'].items():
        for project in projects:
            yield owner, project, False
    for addition in extension['sourceAdditions']:
        for project in addition['projects']:
            yield addition['courseId'], project, True


def source_entries(manifest):
    return {row[0]: row for course in manifest['courses']
            for row in course['sources']} | {
                row[0]: row[:3] for row in manifest['pythonEcosystem']}


def merge_for_validation(manifest, extension):
    """Return a temporary, idempotently merged object; never write it to disk."""
    result = deepcopy(manifest)
    courses = {course['id']: course for course in result['courses']}
    known = source_entries(result)
    for addition in extension['sourceAdditions']:
        source = addition['source']
        if source[0] in known and list(known[source[0]]) != source:
            raise ValueError('Source ID conflict: ' + source[0])
        if source[0] not in known:
            courses[addition['courseId']]['sources'].append(source)
            known[source[0]] = source
    for owner, project, _ in proposals(extension):
        project = canonical_project(owner, project)
        entries = result.setdefault('courseProjects', {}).setdefault(owner, [])
        existing = next((entry for entry in entries if entry['id'] == project['id']), None)
        if existing is not None:
            repaired = canonical_project(owner, existing)
            existing.clear()
            existing.update(repaired)
            if any(existing.get(key) != value for key, value in project.items()):
                raise ValueError('Project ID conflict: ' + owner + ':' + project['id'])
        else:
            entries.append(project)
    return result


def local_sections(manual, project):
    """Mirror ManualDocument.forProject, including its exclusive until bound."""
    target = project.get('scope', project['url'])
    page, fragment = urldefrag(target)
    sections = manual['sections']
    if fragment:
        start = next((i for i, row in enumerate(sections)
                      if row['url'] == target), -1)
        if start < 0:
            return []
        if project.get('until') is not None:
            end = next((i for i in range(start + 1, len(sections))
                        if sections[i]['url'] == project['until']), -1)
            return sections[start:end] if end > start else []
        selected = [sections[start]]
        depth = sections[start].get('depth', 1)
        for row in sections[start + 1:]:
            if urldefrag(row['url'])[0] != page or row.get('depth', 1) <= depth:
                break
            selected.append(row)
        return selected
    prefix = page[:-len('index.html')] if page.endswith('index.html') else page
    return [row for row in sections
            if urldefrag(row['url'])[0] == page or
            (prefix.endswith('/') and urldefrag(row['url'])[0].startswith(prefix))]


def public_url(value):
    parsed = urlsplit(value)
    return (parsed.scheme == 'https' and bool(parsed.hostname) and
            parsed.username is None and parsed.password is None and
            parsed.port in {None, 443} and parsed.hostname not in
            {'localhost', '127.0.0.1', '::1'} and
            not any(ord(char) < 33 or ord(char) == 127 for char in value))


class ProjectExtensionTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.extension = load(EXTENSION)
        cls.manifest = load(ROOT / 'docs/manuals/sources.json')
        cls.courses = {row['id'] for row in cls.manifest['courses']}
        cls.entries = list(proposals(cls.extension))

    def test_exactly_the_26_requested_courses_are_represented(self):
        self.assertEqual(self.extension['schemaVersion'], 1)
        self.assertEqual(set(self.extension['courseProjects']), TARGETS)
        self.assertEqual({owner for owner, _, _ in self.entries}, TARGETS)
        self.assertEqual(self.extension['uncoveredCourses'], [])
        self.assertEqual(len(self.entries), 27)

    def test_project_ids_titles_and_contract_fields(self):
        keys = set()
        for owner, project, _ in self.entries:
            with self.subTest(course=owner, project=project['id']):
                key = owner + ':' + project['id']
                self.assertNotIn(key, keys)
                keys.add(key)
                self.assertRegex(project['id'], IDENTIFIER)
                self.assertTrue(project['title'].strip())
                self.assertTrue(REQUIRED_FIELDS <= project.keys() <= PROJECT_FIELDS)
                self.assertIsInstance(project['requires'], list)
                self.assertEqual(len(project['requires']), len(set(project['requires'])))
                for field in ('url', 'scope', 'until'):
                    if field in project:
                        self.assertTrue(public_url(project[field]), (key, field))
                if 'until' in project:
                    self.assertIn('scope', project)
                    self.assertTrue(urlsplit(project['scope']).fragment)
                    self.assertNotEqual(project['scope'], project['until'])
        self.assertEqual(keys, set(self.extension['projectReviews']))

    def test_ready_projects_only_use_existing_sources_and_prerequisites(self):
        existing = source_entries(self.manifest)
        allowed = self.courses | set(existing)
        ready = set()
        for owner, project, addition in self.entries:
            with self.subTest(course=owner, project=project['id']):
                self.assertFalse(set(project['requires']) - allowed)
                if not addition:
                    ready.add(owner)
                    self.assertIn(project['source'], existing)
        self.assertEqual(len(ready), 17)
        self.assertEqual(TARGETS - ready, {
            'lua', 'cpp', 'unity', 'terminal', 'chemistry', 'cybersecurity',
            'physics', 'plc', 'tailwindcss',
        })

    def test_source_additions_are_explicit_and_confined_to_their_projects(self):
        added = set()
        for addition in self.extension['sourceAdditions']:
            self.assertEqual(set(addition), {'courseId', 'source', 'reason', 'projects'})
            self.assertIn(addition['courseId'], TARGETS)
            source = addition['source']
            self.assertEqual(len(source), 3)
            self.assertRegex(source[0], IDENTIFIER)
            self.assertNotIn(source[0], added)
            added.add(source[0])
            self.assertTrue(public_url(source[2]))
            self.assertTrue(addition['reason'].strip())
            self.assertTrue(addition['projects'])
            consulted = set()
            for project in addition['projects']:
                self.assertEqual(project['source'], source[0])
                review = self.extension['projectReviews'][addition['courseId'] + ':' + project['id']]
                for name in review['evidence']:
                    receipt = load(EVIDENCE / name)
                    consulted.update(urldefrag(receipt[field])[0]
                                     for field in ('requestedUrl', 'url'))
            self.assertIn(urldefrag(source[2])[0], consulted)
        self.assertEqual(len(added), 10)

    def test_temporary_merge_satisfies_curriculum_manifest_validator(self):
        merged = merge_for_validation(self.manifest, self.extension)
        validate_manifest(merged, self.courses)
        self.assertEqual(merge_for_validation(merged, self.extension), merged)

    def test_each_project_has_real_consultation_receipts(self):
        for owner, project, _ in self.entries:
            key = owner + ':' + project['id']
            review = self.extension['projectReviews'][key]
            with self.subTest(project=key):
                self.assertTrue(review['availability'].strip())
                self.assertTrue(review['deliverable'].strip())
                self.assertTrue(review['limitations'])
                receipts = []
                for name in review['evidence']:
                    self.assertRegex(name, r'^[a-f0-9]{20}\.json$')
                    receipt = load(EVIDENCE / name)
                    self.assertEqual(receipt['status'], 'accessed')
                    self.assertRegex(receipt['sha256'], r'^[a-f0-9]{64}$')
                    self.assertGreater(receipt['bytes'], 0)
                    self.assertIsNotNone(datetime.fromisoformat(receipt['accessedAt']).tzinfo)
                    self.assertTrue(public_url(receipt['requestedUrl']))
                    self.assertTrue(public_url(receipt['url']))
                    receipts.append(receipt)
                consulted_pages = {urldefrag(row[field])[0]
                                   for row in receipts for field in ('url', 'requestedUrl')}
                self.assertIn(urldefrag(project['url'])[0], consulted_pages)
                self.assertTrue(any(row.get('quotations') for row in receipts))
                for field in ('url', 'scope', 'until'):
                    if field not in project:
                        continue
                    page, fragment = urldefrag(project[field])
                    if fragment:
                        anchors = {heading['anchor'] for row in receipts
                                   if urldefrag(row['url'])[0] == page
                                   for heading in row.get('headings', [])}
                        self.assertIn(fragment, anchors, (key, field))

    def test_local_passage_selection_and_external_gaps_are_honest(self):
        for owner, project, _ in self.entries:
            key = owner + ':' + project['id']
            review = self.extension['projectReviews'][key]
            document_id = ALIASES.get(project['source'], project['source'])
            path = ROOT / 'app/assets/manuals' / (document_id + '.json')
            selected = local_sections(load(path), project) if path.exists() else []
            with self.subTest(project=key):
                self.assertEqual(len(selected), review.get('expectedLocalSections', 0))
                if review['localCoverage'] == 'external_only':
                    self.assertFalse(selected)
                else:
                    self.assertTrue(selected)
                    self.assertLess(len(selected), 10)
                    self.assertTrue(urlsplit(project['scope']).fragment)
                if selected and project.get('until'):
                    self.assertNotIn(project['until'], {row['url'] for row in selected})

    def test_no_consultation_is_claimed_as_a_project_execution(self):
        for review in self.extension['projectReviews'].values():
            self.assertEqual(review['executionStatus'], 'not_run')
        for _, project, _ in self.entries:
            self.assertFalse({'completed', 'executed', 'executionStatus', 'accessedAt',
                              'sha256', 'evidence', 'license'} & project.keys())

    def test_selected_local_passages_have_readable_intact_blocks(self):
        for owner, project, _ in self.entries:
            document_id = ALIASES.get(project['source'], project['source'])
            path = ROOT / 'app/assets/manuals' / (document_id + '.json')
            if not path.exists():
                continue
            manual = load(path)
            parts = {}
            for section in local_sections(manual, project):
                with self.subTest(project=owner + ':' + project['id'], section=section['id']):
                    blocks = section.get('blocks', [])
                    if section.get('part'):
                        asset = section['part']
                        if asset not in parts:
                            record = next(p for p in manual['parts'] if p['asset'] == asset)
                            raw = (ROOT / 'app' / asset).read_bytes()
                            self.assertEqual(hashlib.sha256(raw).hexdigest(), record['sha256'])
                            parts[asset] = {s['id']: s['blocks'] for s in json.loads(raw)['sections']}
                        blocks = parts[asset][section['id']]
                    self.assertTrue(blocks)
                    self.assertTrue(any(block['text'].strip() for block in blocks))


if __name__ == '__main__':
    unittest.main()
