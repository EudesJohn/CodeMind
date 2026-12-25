"""Import the reviewed 2024 OpenStax CNXML books without editing shared indexes.

Only chemistry-book, physics-book, excel-openstax, their parts, and the sciences evidence folder
are writable. All originals are fetched through documentary.network with TLS
verification and require_proxy=True. No current OpenStax page is imported.
"""
from __future__ import annotations

import argparse
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
import copy
import hashlib
import json
from pathlib import Path
import re
import sys
from urllib.error import HTTPError
from urllib.parse import urljoin, urlsplit
import xml.etree.ElementTree as ET

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'documentary'))
from network import fetch
from manual_content import sections

ROOT = Path(__file__).resolve().parents[2]
CONFIG = Path(__file__).with_name('sciences_sources.json')
EVIDENCE = ROOT / 'evidence/parallel-0.10/sciences'
ASSETS = ROOT / 'app/assets/manuals'
OWN_IDS = frozenset({'chemistry-book', 'physics-book', 'excel-openstax'})
REVISIONS = {
    'openstax/osbooks-chemistry-bundle': '9928441ef0badc3ff024c6a1fe2842c0048ea858',
    'openstax/osbooks-university-physics-bundle': '9364cbc32511afea3d4695e70a88687ffc1a3696',
    'openstax/osbooks-workplace-software-skills': '0e37690f4d4f38e1aea6dd133bdb5b13aa1b09bb',
}
BASES = tuple('https://raw.githubusercontent.com/' + repo + '/' + revision + '/'
              for repo, revision in REVISIONS.items())
LEGAL_TEXT = 'https://creativecommons.org/licenses/by/4.0/legalcode.txt'
EXCEL_BASE = BASES[2]
NS = {'c': 'http://cnx.rice.edu/cnxml', 'col': 'http://cnx.rice.edu/collxml',
      'md': 'http://cnx.rice.edu/mdml', 'm': 'http://www.w3.org/1998/Math/MathML'}


def digest(raw):
    return hashlib.sha256(raw).hexdigest()


def save(path, value):
    raw = json.dumps(value, ensure_ascii=False, separators=(',', ':')).encode('utf-8')
    path.parent.mkdir(parents=True, exist_ok=True)
    temporary = path.with_suffix(path.suffix + '.tmp')
    temporary.write_bytes(raw)
    temporary.replace(path)
    return digest(raw)


def checked_url(url):
    if url == LEGAL_TEXT:
        return
    parsed = urlsplit(url)
    if (parsed.scheme != 'https' or parsed.hostname != 'raw.githubusercontent.com'
            or parsed.username or parsed.password or parsed.port not in {None, 443}
            or parsed.query or parsed.fragment or not url.startswith(BASES)
            or '\\' in url or any(ord(char) < 33 or ord(char) == 127 for char in url)
            or '%' in parsed.path or '..' in parsed.path.split('/')):
        raise ValueError('Source must belong to a reviewed immutable HTTPS snapshot')


class CachedTransport:
    def __init__(self, *, offline=False, folder=None):
        self.offline = offline
        self.folder = Path(folder) if folder is not None else EVIDENCE / 'originals'

    def get(self, url):
        checked_url(url)
        key = digest(url.encode('utf-8'))
        body_path = self.folder / (key + '.body')
        metadata_path = self.folder / (key + '.json')
        if body_path.exists() or metadata_path.exists():
            if not body_path.exists() or not metadata_path.exists():
                raise ValueError('Incomplete original cache entry')
            body = body_path.read_bytes()
            metadata = json.loads(metadata_path.read_text(encoding='utf-8'))
            if (metadata.get('requestedUrl') != url or digest(body) != metadata.get('sha256')
                    or metadata.get('route') != 'configured_proxy'):
                raise ValueError('Original cache integrity failure')
            checked_url(metadata['url'])
            return body, metadata
        # Reuse the researcher's verified originals read-only. Copy only the
        # workplace snapshot and its canonical legal text into our own cache.
        research = ROOT / 'evidence/parallel-0.10/research-complements'
        receipt_path = research / (key + '.json')
        research_body = research / (key + '.body')
        if (url.startswith(EXCEL_BASE) or url == LEGAL_TEXT) and receipt_path.exists() and research_body.exists():
            receipt_raw = receipt_path.read_bytes()
            receipt = json.loads(receipt_raw)
            raw = research_body.read_bytes()
            if (receipt.get('requestedUrl') != url or receipt.get('httpStatus') != 200
                    or receipt.get('transport') != 'configured_proxy' or not receipt.get('requireProxy')
                    or not receipt.get('tlsVerification') or digest(raw) != receipt.get('sha256')
                    or len(raw) != receipt.get('bytes') or receipt.get('bodyFile') != key + '.body'):
                raise ValueError('Research original integrity or transport evidence failure')
            checked_url(receipt['url'])
            metadata = {key: receipt[key] for key in ('requestedUrl', 'url', 'sha256', 'accessedAt',
                                                      'contentType', 'headers', 'redirects', 'bytes')}
            metadata.update(charset='utf-8', route='configured_proxy',
                            reusedEvidence=str(receipt_path.relative_to(ROOT)).replace('\\', '/'),
                            reusedReceiptSha256=digest(receipt_raw))
            self.folder.mkdir(parents=True, exist_ok=True)
            body_path.write_bytes(raw)
            save(metadata_path, metadata)
            return raw, metadata
        if self.offline:
            raise ValueError('Original absent from offline cache')
        try:
            response = fetch(url, {urlsplit(url).hostname}, require_proxy=True,
                             limit=16 * 1024 * 1024)
            checked_url(response.url)
            if response.route != 'configured_proxy' or digest(response.body) != response.sha256:
                raise ValueError('Received response has an invalid route or fingerprint')
        except HTTPError as error:
            raise ValueError('HTTP ' + str(error.code)) from None
        except Exception as error:
            # Network/proxy exception messages can contain credentials.
            raise ValueError('Source request failed (' + type(error).__name__ + ')') from None
        metadata = {
            'requestedUrl': url, 'url': response.url, 'sha256': response.sha256,
            'accessedAt': response.accessed_at, 'contentType': response.content_type,
            'charset': response.charset, 'route': response.route,
            'headers': response.headers, 'redirects': response.redirects,
            'bytes': len(response.body),
        }
        self.folder.mkdir(parents=True, exist_ok=True)
        temporary = body_path.with_suffix('.body.tmp')
        temporary.write_bytes(response.body)
        temporary.replace(body_path)
        save(metadata_path, metadata)
        return response.body, metadata

    def text(self, url):
        raw, metadata = self.get(url)
        return raw.decode(metadata['charset']).lstrip('\ufeff'), metadata


