"""Acquire reviewed supplementary resources for four remaining course gaps.

Only this agent's new resource IDs and evidence/remaining-0.10 are written.
Network requests retain TLS verification and require the configured proxy.
"""
from __future__ import annotations

import argparse
from concurrent.futures import ThreadPoolExecutor
import html
from html.parser import HTMLParser
import hashlib
import json
from pathlib import Path
import re
import sys
from urllib.error import HTTPError
from urllib.parse import quote, urlsplit

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'documentary'))
from network import fetch
from manual_content import extract_page, markdown_blocks, sections

ROOT = Path(__file__).resolve().parents[2]
CONFIG = Path(__file__).with_name('remaining_sources.json')
EVIDENCE = ROOT / 'evidence/remaining-0.10'
CACHE = EVIDENCE / 'responses'
ASSETS = ROOT / 'app/assets/manuals'
OWN_IDS = frozenset({'tailwind-flowbite', 'pygame-tutorial-open',
                     'unity-tutorial-open', 'excel-open-guide',
                     'unity-official-original-ncnd'})
HOSTS = frozenset({
    'api.github.com', 'raw.githubusercontent.com', 'github.com',
    'en.wikibooks.org', 'en.m.wikibooks.org', 'creativecommons.org',
    'programarcadegames.com', 'www.programarcadegames.com',
    'thepythongamebook.com', 'www.thepythongamebook.com',
    'pygame-zero.readthedocs.io', 'flowbite.com',
    'open.umn.edu', 'workforce.libretexts.org',
    'docs.unity.com', 'unity.com', 'tailwindcss.com',
})


def write(path, value):
    path = Path(path)
    path.parent.mkdir(parents=True, exist_ok=True)
    raw = json.dumps(value, ensure_ascii=False, separators=(',', ':')).encode('utf-8')
    temporary = path.with_suffix(path.suffix + '.tmp')
    temporary.write_bytes(raw)
    temporary.replace(path)
    return hashlib.sha256(raw).hexdigest()


class CachedTransport:
    def __init__(self, *, offline=False, folder=CACHE):
        self.offline = offline
        self.folder = Path(folder)

    def get(self, url):
        parsed = urlsplit(url)
        if (parsed.scheme != 'https' or parsed.hostname not in HOSTS
                or parsed.username or parsed.password or parsed.port not in {None, 443}
                or any(ord(char) < 33 or ord(char) == 127 for char in url) or '\\' in url):
            raise ValueError('Source URL outside the reviewed HTTPS host list')
        key = hashlib.sha256(url.encode('utf-8')).hexdigest()
        metadata_path = self.folder / (key + '.json')
        body_path = self.folder / (key + '.body')
        if metadata_path.exists() and body_path.exists():
            metadata = json.loads(metadata_path.read_text(encoding='utf-8'))
            body = body_path.read_bytes()
            if (metadata.get('requestedUrl') != url
                    or hashlib.sha256(body).hexdigest() != metadata.get('sha256')
                    or metadata.get('route') != 'configured_proxy'):
                raise ValueError('Cached original failed its integrity check')
            return body, metadata
        if self.offline:
            raise ValueError('Original response absent from the offline cache')
        try:
            response = fetch(url, set(HOSTS), require_proxy=True, limit=16 * 1024 * 1024)
        except HTTPError as error:
            raise ValueError('HTTP ' + str(error.code)) from None
        except Exception as error:
            # Do not include exception messages: transport failures may expose
            # an authenticated proxy URL from an underlying library.
            raise ValueError('Source request failed (' + type(error).__name__ + ')') from None
        metadata = {
            'requestedUrl': url, 'url': response.url, 'sha256': response.sha256,
            'accessedAt': response.accessed_at, 'contentType': response.content_type,
            'charset': response.charset, 'route': response.route,
            'headers': response.headers, 'redirects': response.redirects,
        }
        self.folder.mkdir(parents=True, exist_ok=True)
        body_path.write_bytes(response.body)
        write(metadata_path, metadata)
        return response.body, metadata

    def text(self, url):
        body, metadata = self.get(url)
        return body.decode(metadata['charset']).lstrip('\ufeff'), metadata


