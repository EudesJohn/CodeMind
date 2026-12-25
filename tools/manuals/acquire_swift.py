"""Import the complete Swift book from a pinned official manuscript revision."""
from concurrent.futures import ThreadPoolExecutor
import hashlib
import json
import re

from build_manuals import acquire, write, ASSETS, CACHE
from manual_content import markdown_blocks, sections
from network import fetch


def main():
    folder = CACHE / 'swift'
    folder.mkdir(parents=True, exist_ok=True)
    revision_file = folder / 'revision.json'
    if revision_file.exists():
        revision = json.loads(revision_file.read_text(encoding='utf-8'))
    else:
        commit = json.loads(fetch('https://api.github.com/repos/swiftlang/swift-book/commits/main', {'api.github.com'}, require_proxy=True).body)
        tree = json.loads(fetch('https://api.github.com/repos/swiftlang/swift-book/git/trees/' + commit['sha'] + '?recursive=1', {'api.github.com'}, require_proxy=True).body)
        revision = {'commit': commit['sha'], 'files': [row['path'] for row in tree['tree'] if row['path'].startswith('TSPL.docc/') and row['path'].endswith('.md')]}
        write(revision_file, revision)
    base = 'https://raw.githubusercontent.com/swiftlang/swift-book/' + revision['commit'] + '/'
    licence = acquire(base + 'LICENSE.txt')
    notice = '\n'.join(block['text'] for block in licence['blocks'])
    if licence['status'] != 'accessed' or 'Apache License' not in notice:
        raise ValueError('Swift book licence unavailable')
    files = revision['files']
    with ThreadPoolExecutor(max_workers=5) as pool:
        pages = dict(zip(files, pool.map(acquire, [base + path for path in files])))
    index_path = 'TSPL.docc/The-Swift-Programming-Language.md'
    source = '\n'.join(block['text'] for block in pages[index_path]['blocks'])
    by_name = {path.rsplit('/', 1)[-1].removesuffix('.md'): path for path in files}
    ordered = [index_path]
    for name in re.findall(r'<doc:([^>]+)>', source):
        if name in by_name and by_name[name] not in ordered:
            ordered.append(by_name[name])
    ordered.extend(path for path in files if path not in ordered)
    records, failures, inventory = [], [], []
    for path in ordered:
        page = pages[path]
        inventory.append({'path': path, 'sha256': page.get('sha256'), 'status': page['status']})
        if page['status'] != 'accessed':
            failures.append({'url': page['url'], 'reason': page.get('error')})
            continue
        text = '\n'.join(block['text'] for block in page['blocks'])
        # Source copyright headers are notices even when DocC hides them.
        headers = re.findall(r'<!--(.*?)-->', text, flags=re.S)
        notice += '\n\n' + '\n'.join(header.strip() for header in headers if 'Copyright' in header)
        url = 'https://github.com/swiftlang/swift-book/blob/' + revision['commit'] + '/' + path
        stage = ('01 · Visite guidée' if '/GuidedTour/' in path else '02 · Guide du langage' if '/LanguageGuide/' in path else '03 · Référence du langage' if '/ReferenceManual/' in path else '04 · Présentation et évolutions')
        records.extend({**row, 'stage': stage, 'manualId': 'swift-book'} for row in sections('swift-book', url, markdown_blocks(text)))
    if not records:
        raise ValueError('Swift book without readable chapters')
    data = {'schemaVersion': 1, 'id': 'swift-book', 'title': 'The Swift Programming Language',
            'url': 'https://docs.swift.org/swift-book/documentation/the-swift-programming-language/',
            'publisher': 'Swift project contributors', 'license': 'Apache-2.0', 'licenseUrl': base + 'LICENSE.txt',
            'licenseText': notice, 'snapshot': hashlib.sha256(json.dumps(inventory, sort_keys=True).encode()).hexdigest(),
            'accessedAt': licence['accessedAt'], 'pages': len(files) - len(failures), 'sections': records,
            'pageInventory': inventory, 'failedPages': failures, 'pendingPages': [], 'commit': revision['commit'],
            'scopeDescription': 'Tous les chapitres Markdown de TSPL.docc dans la révision officielle indiquée. Ordre du sommaire du livre.',
            'limitations': ['Texte anglais original. Extraction du manuscrit Markdown ; les directives DocC restent visibles. Illustrations et rendu enrichi disponibles dans l’original.']}
    write(ASSETS / 'swift-book.json', data)
    print(json.dumps({'manual': 'swift-book', 'pages': data['pages'], 'sections': len(records), 'failed': len(failures)}))


if __name__ == '__main__':
    main()