def probe(urls, transport):
    def one(url):
        try:
            text, metadata = transport.text(url)
            return {**metadata, 'status': 'accessed', 'preview': text[:250]}
        except ValueError as error:
            return {'url': url, 'status': 'unavailable', 'reason': str(error)}
    with ThreadPoolExecutor(max_workers=6) as pool:
        rows = list(pool.map(one, urls))
    save(EVIDENCE / 'probes.json', rows)
    print(json.dumps(rows, ensure_ascii=True), flush=True)


def parse_xml(text):
    if re.search(r'<!DOCTYPE|<!ENTITY', text, flags=re.I):
        raise ValueError('DTD and entity declarations are not accepted')
    try:
        return ET.fromstring(text)
    except ET.ParseError:
        raise ValueError('Malformed source XML') from None


def normalized(text):
    return ' '.join(text.split())


def source_base(source):
    return 'https://raw.githubusercontent.com/' + source['repository'] + '/' + source['revision'] + '/'


def validate_config(config):
    ids = [row['id'] for row in config['sources']]
    if len(ids) != len(set(ids)) or set(ids) != OWN_IDS:
        raise ValueError('Manifest must contain exactly the assigned source IDs')
    registry = json.loads((ROOT / 'docs/manuals/sources.json').read_text(encoding='utf-8'))
    owners = {row['id']: {entry[0] for entry in row['sources']} for row in registry['courses']}
    for source in config['sources']:
        if (REVISIONS.get(source['repository']) != source['revision']
                or source['documentId'] != source['id'] or source['license'] != 'CC BY 4.0'
                or source['expectedModules'] < 1 or not source['limitations']):
            raise ValueError('Unreviewed revision or invalid scope')
        authorized_new = source['id'] == 'excel-openstax' and source['courseIds'] == ['excel']
        if not authorized_new and any(source['id'] not in owners.get(owner, set()) for owner in source['courseIds']):
            raise ValueError('Source ID not assigned to its course in sources.json')
        checked_url(source_base(source) + source['collection'])


def parse_collection(text, expected_title=None):
    root = parse_xml(text)
    if root.tag != '{' + NS['col'] + '}collection':
        raise ValueError('Not a CollXML collection')
    title = normalized(root.findtext('col:metadata/md:title', namespaces=NS) or '')
    license_node = root.find('col:metadata/md:license', NS)
    if (license_node is None or license_node.get('url') not in {
            'http://creativecommons.org/licenses/by/4.0/', 'https://creativecommons.org/licenses/by/4.0/'}
            or (normalized(''.join(license_node.itertext())) and 'Attribution' not in ''.join(license_node.itertext()))):
        raise ValueError('Collection does not explicitly grant CC BY 4.0')
    if expected_title and title != expected_title:
        raise ValueError('Wrong book collection')
    rows, chapters = [], []

    def visit(content, path):
        if content is None:
            raise ValueError('Missing collection content')
        for child in content:
            if child.tag == '{' + NS['col'] + '}module':
                identifier = child.get('document', '')
                if not re.fullmatch(r'm[0-9]+', identifier):
                    raise ValueError('Unsafe module ID')
                context = path or (['Preface'] if not rows else ['Appendices and reference data'])
                if path and path not in chapters:
                    chapters.append(path)
                number = chapters.index(path) + 1 if path else 0 if not rows else 99
                rows.append({'moduleId': identifier, 'order': len(rows), 'collectionPath': context,
                             'stage': f'{number:02d} · ' + ' / '.join(context)})
            elif child.tag == '{' + NS['col'] + '}subcollection':
                subtitle = normalized(child.findtext('md:title', namespaces=NS) or '')
                if not subtitle:
                    raise ValueError('Untitled collection group')
                visit(child.find('col:content', NS), path + [subtitle])
            else:
                raise ValueError('Unsupported collection entry')

    visit(root.find('col:content', NS), [])
    if not rows or len({row['moduleId'] for row in rows}) != len(rows):
        raise ValueError('Empty collection or duplicate modules')
    return {'title': title, 'modules': rows, 'chapters': chapters,
            'licenseText': ''.join(license_node.itertext()), 'licenseUrl': license_node.get('url')}


