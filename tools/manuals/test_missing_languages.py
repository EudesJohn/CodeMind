"""Focused acquisition/parser checks; no network or shared assets are mutated."""
import hashlib
import io
import json
from pathlib import Path
import tarfile
from tempfile import TemporaryDirectory
import unittest
from unittest.mock import patch

import acquire_missing_languages as imports


class SourceParserTest(unittest.TestCase):
    def test_cpp_article_omits_repeated_menus_and_uses_real_mediawiki_anchors(self):
        original = '''<html><title>if statement - cppreference.com</title>
<div id="content"><h1 id="firstHeading">if statement</h1>
<div id="siteSub">From cppreference.com</div>
<div id="contentSub">Breadcrumb menu</div>
<div id="mw-content-text"><div class="t-navbar"><div><p>Repeated site menu</p></div></div>
<p>Conditionally executes another statement.</p>
<h3><span class="mw-headline" id="Syntax">Syntax</span></h3>
<p>Original syntax explanation.</p><pre>if (ready)\n    run();\n</pre>
<h3><span class="mw-headline" id="Notes">Notes</span></h3><p>Original note.</p>
</div><div class="printfooter">Retrieved from revision metadata</div></div></html>'''
        page = imports.cpp_page(original, 'https://en.cppreference.com/w/cpp/language/if')
        rows = imports.sections('cpp-reference', 'https://en.cppreference.com/w/cpp/language/if', page['blocks'])
        self.assertEqual([r['url'].split('#')[-1] for r in rows], ['firstHeading', 'Syntax', 'Notes'])
        self.assertNotIn('Repeated site menu', str(rows))
        self.assertNotIn('Breadcrumb menu', str(rows))
        self.assertIn('Conditionally executes another statement.', str(rows))
        self.assertIn('Original note.', str(rows))
        self.assertEqual(rows[1]['blocks'][-1]['text'], 'if (ready)\n    run();\n')

    def test_java_keeps_publisher_identity_explicit_anchors_and_original_code(self):
        source = '''---
id: first_app.getting_started
title: "Getting Started with Java"
slug: learn/getting-started
last_update: 2022-10-29
---

<a id="first-class">&nbsp;</a>
## Creating a First Java Class

Use a text editor to create your first class.

```java
public class Hello {
    public static void main(String[] args) {
        System.out.println("Hello, World!");
    }
}
```
'''
        info, blocks = imports.java_markdown(source)
        self.assertEqual(info['slug'], 'learn/getting-started')
        self.assertEqual(blocks[1]['anchor'], 'first-class')
        self.assertNotIn('slug:', str(blocks))
        code = next(b['text'] for b in blocks if b['kind'] == 'code')
        self.assertIn('    public static void main(String[] args) {\n', code)
        self.assertIn('System.out.println("Hello, World!");', code)
        self.assertEqual(blocks[2]['text'], 'Use a text editor to create your first class.')

    def test_java_refuses_unexpanded_templates_and_unterminated_examples(self):
        prefix = '---\nid: test.java\ntitle: Java\nslug: learn/java\n---\n'
        for body in ['{% include code.java %}', '{{ examples }}', '```java\nclass A {}']:
            with self.subTest(body=body), self.assertRaises(ValueError):
                imports.java_markdown(prefix + body)

    def test_java_unpublished_contribution_keeps_identity_without_inventing_a_slug(self):
        info, blocks = imports.java_markdown('---\nid: api.modernio\ntitle: "Common I/O Tasks in Modern Java"\n---\n\n## Introduction\n\nOriginal explanation.\n')
        self.assertEqual(info['id'], 'api.modernio')
        self.assertNotIn('slug', info)
        self.assertIn('Original explanation.', str(blocks))

    def test_rst_preserves_heading_hierarchy_labels_literal_commands_and_admonitions(self):
        original = '''################
Original Manual
################

.. _hello:

A Simple Example
================

Original explanation before the example.

.. code-block:: verilog
   :caption: hello.v

   module hello;
     initial begin
       $display("Hello, World");
       $finish;
     end
   endmodule

Compile and run::

   % iverilog -o hello hello.v
   % vvp hello

.. warning::

   Original warning retained.

Next paragraph retained.
'''
        blocks = imports.rst_blocks(original)
        headings = [b for b in blocks if b['kind'] == 'heading']
        self.assertEqual([b['text'] for b in headings], ['Original Manual', 'A Simple Example'])
        self.assertEqual([b['depth'] for b in headings], [1, 2])
        self.assertEqual(headings[1]['anchor'], 'hello')
        code = [b['text'] for b in blocks if b['kind'] == 'code']
        self.assertEqual(code[0], 'module hello;\n  initial begin\n    $display("Hello, World");\n    $finish;\n  end\nendmodule\n')
        self.assertEqual(code[1], '% iverilog -o hello hello.v\n% vvp hello\n')
        self.assertIn('Original warning retained.', str(blocks))
        self.assertIn('Next paragraph retained.', str(blocks))
        self.assertNotIn(':caption:', str(blocks))

    def test_rst_does_not_execute_or_discard_unknown_directives(self):
        source = 'Guide\n=====\n\n.. literalinclude:: original.v\n\n.. image:: diagram.png\n\nExplanation.\n'
        blocks = imports.rst_blocks(source)
        self.assertIn('.. literalinclude:: original.v', str(blocks))
        self.assertIn('.. image:: diagram.png', str(blocks))
        self.assertIn('Explanation.', str(blocks))