def probe(urls, transport, *, workers=6):
    def one(url):
        try:
            text, metadata = transport.text(url)
            result = {**metadata, 'status': 'accessed'}
            if metadata['contentType'] == 'application/json':
                result['data'] = json.loads(text)
            else:
                result['preview'] = text[:1200]
                result['licenseMentions'] = [text[max(0, match.start() - 180):match.end() + 450]
                    for match in list(re.finditer(r'creativecommons|licen[cs]e|copyright|currentOid|oldid=', text, re.I))[:18]]
            return result
        except ValueError as error:
            return {'requestedUrl': url, 'url': url, 'status': 'unavailable', 'reason': str(error)}
    with ThreadPoolExecutor(max_workers=workers) as pool:
        results = list(pool.map(one, urls))
    destination = EVIDENCE / 'research.json'
    previous = json.loads(destination.read_text(encoding='utf-8')) if destination.exists() else []
    combined = {row['requestedUrl']: row for row in previous + results}
    write(destination, list(combined.values()))
    print(json.dumps([{key: value for key, value in row.items()
                       if key not in {'preview', 'licenseMentions', 'data'}}
                     for row in results], ensure_ascii=True))
    return results


class WikiArticle(HTMLParser):
    """Keep the actual article, including code, apart from MediaWiki chrome."""
    def __init__(self):
        super().__init__(convert_charrefs=False)
        self.depth = 0
        self.output = []

    def handle_starttag(self, tag, attrs):
        if not self.depth and tag == 'div' and dict(attrs).get('id') == 'mw-content-text':
            self.depth = 1
            return
        if self.depth:
            if tag == 'div':
                self.depth += 1
            self.output.append(self.get_starttag_text())

    def handle_endtag(self, tag):
        if self.depth:
            if tag == 'div':
                self.depth -= 1
            if self.depth:
                self.output.append('</' + tag + '>')

    def handle_data(self, data):
        if self.depth:
            self.output.append(data)

    def handle_entityref(self, name):
        self.handle_data('&' + name + ';')

    def handle_charref(self, name):
        self.handle_data('&#' + name + ';')


def wikibook_blocks(text, page):
    if not re.search(r'<link\b[^>]*rel="license"[^>]*href="https://creativecommons.org/licenses/by-sa/4\.0/', text):
        raise ValueError('CC BY-SA 4.0 notice absent from this Wikibooks page')
    observed = re.search(r'"wgRevisionId":(\d+)', text)
    if not observed or observed[1] != str(page['revision']):
        raise ValueError('Wikibooks response is not the declared page revision')
    parser = WikiArticle()
    parser.feed(text)
    if not parser.output:
        raise ValueError('Wikibooks article body missing')
    article = ''.join(parser.output)
    article = re.sub(r'<span class="mw-editsection">.*?</span>\s*</span>', '', article, flags=re.S)
    article = re.sub(r'<div class="printfooter"[^>]*>.*?</div>', '', article, flags=re.S)
    # extract_page preserves <pre> text and rows; only publisher navigation and
    # editor controls are excluded, never a source paragraph or example.
    parsed = extract_page('<title>' + html.escape(page['title']) + '</title><main>' + article + '</main>', page['url'])
    return [block for block in parsed['blocks']
            if block['text'].strip() not in {'[edit | edit source]', 'edit | edit source'}]


