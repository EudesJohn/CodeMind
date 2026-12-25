"""Verify distributed manual bytes and export a factual coverage inventory."""
from __future__ import annotations

import argparse
import hashlib
import json
from pathlib import Path
from urllib.parse import urlsplit
import zipfile

from curriculum_paths import STAGES, validate_manifest

ROOT = Path(__file__).resolve().parents[2]


def verify_apk(path, root=ROOT):
    """Check the published catalogue and every referenced passage in the APK."""
    index_path = root / 'app/assets/manuals/index.json'
    expected = {'assets/manuals/index.json': hashlib.sha256(index_path.read_bytes()).hexdigest()}
    index = json.loads(index_path.read_text(encoding='utf-8'))
    for source in index['sources']:
        if not source.get('offline'):
            continue
        asset = source['asset']
        if asset in expected:
            if expected[asset] != source['assetSha256']:
                raise ValueError('Alias de manuel avec empreinte incohérente')
            continue
        expected[asset] = source['assetSha256']
        manual = json.loads((root / 'app' / asset).read_text(encoding='utf-8'))
        for part in manual.get('parts', []):
            expected[part['asset']] = part['sha256']
    total = 0
    with zipfile.ZipFile(path) as archive:
        entries = {}
        for entry in archive.infolist():
            entries.setdefault(entry.filename, []).append(entry)
        for asset, digest in expected.items():
            key = 'assets/flutter_assets/' + asset
            matches = entries.get(key, [])
            if len(matches) != 1:
                raise ValueError('Manuel absent ou dupliqué dans l’APK : ' + asset)
            content = archive.read(matches[0])
            if hashlib.sha256(content).hexdigest() != digest:
                raise ValueError('Manuel différent des sources validées dans l’APK : ' + asset)
            total += len(content)
    return {'verifiedApkAssets': len(expected), 'verifiedApkBytes': total}


def verify(root=ROOT):
    manifest = json.loads((root / 'docs/manuals/sources.json').read_text(encoding='utf-8'))
    index = json.loads((root / 'app/assets/manuals/index.json').read_text(encoding='utf-8'))
    course_ids = {row['id'] for row in json.loads((root / 'docs/documentary/generated/2026-12-05/courses.json').read_text(encoding='utf-8'))}
    validate_manifest(manifest, course_ids)
    sources = {row['id']: row for row in index['sources']}
    if len(sources) != len(index['sources']) or {row['id'] for row in index['courses']} != course_ids:
        raise ValueError('Catalogue incomplet ou identifiants dupliqués')
    manuals = {}
    verified_parts = set()
    for source in sources.values():
        if not source.get('offline'):
            continue
        document_id = source.get('documentId', source['id'])
        asset = 'app/assets/manuals/' + document_id + '.json'
        if source['asset'] != asset.removeprefix('app/'):
            raise ValueError('Chemin de manuel invalide')
        raw = (root / asset).read_bytes()
        if hashlib.sha256(raw).hexdigest() != source['assetSha256']:
            raise ValueError('Manuel modifié sans reconstruction de l’index : ' + asset)
        data = json.loads(raw)
        sections = data['sections']
        if data['id'] != document_id or not data['licenseText'] or not sections:
            raise ValueError('Manuel vide ou sans notice : ' + asset)
        if len(sections) != source['sectionCount'] or len({row['id'] for row in sections}) != len(sections):
            raise ValueError('Sections absentes ou dupliquées : ' + asset)
        part_sections = {}
        for part in data.get('parts', []):
            asset_path = part['asset']
            if not asset_path.startswith('assets/manuals/parts/') or '..' in Path(asset_path).parts:
                raise ValueError('Chemin de partie non sûr')
            part_raw = (root / 'app' / asset_path).read_bytes()
            if hashlib.sha256(part_raw).hexdigest() != part['sha256']:
                raise ValueError('Partie du manuel modifiée : ' + asset_path)
            payload = json.loads(part_raw)
            if payload['manualId'] != document_id or len(payload['sections']) != part['sections']:
                raise ValueError('Partie attachée au mauvais manuel')
            for section in payload['sections']:
                if section['id'] in part_sections or not section['blocks']:
                    raise ValueError('Texte de section absent ou dupliqué')
                part_sections[section['id']] = asset_path
            verified_parts.add(asset_path)
        for row in sections:
            has_text = bool(row.get('blocks')) if data['schemaVersion'] == 1 else part_sections.get(row['id']) == row.get('part')
            if urlsplit(row['url']).scheme != 'https' or not has_text:
                raise ValueError('Passage sans texte ou sans origine : ' + asset)
        if data['schemaVersion'] == 2 and set(part_sections) != {row['id'] for row in sections}:
            raise ValueError('Texte omis ou ajouté dans les parties locales')
        manuals[document_id] = data
    courses = []
    for course in index['courses']:
        if [row['id'] for row in course['stages']] != [row['id'] for row in STAGES]:
            raise ValueError('Chronologie commune absente : ' + course['id'])
        available = {sources[source_id].get('documentId', source_id) for source_id in course['sources'] if sources[source_id].get('offline')}
        partitions = {}
        for stage in course['stages']:
            for entry in stage['readings']:
                if entry['sourceId'] not in course['sources']:
                    raise ValueError('Lecture étrangère au parcours')
                source = sources[entry['sourceId']]
                if entry.get('manualStages') and source.get('offline'):
                    data = manuals[source.get('documentId', source['id'])]
                    if set(entry['manualStages']) - {row['stage'] for row in data['sections']}:
                        raise ValueError('Partie du manuel introuvable')
                if 'sectionIds' in entry:
                    document_id = source.get('documentId', source['id'])
                    selected = entry['sectionIds']
                    actual = {row['id'] for row in manuals[document_id]['sections']}
                    if not selected or len(set(selected)) != len(selected) or set(selected) - actual:
                        raise ValueError('Sélection de passages invalide : ' + course['id'])
                    previous = partitions.setdefault(document_id, set())
                    if previous.intersection(selected):
                        raise ValueError('Passage artificiellement dupliqué dans plusieurs étapes : ' + course['id'])
                    previous.update(selected)
                    if entry['sectionCount'] != len(selected):
                        raise ValueError('Compteur de sections incohérent')
        for document_id, selected in partitions.items():
            if selected != {row['id'] for row in manuals[document_id]['sections']}:
                raise ValueError('Passages omis dans le parcours : ' + course['id'])
        courses.append({
            'id': course['id'], 'name': course['name'],
            'references': len(course['sources']), 'offlineManuals': sorted(available),
            'integratedSections': sum(len(manuals[document_id]['sections']) for document_id in available),
            'partialManuals': sorted(document_id for document_id in available if manuals[document_id].get('failedPages') or manuals[document_id].get('pendingPages')),
            'referenceOnly': [source_id for source_id in course['sources'] if not sources[source_id].get('offline')],
            'unavailableReferences': [source_id for source_id in course['sources'] if sources[source_id]['status'] != 'accessed'],
            'sourceProjects': len(course['projects']),
            'teachingReview': 'not_assessed',
        })
    return {'schemaVersion': 1, 'generatedAt': index['generatedAt'],
            'courses': courses, 'uniqueOfflineManuals': len(manuals),
            'integratedSections': sum(len(data['sections']) for data in manuals.values()),
            'verifiedParts': len(verified_parts),
            'policy': 'Sections originales lisibles. Le nombre de sections ne mesure ni des leçons expliquées et exercées, ni une compétence. Une capture sans erreurs ne prouve pas la couverture de tout un écosystème.'}


