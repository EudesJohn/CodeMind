"""Acquire explicit manual indexes and build versioned offline reading paths.

An index is a discovery record, never an invented course. Full copies are
published only for the licences examined for this acquisition. Each missing
page remains recorded; no failed request can silently imply full coverage.
"""
from __future__ import annotations

import argparse
from collections import deque
from concurrent.futures import ThreadPoolExecutor
from datetime import datetime, timezone
import hashlib
import json
from pathlib import Path
import re
import sys
from urllib.parse import urljoin, urlsplit

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'documentary'))
from network import fetch
from manual_content import canonical_page, extract_page, sections, read_archive, validate_dependencies
from curriculum_paths import ALIASES, learning_stages, validate_manifest

ROOT = Path(__file__).resolve().parents[2]
CACHE = ROOT / 'evidence/manuals'
ASSETS = ROOT / 'app/assets/manuals'
OFFLINE = False


def write(path, data):
    path.parent.mkdir(parents=True, exist_ok=True)
    value = json.dumps(data, ensure_ascii=False, separators=(',', ':'))
    temporary = path.with_suffix(path.suffix + '.tmp')
    temporary.write_text(value, encoding='utf-8')
    temporary.replace(path)
    return hashlib.sha256(value.encode()).hexdigest()


def acquire(url, *, refresh=False):
    key = hashlib.sha256(url.encode()).hexdigest()
    cached = CACHE / 'pages' / (key + '.json')
    if cached.exists() and not refresh:
        saved = json.loads(cached.read_text(encoding='utf-8'))
        if saved.get('blocks'):
            return saved
    if OFFLINE:
        return {'status': 'unavailable', 'url': url,
                'error': 'Aucune copie de consultation locale disponible.', 'blocks': [], 'links': []}
    try:
        response = fetch(url, {urlsplit(url).hostname}, require_proxy=True, limit=8 * 1024 * 1024)
        raw = response.body.decode(response.charset, errors='strict')
        if response.content_type == 'text/plain':
            page = {'title': urlsplit(url).path.rsplit('/', 1)[-1], 'blocks': [{'kind': 'text', 'text': raw}], 'links': []}
        elif response.content_type in {'text/html', 'application/xhtml+xml'}:
            page = extract_page(raw, response.url)
        else:
            raise ValueError('La source ne fournit pas de texte lisible.')
        result = {'status': 'accessed', 'url': response.url, 'requestedUrl': url,
                  'accessedAt': response.accessed_at, 'sha256': response.sha256,
                  'route': response.route, **page}
        write(cached, result)
        return result
    except Exception as error:
        return {'status': 'unavailable', 'url': url, 'error': str(error), 'blocks': [], 'links': []}


def reference(entry):
    source_id, label, url = entry[:3]
    page = acquire(url)
    # Titles, links and consultation facts are discovery metadata. Unreviewed
    # prose stays out of the distributed asset.
    return {'id': source_id, 'title': label, 'url': url,
            'observedTitle': page.get('title'), 'status': page['status'],
            'accessedAt': page.get('accessedAt'), 'sha256': page.get('sha256'),
            'error': page.get('error'), 'sections': [
                {'title': block['text'], 'url': page['url'] + ('#' + block.get('anchor', '') if block.get('anchor') else '')}
                for block in page['blocks'] if block['kind'] == 'heading'],
            'links': page['links'], 'offline': False,
            'coverage': 'index_only', 'license': None}