def selected_modules(source, collection):
    selected = source.get('selectedModules')
    if selected is None:
        return collection['modules'], []
    if len(selected) != len(set(selected)) or set(selected) - {row['moduleId'] for row in collection['modules']}:
        raise ValueError('Selection has duplicate or unknown collection modules')
    rows = [row for row in collection['modules'] if row['moduleId'] in set(selected)]
    if [row['moduleId'] for row in rows] != selected:
        raise ValueError('Selection must preserve the original collection order')
    excluded = [{**row, 'url': source_base(source) + 'modules/' + row['moduleId'] + '/index.cnxml',
                 'reason': source.get('excludedModuleReasons', {}).get(row['moduleId'],
                          'Hors de la sélection Excel des chapitres 9 à 12 ; autre partie du livre Workplace Software and Skills.')}
                for row in collection['modules'] if row['moduleId'] not in set(selected)]
    return rows, excluded


def acquire_originals(source, transport, workers=8):
    base = source_base(source)
    licenses = []
    checks = source.get('licenseChecks', [
        {'path': 'LICENSE', 'role': 'license', 'markers': [
            'Attribution 4.0 International', 'Creative Commons Attribution 4.0 International Public License',
            'irrevocable', 'Attribution.']},
        {'path': 'README.md', 'role': 'book-license-declaration', 'markers': [
            'These books are available under the', '[Creative Commons Attribution License](./LICENSE)']},
    ])
    for check in checks:
        text, metadata = transport.text(check.get('url', base + check.get('path', '')))
        if not all(marker in text for marker in check['markers']) or 'NonCommercial-ShareAlike' in text:
            raise ValueError('Historical documentation licence not confirmed')
        licenses.append({**metadata, 'text': text, 'role': check['role']})
    collection_text, collection_metadata = transport.text(base + source['collection'])
    collection = parse_collection(collection_text, source['collectionTitle'])
    if len(collection['modules']) != source.get('expectedCollectionModules', source['expectedModules']):
        raise ValueError('Unexpected module count; refusing a silent scope change')
    selected, excluded = selected_modules(source, collection)
    if len(selected) != source['expectedModules']:
        raise ValueError('Selected module count differs from the declared scope')
    collection['selectedModules'], collection['excludedModules'] = selected, excluded

    def one(row):
        url = base + 'modules/' + row['moduleId'] + '/index.cnxml'
        try:
            text, metadata = transport.text(url)
            root = parse_xml(text)
            if root.tag != '{' + NS['c'] + '}document' or root.find('c:content', NS) is None:
                raise ValueError('Source is not a CNXML document with content')
            if root.findtext('c:metadata/md:content-id', namespaces=NS) != row['moduleId']:
                raise ValueError('Module content ID differs from collection')
            return {**row, **metadata, 'sourceUrl': url, 'status': 'acquired'}, text
        except ValueError as error:
            return {**row, 'sourceUrl': url, 'status': 'unavailable', 'reason': str(error)}, None

    with ThreadPoolExecutor(max_workers=workers) as pool:
        pages = list(pool.map(one, selected))
    save(EVIDENCE / (source['id'] + '-originals.json'), {
        'id': source['id'], 'collection': collection_metadata, 'licenses': licenses,
        'modules': [metadata for metadata, _ in pages],
    })
    return collection, collection_metadata, licenses, pages


def local_name(node):
    return node.tag.rsplit('}', 1)[-1]


def xml_string(node):
    # ElementTree includes a node's tail in tostring. It belongs to the parent,
    # never to the expression being retained. Do not mutate the original tree.
    clone = copy.deepcopy(node)
    clone.tail = None
    return ET.tostring(clone, encoding='unicode')


def mathml_text(node, fallback_tags=None):
    """Readable, explicitly grouped presentation MathML, never concatenated powers.

    Original MathML (including attributes and unsupported forms) is retained on
    its text block; an unsupported form is named and reported, never flattened.
    """
    fallback_tags = fallback_tags if fallback_tags is not None else set()
    result = _mathml_text(node, fallback_tags)
    # Bold quantities often denote vectors. Dropping this attribute can change
    # the physics, even if every literal letter and exponent survives.
    variant = node.get('mathvariant')
    if variant:
        label = {'bold': 'bold', 'bold-italic': 'boldItalic', 'normal': 'upright',
                 'italic': 'italic', 'script': 'script'}.get(variant, 'variant[' + variant + ']')
        result = label + '(' + result + ')'
    elif node.get('fontweight') == 'bold':
        result = 'bold(' + result + ')'
    return result


