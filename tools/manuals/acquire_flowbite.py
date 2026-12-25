"""Import six pinned Flowbite pages without changing shared catalogs or scripts.

Hugo example/code bodies are copied exactly, including HTML comments and inline
templates. The reader receives text; this importer never evaluates Hugo or HTML.
"""
from __future__ import annotations

import argparse
from collections import Counter
import hashlib
import json
from pathlib import Path
import re
import sys
from urllib.error import HTTPError
from urllib.parse import urlsplit

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'documentary'))
from network import fetch
from build_manuals import write
from manual_content import sections
import publish_manuals

ROOT = Path(__file__).resolve().parents[2]
CONFIG = Path(__file__).with_name('flowbite_sources.json')
ASSETS = ROOT / 'app/assets/manuals'
EVIDENCE = ROOT / 'evidence/parallel-0.10/flowbite'
RESEARCH = ROOT / 'evidence/parallel-0.10/research-complements'
IDENTIFIER = 'flowbite-tailwind'
REVISION = '86ac513fc4a7d11926692f13cad82dc68d4b90b9'
BASE = f'https://raw.githubusercontent.com/themesberg/flowbite/{REVISION}/'
IMPORTER = 'flowbite-pinned-hugo-v1'
NAVIGATION_STAGES = frozenset({'start', 'foundations', 'practice'})
PAGE_PATHS = (
    'content/getting-started/introduction.md',
    'content/getting-started/quickstart.md',
    'content/customize/dark-mode.md',
    'content/components/buttons.md',
    'content/forms/input-field.md',
    'content/components/modal.md',
)
SHORTCODE = re.compile(r'[ \t]*\{\{([<%])\s*(/?(?:code|example))\b(.*?)\s*([>%])\}\}[ \t]*(?:\r?\n)?')


def digest(raw):
    return hashlib.sha256(raw).hexdigest()


def validate_config(config):
    if config.get('schemaVersion') != 1 or len(config.get('sources', [])) != 1:
        raise ValueError('Expected one reviewed Flowbite source')
    source = config['sources'][0]
    if (source.get('id') != IDENTIFIER or source.get('documentId') != IDENTIFIER or
            source.get('courseIds') != ['tailwindcss'] or source.get('revision') != REVISION or
            source.get('repository') != 'themesberg/flowbite' or source.get('status') != 'approved' or
            source.get('asset') != f'assets/manuals/{IDENTIFIER}.json'):
        raise ValueError('Refusing an unassigned identity, asset or revision')
    if tuple(p['path'] for p in source['pages']) != PAGE_PATHS:
        raise ValueError('The reviewed scope is exactly six ordered pages')
    if {r['role'] for r in source.get('licenses', [])} != {
            'documentation-and-code-grant', 'CC-BY-3.0-full-legal-code'}:
        raise ValueError('Both documentation grant and complete licence are required')
    for record in [*source['pages'], *source['licenses'], source['packageEvidence']]:
        if not re.fullmatch(r'[a-f0-9]{64}', record.get('sha256', '')) or record.get('bytes', 0) <= 0:
            raise ValueError('Pinned source size and SHA-256 are required')
    for page in source['pages']:
        if page['navigationStage'] not in NAVIGATION_STAGES or not page.get('stage'):
            raise ValueError('Unknown explicit navigation stage')
        if not re.fullmatch(r'[a-z-]+/[a-z-]+/', page['publicPath']):
            raise ValueError('Invalid canonical documentation page')
    for record in source['licenses']:
        if not record.get('markers'):
            raise ValueError('Licence verification markers are required')
    return source


