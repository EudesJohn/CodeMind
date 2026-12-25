"""Acquire and package the rendered official Angular First App/Homes tutorial."""
from __future__ import annotations

import argparse
import hashlib
import html
from html.parser import HTMLParser
import json
from pathlib import Path
import re
import sys
from urllib.error import HTTPError
from urllib.parse import urldefrag, urljoin, urlsplit

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'documentary'))
from network import fetch
from build_manuals import write
from manual_content import extract_page, sections, VOID
import publish_manuals

ROOT = Path(__file__).resolve().parents[2]
CONFIG = Path(__file__).with_name('angular_homes_sources.json')
ASSETS = ROOT / 'app/assets/manuals'
EVIDENCE = ROOT / 'evidence/course-completion-0.11/angular-homes'
IDENTIFIER = 'angular-homes-project'
IMPORTER = 'angular-homes-rendered-html-v1'
REVISION = '37fba39d56fd05c71b39eaa5ebb3d1760863f1f9'
SITE_VERSION = '22.3.2+sha-9c3bb23'
BASE = 'https://angular.dev/tutorials/first-app'
STEP_SLUGS = ('01-hello-world', '02-Home', '03-HousingLocation', '04-interfaces',
              '05-inputs', '06-property-binding', '07-dynamic-template-values',
              '08-ngFor', '09-services', '10-routing', '11-details-page',
              '12-forms', '13-search', '14-http')
PAGE_URLS = (BASE, *(BASE + '/' + slug for slug in STEP_SLUGS))
LICENSE_URLS = ('https://angular.dev/license',
                'https://creativecommons.org/licenses/by/4.0/legalcode.txt',
                f'https://raw.githubusercontent.com/angular/angular/{REVISION}/LICENSE')
TOC_URL = f'https://api.github.com/repos/angular/angular/contents/adev/src/content/tutorials/first-app/steps?ref={REVISION}'


def validate_config(config):
    if config.get('schemaVersion') != 1 or len(config.get('sources', [])) != 1:
        raise ValueError('Expected exactly the assigned Angular Homes source')
    source = config['sources'][0]
    if (source.get('id') != IDENTIFIER or source.get('documentId') != IDENTIFIER or
            source.get('courseIds') != ['angular'] or source.get('url') != BASE or
            source.get('asset') != f'assets/manuals/{IDENTIFIER}.json' or
            source.get('siteVersion') != SITE_VERSION or
            source.get('repositoryRevision') != REVISION or source.get('status') != 'approved'):
        raise ValueError('Refusing an unassigned identity, asset or version')
    if tuple(p['url'] for p in source['pages']) != PAGE_URLS:
        raise ValueError('The reviewed sequence is the introduction and fourteen ordered lessons')
    if tuple(p['url'] for p in source['licenses']) != LICENSE_URLS:
        raise ValueError('The published code licence, documentation licence and repository evidence are required')
    if TOC_URL not in {r['url'] for r in source['supportingEvidence']}:
        raise ValueError('Missing fixed-revision sequence evidence')
    for record in [*source['pages'], *source['licenses'], *source['supportingEvidence']]:
        if not re.fullmatch(r'[a-f0-9]{64}', record.get('sha256', '')) or record.get('bytes', 0) <= 0:
            raise ValueError('Every original requires a reviewed byte size and SHA-256')
        parsed = urlsplit(record['url'])
        if parsed.hostname not in {'angular.dev', 'raw.githubusercontent.com', 'api.github.com', 'creativecommons.org'}:
            raise ValueError('Source outside the fixed host allowlist')
    return source


def digest(raw):
    return hashlib.sha256(raw).hexdigest()


