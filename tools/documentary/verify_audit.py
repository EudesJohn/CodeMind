"""Check audit evidence consistency without approving pedagogical content.

No network, learner data, external code execution or publication is involved.
The catalogue is the local JSON exported by export_documentary_audit.dart.
"""
from __future__ import annotations

import argparse
from collections import Counter
import csv
from datetime import datetime, timezone
import hashlib
import json
from pathlib import Path


ROOT = Path(__file__).resolve().parents[2]


def verify(catalogue: Path, directory: Path) -> dict:
    checks = []

    def check(name: str, condition: bool) -> None:
        checks.append({'check': name, 'passed': bool(condition)})

    def load(name: str):
        return json.loads((directory / name).read_text(encoding='utf-8'))

    raw = catalogue.read_bytes()
    data = json.loads(raw)
    report = load('inventory.json')
    courses = data['courses']
    lessons = [lesson for course in courses for lesson in course['lessons']]
    check('catalogue fingerprint', report['catalogue_export_sha256'] == hashlib.sha256(raw).hexdigest())
    expected = {'courses': len(courses), 'lessons': len(lessons),
                'lesson_ids': len({lesson['id'] for lesson in lessons}),
                'questions': sum(len(lesson['questions']) for lesson in lessons),
                'projects': len(data['projects']), 'paths': len(data['paths']),
                'knowledge_cards': len(data.get('knowledgeCards', []))}
    check('reported catalogue totals', all(report['counts'][key] == value for key, value in expected.items()))
    with (directory / 'lessons.csv').open(encoding='utf-8', newline='') as stream:
        rows = list(csv.DictReader(stream))
    check('all lessons inventoried exactly once', Counter(row['lesson_id'] for row in rows)
          == Counter(lesson['id'] for lesson in lessons))
    check('legacy lessons never approved', all(row['documentary_status'] == 'unmapped'
          and row['source_passage_mapping'] == 'False' for row in rows))
    check('course exports agree', [(course['id'], course['lessons']) for course in load('courses.json')]
          == [(course['id'], len(course['lessons'])) for course in courses])
    for filename, key in [('paths.json', 'paths'), ('projects.json', 'projects'),
                          ('knowledge-cards.json', 'knowledgeCards')]:
        check(filename + ' complete', load(filename) == data[key])

    pdfs = load('pdfs.json')
    check('PDF pagination totals', report['counts']['local_pdfs'] == len(pdfs)
          and report['counts']['local_pdf_pages'] == sum(pdf.get('pages', 0) for pdf in pdfs))
    check('PDF fingerprints and no inferred rights', all(
        hashlib.sha256((ROOT / pdf['path']).read_bytes()).hexdigest() == pdf['sha256']
        and pdf['publication_allowed'] is False and pdf['rights'] == 'unknown' for pdf in pdfs))

    for filename in ['source-consultations.json', 'course-source-consultations.json']:
        results = load(filename)['results']
        check(filename + ' unique attempts', len({entry['id'] for entry in results}) == len(results))
        check(filename + ' no inferred approval', all(
            entry['publication_allowed'] is False and entry['source_status'] == 'a_confirmer'
            and entry['editorial_state'] == 'brouillon' for entry in results))
        check(filename + ' complete consultation fingerprints', all(
            entry.get('response_complete') is True and len(entry.get('response_sha256', '')) == 64
            for entry in results if entry['access_result'] == 'consulted'))

    # These hashes detect drift after inventory; they are not an authenticated signature.
    files = load('files.json')
    check('source inventory excludes its generated outputs', all(
        not item['path'].startswith('docs/documentary/generated/') for item in files))
    check('source files still match inventory', all(
        hashlib.sha256((ROOT / item['path']).read_bytes()).hexdigest() == item['sha256'] for item in files))
    browser = load('browser-checks.json')
    check('browser report is complete and successful', browser['references'] == 300
          and browser['checks'] == len(browser['results']) == 400
          and browser['failed'] == 0 and all(item['passed'] is True for item in browser['results']))
    return {'checked_at': datetime.now(timezone.utc).isoformat(), 'checks': checks,
            'passed': all(item['passed'] for item in checks),
            'scope': 'Evidence consistency only; no scientific, licence or publication approval.'}


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--catalogue', required=True, type=Path)
    parser.add_argument('--directory', required=True, type=Path)
    args = parser.parse_args()
    result = verify(args.catalogue, args.directory)
    print(json.dumps(result, ensure_ascii=False, indent=2))
    return 0 if result['passed'] else 1


if __name__ == '__main__':
    raise SystemExit(main())
