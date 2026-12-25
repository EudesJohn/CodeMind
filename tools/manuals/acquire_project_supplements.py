"""Acquire exactly two pinned project supplements; never edit a shared catalog.

Original UTF-8 response bytes, receipts and editable sources are retained. The
Markdown partition records every source line, including comments, tables and
fence wrappers; source code is never run. Existing output bytes must match.
"""
from __future__ import annotations

import argparse
from copy import deepcopy
from datetime import datetime
import hashlib
import json
from pathlib import Path
import re
import sys
from tempfile import TemporaryDirectory
from urllib.error import HTTPError

ROOT = Path(__file__).resolve().parents[2]
CONFIG = Path(__file__).with_name('project_supplements_sources.json')
EVIDENCE = ROOT / 'evidence/course-completion-0.11/project-supplements'
ASSETS = ROOT / 'app/assets/manuals'
IMPORTER = 'project-supplements-0.11-v1'
OWN_IDS = frozenset({'typescript-dom-project', 'arduino-blink-source'})
TS_PAGE = 'https://www.typescriptlang.org/docs/handbook/dom-manipulation.html'
BLINK_PAGE = ('https://github.com/arduino/arduino-examples/blob/'
              '50b66a3ce1e4e5e69cd96d3af5ca41a3383b311a/examples/01.Basics/Blink/Blink.ino')
PINNED = {
    'typescript-dom-project': {
        'course': 'typescript', 'page': TS_PAGE,
        'revision': '4d5141c3fdf9c241ee2f1a8cf9042c7334778924',
        'url': ('https://raw.githubusercontent.com/microsoft/TypeScript-Website/'
                '4d5141c3fdf9c241ee2f1a8cf9042c7334778924/packages/documentation/'
                'copy/en/tutorials/DOM%20Manipulation.md'),
        'sha256': '92a80601fd133df4c094125910fa6eed574055d79ddc3a50ccbf3281ee95d026',
        'bytes': 11219,
    },
    'arduino-blink-source': {
        'course': 'arduino', 'page': BLINK_PAGE,
        'revision': '50b66a3ce1e4e5e69cd96d3af5ca41a3383b311a',
        'url': ('https://raw.githubusercontent.com/arduino/arduino-examples/'
                '50b66a3ce1e4e5e69cd96d3af5ca41a3383b311a/examples/01.Basics/Blink/Blink.ino'),
        'sha256': 'ed145f605f664abd7705eacd575d365609f50b27617526ac3de2841e4f9a6d90',
        'bytes': 1283,
    },
}
TS_LICENSE = {
    'url': ('https://raw.githubusercontent.com/microsoft/TypeScript-Website/'
            '4d5141c3fdf9c241ee2f1a8cf9042c7334778924/LICENSE'),
    'sha256': 'd6239afa918961b465b07bf7411cbe34ff6685854f58553db7966f4881a0211f',
    'bytes': 19047,
}
RESOURCES = {record['url']: record for record in [*PINNED.values(), TS_LICENSE]}
sys.path.insert(0, str(ROOT / 'tools/documentary'))
from network import fetch  # noqa: E402
from manual_content import sections  # noqa: E402
import publish_manuals  # noqa: E402


def digest(raw):
    return hashlib.sha256(raw).hexdigest()


def json_bytes(value):
    return json.dumps(value, ensure_ascii=False, separators=(',', ':')).encode('utf-8')


def load(path):
    return json.loads(Path(path).read_bytes())


def child(root, relative):
    root = Path(root).resolve()
    relative = Path(relative)
    if relative.is_absolute() or '..' in relative.parts:
        raise ValueError('Unsafe owned output path')
    result = root / relative
    if result.is_symlink() or not result.resolve().is_relative_to(root):
        raise ValueError('Output or cache escapes its owned directory')
    return result


def create_or_match(path, raw):
    """Never replace pre-existing bytes, including another worker's output."""
    path = Path(path)
    if path.is_symlink():
        raise ValueError('Refusing a symbolic output path')
    if path.exists():
        if path.read_bytes() != raw:
            raise ValueError('Existing output differs; preserving its bytes: ' + path.name)
        return
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open('xb') as stream:
        stream.write(raw)