class Downloads:
    def __init__(self, source, *, offline=False, folder=None, research=None):
        self.offline = offline
        self.folder = EVIDENCE / 'downloads' if folder is None else Path(folder)
        self.research = RESEARCH if research is None else Path(research)
        self.reviewed = {BASE + p['path']: p for p in source['pages']}
        self.reviewed.update({r['url']: r for r in [*source['licenses'], source['packageEvidence']]})

    def get(self, url):
        parsed = urlsplit(url)
        if (url not in self.reviewed or parsed.scheme != 'https' or parsed.username or
                parsed.password or parsed.port not in {None, 443} or
                any(ord(c) < 33 for c in url) or '\\' in url):
            raise ValueError('URL outside the exact reviewed HTTPS selection')
        expected = self.reviewed[url]
        key = digest(url.encode())
        for folder in (self.folder, self.research):
            body_path, receipt_path = folder / (key + '.body'), folder / (key + '.json')
            if not body_path.exists() and not receipt_path.exists():
                continue
            if not body_path.exists() or not receipt_path.exists():
                raise ValueError('Incomplete cached original response')
            raw = body_path.read_bytes()
            receipt = json.loads(receipt_path.read_text(encoding='utf-8'))
            if (receipt.get('requestedUrl') != url or receipt.get('httpStatus') != 200 or
                    receipt.get('sha256') != digest(raw) or receipt.get('bytes') != len(raw) or
                    digest(raw) != expected['sha256'] or len(raw) != expected['bytes'] or
                    not receipt.get('accessedAt')):
                raise ValueError('Cached original failed its pinned integrity check')
            if receipt.get('route', receipt.get('transport')) != 'configured_proxy':
                raise ValueError('Original response lacks the reviewed proxy route')
            receipt = {**receipt, 'route': 'configured_proxy', 'charset': 'utf-8'}
            if folder != self.folder:
                receipt = {**receipt, 'seededFrom': 'evidence/parallel-0.10/research-complements/' + receipt_path.name}
                self.save(url, raw, receipt)
            return raw, receipt
        if self.offline:
            raise ValueError('Original absent from both offline caches')
        try:
            response = fetch(url, {parsed.hostname}, require_proxy=True, limit=2 * 1024 * 1024)
        except HTTPError as error:
            raise ValueError('Source request failed: HTTP ' + str(error.code)) from None
        except Exception as error:
            raise ValueError('Source request failed: ' + type(error).__name__) from None
        raw = response.body
        if digest(raw) != expected['sha256'] or len(raw) != expected['bytes']:
            raise ValueError('Received source differs from the reviewed snapshot')
        receipt = {'requestedUrl': url, 'url': response.url, 'httpStatus': 200,
                   'bytes': len(raw), 'sha256': digest(raw), 'accessedAt': response.accessed_at,
                   'contentType': response.content_type, 'route': response.route,
                   'requireProxy': True, 'tlsVerification': True,
                   'headers': response.headers, 'redirects': response.redirects,
                   'bodyFile': key + '.body'}
        self.save(url, raw, receipt)
        return raw, receipt

    def save(self, url, raw, receipt):
        key = digest(url.encode())
        self.folder.mkdir(parents=True, exist_ok=True)
        (self.folder / (key + '.body')).write_bytes(raw)
        write(self.folder / (key + '.json'), receipt)

    def text(self, url):
        raw, receipt = self.get(url)
        return raw.decode('utf-8'), receipt


