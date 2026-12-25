"""Inventory the existing catalogue without changing or approving any lesson.

Run after app/tool/export_documentary_audit.dart. Uses the standard library;
PyMuPDF, when already installed, is optional for local PDF metadata inspection.
No learner data and no network access are used.
"""
from __future__ import annotations

import argparse
from collections import Counter, defaultdict
import csv
from datetime import datetime, timezone
import hashlib
import json
from pathlib import Path
import re

ROOT = Path(__file__).resolve().parents[2]
SKIP = {'.git', '.dart_tool', '.idea', 'build', 'dist', 'node_modules', '__pycache__', '.gradle'}
URL = re.compile(r'https?://[^\s<>"\)\]\}]+')


def digest(value: bytes) -> str:
    return hashlib.sha256(value).hexdigest()


def save_json(path: Path, value: object) -> None:
    path.write_text(json.dumps(value, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')


def duplicates(groups: dict[str, list[str]]) -> list[dict]:
    return sorted(
        [{'fingerprint': key, 'count': len(ids), 'lesson_ids': ids}
         for key, ids in groups.items() if len(ids) > 1],
        key=lambda item: (-item['count'], item['lesson_ids'][0]),
    )


def inspect_pdfs() -> list[dict]:
    try:
        import pymupdf
    except ImportError:
        pymupdf = None
    result = []
    for path in sorted((ROOT / 'Les cours en pdf').glob('*.pdf')):
        raw = path.read_bytes()
        record = {
            'path': path.relative_to(ROOT).as_posix(), 'bytes': len(raw),
            'sha256': digest(raw), 'status': 'a_confirmer',
            'original_url': None, 'rights': 'unknown', 'publication_allowed': False,
            'scope': 'Metadata, outline and textual signals only; not a scientific or rights review.',
        }
        if pymupdf is None:
            record['inspection_error'] = 'PyMuPDF unavailable; no package installed by this audit.'
        else:
            try:
                with pymupdf.open(path) as document:
                    record.update({'pages': document.page_count, 'metadata_declared_in_file': document.metadata,
                                   'encrypted': document.is_encrypted, 'outline': document.get_toc(),
                                   'metadata_dates_are_not_publication_dates': True})
                    if not document.is_encrypted:
                        empty, urls, rights_signals = [], set(), []
                        for number, page in enumerate(document, start=1):
                            text = page.get_text()
                            if not text.strip():
                                empty.append(number)
                            urls.update(URL.findall(text))
                            # Locate passages, never infer a licence from a match.
                            matches = list(re.finditer(r'copyright|licen[cs]e|tous droits|\u00a9|ISBN', text, re.I))
                            if matches:
                                rights_signals.append({'pdf_page': number, 'signals': len(matches),
                                                       'first_match_context': text[max(0,matches[0].start()-80):matches[0].end()+220].strip()})
                        record.update({'pages_without_extracted_text': empty,
                                       'urls_declared_in_document': sorted(urls),
                                       'rights_signals_to_review': rights_signals})
            except Exception as error:
                record['inspection_error'] = f'{type(error).__name__}: {error}'
        result.append(record)
    return result


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--catalogue', required=True, type=Path)
    parser.add_argument('--output', required=True, type=Path)
    args = parser.parse_args()
    output = args.output.resolve()
    if ROOT not in output.parents:
        parser.error('Output must be an explicit audit directory within this workspace.')
    output.mkdir(parents=True, exist_ok=True)
    raw = args.catalogue.read_bytes()
    data = json.loads(raw)
    files = []
    for base in ['app/lib', 'app/test', 'app/tool', 'app/android', 'tools', 'docs',
                 'README.md', '.gitignore', 'app/pubspec.yaml', 'app/pubspec.lock',
                 'app/analysis_options.yaml', 'app/README.md']:
        base_path = ROOT / base
        for path in sorted(base_path.rglob('*')) if base_path.is_dir() else [base_path]:
            if not path.is_file() or any(part in SKIP for part in path.relative_to(ROOT).parts):
                continue
            # Audit outputs are evidence, never inputs to their own file inventory.
            if (ROOT / 'docs/documentary/generated') in path.parents or output in path.resolve().parents:
                continue
            # Local machine SDK paths and generated Gradle caches are not evidence.
            if path.name in {'local.properties', 'gradlew', 'gradlew.bat'} or path.suffix in {'.jar','.class'}:
                continue
            content = path.read_bytes()
            text = None
            if path.suffix in {'.dart','.kt','.java','.xml','.gradle','.kts','.yaml','.lock','.json','.py','.ps1','.mjs','.md','.properties'}:
                text = content.decode('utf-8', errors='replace')
            files.append({'path':path.relative_to(ROOT).as_posix(), 'bytes':len(content),
                          'sha256':digest(content), 'lines':len(content.splitlines()) if text is not None else None,
                          'declared_urls':sorted(set(URL.findall(text or '')))})

    courses, lessons = [], []
    question_groups, primary_question_groups = defaultdict(list), defaultdict(list)
    body_groups, example_groups = defaultdict(list), defaultdict(list)
    for course in data['courses']:
        course_lessons = course['lessons']
        ids = [item['id'] for item in course_lessons]
        for lesson in course_lessons:
            serialized = json.dumps(lesson, ensure_ascii=False, sort_keys=True)
            questions = json.dumps(lesson['questions'], ensure_ascii=False, sort_keys=True)
            question_groups[digest(questions.encode())].append(lesson['id'])
            first_question = lesson['questions'][0]
            primary_question = json.dumps({'prompt':first_question['prompt'],
                                           'answers':sorted(first_question['answers']),
                                           'correct_answer':first_question['answers'][first_question['correct']]},
                                          ensure_ascii=False,sort_keys=True)
            primary_question_groups[digest(primary_question.encode())].append(lesson['id'])
            body_groups[digest(lesson['body'].encode())].append(lesson['id'])
            if lesson['example'].strip():
                example_groups[digest(lesson['example'].strip().encode())].append(lesson['id'])
            lessons.append({'course_id':course['id'], 'lesson_id':lesson['id'], 'title':lesson['title'],
                            'chapter':lesson['chapter'], 'question_count':len(lesson['questions']),
                            'has_guided_code_checks':lesson['hasGuidedCodeChecks'],
                            'requires_practice':lesson['requiresPractice'],
                            'documentary_status':'unmapped', 'source_passage_mapping':False,
                            'urls_in_text':'; '.join(sorted(set(URL.findall(serialized)))),
                            'content_sha256':digest(serialized.encode())})
        courses.append({'id':course['id'], 'name':course['name'], 'domain':course['domain'],
                        'lessons':len(ids), 'distinct_lesson_ids':len(set(ids)),
                        'questions':sum(len(item['questions']) for item in course_lessons),
                        'reference_declared':course['programReferenceDeclared'],
                        'prerequisites_declared':course['prerequisitesDeclared'],
                        'source_passage_mappings':0, 'documentary_status':'a_confirmer',
                        'new_publication_eligible':False,
                        'first_lesson':{'id':course_lessons[0]['id'],'title':course_lessons[0]['title']},
                        'first_lesson_body':course_lessons[0]['body']})
    pdfs = inspect_pdfs()
    module_counts = Counter()
    repeated_stage_lessons = []
    for row in lessons:
        match = re.fullmatch(r'(.+)-pro-(\d+)-(\d+)', row['lesson_id'])
        if match and match[1] not in {'html','css','react'}:
            module_counts[(match[1],match[2])] += 1
            repeated_stage_lessons.append(row['lesson_id'])
    summary = {
        'generated_at':datetime.now(timezone.utc).isoformat(),
        'catalogue_export_sha256':digest(raw), 'catalogue_exported_at':data['exportedAt'],
        'counts':{'courses':len(courses),'lessons':len(lessons),
                  'lesson_ids':len({row['lesson_id'] for row in lessons}),
                  'questions':sum(row['question_count'] for row in lessons),
                  'projects':len(data['projects']),'paths':len(data['paths']),
                  'local_pdfs':len(pdfs), 'local_pdf_pages':sum(item.get('pages',0) for item in pdfs),
                  'knowledge_cards':len(data.get('knowledgeCards', [])),
                  'guided_check_lessons':sum(item['hasGuidedCodeChecks'] for course in data['courses'] for item in course['lessons']),
                  'completion_exercises':sum(item['hasCompletionExercise'] for course in data['courses'] for item in course['lessons']),
                  'practice_required_lessons':sum(item['requiresPractice'] for course in data['courses'] for item in course['lessons']),
                  'explicit_lesson_passage_mappings':0,
                  'generic_stage_activities':len(repeated_stage_lessons),
                  'generic_modules_repeated':len(module_counts),
                  'browser_reference_lessons':sum(item['hasBrowserReference'] for course in data['courses'] for item in course['lessons']),
                  'source_files_inventoried':len(files)},
        'interpretation':'Missing provenance is a publication blocker under the new directive, not proof that every statement is false or copied.',
        'validation':'Structural inventory; no automatic pedagogical, scientific, licence or professional validation.',
        'duplicates':{'identical_question_sets':len(duplicates(question_groups)),
                      'lessons_in_identical_question_sets':sum(x['count'] for x in duplicates(question_groups)),
                      'identical_primary_questions_ignoring_choice_order':len(duplicates(primary_question_groups)),
                      'lessons_in_repeated_primary_questions':sum(x['count'] for x in duplicates(primary_question_groups)),
                      'identical_body_groups':len(duplicates(body_groups)),
                      'identical_example_groups':len(duplicates(example_groups))},
    }
    save_json(output/'inventory.json',summary)
    save_json(output/'files.json',files)
    save_json(output/'courses.json',courses)
    save_json(output/'pdfs.json',pdfs)
    save_json(output/'duplicate-question-sets.json',duplicates(question_groups))
    save_json(output/'duplicate-primary-questions.json',duplicates(primary_question_groups))
    save_json(output/'duplicate-examples.json',duplicates(example_groups))
    save_json(output/'knowledge-cards.json', data.get('knowledgeCards', []))
    save_json(output/'paths.json', data['paths'])
    save_json(output/'projects.json', data['projects'])
    save_json(output/'course-source-seeds.json', {
        'purpose':'Course-level URL declarations, not validated lesson sources. Metadata consultation only.',
        'sources':[{'id':'declared-'+course['id'], 'kind':'declared_course_reference',
                    'url':course['programReferenceDeclared']}
                   for course in data['courses'] if course.get('programReferenceDeclared')],
    })
    with (output/'lessons.csv').open('w',encoding='utf-8',newline='') as stream:
        writer=csv.DictWriter(stream,fieldnames=list(lessons[0]))
        writer.writeheader()
        writer.writerows(lessons)
    print(json.dumps(summary,ensure_ascii=False,indent=2))
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
