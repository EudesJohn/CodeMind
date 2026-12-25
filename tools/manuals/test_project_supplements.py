"""Check source fidelity, legal notices, transport bounds and real delivered bytes.

All network access is mocked or forbidden. Temporary outputs stay in this lot's
evidence directory; shared assets and indexes are read only.
"""
from __future__ import annotations

from copy import deepcopy
import hashlib
import json
from pathlib import Path
import re
from tempfile import TemporaryDirectory
from types import SimpleNamespace
import unittest
from unittest.mock import patch

import acquire_project_supplements as acquisition


class SupplementTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.config = acquisition.load(acquisition.CONFIG)
        cls.sources = {s['id']: s for s in cls.config['sources']}
        cls.originals = {}
        cls.receipts = {}
        for url in acquisition.RESOURCES:
            raw, receipt = acquisition.Downloads(offline=True).get(url)
            cls.originals[url] = raw
            cls.receipts[url] = receipt

    def temporary(self):
        folder = acquisition.EVIDENCE / 'test-temporary'
        folder.mkdir(parents=True, exist_ok=True)
        context = TemporaryDirectory(dir=folder)
        self.addCleanup(context.cleanup)
        return Path(context.name)

    def document(self, identifier):
        return acquisition.load(acquisition.ASSETS / (identifier + '.json'))

    def compiled(self, identifier):
        return acquisition.load(acquisition.EVIDENCE / 'compiled' / (identifier + '.json'))

    def distributed(self, identifier):
        data = self.document(identifier)
        result = []
        for part in data['parts']:
            path = acquisition.ROOT / 'app' / part['asset']
            raw = path.read_bytes()
            self.assertEqual(hashlib.sha256(raw).hexdigest(), part['sha256'])
            payload = json.loads(raw)
            self.assertEqual(payload['manualId'], identifier)
            result.extend(payload['sections'])
        return result

    def test_config_and_mapping_keep_canonical_urls_and_existing_notebook_identities(self):
        acquisition.validate_config(self.config)
        self.assertEqual(set(self.sources), {'typescript-dom-project', 'arduino-blink-source'})
        self.assertEqual(self.sources['typescript-dom-project']['url'],
                         'https://www.typescriptlang.org/docs/handbook/dom-manipulation.html')
        mappings = {m['courseId']: m for m in self.config['projectMappings']}
        self.assertEqual(mappings['typescript']['notesKey'], 'manual-project:typescript:typed-dom')
        self.assertEqual(mappings['arduino']['notesKey'], 'manual-project:arduino:blink')
        for change in ('id', 'documentId', 'asset', 'url', 'revision', 'courseIds'):
            bad = deepcopy(self.config)
            bad['sources'][0][change] = ['foreign'] if change == 'courseIds' else 'foreign'
            with self.subTest(field=change), self.assertRaises(ValueError):
                acquisition.validate_config(bad)
        for source in self.sources.values():
            raw = (acquisition.ROOT / 'app' / source['asset']).read_bytes()
            self.assertEqual(source['assetSha256'], hashlib.sha256(raw).hexdigest())
            self.assertEqual(source['sectionCount'], len(json.loads(raw)['sections']))

    def test_unpinned_urls_credentials_and_traversal_are_refused_before_network(self):
        good = self.sources['typescript-dom-project']['original']['url']
        invalid = [good.replace('https:', 'http:'), good + '?query=1', good + '#fragment',
                   good.replace('https://', 'https://user:password@'),
                   good.replace('raw.githubusercontent.com', '127.0.0.1'),
                   good.replace(self.sources['typescript-dom-project']['revision'], 'main'),
                   good.replace('/packages/', '/%2e%2e/packages/'), good + '\nInjected: header']
        with patch.object(acquisition, 'fetch', side_effect=AssertionError('Network used')):
            for url in invalid:
                with self.subTest(url=url), self.assertRaises(ValueError):
                    acquisition.Downloads(self.temporary()).get(url)

    def test_download_calls_required_proxy_with_bounded_exact_host_and_retains_bytes(self):
        url = self.sources['arduino-blink-source']['original']['url']
        raw, prior = self.originals[url], self.receipts[url]
        response = SimpleNamespace(body=raw, url=url, sha256=hashlib.sha256(raw).hexdigest(),
                                   accessed_at=prior['accessedAt'], route='configured_proxy',
                                   content_type='text/plain', charset='utf-8', redirects=[])
        folder = self.temporary()
        with patch.object(acquisition, 'fetch', return_value=response) as request:
            result, receipt = acquisition.Downloads(folder).get(url)
        self.assertEqual(result, raw)
        request.assert_called_once_with(url, {'raw.githubusercontent.com'},
                                        require_proxy=True, limit=128 * 1024)
        self.assertTrue(receipt['tlsVerification'])
        self.assertTrue(receipt['requireProxy'])
        self.assertEqual((folder / receipt['bodyFile']).read_bytes(), raw)

    def test_wrong_response_hash_route_final_url_and_html_fail_before_cache_writes(self):
        url = self.sources['arduino-blink-source']['original']['url']
        raw = self.originals[url]
        valid = dict(body=raw, url=url, sha256=hashlib.sha256(raw).hexdigest(),
                     accessed_at=self.receipts[url]['accessedAt'], route='configured_proxy',
                     content_type='text/plain', charset='utf-8', redirects=[])
        mutations = [dict(sha256='0' * 64), dict(route='direct'),
                     dict(url='https://example.org/source'), dict(content_type='text/html'),
                     dict(body=raw + b'changed'), dict(redirects=[{'to': url}])]
        for mutation in mutations:
            folder = self.temporary()
            response = SimpleNamespace(**{**valid, **mutation})
            with self.subTest(mutation=mutation.keys()), patch.object(acquisition, 'fetch', return_value=response):
                with self.assertRaises(ValueError):
                    acquisition.Downloads(folder).get(url)
                self.assertFalse(list(folder.iterdir()))

    def test_offline_missing_or_corrupted_cache_never_refetches(self):
        url = self.sources['typescript-dom-project']['original']['url']
        folder = self.temporary()
        key = acquisition.digest(url.encode())
        with patch.object(acquisition, 'fetch', side_effect=AssertionError('Network used')):
            with self.assertRaisesRegex(ValueError, 'Missing offline'):
                acquisition.Downloads(folder, offline=True).get(url)
            (folder / (key + '.body')).write_bytes(self.originals[url])
            with self.assertRaisesRegex(ValueError, 'Incomplete'):
                acquisition.Downloads(folder).get(url)
            (folder / (key + '.json')).write_bytes(acquisition.json_bytes(self.receipts[url]))
            (folder / (key + '.body')).write_bytes(self.originals[url] + b'altered')
            with self.assertRaisesRegex(ValueError, 'mismatch'):
                acquisition.Downloads(folder, offline=True).get(url)

    def test_source_cache_metadata_must_also_match_its_pinned_bytes_and_transport(self):
        url = self.sources['arduino-blink-source']['original']['url']
        for change in ({'bytes': 0}, {'requestedUrl': 'https://example.org'},
                       {'tlsVerification': False}, {'accessedAt': '2026-12-07T00:00:00'},
                       {'route': 'direct'}):
            receipt = {**self.receipts[url], **change}
            with self.subTest(change=change), self.assertRaises(ValueError):
                acquisition.validate_receipt(url, self.originals[url], receipt)

    def test_markdown_keeps_table_rows_comments_blockquotes_and_real_fences(self):
        text = ('---\ntitle: Original\n---\n\n# Heading\n\n'
                '| Key | Value |\n| --- | --- |\n| `x` | **y** |\n\n'
                '> Original quote.\n<!-- original comment -->\n\n'
                '````html extra\n<!-- code comment -->\nUse ```inside``` literally.  \n````\n\n'
                '~~~ts\nconst x = 1;\n~~~\n')
        blocks, detail = acquisition.markdown_original(text)
        self.assertEqual([b['text'] for b in blocks if b['kind'] == 'code'],
                         ['<!-- code comment -->\nUse ```inside``` literally.  \n', 'const x = 1;\n'])
        prose = [b['text'] for b in blocks if b['kind'] == 'text']
        self.assertIn('| Key | Value |\n| --- | --- |\n| `x` | **y** |\n', prose)
        self.assertIn('> Original quote.\n<!-- original comment -->\n', prose)
        self.assertEqual(detail['tableRows'], 3)
        self.assertEqual(detail['frontmatter'], '---\ntitle: Original\n---\n')

    def test_markdown_refuses_unterminated_frontmatter_or_mismatched_code_fences(self):
        for text in ('---\ntitle: lost\n', '```html\n<p>text</p>\n~~~\n',
                     '````ts\nconst x = 1;\n```\n'):
            with self.subTest(text=text), self.assertRaises(ValueError):
                acquisition.markdown_original(text)

    def test_all_eleven_actual_typescript_fenced_examples_survive_byte_for_byte(self):
        identifier = 'typescript-dom-project'
        original = self.originals[self.sources[identifier]['original']['url']].decode('utf-8')
        expected = re.findall(r'^```[^\n]*\n(.*?)^```[ \t]*$', original,
                              flags=re.M | re.S)
        self.assertEqual(len(expected), 11)
        actual = [b['text'] for s in self.distributed(identifier)
                  for b in s['blocks'] if b['kind'] == 'code']
        self.assertEqual(actual, expected)
        self.assertIn('    <!-- Assume index.js is the compiled output of index.ts -->\n', actual[0])
        self.assertTrue(any('        ...\n' in block for block in actual))
        self.assertTrue(any('querySelectorAll<E extends Element = Element>' in block for block in actual))

    def test_all_typescript_original_lines_are_accounted_without_hidden_comments_or_tables_loss(self):
        identifier = 'typescript-dom-project'
        source = self.sources[identifier]
        original = self.originals[source['original']['url']].decode('utf-8')
        lines = original.splitlines(keepends=True)
        full = self.compiled(identifier)
        inventory = full['pageInventory'][0]['lineInventory']
        covered = []
        reconstructed = []
        blocks = [b for s in self.distributed(identifier) for b in s['blocks']]
        for entry in inventory:
            first, stop = entry['startLine'] - 1, entry['endLine']
            fragment = ''.join(lines[first:stop])
            self.assertEqual(hashlib.sha256(fragment.encode()).hexdigest(), entry['sha256'])
            covered.extend(range(first, stop))
            reconstructed.append(fragment)
            if entry['kind'] in ('text', 'code'):
                self.assertEqual(blocks[entry['blockIndex']]['text'], fragment)
            elif entry['kind'] == 'heading':
                label = blocks[entry['blockIndex']]['text']
                self.assertIn(label, fragment)
            else:
                self.assertIn(entry['kind'], ('frontmatter', 'blank', 'opening_fence', 'closing_fence'))
        self.assertEqual(covered, list(range(len(lines))))
        self.assertEqual(''.join(reconstructed).encode('utf-8'), self.originals[source['original']['url']])
        # This page has no Markdown table. The explicit zero is not a claim of parsed tables.
        self.assertEqual(full['pageInventory'][0]['tableRows'], 0)
        self.assertEqual(sum(line.lstrip().startswith('|') for line in lines), 0)

    def test_blink_entire_source_header_and_public_domain_declaration_are_preserved(self):
        identifier = 'arduino-blink-source'
        source = self.sources[identifier]
        original = self.originals[source['original']['url']]
        data = self.document(identifier)
        blocks = [b for s in self.distributed(identifier) for b in s['blocks']]
        self.assertEqual(len(blocks), 1)
        self.assertEqual(blocks[0]['kind'], 'code')
        self.assertEqual(blocks[0]['text'].encode('utf-8'), original)
        self.assertEqual(hashlib.sha256(blocks[0]['text'].encode()).hexdigest(),
                         'ed145f605f664abd7705eacd575d365609f50b27617526ac3de2841e4f9a6d90')
        for name in ('Scott Fitzgerald', 'Arturo Guadalupi', 'Colby Newman'):
            self.assertIn(name, data['licenseText'])
        self.assertIn('This example code is in the public domain.', data['licenseText'])
        self.assertNotIn('CC BY', data['license'])
        self.assertTrue(data['licenseNotice'].startswith('Déclaration de domaine public'))

    def test_full_licence_and_byte_exact_editable_originals_are_present_in_both_assets(self):
        for identifier, source in self.sources.items():
            data = self.document(identifier)
            self.assertTrue(data['attribution'] and data['limitations'] and data['rights'])
            self.assertEqual(data['sourceRevision'], source['revision'])
            original = self.originals[source['original']['url']]
            for key in ('editableSources', 'unalteredOriginals'):
                self.assertEqual(data[key][0]['text'].encode('utf-8'), original)
                self.assertEqual(data[key][0]['sha256'], hashlib.sha256(original).hexdigest())
        ts = self.document('typescript-dom-project')
        self.assertEqual(ts['licenseText'].encode('utf-8'), self.originals[acquisition.TS_LICENSE['url']])

    def test_schema_two_parts_match_compiled_blocks_and_canonical_project_scopes(self):
        for identifier, source in self.sources.items():
            data, full = self.document(identifier), self.compiled(identifier)
            self.assertEqual(data['schemaVersion'], 2)
            self.assertEqual(self.distributed(identifier),
                             [{'id': r['id'], 'blocks': r['blocks']} for r in full['sections']])
            self.assertEqual(len({r['id'] for r in data['sections']}), len(full['sections']))
            for section in data['sections']:
                self.assertEqual(section['url'], source['url'])
                self.assertEqual(section['navigationStage'], 'projects')
            self.assertFalse(data['failedPages'] or data['pendingPages'])

    def test_an_unowned_existing_asset_stops_all_publication_without_replacing_it(self):
        folder = self.temporary()
        assets = folder / 'app/assets/manuals'
        evidence = folder / 'evidence'
        assets.mkdir(parents=True)
        existing = assets / 'typescript-dom-project.json'
        existing.write_bytes(b'{"importer":"another-worker"}')
        originals = {key: self.compiled(key) for key in self.sources}
        with self.assertRaisesRegex(ValueError, 'preserving all'):
            acquisition.publish_documents(originals, assets, evidence)
        self.assertEqual(existing.read_bytes(), b'{"importer":"another-worker"}')
        self.assertEqual([p.name for p in assets.iterdir()], ['typescript-dom-project.json'])

    def test_a_tampered_distributed_part_fails_verification(self):
        identifier = 'arduino-blink-source'
        folder = self.temporary()
        assets = folder / 'app/assets/manuals'
        data = self.document(identifier)
        assets.mkdir(parents=True)
        part = data['parts'][0]
        target = folder / 'app' / part['asset']
        target.parent.mkdir(parents=True)
        target.write_bytes((acquisition.ROOT / 'app' / part['asset']).read_bytes() + b' ')
        with self.assertRaisesRegex(ValueError, 'digest mismatch'):
            acquisition.recover(data, assets)

    def test_complete_offline_rebuild_is_byte_identical_without_network_or_shared_writes(self):
        folder = self.temporary()
        assets = folder / 'app/assets/manuals'
        evidence = folder / 'evidence'
        responses = evidence / 'responses'
        responses.mkdir(parents=True)
        for url in acquisition.RESOURCES:
            key = hashlib.sha256(url.encode()).hexdigest()
            (responses / (key + '.body')).write_bytes(self.originals[url])
            (responses / (key + '.json')).write_bytes(acquisition.json_bytes(self.receipts[url]))
        with patch.object(acquisition, 'fetch', side_effect=AssertionError('Network used')):
            report = acquisition.run(self.config, assets=assets, evidence=evidence, offline=True)
        self.assertTrue(report['verified'])
        for identifier in self.sources:
            self.assertEqual((assets / (identifier + '.json')).read_bytes(),
                             (acquisition.ASSETS / (identifier + '.json')).read_bytes())
            data = self.document(identifier)
            for part in data['parts']:
                self.assertEqual((folder / 'app' / part['asset']).read_bytes(),
                                 (acquisition.ROOT / 'app' / part['asset']).read_bytes())
            self.assertEqual((evidence / 'compiled' / (identifier + '.json')).read_bytes(),
                             (acquisition.EVIDENCE / 'compiled' / (identifier + '.json')).read_bytes())

    def test_supplements_can_rebuild_independently_from_only_their_own_caches(self):
        for identifier, source in self.sources.items():
            folder = self.temporary()
            evidence = folder / 'evidence'
            responses = evidence / 'responses'
            responses.mkdir(parents=True)
            urls = [source['original']['url']]
            if source.get('licenseOriginal'):
                urls.append(source['licenseOriginal']['url'])
            for url in urls:
                key = hashlib.sha256(url.encode()).hexdigest()
                (responses / (key + '.body')).write_bytes(self.originals[url])
                (responses / (key + '.json')).write_bytes(acquisition.json_bytes(self.receipts[url]))
            assets = folder / 'app/assets/manuals'
            with self.subTest(source=identifier), patch.object(acquisition, 'fetch', side_effect=AssertionError('Network used')):
                report = acquisition.run(self.config, assets=assets, evidence=evidence,
                                         offline=True, only=[identifier])
            self.assertEqual([s['id'] for s in report['sources']], [identifier])
            self.assertTrue((assets / (identifier + '.json')).exists())
            other = next(key for key in self.sources if key != identifier)
            self.assertFalse((assets / (other + '.json')).exists())

    def test_shared_catalog_files_are_unchanged_by_the_read_only_verifier(self):
        relatives = ('app/assets/manuals/index.json', 'docs/manuals/sources.json',
                     'app/pubspec.yaml', 'tools/manuals/manual_content.py', 'tools/manuals/publish_manuals.py')
        before = {p: (acquisition.ROOT / p).read_bytes() for p in relatives}
        with patch.object(acquisition, 'fetch', side_effect=AssertionError('Network used')):
            result = acquisition.run(self.config, offline=True, verify_only=True)
        self.assertTrue(result['verified'])
        for relative, original in before.items():
            self.assertEqual((acquisition.ROOT / relative).read_bytes(), original)


if __name__ == '__main__':
    unittest.main()