def validate_config(config):
    sources = config.get('sources', [])
    if (config.get('schemaVersion') != 1 or len(sources) != 2 or
            {s.get('id') for s in sources} != OWN_IDS):
        raise ValueError('Exactly the two assigned source identities are required')
    for source in sources:
        identifier = source['id']
        expected = PINNED[identifier]
        if (source.get('documentId') != identifier or
                source.get('asset') != f'assets/manuals/{identifier}.json' or
                source.get('courseIds') != [expected['course']] or
                source.get('revision') != expected['revision'] or
                source.get('url') != expected['page'] or
                source.get('navigationStage') != 'projects'):
            raise ValueError('Unassigned identity, canonical URL, revision or stage')
        original = source.get('original', {})
        if any(original.get(key) != expected[key] for key in ('url', 'sha256', 'bytes')):
            raise ValueError('Unreviewed original resource')
        if identifier == 'typescript-dom-project':
            if source.get('licenseOriginal') != TS_LICENSE or 'CC BY 4.0' not in source.get('license', ''):
                raise ValueError('Pinned full TypeScript licence required')
        elif ('licenseOriginal' in source or 'CC BY' in source.get('license', '') or
              source.get('licenseUrl') != BLINK_PAGE):
            raise ValueError('Blink requires its own public-domain declaration')
        if not all(source.get(key) for key in ('title', 'publisher', 'attribution', 'rights',
                                               'version', 'limitations', 'scopeDescription')):
            raise ValueError('Missing source notices or limitations')
    mappings = config.get('projectMappings', [])
    if {(m.get('courseId'), m.get('projectId')) for m in mappings} != {
            ('typescript', 'typed-dom'), ('arduino', 'blink')} or len(mappings) != 2:
        raise ValueError('Unexpected project mapping identities')
    for mapping in mappings:
        if (mapping.get('notesKey') != f"manual-project:{mapping['courseId']}:{mapping['projectId']}" or
                mapping.get('proposedSource') not in OWN_IDS or
                mapping.get('proposedScope') != PINNED[mapping['proposedSource']]['page']):
            raise ValueError('Project mapping would change notebook identity or scope')
    return sources


def validate_receipt(url, raw, receipt):
    expected = RESOURCES[url]
    if (digest(raw) != expected['sha256'] or len(raw) != expected['bytes'] or
            receipt.get('requestedUrl') != url or receipt.get('url') != url or
            receipt.get('sha256') != digest(raw) or receipt.get('bytes') != len(raw) or
            receipt.get('httpStatus') != 200 or receipt.get('route') != 'configured_proxy' or
            receipt.get('tlsVerification') is not True or receipt.get('requireProxy') is not True or
            receipt.get('redirects') != [] or receipt.get('charset') != 'utf-8' or
            receipt.get('contentType') not in {'text/plain', 'text/markdown'}):
        raise ValueError('Original digest, size, receipt or transport mismatch')
    date = datetime.fromisoformat(receipt.get('accessedAt', '').replace('Z', '+00:00'))
    if date.tzinfo is None or date.utcoffset() is None:
        raise ValueError('Undated source receipt')
    raw.decode('utf-8', errors='strict')


class Downloads:
    def __init__(self, folder=None, *, offline=False):
        self.folder = Path(folder) if folder is not None else EVIDENCE / 'responses'
        self.offline = offline

    def get(self, url):
        if url not in RESOURCES:
            raise ValueError('URL outside the exact pinned HTTPS allowlist')
        key = digest(url.encode('utf-8'))
        body = child(self.folder, key + '.body')
        metadata = child(self.folder, key + '.json')
        if body.exists() or metadata.exists():
            if not body.exists() or not metadata.exists():
                raise ValueError('Incomplete original cache; no implicit replacement')
            raw, receipt = body.read_bytes(), load(metadata)
            validate_receipt(url, raw, receipt)
            return raw, receipt
        if self.offline:
            raise ValueError('Missing offline original')
        try:
            response = fetch(url, {'raw.githubusercontent.com'}, require_proxy=True,
                             limit=128 * 1024)
        except HTTPError as error:
            code = error.code
            error.close()
            raise ValueError('Source request failed: HTTP ' + str(code)) from None
        except Exception as error:
            raise ValueError('Source request failed: ' + type(error).__name__) from None
        raw = response.body
        receipt = {
            'requestedUrl': url, 'url': response.url, 'httpStatus': 200,
            'sha256': response.sha256, 'bytes': len(raw),
            'accessedAt': response.accessed_at, 'route': response.route,
            'contentType': response.content_type, 'charset': response.charset,
            'redirects': response.redirects, 'requireProxy': True, 'tlsVerification': True,
            'bodyFile': body.name,
        }
        validate_receipt(url, raw, receipt)
        create_or_match(body, raw)
        create_or_match(metadata, json_bytes(receipt))
        return raw, receipt


