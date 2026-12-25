"""Verify original source fidelity, acquisition bounds and our delivered parts."""
from __future__ import annotations

import copy
import hashlib
import json
from pathlib import Path
import re
from tempfile import TemporaryDirectory
from types import SimpleNamespace
import unittest
from unittest.mock import patch

import acquire_ia_swiftui as acquisition


class TempEvidenceTest(unittest.TestCase):
    def temporary(self):
        folder = acquisition.EVIDENCE / 'test-temporary'
        folder.mkdir(parents=True, exist_ok=True)
        result = TemporaryDirectory(dir=folder)
        self.addCleanup(result.cleanup)
        return Path(result.name)


class OriginalExtractionTest(unittest.TestCase):
    def test_fences_preserve_prompts_comments_and_escaped_nested_fences(self):
        text = '# Prompt\n\nOriginal text.\n\n```xml\n<instructions>\n# Not a heading\n<!-- Original prompt comment -->\n\\`\\`\\`\n</instructions>\n```\n\nContinue.\n'
        blocks, media, _ = acquisition.markdown_originals(text)
        self.assertFalse(media)
        self.assertEqual([row['kind'] for row in blocks], ['heading', 'text', 'code', 'text'])
        self.assertEqual(blocks[2]['text'], '<instructions>\n# Not a heading\n<!-- Original prompt comment -->\n\\`\\`\\`\n</instructions>\n')
        self.assertEqual(blocks[2]['sourceStartLine'], 6)
        self.assertEqual(blocks[2]['sourceEndLine'], 10)

    def test_inline_backticks_are_not_code_fence_closings(self):
        text = '# Rules\n\n```\nUse ```code fences``` only when needed.\n```\n'
        blocks, _, _ = acquisition.markdown_originals(text)
        self.assertEqual(blocks[-1]['text'], 'Use ```code fences``` only when needed.\n')

    def test_ranges_cannot_cut_overlap_or_silently_clip_code(self):
        text = '# Title\n\n```swift\nlet number = 1\n```\n'
        for ranges in [[[1, 4]], [[1, 2], [2, 5]], [[1, 30]], [[0, 2]]]:
            with self.subTest(ranges=ranges), self.assertRaises(ValueError):
                acquisition.markdown_originals(text, ranges)

    def test_images_are_explicit_omissions_and_source_code_is_not_filtered(self):
        text = '# Images\n\n![](images/source.png)\n\n```swift\nlet text = "![](images/inside-code.png)"\n```\n'
        blocks, media, _ = acquisition.markdown_originals(text)
        self.assertEqual(len(media), 1)
        self.assertEqual(media[0]['sourceLine'], 3)
        self.assertEqual(blocks[-1]['text'], 'let text = "![](images/inside-code.png)"\n')

    def test_notebook_code_is_exact_and_outputs_are_never_imported(self):
        code = 'print("original")  # keep trailing spaces  \n\n'
        book = {'nbformat': 4, 'metadata': {}, 'cells': [
            {'cell_type': 'markdown', 'source': ['# Example\n', '\n', 'Original paragraph.']},
            {'cell_type': 'code', 'source': code, 'outputs': [{'text': 'UNTRUSTED_SAVED_OUTPUT'}]},
            {'cell_type': 'code', 'source': 'EXCLUDED_THIRD_PARTY', 'outputs': []},
            {'cell_type': 'markdown', 'source': []}
        ]}
        blocks, inventory = acquisition.notebook_originals(json.dumps(book).encode(), {
            'excludedCells': [{'first': 2, 'last': 2, 'reason': 'Third-party example'}]})
        self.assertEqual(blocks[-1]['text'], code)
        self.assertNotIn('UNTRUSTED_SAVED_OUTPUT', str(blocks))
        self.assertNotIn('EXCLUDED_THIRD_PARTY', str(blocks))
        self.assertEqual(inventory['omittedOutputs'], 1)
        self.assertEqual([row['status'] for row in inventory['cells']],
                         ['integrated', 'integrated', 'excluded', 'empty'])