def flowbite_blocks(text):
    """Keep exact original paragraph/code slices; only separate source wrappers."""
    lines = text.splitlines(keepends=True)
    first = 0
    frontmatter = ''
    if lines and lines[0].strip() == '---':
        end = next((n for n in range(1, len(lines)) if lines[n].strip() == '---'), None)
        if end is None:
            raise ValueError('Unterminated frontmatter')
        frontmatter = ''.join(lines[:end + 1])
        first = end + 1
    title_match = re.search(r'^title:\s*(.+?)\s*$', frontmatter, re.M)
    title = title_match[1].strip('"\'') if title_match else ''
    blocks, paragraph, anchors = [], [], {}
    anchor = ''
    body_tokens = []

    def append(kind, value, start, stop, **extra):
        raw = ''.join(lines[start:stop])
        blocks.append({'kind': kind, 'text': value, 'anchor': anchor,
                       'sourceStartLine': start + 1, 'sourceEndLine': stop,
                       'sourceSliceSha256': digest(raw.encode('utf-8')), **extra})

    def flush():
        if paragraph:
            start, stop = paragraph[0], paragraph[-1] + 1
            append('text', ''.join(lines[start:stop]), start, stop)
            paragraph.clear()

    cursor = first
    while cursor < len(lines):
        line = lines[cursor]
        tag = SHORTCODE.fullmatch(line)
        fence = re.match(r'^[ \t]*(`{3,}|~{3,})([^\r\n]*)', line)
        if tag and tag[2].startswith('/'):
            raise ValueError('Unexpected closing Hugo code/example shortcode')
        if tag or fence:
            flush()
            opening = cursor
            cursor += 1
            start = cursor
            if tag:
                if (tag[1], tag[4]) not in {('<', '>'), ('%', '%')}:
                    raise ValueError('Mismatched Hugo shortcode delimiters')
                while cursor < len(lines):
                    closing = SHORTCODE.fullmatch(lines[cursor])
                    if closing and closing[2] == '/' + tag[2]:
                        if closing[1] != tag[1] or closing[4] != tag[4] or closing[3].strip():
                            raise ValueError('Mismatched Hugo closing shortcode')
                        break
                    if closing:
                        raise ValueError('Nested or mismatched Hugo code/example shortcode')
                    cursor += 1
                language = re.search(r'\blang=["\']([^"\']+)["\']', tag[3])
                extra = {'language': language[1] if language else 'html',
                         'sourceShortcode': tag[2], 'sourceShortcodeAttributes': tag[3].strip()}
            else:
                close = re.compile(r'[ \t]*' + re.escape(fence[1][0]) + r'{' + str(len(fence[1])) + r',}[ \t]*(?:\r?\n)?')
                while cursor < len(lines) and not close.fullmatch(lines[cursor]):
                    cursor += 1
                extra = {'language': fence[2].strip(), 'sourceShortcode': 'markdown-fence'}
            if cursor == len(lines):
                raise ValueError('Unterminated code block')
            value = ''.join(lines[start:cursor])
            append('code', value, start, cursor,
                   sourceWrapperStartLine=opening + 1, sourceWrapperEndLine=cursor + 1, **extra)
            body_tokens.extend(re.findall(r'\{\{[<%]\s*(/?[\w-]+)', value))
            cursor += 1
            continue
        heading = re.match(r'^(#{1,6})[ \t]+(.+?)[ \t]*#*[ \t]*(?:\r?\n)?$', line)
        if heading:
            flush()
            label = heading[2]
            key = re.sub(r'[^\w\s-]', '', label.lower()).replace(' ', '-')
            occurrence = anchors.get(key, 0)
            anchors[key] = occurrence + 1
            anchor = key + ('-' + str(occurrence) if occurrence else '')
            append('heading', label, cursor, cursor + 1, depth=len(heading[1]))
        elif not line.strip():
            flush()
        else:
            paragraph.append(cursor)
            body_tokens.extend(re.findall(r'\{\{[<%]\s*(/?[\w-]+)', line))
        cursor += 1
    flush()
    if title:
        blocks.insert(0, {'kind': 'heading', 'text': title, 'anchor': '', 'depth': 1,
                          'sourceOrigin': 'frontmatter.title'})
    return blocks, {'frontmatter': frontmatter, 'title': title, 'sourceLines': len(lines),
                    'literalShortcodes': dict(sorted(Counter(body_tokens).items())),
                    'codeBlocks': sum(b['kind'] == 'code' for b in blocks)}