def markdown_original(text):
    """Partition exact source lines; only Markdown wrappers become metadata.

    Unlike a renderer, this keeps inline HTML, comments, links, escaped fences
    and tables literally. Every line is classified, including blank lines.
    """
    lines = text.splitlines(keepends=True)
    blocks, inventory, paragraph = [], [], []

    def mark(kind, start, stop, **extra):
        raw = ''.join(lines[start:stop])
        inventory.append({'kind': kind, 'startLine': start + 1, 'endLine': stop,
                          'sha256': digest(raw.encode('utf-8')), **extra})

    def append(kind, value, start, stop, **extra):
        if not value.strip():
            raise ValueError('Empty original content block')
        blocks.append({'kind': kind, 'text': value, 'anchor': '',
                       'sourceStartLine': start + 1, 'sourceEndLine': stop,
                       'sourceSliceSha256': digest(''.join(lines[start:stop]).encode('utf-8')),
                       **extra})
        mark(kind, start, stop, blockIndex=len(blocks) - 1)

    def flush():
        if paragraph:
            start, stop = paragraph[0], paragraph[-1] + 1
            append('text', ''.join(lines[start:stop]), start, stop)
            paragraph.clear()

    cursor, frontmatter = 0, ''
    if lines and lines[0].strip() == '---':
        end = next((n for n in range(1, len(lines)) if lines[n].strip() == '---'), None)
        if end is None:
            raise ValueError('Unterminated original frontmatter')
        frontmatter = ''.join(lines[:end + 1])
        mark('frontmatter', 0, end + 1)
        cursor = end + 1
    while cursor < len(lines):
        line = lines[cursor]
        plain = line.rstrip('\r\n')
        opening = re.fullmatch(r' {0,3}(`{3,}|~{3,})([^\r\n]*)', plain)
        if opening:
            flush()
            fence, info, wrapper = opening[1], opening[2].strip(), cursor
            if fence[0] == '`' and '`' in info:
                raise ValueError('Invalid Markdown opening fence')
            mark('opening_fence', cursor, cursor + 1, info=info)
            cursor += 1
            start = cursor
            closing = re.compile(r' {0,3}' + re.escape(fence[0]) + '{' + str(len(fence)) + r',}[ \t]*')
            while cursor < len(lines) and not closing.fullmatch(lines[cursor].rstrip('\r\n')):
                cursor += 1
            if cursor == len(lines):
                raise ValueError('Unterminated original code fence')
            if cursor > start:
                append('code', ''.join(lines[start:cursor]), start, cursor,
                       language=info.split()[0] if info else '', fenceInfo=info,
                       sourceWrapperStartLine=wrapper + 1, sourceWrapperEndLine=cursor + 1)
            mark('closing_fence', cursor, cursor + 1)
            cursor += 1
            continue
        heading = re.fullmatch(r'(#{1,6})[ \t]+(.+?)[ \t]*#*[ \t]*', plain)
        if heading:
            flush()
            append('heading', heading[2], cursor, cursor + 1, depth=len(heading[1]))
        elif not plain.strip():
            flush()
            mark('blank', cursor, cursor + 1)
        else:
            paragraph.append(cursor)
        cursor += 1
    flush()
    numbered = [n for span in inventory for n in range(span['startLine'], span['endLine'] + 1)]
    if numbered != list(range(1, len(lines) + 1)):
        raise ValueError('Source partition lost or duplicated original lines')
    return blocks, {'sourceLines': len(lines), 'frontmatter': frontmatter,
                    'lineInventory': inventory,
                    'codeBlocks': sum(b['kind'] == 'code' for b in blocks),
                    'tableRows': sum(line.lstrip().startswith('|') for line in lines)}


