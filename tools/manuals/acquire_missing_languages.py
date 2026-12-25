"""Acquire original Java, C++, Icarus Verilog and Solidity reading snapshots.

Only the four named assets, their parts, the annex and this task's evidence are
written. No central registry, navigation or coverage file is changed. Cached
responses are verified before every reuse; --offline rebuilds without egress.
The default C++ selection is deliberately bounded by subject, not lesson count.
"""
from __future__ import annotations

import argparse
from concurrent.futures import ThreadPoolExecutor
import hashlib
import io
import json
from pathlib import Path, PurePosixPath
import re
import sys
import tarfile
import textwrap
from urllib.error import HTTPError
from urllib.parse import quote, urlsplit

from build_manuals import ASSETS, ROOT, write
from manual_content import ManualParser, canonical_page, extract_page, markdown_blocks, sections
from publish_manuals import package_manual

sys.path.insert(0, str(ROOT / 'tools/documentary'))
from network import fetch

CACHE = ROOT / 'evidence/parallel-0.10/languages'
ANNEX = ROOT / 'tools/manuals/missing_languages_sources.json'
CPP_COMPLETION = ROOT / 'evidence/cpp-completion-0.10'
OWNED = {'java-learn', 'cpp-reference', 'iverilog-manual', 'solidity-manual'}
JAVA_COMMIT = '5bde67032f9c9d8230a3700d2d700da97bd595d2'
IVERILOG_COMMIT = '4fd5291632232fbe1ba49b2c26bb6b2bf1c6c9cf'
SOLIDITY_COMMIT = '73712a01b2de56d9ad91e3b6936f85c90cb7de36'
CPP_ARCHIVE = ('https://github.com/PeterFeicht/cppreference-doc/releases/'
               'download/v20250209/html-book-20250209.tar.xz')
CPP_SHA = 'ac50671a1f52d7f0ab0911d14450eb35e8c2f812edd0e426b2cd1e3d9db91d6f'
JAVA_TREE = f'https://api.github.com/repos/java/devjava-content/git/trees/{JAVA_COMMIT}?recursive=1'
IVERILOG_TREE = 'https://api.github.com/repos/steveicarus/iverilog/git/trees/v12_0?recursive=1'
SOLIDITY_BASE = 'https://docs.soliditylang.org/en/v0.8.30/'
CC_LICENSE = 'https://creativecommons.org/licenses/by-sa/3.0/legalcode.txt'
CPP_NOTICE = 'https://raw.githubusercontent.com/p12tic/cppreference-doc_debian/master/debian/copyright'
UPL = 'https://oss.oracle.com/licenses/upl/'
JAVA_README = f'https://raw.githubusercontent.com/java/devjava-content/{JAVA_COMMIT}/README.md'
IVERILOG_LICENSE = f'https://raw.githubusercontent.com/steveicarus/iverilog/{IVERILOG_COMMIT}/COPYING'
SOLIDITY_LICENSE = f'https://raw.githubusercontent.com/ethereum/solidity/{SOLIDITY_COMMIT}/LICENSE.txt'


def digest(raw):
    return hashlib.sha256(raw).hexdigest()


def safe_error(error):
    # urllib failures can contain operator proxy details. Never serialize them.
    if isinstance(error, HTTPError):
        return f'HTTP {error.code}'
    if isinstance(error, ValueError):
        return str(error)[:500]
    return type(error).__name__ + ' : consultation ou extraction impossible'


class Downloads:
    def __init__(self, root=CACHE, offline=False):
        self.root = Path(root)
        self.offline = offline

    def get(self, url, expected=None, limit=16 * 1024 * 1024):
        key = digest(url.encode())
        folder = self.root / 'downloads'
        metadata, body = folder / (key + '.json'), folder / (key + '.body')
        if metadata.exists() and body.exists():
            record, raw = json.loads(metadata.read_text(encoding='utf-8')), body.read_bytes()
        else:
            # Earlier source/licence consultations are retained, not redownloaded.
            record = None
            for candidate in sorted((self.root / 'probes').glob('*.json')):
                saved = json.loads(candidate.read_text(encoding='utf-8'))
                if saved.get('requestedUrl') == url and candidate.with_suffix('.body').exists():
                    record, raw = saved, candidate.with_suffix('.body').read_bytes()
                    break
            if record is None:
                if self.offline:
                    raise ValueError('Missing verified offline response: ' + url)
                hosts = {urlsplit(url).hostname}
                if url == CPP_ARCHIVE:
                    hosts.add('release-assets.githubusercontent.com')
                response = fetch(url, hosts, require_proxy=True, limit=limit)
                raw = response.body
                record = {'requestedUrl': url, 'url': url,
                          'sha256': response.sha256, 'accessedAt': response.accessed_at,
                          'route': response.route, 'contentType': response.content_type,
                          'charset': response.charset}
            if digest(raw) != record['sha256'] or expected and digest(raw) != expected:
                raise ValueError('Source integrity mismatch: ' + url)
            folder.mkdir(parents=True, exist_ok=True)
            body.write_bytes(raw)
            write(metadata, record)
        if record.get('requestedUrl', url) != url or digest(raw) != record['sha256']:
            raise ValueError('Cached source integrity mismatch: ' + url)
        if expected and digest(raw) != expected:
            raise ValueError('Pinned source integrity mismatch: ' + url)
        return raw, record

    def text(self, url, expected=None):
        raw, record = self.get(url, expected)
        return raw.decode(record.get('charset', 'utf-8')), record


def provenance(url, raw, record, **extra):
    return {'url': url, 'sha256': digest(raw), 'status': 'integrated',
            'accessedAt': record['accessedAt'], **extra}


