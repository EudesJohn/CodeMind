"""Parse, source-fidelity and delivered-byte checks for the OpenStax selections.

Run from the repository root: python -m unittest discover -s tools/manuals -p test_sciences.py -v
No network, Flutter, package install, build or shared-index mutation is needed.
"""
from __future__ import annotations

import copy
import hashlib
import json
from pathlib import Path
from tempfile import TemporaryDirectory
from types import SimpleNamespace
import unittest
from unittest.mock import patch
import xml.etree.ElementTree as ET

import acquire_sciences as acquisition
import publish_manuals


def document(body, *, abstract='', glossary=''):
    return ('<document xmlns="http://cnx.rice.edu/cnxml" '
            'xmlns:md="http://cnx.rice.edu/mdml" xmlns:m="http://www.w3.org/1998/Math/MathML">'
            '<title>Source title</title><metadata><md:content-id>m1</md:content-id>'
            '<md:abstract>' + abstract + '</md:abstract></metadata><content>' + body + '</content>'
            + glossary + '</document>')


def parse(body, **kwargs):
    return acquisition.parse_module(document(body, **kwargs), acquisition.BASES[0] + 'modules/m1/index.cnxml', 'm1')


def visible(parsed):
    return '\n'.join(block['text'] for block in parsed['blocks'])


def canonical_xml(node, *, root=True):
    return (node.tag, tuple(sorted(node.attrib.items())), node.text or '',
            tuple(canonical_xml(child, root=False) for child in node), '' if root else node.tail or '')