def flowbite_blocks(text, page, source):
    """Resolve public Hugo examples into literal, editable code blocks."""
    text = re.sub(r'\A---\s*\n.*?\n---\s*\n', '', text, count=1, flags=re.S)
    version = source['templateValues']['current_version']
    text = re.sub(r'\{\{<\s*current_version\s*>\}\}', version, text)
    text = re.sub(r'\{\{<\s*param\s+homepage\s*>\}\}', source['templateValues']['homepage'], text)
    def reference(match):
        target = match[1]
        if not re.fullmatch(r'[a-z0-9/-]+', target) or '..' in target or target.startswith('/'):
            raise ValueError('Unsafe Hugo reference')
        return 'https://flowbite.com/docs/' + target.rstrip('/') + '/'
    text = re.sub(r'\{\{<\s*ref\s+"([^"]+)"\s*>\}\}', reference, text)
    text = re.sub(r'\{\{<\s*(requires_\w+)\s*>\}\}',
                  lambda match: source['templateValues'].get(match[1], match[0]), text)
    result, code, code_kind = [], [], None
    for line in text.splitlines():
        opening = re.fullmatch(r'\s*\{\{<\s*(code|example)\b(.*?)>\}\}\s*', line)
        closing = re.fullmatch(r'\s*\{\{<\s*/(code|example)\s*>\}\}\s*', line)
        if opening:
            if code_kind:
                raise ValueError('Nested Hugo code wrappers')
            code_kind = opening[1]
            code = []
        elif closing:
            if closing[1] != code_kind:
                raise ValueError('Mismatched Hugo code wrapper')
            fence = '`' * max(3, max((len(match[0]) + 1 for match in re.finditer(r'`+', '\n'.join(code))), default=3))
            result.extend([fence, *code, fence])
            code_kind, code = None, []
        elif code_kind:
            code.append(line)
        else:
            result.append(line)
    if code_kind:
        raise ValueError('Unterminated Hugo code wrapper')
    expanded = '\n'.join(result)
    if re.search(r'\{\{[<%]', expanded):
        raise ValueError('Unresolved Hugo directive in ' + page['url'])
    # Raw HTML in the resulting fenced examples must remain literal. A small
    # prose-only tag cleanup makes links readable without altering the code.
    blocks = markdown_blocks(expanded)
    for block in blocks:
        if block['kind'] == 'text':
            fragments = re.split(r'(`+[^`]*`+)', block['text'])
            for index in range(0, len(fragments), 2):
                fragments[index] = html.unescape(re.sub(r'</?[A-Za-z][^>]*>', '', fragments[index]))
            block['text'] = ''.join(fragments)
    return blocks


def dokuwiki_blocks(text, page):
    """Read original book prose and literal examples; never execute the markup."""
    text = re.sub(r'<html>\s*<!--.*?-->\s*</html>', '', text, flags=re.S | re.I)
    pieces = re.split(r'(<(?:code|file)\b[^>]*>[\s\S]*?</(?:code|file)>)', text, flags=re.I)
    blocks, paragraph, anchor, seen = [], [], '', {}

    def flush():
        if paragraph:
            value = '\n'.join(paragraph).strip()
            if value:
                blocks.append({'kind': 'text', 'text': value, 'anchor': anchor})
            paragraph.clear()

    def link(match):
        target, separator, label = match[1].partition('|')
        return (label if separator else target).strip()

    def media(match):
        value = match[1].strip()
        # DokuWiki index, tag and TOC plugins provide navigation only.
        if value.startswith(('tag>', 'indexmenu', 'toc>')):
            return ''
        _, separator, caption = value.partition('|')
        return caption.strip() if separator else ''

    for index, piece in enumerate(pieces):
        if index % 2:
            flush()
            match = re.fullmatch(r'<(?:code|file)\b[^>]*>([\s\S]*)</(?:code|file)>', piece, re.I)
            blocks.append({'kind': 'code', 'text': match[1], 'anchor': anchor})
            continue
        if re.search(r'</?(?:code|file)\b', piece, re.I):
            raise ValueError('Unterminated DokuWiki code block in ' + page['url'])
        for original_line in piece.splitlines():
            line = original_line
            if re.match(r'^\^.*(?:previous|Overview|next).*\^\s*$', line):
                continue
            if re.fullmatch(r'\s*~~(?:NOTOC|DISQUS|NOCACHE)~~\s*', line):
                continue
            if re.fullmatch(r'=+\s*comment this page\s*=+', line, re.I):
                continue
            line = re.sub(r'\{\{(.*?)\}\}', media, line)
            line = re.sub(r'\[\[(.*?)\]\]', link, line)
            line = re.sub(r'</?(?:note|nowiki|html)\b[^>]*>', '', line, flags=re.I)
            line = line.replace('\\\\', '').replace('%%', '')
            heading = re.match(r'^(={2,6})\s*(.*?)\s*=+\s*$', line)
            if heading:
                flush()
                title = heading[2].strip()
                base = re.sub(r'[^\w-]', '', title.lower().replace(' ', '-'))
                count = seen.get(base, 0)
                seen[base] = count + 1
                anchor = base + ('-' + str(count) if count else '')
                blocks.append({'kind': 'heading', 'text': title, 'anchor': anchor, 'depth': 7 - len(heading[1])})
            elif not line.strip():
                flush()
            else:
                paragraph.append(line)
    flush()
    return blocks