def _mathml_text(node, fallback_tags):
    tag = local_name(node)
    children = [mathml_text(child, fallback_tags) for child in node]
    own = normalized(node.text or '')
    values = ([own] if own else []) + [value for value in children if value]
    joined = ' '.join(values)
    if tag in {'mi', 'mn', 'mo', 'mtext', 'ms'}:
        return joined.replace('\u2061', ' ').replace('\u2062', '·').replace('\u2063', ',').replace('\u2064', '+')
    if tag in {'math', 'mrow', 'mstyle', 'mpadded', 'mtd', 'merror'}:
        return joined
    if tag == 'mspace':
        return ' '
    if tag in {'msup', 'msub'} and len(children) == 2:
        return '(' + children[0] + ')' + ('^' if tag == 'msup' else '_') + '(' + children[1] + ')'
    if tag == 'msubsup' and len(children) == 3:
        return '(' + children[0] + ')_(' + children[1] + ')^(' + children[2] + ')'
    if tag == 'mfrac' and len(children) == 2:
        thickness = node.get('linethickness', '').strip()
        if re.fullmatch(r'0+(?:\.0+)?(?:px|pt|em|ex|%)?', thickness):
            return 'stack(' + children[0] + '; ' + children[1] + ')'
        return '(' + children[0] + ')/(' + children[1] + ')'
    if tag == 'msqrt':
        return 'sqrt(' + joined + ')'
    if tag == 'mroot' and len(children) == 2:
        return 'root[' + children[1] + '](' + children[0] + ')'
    if tag == 'mfenced':
        separators = re.sub(r'\s+', '', node.get('separators', ','))
        body = ''
        for index, value in enumerate(children):
            if index:
                body += (separators[min(index - 1, len(separators) - 1)] + ' ') if separators else ' '
            body += value
        return node.get('open', '(') + body + node.get('close', ')')
    if tag in {'mover', 'munder'} and len(children) == 2:
        return ('over' if tag == 'mover' else 'under') + '(' + children[0] + '; ' + children[1] + ')'
    if tag == 'munderover' and len(children) == 3:
        return 'underOver(' + '; '.join(children) + ')'
    if tag == 'mtable':
        return '[' + ' ; '.join(children) + ']'
    if tag in {'mtr', 'mlabeledtr'}:
        return ' | '.join(children)
    if tag == 'menclose':
        return 'enclose[' + node.get('notation', 'longdiv') + '](' + joined + ')'
    if tag == 'mphantom':
        return 'phantom(' + joined + ')'
    if tag == 'mmultiscripts':
        return 'multiscripts(' + '; '.join(children) + ')'
    if tag == 'mprescripts':
        return 'prescripts'
    if tag == 'none':
        return 'none'
    if tag == 'semantics':
        return children[0] if children else own
    if tag in {'annotation', 'annotation-xml'}:
        return joined
    if tag == 'maction':
        return 'action[selection=' + node.get('selection', '1') + '](' + '; '.join(children) + ')'
    if tag in {'maligngroup', 'malignmark'}:
        return ''
    fallback_tags.add(tag)
    attributes = ', '.join(key + '=' + value for key, value in sorted(node.attrib.items()))
    return 'MathML[' + tag + ('; ' + attributes if attributes else '') + '](' + joined + ')'


INLINE_TAGS = {'emphasis', 'term', 'span', 'cite', 'cite-title', 'foreign', 'quote',
               'label', 'seealso', 'sup', 'sub', 'link', 'newline', 'space', 'code'}
BLOCK_TAGS = {'content', 'section', 'para', 'list', 'item', 'figure', 'subfigure',
              'caption', 'equation', 'example', 'exercise', 'problem', 'solution',
              'note', 'definition', 'meaning', 'glossary', 'footnote', 'table',
              'tgroup', 'thead', 'tbody', 'tfoot', 'row', 'entry', 'preformat',
              'title', 'abstract', 'media', 'image', 'audio', 'video', 'object',
              'download', 'flash', 'java-applet', 'iframe', 'text', 'longdesc', 'references',
              'rule', 'statement', 'proof', 'commentary'}
LABELS = {'example': 'Example', 'exercise': 'Exercise', 'problem': 'Problem',
          'solution': 'Solution', 'note': 'Note', 'figure': 'Figure',
          'subfigure': 'Subfigure', 'glossary': 'Glossary', 'footnote': 'Footnote',
          'definition': 'Definition', 'rule': 'Rule', 'proof': 'Proof'}
MEDIA_TAGS = {'image', 'audio', 'video', 'object', 'download', 'flash', 'java-applet', 'iframe'}


def list_marker(node, position):
    if node.get('list-type') != 'enumerated':
        return '' if node.get('bullet-style') == 'none' else '•'
    number = int(node.get('start-value', '1')) + position
    style = node.get('number-style', 'arabic')
    if style in {'lower-alpha', 'upper-alpha'}:
        value, remaining = '', number
        while remaining > 0:
            remaining, digit = divmod(remaining - 1, 26)
            value = chr(ord('a') + digit) + value
        value = value.upper() if style == 'upper-alpha' else value
    elif style in {'lower-roman', 'upper-roman'}:
        value, remaining = '', number
        for amount, literal in [(1000, 'm'), (900, 'cm'), (500, 'd'), (400, 'cd'),
                                (100, 'c'), (90, 'xc'), (50, 'l'), (40, 'xl'),
                                (10, 'x'), (9, 'ix'), (5, 'v'), (4, 'iv'), (1, 'i')]:
            count, remaining = divmod(remaining, amount)
            value += literal * count
        value = value.upper() if style == 'upper-roman' else value
    else:
        value = str(number)
    return node.get('mark-prefix', '') + value + node.get('mark-suffix', '.')