PYTHON_STAGES = [
    ('01 · Installer et commencer', ['tutorial/appetite.html', 'tutorial/interpreter.html', 'tutorial/introduction.html']),
    ('02 · Choisir, répéter et définir des fonctions', ['tutorial/controlflow.html']),
    ('03 · Collections et organisation des programmes', ['tutorial/datastructures.html', 'tutorial/modules.html']),
    ('04 · Fichiers, erreurs et objets', ['tutorial/inputoutput.html', 'tutorial/errors.html', 'tutorial/classes.html']),
    ('05 · Bibliothèques, environnements et précision numérique', ['tutorial/stdlib.html', 'tutorial/stdlib2.html', 'tutorial/venv.html', 'tutorial/whatnow.html', 'tutorial/interactive.html', 'tutorial/floatingpoint.html', 'tutorial/appendix.html']),
    ('06 · Installer, configurer et distribuer', ['using/', 'installing/', 'distributing/']),
    ('07 · Référence complète du langage', ['reference/']),
    ('08 · Fonctions et types intégrés', ['builtins/']),
    ('09 · Bibliothèque standard complète', ['library/']),
    ('10 · Guides spécialisés, FAQ et glossaire', ['howto/', 'faq/', 'glossary.html']),
    ('11 · Étendre Python et utiliser son API C', ['extending/', 'c-api/']),
    ('12 · Évolution, obsolescences et annexes', []),
]


def python_manual():
    folder = CACHE / 'python'
    metadata = json.loads((folder / 'download.json').read_text(encoding='utf-8'))
    archive = (folder / 'official-html.zip').read_bytes()
    if hashlib.sha256(archive).hexdigest() != metadata['sha256']:
        raise ValueError('Python archive integrity mismatch')
    pages = read_archive(archive)
    base = 'https://docs.python.org/fr/3.14/'
    license_page = extract_page(pages['license.html'].decode(), base + 'license.html')
    license_text = '\n\n'.join(block['text'] for block in license_page['blocks'])
    if 'Python Software Foundation' not in license_text or 'reproduce' not in license_text or 'LICENSE AGREEMENT' not in license_text:
        raise ValueError('Python licence missing from the complete archive')
    parsed_cache = folder / (metadata['sha256'] + '-parsed.json')
    if parsed_cache.exists():
        saved = json.loads(parsed_cache.read_text(encoding='utf-8'))
        parsed, excluded = saved['pages'], saved['excluded']
    else:
        parsed, excluded = {}, []
    for path, raw in ([] if parsed else pages.items()):
        if path == '404.html':
            excluded.append({'page': path, 'reason': 'Page technique d’erreur 404 de l’archive officielle.'})
            continue
        text = raw.decode('utf-8')
        if '<title' not in text:
            redirect = re.search(r'url=([^"\s]+)', text)
            target = urljoin(base + path, redirect.group(1)) if redirect else ''
            if target.removeprefix(base) not in pages:
                raise ValueError('Unresolved archive redirect: ' + path)
            excluded.append({'page': path, 'reason': 'Alias de redirection vers une page de l’archive.', 'target': target})
            continue
        parsed[path] = extract_page(text, base + path)
    if not parsed_cache.exists():
        write(parsed_cache, {'pages': parsed, 'excluded': excluded})
    # Use the official table of contents to order the pages within each stage.
    toc = []
    for link in parsed['contents.html']['links']:
        path = link['url'].removeprefix(base).split('#')[0]
        if path in parsed and path not in toc:
            toc.append(path)
    ordered = toc + sorted(set(parsed) - set(toc))
    assigned = set()
    records = []
    for stage, patterns in PYTHON_STAGES:
        selected = [path for path in ordered if path not in assigned and (not patterns or any(path == p or p.endswith('/') and path.startswith(p) for p in patterns))]
        if patterns and not any(p.endswith('/') for p in patterns):
            selected.sort(key=lambda path: patterns.index(path))
        for path in selected:
            assigned.add(path)
            for section in sections('python-manual', base + path, parsed[path]['blocks']):
                records.append({**section, 'stage': stage, 'manualId': 'python-manual'})
    data = {'schemaVersion': 1, 'id': 'python-manual', 'title': parsed['index.html']['title'],
            'license': 'PSF-2.0 ; exemples de code Zero-Clause BSD', 'licenseUrl': base + 'license.html',
            'licenseText': license_text, 'url': base, 'snapshot': metadata['sha256'],
            'accessedAt': metadata['accessedAt'], 'pages': len(pages), 'excludedPages': excluded, 'sections': records,
            'publisher': 'Python Software Foundation et contributeurs Python',
            'scopeDescription': 'Archive officielle Python 3.14 : tutoriel, référence du langage, bibliothèque standard, HOWTO, installation, distribution, API C et annexes.',
            'archiveUrl': metadata['url'],
            'pageInventory': [{'path': path, 'sha256': hashlib.sha256(raw).hexdigest(),
                               'status': 'integrated' if path in parsed else 'excluded'} for path, raw in pages.items()],
            'limitations': ['Une lecture de référence ne remplace pas un exercice corrigé.', 'Des passages de la traduction officielle restent en anglais.']}
    digest = write(ASSETS / 'python-manual.json', data)
    return data, digest