class AcquisitionBoundariesTest(TempEvidenceTest):
    def test_config_owns_only_assigned_ids_and_explicit_stages(self):
        config = json.loads(acquisition.CONFIG.read_text(encoding='utf-8'))
        acquisition.validate_config(config)
        self.assertEqual({row['id'] for row in config['sources']}, acquisition.OWN_IDS)
        bad = copy.deepcopy(config)
        bad['sources'][0]['id'] = 'another-agent-manual'
        with self.assertRaisesRegex(ValueError, 'assigned identities'):
            acquisition.validate_config(bad)
        bad = copy.deepcopy(config)
        bad['sources'][0]['pages'][0]['navigationStage'] = 'invented-stage'
        with self.assertRaisesRegex(ValueError, 'navigation stage'):
            acquisition.validate_config(bad)

    def test_network_always_requires_proxy_and_has_a_bounded_pinned_host(self):
        url = acquisition.raw_url('openai/openai-cookbook', 'LICENSE')
        raw = b'original source'
        response = SimpleNamespace(body=raw, url=url, sha256=acquisition.digest(raw),
                                   accessed_at='2026-12-06T00:00:00+00:00',
                                   route='configured_proxy', content_type='text/plain',
                                   charset='utf-8', redirects=[])
        with patch.object(acquisition, 'fetch', return_value=response) as request:
            result, record = acquisition.Downloads(folder=self.temporary()).get(url)
        self.assertEqual(result, raw)
        self.assertEqual(record['route'], 'configured_proxy')
        request.assert_called_once_with(url, {'raw.githubusercontent.com'}, require_proxy=True,
                                        limit=8 * 1024 * 1024)

    def test_unpinned_credentials_traversal_and_unreviewed_destinations_fail_before_egress(self):
        good = acquisition.raw_url('openai/openai-cookbook', 'LICENSE')
        invalid = [good.replace('https:', 'http:'), good.replace('https://', 'https://u:secret@'),
                   good.replace(acquisition.OPENAI_COMMIT, 'main'),
                   good.replace('raw.githubusercontent.com', 'example.org'),
                   good + '\nHeader: value', good.replace('/LICENSE', '/%2e%2e/LICENSE'),
                   good.replace('/LICENSE', '/%252e%252e/LICENSE')]
        with patch.object(acquisition, 'fetch', side_effect=AssertionError('Network used')):
            for url in invalid:
                with self.subTest(url=url), self.assertRaises(ValueError):
                    acquisition.Downloads(folder=self.temporary()).get(url)

    def test_corrupted_cache_is_rejected_without_refetch(self):
        folder = self.temporary()
        url = acquisition.raw_url('openai/openai-cookbook', 'LICENSE')
        key = acquisition.digest(url.encode())
        (folder / (key + '.body')).write_bytes(b'changed source')
        acquisition.save(folder / (key + '.json'), {'requestedUrl': url, 'sha256': '0' * 64,
                                                   'route': 'configured_proxy'})
        with patch.object(acquisition, 'fetch', side_effect=AssertionError('Network used')):
            with self.assertRaisesRegex(ValueError, 'integrity'):
                acquisition.Downloads(folder=folder, offline=True).get(url)

    def test_licence_uses_expected_full_original_digest(self):
        source = json.loads(acquisition.CONFIG.read_text(encoding='utf-8'))['sources'][0]
        class Transport:
            def text(self, url, expected):
                self.expected = expected
                return 'MIT License\nA licence without its permission or disclaimer.', {}
        transport = Transport()
        with self.assertRaisesRegex(ValueError, 'licence not verified'):
            acquisition.build_manual(source, transport)
        self.assertEqual(transport.expected, source['licenseSha256'])

    def test_publisher_preserves_an_unowned_existing_asset(self):
        folder = self.temporary()
        target = folder / 'openai-cookbook.json'
        target.write_text('{"id":"openai-cookbook","importer":"someone-else"}', encoding='utf-8')
        original = target.read_bytes()
        with self.assertRaisesRegex(ValueError, 'not published by this worker'):
            acquisition.publish({'id': 'openai-cookbook', 'sections': [{'id': 'one'}],
                                 'licenseText': 'MIT'}, assets=folder, evidence=folder / 'evidence')
        self.assertEqual(target.read_bytes(), original)


