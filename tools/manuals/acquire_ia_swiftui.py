"""Acquire pinned, original OpenAI Cookbook and Jonathan Rasmusson texts.

This worker owns only the three named manuals, its annex, and its evidence.
Network requests always use documentary.network with the required proxy and
verified TLS. No shared source registry, index, coverage or curriculum is edited.
"""
from __future__ import annotations

import argparse
from concurrent.futures import ThreadPoolExecutor
import hashlib
import json
from pathlib import Path, PurePosixPath
import re
import sys
from urllib.error import HTTPError
from urllib.parse import quote, unquote, urlsplit

ROOT = Path(__file__).resolve().parents[2]
EVIDENCE = ROOT / 'evidence/parallel-0.10/ia-swiftui'
ASSETS = ROOT / 'app/assets/manuals'
CONFIG = Path(__file__).with_name('ia_swiftui_sources.json')
OWN_IDS = {'openai-prompting', 'openai-cookbook', 'swiftui-manual'}
OPENAI_COMMIT = 'dfd760b4de0bd175b51ad05b9b5260c36dfea09c'
SWIFTUI_COMMIT = 'aefd7fea8d73d2c12ffc4f9e45197f81f7f60307'
REPOSITORIES = {'openai/openai-cookbook': OPENAI_COMMIT,
                'jrasmusson/swiftui': SWIFTUI_COMMIT}
NAVIGATION_STAGES = {'start', 'foundations', 'practice', 'reference', 'libraries', 'projects'}
IMPORTER = 'ia-swiftui-0.10'

sys.path.insert(0, str(ROOT / 'tools/documentary'))
from network import fetch
from manual_content import sections


def digest(raw):
    return hashlib.sha256(raw).hexdigest()


def save(path, value):
    """Write deterministic JSON, including generated assets and evidence."""
    path = Path(path)
    path.parent.mkdir(parents=True, exist_ok=True)
    raw = json.dumps(value, ensure_ascii=False, separators=(',', ':')).encode('utf-8')
    temporary = path.with_suffix(path.suffix + '.tmp')
    temporary.write_bytes(raw)
    temporary.replace(path)
    return digest(raw)


def safe_error(error):
    # Error messages from urllib may expose the operator's network credentials.
    if isinstance(error, HTTPError):
        return 'HTTP ' + str(error.code)
    return type(error).__name__ + ': acquisition ou verification refusee'


def validate_url(url):
    if not isinstance(url, str) or any(ord(char) < 33 for char in url) or '\\' in url:
        raise ValueError('Invalid source URL')
    parsed = urlsplit(url)
    if (parsed.scheme != 'https' or parsed.username or parsed.password or
            parsed.port not in {None, 443} or parsed.fragment):
        raise ValueError('Only credential-free HTTPS source URLs are permitted')
    decoded = unquote(parsed.path)
    if '..' in PurePosixPath(decoded).parts or '\\' in decoded or '%' in decoded:
        raise ValueError('Source paths may not traverse the pinned revision')
    if parsed.hostname == 'raw.githubusercontent.com':
        for repository, commit in REPOSITORIES.items():
            if parsed.path.startswith('/' + repository + '/' + commit + '/') and not parsed.query:
                return
    if parsed.hostname == 'api.github.com':
        for repository, commit in REPOSITORIES.items():
            if (parsed.path == '/repos/' + repository + '/git/trees/' + commit and
                    parsed.query == 'recursive=1'):
                return
    raise ValueError('Source is outside the reviewed repository revisions')