def crawl_manual(source_id, title, starts, scopes, license_url, marker,
                 maximum=None, license_name='BSD-3-Clause', publisher=None,
                 scope_description=None, depth_first=False, exclude_paths=None):
    license_page = acquire(license_url)
    text = '\n\n'.join(block['text'] for block in license_page['blocks'])
    if license_page['status'] != 'accessed' or marker not in text:
        print(json.dumps({'manual': source_id, 'error': 'Licence non vérifiée', 'url': license_url}), flush=True)
        return None
    pending = deque(starts)
    seen = set()
    failed = []
    records = []
    inventory = []
    page_records = {}
    page_children = {}
    page_next = {}
    excluded = {}
    while pending and (maximum is None or len(seen) < maximum):
        batch = []
        while pending and len(batch) < (1 if depth_first else 3) and (maximum is None or len(seen) < maximum):
            url = pending.popleft()
            if url not in seen:
                seen.add(url)
                batch.append(url)
        with ThreadPoolExecutor(max_workers=3) as pool:
            responses = list(pool.map(acquire, batch))
        for page in responses:
            inventory.append({'url': page.get('requestedUrl', page['url']),
                              'canonicalUrl': page['url'], 'status': page['status'],
                              'sha256': page.get('sha256'), 'accessedAt': page.get('accessedAt'),
                              'blocks': len(page['blocks'])})
            if page['status'] != 'accessed' or not page['blocks']:
                failed.append({'url': page['url'], 'reason': page.get('error') or 'Contenu non extrait'})
                continue
            page_records[page.get('requestedUrl', page['url'])] = [
                {**row, 'stage': title, 'manualId': source_id}
                for row in sections(source_id, page['url'], page['blocks'])]
            page_next[page.get('requestedUrl', page['url'])] = [
                target for link in page.get('nextPages', [])
                if (target := canonical_page(link, page['url'], scopes))]
            children = []
            for link in [*page['links'], *page.get('navigationLinks', [])]:
                next_page = canonical_page(link['url'], page['url'], scopes)
                if next_page and any(re.search(pattern, urlsplit(next_page).path) for pattern in exclude_paths or []):
                    excluded[next_page] = {'url': next_page, 'reason': 'Version historique, traduction ou représentation alternative exclue explicitement du périmètre courant.'}
                    continue
                if next_page and next_page not in seen and next_page not in children:
                    children.append(next_page)
            if depth_first:
                for child in reversed(children):
                    if child in pending:
                        pending.remove(child)
                    pending.appendleft(child)
            else:
                pending.extend(child for child in children if child not in pending)
            page_children[page.get('requestedUrl', page['url'])] = children
    # Fetches can run in parallel, but reading follows each table-of-contents
    # branch before the next. Network timing must never set the learning order.
    ordered, section_ids = set(), set()
    # Explicit "next page" links from the publisher take priority over inline
    # cross-references. A reference to a later concept is not its prerequisite.
    for root in starts:
        if not page_next.get(root):
            continue
        cursor = root
        chain_seen = set()
        while cursor not in chain_seen:
            chain_seen.add(cursor)
            if cursor not in ordered:
                ordered.add(cursor)
                for row in page_records.get(cursor, []):
                    if row['id'] not in section_ids:
                        section_ids.add(row['id'])
                        records.append(row)
            next_page = next(iter(page_next.get(cursor, [])), None)
            if next_page is None:
                break
            cursor = next_page
    traversed = set()
    for root in [*starts, *page_records]:
        stack = [root]
        while stack:
            url = stack.pop()
            if url in traversed:
                continue
            traversed.add(url)
            ordered.add(url)
            for row in page_records.get(url, []):
                if row['id'] not in section_ids:
                    section_ids.add(row['id'])
                    records.append(row)
            stack.extend(reversed(page_children.get(url, [])))
    data = {'schemaVersion': 1, 'id': source_id, 'title': title,
            'url': starts[0], 'license': license_name, 'licenseUrl': license_url,
            'licenseText': text, 'snapshot': hashlib.sha256(json.dumps(records, ensure_ascii=False).encode()).hexdigest(),
            'accessedAt': datetime.now(timezone.utc).isoformat(), 'pages': len(seen) - len(failed),
            'sections': records, 'failedPages': failed, 'pendingPages': list(pending),
            'pageInventory': inventory, 'scopes': scopes,
            'excludedPages': list(excluded.values()),
            'scopeDescription': scope_description or 'Pages reliées depuis les entrées déclarées, dans le périmètre indiqué.',
            'publisher': publisher,
            'limitations': ['Texte anglais original ; illustrations et fichiers de données à consulter dans la source.']}
    if not records:
        print(json.dumps({'manual': source_id, 'error': 'Aucun passage lisible', 'failed': failed}), flush=True)
        return None
    digest = write(ASSETS / (source_id + '.json'), data)
    print(json.dumps({'manual': source_id, 'pages': data['pages'], 'sections': len(records), 'failed': len(failed), 'pending': len(pending)}), flush=True)
    return data, digest


