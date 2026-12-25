"""Append recovered original pages without rewriting existing manual passages.

Only URLs already recorded as failed are retried by default. The pending queue
is opt-in and remains recorded; a technical batch never declares a course done.
The coordinator updates the shared index after all parallel imports finish.
"""
from __future__ import annotations

import argparse
from concurrent.futures import ThreadPoolExecutor
from datetime import datetime, timezone
import hashlib
import json
from pathlib import Path
from urllib.parse import urldefrag, urlsplit

from build_manuals import ROOT, acquire, write
from manual_content import canonical_page, sections


def append_recovered(manual: dict, results: list[tuple[str, dict]]) -> tuple[dict, dict | None, dict]:
    """Return updated metadata, an optional new part and a factual receipt."""
    original_ids = {row['id'] for row in manual['sections']}
    known_pages = {urldefrag(row['url'])[0] for row in manual['sections']}
    additions, metadata, resolved, recoveries, remaining = [], [], set(), [], []
    scopes = manual.get('scopes') or [manual['url']]
    for requested, page in results:
        if page.get('status') != 'accessed' or not page.get('blocks'):
            remaining.append({'url': requested, 'reason': page.get('error') or 'Contenu non extrait'})
            continue
        actual = urldefrag(page['url'])[0]
        # A redirected page must still be inside the existing licensed scope.
        if canonical_page(actual, requested, scopes) is None:
            remaining.append({'url': requested, 'reason': 'Redirection hors du périmètre déclaré'})
            continue
        if actual not in known_pages:
            rows = sections(manual['id'], actual, page['blocks'])
            rows = [row for row in rows if row['id'] not in original_ids]
            if not rows:
                remaining.append({'url': requested, 'reason': 'Aucune nouvelle section lisible'})
                continue
            for row in rows:
                row.update(stage=manual['title'], manualId=manual['id'])
                additions.append({'id': row['id'], 'blocks': row['blocks']})
                heading = next((block for block in row['blocks'] if block['kind'] == 'heading'), {})
                excerpt = next((block['text'][:512] for block in row['blocks'] if block['kind'] == 'text'), '')
                metadata.append({key: value for key, value in row.items() if key != 'blocks'} | {
                    'depth': heading.get('depth', 1), 'searchExcerpt': excerpt,
                })
                original_ids.add(row['id'])
            known_pages.add(actual)
        resolved.add(requested)
        recoveries.append({'url': requested, 'canonicalUrl': actual,
                           'sha256': page.get('sha256'), 'accessedAt': page.get('accessedAt')})
    receipt = {'manual': manual['id'], 'attempted': len(results),
               'recoveredPages': recoveries, 'addedSections': len(additions),
               'unresolved': remaining}
    if not resolved:
        return manual, None, receipt
    updated = json.loads(json.dumps(manual))
    updated['failedPages'] = [row for row in manual.get('failedPages', []) if row['url'] not in resolved]
    updated['pendingPages'] = [url for url in manual.get('pendingPages', []) if url not in resolved]
    part = None
    if additions:
        if manual['schemaVersion'] != 2:
            raise ValueError('Repair requires a packaged manual; publish its existing text first')
        part = {'schemaVersion': 1, 'manualId': manual['id'], 'sections': additions}
        raw = json.dumps(part, ensure_ascii=False, separators=(',', ':')).encode('utf-8')
        digest = hashlib.sha256(raw).hexdigest()
        asset = f"assets/manuals/parts/{manual['id']}-recovered-{digest[:20]}.json"
        for row in metadata:
            row['part'] = asset
        updated['sections'].extend(metadata)
        updated['parts'].append({'asset': asset, 'sha256': digest, 'sections': len(additions)})
        # Retain reading identities only for the exact unchanged old sections.
        retained = updated.setdefault('readingSnapshots', {})
        for row in manual['sections']:
            retained.setdefault(row['id'], manual['snapshot'])
        updated['snapshot'] = hashlib.sha256(json.dumps({
            'previousSnapshot': manual['snapshot'], 'partSha256': digest,
            'recoveredPages': recoveries,
        }, ensure_ascii=False, sort_keys=True).encode('utf-8')).hexdigest()
        updated.pop('fullDocumentSha256', None)
        updated['snapshotMethod'] = 'sha256 of previous snapshot and appended verified pages'
    updated.setdefault('recoveryHistory', []).append({
        'at': datetime.now(timezone.utc).isoformat(),
        'previousSnapshot': manual['snapshot'], **receipt,
    })
    new_pages = {row['canonicalUrl'] for row in recoveries} - {
        urldefrag(row['url'])[0] for row in manual['sections']}
    updated['pages'] = manual['pages'] + len(new_pages)
    for recovery in recoveries:
        updated.setdefault('pageInventory', []).append({
            **recovery, 'status': 'accessed', 'recovered': True,
        })
    return updated, part, receipt


