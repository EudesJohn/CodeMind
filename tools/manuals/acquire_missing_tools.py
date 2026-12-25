"""Acquire only the tools agent's reviewed manuals, without changing the catalog.

Original responses and licence evidence live in evidence/manuals/missing-tools.
The separate integration report is for the parent agent; no central index,
registry, coverage file, or other agent's asset is written by this program.
"""
from __future__ import annotations

import argparse
from concurrent.futures import ThreadPoolExecutor
import html
import hashlib
import json
from pathlib import Path
import re
import sys
from urllib.error import HTTPError
from urllib.parse import quote, urljoin, urlsplit

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'documentary'))
from network import fetch
from manual_content import extract_page, markdown_blocks, sections
from build_manuals import write
from publish_manuals import package_manual

ROOT = Path(__file__).resolve().parents[2]
CONFIG = Path(__file__).with_name('missing_tools_sources.json')
CACHE = ROOT / 'evidence/manuals/missing-tools'
REPORTS = ROOT / 'evidence/parallel-0.10/tools'
ASSETS = ROOT / 'app/assets/manuals'
OWN_IDS = frozenset({
    'docker-start', 'docker-manual', 'pygame-start', 'pygame-reference',
    'aspnet-start', 'aspnet-manual', 'powerbi-start', 'powerbi-manual',
    'tailwind-manual', 'arduino-start', 'arduino-manual',
    'roblox-tutorial', 'roblox-manual', 'plc-manual',
})
HOSTS = frozenset({
    'api.github.com', 'raw.githubusercontent.com', 'github.com', 'docs.docker.com',
    'www.pygame.org', 'learn.microsoft.com', 'docs.arduino.cc',
    'create.roblox.com', 'tailwindcss.com', 'autonomylogic.com', 'www.autonomylogic.com',
})


class CachedTransport:
    def __init__(self, *, offline=False, folder=CACHE):
        self.offline = offline
        self.folder = Path(folder)

    def get(self, url):
        # Validate even cache reads. Never accept credentials in source URLs.
        parsed = urlsplit(url)
        if parsed.hostname not in HOSTS or parsed.scheme != 'https' or parsed.username or parsed.password:
            raise ValueError('Source URL outside the reviewed HTTPS host list')
        if any(ord(char) < 33 for char in url) or '\\' in url:
            raise ValueError('Malformed source URL')
        key = hashlib.sha256(url.encode('utf-8')).hexdigest()
        metadata_path = self.folder / (key + '.json')
        body_path = self.folder / (key + '.body')
        if metadata_path.exists() and body_path.exists():
            metadata = json.loads(metadata_path.read_text(encoding='utf-8'))
            body = body_path.read_bytes()
            if metadata['requestedUrl'] != url or hashlib.sha256(body).hexdigest() != metadata['sha256']:
                raise ValueError('Cached original failed its integrity check')
            return body, metadata
        if self.offline:
            raise ValueError('Original response absent from the offline cache')
        try:
            hosts = {'autonomylogic.com', 'www.autonomylogic.com'} if parsed.hostname in {
                'autonomylogic.com', 'www.autonomylogic.com'} else {parsed.hostname}
            response = fetch(url, hosts, require_proxy=True, limit=16 * 1024 * 1024)
        except HTTPError as error:
            raise ValueError('HTTP ' + str(error.code)) from None
        except Exception as error:
            # Proxy exceptions can contain credentials; store only the type.
            raise ValueError('Source request failed (' + type(error).__name__ + ')') from None
        metadata = {
            'requestedUrl': url, 'url': response.url, 'sha256': response.sha256,
            'accessedAt': response.accessed_at, 'contentType': response.content_type,
            'charset': response.charset, 'route': response.route,
            'headers': response.headers, 'redirects': response.redirects,
        }
        body_path.parent.mkdir(parents=True, exist_ok=True)
        temporary = body_path.with_suffix('.body.tmp')
        temporary.write_bytes(response.body)
        temporary.replace(body_path)
        write(metadata_path, metadata)
        return response.body, metadata

    def text(self, url):
        body, metadata = self.get(url)
        return body.decode(metadata['charset']).lstrip('\ufeff'), metadata