class Downloads:
    """Cache complete byte responses and privacy-safe receipts, with exact URLs."""
    def __init__(self, reviewed, *, offline=False, folder=None):
        self.reviewed = {r['url']: r for r in reviewed}
        self.offline = offline
        self.folder = EVIDENCE / 'downloads' if folder is None else Path(folder)

    def get(self, url):
        parsed = urlsplit(url)
        if (url not in self.reviewed or parsed.scheme != 'https' or parsed.username or
                parsed.password or parsed.port not in {None, 443} or
                parsed.fragment or '\\' in url or any(ord(c) < 33 or ord(c) == 127 for c in url)):
            raise ValueError('URL outside the exact reviewed HTTPS selection')
        key = digest(url.encode())
        body_path, receipt_path = self.folder / (key + '.body'), self.folder / (key + '.json')
        expected = self.reviewed[url]
        if body_path.exists() or receipt_path.exists():
            if not body_path.is_file() or not receipt_path.is_file():
                raise ValueError('Incomplete cached original response')
            raw = body_path.read_bytes()
            receipt = json.loads(receipt_path.read_text(encoding='utf-8'))
            if (receipt.get('requestedUrl') != url or receipt.get('url') != url or
                    receipt.get('httpStatus') != 200 or receipt.get('sha256') != digest(raw) or
                    receipt.get('bytes') != len(raw) or not receipt.get('accessedAt') or
                    receipt.get('route') != 'configured_proxy' or
                    receipt.get('requireProxy') is not True or receipt.get('tlsVerification') is not True):
                raise ValueError('Cached original failed its integrity or transport check')
        else:
            if self.offline:
                raise ValueError('Original absent from offline cache')
            try:
                response = fetch(url, {parsed.hostname}, require_proxy=True, limit=2 * 1024 * 1024)
            except HTTPError as error:
                raise ValueError('Source request failed: HTTP ' + str(error.code)) from None
            except Exception as error:
                raise ValueError('Source request failed: ' + type(error).__name__) from None
            raw = response.body
            if response.url != url or response.redirects or response.route != 'configured_proxy':
                raise ValueError('Unexpected source redirection or transport')
            receipt = {'requestedUrl': url, 'url': response.url, 'httpStatus': 200,
                       'bytes': len(raw), 'sha256': digest(raw), 'accessedAt': response.accessed_at,
                       'contentType': response.content_type, 'charset': response.charset,
                       'route': response.route, 'requireProxy': True, 'tlsVerification': True,
                       'headers': response.headers, 'redirects': response.redirects,
                       'bodyFile': key + '.body'}
            self.folder.mkdir(parents=True, exist_ok=True)
            body_path.write_bytes(raw)
            write(receipt_path, receipt)
        if expected.get('sha256') and (digest(raw) != expected['sha256'] or len(raw) != expected['bytes']):
            raise ValueError('Original differs from the reviewed snapshot')
        return raw, receipt

    def text(self, url):
        raw, receipt = self.get(url)
        return raw.decode(receipt['charset']), receipt


def reviewed_records(source):
    return [*source['pages'], *source['licenses'], *source['supportingEvidence']]


class MainEnvelope(HTMLParser):
    """Expose only the rendered article to the existing manual extractor.

    Article headers and reference-pill navs contain real documentary text. Their
    wrappers become divs so ManualParser's site-chrome filter keeps that text.
    No code/text nodes are reserialized or normalized here.
    """
    def __init__(self, url):
        super().__init__(convert_charrefs=False)
        self.url = url
        self.active = False
        self.main_count = 0
        self.parts = []
        self.canonical = None
        self.version = None
        self.unknown_directives = set()
        self.images = []
        self.raw_links = []

    def handle_starttag(self, tag, attrs):
        attr = dict(attrs)
        if tag == 'adev-root':
            self.version = attr.get('ng-version')
        if tag == 'link' and attr.get('rel') == 'canonical':
            self.canonical = attr.get('href')
        if tag == 'main':
            if self.active:
                raise ValueError('Nested main element')
            self.main_count += 1
            self.active = True
        if not self.active:
            return
        if tag.startswith('docs-') and tag not in {'docs-icon', 'docs-breadcrumb'}:
            self.unknown_directives.add(tag)
        raw = self.get_starttag_text()
        if tag in {'header', 'nav'}:
            raw = re.sub(r'^<\s*' + tag + r'\b', '<div', raw, count=1)
        if tag == 'a' and attr.get('href'):
            href = attr['href']
            # Angular's router treats bare documentation paths as app-root
            # paths. Preserve the original href separately as evidence.
            resolved = urljoin(self.url if href.startswith(('#', '.')) else 'https://angular.dev/', href)
            self.raw_links.append({'href': href, 'url': resolved})
            raw = re.sub(r'\bhref\s*=\s*(["\']).*?\1',
                         lambda _: 'href="' + html.escape(resolved, quote=True) + '"', raw, count=1)
        if tag == 'img':
            self.images.append({'url': urljoin('https://angular.dev/', attr.get('src', '')),
                                'alt': attr.get('alt', ''), 'embedded': False})
        self.parts.append(raw)

    def handle_startendtag(self, tag, attrs):
        self.handle_starttag(tag, attrs)
        if tag not in VOID:
            self.handle_endtag(tag)

    def handle_endtag(self, tag):
        if self.active:
            self.parts.append('</' + ('div' if tag in {'header', 'nav'} else tag) + '>')
        if tag == 'main':
            self.active = False

    def handle_data(self, data):
        if self.active:
            self.parts.append(data)

    def handle_entityref(self, name):
        if self.active:
            self.parts.append('&' + name + ';')

    def handle_charref(self, name):
        if self.active:
            self.parts.append('&#' + name + ';')

    def handle_comment(self, data):
        if self.active:
            self.parts.append('<!--' + data + '-->')


