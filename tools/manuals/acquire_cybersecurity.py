"""Acquire the pinned OWASP WSTG without touching shared registries or indexes.

Only the existing cybersecurity source IDs may be published. Original responses,
compiled text and integration evidence belong to this agent's evidence folder.
No example, command, link target or third-party testing service is executed.
"""
from __future__ import annotations

import argparse
from concurrent.futures import ThreadPoolExecutor
import hashlib
import json
from pathlib import Path, PurePosixPath
import posixpath
import re
import sys
from urllib.error import HTTPError
from urllib.parse import quote, unquote, urlsplit

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'documentary'))
from network import fetch
from build_manuals import write
from manual_content import sections
import publish_manuals as publication

ROOT = Path(__file__).resolve().parents[2]
CONFIG = Path(__file__).with_name('cybersecurity_sources.json')
EVIDENCE = ROOT / 'evidence/parallel-0.10/cybersecurity'
ASSETS = ROOT / 'app/assets/manuals'
REVISION = 'dd33419e10edb22b78d89325a6c2aad9f184e3a2'
RAW_BASE = 'https://raw.githubusercontent.com/OWASP/wstg/' + REVISION + '/'
OWN_IDS = frozenset({'owasp-web', 'nist-csf'})
PUBLIC_BASE = 'https://owasp.org/www-project-web-security-testing-guide/v42/'
HEADING = re.compile(r'^ {0,3}(#{1,6})[ \t]+(.+?)(?:[ \t]+#+[ \t]*)?$')
FENCE = re.compile(r'^ {0,3}(`{3,}|~{3,})([^\r\n]*)$')
INTRO_GROUPS = {
    'The OWASP Testing Project': 'start',
    'Principles of Testing': 'foundations',
    'Testing Techniques Explained': 'practice',
    'Manual Inspections and Reviews': 'practice',
    'Threat Modeling': 'practice',
    'Source Code Review': 'practice',
    'Penetration Testing': 'practice',
    'The Need for a Balanced Approach': 'foundations',
    'Deriving Security Test Requirements': 'practice',
    'Security Tests Integrated in Development and Testing Workflows': 'practice',
    'Security Test Data Analysis and Reporting': 'practice',
    'References': 'reference',
}


def source_url(path):
    candidate = PurePosixPath(path)
    if (not path or candidate.is_absolute() or '..' in candidate.parts or '\\' in path
            or any(ord(char) < 32 for char in path)):
        raise ValueError('Unsafe repository source path')
    return RAW_BASE + quote(path, safe='/')


class CachedTransport:
    def __init__(self, *, offline=False, folder=None):
        self.offline = offline
        self.folder = Path(folder) if folder is not None else EVIDENCE / 'cache'

    def get(self, url):
        parsed = urlsplit(url)
        if (not url.startswith(RAW_BASE) or parsed.hostname != 'raw.githubusercontent.com'
                or parsed.scheme != 'https' or parsed.username or parsed.password
                or parsed.port not in {None, 443} or parsed.query or parsed.fragment
                or '\\' in url or any(ord(char) < 33 or ord(char) == 127 for char in url)):
            raise ValueError('Source outside the pinned HTTPS documentary scope')
        decoded = unquote(parsed.path.removeprefix('/OWASP/wstg/' + REVISION + '/'))
        if source_url(decoded) != url:
            raise ValueError('Noncanonical pinned repository URL')
        key = hashlib.sha256(url.encode('utf-8')).hexdigest()
        body_path = self.folder / (key + '.body')
        metadata_path = self.folder / (key + '.json')
        if body_path.exists() or metadata_path.exists():
            if not body_path.exists() or not metadata_path.exists():
                raise ValueError('Incomplete original response cache')
            body = body_path.read_bytes()
            metadata = json.loads(metadata_path.read_text(encoding='utf-8'))
            if (metadata.get('requestedUrl') != url or metadata.get('url') != url
                    or metadata.get('sha256') != hashlib.sha256(body).hexdigest()
                    or metadata.get('bytes') != len(body)
                    or metadata.get('route') != 'configured_proxy'):
                raise ValueError('Cached original failed its integrity check')
            return body, metadata
        if self.offline:
            raise ValueError('Original response absent from the offline cache')
        try:
            response = fetch(url, {'raw.githubusercontent.com'}, require_proxy=True,
                             limit=8 * 1024 * 1024)
        except HTTPError as error:
            raise ValueError('Documentary request returned HTTP ' + str(error.code)) from None
        except Exception as error:
            # Proxy exceptions can contain credentials. Never print their text.
            raise ValueError('Documentary request failed (' + type(error).__name__ + ')') from None
        if response.url != url or response.route != 'configured_proxy':
            raise ValueError('Unexpected source redirect or network route')
        if hashlib.sha256(response.body).hexdigest() != response.sha256:
            raise ValueError('Downloaded original failed its integrity check')
        metadata = {
            'requestedUrl': url, 'url': response.url, 'sha256': response.sha256,
            'bytes': len(response.body), 'accessedAt': response.accessed_at,
            'contentType': response.content_type, 'charset': response.charset,
            'route': response.route, 'headers': response.headers,
            'redirects': response.redirects,
        }
        body_path.parent.mkdir(parents=True, exist_ok=True)
        temporary = body_path.with_suffix('.body.tmp')
        temporary.write_bytes(response.body)
        temporary.replace(body_path)
        write(metadata_path, metadata)
        return response.body, metadata

    def text(self, url):
        body, metadata = self.get(url)
        return body.decode(metadata['charset']), metadata