def metadata(source_id, title, url, license_name, license_url, license_text,
             publisher, version, scope):
    return {'schemaVersion': 1, 'id': source_id, 'title': title, 'url': url,
            'license': license_name, 'licenseUrl': license_url, 'licenseText': license_text,
            'publisher': publisher, 'version': version, 'scopeDescription': scope,
            'sections': [], 'pageInventory': [], 'failedPages': [], 'pendingPages': [],
            'excludedPages': [], 'limitations': [
                'Texte anglais original ; extraction documentaire sans traduction ni réécriture.',
                'Les illustrations, vidéos et outils interactifs ne sont pas incorporés.'],
            'modificationNotice': 'Extraction et conditionnement JSON par CodeLibre, 2026-12-06 ; les textes et exemples restent attribués aux auteurs de la source.'}


def add_page(data, url, blocks, raw, record, *, stage=None, **extra):
    if not any(b['kind'] != 'heading' and b['text'].strip() for b in blocks):
        raise ValueError('No original explanatory content: ' + url)
    rows = sections(data['id'], url, blocks)
    data['sections'].extend({**row, 'manualId': data['id'],
                             'stage': stage or data['title']} for row in rows)
    data['pageInventory'].append(provenance(url, raw, record, blocks=len(blocks), **extra))


CPP_ATTRIBUTION = (
    'title', 'url', 'license', 'licenseUrl', 'licenseText', 'publisher', 'version',
    'copyrightNotice', 'licenseBasis', 'licenseEvidence', 'archiveUrl',
    'archiveSha256', 'modificationNotice', 'extractionDescription', 'limitations',
)


def cpp_original_sections(manual, assets):
    """Recover verified distributed blocks before transferring a reading key."""
    rows = manual['sections']
    if len({row['id'] for row in rows}) != len(rows):
        raise ValueError('Duplicated C++ passage ID')
    if manual['schemaVersion'] == 1:
        return {row['id']: row for row in rows}
    if manual['schemaVersion'] != 2:
        raise ValueError('Invalid historical C++ schema')
    content, locations = {}, {}
    for part in manual['parts']:
        asset = part['asset']
        if not re.fullmatch(r'assets/manuals/parts/cpp-reference-[a-z0-9-]+\.json', asset):
            raise ValueError('Unsafe historical C++ part path')
        raw = (Path(assets) / 'parts' / PurePosixPath(asset).name).read_bytes()
        if digest(raw) != part['sha256']:
            raise ValueError('Historical C++ part integrity mismatch')
        payload = json.loads(raw)
        if payload.get('manualId') != 'cpp-reference' or len(payload['sections']) != part['sections']:
            raise ValueError('Historical C++ part identity mismatch')
        for row in payload['sections']:
            if row['id'] in content or not row['blocks']:
                raise ValueError('Missing or duplicated historical C++ content')
            content[row['id']], locations[row['id']] = row['blocks'], asset
    if set(content) != {row['id'] for row in rows}:
        raise ValueError('Historical C++ part/navigation mismatch')
    recovered = {}
    for row in rows:
        if row['part'] != locations[row['id']]:
            raise ValueError('Historical C++ part pointer mismatch')
        recovered[row['id']] = {key: value for key, value in row.items()
                                if key not in {'part', 'depth', 'searchExcerpt'}} | {
                                    'blocks': content[row['id']]}
    return recovered


def retain_cpp_history(data, previous, assets):
    """Extend this fixed archive only when every old passage is byte-identical.

    Count comparisons cannot prove preservation. Check source metadata, raw page
    hashes, passage metadata and every block (including code whitespace) before
    keeping an old effective reading snapshot. Part locations are packaging.
    """
    if any(data.get(key) != previous.get(key) for key in CPP_ATTRIBUTION):
        raise ValueError('Existing C++ licence or attribution changed; preserved')
    old_sections = cpp_original_sections(previous, assets)
    new_sections = cpp_original_sections(data, assets)
    for identifier, row in old_sections.items():
        if new_sections.get(identifier) != row:
            raise ValueError('Existing C++ passage changed or disappeared; preserved: ' + identifier)
    new_pages = {row['url']: row for row in data['pageInventory'] if row['status'] == 'integrated'}
    for row in previous.get('pageInventory', []):
        if row.get('status') == 'integrated' and new_pages.get(row['url']) != row:
            raise ValueError('Existing C++ source-page provenance changed; preserved: ' + row['url'])
    retained = dict(previous.get('readingSnapshots', {}))
    if (not re.fullmatch(r'[a-f0-9]{64}', previous['snapshot']) or
            any(key not in old_sections or not isinstance(value, str) or
                not re.fullmatch(r'[a-f0-9]{64}', value) for key, value in retained.items())):
        raise ValueError('Invalid historical C++ reading identity')
    if data['snapshot'] != previous['snapshot']:
        for identifier in old_sections:
            retained.setdefault(identifier, previous['snapshot'])
    data.pop('readingSnapshots', None)
    if retained:
        data['readingSnapshots'] = retained


