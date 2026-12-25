"""Check authored Python examples on the workstation, independently of the app.

Only run this on the project's own exported lessons: it executes their solutions.
This does not provide a Python runtime to the Android application.
"""
from __future__ import annotations

import argparse
import json
from pathlib import Path


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('catalog', type=Path)
    args = parser.parse_args()
    lessons = json.loads(args.catalog.read_text(encoding='utf-8'))
    if not lessons:
        raise ValueError('Aucun atelier exporté.')
    checked = 0
    for lesson in lessons:
        namespace: dict[str, object] = {}
        exec(compile(lesson['solution'], lesson['id'], 'exec'), namespace)
        if not lesson['examples']:
            raise ValueError(f"{lesson['id']} : aucun exemple")
        for example in lesson['examples']:
            try:
                actual = repr(eval(example['input'], namespace))
            except Exception as error:
                if type(error).__name__ != example['expected']:
                    raise AssertionError(
                        f"{lesson['id']} : {example['input']}\n"
                        f"Exception attendue : {example['expected']}\n"
                        f"Exception obtenue : {type(error).__name__}: {error}"
                    ) from error
                checked += 1
                continue
            if actual != example['expected']:
                raise AssertionError(
                    f"{lesson['id']} : {example['input']}\n"
                    f"Attendu : {example['expected']}\nObtenu : {actual}"
                )
            checked += 1
    print(f'{checked} exemples Python vérifiés dans {len(lessons)} ateliers (sur le poste).')
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