def main():
    global OFFLINE
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--ecosystem', action='store_true')
    parser.add_argument('--offline', action='store_true', help='Reconstruire l’index depuis les consultations déjà enregistrées, sans accès réseau.')
    args = parser.parse_args()
    OFFLINE = args.offline
    manifest = json.loads((ROOT / 'docs/manuals/sources.json').read_text(encoding='utf-8'))
    courses = json.loads((ROOT / 'docs/documentary/generated/2026-12-05/courses.json').read_text(encoding='utf-8'))
    ids = {row['id'] for row in courses}
    validate_manifest(manifest, ids)
    entries = {entry[0]: entry for course in manifest['courses'] for entry in course['sources']}
    entries.update({row[0]: row for row in manifest['pythonEcosystem']})
    with ThreadPoolExecutor(max_workers=4) as pool:
        consulted = dict(zip(entries, pool.map(reference, entries.values())))
    write(CACHE / 'consultations.json', list(consulted.values()))
    full = {'python-manual': python_manual()}
    if args.ecosystem:
        definitions = [
            ('numpy', '13 · NumPy : calcul numérique', ['https://numpy.org/doc/stable/user/absolute_beginners.html', 'https://numpy.org/doc/stable/user/index.html'], ['https://numpy.org/doc/stable/user/'], 'https://numpy.org/doc/stable/license.html', 'Redistribution and use'),
            ('pandas', '14 · pandas : analyse de données', ['https://pandas.pydata.org/docs/getting_started/intro_tutorials/index.html', 'https://pandas.pydata.org/docs/user_guide/index.html'], ['https://pandas.pydata.org/docs/getting_started/intro_tutorials/', 'https://pandas.pydata.org/docs/user_guide/'], 'https://pandas.pydata.org/docs/getting_started/overview.html', 'BSD 3-Clause License'),
            ('sklearn', '16 · Apprentissage automatique : scikit-learn', ['https://scikit-learn.org/stable/getting_started.html', 'https://scikit-learn.org/stable/user_guide.html'], ['https://scikit-learn.org/stable/modules/', 'https://scikit-learn.org/stable/tutorial/', 'https://scikit-learn.org/stable/auto_examples/', 'https://scikit-learn.org/stable/'], 'https://raw.githubusercontent.com/scikit-learn/scikit-learn/main/COPYING', 'Redistribution and use'),
        ]
        for definition in definitions:
            result = crawl_manual(*definition)
            if result:
                full[definition[0]] = result
    # Retain previously acquired, independently licensed ecosystem snapshots.
    for source_id in entries:
        candidate = ASSETS / (source_id + '.json')
        if source_id not in full and candidate.exists():
            raw = candidate.read_bytes()
            manual = json.loads(raw)
            if manual.get('sections') and manual.get('licenseText'):
                full[source_id] = (manual, hashlib.sha256(raw).hexdigest())
    for source_id, (manual, digest) in full.items():
        if source_id in consulted:
            consulted[source_id].update({'offline': True, 'asset': f'assets/manuals/{source_id}.json',
                                          'assetSha256': digest, 'license': manual['license'],
                                          'pages': manual['pages'], 'sectionCount': len(manual['sections']),
                                          'publisher': manual.get('publisher'),
                                          'scopeDescription': manual.get('scopeDescription', 'Archive officielle complète Python 3.14, hors pages techniques et alias de redirection.' if source_id == 'python-manual' else 'Périmètre des guides importés ; la référence API peut être séparée.'),
                                          'failedPages': len(manual.get('failedPages', [])),
                                          'pendingPages': len(manual.get('pendingPages', [])),
                                          'coverage': 'snapshot' if not manual.get('failedPages') and not manual.get('pendingPages') else 'partial_snapshot'})
    for alias, target in ALIASES.items():
        if alias in consulted and target in full:
            shared = consulted[target]
            consulted[alias].update({key: value for key, value in shared.items() if key in {
                'offline', 'asset', 'assetSha256', 'license', 'pages', 'sectionCount',
                'publisher', 'scopeDescription', 'failedPages', 'pendingPages', 'coverage'}})
            consulted[alias]['documentId'] = target
    project_urls = dict.fromkeys(project['url'] for projects in [manifest['pythonProjects'], *manifest.get('courseProjects', {}).values()] for project in projects)
    with ThreadPoolExecutor(max_workers=5) as pool:
        project_pages = dict(zip(project_urls, pool.map(acquire, project_urls)))
    for projects in [manifest['pythonProjects'], *manifest.get('courseProjects', {}).values()]:
        for project in projects:
            page = project_pages[project['url']]
            project.update({'accessStatus': page['status'], 'accessedAt': page.get('accessedAt'),
                            'observedTitle': page.get('title'), 'sha256': page.get('sha256'),
                            'error': page.get('error')})
    name_by_id = {row['id']: row['name'] for row in courses}
    paths = []
    for course in manifest['courses']:
        path = {'id': course['id'], 'name': name_by_id[course['id']],
                'prerequisites': next(row['prerequisites_declared'] for row in courses if row['id'] == course['id']),
                'sources': [entry[0] for entry in course['sources']], 'projects': [], 'specializations': []}
        if course['id'] == 'python':
            path['specializations'] = [{'id': row[0], 'title': row[1], 'requires': row[3]} for row in manifest['pythonEcosystem']]
            path['sources'] += [row[0] for row in manifest['pythonEcosystem']]
            path['projects'] = manifest['pythonProjects']
        else:
            path['projects'] = manifest.get('courseProjects', {}).get(course['id'], [])
        path['stages'] = learning_stages(course, manifest, {source_id: data[0] for source_id, data in full.items()})
        for stage in path['stages']:
            for reading in stage['readings']:
                entry = consulted[reading['sourceId']]
                if entry.get('offline'):
                    manual = full[entry.get('documentId', entry['id'])][0]
                    selected = set(reading['sectionIds']) if 'sectionIds' in reading else None
                    reading['sectionCount'] = sum((selected is None or row['id'] in selected) and (not reading.get('manualStages') or row['stage'] in reading['manualStages']) for row in manual['sections'])
        paths.append(path)
    index = {'schemaVersion': 1, 'generatedAt': datetime.now(timezone.utc).isoformat(),
             'policy': manifest['policy'], 'courses': paths, 'sources': list(consulted.values())}
    write(ASSETS / 'index.json', index)
    print(json.dumps({'courses': len(paths), 'sources': len(consulted), 'offlineManuals': len(full),
                      'sections': sum(len(data[0]['sections']) for data in full.values()),
                      'unavailableSources': [row['id'] for row in consulted.values() if row['status'] != 'accessed']}), flush=True)


if __name__ == '__main__':
    main()
