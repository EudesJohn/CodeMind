"""Execute the selected introductory Python examples, on the workstation only.

Check originals and the French code adaptations displayed in the lessons.
Comparison ignores whitespace because official examples omit trailing spaces
and empty print() lines. Object-address displays are excluded from comparisons.
"""
import doctest
import hashlib
import json
from pathlib import Path
import sys

from build_library import verify_asset


# Fixed, inspected originals; this tool never executes arbitrary search results.
SELECTIONS = (
    ('python-introduction-fr-35f7410fd26f3ffd', (10, 13)),
    ('python-introduction-2d33b159c3113b8e', (17, 19, 21)),
    ('python-introduction-fr-35f7410fd26f3ffd', (28, 39, 30)),
    ('python-introduction-2d33b159c3113b8e', (113, 86, 88, 92)),
    ('python-introduction-fr-35f7410fd26f3ffd', (96,)),
    ('python-introduction-2d33b159c3113b8e', (107,)),
    ('python-controlflow-26b535094ab423c8', (81, 89, 91)),
)


def french_code(package):
    path = Path(__file__).resolve().parents[2] / 'app/assets/documentary/lesson_code_fr.json'
    translations = json.loads(path.read_text(encoding='utf-8'))
    if translations['schemaVersion'] != 1 or translations['language'] != 'fr':
        raise ValueError('Invalid French code adaptation format.')
    originals = {block['id']: block for doc in package['documents'] for block in doc['blocks']}
    result = {}
    selected = {f'{doc}:{index}' for doc, indexes in SELECTIONS for index in indexes}
    selected.add('python-introduction-2d33b159c3113b8e:5')
    for item in translations['blocks']:
        block_id = item['sourceBlockId']
        original = originals.get(block_id)
        if (block_id in result or block_id not in selected or original is None
                or original['kind'] != 'code'
                or hashlib.sha256(original['text'].encode('utf-8')).hexdigest() != item['sourceSha256']
                or not isinstance(item['text'], str) or not item['text'].strip()):
            raise ValueError('French example does not match its fixed original: ' + block_id)
        result[block_id] = item['text']
    return result


def check_examples(examples, name):
    test = doctest.DocTestParser().get_doctest(
        '\n\n'.join(examples), {}, name, 'original-sources', 0)
    runner = doctest.DocTestRunner(optionflags=doctest.ELLIPSIS |
                                  doctest.IGNORE_EXCEPTION_DETAIL |
                                  doctest.NORMALIZE_WHITESPACE)
    return runner.run(test)


def main():
    package = verify_asset()
    documents = {doc['id']: doc for doc in package['documents']}
    translations = french_code(package)
    examples = []
    french_examples = []
    for document_id, indexes in SELECTIONS:
        document = documents[document_id]
        if document['courseId'] != 'python':
            raise ValueError('Expected a Python original.')
        for index in indexes:
            block = document['blocks'][index]
            if block['kind'] != 'code':
                raise ValueError('Expected an original code block.')
            examples.append(block['text'])
            french_examples.append(translations.get(block['id'], block['text']))
    results = [check_examples(examples, 'beginner-originals'),
               check_examples(french_examples, 'beginner-french')]
    # This comments example has no interactive prompts for doctest to execute.
    scope = {}
    exec(compile(translations['python-introduction-2d33b159c3113b8e:5'],
                 'beginner-french-comments', 'exec'), scope)
    if scope.get('nombre') != 1 or not scope.get('texte', '').startswith('#'):
        raise ValueError('The French comment example changed its meaning.')
    print(json.dumps(dict(python=sys.version.split()[0],
                          attempted=sum(r.attempted for r in results),
                          failed=sum(r.failed for r in results),
                          variants=['original', 'fr'], translatedBlocks=len(translations),
                          nonInteractiveExamples=1, comparison='whitespace normalized')))
    return any(result.failed or result.attempted == 0 for result in results)


if __name__ == '__main__':
    raise SystemExit(main())