class CNXMLParseTests(unittest.TestCase):
    def test_prose_objectives_nested_emphasis_and_glossary_are_kept_once_in_order(self):
        result = parse('<para id="p">Before <emphasis effect="bold">important</emphasis> after.</para>'
                       '<section id="s"><title>Details</title><para>Last body paragraph.</para></section>',
                       abstract='<para>Learning objectives.</para><list><item>Do this.</item></list>',
                       glossary='<glossary><definition id="d"><term>Term</term><meaning><para>Definition text.</para></meaning></definition></glossary>')
        text = visible(result)
        expected = ['Source title', 'Learning objectives.', 'Do this.', 'Before important after.',
                    'Details', 'Last body paragraph.', 'Term', 'Definition text.']
        cursor = 0
        for fragment in expected:
            position = text.find(fragment, cursor)
            self.assertGreaterEqual(position, cursor, fragment)
            self.assertEqual(text.count(fragment), 1)
            cursor = position + len(fragment)
        self.assertEqual(result['fidelity']['proseFragmentsChecked'], 10)

    def test_examples_exercises_problems_and_supplied_solutions_stay_in_source_order(self):
        result = parse('<example id="e"><title>Worked example</title><para>Original example.</para>'
                       '<exercise id="x"><problem><para>What is the value?</para></problem>'
                       '<solution><para>The value is 42.</para></solution></exercise></example>'
                       '<exercise id="y"><problem><para>Unanswered question.</para></problem></exercise>')
        text = visible(result)
        fragments = ['[Example e]', 'Worked example', 'Original example.', '[Exercise x]',
                     '[Problem]', 'What is the value?', '[Solution]', 'The value is 42.',
                     '[Exercise y]', 'Unanswered question.']
        positions = [text.index(fragment) for fragment in fragments]
        self.assertEqual(positions, sorted(positions))
        self.assertEqual(result['fidelity']['cnxmlElementCounts']['exercise'], 2)
        self.assertEqual(result['fidelity']['cnxmlElementCounts']['solution'], 1)

    def test_figures_are_marked_missing_with_alternative_text_caption_and_credit(self):
        result = parse('<figure id="fig"><media alt="Original diagram description.">'
                       '<image src="../../media/diagram.svg" mime-type="image/svg+xml"/>'
                       '</media><caption>Original caption. (credit: A. Author/Flickr)</caption></figure>')
        text = visible(result)
        self.assertIn('Media unavailable offline:', text)
        self.assertIn('Original diagram description.', text)
        self.assertIn('Original caption. (credit: A. Author/Flickr)', text)
        self.assertEqual(len(result['media']), 1)
        self.assertFalse(result['media'][0]['embedded'])
        self.assertEqual(result['media'][0]['url'], acquisition.BASES[0] + 'media/diagram.svg')
        self.assertEqual(result['media'][0]['figureId'], 'fig')

    def test_external_simulation_retains_its_url_and_explicit_offline_absence(self):
        result = parse('<media alt="Original simulation description.">'
                       '<iframe src="https://openstax.org/l/21addvectors" width="660" height="371.4"/>'
                       '</media>')
        self.assertIn('[Media unavailable offline: https://openstax.org/l/21addvectors]', visible(result))
        self.assertEqual(result['media'][0]['kind'], 'iframe')
        self.assertFalse(result['media'][0]['embedded'])
        self.assertFalse(result['fidelity']['cnxmlUnknownTags'])

    def test_tables_keep_cell_order_and_merged_cell_annotations(self):
        result = parse('<table id="t"><title>Source table</title><tgroup cols="2">'
                       '<colspec colname="c1"/><colspec colname="c2"/><tbody>'
                       '<row><entry>First</entry><entry>Second</entry></row>'
                       '<row><entry namest="c1" nameend="c2" morerows="1">Spanning cell</entry></row>'
                       '</tbody></tgroup></table>')
        self.assertIn('First | Second', visible(result))
        self.assertIn('[cell span: namest=c1, nameend=c2, morerows=1] Spanning cell', visible(result))

    def test_lists_keep_alphabetic_roman_start_values_and_nested_order(self):
        result = parse('<list list-type="enumerated" number-style="lower-alpha" mark-prefix="(" mark-suffix=")">'
                       '<item>First task.</item><item>Second task.</item></list>'
                       '<list list-type="enumerated" start-value="3"><item>Third task.</item></list>'
                       '<list list-type="enumerated" number-style="lower-roman"><item>Roman task.</item></list>')
        text = visible(result)
        for fragment in ['(a) First task.', '(b) Second task.', '3. Third task.', 'i. Roman task.']:
            self.assertIn(fragment, text)

    def test_preformatted_lines_keep_indentation_and_footnotes_are_not_dropped(self):
        code = 'first line\n    indented line\nlast line\n'
        result = parse('<preformat>' + code + '</preformat>'
                       '<para>Claim.<footnote id="n"><para>Source footnote text.</para></footnote>After.</para>')
        self.assertEqual(next(block['text'] for block in result['blocks'] if block['kind'] == 'code'), code)
        self.assertIn('Source footnote text.', visible(result))
        self.assertIn('After.', visible(result))

    def test_inline_superscripts_subscripts_and_empty_cross_references_are_explicit(self):
        result = parse('<para>CO<sub>2</sub>, m<sup>2</sup>. See '
                       '<link document="m2" target-id="fig-2"/> or '
                       '<link url="https://example.org/">external source</link>.</para>')
        text = visible(result)
        self.assertIn('CO_(2), m^(2).', text)
        self.assertIn(acquisition.BASES[0] + 'modules/m2/index.cnxml#fig-2', text)
        self.assertIn('external source (https://example.org/)', text)

    def test_unrecognized_cnxml_keeps_its_prose_and_is_reported(self):
        result = parse('<new-structure id="n">Do not drop <emphasis>this</emphasis> tail.</new-structure>')
        self.assertIn('Do not drop this tail.', visible(result))
        self.assertEqual(result['fidelity']['cnxmlUnknownTags'], ['new-structure'])

    def test_malformed_xml_and_external_entities_fail_closed(self):
        for xml in ['<document>', '<!DOCTYPE document [<!ENTITY x SYSTEM "file:///secret">]>' + document('<para>&x;</para>')]:
            with self.subTest(xml=xml[:30]), self.assertRaises(ValueError):
                acquisition.parse_module(xml, acquisition.BASES[0] + 'modules/m1/index.cnxml', 'm1')