def publish(data, assets=ASSETS, package=True):
    """Never replace an existing manual with fewer integrated pages/passages."""
    if data['id'] not in OWNED or not data['sections'] or not data['licenseText'].strip():
        raise ValueError('Refusing an unowned, empty or unlicensed manual')
    integrated = [r for r in data['pageInventory'] if r['status'] == 'integrated']
    data['pages'] = len(integrated)
    data['snapshot'] = digest(json.dumps(
        [(r['url'], r['sha256']) for r in integrated], ensure_ascii=False).encode())
    data['accessedAt'] = max(r['accessedAt'] for r in integrated)
    data['coverage'] = 'partial_snapshot' if data['pendingPages'] or data['failedPages'] else 'snapshot'
    destination = Path(assets) / (data['id'] + '.json')
    if destination.exists():
        previous = json.loads(destination.read_text(encoding='utf-8'))
        old_urls = {r['url'] for r in previous.get('pageInventory', []) if r.get('status') == 'integrated'}
        new_urls = {r['url'] for r in integrated}
        if (previous.get('pages', 0) > data['pages'] or
                len(previous.get('sections', [])) > len(data['sections']) or
                not old_urls <= new_urls):
            raise ValueError('Existing manual has better coverage; preserved: ' + data['id'])
        if data['id'] == 'cpp-reference':
            retain_cpp_history(data, previous, assets)
    sha = write(destination, data)
    # package_manual is intentionally limited to this worker's four documents.
    if package:
        if Path(assets) != ASSETS:
            raise ValueError('Packaging requires the designated asset directory')
        data, sha = package_manual(destination)
    return data, sha


def java_markdown(text):
    """Extract publisher YAML metadata and retain original explicit anchors."""
    match = re.match(r'\A---\r?\n(.*?)\r?\n---\r?\n', text, re.S)
    if not match:
        raise ValueError('Java source has no publisher metadata')
    info = {}
    for key in ('title', 'slug', 'id', 'author', 'last_update', 'group'):
        value = re.search(r'^' + key + r':\s*(.+)$', match[1], re.M)
        if value:
            info[key] = value[1].strip().strip('\"\'')
    if not info.get('title') or not info.get('id') or (info.get('slug') and not info['slug'].startswith('learn/')):
        raise ValueError('Java source has no tutorial identity')
    body = text[match.end():]
    if re.search(r'{%|{{', body):
        raise ValueError('Unexpanded Java template requires explicit handling')
    blocks = markdown_blocks(body)
    pending_anchor = None
    cleaned = []
    for block in blocks:
        marker = re.fullmatch(r'\s*<a\s+id=[\"\']([^\"\']+)[\"\']\s*>\s*(?:&nbsp;)?\s*</a>\s*', block['text'])
        if marker and block['kind'] == 'text':
            pending_anchor = marker[1]
            continue
        if block['kind'] == 'heading' and pending_anchor:
            block = {**block, 'anchor': pending_anchor}
            pending_anchor = None
        cleaned.append(block)
    # The article title resides in YAML, not the Markdown document body.
    cleaned.insert(0, {'kind': 'heading', 'depth': 1,
                       'text': info['title'], 'anchor': ''})
    return info, cleaned


def java_manual(downloads, workers=4):
    tree_raw, _ = downloads.get(JAVA_TREE)
    tree = json.loads(tree_raw)
    if tree.get('truncated') or tree['sha'] != JAVA_COMMIT:
        raise ValueError('Java source tree is incomplete or unpinned')
    readme, readme_record = downloads.text(JAVA_README)
    grant = re.search(r'### Content License\s+(.*?)(?=\n## |\Z)', readme, re.S)
    if not grant or 'Contributed content is made available under' not in grant[1] or 'UPL' not in grant[1]:
        raise ValueError('Java contributed-content licence not verified')
    upl, upl_record = downloads.text(UPL, 'a166e3d1aee2a183d87f5e9541827ba1dff0f989cb86e6a9cf2c653942f5243c')
    upl_blocks = extract_page(upl, UPL)['blocks']
    license_text = next(b['text'] for b in upl_blocks if b['kind'] == 'code' and 'permission is hereby granted' in b['text'])
    data = metadata('java-learn', 'Java : tutoriels dev.java du dépôt de contributions',
                    'https://dev.java/learn/', 'UPL-1.0', UPL,
                    grant[1].strip() + '\n\n' + license_text,
                    'Oracle Java Platform Group et contributeurs dev.java', JAVA_COMMIT,
                    'Sélection des tutoriels originaux app/pages/learn/01_tutorial du dépôt public java/devjava-content, commit fixe. Ce dépôt de contributions ne contient pas tout le site dev.java ni la spécification Java.')
    data['licenseEvidence'] = [readme_record, upl_record]
    data['limitations'] += [
        'Capture historique du dépôt de contributions, antérieure à certaines versions Java récentes ; les fonctionnalités en préversion restent présentées dans leur contexte original.',
        'Les liens relatifs et la mise en forme Markdown sont conservés comme texte ; images et vidéos restent externes.']
    files = [r for r in tree['tree'] if r['type'] == 'blob' and
             r['path'].startswith('app/pages/learn/') and r['path'].endswith('.md')]
    selected = [r for r in files if '/01_tutorial/' in r['path']]
    # First programs, language, APIs, client applications, resources, new features.
    selected.sort(key=lambda r: (99 if '/02_new-features/' in r['path'] else 0, r['path']))
    def load(row):
        url = f'https://raw.githubusercontent.com/java/devjava-content/{JAVA_COMMIT}/' + row['path']
        try:
            raw, record = downloads.get(url)
            # Git's blob hash independently binds each file to the pinned tree.
            blob = hashlib.sha1(b'blob ' + str(len(raw)).encode() + b'\0' + raw).hexdigest()
            if blob != row['sha']:
                raise ValueError('Java Git blob integrity mismatch')
            info, blocks = java_markdown(raw.decode('utf-8'))
            return row, raw, record, info, blocks, None
        except Exception as error:
            return row, None, None, None, None, safe_error(error)
    with ThreadPoolExecutor(max_workers=workers) as pool:
        for row, raw, record, info, blocks, error in pool.map(load, selected):
            if error:
                data['failedPages'].append({'url': row['path'], 'reason': error})
                continue
            # Some original contributions have no publication slug. Attribute
            # these to their exact source file instead of inventing a site URL.
            url = ('https://dev.java/' + info['slug'].strip('/') + '/' if info.get('slug') else
                   f'https://github.com/java/devjava-content/blob/{JAVA_COMMIT}/' + row['path'])
            add_page(data, url, blocks, raw, record, sourcePath=row['path'],
                     sourceUrl=record['requestedUrl'], gitBlob=row['sha'], sourceMetadata=info)
    for row in files:
        if row not in selected:
            data['excludedPages'].append({'path': row['path'], 'reason': 'Portail, FAQ ou ressource externe hors de la sélection des tutoriels.'})
    # Preserve actual source links beyond the selected contribution corpus as gaps.
    landing, _ = downloads.text('https://dev.java/learn/')
    imported = {r['url'].rstrip('/') for r in data['pageInventory']}
    data['pendingPages'] = sorted({r['url'].split('#')[0] for r in extract_page(landing, data['url'])['links']
                                   if r['url'].startswith(data['url']) and r['url'].split('#')[0].rstrip('/') not in imported})
    return data


