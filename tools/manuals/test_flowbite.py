"""Focused parser, original-content and distributed-integrity checks for Flowbite."""
from __future__ import annotations

import copy
import hashlib
import json
from pathlib import Path
import re
from tempfile import TemporaryDirectory
import unittest
from unittest.mock import patch

import acquire_flowbite as acquisition
from curriculum_paths import navigation_groups


def source_config():
    config = json.loads(acquisition.CONFIG.read_text(encoding='utf-8'))
    return acquisition.validate_config(config)


class FlowbiteParserTest(unittest.TestCase):
    def test_hugo_code_preserves_html_and_all_comment_types_exactly(self):
        payload = '\n<!-- Main modal -->\n<div data-modal-target="demo">\n  <script>\n  // keep JS\n  const html = "<p><!-- nested string --></p>";\n  </script>\n  <style>/* keep CSS */</style>\n</div>\n'
        blocks, detail = acquisition.flowbite_blocks(
            '---\ntitle: Original title\n---\n\n## Modal\n\nExplanation.\n\n'
            '{{< example class="flex" >}}\n' + payload + '{{< /example >}}\n')
        code = next(b for b in blocks if b['kind'] == 'code')
        self.assertEqual(code['text'], payload)
        self.assertEqual(code['language'], 'html')
        self.assertEqual(code['sourceShortcode'], 'example')
        self.assertEqual(detail['codeBlocks'], 1)
        self.assertEqual(blocks[0]['text'], 'Original title')

    def test_inline_templates_stay_literal_in_code_and_prose(self):
        original = '<link href="flowbite@{{< current_version >}}/dist/flowbite.min.css">\n'
        blocks, detail = acquisition.flowbite_blocks(
            'See {{< ref "components/modal" >}}.\n\n'
            '{{< code lang="html" >}}\n' + original + '{{< /code >}}\n'
            '{{< requires_react >}}\n')
        self.assertEqual(blocks[1]['text'], original)
        self.assertEqual(detail['literalShortcodes'], {'current_version': 1, 'ref': 1, 'requires_react': 1})
        self.assertIn('{{< requires_react >}}', blocks[-1]['text'])

    def test_long_markdown_fence_does_not_strip_comments_or_end_on_shorter_fence(self):
        payload = '<!-- required comment -->\n```\n# literal code heading\n<code>&amp;</code>\n'
        blocks, _ = acquisition.flowbite_blocks('## Original\n\n````html\n' + payload + '````\n')
        self.assertEqual(len(blocks), 2)
        self.assertEqual(blocks[1]['text'], payload)

    def test_prose_html_and_comments_remain_original_text(self):
        prose = 'A `<button>` and <a href="https://example.org/">original link</a>.\n<!-- original comment -->\n'
        blocks, _ = acquisition.flowbite_blocks(prose)
        self.assertEqual(blocks[0]['text'], prose)

    def test_unclosed_or_mismatched_code_and_frontmatter_are_rejected(self):
        examples = ['---\ntitle: missing end\n', '{{< code lang="html" >}}\n<p>code</p>\n',
                    '{{< /example >}}\n', '{{< example >}}\n<p>code</p>\n{{% /example %}}\n',
                    '{{< example >}}\n{{< code >}}\nx\n{{< /example >}}\n', '```js\n// unfinished\n']
        for original in examples:
            with self.subTest(original=original), self.assertRaises(ValueError):
                acquisition.flowbite_blocks(original)


class FlowbiteBoundaryTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        acquisition.EVIDENCE.mkdir(parents=True, exist_ok=True)

    def test_manifest_has_only_the_new_id_and_explicit_navigation(self):
        source = source_config()
        self.assertEqual(source['documentId'], 'flowbite-tailwind')
        self.assertEqual(source['courseIds'], ['tailwindcss'])
        self.assertEqual(len(source['pages']), 6)
        for change in ('id', 'revision', 'navigationStage', 'licenses'):
            config = {'schemaVersion': 1, 'sources': [copy.deepcopy(source)]}
            if change == 'navigationStage':
                config['sources'][0]['pages'][0][change] = 'unknown'
            elif change == 'licenses':
                config['sources'][0]['licenses'] = []
            else:
                config['sources'][0][change] = 'tailwind-manual'
            with self.subTest(change=change), self.assertRaises(ValueError):
                acquisition.validate_config(config)

    def test_tampered_cache_fails_without_network_or_research_fallback(self):
        source = source_config()
        url = acquisition.BASE + source['pages'][0]['path']
        with TemporaryDirectory(dir=acquisition.EVIDENCE, prefix='test-') as folder:
            root = Path(folder)
            key = acquisition.digest(url.encode())
            (root / (key + '.body')).write_bytes(b'altered original')
            (root / (key + '.json')).write_text(json.dumps({'requestedUrl': url, 'httpStatus': 200,
                'sha256': source['pages'][0]['sha256'], 'bytes': source['pages'][0]['bytes']}))
            downloads = acquisition.Downloads(source, offline=True, folder=root)
            with patch.object(acquisition, 'fetch', side_effect=AssertionError('network used')):
                with self.assertRaisesRegex(ValueError, 'integrity'):
                    downloads.get(url)

    def test_unreviewed_urls_are_refused_before_access(self):
        downloads = acquisition.Downloads(source_config(), offline=True)
        for url in ['http://flowbite.com/docs/', 'https://user:secret@flowbite.com/docs/',
                    acquisition.BASE + 'content/pro.md', 'https://example.org/']:
            with self.subTest(url=url), self.assertRaisesRegex(ValueError, 'reviewed HTTPS'):
                downloads.get(url)

    def test_licence_failure_and_unowned_asset_do_not_overwrite_existing_content(self):
        source = source_config()
        class MissingLicense:
            def text(self, url):
                return 'Code licence alone is insufficient.', {}
        with self.assertRaisesRegex(ValueError, 'licence'):
            acquisition.build_manual(source, MissingLicense())
        with TemporaryDirectory(dir=acquisition.EVIDENCE, prefix='test-') as folder:
            root = Path(folder)
            destination = root / 'flowbite-tailwind.json'
            sentinel = b'{"id":"flowbite-tailwind","importer":"another publisher"}'
            destination.write_bytes(sentinel)
            data = {'id': 'flowbite-tailwind', 'importer': acquisition.IMPORTER,
                    'pages': 6, 'licenseText': 'confirmed', 'sections': []}
            with self.assertRaisesRegex(ValueError, 'another publisher'):
                acquisition.publish(data, assets=root, evidence=root / 'evidence')
            self.assertEqual(destination.read_bytes(), sentinel)


class DeliveredFlowbiteTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.source = source_config()
        cls.downloads = acquisition.Downloads(cls.source, offline=True)
        cls.data = json.loads((acquisition.ASSETS / 'flowbite-tailwind.json').read_bytes())
        cls.full = json.loads((acquisition.EVIDENCE / 'compiled/flowbite-tailwind.json').read_bytes())

    def test_every_hugo_payload_is_preserved_independently_of_the_parser(self):
        total, comments = 0, 0
        pattern = re.compile(r'^\{\{< (code|example)\b[^\n]*>\}\}\r?\n(.*?)^\{\{< /\1 >\}\}[ \t]*(?:\r?\n|$)', re.S | re.M)
        for page in self.source['pages']:
            raw, receipt = self.downloads.get(acquisition.BASE + page['path'])
            expected = [m[2] for m in pattern.finditer(raw.decode('utf-8'))]
            actual = [b['text'] for row in self.full['sections'] if row['sourcePath'] == page['path']
                      for b in row['blocks'] if b['kind'] == 'code']
            with self.subTest(path=page['path']):
                self.assertTrue(expected)
                self.assertEqual(actual, expected)
                self.assertEqual(receipt['httpStatus'], 200)
                self.assertEqual(hashlib.sha256(raw).hexdigest(), page['sha256'])
            total += len(actual)
            comments += sum(value.count('<!--') for value in actual)
        self.assertEqual(total, 85)
        self.assertEqual(comments, 86)

    def test_every_nonempty_body_line_is_accounted_for_and_literal_slices_match(self):
        for page, inventory in zip(self.source['pages'], self.full['pageInventory']):
            raw, _ = self.downloads.get(acquisition.BASE + page['path'])
            lines = raw.decode('utf-8').splitlines(keepends=True)
            covered = set(range(1, len(inventory['frontmatter'].splitlines()) + 1))
            for row in self.full['sections']:
                if row['sourcePath'] != page['path']:
                    continue
                for block in row['blocks']:
                    if block.get('sourceOrigin') == 'frontmatter.title':
                        continue
                    first, last = block['sourceStartLine'], block['sourceEndLine']
                    original = ''.join(lines[first - 1:last])
                    self.assertEqual(acquisition.digest(original.encode()), block['sourceSliceSha256'])
                    if block['kind'] in {'code', 'text'}:
                        self.assertEqual(block['text'], original)
                    else:
                        self.assertEqual(block['text'], re.sub(r'^#{1,6}\s+', '', original).strip())
                    covered.update(range(first, last + 1))
                    if 'sourceWrapperStartLine' in block:
                        covered.add(block['sourceWrapperStartLine'])
                        covered.add(block['sourceWrapperEndLine'])
            self.assertFalse([(n, line) for n, line in enumerate(lines, 1)
                              if line.strip() and n not in covered], page['path'])

    def test_original_licences_versions_and_navigation_survive_packaging(self):
        self.assertEqual(self.data['schemaVersion'], 2)
        self.assertEqual(self.data['sourceRevision'], acquisition.REVISION)
        self.assertEqual(self.data['pages'], 6)
        self.assertFalse(self.data['failedPages'] or self.data['pendingPages'])
        for record in self.data['licenseEvidence']:
            original, _ = self.downloads.text(record['requestedUrl'])
            self.assertEqual(record['text'], original)
        for marker in ['Attribution 3.0 Unported', 'Copyright (c) Themesberg (Bergside Inc.)',
                       'Permission is hereby granted', 'Bootstrap authors', 'Twitter Inc.']:
            self.assertIn(marker, self.data['licenseText'])
        groups = navigation_groups(self.data)
        expected = {r['id'] for r in self.data['sections']}
        self.assertEqual({key for ids in groups.values() for key in ids}, expected)
        for row in self.data['sections']:
            self.assertIn(row['id'], groups[row['navigationStage']])
        body = '\n'.join(b['text'] for r in self.full['sections'] for b in r['blocks'])
        for marker in ['npm install flowbite', '@custom-variant dark', 'data-modal-toggle',
                       '<!-- Modal footer -->', '{{< current_version >}}', 'localStorage.getItem']:
            self.assertIn(marker, body)

    def test_packaged_parts_match_original_and_detect_corruption(self):
        result = acquisition.verify_assets(self.source)
        self.assertTrue(result['allOriginalBlocksPreserved'])
        self.assertEqual(result['codeBlocks'], 85)
        with TemporaryDirectory(dir=acquisition.EVIDENCE, prefix='test-') as folder:
            root = Path(folder)
            assets = root / 'app/assets/manuals'
            evidence = root / 'evidence'
            data, _ = acquisition.publish(self.full, assets=assets, evidence=evidence)
            downloads = acquisition.Downloads(self.source, offline=True, folder=evidence / 'downloads',
                                               research=acquisition.EVIDENCE / 'downloads')
            for page in self.source['pages']:
                downloads.get(acquisition.BASE + page['path'])
            for record in [*self.source['licenses'], self.source['packageEvidence']]:
                downloads.get(record['url'])
            part = assets.parent.parent / data['parts'][0]['asset']
            part.write_bytes(part.read_bytes() + b' ')
            with self.assertRaisesRegex(ValueError, 'part integrity'):
                acquisition.verify_assets(self.source, assets=assets, evidence=evidence)


if __name__ == '__main__':
    unittest.main(verbosity=2)