class Downloads:
    def __init__(self, folder=None, offline=False):
        self.folder = Path(folder) if folder is not None else EVIDENCE / 'downloads'
        self.offline = offline

    def get(self, url, expected=None):
        validate_url(url)
        key = digest(url.encode('utf-8'))
        body, metadata = self.folder / (key + '.body'), self.folder / (key + '.json')
        if body.exists() or metadata.exists():
            if not body.exists() or not metadata.exists():
                raise ValueError('Incomplete source cache; explicit repair required')
            raw = body.read_bytes()
            record = json.loads(metadata.read_text(encoding='utf-8'))
            if (record.get('requestedUrl') != url or record.get('sha256') != digest(raw) or
                    record.get('route') != 'configured_proxy'):
                raise ValueError('Cached source integrity or route mismatch')
        else:
            if self.offline:
                raise ValueError('Missing offline source: ' + url)
            response = fetch(url, {urlsplit(url).hostname}, require_proxy=True,
                             limit=8 * 1024 * 1024)
            raw = response.body
            if response.route != 'configured_proxy':
                raise ValueError('Source was not acquired through the required proxy')
            record = {'requestedUrl': url, 'url': response.url,
                      'sha256': response.sha256, 'bytes': len(raw),
                      'accessedAt': response.accessed_at, 'route': response.route,
                      'contentType': response.content_type, 'charset': response.charset,
                      'redirects': response.redirects}
            if expected and digest(raw) != expected:
                raise ValueError('Pinned source integrity mismatch')
            self.folder.mkdir(parents=True, exist_ok=True)
            body.write_bytes(raw)
            save(metadata, record)
        if expected and digest(raw) != expected:
            raise ValueError('Pinned source integrity mismatch')
        return raw, record

    def text(self, url, expected=None):
        raw, record = self.get(url, expected)
        return raw.decode('utf-8'), record


def raw_url(repository, path):
    return ('https://raw.githubusercontent.com/' + repository + '/' +
            REPOSITORIES[repository] + '/' + quote(path, safe='/'))


def page_url(repository, path):
    return ('https://github.com/' + repository + '/blob/' +
            REPOSITORIES[repository] + '/' + quote(path, safe='/'))


def validate_config(config):
    sources = config['sources']
    if len(sources) != len(OWN_IDS) or {row['id'] for row in sources} != OWN_IDS:
        raise ValueError('Source annex must contain exactly the assigned identities')
    for source in sources:
        identifier = source['id']
        repository = source['repository']
        if (source['revision'] != REPOSITORIES.get(repository) or
                source['documentId'] != identifier or not source['courseIds'] or
                source['asset'] != 'assets/manuals/' + identifier + '.json'):
            raise ValueError('Invalid assigned source or pinned revision')
        if source['license'] != 'MIT' or not re.fullmatch(r'[a-f0-9]{64}', source['licenseSha256']):
            raise ValueError('Missing verified documentation licence')
        paths = set()
        for page in source['pages']:
            path = PurePosixPath(page['path'])
            if (path.is_absolute() or '..' in path.parts or '\\' in str(path) or
                    str(path) in paths or not re.fullmatch(r'[a-f0-9]{64}', page['sha256'])):
                raise ValueError('Invalid or duplicated pinned source page')
            paths.add(str(path))
            if repository == 'jrasmusson/swiftui' and (
                    path.parts[0] not in {'Controls', 'Dataflow', 'Networking', 'UIKitIntegration'} or
                    not page.get('lineRanges') or not page.get('omissionReason')):
                raise ValueError('SwiftUI imports require reviewed original line ranges')
            if page['navigationStage'] not in NAVIGATION_STAGES:
                raise ValueError('Invalid explicit navigation stage')
            changes = page.get('stageChanges', [])
            if len({row['heading'] for row in changes}) != len(changes):
                raise ValueError('Duplicated navigation transition')
            if any(row['navigationStage'] not in NAVIGATION_STAGES for row in changes):
                raise ValueError('Invalid explicit navigation transition')
            validate_url(raw_url(repository, str(path)))


def selected_lines(text, requested=None):
    """Return original, numbered lines, refusing overlapping or clipped ranges."""
    lines = text.replace('\r\n', '\n').replace('\r', '\n').splitlines(keepends=True)
    ranges = requested or [[1, len(lines)]]
    previous = 0
    for first, last in ranges:
        if (not isinstance(first, int) or not isinstance(last, int) or
                first <= previous or first < 1 or last < first or last > len(lines)):
            raise ValueError('Invalid original source line range')
        previous = last
    return [[(i, lines[i - 1]) for i in range(first, last + 1)] for first, last in ranges]