class CNXMLRenderer:
    def __init__(self, url, module_id):
        self.url = url
        self.module_id = module_id
        self.blocks, self.buffer, self.math = [], [], []
        self.anchor = ''
        self.role = 'text'
        self.math_fallbacks, self.unknown_tags = set(), set()

    def flush(self, kind='text', depth=1):
        text = ''.join(self.buffer)
        if kind != 'code':
            # Keep intentional line breaks in matrices, tables and lists.
            text = '\n'.join(normalized(line) for line in text.splitlines()).strip()
        if text.strip():
            block = {'kind': kind, 'text': text, 'anchor': self.anchor,
                     'sourceRole': self.role}
            if kind == 'heading':
                block['depth'] = min(depth, 6)
            if self.math:
                block['mathml'] = list(self.math)
            self.blocks.append(block)
        elif self.math:
            raise ValueError('A MathML expression produced no readable text')
        self.buffer, self.math = [], []

    def inline(self, node):
        tag = local_name(node)
        if node.tag == '{' + NS['m'] + '}math':
            linear = mathml_text(node, self.math_fallbacks)
            if not linear.strip():
                linear = '[Empty MathML expression in source]'
            xml = xml_string(node)
            self.math.append({'xml': xml, 'sha256': digest(xml.encode('utf-8')), 'linear': linear})
            self.buffer.append(' ' + linear + ' ')
            return
        if node.tag.startswith('{' + NS['m'] + '}'):
            raise ValueError('MathML element outside a math root')
        if tag not in INLINE_TAGS | BLOCK_TAGS | {'colspec', 'spanspec'}:
            self.unknown_tags.add(tag)
        if tag == 'list':
            if node.text:
                self.buffer.append(node.text)
            position = 0
            for child in node:
                if local_name(child) == 'item':
                    self.buffer.append('\n' + list_marker(node, position) + ' ')
                    position += 1
                self.inline(child)
                if child.tail:
                    self.buffer.append(child.tail)
            self.buffer.append('\n')
            return
        if tag in {'para', 'section', 'title', 'caption'}:
            self.buffer.append('\n')
        if tag == 'newline':
            self.buffer.append('\n')
        elif tag == 'space':
            self.buffer.append(' ')
        elif tag in {'sup', 'sub'}:
            self.buffer.append('^(' if tag == 'sup' else '_(')
        if node.text:
            self.buffer.append(node.text)
        for child in node:
            self.inline(child)
            if child.tail:
                self.buffer.append(child.tail)
        if tag in {'sup', 'sub'}:
            self.buffer.append(')')
        if tag == 'link':
            target = node.get('url')
            if not target and (node.get('document') or node.get('target-id')):
                module = node.get('document', self.module_id)
                target = self.url.rsplit('/modules/', 1)[0] + '/modules/' + module + '/index.cnxml'
                if node.get('target-id'):
                    target += '#' + node.get('target-id')
            if target:
                label = normalized(''.join(node.itertext()))
                self.buffer.append((' (' if label else '[Reference: ') + target + (')' if label else ']'))
        if tag in MEDIA_TAGS:
            self.buffer.append('[Media unavailable offline: ' + urljoin(self.url, node.get('src', '')) + ']')
        if tag == 'media' and node.get('alt'):
            self.buffer.append(' [Source media description: ' + node.get('alt') + ']')
        if tag in {'para', 'section', 'title', 'caption'}:
            self.buffer.append('\n')

    def walk(self, node, depth=1):
        tag = local_name(node)
        if node.tag == '{' + NS['m'] + '}math' or tag in INLINE_TAGS:
            self.inline(node)
            return
        if tag in {'colspec', 'spanspec'}:
            # Table layout metadata has no prose. Source attributes remain in
            # archived CNXML, including column widths and alignment.
            if normalized(''.join(node.itertext())):
                raise ValueError('Unexpected prose in table layout metadata')
            return
        if tag == 'list':
            self.flush()
            self.anchor = node.get('id', self.anchor)
            if node.text:
                self.buffer.append(node.text)
            position = 0
            for child in node:
                first_block = len(self.blocks)
                self.walk(child, depth)
                self.flush()
                if local_name(child) == 'item':
                    marker = list_marker(node, position)
                    if marker and len(self.blocks) > first_block:
                        self.blocks[first_block]['text'] = marker + ' ' + self.blocks[first_block]['text']
                        self.blocks[first_block]['sourceList'] = dict(node.attrib)
                        self.blocks[first_block]['listPosition'] = position
                    position += 1
                if child.tail:
                    self.buffer.append(child.tail)
            self.flush()
            return
        if tag == 'row':
            self.flush()
            self.anchor = node.get('id', self.anchor)
            self.role = 'table-row'
            if node.text:
                self.buffer.append(node.text)
            for index, child in enumerate(node):
                if index:
                    self.buffer.append(' | ')
                span = ', '.join(key + '=' + child.get(key) for key in ('namest', 'nameend', 'morerows')
                                 if child.get(key))
                if span:
                    self.buffer.append('[cell span: ' + span + '] ')
                self.inline(child)
                if child.tail:
                    self.buffer.append(child.tail)
            self.flush()
            return
        if tag == 'preformat':
            self.flush()
            self.anchor = node.get('id', self.anchor)
            self.role = 'preformat'
            self.buffer.append(node.text or '')
            for child in node:
                self.inline(child)
                if child.tail:
                    self.buffer.append(child.tail)
            self.flush('code')
            return
        self.flush()
        if node.get('id'):
            self.anchor = node.get('id')
        self.role = tag
        if tag == 'title':
            self.inline(node)
            self.flush('heading', depth)
            return
        if tag in LABELS:
            self.buffer.append('[' + LABELS[tag] + (' ' + node.get('id') if node.get('id') else '') + ']')
            self.flush()
        if tag == 'media' and node.get('alt'):
            self.buffer.append('[Source media description: ' + node.get('alt') + ']')
            self.flush()
        if tag in MEDIA_TAGS:
            self.buffer.append('[Media unavailable offline: ' + urljoin(self.url, node.get('src', '')) + ']')
            self.flush()
        if tag not in BLOCK_TAGS:
            self.unknown_tags.add(tag)
        if node.text:
            self.buffer.append(node.text)
        for child in node:
            self.walk(child, depth + (1 if tag == 'section' else 0))
            if child.tail:
                self.buffer.append(child.tail)
        self.flush()


