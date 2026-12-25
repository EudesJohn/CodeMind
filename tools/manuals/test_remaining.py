"""Fidelity, attribution, scope and offline integrity for the new resources."""
from __future__ import annotations

from copy import deepcopy
import hashlib
import json
import os
from pathlib import Path
import re
from tempfile import TemporaryDirectory
import unittest
from unittest.mock import patch

import acquire_remaining as acquisition

TEMP = Path(os.environ.get('LOCALAPPDATA', '')) / 'Temp/opencode'
TEMP_ROOT = TEMP if TEMP.is_dir() else None


def load(path):
    return json.loads(path.read_text(encoding='utf-8'))


class ExtractionTest(unittest.TestCase):
    def test_hugo_examples_keep_literal_html_and_resolve_publisher_values(self):
        text = '''---
title: Original example
---
Original explanation with <a href="https://flowbite.com">a link</a> and `List<T>`.

{{< example id="original" >}}
<button class="bg-brand">Original label</button>
{{< /example >}}

{{< code lang="html" >}}
<script src="flowbite@{{< current_version >}}"></script>
{{< /code >}}

See [the modal]({{< ref "components/modal" >}}).
{{< requires_js >}}
'''
        source = {'templateValues': {'current_version': '5.0.0', 'homepage': 'https://flowbite.com',
                                     'requires_js': 'Requires Flowbite JS'}}
        blocks = acquisition.flowbite_blocks(text, {'url': 'https://flowbite.com/docs/example/'}, source)
        self.assertEqual([row['text'] for row in blocks if row['kind'] == 'code'], [
            '<button class="bg-brand">Original label</button>\n',
            '<script src="flowbite@5.0.0"></script>\n',
        ])
        self.assertIn('`List<T>`', blocks[0]['text'])
        self.assertIn('Original explanation with a link', blocks[0]['text'])
        self.assertIn('https://flowbite.com/docs/components/modal/', str(blocks))
        self.assertIn('Requires Flowbite JS', str(blocks))
        self.assertNotIn('{{<', str(blocks))

    def test_unresolved_templates_and_incomplete_examples_refuse_publication(self):
        source = {'templateValues': {'current_version': '5.0.0', 'homepage': 'https://flowbite.com'}}
        for text in ('{{< new_unreviewed_include >}}', '{{< code >}}\noriginal code',
                     '{{< ref "../private" >}}'):
            with self.subTest(text=text), self.assertRaises(ValueError):
                acquisition.flowbite_blocks(text, {'url': 'https://flowbite.com/docs/example/'}, source)

    def test_dokuwiki_keeps_inline_and_multiline_code_and_original_credit(self):
        source = '''====== Original game ======
Explain [[https://example.org|the concept]] before code.
<code python>class Bird(pygame.sprite.Sprite):</code> Original continuation.
<code python>
# Copyright 2011 Horst JENS
if running:
    screen.blit(ball, (x, y))
</code>
{{part2:image.png|Caption credit}}
'''
        blocks = acquisition.dokuwiki_blocks(source, {'url': 'https://github.com/author/book'})
        self.assertEqual([row['text'] for row in blocks if row['kind'] == 'code'], [
            'class Bird(pygame.sprite.Sprite):',
            '\n# Copyright 2011 Horst JENS\nif running:\n    screen.blit(ball, (x, y))\n',
        ])
        self.assertIn('Explain the concept before code.', str(blocks))
        self.assertIn('Original continuation.', str(blocks))
        self.assertIn('Caption credit', str(blocks))
        with self.assertRaisesRegex(ValueError, 'Unterminated'):
            acquisition.dokuwiki_blocks('<code python>incomplete', {'url': 'https://github.com/a/b'})

    def test_wikibooks_license_and_exact_revision_are_verified_per_chapter(self):
        html = '''<html><head><title>Article</title>
<link rel="license" href="https://creativecommons.org/licenses/by-sa/4.0/deed.en">
<script>{"wgRevisionId":123}</script></head><body>
<nav>Unrelated navigation</nav><div id="mw-content-text">
<h2 id="formula">Formula</h2><p>Original equation: =A1+B2.</p>
<pre>if (x &lt; y) {\n    print(x);\n}</pre></div>
<footer>Unrelated footer</footer></body></html>'''
        page = {'url': 'https://en.wikibooks.org/wiki/Test', 'title': 'Article', 'revision': 123}
        blocks = acquisition.wikibook_blocks(html, page)
        self.assertIn('Original equation: =A1+B2.', str(blocks))
        self.assertEqual(blocks[-1]['text'], 'if (x < y) {\n    print(x);\n}')
        self.assertNotIn('Unrelated', str(blocks))
        with self.assertRaisesRegex(ValueError, 'revision'):
            acquisition.wikibook_blocks(html, {**page, 'revision': 124})
        with self.assertRaisesRegex(ValueError, 'CC BY-SA'):
            acquisition.wikibook_blocks(html.replace('rel="license"', 'rel="other"'), page)

    def test_unity_nd_resource_refuses_code_instead_of_removing_it(self):
        url = 'https://docs.unity.com/en-us/engine/6000.6/manual/example'
        source = "---\nversion: '6000.6'\ncanonical: " + url + "\n---\n\n# Original title\n\nExact original prose.\n"
        blocks = acquisition.unity_original_blocks(source, {'url': url})
        self.assertEqual(blocks[-1]['text'], 'Exact original prose.')
        with self.assertRaisesRegex(ValueError, 'without code blocks'):
            acquisition.unity_original_blocks(source + '\n```csharp\nvoid Update() {}\n```\n', {'url': url})
        with self.assertRaisesRegex(ValueError, 'version'):
            acquisition.unity_original_blocks(source.replace('6000.6', '7000.0'), {'url': url})


