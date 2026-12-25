"""Independent fidelity, licence, isolation and offline rebuild checks for Homes."""
from __future__ import annotations

import copy
from html.parser import HTMLParser
import json
from pathlib import Path
import re
from tempfile import TemporaryDirectory
import unittest
from unittest.mock import patch
from urllib.parse import urldefrag

import acquire_angular_homes as acquisition
from curriculum_paths import navigation_groups


def source_config():
    return acquisition.validate_config(json.loads(acquisition.CONFIG.read_text(encoding='utf-8')))


class IndependentArticle(HTMLParser):
    """Read original HTML, without using the production envelope or extractor."""
    def __init__(self):
        super().__init__(convert_charrefs=True)
        self.active = False
        self.hidden = 0
        self.pre = None
        self.codes = []
        self.prose = []
        self.custom = []

    def handle_starttag(self, tag, attrs):
        if tag == 'main':
            self.active = True
        if not self.active:
            return
        if tag in {'button', 'script', 'style', 'noscript'}:
            self.hidden += 1
        if self.hidden:
            return
        if tag.startswith('docs-'):
            self.custom.append(tag)
        if tag == 'pre':
            self.pre = []
        elif self.pre is None and (tag in {'p', 'li', 'dt', 'dd', 'tr', 'td', 'th', 'br', 'nav', 'div'} or re.fullmatch(r'h[1-6]', tag)):
            self.prose.append(' ')

    def handle_endtag(self, tag):
        if not self.active:
            return
        if tag in {'button', 'script', 'style', 'noscript'}:
            self.hidden -= 1
            return
        if self.hidden:
            return
        if tag == 'pre':
            self.codes.append(''.join(self.pre))
            self.pre = None
        elif self.pre is None and (tag in {'p', 'li', 'dt', 'dd', 'tr', 'td', 'th', 'nav', 'div'} or re.fullmatch(r'h[1-6]', tag)):
            self.prose.append(' ')
        if tag == 'main':
            self.active = False

    def handle_data(self, text):
        if self.active and not self.hidden:
            if self.pre is not None:
                self.pre.append(text)
            else:
                self.prose.append(text)


def fixture(body, *, url=acquisition.BASE, version=acquisition.SITE_VERSION):
    return ('<!doctype html><html><head><link rel="canonical" href="' + url + '"></head>'
            '<body><adev-root ng-version="' + version + '"><main class="docs-viewer">' + body +
            '</main></adev-root></body></html>')


class RenderedExtractionTest(unittest.TestCase):
    def test_literal_code_keeps_comments_whitespace_entities_and_template_syntax(self):
        payload = '  // keep comment\n\n<!-- literal HTML -->\n<docs-code>\n@if (ok) { value = "&"; }\n'
        import html
        body = ('<header class="docs-header"><h1>Original title</h1></header>'
                '<p>Original <code>inline()</code> prose.</p><pre><code>' +
                html.escape(payload) + '</code></pre>')
        parsed = acquisition.rendered_page(fixture(body), acquisition.BASE)
        self.assertEqual(parsed['blocks'][0]['text'], 'Original title')
        self.assertEqual(next(b['text'] for b in parsed['blocks'] if b['kind'] == 'code'), payload)
        self.assertIn('Original inline() prose.', [b['text'] for b in parsed['blocks']])

    def test_documentary_header_and_reference_nav_survive_and_relative_links_are_explicit(self):
        body = ('<header><h1>Original title</h1></header><p>More information:</p>'
                '<nav class="docs-pill-row"><a href="guide/components">Angular Components</a></nav>')
        parsed = acquisition.rendered_page(fixture(body), acquisition.BASE)
        self.assertEqual(parsed['links'], [{'url': 'https://angular.dev/guide/components', 'title': 'Angular Components'}])
        self.assertEqual(parsed['sourceLinks'][0]['href'], 'guide/components')
        self.assertIn('Angular Components', [b['text'] for b in parsed['blocks']])

    def test_unresolved_directives_shell_wrong_version_or_canonical_fail_explicitly(self):
        invalid = [fixture('<h1>Title</h1><docs-code path="missing.ts"></docs-code>'),
                   fixture('<p>JavaScript required</p>'),
                   fixture('<h1>Title</h1>', version='different'),
                   fixture('<h1>Title</h1>', url=acquisition.BASE + '/fake'),
                   fixture('<h1>Title</h1><docs-step>Unrendered</docs-step>')]
        for text in invalid:
            with self.subTest(text=text), self.assertRaises(ValueError):
                acquisition.rendered_page(text, acquisition.BASE)