class DeliveredOriginalsTest(TempEvidenceTest):
    @classmethod
    def setUpClass(cls):
        cls.config = json.loads(acquisition.CONFIG.read_text(encoding='utf-8'))
        cls.transport = acquisition.Downloads(offline=True)

    def load(self, identifier):
        data = json.loads((acquisition.ASSETS / (identifier + '.json')).read_bytes())
        full = json.loads((acquisition.EVIDENCE / 'compiled' / (identifier + '.json')).read_bytes())
        return data, full

    def test_every_distributed_part_matches_an_offline_rebuild_of_the_original_sources(self):
        with patch.object(acquisition, 'fetch', side_effect=AssertionError('Unexpected network')):
            report = acquisition.verify_assets(self.config)
        self.assertTrue(report['verified'])
        self.assertEqual(len(report['sources']), 3)
        self.assertEqual(sum(row['pages'] for row in report['sources']), 16)
        for row in report['sources']:
            self.assertTrue(row['originalSelectionMatches'])
            self.assertGreater(row['characters'], 30000)
            self.assertGreater(row['codeBlocks'], 10)

    def test_every_code_and_prose_block_points_to_its_exact_original_lines_or_cell(self):
        for source in self.config['sources']:
            _, full = self.load(source['id'])
            for page in source['pages']:
                raw, _ = self.transport.get(acquisition.raw_url(source['repository'], page['path']), page['sha256'])
                notebook = json.loads(raw) if page['format'] == 'notebook' else None
                rows = [row for row in full['sections'] if row['sourcePath'] == page['path']]
                for row in rows:
                    for block in row['blocks']:
                        text = (acquisition.cell_source(notebook['cells'][block['sourceCellIndex']])
                                if notebook is not None else raw.decode('utf-8'))
                        if notebook and notebook['cells'][block['sourceCellIndex']]['cell_type'] == 'code':
                            self.assertEqual(block['text'], text)
                            continue
                        lines = text.replace('\r\n', '\n').replace('\r', '\n').splitlines(keepends=True)
                        fragment = ''.join(lines[block['sourceStartLine'] - 1:block['sourceEndLine']])
                        if block['kind'] == 'heading':
                            expected = re.match(r'^(#{1,6})\s+(.+?)\s*#*$', fragment.rstrip('\n'))[2]
                        else:
                            expected = fragment if block['kind'] == 'code' else fragment.rstrip('\n')
                        self.assertEqual(block['text'], expected, page['path'] + ' / ' + row['title'])

    def test_no_selected_original_nonblank_line_is_silently_discarded(self):
        for source in self.config['sources']:
            _, full = self.load(source['id'])
            for page in source['pages']:
                raw, _ = self.transport.get(acquisition.raw_url(source['repository'], page['path']), page['sha256'])
                notebook = json.loads(raw) if page['format'] == 'notebook' else None
                if notebook:
                    inventory = next(row for row in full['pageInventory'] if row['sourcePath'] == page['path'])
                    originals = [(cell['index'], acquisition.cell_source(notebook['cells'][cell['index']]), None)
                                 for cell in inventory['cells'] if cell['status'] == 'integrated']
                else:
                    originals = [(None, raw.decode('utf-8'), page['lineRanges'])]
                blocks = [block for row in full['sections'] if row['sourcePath'] == page['path'] for block in row['blocks']]
                for cell, text, ranges in originals:
                    accounted = set()
                    for block in blocks:
                        if block.get('sourceCellIndex') == cell:
                            accounted.update(range(block['sourceStartLine'], block['sourceEndLine'] + 1))
                    for fragment in acquisition.selected_lines(text, ranges):
                        for number, line in fragment:
                            if not line.strip() or number in accounted:
                                continue
                            allowed = bool(re.fullmatch(r'\s*(?:`{3,}|~{3,})[^`\n]*\s*', line) or
                                           re.fullmatch(r'\s*!\[.*?\]\([^\n]*\)\s*', line))
                            self.assertTrue(allowed, page['path'] + ': missing original line ' + str(number))

    def test_integral_mit_notices_urls_dates_hashes_and_explicit_navigation_survive_packaging(self):
        for source in self.config['sources']:
            data, _ = self.load(source['id'])
            original, record = self.transport.text(acquisition.raw_url(source['repository'], 'LICENSE'), source['licenseSha256'])
            self.assertEqual(data['licenseText'], original)
            self.assertEqual(data['licenseEvidence'][0]['sha256'], record['sha256'])
            self.assertEqual(data['sourceRevision'], source['revision'])
            self.assertEqual(data['corpusCoverage'], 'partial_selection')
            self.assertTrue(data['limitations'] and data['attribution'])
            self.assertFalse(data['pendingPages'] or data['failedPages'])
            for row in data['sections']:
                self.assertIn(row['navigationStage'], acquisition.NAVIGATION_STAGES)
                self.assertIn(source['revision'], row['url'])
            for page in data['pageInventory']:
                self.assertEqual(page['route'], 'configured_proxy')
                self.assertTrue(page['accessedAt'])
                self.assertRegex(page['sha256'], r'^[a-f0-9]{64}$')

    def test_wikipedia_cells_and_swiftui_third_party_copies_are_excluded(self):
        _, book = self.load('openai-cookbook')
        rag = [row for row in book['sections'] if 'Question_answering' in row['sourcePath']]
        imported = {block['sourceCellIndex'] for row in rag for block in row['blocks']}
        self.assertFalse(imported & set(range(7, 15)))
        self.assertIn('def strings_ranked_by_relatedness(', str(rag))
        self.assertIn('def query_message(', str(rag))
        _, swift = self.load('swiftui-manual')
        text = '\n'.join(block['text'] for row in swift['sections'] for block in row['blocks'])
        for excluded in ['From [Stanford]', 'public protocol ObservableObject',
                         'struct Toggle<Label>', 'Text("Hamlet")', 'Name: Paul',
                         'The 2024 Summer Olympics (French:']:
            self.assertNotIn(excluded, text)
        for original in ['book.author = "Jonathan"', 'name: "Jonathan"',
                         'class CompanyViewModel', 'class GameViewDelegate']:
            self.assertIn(original, text)
        for row in swift['sections']:
            self.assertNotIn('Stanford/', row['sourcePath'])
            self.assertNotIn('WWDC/', row['sourcePath'])

    def test_project_scopes_select_real_code_and_stop_before_the_next_example(self):
        data, full = self.load('openai-cookbook')
        by_id = {row['id']: row for row in full['sections']}
        self.assertEqual(len(data['projectScopeMappings']), 2)
        markers = {'topical-prompt-guardrail': 'async def topical_guardrail',
                   'structured-math-tutor': 'def get_math_solution'}
        for scope in data['projectScopeMappings']:
            chosen = [by_id[identifier] for identifier in scope['sectionIds']]
            text = '\n'.join(block['text'] for row in chosen for block in row['blocks'])
            self.assertIn(markers[scope['projectId']], text)
            self.assertEqual(chosen[0]['url'], scope['scope'])
            self.assertNotIn(scope['until'], {row['url'] for row in chosen})
            self.assertTrue(scope['setupSectionIds'])
            self.assertTrue(all(row['sourcePageUrl'] == scope['scope'].split('#')[0] for row in chosen))
        self.assertIn('Refusal', [by_id[identifier]['title']
                                 for identifier in data['projectScopeMappings'][1]['sectionIds']])

    def test_tampered_part_is_rejected_by_the_original_verifier(self):
        source = self.config['sources'][0]
        full = acquisition.build_manual(source, self.transport)
        root = self.temporary()
        assets, evidence = root / 'app/assets/manuals', root / 'evidence'
        metadata, _ = acquisition.publish(full, assets=assets, evidence=evidence)
        part = assets.parent.parent / metadata['parts'][0]['asset']
        part.write_bytes(part.read_bytes() + b' ')
        # The verified raw source cache remains the real task evidence; only
        # this temporary compiled/part fixture is intentionally corrupted.
        class OfflineTransport:
            def __init__(self, *args, **kwargs):
                pass
            def get(self, *args, **kwargs):
                return self_transport.get(*args, **kwargs)
            def text(self, *args, **kwargs):
                return self_transport.text(*args, **kwargs)
        self_transport = self.transport
        with patch.object(acquisition, 'Downloads', OfflineTransport):
            with self.assertRaisesRegex(ValueError, 'part integrity mismatch'):
                acquisition.verify_assets(self.config, assets=assets, evidence=evidence,
                                           source_ids=[source['id']])


if __name__ == '__main__':
    unittest.main(verbosity=2)