class VisibleText(HTMLParser):
    def __init__(self):
        super().__init__(convert_charrefs=True)
        self.skip = 0
        self.parts = []

    def handle_starttag(self, tag, attrs):
        if tag in {'script', 'style'}:
            self.skip += 1

    def handle_endtag(self, tag):
        if tag in {'script', 'style'}:
            self.skip -= 1

    def handle_data(self, data):
        if not self.skip:
            self.parts.append(data)


def rendered_page(text, url):
    envelope = MainEnvelope(url)
    envelope.feed(text)
    if envelope.main_count != 1 or envelope.active or envelope.canonical != url or envelope.version != SITE_VERSION:
        raise ValueError('Expected one rendered article with the reviewed canonical URL and site version')
    if envelope.unknown_directives:
        raise ValueError('Unresolved documentation directives: ' + ', '.join(sorted(envelope.unknown_directives)))
    result = extract_page(''.join(envelope.parts), url)
    blocks = result['blocks']
    if not blocks or blocks[0]['kind'] != 'heading' or blocks[0].get('depth') != 1:
        raise ValueError('Rendered article lacks its original page heading')
    result.update(title=blocks[0]['text'], siteVersion=envelope.version,
                  canonicalUrl=envelope.canonical, sourceLinks=envelope.raw_links,
                  mediaReferences=envelope.images, unresolvedDirectives=[])
    return result