def reading_roots(root):
    """Publisher title, learning objectives, body and post-body glossary, once."""
    nodes = []
    title = root.find('c:title', NS)
    if title is not None:
        nodes.append(title)
    abstract = root.find('c:metadata/md:abstract', NS)
    if abstract is not None:
        nodes.append(abstract)
    nodes.extend(child for child in root if local_name(child) not in {'title', 'metadata'})
    return nodes


def prose_fragments(node):
    if node.tag.startswith('{' + NS['m'] + '}'):
        return
    if node.text and node.text.strip():
        yield normalized(node.text)
    for child in node:
        yield from prose_fragments(child)
        if child.tail and child.tail.strip():
            yield normalized(child.tail)


def check_prose_preservation(root, blocks):
    text = normalized('\n'.join(block['text'] for block in blocks))
    cursor, count = 0, 0
    for node in reading_roots(root):
        for fragment in prose_fragments(node):
            position = text.find(fragment, cursor)
            if position < 0:
                raise ValueError('Original prose fragment missing or out of order: ' + fragment[:100])
            cursor = position + len(fragment)
            count += 1
    return count


def parse_module(text, url, module_id):
    root = parse_xml(text)
    if root.tag != '{' + NS['c'] + '}document' or root.find('c:content', NS) is None:
        raise ValueError('Not a CNXML document with content')
    title = normalized(root.findtext('c:title', namespaces=NS) or '')
    if not title:
        raise ValueError('CNXML document has no title')
    renderer = CNXMLRenderer(url, module_id)
    for node in reading_roots(root):
        renderer.walk(node)
    renderer.flush()
    fragments = check_prose_preservation(root, renderer.blocks)
    expected_math = [xml_string(node) for part in reading_roots(root)
                     for node in part.iter('{' + NS['m'] + '}math')]
    actual_math = [math['xml'] for block in renderer.blocks for math in block.get('mathml', [])]
    if actual_math != expected_math:
        raise ValueError('MathML expression missing, duplicated or reordered')
    media = []
    for node in root.iter():
        if local_name(node) not in MEDIA_TAGS:
            continue
        parent_figure = next((figure for figure in root.iter('{' + NS['c'] + '}figure')
                              if any(descendant is node for descendant in figure.iter())), None)
        parent_media = next((item for item in root.iter('{' + NS['c'] + '}media')
                             if any(descendant is node for descendant in item.iter())), None)
        caption = ''
        if parent_figure is not None:
            caption = '\n'.join(normalized(''.join(item.itertext()))
                                for item in parent_figure.findall('c:caption', NS))
        media.append({'moduleId': module_id, 'kind': local_name(node),
                      'figureId': parent_figure.get('id') if parent_figure is not None else None,
                      'source': node.get('src'), 'url': urljoin(url, node.get('src', '')),
                      'attributes': dict(node.attrib),
                      'alt': parent_media.get('alt') if parent_media is not None else None,
                      'captionAndCredits': caption, 'embedded': False,
                      'rights': 'Individual caption credits retained; media rights not reviewed for bundling.'})
    cnxml_counts = Counter(local_name(node) for part in reading_roots(root) for node in part.iter()
                           if node.tag.startswith('{' + NS['c'] + '}'))
    math_counts = Counter(local_name(node) for part in reading_roots(root) for node in part.iter()
                         if node.tag.startswith('{' + NS['m'] + '}'))
    fidelity = {'proseFragmentsChecked': fragments, 'mathExpressions': len(expected_math),
                'mathFallbackTags': sorted(renderer.math_fallbacks),
                'cnxmlUnknownTags': sorted(renderer.unknown_tags),
                'cnxmlElementCounts': dict(cnxml_counts), 'mathmlElementCounts': dict(math_counts)}
    return {'title': title, 'blocks': renderer.blocks, 'media': media, 'fidelity': fidelity}


def package_science(data):
    """Same schema and boundaries as publish_manuals; compiled copy stays ours.

    Calling package_manual directly would write evidence/manuals/compiled outside
    the agent's exclusive assignment. This equivalent packager confines writes.
    """
    identifier = data['id']
    if identifier not in OWN_IDS:
        raise ValueError('Refusing to package an unassigned manual')
    previous_path = ASSETS / (identifier + '.json')
    previous_parts = json.loads(previous_path.read_text(encoding='utf-8')).get('parts', []) if previous_path.exists() else []
    compiled_path = EVIDENCE / 'compiled' / (identifier + '.json')
    full_digest = save(compiled_path, data)
    metadata, parts, current, size = [], [], [], 0
    by_id = {}

    def flush():
        nonlocal current, size
        if not current:
            return
        payload = {'schemaVersion': 1, 'manualId': identifier, 'sections': current}
        raw = json.dumps(payload, ensure_ascii=False, separators=(',', ':')).encode('utf-8')
        fingerprint = digest(raw)
        asset = 'assets/manuals/parts/' + identifier + '-' + fingerprint[:20] + '.json'
        target = ROOT / 'app' / asset
        save(target, payload)
        parts.append({'asset': asset, 'sha256': fingerprint, 'sections': len(current)})
        for row in current:
            by_id[row['id']]['part'] = asset
        current, size = [], 0

    for section in data['sections']:
        encoded_size = sum(len(block['text']) for block in section['blocks'])
        if current and (size + encoded_size > 256000 or len(current) >= 128):
            flush()
        row = {key: value for key, value in section.items() if key != 'blocks'}
        heading = next((block for block in section['blocks'] if block['kind'] == 'heading'), {})
        excerpt = next((block['text'][:512] for block in section['blocks'] if block['kind'] == 'text'), '')
        row.update(depth=heading.get('depth', 1), searchExcerpt=excerpt)
        metadata.append(row)
        by_id[row['id']] = row
        current.append({'id': section['id'], 'blocks': section['blocks']})
        size += encoded_size
    flush()
    packaged = {**data, 'schemaVersion': 2, 'sections': metadata, 'parts': parts,
                'fullDocumentSha256': full_digest,
                'packaging': 'All original reading blocks and retained MathML preserved in local parts; source CNXML archived separately.'}
    fingerprint = save(ASSETS / (identifier + '.json'), packaged)
    retained = {part['asset'] for part in parts}
    for part in previous_parts:
        asset = part['asset']
        if asset in retained:
            continue
        if not re.fullmatch(r'assets/manuals/parts/' + re.escape(identifier) + r'-[0-9a-f]{20}\.json', asset):
            raise ValueError('Refusing to clean an unassigned part path')
        old = ROOT / 'app' / asset
        if old.exists():
            payload = json.loads(old.read_text(encoding='utf-8'))
            if payload.get('manualId') != identifier:
                raise ValueError('Refusing to clean a part belonging to another manual')
            old.unlink()
    return packaged, fingerprint