def probe(urls, transport):
    def one(url):
        try:
            text, metadata = transport.text(url)
            result = {**metadata, 'status': 'accessed'}
            if url.startswith('https://api.github.com/'):
                data = json.loads(text)
                if isinstance(data, dict) and 'tree' in data:
                    result.update(paths=[row['path'] for row in data['tree'] if row['type'] == 'blob'],
                                  truncated=data.get('truncated', False))
                elif isinstance(data, list):
                    result['items'] = [{key: row[key] for key in ('name', 'path', 'sha') if key in row} for row in data]
                else:
                    result['data'] = data
            else:
                result['preview'] = text[:1000]
            return result
        except Exception as error:
            return {'url': url, 'status': 'unavailable', 'error': str(error)}
    with ThreadPoolExecutor(max_workers=6) as pool:
        result = list(pool.map(one, urls))
    path = REPORTS / 'research.json'
    previous = json.loads(path.read_text(encoding='utf-8')) if path.exists() else []
    merged = {row.get('requestedUrl', row['url']): row for row in previous + result}
    write(path, list(merged.values()))
    print(json.dumps([{key: value for key, value in row.items() if key not in {'paths', 'data', 'items'}} for row in result], ensure_ascii=True))
    return result


def validate_config(config):
    ids = [source['id'] for source in config['sources']]
    if len(ids) != len(set(ids)) or not set(ids) <= OWN_IDS:
        raise ValueError('Manifest contains duplicate or unassigned manual IDs')
    for source in config['sources']:
        if source['status'] == 'link_only':
            if not source.get('reason') or any(source.get(key) for key in ('pages', 'pageGroups', 'repositoryTree', 'asset')):
                raise ValueError('An unreviewed source must stay link-only')
            continue
        if source['status'] != 'approved' or not source.get('licenses') or not (source.get('pages') or source.get('pageGroups') or source.get('repositoryTree')):
            raise ValueError('Offline content requires reviewed licence evidence and explicit pages')
        for license_record in source['licenses']:
            if not license_record.get('markers') or not license_record.get('url'):
                raise ValueError('Licence verification markers are required')
        for page in pages_for(source):
            if page['format'] not in {'html', 'markdown', 'asciidoc'}:
                raise ValueError('Unsupported source format')
            for key in ('url', 'sourceUrl'):
                url = page.get(key)
                if url:
                    parsed = urlsplit(url)
                    if parsed.scheme != 'https' or parsed.username or parsed.password:
                        raise ValueError('Untrusted source URL')


def pages_for(source, transport=None):
    """Expand explicit compact lists; discovery never changes a reading scope."""
    pages = list(source.get('pages', []))
    for group in source.get('pageGroups', []):
        for suffix, title, stage in group['paths']:
            page = {'url': group['baseUrl'] + suffix, 'title': title,
                    'stage': stage, 'format': group['format']}
            if group.get('sourceBaseUrl'):
                page['sourceUrl'] = group['sourceBaseUrl'] + suffix
            if group.get('urlSuffix'):
                page['url'] += group['urlSuffix']
            pages.append(page)
    if source.get('repositoryTree') and transport:
        tree = source['repositoryTree']
        content = json.loads(transport.text(tree['url'])[0])
        if content.get('truncated'):
            raise ValueError('A truncated repository inventory cannot define a complete scope')
        selected = [row['path'] for row in content['tree']
                    if row['type'] == 'blob' and row['path'].startswith(tree['prefix'])
                    and row['path'].endswith(tree['suffix'])]
        for path in selected:
            if '..' in Path(path).parts or '\\' in path or path.startswith('/'):
                raise ValueError('Unsafe repository path')
            stage = next((group['stage'] for group in tree['stages'] if path.startswith(group['prefix'])), None)
            if not stage:
                raise ValueError('Repository source without an explicit reading stage: ' + path)
            suffix = quote(path, safe='/')
            pages.append({'url': tree['publicBaseUrl'] + suffix,
                          'sourceUrl': tree['sourceBaseUrl'] + suffix,
                          'title': Path(path).stem, 'format': tree['format'], 'stage': stage})
        stage_order = list(dict.fromkeys(group['stage'] for group in tree['stages']))
        pages.sort(key=lambda row: (stage_order.index(row['stage']), row['url']))
    urls = [page['url'] for page in pages]
    if len(urls) != len(set(urls)):
        raise ValueError('An explicit scope contains duplicate pages')
    return pages