def probe(paths, transport):
    def one(path):
        try:
            text, metadata = transport.text(source_url(path))
            return {'path': path, **metadata, 'preview': text[:24000], 'status': 'accessed'}
        except ValueError as error:
            return {'path': path, 'status': 'unavailable', 'reason': str(error)}
    with ThreadPoolExecutor(max_workers=3) as pool:
        rows = list(pool.map(one, paths))
    write(EVIDENCE / 'discovery.json', rows)
    print(json.dumps(rows, ensure_ascii=True), flush=True)


def validate_config(config):
    sources = config.get('sources', [])
    if len(sources) != 2 or {row['id'] for row in sources} != OWN_IDS:
        raise ValueError('Only the two existing cybersecurity source IDs are allowed')
    registry = json.loads((ROOT / 'docs/manuals/sources.json').read_text(encoding='utf-8'))
    course = next(row for row in registry['courses'] if row['id'] == 'cybersecurity')
    if not OWN_IDS <= {entry[0] for entry in course['sources']}:
        raise ValueError('Cybersecurity source IDs absent from the shared registry')
    for source in sources:
        if source.get('courseIds') != ['cybersecurity'] or source.get('documentId') != source['id']:
            raise ValueError('Unexpected course or document owner')
        if source['id'] == 'nist-csf':
            if (source['status'] != 'link_only' or source.get('offline') is not False
                    or source.get('asset') or not source.get('reason')):
                raise ValueError('The unacquired NIST source must remain link-only')
            continue
        if (source['status'] != 'approved' or source.get('revision') != REVISION
                or source.get('license') != 'CC-BY-SA-4.0'
                or source.get('adapterLicense') != 'CC-BY-SA-4.0'
                or source.get('asset') != 'assets/manuals/owasp-web.json'
                or source.get('url') != PUBLIC_BASE
                or not source.get('attribution') or not source.get('limitations')):
            raise ValueError('The WSTG snapshot needs its reviewed revision, scope and licence')
        for record in [*source['licenses'], source['tableOfContents']]:
            source_url(record['path'])
            if not re.fullmatch('[0-9a-f]{64}', record.get('sha256', '')):
                raise ValueError('Expected evidence checksum missing')