def rst_blocks(text):
    """Keep original RST prose, headings, admonitions and literal examples.

    This conservative extractor does not execute directives. Unsupported markup
    remains visible as source text, never silently discarded or summarized.
    """
    lines = text.splitlines()
    blocks, paragraph, levels = [], [], {}
    anchor, explicit = '', None
    def flush():
        if paragraph:
            blocks.append({'kind': 'text', 'text': '\n'.join(paragraph), 'anchor': anchor})
            paragraph.clear()
    def ornament(line):
        value = line.strip()
        return len(value) >= 3 and len(set(value)) == 1 and value[0] in '=~-^"+#*'
    i = 0
    while i < len(lines):
        line = lines[i]
        marker = re.fullmatch(r'\.\. _([^:]+):\s*', line)
        if marker:
            flush()
            explicit = marker[1]
            i += 1
            continue
        overline = i + 2 < len(lines) and ornament(line) and lines[i+1].strip() and lines[i+2].strip() == line.strip()
        underline = i + 1 < len(lines) and line.strip() and ornament(lines[i+1]) and not ornament(line)
        if overline or underline:
            flush()
            title = lines[i+1].strip() if overline else line.strip()
            style = ('over' if overline else 'under', (line if overline else lines[i+1]).strip()[0])
            levels.setdefault(style, len(levels) + 1)
            anchor = explicit or re.sub(r'[^\w\s-]', '', title.lower()).replace(' ', '-')
            explicit = None
            blocks.append({'kind': 'heading', 'depth': min(levels[style], 6), 'text': title, 'anchor': anchor})
            i += 3 if overline else 2
            continue
        directive = re.match(r'^\s*\.\. (?:code-block|code|sourcecode)::(?:\s+\S+)?\s*$', line)
        literal = bool(paragraph and paragraph[-1].rstrip().endswith('::') and not line.strip())
        if directive or literal:
            flush()
            j = i + 1
            while j < len(lines) and not lines[j].strip():
                j += 1
            # Code directive options are not part of the original example.
            if directive:
                while j < len(lines) and re.match(r'^\s+:\w[\w-]*:', lines[j]):
                    j += 1
                while j < len(lines) and not lines[j].strip():
                    j += 1
            start = j
            while j < len(lines) and (not lines[j].strip() or lines[j].startswith((' ', '\t'))):
                j += 1
            code = textwrap.dedent('\n'.join(lines[start:j])).rstrip('\n')
            if code:
                blocks.append({'kind': 'code', 'text': code + '\n', 'anchor': anchor})
                i = j
                continue
            if directive:
                raise ValueError('Empty or malformed RST code directive')
        if not line.strip():
            flush()
        else:
            paragraph.append(line)
        i += 1
    flush()
    return blocks


def iverilog_manual(downloads, workers=4):
    raw, _ = downloads.get(IVERILOG_TREE)
    tree = json.loads(raw)
    if tree.get('truncated') or tree['sha'] != IVERILOG_COMMIT:
        raise ValueError('Icarus source tree is incomplete or unpinned')
    # Reuse the byte-identical release-tag consultation when available.
    license_text, license_record = downloads.text('https://raw.githubusercontent.com/steveicarus/iverilog/v12_0/COPYING')
    if 'GNU GENERAL PUBLIC LICENSE' not in license_text or 'Version 2, June 1991' not in license_text:
        raise ValueError('Icarus GPL licence not verified')
    data = metadata('iverilog-manual', 'Icarus Verilog 12.0 : utilisation et simulation',
                    'https://steveicarus.github.io/iverilog/usage/', 'GPL-2.0', IVERILOG_LICENSE,
                    license_text, 'Stephen Williams et contributeurs Icarus Verilog', '12.0 / ' + IVERILOG_COMMIT,
                    'Tous les chapitres Documentation/usage/*.rst de la version Icarus Verilog 12.0, dans l’ordre du sommaire original. Guide de simulation et d’utilisation, pas une copie de la norme IEEE Verilog.')
    data['licenseEvidence'] = [license_record]
    data['copyrightNotice'] = 'Copyright 2022, Stephen Williams (Documentation/conf.py de la version 12.0).'
    data['limitations'].append('Extraction directe des sources reStructuredText ; les rôles, liens et directives non exécutables restent visibles sous leur forme originale.')
    prefix = 'Documentation/usage/'
    files = {r['path']: r for r in tree['tree'] if r['type'] == 'blob' and r['path'].startswith(prefix) and r['path'].endswith('.rst')}
    root_url = f'https://raw.githubusercontent.com/steveicarus/iverilog/{IVERILOG_COMMIT}/'
    index_text, _ = downloads.text(root_url + prefix + 'index.rst')
    order = ['index'] + [line.strip() for line in index_text.splitlines()
                         if re.fullmatch(r'\s+[a-z_]+\s*', line)]
    paths = [prefix + name + '.rst' for name in order]
    paths += sorted(set(files) - set(paths))
    def load(path):
        try:
            raw, record = downloads.get(root_url + path)
            blob = hashlib.sha1(b'blob ' + str(len(raw)).encode() + b'\0' + raw).hexdigest()
            if blob != files[path]['sha']:
                raise ValueError('Icarus Git blob integrity mismatch')
            return path, raw, record, rst_blocks(raw.decode('utf-8')), None
        except Exception as error:
            return path, None, None, None, safe_error(error)
    with ThreadPoolExecutor(max_workers=workers) as pool:
        for path, raw, record, blocks, error in pool.map(load, paths):
            url = 'https://steveicarus.github.io/iverilog/usage/' + PurePosixPath(path).with_suffix('.html').name
            if error:
                data['failedPages'].append({'url': url, 'reason': error})
            elif not any(b['kind'] != 'heading' for b in blocks):
                data['excludedPages'].append({'url': url, 'reason': 'Chapitre réservé dans la source, sans prose ni exemple.'})
            else:
                add_page(data, url, blocks, raw, record, sourcePath=path,
                         sourceUrl=record['requestedUrl'], gitBlob=files[path]['sha'])
    return data