def build_manual(source, downloads):
    evidence = []
    for record in source['supportingEvidence']:
        raw, receipt = downloads.get(record['url'])
        evidence.append({**receipt, 'role': record['role']})
        if record['url'] == TOC_URL:
            listing = json.loads(raw)
            if tuple(r['name'] for r in listing if r['type'] == 'dir') != STEP_SLUGS:
                raise ValueError('Pinned repository sequence differs from the reviewed lessons')
    licenses = []
    site_text = None
    for record in source['licenses']:
        text, receipt = downloads.text(record['url'])
        if record['url'] == LICENSE_URLS[0]:
            site_text = text
            visible = VisibleText()
            visible.feed(text)
            visible_text = ' '.join(' '.join(visible.parts).split())
            notice = re.search(r'Super-powered by Google .*?Built by Angular at v[^ ]+\.', visible_text)
            if not notice or not all(marker in notice[0] for marker in
                                     ('Code licensed under an MIT-style License', 'Documentation licensed under CC BY 4.0', SITE_VERSION)):
                raise ValueError('Separate published documentation/code licence grants not confirmed')
            original = rendered_page(text, record['url'])
            text = '\n\n'.join(b['text'] for b in original['blocks'])
            if not all(marker in text for marker in ('The MIT License', 'Copyright (c) 2010-2026 Google LLC.',
                                                      'Permission is hereby granted', 'THE SOFTWARE IS PROVIDED')):
                raise ValueError('Incomplete published MIT licence')
            licenses.append({**receipt, 'role': 'published-documentation-and-code-grants', 'text': notice[0]})
        if not all(marker in text for marker in record['markers']):
            raise ValueError('Required complete licence text or notice is absent')
        licenses.append({**receipt, 'role': record['role'], 'text': text})
    if site_text is None:
        raise ValueError('Missing published licence evidence')
    data = {k: source[k] for k in ('id', 'title', 'url', 'publisher', 'language', 'license',
                                  'version', 'attribution', 'scopeDescription', 'limitations')}
    data.update(schemaVersion=1, importer=IMPORTER, siteVersion=SITE_VERSION,
                sourceRevision=SITE_VERSION, repositoryRevision=REVISION,
                repositoryEvidencePurpose='Sequence and repository licence corroboration only; this commit is not asserted to be the deployed site revision.',
                licenseUrl=LICENSE_URLS[0], licenseText='\n\n'.join(r['text'] for r in licenses),
                licenseEvidence=licenses, supportingEvidence=evidence, pages=15,
                pageInventory=[], sections=[], failedPages=[], pendingPages=[],
                coverage='snapshot', corpusCoverage='complete_first_app_instructions',
                navigationStages=['practice'], scopes=list(PAGE_URLS),
                fullDocumentEvidence=f'evidence/course-completion-0.11/angular-homes/compiled/{IDENTIFIER}.json',
                modifications='Extraction du HTML officiel rendu avec manual_content.extract_page et sections. Enveloppes header/nav internes exposées pour conserver titres et références. Espaces de prose normalisés par l’extracteur ; texte décodé des pre conservé littéralement. Liens documentaires relatifs résolus à la racine Angular avec href original conservé. Aucun code exécuté, aucune traduction ni synthèse.',
                directivePolicy='Le site a déjà rendu les consignes et les includes. Tout élément docs-* encore actif, sauf icône/fil d’Ariane décoratifs, bloque cet import. Les directives source ne sont ni supprimées ni déclarées résolues par cet outil.',
                rights={'prose': 'CC-BY-4.0, grant on the acquired published Angular site',
                        'code': 'MIT, published site licence and full notice preserved',
                        'repository': 'MIT evidence retained for the fixed commit; not substituted for the published prose grant'},
                externalResources={'projectArchiveEmbedded': False, 'npmDependenciesEmbedded': False,
                                   'imagesEmbedded': False, 'videosEmbedded': False, 'projectExecuted': False})
    for order, record in enumerate(source['pages']):
        text, receipt = downloads.text(record['url'])
        original = rendered_page(text, record['url'])
        if extract_page(text, record['url'])['title'] != record['title'] + ' • Angular':
            raise ValueError('Unexpected published page title')
        prose = sum(len(b['text']) for b in original['blocks'] if b['kind'] == 'text')
        code_count = sum(b['kind'] == 'code' for b in original['blocks'])
        if prose < 250 or (order and not code_count):
            raise ValueError('Rendered page lacks substantive original instructions or examples')
        full = extract_page(text, record['url'])
        next_links = {r['url'] for r in full['navigationLinks'] if r['title'] == 'chevron_right' and r['url'].startswith(BASE)}
        previous_links = {r['url'] for r in full['navigationLinks'] if r['title'] == 'chevron_left' and r['url'].startswith(BASE)}
        if next_links != ({PAGE_URLS[order + 1]} if order + 1 < len(PAGE_URLS) else set()):
            raise ValueError('Official next-lesson navigation differs from the sequence')
        if previous_links != ({PAGE_URLS[order - 1]} if order > 1 else set()):
            raise ValueError('Official previous-lesson navigation differs from the sequence')
        rows = sections(IDENTIFIER, record['url'], original['blocks'])
        stage = f'{order:02d} · {original["title"]}'
        for row in rows:
            row.update(manualId=IDENTIFIER, stage=stage, navigationStage='practice',
                       sourcePageUrl=record['url'], pageOrder=order, siteVersion=SITE_VERSION)
        data['sections'].extend(rows)
        data['pageInventory'].append({**receipt, 'status': 'integrated', 'title': original['title'],
                                      'pageOrder': order, 'stage': stage, 'navigationStage': 'practice',
                                      'sections': len(rows), 'blocks': len(original['blocks']),
                                      'codeBlocks': code_count, 'siteVersion': SITE_VERSION,
                                      'links': original['links'], 'sourceLinks': original['sourceLinks'],
                                      'mediaReferences': original['mediaReferences'],
                                      'previousPages': sorted(previous_links), 'nextPages': sorted(next_links),
                                      'unresolvedDirectives': []})
    if len({r['id'] for r in data['sections']}) != len(data['sections']):
        raise ValueError('Duplicate section identities')
    all_receipts = [*licenses, *evidence, *data['pageInventory']]
    data.update(accessedAt=max(r['accessedAt'] for r in all_receipts),
                snapshot=digest(json.dumps([(r['requestedUrl'], r['sha256']) for r in all_receipts],
                                           separators=(',', ':')).encode()))
    return data


def publish(data, *, assets=None, evidence=None):
    assets = ASSETS if assets is None else Path(assets)
    evidence = EVIDENCE if evidence is None else Path(evidence)
    if (data.get('id') != IDENTIFIER or data.get('importer') != IMPORTER or data.get('pages') != 15 or
            not data.get('licenseText') or not data.get('sections') or data.get('failedPages') or data.get('pendingPages')):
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
        publish_manuals.ASSETS, publish_manuals.CACHE = assets, evidence
        return publish_manuals.package_manual(destination)
    finally:
        publish_manuals.ASSETS, publish_manuals.CACHE = old_assets, old_cache