def build_manual(source, downloads):
    identifier = source['id']
    raw, receipt = downloads.get(source['original']['url'])
    text = raw.decode('utf-8')
    data = {key: deepcopy(source[key]) for key in (
        'id', 'title', 'url', 'publisher', 'language', 'license', 'licenseUrl',
        'attribution', 'version', 'rights', 'scopeDescription', 'limitations',
        'coverage', 'corpusCoverage')}
    license_receipts = []
    if identifier == 'typescript-dom-project':
        license_raw, license_receipt = downloads.get(TS_LICENSE['url'])
        license_text = license_raw.decode('utf-8')
        if not all(marker in license_text for marker in (
                'Attribution 4.0 International', 'Licensed Rights', 'Share', 'Attribution')):
            raise ValueError('Full original TypeScript licence is missing')
        blocks, details = markdown_original(text)
        if (not details['frontmatter'].startswith('---\n') or
                'permalink: /docs/handbook/dom-manipulation.html' not in details['frontmatter'] or
                not blocks or blocks[0]['text'] != 'DOM Manipulation' or
                not any(block['kind'] == 'code' for block in blocks)):
            raise ValueError('Original is not the reviewed DOM page with fenced examples')
        license_receipts = [{**license_receipt, 'role': 'document-license', 'text': license_text}]
        license_notice = 'CC BY 4.0 du document ; aucune exception de code distincte attribuée.'
    else:
        opening = re.match(r'/\*.*?\*/', text, flags=re.S)
        declaration = 'This example code is in the public domain.'
        if (opening is None or declaration not in opening[0] or
                not all(name in opening[0] for name in ('Scott Fitzgerald', 'Arturo Guadalupi', 'Colby Newman'))):
            raise ValueError('Original Blink header or public-domain declaration is missing')
        blocks = [{'kind': 'code', 'text': text, 'anchor': '', 'language': 'cpp',
                   'sourceStartLine': 1, 'sourceEndLine': len(text.splitlines()),
                   'sourceSliceSha256': digest(raw)}]
        details = {'sourceLines': len(text.splitlines()), 'codeBlocks': 1,
                   'lineInventory': [{'kind': 'code', 'startLine': 1,
                                      'endLine': len(text.splitlines()), 'sha256': digest(raw),
                                      'blockIndex': 0}]}
        license_text = opening[0]
        license_notice = ('Déclaration de domaine public reproduite depuis le commentaire original '
                          'de Blink.ino ; aucun contrat CC BY attribué à ce fichier.')
        license_receipts = [{**receipt, 'role': 'source-header-public-domain-declaration',
                             'text': license_text}]
    records = sections(identifier, source['url'], blocks)
    for record in records:
        record.update(title=record['title'] if identifier == 'typescript-dom-project' else 'Blink.ino',
                      manualId=identifier, stage=source['stage'], navigationStage='projects',
                      sourcePath=source['original']['path'], sourcePageUrl=source['url'],
                      sourceRevision=source['revision'])
    original = {**receipt, 'path': source['original']['path'], 'text': text,
                'canonicalUrl': source['url'], 'encoding': 'utf-8'}
    data.update(
        schemaVersion=1, importer=IMPORTER, sourceRepository=source['repository'],
        sourceRevision=source['revision'], licenseText=license_text,
        licenseEvidence=license_receipts, licenseNotice=license_notice,
        pages=1, sections=records, failedPages=[], pendingPages=[],
        navigationStages=['projects'], scopes=[source['url']],
        pageInventory=[{**receipt, 'url': source['url'], 'sourceUrl': receipt['requestedUrl'],
                        'sourcePath': source['original']['path'], 'status': 'integrated',
                        'sections': len(records), 'blocks': len(blocks), **details}],
        editableSources=[original], unalteredOriginals=[original],
        accessedAt=max(r['accessedAt'] for r in [receipt, *license_receipts]),
        snapshot=digest(json_bytes([(r['requestedUrl'], r['sha256']) for r in [receipt, *license_receipts]])),
        modifications=('Conditionnement JSON et parties locales. Source originale UTF-8 intégrale '
                       'conservée avec empreinte ; aucune traduction, synthèse ou exécution. '
                       'Les URL de section restent la page canonique exacte, sans ancre inventée.'),
    )
    return data