def markdown_originals(text, ranges=None, *, cell=None, anchors=None, initial_anchor=''):
    """Extract blocks without executing Markdown or rewriting original examples.

    Line coordinates address the normalized original source (or notebook cell).
    Fences are recognized only as full Markdown fence lines. Prompt text, XML,
    nested escaped fences, comments, indentation and trailing code newlines stay.
    Media-only lines are inventoried separately; no media requests are made.
    """
    anchors = {} if anchors is None else anchors
    anchor = initial_anchor
    blocks, omitted = [], []

    def block(kind, content, first, last, **extra):
        row = {'kind': kind, 'text': content, 'anchor': anchor,
               'sourceStartLine': first, 'sourceEndLine': last, **extra}
        if cell is not None:
            row['sourceCellIndex'] = cell
        blocks.append(row)

    for fragment in selected_lines(text, ranges):
        paragraph, code, fence, code_start, language = [], [], None, None, ''

        def flush():
            if paragraph:
                block('text', ''.join(value for _, value in paragraph).rstrip('\n'),
                      paragraph[0][0], paragraph[-1][0])
                paragraph.clear()

        for number, original_line in fragment:
            line = original_line.rstrip('\n')
            if fence:
                closing = re.fullmatch(r' {0,3}(' + re.escape(fence[0]) + r'{3,})[ \t]*', line)
                if closing and len(closing[1]) >= len(fence):
                    if code:
                        block('code', ''.join(code), code_start, number - 1, language=language)
                    code, fence = [], None
                else:
                    code.append(original_line)
                continue
            opening = re.fullmatch(r' {0,3}(`{3,}|~{3,})([^`\n]*)', line)
            if opening:
                flush()
                fence, language, code_start = opening[1], opening[2].strip(), number + 1
                continue
            heading = re.match(r'^(#{1,6})\s+(.+?)\s*#*$', line)
            if heading:
                flush()
                title = heading[2]
                key = re.sub(r'[^\w\s-]', '', title.lower()).replace(' ', '-')
                occurrence = anchors.get(key, 0)
                anchors[key] = occurrence + 1
                anchor = key + ('-' + str(occurrence) if occurrence else '')
                block('heading', title, number, number, depth=len(heading[1]))
            elif re.fullmatch(r'\s*!\[.*?\]\([^\n]*\)\s*', line) or re.fullmatch(r'\s*<img\b[^>]*>\s*', line):
                flush()
                omitted.append({'sourceLine': number, 'sourceCellIndex': cell,
                                'sha256': digest(original_line.encode('utf-8')),
                                'reason': 'Illustration externe : média non incorporé.'})
            elif not line.strip():
                flush()
            else:
                paragraph.append((number, original_line))
        if fence:
            raise ValueError('Source selection cuts an original Markdown code fence')
        flush()
    return blocks, omitted, anchor


def cell_source(cell):
    value = cell.get('source', '')
    if isinstance(value, str):
        return value
    if isinstance(value, list) and all(isinstance(line, str) for line in value):
        return ''.join(value)
    raise ValueError('Notebook source must contain original text')


def notebook_originals(raw, page):
    notebook = json.loads(raw)
    if notebook.get('nbformat') != 4 or not isinstance(notebook.get('cells'), list):
        raise ValueError('Unsupported or missing notebook cells')
    excluded = {}
    for entry in page.get('excludedCells', []):
        for index in range(entry['first'], entry['last'] + 1):
            if index in excluded or not 0 <= index < len(notebook['cells']):
                raise ValueError('Invalid excluded notebook cell range')
            excluded[index] = entry['reason']
    blocks, inventory, omitted, anchors, anchor = [], [], [], {}, ''
    for index, cell in enumerate(notebook['cells']):
        text = cell_source(cell)
        kind = cell['cell_type']
        record = {'index': index, 'kind': kind, 'sourceSha256': digest(text.encode('utf-8')),
                  'characters': len(text), 'omittedOutputs': len(cell.get('outputs', []))}
        if index in excluded:
            record.update(status='excluded', reason=excluded[index])
        elif not text.strip():
            record['status'] = 'empty'
        elif kind == 'markdown':
            extracted, media, anchor = markdown_originals(text, cell=index, anchors=anchors,
                                                         initial_anchor=anchor)
            blocks.extend(extracted)
            omitted.extend(media)
            record.update(status='integrated', blocks=len(extracted))
        elif kind == 'code':
            blocks.append({'kind': 'code', 'text': text, 'anchor': anchor,
                           'language': notebook.get('metadata', {}).get('kernelspec', {}).get('language', 'python'),
                           'sourceCellIndex': index, 'sourceStartLine': 1,
                           'sourceEndLine': len(text.splitlines())})
            record.update(status='integrated', blocks=1)
        else:
            raise ValueError('Unreviewed nonempty notebook cell kind')
        inventory.append(record)
    return blocks, {'cells': inventory, 'omittedMedia': omitted,
                    'omittedOutputs': sum(row['omittedOutputs'] for row in inventory)}


