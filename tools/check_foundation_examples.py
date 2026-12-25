"""Check Python syntax in the elementary examples exported from the app.

This checks the examples as written. It neither installs framework dependencies
nor treats a syntax check as a successful exercise or a learner assessment.
"""
from __future__ import annotations

import argparse
import ast
import json
from pathlib import Path


def check(courses):
    checked, failures, field_checks = 0, [], []
    for course in courses:
        for topic in course['topics']:
            if topic['language'].casefold() != 'python':
                continue
            checks = []
            for field in ('example', 'starter'):
                source = topic.get(field) or ''
                if not source.strip():
                    continue
                record = {'id': topic['id'], 'field': field, 'language': topic['language'], 'syntax': 'passed'}
                try:
                    ast.parse(source, filename=f"{topic['id']}:{field}")
                except SyntaxError as error:
                    record['syntax'] = 'failed'
                    failures.append({'id': topic['id'], 'field': field, 'line': error.lineno, 'message': error.msg})
                checks.append(record)
            field_checks.extend(checks)
            # Retain the historical counter's unit: successfully parsed topics.
            if checks and all(record['syntax'] == 'passed' for record in checks):
                checked += 1
    return {'pythonSyntaxChecked': checked, 'failures': failures, 'fieldChecks': field_checks}


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('export', type=Path)
    parser.add_argument('--report', type=Path)
    arguments = parser.parse_args()
    result = check(json.loads(arguments.export.read_text(encoding='utf-8')))
    payload = json.dumps(result, ensure_ascii=False, indent=2)
    if arguments.report:
        arguments.report.parent.mkdir(parents=True, exist_ok=True)
        arguments.report.write_text(payload + '\n', encoding='utf-8')
    print(payload)
    raise SystemExit(bool(result['failures']))