def pages_from_toc(text):
    """Follow first appearances in the original TOC; never alphabetize pages."""
    result = [{'path': 'document/README.md', 'title': 'Table of Contents',
               'stage': 'Table of Contents', 'tocPosition': 0}]
    seen = {'document/README.md'}
    stage = ''
    top_level = ''
    for line_number, line in enumerate(text.splitlines(), 1):
        heading = HEADING.fullmatch(line)
        if not heading or '[' not in line:
            continue
        match = re.fullmatch(r'(.*?)\[([^\]]+)\]\(([^)]+)\)', heading[2])
        if not match:
            raise ValueError('Unsupported original table-of-contents entry')
        number, title, target = match.groups()
        parsed = urlsplit(target)
        if (parsed.scheme or parsed.netloc or parsed.query or not parsed.path
                or '\\' in target or any(ord(char) < 33 for char in target)):
            raise ValueError('TOC entry outside the local documentary scope')
        path = posixpath.normpath('document/' + unquote(parsed.path))
        if parsed.path.endswith('/'):
            path += '/README.md'
        if not path.startswith('document/') or not path.endswith('.md'):
            raise ValueError('TOC entry leaves the reviewed Markdown tree')
        source_url(path)
        if len(heading[1]) == 2:
            stage = top_level = (number + title).strip()
        elif top_level.startswith('4.') and len(heading[1]) == 3:
            stage = (number + title).strip()
        if path not in seen:
            if not stage:
                raise ValueError('TOC entry has no original chapter group')
            result.append({'path': path, 'title': title, 'stage': stage,
                           'tocPosition': len(result), 'tocLine': line_number})
            seen.add(path)
    if len(result) < 2:
        raise ValueError('Empty original WSTG table of contents')
    return result


def public_url(path):
    source_url(path)
    if not path.startswith('document/') or not path.endswith('.md'):
        raise ValueError('Not a document page')
    suffix = path.removeprefix('document/')
    if suffix.endswith('README.md'):
        suffix = suffix.removesuffix('README.md')
    else:
        suffix = suffix.removesuffix('.md') + '.html'
    return PUBLIC_BASE + quote(suffix, safe='/')


def wstg_blocks(text):
    """Read headings and fences, retaining all prose and code HTML comments.

    The generic Markdown reader strips HTML comments before reading fences.
    WSTG uses comments as actual test data, so it needs a conservative reader.
    Source line spans let verification account for every original nonblank line.
    """
    lines = text.splitlines()
    blocks, paragraph = [], []
    paragraph_start = None
    anchor, anchors = '', {}
    index = 0

    def flush():
        nonlocal paragraph_start
        if paragraph:
            blocks.append({'kind': 'text', 'text': '\n'.join(paragraph), 'anchor': anchor,
                           'sourceLines': [paragraph_start + 1, paragraph_start + len(paragraph)]})
            paragraph.clear()
            paragraph_start = None

    while index < len(lines):
        line = lines[index]
        opening = FENCE.fullmatch(line)
        if opening and not (opening[1][0] == '`' and '`' in opening[2]):
            flush()
            fence = opening[1]
            start = index
            code = []
            index += 1
            while index < len(lines):
                closing = FENCE.fullmatch(lines[index])
                if (closing and closing[1][0] == fence[0]
                        and len(closing[1]) >= len(fence) and not closing[2].strip()):
                    break
                code.append(lines[index])
                index += 1
            if index == len(lines):
                raise ValueError('Unterminated Markdown code fence at line ' + str(start + 1))
            blocks.append({'kind': 'code', 'text': '\n'.join(code) + '\n', 'anchor': anchor,
                           'sourceLines': [start + 1, index + 1],
                           'language': opening[2].strip()})
        else:
            heading = HEADING.fullmatch(line)
            if heading:
                flush()
                title = heading[2]
                base = re.sub(r'[^\w\s-]', '', title.lower()).replace(' ', '-')
                occurrence = anchors.get(base, 0)
                anchors[base] = occurrence + 1
                anchor = base + ('-' + str(occurrence) if occurrence else '')
                blocks.append({'kind': 'heading', 'text': title, 'depth': len(heading[1]),
                               'anchor': anchor, 'sourceLines': [index + 1, index + 1]})
            elif not line.strip():
                flush()
            else:
                if paragraph_start is None:
                    paragraph_start = index
                paragraph.append(line)
        index += 1
    flush()
    return blocks


def read_licenses(source, transport):
    evidence = []
    for item in source['licenses']:
        text, metadata = transport.text(source_url(item['path']))
        if metadata['sha256'] != item['sha256'] or not all(value in text for value in item['markers']):
            raise ValueError('WSTG documentary licence not confirmed')
        evidence.append({**metadata, 'path': item['path'], 'text': text})
    return evidence