def acquire_manual(source, transport, workers=8):
    identifier = source['id']
    if identifier not in OWN_IDS:
        raise ValueError('Refusing to write another agent\'s manual')
    collection, collection_metadata, licenses, originals = acquire_originals(source, transport, workers)
    records, inventory, media = [], [], []
    for metadata, text in originals:
        if text is None:
            inventory.append(metadata)
            continue
        try:
            parsed = parse_module(text, metadata['sourceUrl'], metadata['moduleId'])
            if metadata['order'] == 0:
                parsed['blocks'].insert(1, {
                    'kind': 'text', 'anchor': '', 'sourceRole': 'editorial-offline-note',
                    'text': '[Offline edition note — local editorial addition]\n'
                            + source['attribution'] + '\n'
                            'This copy contains the declared selection from the historical collection. Images and external simulations '
                            'are unavailable offline; original descriptions, captions and credits follow their source positions. '
                            'A description does not replace a diagram required by a question. '
                            'Formulas use explicit linear notation: (x)^(n) is a power; (x)_(i) a subscript; '
                            '(a)/(b) a fraction; sqrt(x) a square root; root[n](x) an nth root. '
                            'bold(v), boldItalic(v), italic(v), upright(v) and script(v) retain explicitly marked letter styles. '
                            'over(v; →) places an arrow above v; under(x; a) places a below x; '
                            'underOver(∫; a; b) gives lower and upper annotations. '
                            '[a | b ; c | d] is a two-row array; enclose[horizontalstrike](x) marks a crossed-out term; '
                            'phantom(x) denotes invisible source spacing, not an added term; stack(a; b) gives two stacked entries '
                            'without a fraction bar. Bracketed Example, Exercise, Problem and Solution labels identify source roles. '
                            'References retain source IDs instead of publisher-generated figure or exercise numbers. '
                            'No scientific correction or translation has been applied.',
                })
            rows = sections(identifier, metadata['sourceUrl'], parsed['blocks'])
            for row in rows:
                row.update(manualId=identifier, moduleId=metadata['moduleId'],
                           moduleOrder=metadata['order'], collectionPath=metadata['collectionPath'],
                           stage=metadata['stage'], navigationStage='start' if metadata['order'] == 0 else 'foundations')
            records.extend(rows)
            media.extend(parsed['media'])
            inventory.append({**metadata, 'url': metadata['sourceUrl'], 'status': 'integrated',
                              'title': parsed['title'], 'sections': len(rows),
                              'blocks': len(parsed['blocks']),
                              'characters': sum(len(block['text']) for block in parsed['blocks']),
                              'fidelity': parsed['fidelity']})
        except ValueError as error:
            inventory.append({**metadata, 'status': 'unavailable', 'reason': str(error)})
    failed = [row for row in inventory if row['status'] != 'integrated']
    if not records or len({row['id'] for row in records}) != len(records):
        raise ValueError('Empty import or duplicate section identities')
    snapshot = digest(json.dumps(records, ensure_ascii=False, separators=(',', ':')).encode('utf-8'))
    cnxml_counts, math_counts = Counter(), Counter()
    math_fallbacks, unknown_tags = set(), set()
    fragments, expressions = 0, 0
    for page in inventory:
        fidelity = page.get('fidelity', {})
        cnxml_counts.update(fidelity.get('cnxmlElementCounts', {}))
        math_counts.update(fidelity.get('mathmlElementCounts', {}))
        fragments += fidelity.get('proseFragmentsChecked', 0)
        expressions += fidelity.get('mathExpressions', 0)
        math_fallbacks.update(fidelity.get('mathFallbackTags', []))
        unknown_tags.update(fidelity.get('cnxmlUnknownTags', []))
    fidelity = {'textScopeComplete': not failed, 'expectedModules': len(collection['selectedModules']),
                'expectedCollectionModules': len(collection['modules']),
                'excludedModules': len(collection['excludedModules']),
                'integratedModules': len(inventory) - len(failed),
                'proseFragmentsChecked': fragments, 'mathExpressions': expressions,
                'mathFallbackTags': sorted(math_fallbacks), 'cnxmlUnknownTags': sorted(unknown_tags),
                'cnxmlElementCounts': dict(cnxml_counts), 'mathmlElementCounts': dict(math_counts),
                'mediaComplete': False, 'unbundledMediaReferences': len(media),
                'policy': 'Ordered prose fragments and exact serialized MathML are checked against each original. This does not establish scientific correctness or replace missing figures.'}
    legal = next((row for row in licenses if row['role'] == 'license'), None)
    if legal is None:
        raise ValueError('Complete legal text is required for distribution')
    data = {
        'schemaVersion': 1, 'id': identifier, 'title': source['title'], 'url': source['url'],
        'publisher': source['publisher'], 'language': source['language'],
        'license': source['license'], 'licenseUrl': legal['requestedUrl'],
        'licenseText': legal['text'], 'licenseEvidence': licenses,
        'attribution': source['attribution'], 'sourceRevision': source['revision'],
        'version': source['version'], 'snapshot': snapshot,
        'accessedAt': max(row['accessedAt'] for row in licenses + inventory if row.get('accessedAt')),
        'pages': len(inventory) - len(failed), 'pageInventory': inventory,
        'failedPages': failed, 'pendingPages': [], 'sections': records,
        'scopeDescription': source['scopeDescription'], 'scopes': [source_base(source)],
        'limitations': source['limitations'], 'excludedCollections': source['excludedCollections'],
        'excludedPages': collection['excludedModules'],
        'collectionEvidence': {**collection_metadata, 'title': collection['title'],
                               'licenseUrl': collection['licenseUrl'],
                               'licenseText': collection['licenseText'],
                               'moduleOrder': [row['moduleId'] for row in collection['modules']],
                               'selectedModuleOrder': [row['moduleId'] for row in collection['selectedModules']]},
        'fidelity': fidelity,
        'mediaPolicy': 'No binary media bundled. Source descriptions, captions, credits and missing-media markers stay in reading order. See sciences media inventory for originals.',
        'modifications': 'CNXML prose, objectives, examples, exercises, supplied solutions and glossaries extracted in collection order without translation or summary. Presentation MathML transcribed with explicit grouping and retained as XML on text blocks. Source identifiers label unnumbered references; tables use cell separators and span annotations. Publisher pagination and typography removed; binary media omitted and marked. Editorial labels in square brackets identify structural roles and omissions.',
    }
    packaged, fingerprint = package_science(data)
    summary = {
        'id': identifier, 'documentId': identifier, 'courseIds': source['courseIds'],
        'title': source['title'], 'url': source['url'], 'offline': True, 'status': 'accessed',
        'asset': 'assets/manuals/' + identifier + '.json', 'assetSha256': fingerprint,
        'publisher': source['publisher'], 'license': source['license'],
        'accessedAt': packaged['accessedAt'], 'pages': data['pages'],
        'expectedModules': len(collection['selectedModules']),
        'expectedCollectionModules': len(collection['modules']), 'sectionCount': len(records),
        'parts': len(packaged['parts']), 'failedPages': len(failed), 'pendingPages': 0,
        'coverage': 'partial_snapshot' if failed else 'snapshot',
        'scopeDescription': source['scopeDescription'], 'limitations': source['limitations'],
        'sourceRevision': source['revision'], 'fidelity': fidelity,
        'stages': list(dict.fromkeys(row['stage'] for row in records)),
        'navigationStages': ['start', 'foundations'],
    }
    save(EVIDENCE / (identifier + '.json'), summary)
    save(EVIDENCE / (identifier + '-media.json'), {'manualId': identifier, 'media': media})
    save(EVIDENCE / (identifier + '-fidelity.json'), fidelity)
    print(json.dumps({key: summary[key] for key in ('id', 'pages', 'expectedModules', 'sectionCount', 'parts', 'failedPages')}
                     | {'mathExpressions': expressions, 'mathFallbackTags': sorted(math_fallbacks),
                        'cnxmlUnknownTags': sorted(unknown_tags)}, ensure_ascii=True), flush=True)
    return summary


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--offline', action='store_true')
    parser.add_argument('--probe', nargs='+')
    parser.add_argument('--only', nargs='+', choices=sorted(OWN_IDS))
    parser.add_argument('--workers', type=int, default=8)
    parser.add_argument('--cache-only', action='store_true')
    args = parser.parse_args()
    transport = CachedTransport(offline=args.offline)
    if args.probe:
        probe(args.probe, transport)
        return
    config = json.loads(CONFIG.read_text(encoding='utf-8'))
    validate_config(config)
    selected = [source for source in config['sources'] if not args.only or source['id'] in args.only]
    if not 1 <= args.workers <= 12:
        raise SystemExit('workers must be between 1 and 12')
    if args.cache_only:
        for source in selected:
            collection, _, _, pages = acquire_originals(source, transport, args.workers)
            print(json.dumps({'id': source['id'], 'expectedModules': len(collection['selectedModules']),
                              'acquiredModules': sum(text is not None for _, text in pages)}), flush=True)
        return
    summaries = [acquire_manual(source, transport, args.workers) for source in selected]
    previous_path = EVIDENCE / 'integration.json'
    previous = json.loads(previous_path.read_text(encoding='utf-8')) if previous_path.exists() else {'sources': []}
    merged = {row['id']: row for row in previous['sources'] + summaries}
    save(previous_path, {'schemaVersion': 1,
                         'policy': 'Integration proposal only. Shared registry, index, coverage and curriculum code were not edited.',
                         'sources': list(merged.values())})
    if any(row['failedPages'] for row in summaries):
        raise SystemExit('Partial acquisition: explicit failedPages remain in the assets')


if __name__ == '__main__':
    main()