def cpp_members(raw, selection=None):
    """Read safe HTML members without writing or following archive paths."""
    pages = {}
    total = 0
    with tarfile.open(fileobj=io.BytesIO(raw), mode='r:xz') as archive:
        for member in archive:
            path = PurePosixPath(member.name)
            if path.is_absolute() or '..' in path.parts or '\\' in member.name or member.issym() or member.islnk():
                raise ValueError('Unsafe C++ archive member')
            if not member.isfile() or not member.name.endswith('.html'):
                continue
            if member.name != 'reference/en/cpp.html' and not member.name.startswith('reference/en/cpp/'):
                continue
            total += member.size
            if total > 384 * 1024 * 1024 or member.size > 2 * 1024 * 1024:
                raise ValueError('C++ archive exceeds extraction budget')
            relative = member.name.removeprefix('reference/en/')
            if relative in pages:
                raise ValueError('Duplicate C++ archive member')
            content = archive.extractfile(member).read()
            # Hash every page, while keeping only the selected subjects in RAM.
            pages[relative] = (content if selection is None else
                               {'raw': content if selection(relative) else None,
                                'sha256': digest(content)})
    return pages


CPP_OVERVIEWS = {
    'cpp.html', 'cpp/language.html', 'cpp/keyword.html', 'cpp/types.html',
    'cpp/headers.html', 'cpp/standard_library.html', 'cpp/container.html',
    'cpp/string.html', 'cpp/algorithm.html', 'cpp/iterator.html', 'cpp/memory.html',
    'cpp/io.html', 'cpp/error.html', 'cpp/utility.html', 'cpp/thread.html',
    'cpp/container/array.html', 'cpp/container/vector.html', 'cpp/container/deque.html',
    'cpp/container/list.html', 'cpp/container/forward_list.html',
    'cpp/container/set.html', 'cpp/container/map.html', 'cpp/container/unordered_set.html',
    'cpp/container/unordered_map.html', 'cpp/container/stack.html',
    'cpp/container/queue.html', 'cpp/container/priority_queue.html',
    'cpp/string/basic_string.html', 'cpp/string/basic_string_view.html',
    'cpp/utility/move.html', 'cpp/memory/unique_ptr.html', 'cpp/memory/shared_ptr.html',
}


class ReferenceParser(ManualParser):
    """Read the article, excluding cppreference's repeated navigation menus."""
    def handle_starttag(self, tag, attrs):
        attr = dict(attrs)
        classes = (attr.get('class') or '').split()
        navigation = ('t-navbar' in classes or 'printfooter' in classes or
                      attr.get('id') in {'siteSub', 'contentSub'})
        if navigation:
            self.flush()
        super().handle_starttag(tag, attrs)
        if navigation:
            self.skip = True
        # MediaWiki anchors are on the span inside h2/h3, not on the
        # heading element itself. Bind the section to that original anchor.
        if (self.current and re.fullmatch(r'h[1-6]', self.current['tag']) and
                'mw-headline' in classes and attr.get('id')):
            self.current['anchor'] = attr['id']


def cpp_page(text, url):
    parser = ReferenceParser(url)
    parser.feed(text)
    parser.flush()
    title = ' '.join(''.join(parser.title).split())
    if not parser.blocks or not title:
        raise ValueError('No readable C++ article')
    return {'title': title, 'blocks': parser.blocks}