def repair(root: Path, manual_ids: list[str] | None, workers: int,
           pending_limit: int = 0, refresh: bool = False) -> dict:
    index = json.loads((root / 'app/assets/manuals/index.json').read_text(encoding='utf-8'))
    paths = {}
    for source in index['sources']:
        if source.get('offline'):
            key = source.get('documentId', source['id'])
            if manual_ids is None or key in manual_ids:
                paths[key] = root / 'app' / source['asset']
    if manual_ids and set(manual_ids) - paths.keys():
        raise ValueError('Unknown bundled manual: ' + ', '.join(sorted(set(manual_ids) - paths.keys())))
    documents, requested = {}, []
    for key, path in paths.items():
        data = json.loads(path.read_text(encoding='utf-8'))
        urls = [row['url'] for row in data.get('failedPages', [])]
        urls.extend(data.get('pendingPages', [])[:pending_limit])
        if urls:
            documents[key] = data
            requested.extend((key, url) for url in dict.fromkeys(urls))

    def retrieve(item):
        key, url = item
        # No automatic translation, guessed URL replacement or new crawl scope.
        if canonical_page(url, documents[key]['url'], documents[key].get('scopes') or [documents[key]['url']]) is None:
            return key, url, {'status': 'unavailable', 'error': 'URL hors du périmètre déclaré', 'blocks': []}
        page = acquire(url, refresh=refresh)
        print(json.dumps({'manual': key, 'url': url, 'status': page['status']}, ensure_ascii=True), flush=True)
        return key, url, page

    grouped = {key: [] for key in documents}
    with ThreadPoolExecutor(max_workers=workers) as pool:
        for key, url, page in pool.map(retrieve, requested):
            grouped[key].append((url, page))
    receipts = []
    for key, data in documents.items():
        updated, part, receipt = append_recovered(data, grouped[key])
        if part is not None:
            asset = updated['parts'][-1]['asset']
            digest = write(root / 'app' / asset, part)
            if digest != updated['parts'][-1]['sha256']:
                raise ValueError('Recovered part hash differs from its metadata')
        if updated is not data:
            write(paths[key], updated)
        receipts.append(receipt)
    return {'schemaVersion': 1, 'at': datetime.now(timezone.utc).isoformat(),
            'manuals': receipts,
            'indexNeedsIntegration': any(row['recoveredPages'] for row in receipts),
            'policy': 'Only recorded failed URLs and an explicit pending batch; no course completion inferred.'}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--only', nargs='+')
    parser.add_argument('--workers', type=int, default=4)
    parser.add_argument('--pending-limit', type=int, default=0)
    parser.add_argument('--refresh', action='store_true')
    parser.add_argument('--report', type=Path, required=True)
    args = parser.parse_args()
    if args.workers < 1 or args.workers > 12 or args.pending_limit < 0:
        parser.error('workers must be 1..12 and pending-limit nonnegative')
    result = repair(ROOT, args.only, args.workers, args.pending_limit, args.refresh)
    write(args.report, result)
    print(json.dumps({'recoveredPages': sum(len(row['recoveredPages']) for row in result['manuals']),
                      'addedSections': sum(row['addedSections'] for row in result['manuals']),
                      'report': str(args.report)}, ensure_ascii=True))


if __name__ == '__main__':
    main()