class AcquisitionSafetyTest(unittest.TestCase):
    def archive(self, names):
        stream = io.BytesIO()
        with tarfile.open(fileobj=stream, mode='w:xz') as archive:
            for name, raw, kind in names:
                info = tarfile.TarInfo(name)
                info.size = len(raw)
                if kind == 'symlink':
                    info.type = tarfile.SYMTYPE
                    info.linkname = '../../outside'
                archive.addfile(info, io.BytesIO(raw))
        return stream.getvalue()

    def test_cpp_archive_scope_and_unsafe_members(self):
        raw = self.archive([('reference/en/cpp.html', b'cpp', 'file'),
                            ('reference/en/cpp/language.html', b'language', 'file'),
                            ('reference/en/c/array.html', b'c', 'file')])
        self.assertEqual(imports.cpp_members(raw), {'cpp.html': b'cpp', 'cpp/language.html': b'language'})
        for name, kind in [('../outside.html', 'file'), ('/absolute.html', 'file'),
                           ('reference/en/cpp/alias.html', 'symlink'), ('reference\\outside.html', 'file')]:
            with self.subTest(name=name), self.assertRaises(ValueError):
                imports.cpp_members(self.archive([(name, b'', kind)]))

    def test_offline_cache_rejects_tampering_and_missing_sources_without_network(self):
        with TemporaryDirectory() as folder:
            root = Path(folder)
            probes = root / 'probes'
            probes.mkdir()
            url = 'https://example.org/original.txt'
            raw = b'Original text'
            sha = hashlib.sha256(raw).hexdigest()
            (probes / 'record.body').write_bytes(raw)
            (probes / 'record.json').write_text(json.dumps({'url': url, 'requestedUrl': url,
                    'sha256': sha, 'accessedAt': '2026-12-06T00:00:00Z'}), encoding='utf-8')
            downloads = imports.Downloads(root, offline=True)
            with patch.object(imports, 'fetch', side_effect=AssertionError('No network allowed')):
                self.assertEqual(downloads.get(url, sha)[0], raw)
                with self.assertRaises(ValueError):
                    downloads.get(url, '0' * 64)
                with self.assertRaises(ValueError):
                    downloads.get('https://example.org/missing.txt')
                key = hashlib.sha256(url.encode()).hexdigest()
                (root / 'downloads' / (key + '.body')).write_bytes(b'Changed')
                with self.assertRaises(ValueError):
                    downloads.get(url)

    def minimal(self):
        data = imports.metadata('java-learn', 'Original Java', 'https://example.org/java',
                                'UPL-1.0', 'https://example.org/license', 'Actual licence notice',
                                'Original author', 'v1', 'Explicit selection')
        imports.add_page(data, 'https://example.org/java/first',
                         [{'kind': 'heading', 'text': 'Original title', 'anchor': 'first', 'depth': 1},
                          {'kind': 'text', 'text': 'Original explanatory paragraph.'}],
                         b'original', {'accessedAt': '2026-12-06T00:00:00Z'})
        return data

    def test_publication_cannot_erase_a_better_existing_manual_or_publish_empty_content(self):
        with TemporaryDirectory() as folder:
            data = self.minimal()
            path = Path(folder) / 'java-learn.json'
            old = {**data, 'pages': 2}
            path.write_text(json.dumps(old), encoding='utf-8')
            before = path.read_bytes()
            with self.assertRaises(ValueError):
                imports.publish(data, folder, package=False)
            self.assertEqual(path.read_bytes(), before)
            empty = self.minimal()
            empty['sections'] = []
            with self.assertRaises(ValueError):
                imports.publish(empty, folder, package=False)
            with self.assertRaises(ValueError):
                imports.add_page(data, 'https://example.org/empty',
                                 [{'kind': 'heading', 'text': 'Reserved chapter'}], b'',
                                 {'accessedAt': '2026-12-06T00:00:00Z'})

    def test_pending_selection_is_reported_as_partial_and_ids_survive_a_rebuild(self):
        with TemporaryDirectory() as folder:
            data = self.minimal()
            data['pendingPages'] = ['https://example.org/java/advanced']
            first, sha = imports.publish(data, folder, package=False)
            self.assertEqual(first['coverage'], 'partial_snapshot')
            self.assertEqual(first['pages'], 1)
            again = self.minimal()
            again['pendingPages'] = list(data['pendingPages'])
            second, same_sha = imports.publish(again, folder, package=False)
            self.assertEqual(same_sha, sha)
            self.assertEqual(second['sections'][0]['id'], first['sections'][0]['id'])

    def test_failure_messages_do_not_serialize_connection_credentials(self):
        error = OSError('https://user:private@example.invalid')
        self.assertNotIn('private', imports.safe_error(error))