def navigation_stages(path, records):
    """Add reviewed navigation hints without moving or changing any passage."""
    if path in {'document/README.md', 'document/0-Foreword/README.md',
                'document/1-Frontispiece/README.md'}:
        group = 'start'
    elif path == 'document/2-Introduction/README.md':
        group = 'start'
    elif path.startswith('document/6-Appendix/'):
        group = 'reference'
    elif (path.startswith('document/3-The_OWASP_Testing_Framework/')
          or path.startswith('document/4-Web_Application_Security_Testing/')
          or path == 'document/5-Reporting/README.md'):
        group = 'practice'
    else:
        raise ValueError('Unreviewed WSTG navigation page')
    for row in records:
        if path == 'document/2-Introduction/README.md':
            heading = row['blocks'][0]
            if heading['kind'] == 'heading' and heading['depth'] == 2:
                if row['title'] not in INTRO_GROUPS:
                    raise ValueError('Unreviewed WSTG introductory section')
                group = INTRO_GROUPS[row['title']]
        row['navigationStage'] = group
    return records


def package_owned(path):
    # package_manual writes its schema-1 original into CACHE/compiled. Keep that
    # evidence in this agent's scope while reusing the common publication format.
    original_cache, original_assets = publication.CACHE, publication.ASSETS
    publication.CACHE, publication.ASSETS = EVIDENCE, ASSETS
    try:
        return publication.package_manual(path)
    finally:
        publication.CACHE, publication.ASSETS = original_cache, original_assets


def acquire_manual(source, transport, *, workers=4):
    if source['id'] != 'owasp-web':
        raise ValueError('Only owasp-web may become a bundled manual')
    licenses = read_licenses(source, transport)
    toc, toc_metadata = transport.text(source_url(source['tableOfContents']['path']))
    if toc_metadata['sha256'] != source['tableOfContents']['sha256']:
        raise ValueError('The original WSTG TOC checksum changed')
    pages = pages_from_toc(toc)

    def read_page(page):
        text, metadata = transport.text(source_url(page['path']))
        blocks = wstg_blocks(text)
        if not blocks or not any(row['kind'] == 'heading' for row in blocks):
            raise ValueError('Unreadable original WSTG page: ' + page['path'])
        url = public_url(page['path'])
        identifiers = list(dict.fromkeys(re.findall(r'\bWSTG-[A-Z]{4}-\d{2}\b', text)))
        versioned = [value.replace('WSTG-', 'WSTG-v42-', 1) for value in identifiers]
        records = [{**row, 'manualId': source['id'], 'stage': page['stage'],
                    'sourcePath': page['path'], 'tocPosition': page['tocPosition'],
                    'wstgIds': identifiers, 'versionedWstgIds': versioned}
                   for row in sections(source['id'], url, blocks)]
        navigation_stages(page['path'], records)
        inventory = {**page, **metadata, 'url': url, 'sourceUrl': metadata['requestedUrl'],
                     'repositoryUrl': 'https://github.com/OWASP/wstg/blob/' + REVISION + '/' + quote(page['path'], safe='/'),
                     'status': 'integrated', 'sections': len(records), 'blocks': len(blocks),
                     'characters': sum(len(row['text']) for row in blocks),
                     'codeBlocks': sum(row['kind'] == 'code' for row in blocks),
                     'wstgIds': identifiers, 'versionedWstgIds': versioned}
        return records, inventory

    # map preserves the TOC sequence independently of response completion time.
    with ThreadPoolExecutor(max_workers=workers) as pool:
        responses = list(pool.map(read_page, pages))
    records = [record for page_records, _ in responses for record in page_records]
    inventory = [item for _, item in responses]
    if not records or len({row['id'] for row in records}) != len(records):
        raise ValueError('Empty WSTG import or duplicate section identity')
    data = {
        'schemaVersion': 1, 'id': source['id'], 'title': source['title'], 'url': source['url'],
        'publisher': source['publisher'], 'language': source['language'],
        'license': source['license'], 'licenseUrl': source['licenseUrl'],
        'licenseText': licenses[0]['text'], 'licenseEvidence': licenses,
        'adapterLicense': source['adapterLicense'], 'attribution': source['attribution'],
        'sourceRevision': REVISION, 'version': source['version'],
        'snapshot': hashlib.sha256(json.dumps(records, ensure_ascii=False, separators=(',', ':')).encode('utf-8')).hexdigest(),
        'accessedAt': max(row['accessedAt'] for row in licenses + inventory),
        'pages': len(inventory), 'pageInventory': inventory, 'sections': records,
        'failedPages': [], 'pendingPages': [], 'tableOfContents': toc_metadata,
        'scopeDescription': source['scopeDescription'], 'scopes': [RAW_BASE + 'document/', PUBLIC_BASE],
        'limitations': source['limitations'], 'modifications': source['modifications'],
        'excludedPages': [
            {'scope': 'Non-Markdown assets, images and external link targets',
             'reason': 'Conservative text-only documentary import; references remain in the original text.'},
            {'scope': 'NIST CSF and other cybersecurity domains',
             'reason': 'Not acquired by this WSTG-only import.'},
        ],
        'compiledEvidence': 'evidence/parallel-0.10/cybersecurity/compiled/owasp-web.json',
    }
    path = ASSETS / (source['id'] + '.json')
    if path.exists():
        previous = json.loads(path.read_text(encoding='utf-8'))
        if previous.get('id') != source['id'] or previous.get('sourceRevision') != REVISION:
            raise ValueError('Refusing to overwrite a pre-existing unowned manual')
    write(path, data)
    data, digest = package_owned(path)
    summary = {
        'id': source['id'], 'documentId': source['id'], 'title': source['title'],
        'courseIds': source['courseIds'], 'url': source['url'], 'status': 'accessed',
        'offline': True, 'asset': source['asset'], 'assetSha256': digest,
        'coverage': 'snapshot', 'license': source['license'], 'licenseUrl': source['licenseUrl'],
        'publisher': source['publisher'], 'sourceRevision': REVISION, 'version': source['version'],
        'snapshot': data['snapshot'], 'accessedAt': data['accessedAt'], 'pages': data['pages'],
        'sectionCount': len(records), 'parts': len(data['parts']),
        'characters': sum(row['characters'] for row in inventory),
        'codeBlocks': sum(row['codeBlocks'] for row in inventory),
        'failedPages': 0, 'pendingPages': 0, 'scopeDescription': source['scopeDescription'],
        'limitations': source['limitations'],
        'stages': list(dict.fromkeys(row['stage'] for row in records)),
    }
    write(EVIDENCE / 'owasp-web.json', summary)
    return summary