class BoundariesTest(unittest.TestCase):
    def setUp(self):
        self.config = load(acquisition.CONFIG)

    def test_manifest_has_only_owned_new_ids_and_frozen_licensed_sources(self):
        acquisition.validate_config(self.config)
        for source in self.config['sources']:
            self.assertEqual(source['status'], 'approved')
            for page in source['pages']:
                if page['format'] == 'wikibook':
                    self.assertIn('oldid=' + str(page['revision']), page['sourceUrl'])
                    self.assertTrue(page['historyUrl'])
                else:
                    self.assertIn(source['revision'], page['sourceUrl'])
        bad = deepcopy(self.config)
        bad['sources'][0]['id'] = 'excel-official-manual'
        with self.assertRaisesRegex(ValueError, 'assigned'):
            acquisition.validate_config(bad)
        bad = deepcopy(self.config)
        bad['sources'][0]['courseIds'] = ['unity']
        with self.assertRaisesRegex(ValueError, 'unassigned'):
            acquisition.validate_config(bad)

    def test_transport_refuses_credentials_other_hosts_and_non_https(self):
        transport = acquisition.CachedTransport(offline=True)
        for url in ('https://user:password@en.wikibooks.org/wiki/Excel',
                    'http://en.wikibooks.org/wiki/Excel', 'https://unreviewed.example/book',
                    'https://en.wikibooks.org:444/wiki/Excel', 'https://en.wikibooks.org/wiki/Excel\nsecret'):
            with self.subTest(url=url), self.assertRaises(ValueError):
                transport.get(url)

    def test_tampered_original_is_not_silently_reacquired(self):
        with TemporaryDirectory(dir=TEMP_ROOT) as folder:
            url = 'https://en.wikibooks.org/wiki/Excel'
            key = hashlib.sha256(url.encode()).hexdigest()
            root = Path(folder)
            (root / (key + '.body')).write_bytes(b'corrupted')
            acquisition.write(root / (key + '.json'), {
                'requestedUrl': url, 'sha256': '0' * 64, 'route': 'configured_proxy'})
            with patch.object(acquisition, 'fetch', side_effect=AssertionError('network used')):
                with self.assertRaisesRegex(ValueError, 'integrity'):
                    acquisition.CachedTransport(folder=root).get(url)

    def test_missing_license_does_not_replace_a_usable_asset(self):
        class Transport:
            def text(self, url):
                return 'A software licence is not proof for another publisher\'s text.', {}
        source = self.config['sources'][0]
        with TemporaryDirectory(dir=TEMP_ROOT) as folder, patch.object(acquisition, 'ASSETS', Path(folder)):
            target = Path(folder) / (source['id'] + '.json')
            target.write_text('existing usable asset', encoding='utf-8')
            with self.assertRaisesRegex(ValueError, 'licence not confirmed'):
                acquisition.acquire_manual(source, Transport())
            self.assertEqual(target.read_text(encoding='utf-8'), 'existing usable asset')


class DeliveredOriginalsTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.sources = load(acquisition.CONFIG)['sources']
        cls.transport = acquisition.CachedTransport(offline=True)

    def full(self, source):
        metadata = load(acquisition.ASSETS / (source['id'] + '.json'))
        original_path = acquisition.EVIDENCE / 'compiled' / (source['id'] + '.json')
        raw = original_path.read_bytes()
        original = json.loads(raw)
        self.assertEqual(hashlib.sha256(raw).hexdigest(), metadata['fullDocumentSha256'])
        delivered = []
        for part in metadata['parts']:
            raw_part = (acquisition.ROOT / 'app' / part['asset']).read_bytes()
            self.assertEqual(hashlib.sha256(raw_part).hexdigest(), part['sha256'])
            payload = json.loads(raw_part)
            self.assertEqual(payload['manualId'], source['id'])
            self.assertEqual(len(payload['sections']), part['sections'])
            delivered.extend(payload['sections'])
        self.assertEqual(delivered, [{'id': row['id'], 'blocks': row['blocks']} for row in original['sections']])
        self.assertEqual({row['id'] for row in delivered}, {row['id'] for row in metadata['sections']})
        self.assertEqual(len(delivered), len(metadata['sections']))
        return metadata, original

    def test_all_original_pages_and_licenses_have_verified_bytes_and_parts_lose_no_blocks(self):
        for source in self.sources:
            with self.subTest(manual=source['id']):
                data, original = self.full(source)
                self.assertEqual(data['schemaVersion'], 2)
                self.assertEqual(data['pages'], len(source['pages']))
                self.assertFalse(data['failedPages'] or data['pendingPages'])
                self.assertEqual([row['sourceUrl'] for row in data['pageInventory']],
                                 [row['sourceUrl'] for row in source['pages']])
                self.assertTrue(data['attribution'] and data['limitations'] and data['modifications'])
                for record in data['pageInventory']:
                    body, evidence = self.transport.get(record['sourceUrl'])
                    self.assertEqual(hashlib.sha256(body).hexdigest(), record['sha256'])
                    self.assertEqual(evidence['route'], 'configured_proxy')
                for licence in data['licenseEvidence']:
                    text, evidence = self.transport.text(licence['requestedUrl'])
                    self.assertEqual(licence['text'], text)
                    self.assertEqual(licence['sha256'], evidence['sha256'])
                self.assertTrue(all(row['navigationStage'] in {
                    'start', 'foundations', 'practice', 'reference', 'libraries'} for row in data['sections']))

    def test_every_pygame_example_stays_literal_and_editable_original_sources_are_bundled(self):
        source = next(row for row in self.sources if row['id'] == 'pygame-tutorial-open')
        data, original = self.full(source)
        self.assertEqual(len(data['editableSources']), len(source['pages']))
        for page, editable in zip(source['pages'], data['editableSources']):
            with self.subTest(page=page['title']):
                text, evidence = self.transport.text(page['sourceUrl'])
                self.assertEqual(editable['text'], text)
                self.assertEqual(editable['sha256'], evidence['sha256'])
                expected = re.findall(r'<(?:code|file)\b[^>]*>([\s\S]*?)</(?:code|file)>', text, re.I)
                actual = [block['text'] for section in original['sections']
                          if section['url'].split('#')[0] == page['url']
                          for block in section['blocks'] if block['kind'] == 'code']
                self.assertEqual(actual, expected)
        self.assertIn('GNU GENERAL PUBLIC LICENSE', data['licenseText'])
        self.assertIn('Creative Commons Attribution-ShareAlike 4.0 International', data['licenseText'])

    def test_real_source_passages_cover_the_declared_supplements(self):
        expected = {
            'excel-open-guide': ['=A1+B1+C1+D1', 'Absolute Cell References', 'pivot table', 'VBA'],
            'unity-tutorial-open': ['Time.deltaTime', 'Shader', 'CGPROGRAM', 'OnRenderImage'],
            'pygame-tutorial-open': ['pygame.display.set_mode', 'pygame.sprite.Sprite', 'pygame.event.get()', 'blit'],
            'tailwind-flowbite': ['npm install flowbite', '@plugin "flowbite/plugin"', 'bg-brand', 'new Modal'],
            'unity-official-original-ncnd': ['GameObject', 'MonoBehaviour', 'C#', 'IL2CPP'],
        }
        for source in self.sources:
            _, original = self.full(source)
            text = '\n'.join(block['text'] for row in original['sections'] for block in row['blocks'])
            for snippet in expected[source['id']]:
                with self.subTest(manual=source['id'], snippet=snippet):
                    self.assertIn(snippet, text)
            if source['id'] == 'tailwind-flowbite':
                self.assertNotIn('{{<', text)
                self.assertIn('Bootstrap', original['attribution'])
                self.assertIn('Twitter Inc.', original['attribution'])

    def test_historical_and_partial_scopes_are_not_promoted_to_complete_current_manuals(self):
        for source in self.sources:
            if source['id'] in {'excel-open-guide', 'unity-tutorial-open', 'tailwind-flowbite'}:
                self.assertIn('partielle', source['scopeDescription'])
            self.assertTrue(source['limitations'])
        pygame = next(row for row in self.sources if row['id'] == 'pygame-tutorial-open')
        self.assertIn('historique', pygame['version'])
        self.assertTrue(any('Python 2.7/3.4' in text for text in pygame['limitations']))
        self.assertFalse(any(page['sourceUrl'].endswith(('step000.txt', 'step024.txt')) for page in pygame['pages']))
        unity = next(row for row in self.sources if row['id'] == 'unity-tutorial-open')
        self.assertTrue(all(page['navigationStage'] != 'start' for page in unity['pages']))

    def test_unity_nd_original_bytes_and_every_prose_character_are_preserved_in_order(self):
        source = next(row for row in self.sources if row['id'] == 'unity-official-original-ncnd')
        data, original = self.full(source)
        self.assertEqual(len(data['unalteredOriginals']), len(source['pages']))
        self.assertTrue(data['rightsRestrictions']['nonCommercialOnly'])
        self.assertFalse(data['rightsRestrictions']['distributedAdaptationsAllowed'])
        self.assertFalse(data['rightsRestrictions']['distributedTranslationsAllowed'])
        self.assertFalse(data['rightsRestrictions']['codeBlocksRedistributed'])
        for page, preserved in zip(source['pages'], data['unalteredOriginals']):
            with self.subTest(page=page['title']):
                raw, evidence = self.transport.get(page['sourceUrl'])
                self.assertEqual(preserved['text'].encode('utf-8'), raw)
                self.assertEqual(hashlib.sha256(raw).hexdigest(), preserved['sha256'])
                self.assertEqual(preserved['sha256'], page['sha256'])
                body = re.sub(r'\A---\s*\n.*?\n---\s*\n', '', preserved['text'], count=1, flags=re.S)
                blocks = [block for section in original['sections']
                          if section['url'].split('#')[0] == page['url'] for block in section['blocks']]
                cursor = 0
                for block in blocks:
                    self.assertNotEqual(block['kind'], 'code')
                    position = body.find(block['text'], cursor)
                    self.assertGreaterEqual(position, cursor)
                    self.assertRegex(body[cursor:position], r'^[\s#]*$')
                    cursor = position + len(block['text'])
                self.assertRegex(body[cursor:], r'^[\s#]*$')
        self.assertEqual(len(data['excludedPages']), 3)


if __name__ == '__main__':
    unittest.main(verbosity=2)
