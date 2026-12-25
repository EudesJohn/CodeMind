"""Package all original sections into lazy offline parts without dropping text."""
from __future__ import annotations
import hashlib
import json

from build_manuals import ASSETS, CACHE, write


def package_manual(path):
    data = json.loads(path.read_text(encoding='utf-8'))
    if data['schemaVersion'] == 2:
        return data, hashlib.sha256(path.read_bytes()).hexdigest()
    raw = path.read_bytes()
    full_digest = hashlib.sha256(raw).hexdigest()
    original = CACHE / 'compiled' / path.name
    original.parent.mkdir(parents=True, exist_ok=True)
    original.write_bytes(raw)
    metadata, parts, current, size = [], [], [], 0
    section_metadata = {}

    def flush():
        nonlocal current, size
        if not current:
            return
        payload = {'schemaVersion': 1, 'manualId': data['id'], 'sections': current}
        content = json.dumps(payload, ensure_ascii=False, separators=(',', ':')).encode('utf-8')
        digest = hashlib.sha256(content).hexdigest()
        asset = f"assets/manuals/parts/{data['id']}-{digest[:20]}.json"
        destination = ASSETS.parent.parent / asset
        destination.parent.mkdir(parents=True, exist_ok=True)
        destination.write_bytes(content)
        parts.append({'asset': asset, 'sha256': digest, 'sections': len(current)})
        for row in current:
            section_metadata[row['id']]['part'] = asset
        current, size = [], 0

    for section in data['sections']:
        blocks = section['blocks']
        encoded_size = sum(len(block['text']) for block in blocks)
        if current and (size + encoded_size > 256000 or len(current) >= 128):
            flush()
        heading = next((block for block in blocks if block['kind'] == 'heading'), {})
        excerpt = next((block['text'][:512] for block in blocks if block['kind'] == 'text'), '')
        row = {key: value for key, value in section.items() if key != 'blocks'}
        row.update(depth=heading.get('depth', 1), searchExcerpt=excerpt)
        metadata.append(row)
        section_metadata[row['id']] = row
        current.append({'id': row['id'], 'blocks': blocks})
        size += encoded_size
    flush()
    data.update(schemaVersion=2, sections=metadata, parts=parts, fullDocumentSha256=full_digest,
                packaging='Texte original conservé sans suppression dans les parties locales ; index de navigation allégé.')
    digest = write(path, data)
    return data, digest


def main():
    index_path = ASSETS / 'index.json'
    index = json.loads(index_path.read_text(encoding='utf-8'))
    documents = {}
    for source in index['sources']:
        if not source.get('offline'):
            continue
        document_id = source.get('documentId', source['id'])
        if document_id not in documents:
            documents[document_id] = package_manual(ASSETS / (document_id + '.json'))
        data, digest = documents[document_id]
        source.update(assetSha256=digest, parts=len(data['parts']))
    write(index_path, index)
    referenced = {part['asset'].rsplit('/', 1)[-1] for data, _ in documents.values() for part in data['parts']}
    removed = 0
    for path in (ASSETS / 'parts').glob('*.json'):
        if path.name not in referenced and any(path.name.startswith(document_id + '-') for document_id in documents):
            path.unlink()
            removed += 1
    print(json.dumps({'manuals': len(documents), 'parts': len(referenced), 'obsoleteGeneratedPartsRemoved': removed}))


if __name__ == '__main__':
    main()