def project_scopes(source, rows):
    result = []
    for scope in source.get('projectScopes', []):
        original = page_url(source['repository'], scope['path'])
        page_rows = [row for row in rows if row['sourcePath'] == scope['path']]
        first = next(i for i, row in enumerate(page_rows)
                     if row['url'] == original + '#' + scope['fromAnchor'])
        last = next(i for i, row in enumerate(page_rows)
                    if row['url'] == original + '#' + scope['untilAnchor'])
        if first >= last:
            raise ValueError('Invalid original project boundaries')
        result.append({**scope, 'sourceId': source['id'],
                       'scope': original + '#' + scope['fromAnchor'],
                       'until': original + '#' + scope['untilAnchor'],
                       'sectionIds': [row['id'] for row in page_rows[first:last]],
                       'setupSectionIds': [row['id'] for row in page_rows
                                           if set(row['sourceCellIndices']) & set(scope['setupCells'])]})
    return result


def build_manual(source, downloads):
    license_url = raw_url(source['repository'], source['licensePath'])
    license_text, license_record = downloads.text(license_url, source['licenseSha256'])
    for marker in ('MIT License', source['copyrightNotice'],
                   'software and associated documentation files',
                   'The above copyright notice and this permission notice shall be included',
                   'THE SOFTWARE IS PROVIDED "AS IS"', 'SOFTWARE.'):
        if marker not in license_text:
            raise ValueError('Documentation licence not verified in its entirety')
    data = {key: source[key] for key in ('id', 'title', 'url', 'publisher', 'version',
                                       'license', 'copyrightNotice', 'attribution',
                                       'scopeDescription', 'limitations')}
    data.update(schemaVersion=1, importer=IMPORTER, sourceRepository=source['repository'],
                sourceRevision=source['revision'], licenseUrl=license_url,
                licenseText=license_text, licenseEvidence=[{**license_record, 'text': license_text}],
                sections=[], pageInventory=[], failedPages=[], pendingPages=[],
                excludedPages=source.get('excludedScopes', []),
                corpusCoverage='partial_selection',
                coverage='snapshot',
                fullDocumentEvidence='evidence/parallel-0.10/ia-swiftui/compiled/' + source['id'] + '.json',
                modificationNotice='Sélection documentaire et conditionnement JSON CodeLibre, 2026-12-06. Titres, prose et exemples originaux conservés ; omissions et plages sources déclarées. Aucun exemple exécuté.',
                extractionDescription='Bloc par titre, paragraphe ou code, dans l’ordre original. Coordonnées de lignes/cellules et empreintes conservées ; seule la présentation Markdown est séparée en blocs. Aucun média ni sortie de notebook incorporé.')
    for page in source['pages']:
        source_url = raw_url(source['repository'], page['path'])
        raw, record = downloads.get(source_url, page['sha256'])
        if page['format'] == 'notebook':
            blocks, detail = notebook_originals(raw, page)
        elif page['format'] == 'markdown':
            blocks, media, _ = markdown_originals(raw.decode('utf-8'), page['lineRanges'])
            detail = {'selectedLineRanges': page['lineRanges'],
                      'omissionReason': page['omissionReason'], 'omittedMedia': media,
                      'sourceLines': len(raw.decode('utf-8').splitlines())}
        else:
            raise ValueError('Unreviewed original source format')
        if not any(row['kind'] != 'heading' for row in blocks):
            raise ValueError('Refusing an outline without original explanatory content')
        original = page_url(source['repository'], page['path'])
        page_sections = sections(source['id'], original, blocks)
        changes = {row['heading']: row['navigationStage'] for row in page.get('stageChanges', [])}
        encountered, navigation = set(), page['navigationStage']
        for row in page_sections:
            key = row['title'].strip()
            if key in changes:
                navigation = changes[key]
                encountered.add(key)
            row.update(manualId=source['id'], stage=page['stage'], navigationStage=navigation,
                       sourcePath=page['path'], sourcePageUrl=original,
                       sourceCellIndices=sorted({block['sourceCellIndex'] for block in row['blocks']
                                                 if 'sourceCellIndex' in block}))
        if encountered != set(changes):
            raise ValueError('Reviewed navigation heading not found in the original source')
        data['sections'].extend(page_sections)
        data['pageInventory'].append({'url': original, 'sourceUrl': source_url,
                                      'sourcePath': page['path'], 'sha256': digest(raw),
                                      'bytes': len(raw), 'status': 'integrated',
                                      'accessedAt': record['accessedAt'], 'route': record['route'],
                                      'blocks': len(blocks), 'sections': len(page_sections), **detail})
    data.update(pages=len(data['pageInventory']),
                accessedAt=max(row['accessedAt'] for row in data['pageInventory']),
                snapshot=digest(json.dumps([(row['sourceUrl'], row['sha256']) for row in data['pageInventory']],
                                           ensure_ascii=False, separators=(',', ':')).encode('utf-8')),
                projectScopeMappings=project_scopes(source, data['sections']))
    return data