class AcquisitionBoundaryTest(unittest.TestCase):
    def test_manifest_rejects_wrong_identity_revision_missing_rights_and_reordered_lessons(self):
        for change in ('id', 'repositoryRevision', 'siteVersion', 'licenses', 'pages', 'sha256'):
            config = {'schemaVersion': 1, 'sources': [copy.deepcopy(source_config())]}
            source = config['sources'][0]
            if change == 'licenses':
                source['licenses'] = source['licenses'][1:]
            elif change == 'pages':
                source['pages'][1:3] = reversed(source['pages'][1:3])
            elif change == 'sha256':
                source['pages'][0]['sha256'] = ''
            else:
                source[change] = 'different'
            with self.subTest(change=change), self.assertRaises(ValueError):
                acquisition.validate_config(config)

    def test_exact_url_boundary_prevents_unreviewed_requests(self):
        downloads = acquisition.Downloads(acquisition.reviewed_records(source_config()), offline=True)
        for url in ('http://angular.dev/tutorials/first-app', 'https://user:secret@angular.dev/',
                    acquisition.BASE + '/unknown', 'https://example.org/', acquisition.BASE + '#fragment'):
            with self.subTest(url=url), patch.object(acquisition, 'fetch', side_effect=AssertionError('network used')):
                with self.assertRaisesRegex(ValueError, 'reviewed HTTPS'):
                    downloads.get(url)

    def test_tampered_incomplete_or_transport_unproven_cache_cannot_fall_back_to_network(self):
        source = source_config()
        downloads = acquisition.Downloads(acquisition.reviewed_records(source), offline=True)
        url = acquisition.BASE
        raw, receipt = downloads.get(url)
        for change in ('body', 'missing', 'transport', 'date'):
            with TemporaryDirectory(dir=acquisition.EVIDENCE, prefix='test-') as temporary:
                folder = Path(temporary)
                key = acquisition.digest(url.encode())
                changed = dict(receipt)
                if change == 'transport':
                    changed['tlsVerification'] = False
                if change == 'date':
                    changed['accessedAt'] = ''
                (folder / (key + '.body')).write_bytes(raw + b' ' if change == 'body' else raw)
                if change != 'missing':
                    (folder / (key + '.json')).write_text(json.dumps(changed), encoding='utf-8')
                isolated = acquisition.Downloads(acquisition.reviewed_records(source), offline=True, folder=folder)
                with self.subTest(change=change), patch.object(acquisition, 'fetch', side_effect=AssertionError('network used')):
                    with self.assertRaises(ValueError):
                        isolated.get(url)


class DeliveredHomesTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.source = source_config()
        cls.downloads = acquisition.Downloads(acquisition.reviewed_records(cls.source), offline=True)
        cls.asset_path = acquisition.ASSETS / (acquisition.IDENTIFIER + '.json')
        cls.data = json.loads(cls.asset_path.read_bytes())
        cls.full = json.loads((acquisition.EVIDENCE / 'compiled' / cls.asset_path.name).read_bytes())

    def original_and_blocks(self, record):
        raw, receipt = self.downloads.get(record['url'])
        independent = IndependentArticle()
        independent.feed(raw.decode(receipt['charset']))
        blocks = [b for row in self.full['sections'] if row['sourcePageUrl'] == record['url'] for b in row['blocks']]
        return raw, receipt, independent, blocks

    def test_all_75_rendered_code_blocks_are_exact_independent_dom_text(self):
        count = 0
        for record in self.source['pages']:
            raw, receipt, independent, blocks = self.original_and_blocks(record)
            with self.subTest(url=record['url']):
                self.assertEqual([b['text'] for b in blocks if b['kind'] == 'code'], independent.codes)
                self.assertEqual(acquisition.digest(raw), record['sha256'])
                self.assertEqual(len(raw), record['bytes'])
                self.assertTrue(receipt['requireProxy'] and receipt['tlsVerification'])
                self.assertEqual(receipt['route'], 'configured_proxy')
            count += len(independent.codes)
        self.assertEqual(count, 75)

    def test_every_original_prose_token_and_heading_survives_in_order(self):
        for record in self.source['pages']:
            _, _, independent, blocks = self.original_and_blocks(record)
            expected = ''.join(independent.prose).split()
            actual = ' '.join(b['text'] for b in blocks if b['kind'] != 'code').split()
            with self.subTest(url=record['url']):
                self.assertEqual(actual, expected)
                self.assertTrue(set(independent.custom) <= {'docs-breadcrumb', 'docs-icon'})

    def test_complete_order_canonical_urls_and_existing_project_scope(self):
        self.assertEqual([r['url'] for r in self.data['pageInventory']], list(acquisition.PAGE_URLS))
        self.assertEqual([r['pageOrder'] for r in self.data['pageInventory']], list(range(15)))
        selected = [r for r in self.data['sections'] if urldefrag(r['url'])[0].startswith(acquisition.BASE + '/')]
        intro = [r for r in self.data['sections'] if urldefrag(r['url'])[0] == acquisition.BASE]
        self.assertEqual(len(selected), 140)
        self.assertEqual(len(intro), 11)
        self.assertEqual(list(dict.fromkeys(urldefrag(r['url'])[0] for r in selected)), list(acquisition.PAGE_URLS[1:]))
        self.assertFalse(any('/learn-angular/' in r['url'] for r in self.data['sections']))
        self.assertEqual(len({r['id'] for r in self.data['sections']}), 151)
        groups = navigation_groups(self.data)
        self.assertEqual(groups['practice'], [r['id'] for r in self.data['sections']])
        integration = json.loads((acquisition.EVIDENCE / 'integration.json').read_bytes())
        project = integration['projectSelection']
        self.assertEqual((project['courseId'], project['projectId']), ('angular', 'first-app'))
        self.assertEqual(project['notesKey'], 'manual-project:angular:first-app')
        self.assertEqual(project['scope'], acquisition.BASE + '/')
        self.assertEqual(project['instructionSectionIds'], [r['id'] for r in selected])
        self.assertEqual(project['setupSectionIds'], [r['id'] for r in intro])

    def test_documentation_and_code_rights_have_separate_full_notices_and_true_versions(self):
        records = {r['role']: r for r in self.data['licenseEvidence']}
        self.assertEqual(set(records), {'published-documentation-and-code-grants', 'published-code-MIT-full-notice',
                                      'documentation-CC-BY-4.0-full-legal-code', 'fixed-repository-MIT-distinct-corroboration'})
        for role, url in (('documentation-CC-BY-4.0-full-legal-code', acquisition.LICENSE_URLS[1]),
                          ('fixed-repository-MIT-distinct-corroboration', acquisition.LICENSE_URLS[2])):
            text, _ = self.downloads.text(url)
            self.assertEqual(records[role]['text'], text)
        for marker in ('Copyright (c) 2010-2026 Google LLC.', 'The above copyright notice and this permission notice',
                       'THE SOFTWARE IS PROVIDED', 'Attribution 4.0 International', 'Disclaimer of Warranties'):
            self.assertIn(marker, self.data['licenseText'])
        self.assertEqual(self.data['rights']['prose'], 'CC-BY-4.0, grant on the acquired published Angular site')
        self.assertEqual(self.data['sourceRevision'], acquisition.SITE_VERSION)
        self.assertEqual(self.data['repositoryRevision'], acquisition.REVISION)
        self.assertNotEqual(self.data['sourceRevision'], self.data['repositoryRevision'])

    def test_resource_and_content_limits_are_explicit_and_instructions_are_substantial(self):
        self.assertFalse(any(self.data['externalResources'].values()))
        self.assertEqual(len(self.data['limitations']), 8)
        self.assertFalse(self.data['failedPages'] or self.data['pendingPages'])
        body = '\n'.join(b['text'] for row in self.full['sections'] for b in row['blocks'])
        for marker in ('npm install', 'ng serve', 'HousingLocation', 'housingLocation', '@for',
                       'HousingService', 'RouterOutlet', 'FormGroup', 'filterResults', 'json-server', 'fetch('):
            self.assertIn(marker, body)
        for page in self.data['pageInventory']:
            self.assertFalse(page['unresolvedDirectives'])
            self.assertTrue(all(media['embedded'] is False for media in page['mediaReferences']))

    def test_full_offline_rebuild_is_byte_identical_and_detects_part_and_metadata_corruption(self):
        with patch.object(acquisition, 'fetch', side_effect=AssertionError('network used')):
            rebuilt = acquisition.build_manual(self.source, self.downloads)
            self.assertEqual(rebuilt, self.full)
            with TemporaryDirectory(dir=acquisition.EVIDENCE, prefix='test-') as temporary:
                root = Path(temporary)
                assets, evidence = root / 'app/assets/manuals', root / 'evidence'
                packaged, _ = acquisition.publish(rebuilt, assets=assets, evidence=evidence)
                copied = assets / self.asset_path.name
                self.assertEqual(copied.read_bytes(), self.asset_path.read_bytes())
                result = acquisition.verify_assets(self.source, assets=assets, evidence=evidence,
                                                    cache=acquisition.EVIDENCE / 'downloads')
                self.assertTrue(result['verified'] and result['reconstructedOffline'])
                self.assertEqual(packaged['parts'], self.data['parts'])
                part = assets.parent.parent / packaged['parts'][0]['asset']
                original = part.read_bytes()
                part.write_bytes(original + b' ')
                with self.assertRaisesRegex(ValueError, 'part integrity'):
                    acquisition.verify_assets(self.source, assets=assets, evidence=evidence,
                                              cache=acquisition.EVIDENCE / 'downloads')
                part.write_bytes(original)
                corrupt = json.loads(copied.read_bytes())
                corrupt['sections'][0]['url'] = acquisition.BASE + '/incorrect'
                copied.write_text(json.dumps(corrupt), encoding='utf-8')
                with self.assertRaisesRegex(ValueError, 'attribution, order or part mapping'):
                    acquisition.verify_assets(self.source, assets=assets, evidence=evidence,
                                              cache=acquisition.EVIDENCE / 'downloads')


if __name__ == '__main__':
    unittest.main(verbosity=2)
