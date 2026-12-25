"""Focused tests of WSTG parsing, TOC order and the actually delivered originals.

Run with Python -B. Every acquisition check uses the existing offline cache;
documentary examples and external reference links are never executed.
"""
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

import acquire_cybersecurity as acquisition
from manual_content import sections


class OriginalParsingTest(unittest.TestCase):
    def test_html_comments_and_warnings_survive_inside_and_outside_examples(self):
        source = '''# Original scenario

> Warning: use only with the owner's permission.
<!-- Original documentary comment. -->

```html
<form>
  <!-- Comment containing test data must survive. -->
  <input name="original" />
</form>
```

Original remediation and [source link](https://example.org/reference).
'''
        blocks = acquisition.wstg_blocks(source)
        text = '\n\n'.join(row['text'] for row in blocks)
        self.assertIn('Warning: use only with the owner\'s permission.', text)
        self.assertIn('<!-- Original documentary comment. -->', text)
        self.assertIn('Original remediation and [source link](https://example.org/reference).', text)
        code = next(row for row in blocks if row['kind'] == 'code')
        self.assertEqual(code['text'], '<form>\n  <!-- Comment containing test data must survive. -->\n  <input name="original" />\n</form>\n')
        self.assertEqual(code['sourceLines'], [6, 11])

    def test_fence_characters_inside_code_do_not_end_the_example(self):
        source = '# Example\n\n````html\n```\n~~~\n# This is code\n````\n\nContinue reading.\n'
        blocks = acquisition.wstg_blocks(source)
        self.assertEqual(blocks[1]['kind'], 'code')
        self.assertEqual(blocks[1]['text'], '```\n~~~\n# This is code\n')
        self.assertEqual(blocks[-1]['text'], 'Continue reading.')

    def test_inline_backticks_are_kept_and_unclosed_fences_are_rejected(self):
        blocks = acquisition.wstg_blocks('# Test\n\n```example```\n\nKeep `<!-- original -->` intact.\n')
        self.assertEqual(blocks[1]['text'], '```example```')
        self.assertEqual(blocks[2]['text'], 'Keep `<!-- original -->` intact.')
        with self.assertRaisesRegex(ValueError, 'Unterminated'):
            acquisition.wstg_blocks('# Test\n\n```text\nOriginal example.\n')

    def test_repeated_headings_create_distinct_stable_source_sections(self):
        blocks = acquisition.wstg_blocks('# Test\n\nOne.\n\n## Example\n\nTwo.\n\n## Example\n\nThree.\n')
        rows = sections('owasp-web', acquisition.PUBLIC_BASE + 'page.html', blocks)
        self.assertEqual(len(rows), 3)
        self.assertEqual(len({row['id'] for row in rows}), 3)
        self.assertTrue(rows[-1]['url'].endswith('#example-1'))
        self.assertEqual(rows, sections('owasp-web', acquisition.PUBLIC_BASE + 'page.html', blocks))

    def test_toc_uses_first_appearance_and_original_subchapter_order(self):
        toc = '''# Table of Contents

## 2. [Introduction](2-Introduction/)
### 2.1 [Principles](2-Introduction/README.md#principles)
## 4. [Testing](4-Web_Application_Security_Testing/)
### 4.7 [Validation](4-Web_Application_Security_Testing/07-Input_Validation_Testing/README.md)
#### 4.7.5 [SQL](4-Web_Application_Security_Testing/07-Input_Validation_Testing/05-SQL.md)
##### 4.7.5.1 [Oracle](4-Web_Application_Security_Testing/07-Input_Validation_Testing/05.1-Oracle.md)
#### 4.7.6 [LDAP](4-Web_Application_Security_Testing/07-Input_Validation_Testing/06-LDAP.md)
'''
        pages = acquisition.pages_from_toc(toc)
        self.assertEqual([row['path'] for row in pages], [
            'document/README.md', 'document/2-Introduction/README.md',
            'document/4-Web_Application_Security_Testing/README.md',
            'document/4-Web_Application_Security_Testing/07-Input_Validation_Testing/README.md',
            'document/4-Web_Application_Security_Testing/07-Input_Validation_Testing/05-SQL.md',
            'document/4-Web_Application_Security_Testing/07-Input_Validation_Testing/05.1-Oracle.md',
            'document/4-Web_Application_Security_Testing/07-Input_Validation_Testing/06-LDAP.md',
        ])
        self.assertEqual([row['tocPosition'] for row in pages], list(range(7)))
        self.assertEqual(pages[-1]['stage'], '4.7 Validation')
        for target in ['https://example.org/page.md', '../../outside.md', '//example.org/a.md']:
            with self.subTest(target=target), self.assertRaises(ValueError):
                acquisition.pages_from_toc('## 2. [Bad](' + target + ')')