def verify_assets(source, *, assets=None, evidence=None, cache=None):
    assets = ASSETS if assets is None else Path(assets)
    evidence = EVIDENCE if evidence is None else Path(evidence)
    downloads = Downloads(reviewed_records(source), offline=True,
                          folder=evidence / 'downloads' if cache is None else cache)
    expected = build_manual(source, downloads)
    raw = (assets / (IDENTIFIER + '.json')).read_bytes()
    data = json.loads(raw)
    compiled = (evidence / 'compiled' / (IDENTIFIER + '.json')).read_bytes()
    if json.loads(compiled) != expected or digest(compiled) != data.get('fullDocumentSha256'):
        raise ValueError('Compiled document differs from the cached original instructions')
    if data.get('schemaVersion') != 2:
        raise ValueError('Expected schema 2 packaging')
    for key, value in expected.items():
        if key not in {'schemaVersion', 'sections'} and data.get(key) != value:
            raise ValueError('Published metadata differs from the original: ' + key)
    recovered, ownership = [], {}
    for part in data['parts']:
        if not re.fullmatch(r'assets/manuals/parts/angular-homes-project-[a-f0-9]{20}\.json', part['asset']):
            raise ValueError('Invalid owned part path')
        content = (assets.parent.parent / part['asset']).read_bytes()
        if digest(content) != part['sha256']:
            raise ValueError('Distributed part integrity mismatch')
        payload = json.loads(content)
        if (payload.get('schemaVersion') != 1 or payload.get('manualId') != IDENTIFIER or
                len(payload['sections']) != part['sections']):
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
            raise ValueError('Section attribution, order or part mapping changed')
    blocks = [b for r in recovered for b in r['blocks']]
    return {'schemaVersion': 1, 'verified': True, 'id': IDENTIFIER, 'pages': 15,
            'sections': len(recovered), 'parts': len(data['parts']), 'blocks': len(blocks),
            'codeBlocks': sum(b['kind'] == 'code' for b in blocks),
            'characters': sum(len(b['text']) for b in blocks), 'assetSha256': digest(raw),
            'siteVersion': SITE_VERSION, 'repositoryRevision': REVISION,
            'allOriginalBlocksPreserved': True, 'reconstructedOffline': True,
            'unresolvedDirectives': [], 'failedPages': [], 'pendingPages': [],
            'projectInstructionsScope': BASE + '/',
            'projectInstructionSections': sum(urldefrag(r['url'])[0].startswith(BASE + '/') for r in data['sections']),
            'introductionSections': sum(urldefrag(r['url'])[0] == BASE for r in data['sections']),
            'externalResources': data['externalResources']}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--offline', action='store_true')
    parser.add_argument('--verify', action='store_true')
    args = parser.parse_args()
    source = validate_config(json.loads(CONFIG.read_text(encoding='utf-8')))
    if not args.verify:
        data = build_manual(source, Downloads(reviewed_records(source), offline=args.offline))
        publish(data)
    verification = verify_assets(source)
    write(EVIDENCE / 'verification.json', verification)
    asset = json.loads((ASSETS / (IDENTIFIER + '.json')).read_bytes())
    summary = {k: source[k] for k in ('id', 'title', 'url', 'courseIds', 'documentId', 'asset',
                                     'license', 'publisher', 'scopeDescription', 'limitations')}
    summary.update(status='accessed', offline=True, coverage='snapshot',
                   corpusCoverage='complete_first_app_instructions', siteVersion=SITE_VERSION,
                   repositoryRevision=REVISION, version=source['version'],
                   accessedAt=asset['accessedAt'], assetSha256=verification['assetSha256'], pages=15,
                   sectionCount=verification['sections'], parts=verification['parts'],
                   failedPages=0, pendingPages=0)
    write(EVIDENCE / 'integration.json', {'schemaVersion': 1, 'sources': [summary],
          'projectSelection': {'courseId': 'angular', 'projectId': 'first-app',
                               'notesKey': 'manual-project:angular:first-app',
                               'url': BASE, 'source': IDENTIFIER, 'scope': BASE + '/',
                               'instructionSectionIds': [r['id'] for r in asset['sections'] if urldefrag(r['url'])[0].startswith(BASE + '/')],
                               'setupSectionIds': [r['id'] for r in asset['sections'] if urldefrag(r['url'])[0] == BASE]},
          'sharedFilesWritten': False})
    print(json.dumps(verification, ensure_ascii=True))


if __name__ == '__main__':
    main()
