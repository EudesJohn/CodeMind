import io
import unittest
import zipfile
import json
from pathlib import Path
from tempfile import TemporaryDirectory
from unittest.mock import patch

from manual_content import canonical_page, extract_page, sections, validate_dependencies, read_archive, markdown_blocks
import build_manuals
import publish_manuals


class ManualContentTest(unittest.TestCase):
    def test_classic_manuals_without_a_main_element_are_readable(self):
        page = extract_page('<html><title>Lua</title><body><h1>Manuel Lua</h1><p>Une explication.</p><pre>print(2 + 3)</pre></body></html>', 'https://www.lua.org/manual/5.4/manual.html')
        self.assertEqual(page['blocks'][-1]['text'], 'print(2 + 3)')
        self.assertIn('Une explication.', str(page['blocks']))

    def test_a_beginner_reading_keeps_explanations_code_and_tables_in_source_order(self):
        page = extract_page('''<html><head><title>Premiers pas</title></head><body>
          <nav><a href="/unrelated">Navigation</a></nav><main>
          <h1 id="start">Premiers pas</h1><p>Exécuter une expression.</p>
          <h2 id="numbers">Nombres</h2><pre>prix = 3\nprint(prix * 2)\n</pre>
          <table><tr><th>Entrée</th><th>Sortie</th></tr><tr><td>3 * 2</td><td>6</td></tr></table>
          <h2 id="text">Texte</h2><p>Une chaîne conserve ses caractères.</p>
          </main><footer>Autre contenu</footer></body></html>''', 'https://example.org/manual/first.html')
        lessons = sections('example', 'https://example.org/manual/first.html', page['blocks'])
        self.assertEqual([row['title'] for row in lessons], ['Premiers pas', 'Nombres', 'Texte'])
        self.assertEqual(lessons[1]['blocks'][1]['text'], 'prix = 3\nprint(prix * 2)\n')
        self.assertEqual(lessons[1]['blocks'][2]['text'], 'Entrée | Sortie')
        self.assertIn('3 * 2 | 6', lessons[1]['blocks'][3]['text'])
        self.assertNotIn('Navigation', str(lessons))
        self.assertNotIn('Autre contenu', str(lessons))

    def test_nested_lists_never_drop_text_after_a_nested_element(self):
        page = extract_page('<html><title>Listes</title><main><h1>Listes</h1><ul><li>avant<ul><li>dedans</li></ul>après</li></ul><p>suite</p></main></html>', 'https://example.org/a')
        text = '\n'.join(block['text'] for block in page['blocks'])
        for word in ['avant', 'dedans', 'après', 'suite']:
            self.assertEqual(text.count(word), 1)

    def test_source_structure_determines_count_without_a_hundred_lesson_limit(self):
        blocks = [{'kind': 'heading', 'text': 'Début', 'anchor': 'start', 'depth': 1}]
        for index in range(137):
            blocks.extend([{'kind': 'heading', 'text': f'Sujet {index}', 'anchor': f'topic-{index}', 'depth': 2}, {'kind': 'text', 'text': 'Explication originale.'}])
        result = sections('manual', 'https://example.org/book', blocks)
        self.assertEqual(len(result), 138)
        self.assertEqual(result[-1]['title'], 'Sujet 136')
        revised = sections('manual', 'https://example.org/book', blocks)
        self.assertEqual(result[-1]['id'], revised[-1]['id'])
        self.assertNotIn('def ', str(result))

    def test_only_https_pages_inside_the_declared_manual_are_followed(self):
        base = 'https://example.org/v1/guide/index.html'
        scope = ['https://example.org/v1/']
        self.assertEqual(canonical_page('../reference/types.html#int', base, scope), 'https://example.org/v1/reference/types.html')
        for url in ['../../v2/index.html', 'https://other.org/v1/a', 'javascript:alert(1)', 'https://user:pass@example.org/v1/a', '/v1/%2e%2e/private', '/v1/a?token=secret', '//127.0.0.1/a', '/v1/manual.pdf']:
            self.assertIsNone(canonical_page(url, base, scope), url)
        self.assertIsNone(canonical_page('/v1/guide.html-other', base, ['https://example.org/v1/guide.html']))

    def test_navigation_outside_the_article_does_not_change_the_curriculum(self):
        page = extract_page('<html><title>Guide</title><a href="/advanced">Advanced menu</a><main><h1>Guide</h1><a href="/first">First lesson</a></main></html>', 'https://example.org/guide')
        self.assertEqual(page['links'], [{'title': 'First lesson', 'url': 'https://example.org/first'}])
        self.assertEqual(page['navigationLinks'][0]['title'], 'Advanced menu')

    def test_next_page_links_are_preserved_separately_from_cross_references(self):
        page = extract_page('<html><head><title>Guide</title><link rel="next" href="variables.html"></head><main><h1>Premiers pas</h1><a href="advanced.html">Pour plus tard</a></main></html>', 'https://example.org/intro.html')
        self.assertEqual(page['nextPages'], ['https://example.org/variables.html'])

    def test_original_markdown_keeps_fenced_code_and_excludes_editorial_comments(self):
        blocks = markdown_blocks('# The Basics\n\nOriginal paragraph.\n<!-- private editorial note -->\n\n```swift\nlet prix = 3\nprint(prix * 2)\n```\n\n## Values\n\nAnother paragraph.')
        self.assertEqual(blocks[2]['kind'], 'code')
        self.assertEqual(blocks[2]['text'], 'let prix = 3\nprint(prix * 2)\n')
        self.assertNotIn('editorial', str(blocks))
        self.assertEqual(blocks[3]['depth'], 2)
        with self.assertRaises(ValueError):
            markdown_blocks('```python\nprint(1)')

    def test_unknown_prerequisites_and_cycles_are_rejected(self):
        validate_dependencies({'python': [], 'numpy': ['python'], 'pandas': ['numpy']})
        with self.assertRaises(ValueError):
            validate_dependencies({'python': ['missing']})
        with self.assertRaises(ValueError):
            validate_dependencies({'python': ['numpy'], 'numpy': ['python']})

    def test_archive_inventory_retains_all_pages_and_refuses_traversal(self):
        stream = io.BytesIO()
        with zipfile.ZipFile(stream, 'w') as archive:
            archive.writestr('book/index.html', '<html><title>Index</title><main><h1>Index</h1></main></html>')
            archive.writestr('book/advanced.html', '<html><title>Avancé</title><main><h1>Avancé</h1><p>Texte</p></main></html>')
        pages = read_archive(stream.getvalue())
        self.assertEqual(set(pages), {'index.html', 'advanced.html'})
        bad = io.BytesIO()
        with zipfile.ZipFile(bad, 'w') as archive:
            archive.writestr('../outside.html', 'bad')
        with self.assertRaises(ValueError):
            read_archive(bad.getvalue())