def publish(data, *, assets=None, evidence=None):
    assets = ASSETS if assets is None else Path(assets)
    evidence = EVIDENCE if evidence is None else Path(evidence)
    if data['id'] not in OWN_IDS or not data['sections'] or not data['licenseText']:
        raise ValueError('Refusing an unowned, empty or unlicensed asset')
    destination = assets / (data['id'] + '.json')
    if destination.exists():
        previous = json.loads(destination.read_bytes())
        if previous.get('importer') != IMPORTER:
            raise ValueError('Preserving an asset not published by this worker')
        if (previous['pages'] > data['pages'] or
                len(previous['sections']) > len(data['sections'])):
            raise ValueError('Refusing to reduce a previously published selection')
    save(destination, data)
    # Reuse the existing compatible packer, but redirect its full-document
    # evidence into this worker's directory. Restore globals for other tests.
    import publish_manuals
    old_assets, old_cache = publish_manuals.ASSETS, publish_manuals.CACHE
    try:
        publish_manuals.ASSETS, publish_manuals.CACHE = assets, evidence
        return publish_manuals.package_manual(destination)
    finally:
        publish_manuals.ASSETS, publish_manuals.CACHE = old_assets, old_cache


def verify_assets(config=None, *, assets=None, evidence=None, source_ids=None):
    config = json.loads(CONFIG.read_text(encoding='utf-8')) if config is None else config
    validate_config(config)
    assets = ASSETS if assets is None else Path(assets)
    evidence = EVIDENCE if evidence is None else Path(evidence)
    downloads = Downloads(folder=evidence / 'downloads', offline=True)
    report = []
    for source in config['sources']:
        identifier = source['id']
        if source_ids is not None and identifier not in source_ids:
            continue
        expected = build_manual(source, downloads)
        raw = (assets / (identifier + '.json')).read_bytes()
        data = json.loads(raw)
        compiled_raw = (evidence / 'compiled' / (identifier + '.json')).read_bytes()
        full = json.loads(compiled_raw)
        if full != expected or digest(compiled_raw) != data['fullDocumentSha256']:
            raise ValueError('Full document does not match the pinned original selection')
        if data['schemaVersion'] != 2 or data['id'] != identifier:
            raise ValueError('Invalid published manual identity or schema')
        for key, value in expected.items():
            if key not in {'schemaVersion', 'sections'} and data.get(key) != value:
                raise ValueError('Published original metadata changed: ' + key)
        recovered, ownership = [], {}
        for part in data['parts']:
            asset = part['asset']
            if (not re.fullmatch(r'assets/manuals/parts/' + re.escape(identifier) + r'-[a-f0-9]{20}\.json', asset)):
                raise ValueError('Invalid owned manual part path')
            content = (assets.parent.parent / asset).read_bytes()
            if digest(content) != part['sha256']:
                raise ValueError('Distributed part integrity mismatch')
            payload = json.loads(content)
            if (payload.get('schemaVersion') != 1 or payload['manualId'] != identifier or
                    len(payload['sections']) != part['sections']):
                raise ValueError('Invalid part owner or section count')
            for row in payload['sections']:
                if row['id'] in ownership or not row['blocks']:
                    raise ValueError('Duplicated or empty distributed section')
                ownership[row['id']] = asset
                recovered.append(row)
        if recovered != [{'id': row['id'], 'blocks': row['blocks']} for row in expected['sections']]:
            raise ValueError('Original blocks changed or lost during packaging')
        if len(data['sections']) != len(recovered):
            raise ValueError('Published navigation and content counts disagree')
        for row, original in zip(data['sections'], expected['sections']):
            for key, value in original.items():
                if key != 'blocks' and row.get(key) != value:
                    raise ValueError('Original section attribution or navigation changed')
            if row['part'] != ownership[row['id']]:
                raise ValueError('Published section points at the wrong part')
        blocks = [block for row in recovered for block in row['blocks']]
        report.append({'id': identifier, 'pages': data['pages'], 'sections': len(recovered),
                       'parts': len(data['parts']), 'blocks': len(blocks),
                       'codeBlocks': sum(row['kind'] == 'code' for row in blocks),
                       'characters': sum(len(row['text']) for row in blocks),
                       'assetSha256': digest(raw), 'sourceRevision': data['sourceRevision'],
                       'originalSelectionMatches': True,
                       'navigationStages': {stage: sum(row['navigationStage'] == stage for row in data['sections'])
                                            for stage in sorted(NAVIGATION_STAGES)},
                       'projectScopeMappings': data['projectScopeMappings']})
    return {'schemaVersion': 1, 'verified': True, 'sources': report}