def build_manual(source, downloads):
    licenses = []
    for record in source['licenses']:
        text, receipt = downloads.text(record['url'])
        if not all(marker in text for marker in record['markers']):
            raise ValueError('Documentation licence or attribution not confirmed')
        licenses.append({**receipt, 'role': record['role'], 'text': text})
    package_text, package_receipt = downloads.text(source['packageEvidence']['url'])
    package = json.loads(package_text)
    if package['version'] != '5.0.0' or package['dependencies']['tailwindcss'] != '^4.1.12':
        raise ValueError('Reviewed Flowbite/Tailwind version not confirmed')
    data = {k: source[k] for k in ('id', 'title', 'url', 'publisher', 'language', 'license',
                                  'version', 'attribution', 'scopeDescription', 'limitations')}
    data.update(schemaVersion=1, importer=IMPORTER, sourceRepository=source['repository'],
                sourceRevision=REVISION, licenseUrl=source['licenses'][0]['url'],
                licenseText='\n\n'.join(r['text'] for r in licenses), licenseEvidence=licenses,
                packageEvidence=package_receipt, pages=6, pageInventory=[], sections=[],
                failedPages=[], pendingPages=[], coverage='snapshot', corpusCoverage='partial_selection',
                navigationStages=source['navigationStages'],
                fullDocumentEvidence=f'evidence/parallel-0.10/flowbite/compiled/{IDENTIFIER}.json',
                modifications='Conditionnement JSON et séparation des titres, paragraphes et exemples Hugo. Frontmatter conservé en métadonnées ; contenu interne des blocs code/example inchangé, y compris commentaires HTML et shortcodes inline. Aucun exemple exécuté, aucune traduction ni synthèse.',
                shortcodePolicy='Les enveloppes code/example deviennent des blocs code. Les autres shortcodes, le Markdown et le HTML sont conservés comme texte littéral sans évaluation. Les références aux médias externes ne sont ni chargées ni embarquées.',
                scopes=['https://flowbite.com/docs/' + p['publicPath'] for p in source['pages']])
    for order, page in enumerate(source['pages']):
        raw, receipt = downloads.get(BASE + page['path'])
        blocks, detail = flowbite_blocks(raw.decode('utf-8'))
        if detail['title'] != page['title']:
            raise ValueError('Original title differs from reviewed page')
        if sum(len(b['text']) for b in blocks if b['kind'] == 'text') < 100 or not detail['codeBlocks']:
            raise ValueError('Page lacks substantive original prose or examples')
        url = 'https://flowbite.com/docs/' + page['publicPath']
        records = sections(IDENTIFIER, url, blocks)
        for record in records:
            record.update(manualId=IDENTIFIER, stage=page['stage'],
                          navigationStage=page['navigationStage'], sourcePath=page['path'],
                          sourcePageUrl=url, sourceRevision=REVISION, pageOrder=order)
        data['sections'].extend(records)
        data['pageInventory'].append({**receipt, 'url': url, 'sourceUrl': BASE + page['path'],
                                      'sourcePath': page['path'], 'status': 'integrated',
                                      'stage': page['stage'], 'navigationStage': page['navigationStage'],
                                      'blocks': len(blocks), 'sections': len(records), **detail})
    if len({row['id'] for row in data['sections']}) != len(data['sections']):
        raise ValueError('Duplicate section identities')
    data.update(accessedAt=max(r['accessedAt'] for r in licenses + data['pageInventory']),
                snapshot=digest(json.dumps([(p['sourceUrl'], p['sha256']) for p in data['pageInventory']], separators=(',', ':')).encode()))
    return data


def publish(data, *, assets=None, evidence=None):
    assets = ASSETS if assets is None else Path(assets)
    evidence = EVIDENCE if evidence is None else Path(evidence)
    if data.get('id') != IDENTIFIER or data.get('importer') != IMPORTER or data.get('pages') != 6 or not data.get('licenseText'):
        raise ValueError('Refusing an unowned, incomplete or unlicensed document')
    destination = assets / (IDENTIFIER + '.json')
    if destination.exists():
        previous = json.loads(destination.read_bytes())
        if previous.get('importer') != IMPORTER:
            raise ValueError('Preserving an asset owned by another publisher')
        if previous['pages'] > data['pages'] or len(previous['sections']) > len(data['sections']):
            raise ValueError('Refusing to reduce existing coverage')
    write(destination, data)
    old_assets, old_cache = publish_manuals.ASSETS, publish_manuals.CACHE
    try:
        # Only process-local destinations change; shared module files stay intact.
        publish_manuals.ASSETS, publish_manuals.CACHE = assets, evidence
        return publish_manuals.package_manual(destination)
    finally:
        publish_manuals.ASSETS, publish_manuals.CACHE = old_assets, old_cache


