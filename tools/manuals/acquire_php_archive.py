"""Import every HTML page from PHP's official French offline manual archive."""
from __future__ import annotations

from datetime import datetime, timezone
import hashlib
import io
import json
from pathlib import PurePosixPath
import tarfile

from build_manuals import CACHE, ASSETS, acquire, write
from manual_content import extract_page, sections
from network import fetch

URL = 'https://www.php.net/distributions/manual/php_manual_fr.tar.gz'
BASE = 'https://www.php.net/manual/fr/'


def main():
    folder = CACHE / 'php'
    folder.mkdir(parents=True, exist_ok=True)
    archive = folder / 'official-fr.tar.gz'
    metadata_file = folder / 'download.json'
    if archive.exists() and metadata_file.exists():
        metadata = json.loads(metadata_file.read_text(encoding='utf-8'))
        if hashlib.sha256(archive.read_bytes()).hexdigest() != metadata['sha256']:
            raise ValueError('Archive PHP modifiée')
    else:
        download = fetch(URL, {'www.php.net'}, limit=128 * 1024 * 1024, require_proxy=True)
        archive.write_bytes(download.body)
        metadata = {'url': download.url, 'sha256': download.sha256, 'bytes': len(download.body), 'accessedAt': download.accessed_at}
        write(metadata_file, metadata)
    licence = acquire(BASE + 'cc.license.php')
    notice = '\n\n'.join(block['text'] for block in licence['blocks'])
    if 'Creative Commons Attribution 3.0' not in notice:
        raise ValueError('Licence du manuel PHP indisponible')
    contents, inventory, failures = {}, [], []
    total = 0
    with tarfile.open(archive, 'r:gz') as package:
        for member in package:
            path = PurePosixPath(member.name)
            if path.is_absolute() or '..' in path.parts or '\\' in member.name or member.issym() or member.islnk():
                raise ValueError('Membre d’archive PHP non sûr')
            if not member.isfile() or path.suffix not in {'.html', '.htm'}:
                continue
            total += member.size
            if total > 1024 * 1024 * 1024 or member.size > 16 * 1024 * 1024:
                raise ValueError('Archive PHP au-delà du budget de décompression')
            raw = package.extractfile(member).read()
            name = path.name.rsplit('.', 1)[0] + '.php'
            url = BASE + name
            try:
                page = extract_page(raw.decode('utf-8'), url)
                contents[name] = page
                inventory.append({'path': member.name, 'url': url, 'sha256': hashlib.sha256(raw).hexdigest(), 'status': 'integrated'})
            except Exception as error:
                failures.append({'url': url, 'reason': str(error)})
    if not contents:
        raise ValueError('Aucune page PHP dans l’archive')
    # Visit the publisher's own table of contents. Inline links cannot reorder
    # chapters that the main contents page has already listed.
    ordered = []
    for name in ['index.php', 'book.php', 'tutorial.php', 'langref.php', 'funcref.php']:
        if name in contents and name not in ordered:
            ordered.append(name)
            for link in contents[name]['links']:
                candidate = link['url'].split('#')[0].rsplit('/', 1)[-1]
                if candidate.endswith('.html'):
                    candidate = candidate[:-5] + '.php'
                if candidate in contents and candidate not in ordered:
                    ordered.append(candidate)
    ordered.extend(name for name in contents if name not in ordered)
    records = []
    for name in ordered:
        stage = ('01 · Démarrage et installation' if name.startswith(('tutorial', 'install', 'intro', 'getting-started')) else
                 '02 · Constructions du langage' if name.startswith(('language.', 'langref', 'reserved.')) else
                 '03 · Fonctions et extensions' if name.startswith(('function.', 'book.', 'ref.', 'class.')) else
                 '04 · Guides et annexes')
        records.extend({**row, 'stage': stage, 'manualId': 'php-manual'} for row in sections('php-manual', BASE + name, contents[name]['blocks']))
    data = {'schemaVersion': 1, 'id': 'php-manual', 'title': 'Manuel PHP français — archive officielle',
            'url': BASE + 'index.php', 'publisher': 'PHP Documentation Group',
            'license': 'CC-BY-3.0 ou ultérieure', 'licenseUrl': BASE + 'cc.license.php', 'licenseText': notice,
            'snapshot': metadata['sha256'], 'accessedAt': metadata['accessedAt'], 'archiveUrl': URL,
            'pages': len(contents), 'sections': records, 'pageInventory': inventory,
            'failedPages': failures, 'pendingPages': [],
            'scopeDescription': 'Toutes les pages HTML du manuel français officiel téléchargeable ; les notes d’utilisateurs du site en ligne ne sont pas incluses.',
            'limitations': ['Texte original du manuel PHP. Certains passages restent en anglais. Les extensions exigent leur environnement et leur installation propres.']}
    write(ASSETS / 'php-manual.json', data)
    print(json.dumps({'manual': 'php-manual', 'pages': data['pages'], 'sections': len(records), 'failed': len(failures)}))


if __name__ == '__main__':
    main()