def clean_markdown(text):
    """Remove publishing wrappers; retain original prose, order and fenced code."""
    text = re.sub(r'\A---\s*\n.*?\n---\s*\n', '', text, count=1, flags=re.S)
    result, chunk, fenced = [], [], False

    def flush():
        if chunk:
            prose = '\n'.join(chunk)
            fragments = re.split(r'(`+[^`]*`+)', prose)
            for index in range(0, len(fragments), 2):
                fragment = re.sub(r'<(https?://[^>]+)>', r'\1', fragments[index])
                fragment = re.sub(r'</?[A-Za-z][\w.:-]*\b[^>]*>', '', fragment)
                fragments[index] = re.sub(r'</?>', '', fragment)
            prose = ''.join(fragments)
            result.extend(prose.splitlines())
            chunk.clear()

    for line in text.splitlines():
        inline = re.fullmatch(r'\s*(`{3,})(.+?)\1\s*', line)
        if not fenced and inline:
            flush()
            result.extend([inline[1], inline[2], inline[1]])
            continue
        if re.match(r'^\s*(`{3,}|~{3,})', line):
            flush()
            fenced = not fenced
            result.append(line)
        elif not fenced:
            if re.fullmatch(r'\s*(?:import|export)\s+.*', line):
                continue
            chunk.append(line)
        else:
            result.append(line)
    flush()
    return '\n'.join(result)


def asciidoc_blocks(text):
    """Read original Arduino AsciiDoc; preserve source code line-for-line."""
    text = re.sub(r'\A---\s*\n.*?\n---\s*\n', '', text, count=1, flags=re.S)
    blocks, paragraph, code = [], [], []
    in_code, in_comment, anchor = False, False, ''
    seen = {}

    def flush():
        if paragraph:
            blocks.append({'kind': 'text', 'text': '\n'.join(paragraph), 'anchor': anchor})
            paragraph.clear()

    for line in text.splitlines():
        if in_code:
            if line.strip() == '----':
                blocks.append({'kind': 'code', 'text': '\n'.join(code) + '\n', 'anchor': anchor})
                code, in_code = [], False
            else:
                code.append(line)
            continue
        if line.strip() == '////':
            flush()
            in_comment = not in_comment
            continue
        if in_comment or line.lstrip().startswith('//'):
            continue
        if line.strip() == '----':
            flush()
            in_code = True
            continue
        heading = re.match(r'^(={1,6})\s+(.+)', line)
        if heading:
            flush()
            title = heading[2]
            base = re.sub(r'[^\w-]', '', title.lower().replace(' ', '-'))
            occurrence = seen.get(base, 0)
            seen[base] = occurrence + 1
            anchor = base + ('-' + str(occurrence) if occurrence else '')
            blocks.append({'kind': 'heading', 'text': title, 'depth': len(heading[1]), 'anchor': anchor})
        elif (re.fullmatch(r'\s*\[.*\]\s*', line) or line.strip() in {'--', "'''"}
              or line.startswith(':ext-relative:')):
            flush()
        elif not line.strip():
            flush()
        else:
            paragraph.append(line)
    if in_code or in_comment:
        raise ValueError('Unterminated AsciiDoc source or comment block')
    flush()
    return blocks


def expand_includes(text, url, source, transport, active=None):
    """Resolve documentary includes only inside the same reviewed repository."""
    active = set(active or ())
    if url in active or len(active) > 8:
        raise ValueError('Cyclic or excessive source inclusions')
    active.add(url)
    included = []

    def replace(match, *, hugo=False):
        if hugo:
            base = source.get('hugoIncludeBase')
            if not base:
                return match[0]
            target = urljoin(base, match[1])
        else:
            target = urljoin(url, match[1])
        if not target.startswith(source.get('includeScope', 'https://raw.githubusercontent.com/never/')):
            raise ValueError('Source inclusion leaves its reviewed repository')
        original, metadata = transport.text(target)
        expanded, nested = expand_includes(original, target, source, transport, active)
        included.extend([metadata, *nested])
        return clean_markdown(expanded)

    text = re.sub(r'\[!INCLUDE\s*\[[^\]]*\]\(([^)]+)\)\]', replace, text, flags=re.I)
    text = re.sub(r'\{\{[<%]\s*include\s+"([^"]+)"\s*[%>]\}\}',
                  lambda match: replace(match, hugo=True), text)
    return text, included