def unity_original_blocks(text, page):
    """Display complete, original English prose with technical formatting only.

    These selected source pages have no code blocks. UCL code, external media,
    translations and rewritten explanations are outside this NC/ND resource.
    The exact original Markdown file is also bundled for integrity and reuse.
    """
    if not re.search(r"^version: ['\"]?6000\.6['\"]?\s*$", text, re.M):
        raise ValueError('Unity original has an unexpected version')
    canonical = re.search(r'^canonical:\s*(.+)', text, re.M)
    if not canonical or canonical[1].strip() != page['url']:
        raise ValueError('Unity original has an unexpected canonical page')
    body = re.sub(r'\A---\s*\n.*?\n---\s*\n', '', text, count=1, flags=re.S)
    if re.search(r'^\s*(?:`{3,}|~{3,})|<\s*(?:pre|code)\b|<!--', body, re.M | re.I):
        raise ValueError('Unity NC/ND selection must contain complete prose pages without code blocks')
    blocks = markdown_blocks(body)
    if not blocks or any(block['kind'] == 'code' or block['text'] not in body for block in blocks):
        raise ValueError('Unity original text changed during technical conversion')
    return blocks


def validate_config(config):
    ids = [row['id'] for row in config.get('sources', [])]
    if config.get('schemaVersion') != 1 or len(set(ids)) != len(ids) or set(ids) != OWN_IDS:
        raise ValueError('Manifest requires exactly the assigned new resource IDs')
    owners = {'excel-open-guide': 'excel', 'unity-tutorial-open': 'unity',
              'pygame-tutorial-open': 'pygame', 'tailwind-flowbite': 'tailwind',
              'unity-official-original-ncnd': 'unity'}
    for source in config['sources']:
        if (source['documentId'] != source['id']
                or source['courseIds'] != [owners[source['id']]]):
            raise ValueError('Resource has an unassigned course or document identity')
        if source['status'] == 'link_only':
            if source.get('asset') or source.get('pages') or not source.get('reason'):
                raise ValueError('An unconfirmed resource must remain link-only')
            continue
        if (source['status'] != 'approved' or not source.get('pages')
                or not source.get('licenses') or not source.get('attribution')
                or source['asset'] != 'assets/manuals/' + source['id'] + '.json'):
            raise ValueError('Reviewed pages, licence, attribution and own asset are required')
        if len({page['url'] for page in source['pages']}) != len(source['pages']):
            raise ValueError('Duplicate pages in the declared resource scope')
        for license_record in source['licenses']:
            if not license_record.get('markers') or not license_record.get('url'):
                raise ValueError('Full licence and applicability evidence are required')
        for page in source['pages']:
            if (page['format'] not in {'wikibook', 'flowbite', 'dokuwiki', 'unity-original'} or not page.get('stage')
                    or page.get('navigationStage') not in {'start', 'foundations', 'practice', 'reference', 'libraries', 'projects'}):
                raise ValueError('Unsupported format or missing reading stage')
            if page['format'] == 'wikibook' and (
                    not page.get('revision') or 'oldid=' + str(page['revision']) not in page['sourceUrl']):
                raise ValueError('Every Wikibooks chapter needs its own fixed revision')