def cpp_manual(downloads, complete=False):
    archive, record = downloads.get(CPP_ARCHIVE, CPP_SHA)
    notice, notice_record = downloads.text(CPP_NOTICE, '29ebc21da5cf714527f0e4c0d92c940ed3f580843bc961010e65d3bc7eeacd8c')
    if 'License: GFDL-NIV or CC-BY-SA-3.0' not in notice or 'reference/en.cppreference.com/w/*' not in notice:
        raise ValueError('C++ documentation licence notice not verified')
    license_text, license_record = downloads.text(CC_LICENSE, '3f941b3b89cf7b8370ceb83cc76d2120d471b58735d8ca60238a751a48d7f72f')
    if 'Attribution-ShareAlike 3.0 Unported' not in license_text:
        raise ValueError('C++ CC-BY-SA licence not verified')
    def selected(path):
        return complete or path.startswith('cpp/language/') or path in CPP_OVERVIEWS
    pages = cpp_members(archive, selected)
    if not pages or 'cpp/language.html' not in pages:
        raise ValueError('C++ archive has no language reference')
    scope = ('Tous les fichiers HTML de la branche C++ de l’archive cppreference 20250209.' if complete else
             'Tous les fichiers cpp/language/*.html et les vues d’ensemble explicitement listées (bibliothèque, conteneurs, chaînes, algorithmes, mémoire) de l’archive cppreference 20250209. Les autres pages restent en attente dans l’inventaire.')
    data = metadata('cpp-reference', 'C++ : langage et bibliothèque, cppreference 20250209',
                    'https://en.cppreference.com/w/cpp', 'CC-BY-SA-3.0', CC_LICENSE,
                    license_text, 'Auteurs et contributeurs cppreference.com ; archive Peter Feicht', '20250209', scope)
    data['archiveUrl'], data['archiveSha256'] = CPP_ARCHIVE, CPP_SHA
    data['licenseEvidence'] = [notice_record, license_record]
    data['copyrightNotice'] = 'Copyright 2011-2017 authors at Cppreference.com (notice de redistribution du mainteneur upstream cppreference-doc).'
    data['licenseBasis'] = 'La notice du mainteneur upstream p12tic réserve CC-BY-SA-3.0 ou GFDL-NIV aux fichiers de documentation w/* ; le présent import choisit CC-BY-SA-3.0. Le GPL du logiciel de génération ne sert pas de licence pour ces textes.'
    data['limitations'] += ['Référence communautaire avancée, distincte d’un tutoriel progressif et de la norme ISO C++.',
                            'Les liens historiques de révision MediaWiki restent des références externes ; les tableaux sont extraits en texte.']
    data['extractionDescription'] = 'Article et exemples conservés dans l’ordre ; menus de navigation t-navbar, fil d’Ariane et pied de page retirés. Les ancres mw-headline de MediaWiki identifient les sections.'
    # Order language overview before individual language chapters and library views.
    order = sorted(pages, key=lambda path: (0 if path == 'cpp.html' else 1 if path == 'cpp/language.html' else 2 if path.startswith('cpp/language/') else 3, path))
    for path in order:
        url = 'https://en.cppreference.com/w/' + quote(path.removesuffix('.html'), safe='/~:+%')
        page_sha = pages[path]['sha256']
        if not selected(path):
            data['pendingPages'].append(url)
            data['pageInventory'].append({'path': path, 'url': url, 'sha256': page_sha, 'status': 'pending',
                                           'reason': 'Hors de la sélection explicite langage et vues d’ensemble STL ; disponible dans l’archive vérifiée.'})
            continue
        try:
            content = pages[path]['raw']
            page = cpp_page(content.decode('utf-8'), url)
            add_page(data, url, page['blocks'], content, record, path=path)
        except Exception as error:
            data['failedPages'].append({'url': url, 'reason': safe_error(error)})
            data['pageInventory'].append({'path': path, 'url': url, 'sha256': page_sha, 'status': 'failed'})
    return data


def solidity_manual(downloads, workers=4):
    # The release repository's GPL is the actual declaration; docs/LICENSE.txt
    # cited by the old acquisition catalog does not exist at this release.
    license_text, license_record = downloads.text('https://raw.githubusercontent.com/ethereum/solidity/v0.8.30/LICENSE.txt')
    readme_url = 'https://raw.githubusercontent.com/ethereum/solidity/v0.8.30/README.md'
    readme, readme_record = downloads.text(readme_url)
    if ('Version 3, 29 June 2007' not in license_text or
            'Solidity is licensed under [GNU General Public License v3.0](LICENSE.txt)' not in readme):
        raise ValueError('Solidity release licence not verified')
    data = metadata('solidity-manual', 'Solidity 0.8.30 : langage, exemples et outils',
                    SOLIDITY_BASE, 'GPL-3.0', SOLIDITY_LICENSE, license_text,
                    'The Solidity Authors', '0.8.30 / ' + SOLIDITY_COMMIT,
                    'Documentation anglaise Solidity 0.8.30 reliée depuis le sommaire officiel, dans le seul préfixe de cette version. Tutoriels, langage, compilateur, internals, sécurité, migrations et annexes.')
    data['licenseEvidence'] = [license_record, readme_record]
    data['copyrightNotice'] = 'Copyright 2016-2025, The Solidity Authors.'
    data['licenseBasis'] = 'LICENSE.txt et README.md de la distribution v0.8.30. Aucune licence documentaire GFDL séparée n’existe dans l’arbre de cette version ; les exemples conservent leurs propres marqueurs SPDX.'
    pending, seen = [SOLIDITY_BASE], set()
    page_records, next_pages, children = {}, {}, {}
    def load(url):
        try:
            raw, record = downloads.get(url)
            return url, raw, record, extract_page(raw.decode('utf-8'), url), None
        except Exception as error:
            return url, None, None, None, safe_error(error)
    while pending:
        batch, pending = pending[:workers], pending[workers:]
        batch = [url for url in batch if url not in seen]
        seen.update(batch)
        with ThreadPoolExecutor(max_workers=workers) as pool:
            for url, raw, record, page, error in pool.map(load, batch):
                if error:
                    data['failedPages'].append({'url': url, 'reason': error})
                    continue
                page_records[url] = (raw, record, page)
                next_pages[url] = [x for link in page['nextPages'] if (x := canonical_page(link, url, [SOLIDITY_BASE]))]
                targets = []
                for link in [*page['links'], *page['navigationLinks']]:
                    target = canonical_page(link['url'], url, [SOLIDITY_BASE])
                    if not target or target in targets:
                        continue
                    if target.endswith(('search.html', 'genindex.html', '/index.html')):
                        data['excludedPages'].append({'url': target, 'reason': 'Index technique ou alias du sommaire.'})
                        continue
                    targets.append(target)
                    if target not in seen and target not in pending:
                        pending.append(target)
                children[url] = targets
    # Respect the publisher's next-page chain, then remaining TOC references.
    order, visited = [], set()
    cursor = SOLIDITY_BASE
    while cursor not in visited:
        visited.add(cursor)
        order.append(cursor)
        if not next_pages.get(cursor):
            break
        cursor = next_pages[cursor][0]
    def visit(url):
        if url in visited:
            return
        visited.add(url)
        order.append(url)
        for child in children.get(url, []):
            visit(child)
    for url in [*children.get(SOLIDITY_BASE, []), *page_records]:
        visit(url)
    for url in order:
        if url in page_records:
            raw, record, page = page_records[url]
            add_page(data, url, page['blocks'], raw, record)
    data['excludedPages'] = list({r['url']: r for r in data['excludedPages']}.values())
    return data