class MathMLTests(unittest.TestCase):
    def linear(self, content):
        return acquisition.mathml_text(ET.fromstring('<math xmlns="http://www.w3.org/1998/Math/MathML">' + content + '</math>'))

    def test_powers_subscripts_and_fractions_cannot_collapse_into_different_numbers(self):
        self.assertEqual(self.linear('<msup><mi>x</mi><mn>2</mn></msup>'), '(x)^(2)')
        self.assertEqual(self.linear('<msub><mi>a</mi><mi>i</mi></msub>'), '(a)_(i)')
        self.assertEqual(self.linear('<msubsup><mi>x</mi><mn>1</mn><mn>2</mn></msubsup>'), '(x)_(1)^(2)')
        self.assertEqual(self.linear('<mfrac><mrow><mi>a</mi><mo>+</mo><mi>b</mi></mrow><mi>c</mi></mfrac>'), '(a + b)/(c)')

    def test_roots_accents_integral_bounds_and_matrices_are_structured(self):
        self.assertEqual(self.linear('<msqrt><mi>x</mi></msqrt>'), 'sqrt(x)')
        self.assertEqual(self.linear('<mroot><mi>x</mi><mn>3</mn></mroot>'), 'root[3](x)')
        self.assertEqual(self.linear('<mover accent="true"><mi>v</mi><mo>→</mo></mover>'), 'over(v; →)')
        self.assertEqual(self.linear('<munderover><mo>∫</mo><mn>0</mn><mi>t</mi></munderover>'), 'underOver(∫; 0; t)')
        self.assertEqual(self.linear('<mtable><mtr><mtd><mn>1</mn></mtd><mtd><mn>2</mn></mtd></mtr>'
                                    '<mtr><mtd><mn>3</mn></mtd><mtd><mn>4</mn></mtd></mtr></mtable>'), '[1 | 2 ; 3 | 4]')

    def test_fences_empty_separators_and_invisible_multiplication_keep_meaning(self):
        self.assertEqual(self.linear('<mfenced open="[" close="]" separators=";"><mi>a</mi><mi>b</mi></mfenced>'), '[a; b]')
        self.assertEqual(self.linear('<mfenced separators=""><mi>a</mi><mi>b</mi></mfenced>'), '(a b)')
        self.assertEqual(self.linear('<mi>a</mi><mo>⁢</mo><mi>b</mi>'), 'a · b')

    def test_full_mathml_tree_attributes_and_order_are_retained_without_parent_tail(self):
        result = parse('<para>Before <m:math display="inline"><m:mfrac linethickness="0">'
                       '<m:mi>a</m:mi><m:mi>b</m:mi></m:mfrac></m:math> &amp; after.</para>')
        expression = next(math for block in result['blocks'] for math in block.get('mathml', []))
        retained = ET.fromstring(expression['xml'])
        self.assertIsNone(retained.tail)
        self.assertEqual(retained.attrib, {'display': 'inline'})
        self.assertEqual(retained[0].attrib, {'linethickness': '0'})
        self.assertEqual(expression['linear'], 'stack(a; b)')
        self.assertIn('Before stack(a; b) & after.', visible(result))
        self.assertEqual(hashlib.sha256(expression['xml'].encode()).hexdigest(), expression['sha256'])

    def test_bold_vectors_and_other_explicit_math_variants_are_not_lost(self):
        self.assertEqual(self.linear('<mstyle mathvariant="bold"><mi>v</mi></mstyle>'), 'bold(v)')
        self.assertEqual(self.linear('<mi mathvariant="bold-italic">F</mi>'), 'boldItalic(F)')
        self.assertEqual(self.linear('<mi mathvariant="normal">e</mi>'), 'upright(e)')
        self.assertEqual(self.linear('<mi mathvariant="script">L</mi>'), 'script(L)')

    def test_unknown_mathml_is_named_and_preserved_instead_of_silently_flattened(self):
        result = parse('<para><m:math><m:mstack><m:mn>123</m:mn></m:mstack></m:math></para>')
        self.assertIn('MathML[mstack](123)', visible(result))
        self.assertEqual(result['fidelity']['mathFallbackTags'], ['mstack'])
        self.assertIn('mstack', next(math['xml'] for block in result['blocks'] for math in block.get('mathml', [])))