def package_document(data):
    """Match the shared schema-2 lazy parts without touching shared indexes."""
    source_id = data['id']
    if source_id not in OWN_IDS:
        raise ValueError('Refusing to write another agent\'s manual')
    original_digest = write(EVIDENCE / 'compiled' / (source_id + '.json'), data)
    metadata, parts, current, size = [], [], [], 0

    def flush():
        nonlocal current, size
        if not current:
            return
        payload = {'schemaVersion': 1, 'manualId': source_id,
                   'sections': [{'id': row['id'], 'blocks': row['blocks']} for row in current]}
        raw = json.dumps(payload, ensure_ascii=False, separators=(',', ':')).encode('utf-8')
        digest = hashlib.sha256(raw).hexdigest()
        filename = source_id + '-' + digest[:20] + '.json'
        asset = 'assets/manuals/parts/' + filename
        folder = ASSETS / 'parts'
        folder.mkdir(parents=True, exist_ok=True)
        (folder / filename).write_bytes(raw)
        parts.append({'asset': asset, 'sha256': digest, 'sections': len(current)})
        for section in current:
            row = {key: value for key, value in section.items() if key != 'blocks'}
            heading = next((block for block in section['blocks'] if block['kind'] == 'heading'), {})
            excerpt = next((block['text'][:512] for block in section['blocks'] if block['kind'] == 'text'), '')
            row.update(part=asset, depth=heading.get('depth', 1), searchExcerpt=excerpt)
            metadata.append(row)
        current, size = [], 0

    for section in data['sections']:
        characters = sum(len(block['text']) for block in section['blocks'])
        if current and (size + characters > 256000 or len(current) >= 128):
            flush()
        current.append(section)
        size += characters
    flush()
    published = {**data, 'schemaVersion': 2, 'sections': metadata, 'parts': parts,
                 'fullDocumentSha256': original_digest,
                 'packaging': 'Blocs originaux conservés dans des parties locales ; navigation allégée.'}
    digest = write(ASSETS / (source_id + '.json'), published)
    return published, digest