class ScopeAndTransportTest(unittest.TestCase):
    def setUp(self):
        self.config = json.loads(acquisition.CONFIG.read_text(encoding='utf-8'))
        (acquisition.EVIDENCE / 'tests').mkdir(parents=True, exist_ok=True)

    def test_manifest_uses_only_existing_source_and_course_ids(self):
        acquisition.validate_config(self.config)
        self.assertEqual({row['id'] for row in self.config['sources']}, {'owasp-web', 'nist-csf'})
        invalid = copy.deepcopy(self.config)
        invalid['sources'][0]['id'] = 'new-unregistered-manual'
        with self.assertRaisesRegex(ValueError, 'existing cybersecurity'):
            acquisition.validate_config(invalid)
        invalid = copy.deepcopy(self.config)
        invalid['sources'][1]['offline'] = True
        with self.assertRaisesRegex(ValueError, 'link-only'):
            acquisition.validate_config(invalid)

    def test_source_urls_reject_credentials_mutable_revisions_and_other_hosts(self):
        transport = acquisition.CachedTransport(offline=True)
        bad = [
            'https://raw.githubusercontent.com/OWASP/wstg/master/LICENSE',
            'http://raw.githubusercontent.com/OWASP/wstg/' + acquisition.REVISION + '/LICENSE',
            'https://credential:secret@raw.githubusercontent.com/OWASP/wstg/' + acquisition.REVISION + '/LICENSE',
            'https://example.org/LICENSE', acquisition.RAW_BASE + '../LICENSE',
            acquisition.RAW_BASE + '%2E%2E/LICENSE', acquisition.RAW_BASE + 'LICENSE?query=x',
            acquisition.RAW_BASE + 'LICENSE\nAuthorization:secret',
        ]
        with patch.object(acquisition, 'fetch', side_effect=AssertionError('Network should not be reached')):
            for url in bad:
                with self.subTest(url=url), self.assertRaises(ValueError):
                    transport.get(url)

    def test_corrupted_original_never_falls_back_to_network(self):
        with TemporaryDirectory(dir=acquisition.EVIDENCE / 'tests') as folder:
            transport = acquisition.CachedTransport(folder=folder)
            url = acquisition.source_url('LICENSE')
            key = hashlib.sha256(url.encode('utf-8')).hexdigest()
            root = Path(folder)
            (root / (key + '.body')).write_bytes(b'changed original')
            (root / (key + '.json')).write_text(json.dumps({
                'requestedUrl': url, 'url': url, 'sha256': '0' * 64,
                'bytes': 16, 'route': 'configured_proxy'}), encoding='utf-8')
            with patch.object(acquisition, 'fetch', side_effect=AssertionError('Unexpected network')):
                with self.assertRaisesRegex(ValueError, 'integrity'):
                    transport.get(url)

    def test_acquisition_enforces_proxy_and_records_original_bytes(self):
        with TemporaryDirectory(dir=acquisition.EVIDENCE / 'tests') as folder:
            url = acquisition.source_url('README.md')
            body = b'Original documentary response.\r\n'
            response = SimpleNamespace(url=url, body=body, sha256=hashlib.sha256(body).hexdigest(),
                                       accessed_at='2026-12-06T00:00:00+00:00', content_type='text/plain',
                                       charset='utf-8', route='configured_proxy', headers={}, redirects=[])
            transport = acquisition.CachedTransport(folder=folder)
            with patch.object(acquisition, 'fetch', return_value=response) as request:
                received, metadata = transport.get(url)
            self.assertEqual(received, body)
            self.assertEqual(metadata['bytes'], len(body))
            self.assertTrue(request.call_args.kwargs['require_proxy'])
            self.assertEqual(request.call_args.args[1], {'raw.githubusercontent.com'})
            with patch.object(acquisition, 'fetch', side_effect=AssertionError('Unexpected network')):
                self.assertEqual(transport.get(url), (body, metadata))

    def test_transport_errors_do_not_expose_proxy_exception_messages(self):
        with TemporaryDirectory(dir=acquisition.EVIDENCE / 'tests') as folder:
            transport = acquisition.CachedTransport(folder=folder)
            with patch.object(acquisition, 'fetch', side_effect=RuntimeError('proxy-credential-must-stay-private')):
                with self.assertRaisesRegex(ValueError, r'failed \(RuntimeError\)') as error:
                    transport.get(acquisition.source_url('LICENSE'))
            self.assertNotIn('proxy-credential', str(error.exception))

    def test_missing_documentary_licence_cannot_publish_a_manual(self):
        class UnlicensedTransport:
            def text(self, url):
                return 'Wrong licence', {'sha256': '0' * 64}
        source = next(row for row in self.config['sources'] if row['id'] == 'owasp-web')
        with patch.object(acquisition, 'write', side_effect=AssertionError('Unexpected write')):
            with self.assertRaisesRegex(ValueError, 'licence not confirmed'):
                acquisition.acquire_manual(source, UnlicensedTransport())


class DeliveredOriginalsTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.transport = acquisition.CachedTransport(offline=True)
        cls.source = next(row for row in json.loads(acquisition.CONFIG.read_text(encoding='utf-8'))['sources']
                          if row['id'] == 'owasp-web')
        cls.raw = (acquisition.ASSETS / 'owasp-web.json').read_bytes()
        cls.data = json.loads(cls.raw)
        cls.compiled_raw = (acquisition.EVIDENCE / 'compiled/owasp-web.json').read_bytes()
        cls.compiled = json.loads(cls.compiled_raw)
        cls.sections_by_id = {row['id']: row for row in cls.compiled['sections']}

    def test_every_packaged_block_matches_the_compiled_original(self):
        self.assertEqual(self.data['schemaVersion'], 2)
        self.assertEqual(self.data['sourceRevision'], acquisition.REVISION)
        self.assertEqual(hashlib.sha256(self.compiled_raw).hexdigest(), self.data['fullDocumentSha256'])
        delivered = []
        for part in self.data['parts']:
            raw = (acquisition.ROOT / 'app' / part['asset']).read_bytes()
            self.assertEqual(hashlib.sha256(raw).hexdigest(), part['sha256'])
            payload = json.loads(raw)
            self.assertEqual(payload['manualId'], 'owasp-web')
            self.assertEqual(len(payload['sections']), part['sections'])
            delivered.extend(payload['sections'])
        self.assertEqual(delivered, [{'id': row['id'], 'blocks': row['blocks']} for row in self.compiled['sections']])
        self.assertEqual([row['id'] for row in self.data['sections']], [row['id'] for row in delivered])
        for row in self.data['sections']:
            original = self.sections_by_id[row['id']]
            for key in ('url', 'stage', 'sourcePath', 'tocPosition', 'versionedWstgIds', 'navigationStage'):
                self.assertEqual(row[key], original[key])

    def test_all_pages_follow_the_original_toc_with_no_failed_or_pending_page(self):
        toc, metadata = self.transport.text(acquisition.source_url('document/README.md'))
        self.assertEqual(metadata['sha256'], self.source['tableOfContents']['sha256'])
        expected = acquisition.pages_from_toc(toc)
        inventory = self.data['pageInventory']
        self.assertEqual(self.data['pages'], len(expected))
        self.assertEqual([row['path'] for row in inventory], [row['path'] for row in expected])
        self.assertFalse(self.data['failedPages'])
        self.assertFalse(self.data['pendingPages'])
        page_order = list(dict.fromkeys(row['sourcePath'] for row in self.data['sections']))
        self.assertEqual(page_order, [row['path'] for row in expected])
        self.assertIn('document/0-Foreword/README.md', page_order)
        self.assertIn('document/5-Reporting/README.md', page_order)
        self.assertEqual(page_order[-1], 'document/6-Appendix/F-Leveraging_Dev_Tools.md')
        sql = page_order.index('document/4-Web_Application_Security_Testing/07-Input_Validation_Testing/05-Testing_for_SQL_Injection.md')
        oracle = page_order.index('document/4-Web_Application_Security_Testing/07-Input_Validation_Testing/05.1-Testing_for_Oracle.md')
        ldap = page_order.index('document/4-Web_Application_Security_Testing/07-Input_Validation_Testing/06-Testing_for_LDAP_Injection.md')
        self.assertLess(sql, oracle)
        self.assertLess(oracle, ldap)

    def test_every_nonblank_original_line_is_delivered_once_with_unchanged_content(self):
        # Independent line accounting catches dropped comments or warning lines,
        # not just agreement between the importer and a second call to itself.
        for page in self.data['pageInventory']:
            with self.subTest(page=page['path']):
                raw, metadata = self.transport.get(page['sourceUrl'])
                self.assertEqual(hashlib.sha256(raw).hexdigest(), page['sha256'])
                self.assertEqual(len(raw), page['bytes'])
                self.assertEqual(metadata['route'], 'configured_proxy')
                lines = raw.decode(metadata['charset']).splitlines()
                rows = [row for row in self.compiled['sections'] if row['sourcePath'] == page['path']]
                covered = set()
                for row in rows:
                    for block in row['blocks']:
                        start, end = block['sourceLines']
                        span = set(range(start, end + 1))
                        self.assertFalse(covered & span, page['path'])
                        covered.update(span)
                        original_lines = lines[start - 1:end]
                        if block['kind'] == 'code':
                            self.assertEqual(block['text'], '\n'.join(original_lines[1:-1]) + '\n')
                            self.assertTrue(original_lines[0].lstrip().startswith(('```', '~~~')))
                            self.assertTrue(original_lines[-1].lstrip().startswith(('```', '~~~')))
                        elif block['kind'] == 'heading':
                            self.assertEqual(start, end)
                            title = original_lines[0].lstrip().lstrip('#').strip()
                            title = re.sub(r'\s+#+$', '', title)
                            self.assertEqual(block['text'], title)
                        else:
                            self.assertEqual(block['text'], '\n'.join(original_lines))
                self.assertTrue({index + 1 for index, line in enumerate(lines) if line.strip()} <= covered)

    def test_complete_licence_attribution_and_versioned_scenario_ids_survive(self):
        license_bytes, metadata = self.transport.get(acquisition.source_url('LICENSE'))
        self.assertEqual(self.data['licenseText'], license_bytes.decode(metadata['charset']))
        self.assertEqual(self.data['license'], 'CC-BY-SA-4.0')
        self.assertEqual(self.data['adapterLicense'], 'CC-BY-SA-4.0')
        self.assertIn('Section 8 -- Interpretation.', self.data['licenseText'])
        self.assertIn('OWASP', self.data['attribution'])
        self.assertTrue(self.data['limitations'])
        frontispiece = next(row for row in self.data['pageInventory'] if row['path'] == 'document/1-Frontispiece/README.md')
        self.assertGreater(frontispiece['characters'], 1000)
        info = next(row for row in self.data['pageInventory']
                    if row['path'].endswith('/01-Conduct_Search_Engine_Discovery_Reconnaissance_for_Information_Leakage.md'))
        self.assertIn('WSTG-v42-INFO-01', info['versionedWstgIds'])
        for evidence in self.data['licenseEvidence']:
            original, _ = self.transport.text(evidence['requestedUrl'])
            self.assertEqual(original, evidence['text'])

    def test_real_objectives_warnings_remediation_and_examples_are_present(self):
        text = '\n\n'.join(block['text'] for row in self.compiled['sections'] for block in row['blocks'])
        self.assertIn('Test Objectives', text)
        self.assertIn('How to Test', text)
        self.assertIn('Remediation', text)
        self.assertIn('Principles of Testing', text)
        self.assertIn('Reporting', text)
        self.assertIn('<!--', text)
        self.assertGreater(sum(block['kind'] == 'code' for row in self.compiled['sections'] for block in row['blocks']), 100)

    def test_navigation_metadata_does_not_change_native_page_or_section_order(self):
        allowed = {'start', 'foundations', 'practice', 'reference', 'libraries', 'projects'}
        self.assertTrue({row['navigationStage'] for row in self.data['sections']} <= allowed)
        self.assertEqual(self.data['sections'][0]['navigationStage'], 'start')
        principles = next(row for row in self.data['sections'] if row['title'] == 'Principles of Testing')
        self.assertEqual(principles['navigationStage'], 'foundations')
        reporting = next(row for row in self.data['sections'] if row['sourcePath'] == 'document/5-Reporting/README.md')
        self.assertEqual(reporting['navigationStage'], 'practice')
        self.assertTrue(all(row['navigationStage'] == 'reference' for row in self.data['sections']
                            if row['sourcePath'].startswith('document/6-Appendix/')))

    def test_integration_proposal_contains_a_real_asset_and_an_explicit_nist_gap(self):
        proposal = json.loads((acquisition.EVIDENCE / 'integration.json').read_text(encoding='utf-8'))
        sources = {row['id']: row for row in proposal['sources']}
        self.assertEqual(set(sources), acquisition.OWN_IDS)
        self.assertEqual(sources['owasp-web']['assetSha256'], hashlib.sha256(self.raw).hexdigest())
        self.assertEqual(sources['owasp-web']['sectionCount'], len(self.data['sections']))
        self.assertTrue(sources['owasp-web']['offline'])
        self.assertFalse(sources['nist-csf']['offline'])
        self.assertNotIn('asset', sources['nist-csf'])
        self.assertFalse((acquisition.ASSETS / 'nist-csf.json').exists())
        self.assertIn('406', sources['nist-csf']['reason'])


if __name__ == '__main__':
    unittest.main(verbosity=2)