class CppHistoryTest(unittest.TestCase):
    def manual(self, pages=1):
        data = imports.metadata('cpp-reference', 'Original C++',
                                'https://en.cppreference.com/w/cpp',
                                'CC-BY-SA-3.0', imports.CC_LICENSE,
                                'Original verified licence text', 'Original authors',
                                '20250209', 'Explicit archive selection')
        data.update(archiveUrl=imports.CPP_ARCHIVE, archiveSha256=imports.CPP_SHA,
                    copyrightNotice='Original copyright', licenseBasis='Original licence basis',
                    licenseEvidence=[{'sha256': 'a' * 64, 'requestedUrl': imports.CPP_NOTICE}])
        for index in range(pages):
            imports.add_page(data, f'https://en.cppreference.com/w/cpp/page{index}',
                             [{'kind': 'heading', 'depth': 2, 'anchor': 'Example',
                               'text': f'Original title {index}'},
                              {'kind': 'text', 'text': f'Original explanation {index}.'},
                              {'kind': 'code', 'text': 'int main() {\n    return 0;\n}\n'}],
                             f'Original HTML {index}'.encode(),
                             {'accessedAt': '2026-12-06T00:00:00Z'}, path=f'cpp/page{index}.html')
        return data

    def test_cpp_extension_retains_exact_read_keys_and_is_idempotent(self):
        with TemporaryDirectory() as folder:
            first, _ = imports.publish(self.manual(), folder, package=False)
            old_id = first['sections'][0]['id']
            extended, _ = imports.publish(self.manual(2), folder, package=False)
            self.assertNotEqual(first['snapshot'], extended['snapshot'])
            self.assertEqual(extended['readingSnapshots'], {old_id: first['snapshot']})
            self.assertEqual(extended['sections'][0], first['sections'][0])
            again, same_sha = imports.publish(self.manual(2), folder, package=False)
            self.assertEqual(again, extended)
            self.assertEqual(same_sha, imports.digest((Path(folder) / 'cpp-reference.json').read_bytes()))

    def test_cpp_extension_preserves_the_earliest_read_revision_across_multiple_imports(self):
        with TemporaryDirectory() as folder:
            first, _ = imports.publish(self.manual(), folder, package=False)
            old_id = first['sections'][0]['id']
            first['readingSnapshots'] = {old_id: 'b' * 64}
            imports.write(Path(folder) / 'cpp-reference.json', first)
            second, _ = imports.publish(self.manual(2), folder, package=False)
            third, _ = imports.publish(self.manual(3), folder, package=False)
            self.assertEqual(third['readingSnapshots'][old_id], 'b' * 64)
            new_id = second['sections'][1]['id']
            self.assertEqual(third['readingSnapshots'][new_id], second['snapshot'])
            self.assertNotIn(third['sections'][2]['id'], third['readingSnapshots'])

    def test_cpp_refuses_changes_to_old_blocks_metadata_ids_and_attribution_before_writing(self):
        mutations = {
            'code whitespace': lambda d: d['sections'][0]['blocks'][-1].update(text='int main(){return 0;}\n'),
            'prose': lambda d: d['sections'][0]['blocks'][1].update(text='Rewritten explanation.'),
            'title': lambda d: d['sections'][0].update(title='Changed title'),
            'source URL': lambda d: d['sections'][0].update(url='https://en.cppreference.com/w/cpp/other'),
            'manual attribution': lambda d: d['sections'][0].update(manualId='another-manual'),
            'stage': lambda d: d['sections'][0].update(stage='Changed stage'),
            'old ID missing': lambda d: d['sections'][0].update(id='replacement-id'),
            'duplicate ID': lambda d: d['sections'][1].update(id=d['sections'][0]['id']),
            'licence text': lambda d: d.update(licenseText='Different licence'),
            'licence evidence': lambda d: d['licenseEvidence'][0].update(sha256='c' * 64),
            'publisher': lambda d: d.update(publisher='Different authors'),
            'page source bytes': lambda d: d['pageInventory'][0].update(sha256='d' * 64),
        }
        for label, mutate in mutations.items():
            with self.subTest(change=label), TemporaryDirectory() as folder:
                imports.publish(self.manual(), folder, package=False)
                path = Path(folder) / 'cpp-reference.json'
                before = path.read_bytes()
                changed = self.manual(2)
                mutate(changed)
                with self.assertRaises(ValueError):
                    imports.publish(changed, folder, package=False)
                self.assertEqual(path.read_bytes(), before)

    def packaged(self, folder):
        assets = Path(folder) / 'app/assets/manuals'
        assets.mkdir(parents=True)
        original, _ = imports.publish(self.manual(), assets, package=False)
        payload = {'schemaVersion': 1, 'manualId': 'cpp-reference',
                   'sections': [{'id': row['id'], 'blocks': row['blocks']}
                                for row in original['sections']]}
        raw = json.dumps(payload, ensure_ascii=False, separators=(',', ':')).encode()
        sha = imports.digest(raw)
        asset = f'assets/manuals/parts/cpp-reference-{sha[:20]}.json'
        part = Path(folder) / 'app' / asset
        part.parent.mkdir(parents=True)
        part.write_bytes(raw)
        rows = []
        for row in original['sections']:
            row = {key: value for key, value in row.items() if key != 'blocks'}
            row.update(part=asset, depth=2, searchExcerpt='Original explanation 0.')
            rows.append(row)
        original.update(schemaVersion=2, sections=rows,
                        parts=[{'asset': asset, 'sha256': sha, 'sections': len(rows)}])
        imports.write(assets / 'cpp-reference.json', original)
        return assets, original, part, raw

    def test_cpp_history_checks_distributed_blocks_and_preserves_existing_parts(self):
        with TemporaryDirectory() as folder:
            assets, original, part, raw = self.packaged(folder)
            updated, _ = imports.publish(self.manual(2), assets, package=False)
            old_id = original['sections'][0]['id']
            self.assertEqual(updated['readingSnapshots'][old_id], original['snapshot'])
            self.assertEqual(part.read_bytes(), raw)

    def test_cpp_cannot_inherit_reading_history_from_tampered_or_misdirected_parts(self):
        for defect in ('changed bytes', 'wrong part pointer', 'unsafe path'):
            with self.subTest(defect=defect), TemporaryDirectory() as folder:
                assets, original, part, raw = self.packaged(folder)
                if defect == 'changed bytes':
                    part.write_bytes(raw + b' ')
                elif defect == 'wrong part pointer':
                    original['sections'][0]['part'] = 'assets/manuals/parts/cpp-reference-missing.json'
                else:
                    original['parts'][0]['asset'] = 'assets/manuals/parts/../cpp-reference.json'
                imports.write(assets / 'cpp-reference.json', original)
                before = (assets / 'cpp-reference.json').read_bytes()
                with self.assertRaises(ValueError):
                    imports.publish(self.manual(2), assets, package=False)
                self.assertEqual((assets / 'cpp-reference.json').read_bytes(), before)

    def test_complete_cpp_cli_uses_its_own_manifest_without_writing_shared_records(self):
        with TemporaryDirectory() as folder:
            root = Path(folder)
            shared = root / 'shared-sources.json'
            shared.write_bytes(b'{"sources":[],"untouched":true}')
            published, _ = imports.publish(self.manual(2), root / 'assets', package=False)
            with (patch.object(imports, 'ANNEX', shared),
                  patch.object(imports, 'CPP_COMPLETION', root / 'cpp-evidence', create=True),
                  patch.object(imports, 'CACHE', root / 'shared-cache'),
                  patch.object(imports, 'Downloads') as downloads,
                  patch.dict(imports.BUILDERS, {'cpp-reference': lambda d, complete: self.manual(2)}),
                  patch.object(imports, 'publish', return_value=(published, 'e' * 64)),
                  patch('sys.argv', ['acquire_missing_languages.py', '--complete-cpp',
                                     '--only', 'cpp-reference', '--offline']),
                  patch('sys.stdout', new_callable=io.StringIO)):
                imports.main()
            result = json.loads((root / 'cpp-evidence/sources.json').read_bytes())
            self.assertEqual([row['id'] for row in result['sources']], ['cpp-reference'])
            self.assertEqual(shared.read_bytes(), b'{"sources":[],"untouched":true}')
            self.assertFalse((root / 'shared-cache/blocked-sources.json').exists())
            downloads.assert_called_once_with(offline=True)

    def test_cpp_verification_is_scoped_and_rejects_changed_distributed_metadata_or_history(self):
        with TemporaryDirectory() as folder:
            root = Path(folder)
            assets, packaged, _, _ = self.packaged(folder)
            full = {key: value for key, value in packaged.items() if key != 'parts'}
            full.update(schemaVersion=1, sections=self.manual()['sections'])
            compiled = root / 'evidence/manuals/compiled/cpp-reference.json'
            packaged['fullDocumentSha256'] = imports.write(compiled, full)
            manifest = root / 'cpp-only-sources.json'

            def save(value):
                sha = imports.write(assets / 'cpp-reference.json', value)
                imports.write(manifest, {'sources': [{'id': 'cpp-reference',
                                                      'assetSha256': sha, 'sectionCount': 1}]})

            with patch.object(imports, 'ROOT', root), patch.object(imports, 'ASSETS', assets):
                save(packaged)
                result = imports.verify_assets(['cpp-reference'], manifest)
                self.assertTrue(result['verified'])
                self.assertEqual([row['id'] for row in result['sources']], ['cpp-reference'])
                for defect in ('title', 'licence', 'historical revision'):
                    with self.subTest(defect=defect):
                        changed = json.loads(json.dumps(packaged))
                        if defect == 'title':
                            changed['sections'][0]['title'] = 'Rewritten title'
                        elif defect == 'licence':
                            changed['licenseText'] = 'Replaced attribution'
                        else:
                            changed['readingSnapshots'] = {changed['sections'][0]['id']: 'f' * 64}
                        save(changed)
                        with self.assertRaises(ValueError):
                            imports.verify_assets(['cpp-reference'], manifest)


if __name__ == '__main__':
    unittest.main()