def acquire(config, transport, *, workers=4):
    validate_config(config)
    source = next(row for row in config['sources'] if row['id'] == 'owasp-web')
    summary = acquire_manual(source, transport, workers=workers)
    nist = next(row for row in config['sources'] if row['id'] == 'nist-csf')
    nist_summary = {key: value for key, value in nist.items() if key != 'unacquiredUrl'}
    # This records a known gap; it does not claim a new network consultation.
    nist_summary['status'] = 'not_acquired'
    write(EVIDENCE / 'nist-csf.json', nist_summary)
    report = {
        'schemaVersion': 1,
        'policy': 'Integration proposal for the parent only; central manifest, index, coverage and foundations are unchanged.',
        'sources': [summary, nist_summary],
    }
    write(EVIDENCE / 'integration.json', report)
    print(json.dumps({key: summary[key] for key in (
        'id', 'pages', 'sectionCount', 'parts', 'characters', 'codeBlocks', 'failedPages', 'assetSha256')}, ensure_ascii=True), flush=True)
    return report


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--offline', action='store_true')
    parser.add_argument('--probe', nargs='+', help='Read pinned repository files only.')
    parser.add_argument('--workers', type=int, default=4)
    args = parser.parse_args()
    transport = CachedTransport(offline=args.offline)
    if args.probe:
        probe(args.probe, transport)
        return
    if not 1 <= args.workers <= 8:
        raise SystemExit('workers must be between 1 and 8')
    config = json.loads(CONFIG.read_text(encoding='utf-8'))
    try:
        acquire(config, transport, workers=args.workers)
    except (ValueError, UnicodeError) as error:
        # All transport errors have already been reduced to nonsensitive facts.
        raise SystemExit(str(error)) from None


if __name__ == '__main__':
    main()
