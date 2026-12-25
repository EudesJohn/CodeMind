"""Build the learner's offline library from licensed originals and audit metadata.

No generated teaching text, invented authors, translated prose or fabricated
review. Captures are original documents, NOT editorially approved courses.
The separate registry enforces publication of future reviewed course versions.
"""
from __future__ import annotations

import argparse
from concurrent.futures import ThreadPoolExecutor
from datetime import datetime, timezone
import hashlib
import json
from pathlib import Path
import re
import urllib.parse

from extract import extract_html
from network import fetch
from registry import Registry
from beginner_sources import extend_library


ROOT = Path(__file__).resolve().parents[2]
CACHE = ROOT / 'evidence/documentary/captures/python-3.14'
ASSET = ROOT / 'app/assets/documentary/library.json'
HOSTS = {'docs.python.org'}
BASE = 'https://docs.python.org/fr/3.14/'
CHAPTERS = ('appetite', 'interpreter', 'introduction', 'controlflow', 'datastructures',
            'modules', 'inputoutput', 'errors', 'classes', 'stdlib', 'stdlib2',
            'venv', 'whatnow', 'interactive', 'floatingpoint', 'appendix')
# Exact PSF v2 agreement read on 2026-12-05, extracted by code-libre-html/2.
# A changed agreement blocks refresh until its terms are examined again.
PSF_AGREEMENT_SHA256 = 'a3a9a29131e40b0a5f46b43f183536dd3d5a6f04acb8be4555784d5a44e3c906'
TRANSFORM = ('Texte original extrait du HTML ; espaces de prose normalisés. '
             'Mise en page, illustrations et liens internes de prose non reproduits. '
             'Blocs de code conservés en texte. Aucune traduction ni reformulation ajoutée.')


def sha(text: str) -> str:
    return hashlib.sha256(text.encode('utf-8')).hexdigest()