def acquire_manual(source, transport, *, workers=6):
    if source['id'] not in OWN_IDS:
        raise ValueError('Refusing to write another agent\'s manual')
    if source['status'] == 'link_only':
        return {key: source[key] for key in ('id', 'title', 'url', 'courseIds', 'documentId', 'status', 'reason')}
    licenses = []
    for record in source['licenses']:
        text, metadata = transport.text(record['url'])
        if not all(marker in text for marker in record['markers']):
            raise ValueError('Documentation licence not confirmed for ' + source['id'])
        licenses.append({**metadata, 'text': text, 'role': record['role']})
    template_evidence = []
    for record in source.get('templateEvidence', []):
        text, metadata = transport.text(record['url'])
        if not all(marker in text for marker in record['markers']):
            raise ValueError('Template version or label not confirmed')
        template_evidence.append({**metadata, 'role': record['role']})

    def read_page(page):
        text, metadata = transport.text(page['sourceUrl'])
        if page.get('sha256') and metadata['sha256'] != page['sha256']:
            raise ValueError('Original source differs from the reviewed content snapshot')
        if page['format'] == 'wikibook':
            blocks = wikibook_blocks(text, page)
        elif page['format'] == 'flowbite':
            blocks = flowbite_blocks(text, page, source)
        elif page['format'] == 'unity-original':
            blocks = unity_original_blocks(text, page)
        else:
            blocks = dokuwiki_blocks(text, page)
        if sum(len(row['text']) for row in blocks if row['kind'] == 'text') < page.get('minimumProseCharacters', 100):
            raise ValueError('No substantive original prose extracted: ' + page['url'])
        if not blocks or blocks[0]['kind'] != 'heading':
            blocks.insert(0, {'kind': 'heading', 'text': page['title'], 'anchor': '', 'depth': 1})
        records = [{**row, 'manualId': source['id'], 'stage': page['stage'],
                    'navigationStage': page['navigationStage']}
                   for row in sections(source['id'], page['url'], blocks)]
        inventory = {**metadata, 'url': page['url'], 'sourceUrl': page['sourceUrl'],
                     'title': page['title'], 'stage': page['stage'], 'status': 'integrated',
                     'sections': len(records), 'blocks': len(blocks),
                     'characters': sum(len(block['text']) for block in blocks)}
        for key in ('revision', 'historyUrl', 'author', 'version'):
            if page.get(key):
                inventory[key] = page[key]
        editable = ({'url': page['sourceUrl'], 'sha256': metadata['sha256'],
                     'format': page['format'], 'text': text}
                    if source.get('includeEditableSources') or source.get('includeUnalteredOriginals') else None)
        return records, inventory, editable

    # All declared pages must succeed before an existing usable asset is replaced.
    with ThreadPoolExecutor(max_workers=workers) as pool:
        results = list(pool.map(read_page, source['pages']))
    records = [record for page_records, _, _ in results for record in page_records]
    inventory = [row for _, row, _ in results]
    if not records or len({row['id'] for row in records}) != len(records):
        raise ValueError('Empty resource or duplicate section identities')
    data = {
        'schemaVersion': 1, 'id': source['id'], 'title': source['title'], 'url': source['url'],
        'publisher': source['publisher'], 'language': source.get('language', 'en'),
        'license': source['license'], 'licenseUrl': source['licenses'][0]['url'],
        'licenseText': '\n\n'.join(record['text'] for record in licenses), 'licenseEvidence': licenses,
        'attribution': source['attribution'], 'version': source['version'],
        'sourceRevision': source.get('revision'),
        'snapshot': hashlib.sha256(json.dumps(records, ensure_ascii=False, separators=(',', ':')).encode()).hexdigest(),
        'accessedAt': max(row['accessedAt'] for row in licenses + inventory),
        'pages': len(inventory), 'pageInventory': inventory, 'sections': records,
        'failedPages': [], 'pendingPages': [], 'excludedPages': source.get('excludedPages', []),
        'scopeDescription': source['scopeDescription'], 'scopes': source['scopes'],
        'limitations': source['limitations'], 'modifications': source['modifications'],
    }
    if template_evidence:
        data['templateEvidence'] = template_evidence
    if source.get('includeEditableSources'):
        data['editableSources'] = [original for _, _, original in results]
    if source.get('includeUnalteredOriginals'):
        data['unalteredOriginals'] = [original for _, _, original in results]
        data['rightsRestrictions'] = source['rightsRestrictions']
    data, digest = package_document(data)
    summary = {
        'id': source['id'], 'documentId': source['id'], 'title': source['title'],
        'url': source['url'], 'courseIds': source['courseIds'], 'status': 'accessed',
        'offline': True, 'asset': source['asset'], 'assetSha256': digest,
        'license': source['license'], 'publisher': source['publisher'],
        'version': source['version'], 'accessedAt': data['accessedAt'],
        'pages': len(inventory), 'sectionCount': len(records), 'parts': len(data['parts']),
        'characters': sum(row['characters'] for row in inventory),
        'failedPages': 0, 'pendingPages': 0, 'coverage': 'snapshot',
        'scopeDescription': source['scopeDescription'], 'limitations': source['limitations'],
        'stages': list(dict.fromkeys(row['stage'] for row in records)),
    }
    if source.get('rightsRestrictions'):
        summary['rightsRestrictions'] = source['rightsRestrictions']
    write(EVIDENCE / (source['id'] + '.json'), summary)
    print(json.dumps({key: summary[key] for key in ('id', 'pages', 'sectionCount', 'parts', 'characters')}, ensure_ascii=True), flush=True)
    return summary


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--probe', nargs='+')
    parser.add_argument('--offline', action='store_true')
    parser.add_argument('--workers', type=int, default=6)
    parser.add_argument('--only', nargs='+', choices=sorted(OWN_IDS))
    args = parser.parse_args()
    if args.probe:
        probe(args.probe, CachedTransport(offline=args.offline), workers=args.workers)
        return
    if not 1 <= args.workers <= 12:
        parser.error('--workers must be between 1 and 12')
    config = json.loads(CONFIG.read_text(encoding='utf-8'))
    validate_config(config)
    transport = CachedTransport(offline=args.offline)
    summaries = [acquire_manual(source, transport, workers=args.workers)
                 for source in config['sources'] if not args.only or source['id'] in args.only]
    destination = EVIDENCE / 'integration.json'
    previous = json.loads(destination.read_text(encoding='utf-8')) if destination.exists() else {'sources': []}
    combined = {row['id']: row for row in previous['sources'] + summaries}
    write(destination, {'schemaVersion': 1, 'policy': 'Supplementary scopes only; parent owns central integration.',
                        'sources': list(combined.values())})


if __name__ == '__main__':
    main()