def recover(data, assets):
    identifier = data['id']
    if identifier not in OWN_IDS or data.get('importer') != IMPORTER or data.get('schemaVersion') != 2:
        raise ValueError('Unowned manual or wrong packaging schema')
    recovered, owners = [], {}
    for part in data.get('parts', []):
        pattern = r'assets/manuals/parts/' + re.escape(identifier) + r'-[a-f0-9]{20}\.json'
        if not re.fullmatch(pattern, part['asset']):
            raise ValueError('Unowned manual part path')
        raw = child(Path(assets).parent.parent, part['asset']).read_bytes()
        if digest(raw) != part['sha256']:
            raise ValueError('Distributed part digest mismatch')
        payload = json.loads(raw)
        if payload.get('manualId') != identifier or payload.get('schemaVersion') != 1 or len(payload['sections']) != part['sections']:
            raise ValueError('Part owner or section count mismatch')
        for row in payload['sections']:
            if row['id'] in owners or not row['blocks']:
                raise ValueError('Repeated or empty distributed section')
            owners[row['id']] = part['asset']
            recovered.append(row)
    if len(recovered) != len(data['sections']) or any(owners.get(r['id']) != r['part'] for r in data['sections']):
        raise ValueError('Missing or misdirected navigation section')
    return recovered


def verify_manual(source, expected, assets, evidence):
    identifier = source['id']
    asset = child(assets, identifier + '.json')
    raw = asset.read_bytes()
    data = json.loads(raw)
    compiled = child(evidence, 'compiled/' + identifier + '.json').read_bytes()
    if compiled != json_bytes(expected) or digest(compiled) != data.get('fullDocumentSha256'):
        raise ValueError('Compiled document differs from original source build')
    for key, value in expected.items():
        if key not in {'schemaVersion', 'sections'} and data.get(key) != value:
            raise ValueError('Original notices or metadata changed: ' + key)
    recovered = recover(data, assets)
    if recovered != [{'id': s['id'], 'blocks': s['blocks']} for s in expected['sections']]:
        raise ValueError('Original prose or code changed during packaging')
    for original, published in zip(expected['sections'], data['sections']):
        if any(published.get(k) != v for k, v in original.items() if k != 'blocks'):
            raise ValueError('Section source or navigation changed during packaging')
    original = data['unalteredOriginals'][0]
    if (digest(original['text'].encode('utf-8')) != source['original']['sha256'] or
            len(original['text'].encode('utf-8')) != source['original']['bytes']):
        raise ValueError('Editable original bytes changed')
    blocks = [b for s in recovered for b in s['blocks']]
    return {'id': identifier, 'asset': source['asset'], 'assetSha256': digest(raw),
            'pages': 1, 'sections': len(recovered), 'parts': len(data['parts']),
            'blocks': len(blocks), 'codeBlocks': sum(b['kind'] == 'code' for b in blocks),
            'characters': sum(len(b['text']) for b in blocks),
            'sourceLines': data['pageInventory'][0]['sourceLines'],
            'sourceSha256': source['original']['sha256'],
            'canonicalUrl': source['url'], 'allOriginalBlocksPreserved': True,
            'originalBytesPreserved': True, 'snapshot': data['snapshot']}