class ScopeAndTransportTests(unittest.TestCase):
    def test_only_historical_revisions_and_existing_course_source_ids_are_accepted(self):
        config = json.loads(acquisition.CONFIG.read_text(encoding='utf-8'))
        acquisition.validate_config(config)
        changed = copy.deepcopy(config)
        changed['sources'][0]['revision'] = 'main'
        with self.assertRaisesRegex(ValueError, 'Unreviewed'):
            acquisition.validate_config(changed)

    def test_collection_order_is_depth_first_xml_order_never_id_sort_order(self):
        xml = ('<collection xmlns="http://cnx.rice.edu/collxml" xmlns:md="http://cnx.rice.edu/mdml">'
               '<metadata><md:title>Book</md:title><md:license url="http://creativecommons.org/licenses/by/4.0/">'
               'Creative Commons Attribution License</md:license></metadata><content>'
               '<module document="m9"/><subcollection><md:title>Chapter</md:title><content>'
               '<module document="m3"/><module document="m1"/></content></subcollection>'
               '<module document="m2"/></content></collection>')
        result = acquisition.parse_collection(xml, 'Book')
        self.assertEqual([row['moduleId'] for row in result['modules']], ['m9', 'm3', 'm1', 'm2'])
        self.assertEqual(result['modules'][1]['collectionPath'], ['Chapter'])
        with self.assertRaisesRegex(ValueError, 'duplicate'):
            acquisition.parse_collection(xml.replace('document="m2"', 'document="m3"'))
        with self.assertRaisesRegex(ValueError, 'CC BY'):
            acquisition.parse_collection(xml.replace('/by/4.0/', '/by-nc-sa/4.0/'))

    def test_current_web_main_branches_credentials_and_unreviewed_hosts_are_rejected(self):
        for url in ['https://openstax.org/books/chemistry-2e/pages/preface',
                    'https://raw.githubusercontent.com/openstax/osbooks-chemistry-bundle/main/LICENSE',
                    acquisition.BASES[0] + '../LICENSE',
                    acquisition.BASES[0] + 'LICENSE?x=1',
                    acquisition.BASES[0].replace('https://', 'https://user:secret@') + 'LICENSE',
                    acquisition.BASES[0] + 'LICENSE\nAuthorization:secret']:
            with self.subTest(url=url), self.assertRaises(ValueError):
                acquisition.checked_url(url)

    def test_excel_selection_preserves_collection_order_and_explicitly_excludes_sheets(self):
        source = next(row for row in json.loads(acquisition.CONFIG.read_text(encoding='utf-8'))['sources']
                      if row['id'] == 'excel-openstax')
        raw, _ = acquisition.CachedTransport(offline=True).text(acquisition.source_base(source) + source['collection'])
        collection = acquisition.parse_collection(raw, source['collectionTitle'])
        selected, excluded = acquisition.selected_modules(source, collection)
        self.assertEqual(len(collection['modules']), 105)
        self.assertEqual(len(selected), 23)
        self.assertEqual([row['moduleId'] for row in selected], source['selectedModules'])
        self.assertEqual(selected[0]['moduleId'], 'm00105')
        self.assertEqual(len(excluded), 82)
        for identifier in ['m00006', 'm00007', 'm00008', 'm00009']:
            self.assertTrue(any(row['moduleId'] == identifier and 'Google Sheets' in row['reason'] for row in excluded))
            self.assertNotIn(identifier, {row['moduleId'] for row in selected})
        reversed_source = {**source, 'selectedModules': list(reversed(source['selectedModules']))}
        with self.assertRaisesRegex(ValueError, 'original collection order'):
            acquisition.selected_modules(reversed_source, collection)

    def test_corrupted_cached_original_cannot_fall_back_to_network(self):
        with TemporaryDirectory(dir=acquisition.EVIDENCE) as folder:
            url = acquisition.BASES[0] + 'LICENSE'
            key = hashlib.sha256(url.encode()).hexdigest()
            root = Path(folder)
            (root / (key + '.body')).write_bytes(b'changed original')
            acquisition.save(root / (key + '.json'), {'requestedUrl': url, 'sha256': '0' * 64, 'route': 'configured_proxy'})
            with patch.object(acquisition, 'fetch', side_effect=AssertionError('Network used')):
                with self.assertRaisesRegex(ValueError, 'integrity'):
                    acquisition.CachedTransport(offline=True, folder=root).get(url)

    def test_fetch_always_requires_proxy_and_retains_received_bytes(self):
        with TemporaryDirectory(dir=acquisition.EVIDENCE) as folder:
            url = acquisition.BASES[0] + 'test-fixture.txt'
            raw = b'original\r\nbytes\n'
            response = SimpleNamespace(url=url, body=raw, sha256=hashlib.sha256(raw).hexdigest(),
                                       accessed_at='2026-12-06T00:00:00+00:00', content_type='text/plain',
                                       charset='utf-8', route='configured_proxy', headers={}, redirects=[])
            with patch.object(acquisition, 'fetch', return_value=response) as fetch:
                body, metadata = acquisition.CachedTransport(folder=folder).get(url)
            self.assertEqual(body, raw)
            self.assertEqual(metadata['route'], 'configured_proxy')
            fetch.assert_called_once_with(url, {'raw.githubusercontent.com'}, require_proxy=True, limit=16 * 1024 * 1024)
            self.assertEqual(acquisition.CachedTransport(offline=True, folder=folder).get(url)[0], raw)

    def test_licence_failure_cannot_overwrite_a_preexisting_manual(self):
        source = json.loads(acquisition.CONFIG.read_text(encoding='utf-8'))['sources'][0]

        class Transport:
            def text(self, url):
                return 'Software licence only; no documentary grant.', {}

        with TemporaryDirectory(dir=acquisition.EVIDENCE) as folder:
            target = Path(folder) / (source['id'] + '.json')
            target.write_text('keep previous asset', encoding='utf-8')
            with patch.object(acquisition, 'ASSETS', Path(folder)):
                with self.assertRaisesRegex(ValueError, 'licence not confirmed'):
                    acquisition.acquire_manual(source, Transport())
            self.assertEqual(target.read_text(encoding='utf-8'), 'keep previous asset')

    def test_missing_module_is_reported_as_partial_with_its_remaining_source_page(self):
        source = copy.deepcopy(json.loads(acquisition.CONFIG.read_text(encoding='utf-8'))['sources'][0])
        source['expectedModules'] = 2
        collection = ('<collection xmlns="http://cnx.rice.edu/collxml" xmlns:md="http://cnx.rice.edu/mdml">'
                      '<metadata><md:title>Chemistry 2e</md:title><md:license url="http://creativecommons.org/licenses/by/4.0/">'
                      'Creative Commons Attribution License</md:license></metadata><content>'
                      '<module document="m1"/><module document="m2"/></content></collection>')

        class Transport:
            def text(self, url):
                if url.endswith('/LICENSE'):
                    text = ('Attribution 4.0 International\nCreative Commons Attribution 4.0 International Public License\n'
                            'irrevocable\nAttribution.')
                elif url.endswith('/README.md'):
                    text = 'These books are available under the [Creative Commons Attribution License](./LICENSE)'
                elif '/collections/' in url:
                    text = collection
                elif '/m1/' in url:
                    text = document('<para>Original first page.</para>')
                else:
                    raise ValueError('HTTP 404')
                return text, {'requestedUrl': url, 'url': url, 'accessedAt': '2026-12-06T00:00:00+00:00',
                              'sha256': hashlib.sha256(text.encode()).hexdigest(), 'route': 'configured_proxy'}

        captured = {}

        def package(data):
            captured.update(data)
            return {**data, 'parts': []}, '0' * 64

        with TemporaryDirectory(dir=acquisition.EVIDENCE) as folder:
            with patch.object(acquisition, 'EVIDENCE', Path(folder)), \
                    patch.object(acquisition, 'package_science', side_effect=package), patch('builtins.print'):
                summary = acquisition.acquire_manual(source, Transport())
        self.assertEqual(summary['coverage'], 'partial_snapshot')
        self.assertEqual(summary['pages'], 1)
        self.assertEqual(summary['failedPages'], 1)
        self.assertFalse(captured['fidelity']['textScopeComplete'])
        self.assertEqual(captured['failedPages'][0]['moduleId'], 'm2')
        self.assertEqual(captured['failedPages'][0]['sourceUrl'], acquisition.BASES[0] + 'modules/m2/index.cnxml')

    def test_packager_matches_publisher_section_payloads_and_keeps_navigation_stage(self):
        rows = [{'id': 'section-' + str(i), 'title': 'Title ' + str(i), 'url': 'https://example.org/#' + str(i),
                 'manualId': 'chemistry-book', 'stage': 'Original chapter', 'navigationStage': 'foundations',
                 'blocks': [{'kind': 'heading', 'text': 'Title ' + str(i), 'depth': 2},
                            {'kind': 'text', 'text': 'Original prose ' * 200, 'mathml': []}]}
                for i in range(140)]
        data = {'schemaVersion': 1, 'id': 'chemistry-book', 'sections': rows}
        with TemporaryDirectory(dir=acquisition.EVIDENCE) as folder:
            root = Path(folder)
            own_assets = root / 'ours/app/assets/manuals'
            reference_assets = root / 'reference/app/assets/manuals'
            with patch.object(acquisition, 'ROOT', root / 'ours'), patch.object(acquisition, 'ASSETS', own_assets), \
                    patch.object(acquisition, 'EVIDENCE', root / 'ours/evidence'):
                packaged, _ = acquisition.package_science(copy.deepcopy(data))
            path = reference_assets / 'chemistry-book.json'
            acquisition.save(path, data)
            with patch.object(publish_manuals, 'ASSETS', reference_assets), \
                    patch.object(publish_manuals, 'CACHE', root / 'reference/evidence'):
                reference, _ = publish_manuals.package_manual(path)
            self.assertEqual(packaged['sections'], reference['sections'])
            self.assertEqual(packaged['parts'], reference['parts'])
            self.assertEqual(packaged['fullDocumentSha256'], reference['fullDocumentSha256'])
            self.assertGreater(len(packaged['parts']), 1)
            self.assertTrue(all(row['navigationStage'] == 'foundations' for row in packaged['sections']))


class DeliveredBookTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.sources = json.loads(acquisition.CONFIG.read_text(encoding='utf-8'))['sources']
        cls.transport = acquisition.CachedTransport(offline=True)

    def load(self, source):
        identifier = source['id']
        path = acquisition.ASSETS / (identifier + '.json')
        data = json.loads(path.read_text(encoding='utf-8'))
        compiled_raw = (acquisition.EVIDENCE / 'compiled' / (identifier + '.json')).read_bytes()
        self.assertEqual(hashlib.sha256(compiled_raw).hexdigest(), data['fullDocumentSha256'])
        compiled = json.loads(compiled_raw)
        sections = []
        for part in data['parts']:
            raw = (acquisition.ROOT / 'app' / part['asset']).read_bytes()
            self.assertEqual(hashlib.sha256(raw).hexdigest(), part['sha256'])
            payload = json.loads(raw)
            self.assertEqual(payload['schemaVersion'], 1)
            self.assertEqual(payload['manualId'], identifier)
            self.assertEqual(len(payload['sections']), part['sections'])
            sections.extend(payload['sections'])
        self.assertEqual(sections, [{'id': row['id'], 'blocks': row['blocks']} for row in compiled['sections']])
        self.assertEqual([row['id'] for row in data['sections']], [row['id'] for row in sections])
        self.assertEqual(len({row['id'] for row in sections}), len(sections))
        return data, compiled

    def test_complete_declared_text_scopes_preserve_original_module_order_and_licences(self):
        integration = json.loads((acquisition.EVIDENCE / 'integration.json').read_text(encoding='utf-8'))
        proposals = {row['id']: row for row in integration['sources']}
        for source in self.sources:
            with self.subTest(book=source['id']):
                data, compiled = self.load(source)
                raw_collection, evidence = self.transport.text(acquisition.source_base(source) + source['collection'])
                root = ET.fromstring(raw_collection)
                all_modules = [node.get('document') for node in root.findall('.//col:module', acquisition.NS)]
                expected = source.get('selectedModules', all_modules)
                self.assertEqual([identifier for identifier in all_modules if identifier in set(expected)], expected)
                self.assertEqual(data['pages'], source['expectedModules'])
                self.assertEqual([row['moduleId'] for row in data['pageInventory']], expected)
                self.assertEqual(list(dict.fromkeys(row['moduleId'] for row in compiled['sections'])), expected)
                self.assertEqual(data['collectionEvidence']['sha256'], evidence['sha256'])
                self.assertEqual([row['moduleId'] for row in data.get('excludedPages', [])],
                                 [identifier for identifier in all_modules if identifier not in set(expected)])
                self.assertFalse(data['failedPages'])
                self.assertFalse(data['pendingPages'])
                self.assertTrue(data['fidelity']['textScopeComplete'])
                self.assertFalse(data['fidelity']['mediaComplete'])
                self.assertEqual(data['sourceRevision'], source['revision'])
                for record in data['licenseEvidence']:
                    raw, metadata = self.transport.text(record['requestedUrl'])
                    self.assertEqual(raw, record['text'])
                    self.assertEqual(metadata['route'], 'configured_proxy')
                self.assertIn('Creative Commons Attribution 4.0 International Public License', data['licenseText'])
                self.assertTrue(data['attribution'] and data['limitations'] and data['modifications'])
                self.assertEqual(proposals[source['id']]['assetSha256'], hashlib.sha256(
                    (acquisition.ASSETS / (source['id'] + '.json')).read_bytes()).hexdigest())
                for row in compiled['sections']:
                    self.assertEqual(row['navigationStage'], 'start' if row['moduleId'] == expected[0] else 'foundations')

    def test_every_delivered_prose_fragment_and_mathml_tree_matches_originals_in_order(self):
        for source in self.sources:
            data, compiled = self.load(source)
            grouped = {}
            for row in compiled['sections']:
                grouped.setdefault(row['moduleId'], []).extend(row['blocks'])
            total_math, total_fragments = 0, 0
            for page in data['pageInventory']:
                with self.subTest(book=source['id'], module=page['moduleId']):
                    raw, metadata = self.transport.get(page['sourceUrl'])
                    self.assertEqual(hashlib.sha256(raw).hexdigest(), page['sha256'])
                    self.assertEqual(metadata['route'], 'configured_proxy')
                    root = ET.fromstring(raw)
                    body_roots = [node for node in [root.find('c:title', acquisition.NS),
                                                   root.find('c:metadata/md:abstract', acquisition.NS)] if node is not None]
                    body_roots += [child for child in root if child.tag not in {
                        '{' + acquisition.NS['c'] + '}title', '{' + acquisition.NS['c'] + '}metadata'}]
                    blocks = grouped[page['moduleId']]
                    text = ' '.join('\n'.join(block['text'] for block in blocks).split())
                    cursor = 0

                    def check(node):
                        nonlocal cursor, total_fragments
                        if node.tag.startswith('{' + acquisition.NS['m'] + '}'):
                            return
                        if node.text and node.text.strip():
                            fragment = ' '.join(node.text.split())
                            position = text.find(fragment, cursor)
                            self.assertGreaterEqual(position, cursor, fragment[:100])
                            cursor = position + len(fragment)
                            total_fragments += 1
                        for child in node:
                            check(child)
                            if child.tail and child.tail.strip():
                                fragment = ' '.join(child.tail.split())
                                position = text.find(fragment, cursor)
                                self.assertGreaterEqual(position, cursor, fragment[:100])
                                cursor = position + len(fragment)
                                total_fragments += 1

                    for body_root in body_roots:
                        check(body_root)
                    expected_math = [canonical_xml(node) for part in body_roots
                                     for node in part.iter('{' + acquisition.NS['m'] + '}math')]
                    actual_math = [math for block in blocks for math in block.get('mathml', [])]
                    self.assertEqual([canonical_xml(ET.fromstring(math['xml'])) for math in actual_math], expected_math)
                    for math in actual_math:
                        self.assertTrue(math['linear'].strip())
                        self.assertEqual(hashlib.sha256(math['xml'].encode()).hexdigest(), math['sha256'])
                        self.assertTrue(any(' '.join(math['linear'].split()) in ' '.join(block['text'].split())
                                            for block in blocks if math in block.get('mathml', [])))
                    total_math += len(actual_math)
            self.assertEqual(total_math, data['fidelity']['mathExpressions'])
            self.assertEqual(total_fragments, data['fidelity']['proseFragmentsChecked'])

    def test_real_examples_exercises_author_credits_and_media_limits_are_delivered(self):
        author_markers = {'chemistry-book': ['Paul Flowers', 'Klaus Theopold', 'Richard Langley', 'Robinson'],
                          'physics-book': ['Samuel', 'Ling', 'Jeff Sanny', 'William Moebs'],
                          'excel-openstax': ['Tammie Bolling', 'Angela Mitchell', 'Tanya Scott', 'Nyrobi Wheeler']}
        for source in self.sources:
            with self.subTest(book=source['id']):
                data, compiled = self.load(source)
                text = '\n'.join(block['text'] for row in compiled['sections'] for block in row['blocks'])
                for marker in author_markers[source['id']]:
                    self.assertIn(marker, text)
                self.assertGreater(data['fidelity']['cnxmlElementCounts'].get('exercise', 0), 100)
                if source['id'] == 'excel-openstax':
                    self.assertEqual(data['fidelity']['cnxmlElementCounts'].get('solution', 0), 0)
                    for marker in ['PivotTables', 'COUNT', 'AVERAGE', 'Used with permission from Microsoft',
                                   'Practice Exercises', 'Financial Functions']:
                        self.assertTrue(marker in text, marker)
                    self.assertIn('not a Microsoft manual', data['attribution'])
                else:
                    self.assertGreater(data['fidelity']['cnxmlElementCounts'].get('example', 0), 50)
                    self.assertGreater(data['fidelity']['cnxmlElementCounts'].get('solution', 0), 100)
                    self.assertIn('[Solution', text)
                self.assertTrue('[Problem' in text)
                self.assertIn('credit', text.lower())
                self.assertIn('Media unavailable offline:', text)
                normalized_text = ' '.join(text.split())
                media_inventory = json.loads((acquisition.EVIDENCE / (source['id'] + '-media.json')).read_text(encoding='utf-8'))['media']
                self.assertEqual(len(media_inventory), data['fidelity']['unbundledMediaReferences'])
                self.assertTrue(all(not row['embedded'] and row['rights'] for row in media_inventory))
                for row in media_inventory:
                    if row['alt']:
                        self.assertIn(' '.join(row['alt'].split()), normalized_text)


if __name__ == '__main__':
    unittest.main(verbosity=2)