def acquire_manual(source, transport, *, workers=6, package=True):
    source_id = source['id']
    if source_id not in OWN_IDS:
        raise ValueError('Refusing to write another agent\'s manual')
    if source['status'] == 'link_only':
        evidence = []
        for url in source.get('evidenceUrls', []):
            try:
                text, metadata = transport.text(url)
                evidence.append({**metadata, 'status': 'accessed', 'characters': len(text)})
            except ValueError as error:
                evidence.append({'url': url, 'status': 'unavailable', 'error': str(error)})
        summary = {'id': source_id, 'url': source['url'], 'title': source['title'],
                'courseIds': source['courseIds'], 'documentId': source['documentId'],
                'offline': False, 'coverage': 'index_only', 'license': None,
                'reason': source['reason'], 'evidence': evidence}
        write(REPORTS / (source_id + '.json'), summary)
        return summary
    licenses = []
    for license_record in source['licenses']:
        text, metadata = transport.text(license_record['url'])
        if not all(marker in text for marker in license_record['markers']):
            raise ValueError('Documentation licence not confirmed for ' + source_id)
        licenses.append({**metadata, 'text': text, 'role': license_record.get('role', 'documentation')})

    def read_page(page):
        try:
            text, metadata = transport.text(page.get('sourceUrl', page['url']))
            if page['format'] == 'html':
                parsed = extract_page(text, page['url'])
                blocks = parsed['blocks']
                title = parsed['title']
            else:
                expanded, included = expand_includes(text, page.get('sourceUrl', page['url']), source, transport)
                blocks = asciidoc_blocks(expanded) if page['format'] == 'asciidoc' else markdown_blocks(clean_markdown(expanded))
                front_title = re.search(r'\Atitle:\s*(.+)', text) or re.search(r'\A---\s*\n(?:(?!\n---)[\s\S])*?\ntitle:\s*(.+)', text)
                title = front_title[1].strip().strip('"\'') if front_title else page.get('title', '')
                title = title or next((block['text'] for block in blocks if block['kind'] == 'heading'), '')
            if not title:
                title = page.get('title', '')
            if not title or sum(len(block['text']) for block in blocks if block['kind'] == 'text') < source.get('minimumProseCharacters', 60):
                raise ValueError('No substantive original prose extracted')
            if not blocks or blocks[0]['kind'] != 'heading':
                blocks.insert(0, {'kind': 'heading', 'text': title, 'anchor': '', 'depth': 1})
            records = [{**row, 'manualId': source_id,
                        'stage': page['stage']} for row in sections(source_id, page['url'], blocks)]
            inventory = {**metadata, 'url': page['url'], 'sourceUrl': metadata['requestedUrl'],
                         'status': 'integrated', 'title': title, 'stage': page['stage'],
                         'sections': len(records), 'blocks': len(blocks),
                         'characters': sum(len(block['text']) for block in blocks)}
            if page['format'] == 'html':
                original = re.search(r'<meta\s+name="original_content_git_url"\s+content="([^"]+)"', text)
                if original:
                    inventory['repositorySourceUrl'] = html.unescape(original[1])
                revision = re.search(r'https://github\.com/[^"<>\s]+/blob/([0-9a-f]{40})/[^"<>\s]+', text)
                if revision:
                    inventory['repositoryRevision'] = revision[1]
            else:
                inventory['includedSources'] = included
                for key in ('author', 'ms.author', 'ms.date'):
                    value = re.search(r'^' + re.escape(key) + r':\s*(.+)', text, flags=re.M)
                    if value:
                        inventory[key] = value[1].strip().strip('"\'')
                inventory['unresolvedPublishingDirectives'] = [
                    line for line in expanded.splitlines()
                    if re.search(r'\[!INCLUDE|\{\{[<%]\s*(?:include|code)|^\s*:::code|<CodeSample', line)]
            return records, inventory
        except (ValueError, UnicodeError) as error:
            return [], {'url': page['url'], 'sourceUrl': page.get('sourceUrl', page['url']),
                        'status': 'unavailable', 'reason': str(error)}

    with ThreadPoolExecutor(max_workers=workers) as pool:
        responses = list(pool.map(read_page, pages_for(source, transport)))
    records = [record for page_records, _ in responses for record in page_records]
    inventory = [item for _, item in responses]
    failed = [item for item in inventory if item['status'] != 'integrated']
    if not records:
        raise ValueError('Empty imports cannot be published: ' + source_id)
    if len({row['id'] for row in records}) != len(records):
        raise ValueError('Duplicate section identities in ' + source_id)
    license_text = '\n\n'.join(record['text'] for record in licenses)
    snapshot = hashlib.sha256(json.dumps(records, ensure_ascii=False, separators=(',', ':')).encode()).hexdigest()
    data = {
        'schemaVersion': 1, 'id': source_id, 'title': source['title'], 'url': source['url'],
        'publisher': source['publisher'], 'language': source.get('language', 'en'),
        'license': source['license'], 'licenseUrl': source['licenses'][0]['url'],
        'licenseText': license_text, 'licenseEvidence': licenses,
        'attribution': source['attribution'], 'sourceRevision': source.get('revision'),
        'version': source.get('version'), 'snapshot': snapshot,
        'accessedAt': max(row['accessedAt'] for row in licenses + inventory if row.get('accessedAt')),
        'pages': len(inventory) - len(failed), 'pageInventory': inventory,
        'failedPages': failed, 'pendingPages': [], 'sections': records,
        'scopeDescription': source['scopeDescription'], 'scopes': source['scopes'],
        'limitations': source['limitations'],
        'excludedPages': source.get('excludedPages', []),
        'unconfirmedAlternative': source.get('unconfirmedAlternative'),
        'modifications': source.get('modifications', 'Extraction du texte et des exemples ; navigation et présentation retirées ; découpage local par titres. Aucune traduction ni synthèse du texte source.'),
    }
    path = ASSETS / (source_id + '.json')
    digest = write(path, data)
    if package:
        data, digest = package_manual(path)
        referenced = {part['asset'].rsplit('/', 1)[-1] for part in data['parts']}
        for previous in (ASSETS / 'parts').glob(source_id + '-*.json'):
            if previous.name not in referenced:
                payload = json.loads(previous.read_text(encoding='utf-8'))
                if payload.get('manualId') != source_id:
                    raise ValueError('Refusing to remove a part owned by a different manual')
                previous.unlink()
    summary = {
        'id': source_id, 'title': data['title'], 'url': source['url'], 'status': 'accessed',
        'courseIds': source['courseIds'], 'documentId': source['documentId'],
        'offline': True, 'asset': 'assets/manuals/' + path.name, 'assetSha256': digest,
        'publisher': data['publisher'], 'license': data['license'],
        'accessedAt': data['accessedAt'], 'pages': data['pages'],
        'sectionCount': len(records), 'parts': len(data.get('parts', [])),
        'characters': sum(row.get('characters', 0) for row in inventory),
        'failedPages': len(failed), 'pendingPages': 0,
        'coverage': 'partial_snapshot' if failed else 'snapshot',
        'scopeDescription': data['scopeDescription'], 'limitations': data['limitations'],
        'stages': list(dict.fromkeys(row['stage'] for row in records)),
    }
    write(REPORTS / (source_id + '.json'), summary)
    print(json.dumps({key: summary[key] for key in ('id', 'pages', 'sectionCount', 'parts', 'failedPages', 'characters')}, ensure_ascii=True), flush=True)
    return summary


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--offline', action='store_true')
    parser.add_argument('--probe', nargs='+', help='Cache original licence, repository, or discovery responses.')
    parser.add_argument('--only', nargs='+', choices=sorted(OWN_IDS))
    parser.add_argument('--workers', type=int, default=6)
    args = parser.parse_args()
    transport = CachedTransport(offline=args.offline)
    if args.probe:
        probe(args.probe, transport)
        return
    config = json.loads(CONFIG.read_text(encoding='utf-8'))
    validate_config(config)
    selected = [source for source in config['sources'] if not args.only or source['id'] in args.only]
    summaries = [acquire_manual(source, transport, workers=args.workers) for source in selected]
    previous_path = REPORTS / 'integration.json'
    previous = json.loads(previous_path.read_text(encoding='utf-8')) if previous_path.exists() else {'sources': []}
    merged = {row['id']: row for row in previous['sources'] + summaries}
    report = {'schemaVersion': 1, 'policy': 'Integration proposal only; central index and registry were not edited.',
              'sources': list(merged.values())}
    write(previous_path, report)
    if any(row.get('failedPages') for row in summaries):
        raise SystemExit('Acquisition incomplete; see explicit failedPages in each asset')


if __name__ == '__main__':
    main()