def probe(urls, offline=False):
    """Read-only source discovery; only our evidence cache is written."""
    downloads = Downloads(offline=offline)

    def load(url):
        try:
            raw, record = downloads.get(url)
            result = {'url': url, 'bytes': len(raw), 'sha256': digest(raw)}
            if url.endswith('.ipynb'):
                notebook = json.loads(raw)
                cells = notebook['cells']
                result['cells'] = {kind: sum(c['cell_type'] == kind for c in cells)
                                   for kind in ('markdown', 'code', 'raw')}
                result['headings'] = [line for c in cells if c['cell_type'] == 'markdown'
                                      for line in ''.join(c['source']).splitlines()
                                      if line.startswith('#')]
            elif '/git/trees/' in url:
                tree = json.loads(raw)
                result.update(treeSha=tree.get('sha'), truncated=tree.get('truncated'),
                              paths=[r['path'] for r in tree.get('tree', [])
                                     if r['path'].endswith(('README.md', 'LICENSE'))])
            else:
                result['text'] = raw.decode('utf-8')[:60000]
            return result
        except Exception as error:
            return {'url': url, 'error': safe_error(error)}

    with ThreadPoolExecutor(max_workers=4) as pool:
        return list(pool.map(load, urls))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--probe', nargs='+', help='Consult reviewed URLs into task evidence only')
    parser.add_argument('--offline', action='store_true')
    parser.add_argument('--only', nargs='+', choices=sorted(OWN_IDS))
    parser.add_argument('--verify', action='store_true', help='Verify only owned assets against cached original bytes')
    args = parser.parse_args()
    if args.probe:
        print(json.dumps(probe(args.probe, args.offline), ensure_ascii=False, indent=2))
        return
    config = json.loads(CONFIG.read_text(encoding='utf-8'))
    validate_config(config)
    if not args.verify:
        baseline = EVIDENCE / 'publication-baseline.json'
        if not baseline.exists():
            index = json.loads((ASSETS / 'index.json').read_bytes())
            published = {row['id']: row.get('offline', False) for row in index['sources']}
            save(baseline, {'sources': [{'id': identifier, 'registered': identifier in published,
                                        'offlineInCentralIndex': published.get(identifier, False),
                                        'assetExisted': (ASSETS / (identifier + '.json')).exists()}
                                       for identifier in sorted(OWN_IDS)]})
        downloads = Downloads(offline=args.offline)
        for source in config['sources']:
            if args.only is None or source['id'] in args.only:
                data = build_manual(source, downloads)
                publish(data)
    result = verify_assets(config, source_ids=args.only)
    save(EVIDENCE / 'verification.json', result)
    print(json.dumps(result, ensure_ascii=False, indent=2))


if __name__ == '__main__':
    try:
        main()
    except Exception as error:
        print(json.dumps({'error': safe_error(error)}, ensure_ascii=False))
        raise SystemExit(1)