def write_json(path: Path, value):
    path.parent.mkdir(parents=True, exist_ok=True)
    temporary = path.with_suffix(path.suffix + '.tmp')
    temporary.write_text(json.dumps(value, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
    temporary.replace(path)


def capture(path: str, require_proxy: bool) -> dict:
    download = fetch(BASE + path, HOSTS, require_proxy=require_proxy)
    if download.content_type != 'text/html':
        raise ValueError('Unexpected document type: ' + path)
    parsed = extract_html(download.body.decode(download.charset, errors='strict'))
    raw_path = CACHE / 'raw' / (download.sha256 + '.html')
    raw_path.parent.mkdir(parents=True, exist_ok=True)
    if not raw_path.exists():
        raw_path.write_bytes(download.body)
    return {'path': path, 'url': download.url, 'rawSha256': download.sha256,
            'accessedAt': download.accessed_at, 'route': download.route, **parsed}


def refresh(require_proxy: bool) -> dict:
    license_doc = capture('license.html', require_proxy)
    agreements = [b for b in license_doc['blocks']
                  if b['text'].startswith('1. This LICENSE AGREEMENT is between the Python Software Foundation')]
    if len(agreements) != 1 or agreements[0]['sha256'] != PSF_AGREEMENT_SHA256:
        raise ValueError('PSF licence changed: a new rights review is required before acquisition.')
    copyright_doc = capture('copyright.html', require_proxy)
    index = capture('tutorial/index.html', require_proxy)
    paths = {urllib.parse.urljoin(index['url'], link['href']).split('#')[0] for link in index['links']}
    expected = [f'tutorial/{name}.html' for name in CHAPTERS]
    if any(BASE + path not in paths for path in expected):
        raise ValueError('The upstream tutorial structure changed; inspect its new table of contents.')
    # Small bounded concurrency; no recursive crawler or automatic third-party access.
    with ThreadPoolExecutor(max_workers=3) as pool:
        chapters = list(pool.map(lambda path: capture(path, require_proxy), expected))
    result = {'schemaVersion': 1, 'capturedAt': datetime.now(timezone.utc).isoformat(),
              'licenseAgreementSha256': PSF_AGREEMENT_SHA256,
              'notices': [copyright_doc, license_doc], 'index': index, 'chapters': chapters}
    write_json(CACHE / (sha(json.dumps(result, ensure_ascii=False)) + '.json'), result)
    write_json(CACHE / 'manifest.json', result)
    return result


def compile_library(captures: dict) -> dict:
    if captures['licenseAgreementSha256'] != PSF_AGREEMENT_SHA256:
        raise ValueError('Unknown licence review.')
    inventory = json.loads((ROOT / 'docs/documentary/generated/2026-12-05/courses.json').read_text(encoding='utf-8'))
    probes = json.loads((ROOT / 'docs/documentary/generated/2026-12-05/course-source-consultations.json').read_text(encoding='utf-8'))
    probes = {p['id'].removeprefix('declared-'): p for p in probes['results']}
    sources = []
    for course in inventory:
        probe = probes.get(course['id'], {})
        sources.append({
            'id': 'reference-' + course['id'], 'courseId': course['id'],
            'courseName': course['name'], 'domain': course['domain'],
            'title': probe.get('title') or 'Référence déclarée — ' + course['name'],
            'url': course['reference_declared'], 'accessedAt': probe.get('consulted_at'),
            'accessStatus': probe.get('access_result', 'not_consulted'),
            'status': 'reference_only', 'publisher': None, 'version': None,
            'publishedAt': None, 'license': None, 'reviewedAt': None,
            'unknownReason': 'Métadonnées de consultation uniquement. Auteur, édition, droits et contenu restent à contrôler.',
            'evidenceSha256': probe.get('response_sha256'),
        })
    notices = []
    for item in captures['notices']:
        text = '\n\n'.join(b['text'] for b in item['blocks'])
        notices.append({'id': 'python-' + Path(item['path']).stem,
                        'title': item['title'], 'url': item['url'], 'text': text,
                        'sha256': sha(text), 'rawSha256': item['rawSha256']})
    documents = []
    for chapter in captures['chapters']:
        edition = re.search(r'Documentation Python ([\d.]+)', chapter['title'])
        if not edition:
            raise ValueError('Python edition not observed in the original document.')
        document_id = 'python-' + Path(chapter['path']).stem + '-' + chapter['rawSha256'][:16]
        blocks = [{**block, 'id': document_id + ':' + str(index),
                   'anchor': block['anchor'] or ''} for index, block in enumerate(chapter['blocks'])]
        documents.append({
            'id': document_id, 'courseId': 'python', 'sourceId': 'reference-python',
            'title': next(b['text'] for b in blocks if b['kind'] == 'heading'),
            'url': chapter['url'], 'edition': edition.group(1),
            'language': 'fr (traduction officielle, passages anglais possibles)',
            'publisher': 'Python Software Foundation', 'publishedAt': None,
            'publicationUnknownReason': 'La date de publication de cette page n’est pas établie par la capture.',
            'accessedAt': chapter['accessedAt'], 'route': chapter['route'],
            'rawSha256': chapter['rawSha256'], 'extractor': chapter['extractor'],
            'status': 'original_capture', 'reviewedAt': None,
            'license': 'PSF-2.0', 'licenseUrl': BASE + 'license.html',
            'licenseAgreementSha256': PSF_AGREEMENT_SHA256,
            'noticeIds': [n['id'] for n in notices], 'transformation': TRANSFORM,
            'rights': {'retainText': True, 'redistribute': True, 'lexicalIndex': True,
                       'sendToModel': False, 'embed': False, 'adapt': False},
            'blocks': blocks,
        })
    return extend_library({'schemaVersion': 1, 'generatedAt': captures['capturedAt'],
                           'sources': sources, 'documents': documents, 'notices': notices})


def validate_library(package: dict):
    if package.get('schemaVersion') != 1:
        raise ValueError('Unsupported library schema.')
    identifiers = set()
    for item in [*package['sources'], *package['documents'], *package['notices']]:
        if item['id'] in identifiers:
            raise ValueError('Duplicate library identifier.')
        identifiers.add(item['id'])
        parsed = urllib.parse.urlsplit(item['url'])
        if parsed.scheme != 'https' or not parsed.hostname or parsed.username or parsed.password or parsed.port not in {None, 443}:
            raise ValueError('Unsafe original URL.')
    notices = {n['id'] for n in package['notices']}
    sources = {s['id'] for s in package['sources']}
    for notice in package['notices']:
        if sha(notice['text']) != notice['sha256']:
            raise ValueError('Notice integrity mismatch.')
    for doc in package['documents']:
        if doc['sourceId'] not in sources or not doc['noticeIds'] or not set(doc['noticeIds']) <= notices:
            raise ValueError('Missing original provenance or licence notice.')
        if doc['status'] != 'original_capture' or doc['reviewedAt'] is not None:
            raise ValueError('Acquisition cannot approve a course.')
        if not all(doc['rights'].get(op) for op in ['retainText', 'redistribute', 'lexicalIndex']):
            raise ValueError('Required document usage is not authorized.')
        for block in doc['blocks']:
            if sha(block['text']) != block['sha256'] or block['kind'] not in {'text', 'code', 'heading'}:
                raise ValueError('Passage integrity mismatch.')
            if block['id'] in identifiers:
                raise ValueError('Duplicate passage identifier.')
            identifiers.add(block['id'])


def envelope(package: dict) -> dict:
    validate_library(package)
    text = json.dumps(package, ensure_ascii=False, separators=(',', ':'))
    return {'schemaVersion': 1, 'sha256': sha(text), 'payload': text}


def verify_asset(path: Path = ASSET) -> dict:
    outer = json.loads(path.read_text(encoding='utf-8'))
    if outer['schemaVersion'] != 1 or sha(outer['payload']) != outer['sha256']:
        raise ValueError('Package integrity mismatch.')
    payload = json.loads(outer['payload'])
    validate_library(payload)
    return payload


def record_captures(package: dict):
    path = ROOT / 'evidence/documentary/editorial.sqlite3'
    registry = Registry(path)
    try:
        if not registry.db.execute('SELECT 1 FROM actors LIMIT 1').fetchone():
            registry.bootstrap('local-owner')
            registry.grant('local-owner', 'source-importer', 'collector')
            registry.grant('local-owner', 'licence-review', 'rights')
        for doc in package['documents']:
            version = registry.create('source-importer', doc['sourceId'], {
                'url': doc['url'], 'raw_sha256': doc['rawSha256'], 'blocks': doc['blocks'],
                'metadata': {k: v for k, v in doc.items() if k != 'blocks'},
                'operations': ['retain_text', 'redistribute', 'lexical_index'],
            })
            for operation in ['retain_text', 'redistribute', 'lexical_index']:
                if not registry.allowed(version, operation):
                    registry.decide_right('licence-review', version, operation, 'allowed',
                                          doc['license'] + '; ' + doc['licenseUrl'] +
                                          '; capture sha256=' + doc['rawSha256'])
            # No fabricated disciplinary review or editorial transition.
    finally:
        registry.close()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--refresh', action='store_true', help='Explicitly consult the fixed Python source list.')
    parser.add_argument('--require-proxy', action='store_true', help='Fail rather than bypass the configured proxy.')
    parser.add_argument('--verify', action='store_true', help='Verify the bundled package without any network access.')
    args = parser.parse_args()
    if args.verify:
        package = verify_asset()
    else:
        captures = refresh(args.require_proxy) if args.refresh else json.loads((CACHE / 'manifest.json').read_text(encoding='utf-8'))
        package = compile_library(captures)
        packed = envelope(package)
        record_captures(package)
        write_json(ASSET, packed)
        verify_asset()
    print(json.dumps({'sources': len(package['sources']), 'original_documents': len(package['documents']),
                      'passages': sum(len(d['blocks']) for d in package['documents']),
                      'reviewed_courses': 0, 'asset': str(ASSET)}, ensure_ascii=True))


if __name__ == '__main__':
    main()