def verify_assets(source, *, assets=None, evidence=None, research=None):
    assets = ASSETS if assets is None else Path(assets)
    evidence = EVIDENCE if evidence is None else Path(evidence)
    expected = build_manual(source, Downloads(source, offline=True, folder=evidence / 'downloads', research=research))
    raw = (assets / (IDENTIFIER + '.json')).read_bytes()
    data = json.loads(raw)
    compiled = (evidence / 'compiled' / (IDENTIFIER + '.json')).read_bytes()
    if json.loads(compiled) != expected or digest(compiled) != data['fullDocumentSha256']:
        raise ValueError('Compiled document differs from the pinned original content')
    if data['schemaVersion'] != 2:
        raise ValueError('Expected schema 2 packaging')
    for key, value in expected.items():
        if key not in {'schemaVersion', 'sections'} and data.get(key) != value:
            raise ValueError('Published metadata differs from the original document: ' + key)
    recovered, ownership = [], {}
    for part in data['parts']:
        if not re.fullmatch(r'assets/manuals/parts/flowbite-tailwind-[a-f0-9]{20}\.json', part['asset']):
            raise ValueError('Invalid owned part path')
        content = (assets.parent.parent / part['asset']).read_bytes()
        if digest(content) != part['sha256']:
            raise ValueError('Distributed part integrity mismatch')
        payload = json.loads(content)
        if payload.get('schemaVersion') != 1 or payload.get('manualId') != IDENTIFIER or len(payload['sections']) != part['sections']:
            raise ValueError('Wrong part owner or section count')
        for row in payload['sections']:
            if row['id'] in ownership:
                raise ValueError('Duplicate distributed section')
            ownership[row['id']] = part['asset']
            recovered.append(row)
    if recovered != [{'id': r['id'], 'blocks': r['blocks']} for r in expected['sections']]:
        raise ValueError('Original blocks changed during packaging')
    if len(data['sections']) != len(recovered):
        raise ValueError('Navigation and content counts differ')
    for row, original in zip(data['sections'], expected['sections']):
        if any(row.get(k) != v for k, v in original.items() if k != 'blocks') or row['part'] != ownership[row['id']]:
            raise ValueError('Section attribution, navigation or part mapping changed')
    blocks = [b for row in recovered for b in row['blocks']]
    return {'schemaVersion': 1, 'verified': True, 'id': IDENTIFIER, 'pages': 6,
            'sections': len(recovered), 'parts': len(data['parts']), 'blocks': len(blocks),
            'codeBlocks': sum(b['kind'] == 'code' for b in blocks),
            'htmlCommentsInCode': sum(b['text'].count('<!--') for b in blocks if b['kind'] == 'code'),
            'characters': sum(len(b['text']) for b in blocks), 'assetSha256': digest(raw),
            'sourceRevision': REVISION, 'allOriginalBlocksPreserved': True,
            'navigationStages': dict(Counter(r['navigationStage'] for r in data['sections']))}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--offline', action='store_true')
    parser.add_argument('--verify', action='store_true')
    args = parser.parse_args()
    source = validate_config(json.loads(CONFIG.read_text(encoding='utf-8')))
    if not args.verify:
        data = build_manual(source, Downloads(source, offline=args.offline))
        publish(data)
    verified = verify_assets(source)
    write(EVIDENCE / 'verification.json', verified)
    asset = json.loads((ASSETS / (IDENTIFIER + '.json')).read_bytes())
    summary = {k: source[k] for k in ('id', 'title', 'url', 'courseIds', 'documentId', 'asset', 'license', 'publisher', 'scopeDescription', 'limitations')}
    summary.update(status='accessed', offline=True, coverage='snapshot', corpusCoverage='partial_selection',
                   sourceRevision=REVISION, version=source['version'], accessedAt=asset['accessedAt'],
                   assetSha256=verified['assetSha256'], pages=6, sectionCount=verified['sections'],
                   parts=verified['parts'], failedPages=0, pendingPages=0,
                   navigationStages=verified['navigationStages'],
                   stages=list(dict.fromkeys(p['stage'] for p in source['pages'])))
    write(EVIDENCE / 'integration.json', {'sources': [summary]})
    print(json.dumps(verified, ensure_ascii=True))


if __name__ == '__main__':
    main()