class AcquisitionTest(unittest.TestCase):
    def acquire(self, url):
        name = url.rsplit('/', 1)[-1]
        links = {'a.html': ['b.html', 'c.html'], 'b.html': ['b1.html']}.get(name, [])
        return {'status': 'accessed', 'url': url, 'requestedUrl': url,
                'sha256': 'a' * 64, 'accessedAt': '2026-12-06T00:00:00Z',
                'blocks': [{'kind': 'heading', 'text': name, 'anchor': name, 'depth': 1},
                           {'kind': 'text', 'text': 'Permission is hereby granted' if name == 'LICENSE' else 'Original explanation'}],
                'links': [{'title': child, 'url': 'https://example.org/' + child} for child in links]}

    def test_parallel_discovery_keeps_toc_branches_in_order_and_records_a_budget_as_a_gap(self):
        with TemporaryDirectory() as folder, patch.object(build_manuals, 'ASSETS', Path(folder)), patch.object(build_manuals, 'acquire', self.acquire):
            options = dict(source_id='guide', title='Guide', starts=['https://example.org/a.html'],
                           scopes=['https://example.org/'], license_url='https://example.org/LICENSE',
                           marker='Permission is hereby granted', license_name='MIT')
            partial, _ = build_manuals.crawl_manual(**options, maximum=3)
            self.assertEqual(partial['pages'], 3)
            self.assertEqual(partial['pendingPages'], ['https://example.org/b1.html'])
            complete, _ = build_manuals.crawl_manual(**options)
            self.assertEqual([row['title'] for row in complete['sections']], ['a.html', 'b.html', 'b1.html', 'c.html'])
            self.assertEqual(len(complete['pageInventory']), 4)
            self.assertFalse(complete['failedPages'] or complete['pendingPages'])
            self.assertEqual(json.loads((Path(folder) / 'guide.json').read_text(encoding='utf-8'))['pages'], 4)

    def test_an_empty_import_cannot_overwrite_a_readable_manual(self):
        with TemporaryDirectory() as folder, patch.object(build_manuals, 'ASSETS', Path(folder)):
            destination = Path(folder) / 'guide.json'
            destination.write_text('previous approved copy', encoding='utf-8')
            def acquire(url):
                result = self.acquire(url)
                if not url.endswith('LICENSE'):
                    result.update(status='unavailable', blocks=[], error='Unavailable')
                return result
            with patch.object(build_manuals, 'acquire', acquire):
                result = build_manuals.crawl_manual('guide', 'Guide', ['https://example.org/a.html'], ['https://example.org/'], 'https://example.org/LICENSE', 'Permission is hereby granted')
            self.assertIsNone(result)
            self.assertEqual(destination.read_text(encoding='utf-8'), 'previous approved copy')

    def test_publisher_next_sequence_precedes_inline_links_to_advanced_material(self):
        def acquire(url):
            result = self.acquire(url)
            name = url.rsplit('/', 1)[-1]
            result['nextPages'] = {'a.html': ['https://example.org/b.html'], 'b.html': ['https://example.org/b1.html']}.get(name, [])
            if name == 'a.html':
                result['links'].reverse()
            return result
        with TemporaryDirectory() as folder, patch.object(build_manuals, 'ASSETS', Path(folder)), patch.object(build_manuals, 'acquire', acquire):
            data, _ = build_manuals.crawl_manual('guide', 'Guide', ['https://example.org/a.html'], ['https://example.org/'], 'https://example.org/LICENSE', 'Permission is hereby granted')
            self.assertEqual([row['title'] for row in data['sections']], ['a.html', 'b.html', 'b1.html', 'c.html'])

    def test_lazy_packaging_keeps_every_original_block_and_the_stable_reading_keys(self):
        with TemporaryDirectory() as folder:
            root = Path(folder)
            assets = root / 'app/assets/manuals'
            assets.mkdir(parents=True)
            path = assets / 'guide.json'
            original = {'schemaVersion': 1, 'id': 'guide', 'snapshot': 'b' * 64,
                        'sections': [{'id': 'section-' + str(index), 'url': 'https://example.org/' + str(index), 'title': str(index), 'stage': 'Guide',
                                      'blocks': [{'kind': 'heading', 'text': str(index), 'depth': 2}, {'kind': 'text', 'text': 'Original explanation ' * 70}, {'kind': 'code', 'text': 'prix = 3\nprint(prix * 2)\n'}]} for index in range(270)]}
            path.write_text(json.dumps(original), encoding='utf-8')
            with patch.object(publish_manuals, 'ASSETS', assets), patch.object(publish_manuals, 'CACHE', root / 'cache'):
                packaged, digest = publish_manuals.package_manual(path)
                self.assertGreater(len(packaged['parts']), 2)
                self.assertEqual(packaged['snapshot'], original['snapshot'])
                recovered = []
                for part in packaged['parts']:
                    payload = json.loads((root / 'app' / part['asset']).read_text(encoding='utf-8'))
                    recovered.extend(payload['sections'])
                self.assertEqual(recovered, [{'id': row['id'], 'blocks': row['blocks']} for row in original['sections']])
                self.assertTrue(all('blocks' not in row and row['part'] for row in packaged['sections']))
                self.assertEqual(publish_manuals.package_manual(path)[1], digest)


if __name__ == '__main__':
    unittest.main()