def report(data, root=ROOT):
    folder = root / 'docs/manuals'
    (folder / 'coverage.json').write_text(json.dumps(data, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
    rows = ['# Couverture des manuels et des parcours', '', data['policy'], '',
            f"{len(data['courses'])} cours ; {data['uniqueOfflineManuals']} manuels distincts hors connexion ; {data['integratedSections']} sections originales.", '',
            '| Cours | Sections intégrées | Copies partielles | Références sans texte intégré | Projets sourcés |',
            '| --- | ---: | ---: | ---: | ---: |']
    for course in data['courses']:
        rows.append(f"| {course['name']} | {course['integratedSections']} | {len(course['partialManuals'])} | {len(course['referenceOnly'])} | {course['sourceProjects']} |")
    rows += ['', 'Les copies partielles conservent les pages en échec et la file des pages restantes dans leurs assets. Les sources à lien seul restent à intégrer. Les illustrations, données et outils externes sont à consulter dans les originaux. Les droits, la fidélité pédagogique et les corrections restent à relire ; aucune certification n’est déduite d’un import.', '',
             'Les six étapes de navigation sont communes. Les manuels gardent leur propre ordre et leur longueur. Les passages Python de démarrage précèdent les fonctions ; la référence avancée ne constitue pas un prérequis de lecture intégrale pour la data ou le machine learning.', '']
    (folder / 'COVERAGE.md').write_text('\n'.join(rows), encoding='utf-8')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--report', action='store_true')
    parser.add_argument('--apk', type=Path, help='Verify the actual bundled catalogue and all offline passages.')
    args = parser.parse_args()
    data = verify()
    if args.report:
        report(data)
    result = {key: data[key] for key in ('uniqueOfflineManuals', 'integratedSections')}
    if args.apk:
        result.update(verify_apk(args.apk))
    print(json.dumps(result, ensure_ascii=False))
