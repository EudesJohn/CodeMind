"""Rebuild course reading groups from the already bundled, verified manuals.

Does not acquire or rewrite manual text, project instructions or PDF exports.
"""
from __future__ import annotations

import json
from pathlib import Path

from curriculum_paths import learning_stages, validate_manifest

ROOT = Path(__file__).resolve().parents[2]


def main():
    target = ROOT / 'app/assets/manuals/index.json'
    index = json.loads(target.read_text(encoding='utf-8'))
    manifest = json.loads((ROOT / 'docs/manuals/sources.json').read_text(encoding='utf-8'))
    validate_manifest(manifest, {course['id'] for course in index['courses']})
    manifest_courses = {course['id']: course for course in manifest['courses']}
    sources = {source['id']: source for source in index['sources']}
    manuals = {}
    for source in sources.values():
        if source.get('offline'):
            document_id = source.get('documentId', source['id'])
            if document_id not in manuals:
                manuals[document_id] = json.loads((ROOT / 'app' / source['asset']).read_text(encoding='utf-8'))
    changed = []
    for course in index['courses']:
        document_ids = {key: source.get('documentId', key) for key, source in sources.items()}
        stages = learning_stages(manifest_courses[course['id']], manifest, manuals, document_ids)
        old_projects = {project['id']: project for stage in course['stages'] for project in stage['projects']}
        for stage in stages:
            stage['projects'] = [{**old_projects.get(project['id'], {}), **project} for project in stage['projects']]
            for reading in stage['readings']:
                source = sources[reading['sourceId']]
                if source.get('offline'):
                    manual = manuals[source.get('documentId', source['id'])]
                    selected = set(reading['sectionIds']) if 'sectionIds' in reading else None
                    reading['sectionCount'] = sum(
                        (selected is None or row['id'] in selected) and
                        (not reading.get('manualStages') or row['stage'] in reading['manualStages'])
                        for row in manual['sections'])
        if stages != course['stages']:
            changed.append(course['id'])
        course['stages'] = stages
    target.write_text(json.dumps(index, ensure_ascii=False, separators=(',', ':')), encoding='utf-8')
    print(json.dumps({'courses': len(index['courses']), 'changedCourses': changed, 'offlineManuals': len(manuals)}, ensure_ascii=False))


if __name__ == '__main__':
    main()