BUILDERS = {'java-learn': java_manual, 'cpp-reference': cpp_manual,
            'iverilog-manual': iverilog_manual, 'solidity-manual': solidity_manual}

BLOCKED_SOURCES = [
    {'id': 'java-spec', 'title': 'Spécification Java SE', 'courseIds': ['java'],
     'url': 'https://docs.oracle.com/javase/specs/', 'offline': False,
     'status': 'blocked', 'reasonCode': 'source_mismatch_and_unverified_redistribution',
     'reason': 'Les URL JLS SE 21/25 testées rendent une page JDK 27 Home ; la page légale SE 21/25 rend JDK 26 Home. Aucun texte de spécification avec droit de redistribution vérifié n’a été acquis. Aucun asset java-spec n’est créé.',
     'evidence': [
         {'url': 'https://docs.oracle.com/javase/specs/jls/se21/html/jls-0-front.html',
          'sha256': 'b13186fd0f88fc523b8dcf42f5520e541ba7f0493043e3840776b6d84e0484cc',
          'observedTitle': 'JDK 27 Documentation - Home'},
         {'url': 'https://docs.oracle.com/en/java/javase/21/docs/legal/speclicense.html',
          'sha256': '1b013a9a1a026cc018be3252f901c98bc7b2363a73c5f415643e1202b473e73a',
          'observedTitle': 'JDK 26 Documentation - Home'}]},
    {'id': 'cpp-draft', 'title': 'Projet public de la norme C++', 'courseIds': ['cpp'],
     'url': 'https://eel.is/c++draft/', 'offline': False,
     'status': 'blocked', 'reasonCode': 'unverified_redistribution',
     'reason': 'Le brouillon N4950 est consultable et porte © ISO/IEC ; aucune licence de redistribution du texte n’est présente à la racine du dépôt n4950 ni dans les fichiers front.tex/styles.tex/std.tex examinés. La licence du générateur HTML ne donne pas de droits sur le texte normatif. Aucun asset cpp-draft n’est créé.',
     'evidence': [
         {'url': 'https://www.open-std.org/jtc1/sc22/wg21/docs/papers/2023/n4950.pdf',
          'sha256': '2a2fdee7eb4271263451468ff689d6fd3bbb377d7c6e45375796badfb60d50a2',
          'observedTitle': 'N4950, 2023-05-10, Working Draft, Standard for Programming Language C++'},
         {'url': 'https://api.github.com/repos/cplusplus/draft/contents?ref=n4950',
          'sha256': 'c527850182d8ef5babbb22ad1cac2b40fd32475804c604ee232901196172a5e4'},
         {'url': 'https://raw.githubusercontent.com/cplusplus/draft/n4950/source/styles.tex',
          'sha256': '455067cb629643a5af6ce09bbd1336a90ccd0c44093edeed3300b20ffced70f5'}]},
]