def publish_documents(documents, assets, evidence):
    """Stage with the production packager; copy only new owned exact outputs."""
    evidence = Path(evidence)
    temp_root = child(evidence, 'temporary')
    temp_root.mkdir(parents=True, exist_ok=True)
    pending = []
    with TemporaryDirectory(dir=temp_root) as folder:
        stage = Path(folder)
        stage_assets = stage / 'app/assets/manuals'
        stage_evidence = stage / 'evidence'
        old_assets, old_cache = publish_manuals.ASSETS, publish_manuals.CACHE
        try:
            publish_manuals.ASSETS, publish_manuals.CACHE = stage_assets, stage_evidence
            for identifier, document in documents.items():
                if identifier not in OWN_IDS or document.get('importer') != IMPORTER:
                    raise ValueError('Unassigned document publication')
                path = stage_assets / (identifier + '.json')
                create_or_match(path, json_bytes(document))
                packaged, _ = publish_manuals.package_manual(path)
                pending.append((child(assets, identifier + '.json'), path.read_bytes()))
                compiled = stage_evidence / 'compiled' / path.name
                pending.append((child(evidence, 'compiled/' + path.name), compiled.read_bytes()))
                for part in packaged['parts']:
                    pending.append((child(Path(assets).parent.parent, part['asset']),
                                    (stage / 'app' / part['asset']).read_bytes()))
        finally:
            publish_manuals.ASSETS, publish_manuals.CACHE = old_assets, old_cache
    # Fail before touching any destination if one existing output disagrees.
    for path, raw in pending:
        if path.is_symlink() or path.exists() and path.read_bytes() != raw:
            raise ValueError('Existing output differs; preserving all published assets')
    for path, raw in pending:
        create_or_match(path, raw)


def run(config=None, *, assets=None, evidence=None, offline=False, verify_only=False,
        download_only=False, only=None):
    config = load(CONFIG) if config is None else config
    sources = validate_config(config)
    if only is not None:
        if not only or len(set(only)) != len(only) or set(only) - OWN_IDS:
            raise ValueError('Unknown or duplicated requested source')
        sources = [s for s in sources if s['id'] in only]
    assets = ASSETS if assets is None else Path(assets)
    evidence = EVIDENCE if evidence is None else Path(evidence)
    downloads = Downloads(evidence / 'responses', offline=offline or verify_only)
    if download_only:
        urls = [s['original']['url'] for s in sources]
        urls.extend(s['licenseOriginal']['url'] for s in sources if s.get('licenseOriginal'))
        results = [downloads.get(url)[1] for url in urls]
        return {'downloadedResources': len(results), 'receipts': results}
    documents = {s['id']: build_manual(s, downloads) for s in sources}
    if not verify_only:
        publish_documents(documents, assets, evidence)
    reports = [verify_manual(s, documents[s['id']], assets, evidence) for s in sources]
    report = {'schemaVersion': 1, 'verified': True, 'importer': IMPORTER,
              'sources': reports, 'sourceCodeExecuted': False, 'sharedCatalogWritten': False}
    if not verify_only:
        suffix = '-' + '-'.join(sorted(only)) if only is not None else ''
        create_or_match(child(evidence, 'verification' + suffix + '.json'), json_bytes(report))
        delivered = []
        for source, result in zip(sources, reports):
            data = load(assets / (source['id'] + '.json'))
            summary = {k: deepcopy(source[k]) for k in ('id', 'documentId', 'courseIds', 'asset',
                       'title', 'url', 'license', 'licenseUrl', 'publisher', 'attribution',
                       'scopeDescription', 'limitations', 'version', 'rights')}
            summary.update(status='accessed', offline=True, coverage='snapshot', pages=1,
                           sectionCount=result['sections'], parts=result['parts'],
                           assetSha256=result['assetSha256'], sourceRevision=source['revision'],
                           accessedAt=data['accessedAt'], failedPages=0, pendingPages=0,
                           navigationStages=['projects'], stages=[source['stage']])
            delivered.append(summary)
        mappings = [m for m in config['projectMappings'] if m['proposedSource'] in documents]
        create_or_match(child(evidence, 'integration' + suffix + '.json'), json_bytes({
            'schemaVersion': 1, 'sources': delivered, 'projectMappings': mappings}))
    return report


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--offline', action='store_true')
    parser.add_argument('--verify', action='store_true')
    parser.add_argument('--download-only', action='store_true')
    parser.add_argument('--only', nargs='+', choices=sorted(OWN_IDS))
    args = parser.parse_args()
    try:
        result = run(offline=args.offline, verify_only=args.verify,
                     download_only=args.download_only, only=args.only)
    except (ValueError, OSError, KeyError) as error:
        # Only our own errors are printed; URL/network exceptions were sanitized.
        print(json.dumps({'verified': False, 'errorType': type(error).__name__,
                          'error': str(error) if isinstance(error, ValueError) else 'Owned source/output check failed'}))
        return 1
    print(json.dumps(result, ensure_ascii=False))
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
