"""Targeted acquisition and delivered-asset checks for the tools agent only."""
from __future__ import annotations

import copy
import hashlib
import json
from pathlib import Path
from tempfile import TemporaryDirectory
import unittest
from unittest.mock import patch

import acquire_missing_tools as acquisition
from manual_content import markdown_blocks


class OriginalExtractionTest(unittest.TestCase):
    def test_mdx_wrappers_never_remove_prose_or_code(self):
        source = '''---
title: Example
---
<Grid
    container
    direction="row">
Original introduction with `Dictionary<T>` and <https://example.org/>.
<Grid item>
Another original paragraph.
</Grid>
</Grid>

```lua
local s = "<Grid> must stay inside code"
print(s)
```
'''
        result = acquisition.clean_markdown(source)
        self.assertIn('Original introduction with `Dictionary<T>` and https://example.org/.', result)
        self.assertIn('Another original paragraph.', result)
        self.assertNotIn('direction=', result)
        blocks = markdown_blocks(result)
        self.assertEqual(blocks[-1]['text'], 'local s = "<Grid> must stay inside code"\nprint(s)\n')

    def test_microsoft_inline_triple_backticks_are_code_not_an_unclosed_fence(self):
        result = markdown_blocks(acquisition.clean_markdown(
            '# Install\n\nOriginal explanation.\n\n'
            '```PBIDesktopSetup_x64.exe -quiet LANGUAGE=de-DE ACCEPT_EULA=1```\n\n'
            'Continue with the original next step.'))
        self.assertEqual(result[2]['kind'], 'code')
        self.assertEqual(result[2]['text'], 'PBIDesktopSetup_x64.exe -quiet LANGUAGE=de-DE ACCEPT_EULA=1\n')
        self.assertEqual(result[-1]['text'], 'Continue with the original next step.')

    def test_asciidoc_preserves_original_code_comments_and_prose(self):
        result = acquisition.asciidoc_blocks('''---
title: setup()
---
// editorial comment
= setup()

[#overview]
--
[float]
=== Description
The `setup()` function is called when a sketch starts.
--

[source,arduino]
----
void setup() {
  // This is a source code comment, not editorial prose.
  Serial.begin(9600);
}
----
''')
        self.assertEqual([row['text'] for row in result if row['kind'] == 'heading'], ['setup()', 'Description'])
        self.assertEqual(result[-1]['text'], 'void setup() {\n  // This is a source code comment, not editorial prose.\n  Serial.begin(9600);\n}\n')
        self.assertNotIn('editorial comment', str(result))
        self.assertIn('The `setup()` function is called when a sketch starts.', str(result))

    def test_inclusions_resolve_original_text_and_refuse_another_repository(self):
        class Transport:
            def text(self, url):
                return 'Original included explanation.', {'url': url, 'sha256': 'a' * 64}
        scope = 'https://raw.githubusercontent.com/owner/repo/revision/'
        source = {'includeScope': scope}
        expanded, inventory = acquisition.expand_includes(
            'Before.\n[!INCLUDE [explanation](../includes/detail.md)]\nAfter.',
            scope + 'chapters/start.md', source, Transport())
        self.assertEqual(expanded, 'Before.\nOriginal included explanation.\nAfter.')
        self.assertEqual(inventory[0]['url'], scope + 'includes/detail.md')
        with self.assertRaisesRegex(ValueError, 'reviewed repository'):
            acquisition.expand_includes('[!INCLUDE [bad](https://example.org/x.md)]',
                                       scope + 'chapter.md', source, Transport())


class AcquisitionBoundariesTest(unittest.TestCase):
    def test_manifest_only_assigns_our_ids_and_approved_content_has_licences(self):
        config = json.loads(acquisition.CONFIG.read_text(encoding='utf-8'))
        acquisition.validate_config(config)
        self.assertEqual({row['id'] for row in config['sources']}, acquisition.OWN_IDS)
        for source in config['sources']:
            self.assertTrue(source['courseIds'])
            self.assertEqual(source['documentId'], source['id'])
            if source['status'] == 'approved':
                self.assertEqual(source['asset'], 'assets/manuals/' + source['id'] + '.json')
            else:
                self.assertNotIn('asset', source)
        bad = copy.deepcopy(config)
        bad['sources'][0]['id'] = 'another-agent-manual'
        with self.assertRaisesRegex(ValueError, 'unassigned'):
            acquisition.validate_config(bad)

    def test_corrupted_cache_is_rejected_without_network_fallback(self):
        with TemporaryDirectory() as folder:
            url = 'https://docs.docker.com/example'
            key = hashlib.sha256(url.encode()).hexdigest()
            root = Path(folder)
            (root / (key + '.body')).write_bytes(b'changed original')
            (root / (key + '.json')).write_text(json.dumps({'requestedUrl': url, 'sha256': '0' * 64}))
            with patch.object(acquisition, 'fetch', side_effect=AssertionError('network used')):
                with self.assertRaisesRegex(ValueError, 'integrity'):
                    acquisition.CachedTransport(offline=True, folder=root).get(url)

    def test_credentials_and_unreviewed_hosts_are_rejected_before_network(self):
        transport = acquisition.CachedTransport(offline=True)
        for url in ['https://user:secret@docs.docker.com/a', 'http://docs.docker.com/a',
                    'https://example.org/a', 'https://docs.docker.com/a\nAuthorization:secret']:
            with self.subTest(url=url), self.assertRaises(ValueError):
                transport.get(url)

    def test_missing_documentation_licence_cannot_overwrite_an_asset(self):
        source = next(row for row in json.loads(acquisition.CONFIG.read_text(encoding='utf-8'))['sources']
                      if row['id'] == 'docker-start')
        class Transport:
            def text(self, url):
                return 'Software licence alone is insufficient.', {}
        with TemporaryDirectory() as folder, patch.object(acquisition, 'ASSETS', Path(folder)):
            target = Path(folder) / 'docker-start.json'
            target.write_text('previous usable asset')
            with self.assertRaisesRegex(ValueError, 'licence not confirmed'):
                acquisition.acquire_manual(source, Transport())
            self.assertEqual(target.read_text(), 'previous usable asset')

    def test_repository_reference_scope_is_fixed_and_rejects_truncated_inventories(self):
        source = next(row for row in json.loads(acquisition.CONFIG.read_text(encoding='utf-8'))['sources']
                      if row['id'] == 'arduino-manual')
        class Transport:
            def text(self, url):
                return json.dumps({'truncated': True, 'tree': []}), {}
        with self.assertRaisesRegex(ValueError, 'truncated'):
            acquisition.pages_for(source, Transport())


class DeliveredOriginalsTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.config = json.loads(acquisition.CONFIG.read_text(encoding='utf-8'))
        cls.sources = {row['id']: row for row in cls.config['sources']}
        cls.transport = acquisition.CachedTransport(offline=True)

    def load(self, source_id):
        metadata_path = acquisition.ASSETS / (source_id + '.json')
        data = json.loads(metadata_path.read_text(encoding='utf-8'))
        blocks, parts = {}, []
        for part in data['parts']:
            raw = (acquisition.ROOT / 'app' / part['asset']).read_bytes()
            self.assertEqual(hashlib.sha256(raw).hexdigest(), part['sha256'])
            payload = json.loads(raw)
            self.assertEqual(payload['manualId'], source_id)
            self.assertEqual(len(payload['sections']), part['sections'])
            for row in payload['sections']:
                self.assertNotIn(row['id'], blocks)
                blocks[row['id']] = row['blocks']
                parts.append(row)
        self.assertEqual(len(blocks), len(data['sections']))
        self.assertEqual(set(blocks), {row['id'] for row in data['sections']})
        original_path = acquisition.ROOT / 'evidence/manuals/compiled' / metadata_path.name
        original_raw = original_path.read_bytes()
        original = json.loads(original_raw)
        self.assertEqual(hashlib.sha256(original_raw).hexdigest(), data['fullDocumentSha256'])
        self.assertEqual(parts, [{'id': row['id'], 'blocks': row['blocks']} for row in original['sections']])
        return data, '\n\n'.join(block['text'] for row in data['sections'] for block in blocks[row['id']])

    def test_every_delivered_page_has_original_bytes_and_every_part_preserves_all_blocks(self):
        for source_id, source in self.sources.items():
            if source['status'] != 'approved':
                self.assertFalse((acquisition.ASSETS / (source_id + '.json')).exists())
                continue
            with self.subTest(manual=source_id):
                data, text = self.load(source_id)
                self.assertEqual(data['schemaVersion'], 2)
                self.assertFalse(data['failedPages'])
                self.assertFalse(data['pendingPages'])
                expected = acquisition.pages_for(source, self.transport)
                self.assertEqual(data['pages'], len(expected))
                self.assertEqual(len(data['pageInventory']), len(expected))
                self.assertEqual([row['url'] for row in data['pageInventory']], [row['url'] for row in expected])
                self.assertGreater(len(text), 1000)
                self.assertTrue(data['licenseText'] and data['attribution'] and data['limitations'])
                for page in data['pageInventory']:
                    raw, evidence = self.transport.get(page['sourceUrl'])
                    self.assertEqual(hashlib.sha256(raw).hexdigest(), page['sha256'])
                    self.assertEqual(evidence['route'], 'configured_proxy')
                    self.assertFalse(page.get('unresolvedPublishingDirectives'), page['url'])
                    for included in page.get('includedSources', []):
                        include_raw, _ = self.transport.get(included['requestedUrl'])
                        self.assertEqual(hashlib.sha256(include_raw).hexdigest(), included['sha256'])
                for license_record in data['licenseEvidence']:
                    original_license, _ = self.transport.text(license_record['requestedUrl'])
                    self.assertEqual(original_license, license_record['text'])

    def test_beginner_guides_contain_real_original_explanations_and_examples(self):
        markers = {
            'docker-start': ['COPY . .', 'docker compose', 'bind mount'],
            'aspnet-start': ['Add a database context', 'TodoItem', 'dotnet'],
            'powerbi-start': ['This tour shows you how Power BI Desktop works', 'Power Query Editor'],
            'arduino-start': ['void setup()', 'digitalWrite', 'Blink'],
            'arduino-manual': ['Serial.begin(9600);', 'The `setup()` function is called when a sketch starts.'],
            'roblox-tutorial': ['StoryManager', 'variables', 'local '],
            'plc-manual': ['Structured Text', 'Ladder', 'IEC-61131-3'],
        }
        for source_id, snippets in markers.items():
            with self.subTest(manual=source_id):
                _, text = self.load(source_id)
                for snippet in snippets:
                    self.assertIn(snippet, text)

    def test_historical_snapshots_and_alternative_plc_are_identified(self):
        for source_id in ['powerbi-start', 'powerbi-manual', 'docker-start', 'arduino-manual']:
            data, _ = self.load(source_id)
            self.assertTrue(data['sourceRevision'])
            self.assertTrue(any('histor' in value.lower() for value in [data['version'], *data['limitations']]))
        data, _ = self.load('plc-manual')
        self.assertIn('Arduino PLC IDE', data['title'])
        self.assertIn('OpenPLC', data['scopeDescription'])
        self.assertTrue(data['unconfirmedAlternative']['reason'])


if __name__ == '__main__':
    unittest.main(verbosity=2)