def verify_assets(source_ids=None, manifest=None):
    """Verify only this task's assets, without consulting a shared index."""
    annex = json.loads(Path(manifest or ANNEX).read_text(encoding='utf-8'))
    entries = {row['id']: row for row in annex['sources']}
    report = []
    for source_id in source_ids or sorted(OWNED):
        if source_id not in OWNED:
            raise ValueError('Unowned manual')
        path = ASSETS / (source_id + '.json')
        raw = path.read_bytes()
        data = json.loads(raw)
        if digest(raw) != entries[source_id]['assetSha256']:
            raise ValueError('Manifest asset digest mismatch: ' + source_id)
        if data['id'] != source_id or data['schemaVersion'] != 2 or not data['licenseText']:
            raise ValueError('Invalid distributed manual: ' + source_id)
        recovered, part_by_id = [], {}
        for part in data['parts']:
            prefix = 'assets/manuals/parts/' + source_id + '-'
            if not part['asset'].startswith(prefix) or '..' in PurePosixPath(part['asset']).parts:
                raise ValueError('Invalid owned part path')
            content = (ASSETS.parent.parent / part['asset']).read_bytes()
            if digest(content) != part['sha256']:
                raise ValueError('Part integrity mismatch')
            payload = json.loads(content)
            if payload['manualId'] != source_id or len(payload['sections']) != part['sections']:
                raise ValueError('Invalid part identity or section count')
            for row in payload['sections']:
                if row['id'] in part_by_id or not row['blocks']:
                    raise ValueError('Missing or duplicated section content')
                part_by_id[row['id']] = part['asset']
                recovered.append(row)
        original = (ROOT / 'evidence/manuals/compiled' / path.name).read_bytes()
        if digest(original) != data['fullDocumentSha256']:
            raise ValueError('Compiled original integrity mismatch')
        full = json.loads(original)
        if recovered != [{'id': r['id'], 'blocks': r['blocks']} for r in full['sections']]:
            raise ValueError('Original text was lost or changed in packaging')
        if {r['id'] for r in data['sections']} != set(part_by_id):
            raise ValueError('Part/navigation section mismatch')
        if source_id == 'cpp-reference':
            if (cpp_original_sections(data, ASSETS) != cpp_original_sections(full, ASSETS) or
                    any(data.get(key) != full.get(key) for key in CPP_ATTRIBUTION) or
                    data.get('readingSnapshots', {}) != full.get('readingSnapshots', {})):
                raise ValueError('C++ passage metadata or historical reading identity changed in packaging')
            history = data.get('readingSnapshots', {})
            if any(key not in part_by_id or not isinstance(value, str) or
                   not re.fullmatch(r'[a-f0-9]{64}', value) for key, value in history.items()):
                raise ValueError('Invalid C++ historical reading identity')
        for row in data['sections']:
            if row['part'] != part_by_id[row['id']] or urlsplit(row['url']).scheme != 'https':
                raise ValueError('Invalid source attribution or part pointer')
        integrated = [r for r in data['pageInventory'] if r['status'] == 'integrated']
        if data['pages'] != len(integrated) or len(recovered) != entries[source_id]['sectionCount']:
            raise ValueError('Page or section count mismatch')
        partial = bool(data['pendingPages'] or data['failedPages'])
        if (data['coverage'] == 'partial_snapshot') != partial:
            raise ValueError('Hidden partial coverage')
        report.append({'id': source_id, 'pages': data['pages'], 'sections': len(recovered),
                       'parts': len(data['parts']), 'pendingPages': len(data['pendingPages']),
                       'failedPages': len(data['failedPages']), 'assetSha256': digest(raw),
                       'verifiedOriginalBlocks': sum(len(r['blocks']) for r in recovered)})
    return {'schemaVersion': 1, 'verified': True, 'sources': report}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--only', nargs='+', choices=sorted(BUILDERS))
    parser.add_argument('--offline', action='store_true')
    parser.add_argument('--verify', action='store_true', help='Vérifier uniquement ces assets et parties, sans lire ni modifier l’index central.')
    parser.add_argument('--workers', type=int, default=4)
    parser.add_argument('--complete-cpp', action='store_true', help='Importer toutes les pages C++ de l’archive plutôt que la sélection langage/STL.')
    parser.add_argument('--manifest', type=Path, help='Manifeste autonome à écrire/lire ; aucun registre partagé n’est alors modifié.')
    args = parser.parse_args()
    if not 1 <= args.workers <= 8:
        parser.error('--workers doit être compris entre 1 et 8')
    # A C++ completion worker owns only this document and its own receipt. Keep
    # the shared four-language annex for the coordinator's final integration.
    manifest = args.manifest or (CPP_COMPLETION / 'sources.json'
                                if args.complete_cpp and args.only == ['cpp-reference'] else ANNEX)
    if args.verify:
        print(json.dumps(verify_assets(args.only, manifest), ensure_ascii=True))
        return
    downloads = Downloads(offline=args.offline)
    annex = json.loads(manifest.read_text(encoding='utf-8')) if manifest.exists() else {'schemaVersion': 1, 'sources': []}
    entries = {row['id']: row for row in annex['sources']}
    failures = []
    courses = {'java-learn': 'java', 'cpp-reference': 'cpp', 'iverilog-manual': 'verilog', 'solidity-manual': 'solidity'}
    for source_id in args.only or BUILDERS:
        try:
            options = {'complete': args.complete_cpp} if source_id == 'cpp-reference' else {'workers': args.workers}
            data, sha = publish(BUILDERS[source_id](downloads, **options))
            row = {'id': source_id, 'title': data['title'], 'url': data['url'],
                   'courseIds': [courses[source_id]], 'asset': f'assets/manuals/{source_id}.json',
                   'documentId': source_id, 'offline': True, 'status': 'accessed',
                   'assetSha256': sha, 'pages': data['pages'], 'sectionCount': len(data['sections']),
                   'parts': len(data.get('parts', [])), 'coverage': data['coverage'],
                   'pendingPages': len(data['pendingPages']), 'failedPages': len(data['failedPages']),
                   'license': data['license'], 'licenseUrl': data['licenseUrl'],
                   'accessedAt': data['accessedAt'], 'publisher': data['publisher'],
                   'scopeDescription': data['scopeDescription'], 'snapshot': data['snapshot']}
            entries[source_id] = row
            print(json.dumps(row, ensure_ascii=True), flush=True)
        except Exception as error:
            failures.append(source_id)
            print(json.dumps({'id': source_id, 'status': 'blocked', 'error': safe_error(error)}, ensure_ascii=True), flush=True)
    annex.update(sources=list(entries.values()))
    if manifest == ANNEX:
        annex['blockedSources'] = BLOCKED_SOURCES
        write(CACHE / 'blocked-sources.json', {'schemaVersion': 1, 'sources': BLOCKED_SOURCES})
    write(manifest, annex)
    if failures:
        raise SystemExit('Imports non publiés : ' + ', '.join(failures))


if __name__ == '__main__':
    main()
