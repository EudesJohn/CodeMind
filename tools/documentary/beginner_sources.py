"""Capture the fixed, licensed sources used by the first reading steps.

The learning order is internal. Passages remain verbatim; acquisition does not
create exercises, translations, solutions or an editorial approval.
"""
from __future__ import annotations

import argparse
from datetime import datetime, timezone
import hashlib
import json
from pathlib import Path
import re

from extract import extract_html
from network import fetch

ROOT = Path(__file__).resolve().parents[2]
CACHE = ROOT / 'evidence/documentary/captures/beginners'
MDN = 'https://developer.mozilla.org/fr/docs/'
SOURCES = (
    ('python-introduction-fr', 'python', 'https://docs.python.org/fr/3.10/tutorial/introduction.html'),
    ('mdn-html-syntax', 'html', MDN + 'Learn_web_development/Core/Structuring_content/Basic_HTML_syntax'),
    ('mdn-html-headings', 'html', MDN + 'Learn_web_development/Core/Structuring_content/Headings_and_paragraphs'),
)
NOTICES = (
    ('mdn-attribution', MDN + 'MDN/Writing_guidelines/Attrib_copyright_license'),
    ('mdn-sharealike', 'https://creativecommons.org/licenses/by-sa/2.5/'),
    ('mdn-code-cc0', 'https://raw.githubusercontent.com/mdn/learning-area/main/LICENSE'),
)
HOSTS = {'docs.python.org', 'developer.mozilla.org', 'creativecommons.org', 'raw.githubusercontent.com'}


def sha(text):
    return hashlib.sha256(text.encode('utf-8')).hexdigest()


def capture(identifier, url, require_proxy):
    download = fetch(url, HOSTS, require_proxy=require_proxy)
    text = download.body.decode(download.charset, errors='strict')
    parsed = extract_html(text) if download.content_type == 'text/html' else {
        'title': identifier, 'blocks': [dict(kind='text', text=text, anchor='',
                                          heading='', sha256=sha(text))],
        'links': [], 'extractor': 'plain-text/1',
    }
    raw_path = CACHE / 'raw' / (download.sha256 + '.source')
    raw_path.parent.mkdir(parents=True, exist_ok=True)
    if not raw_path.exists():
        raw_path.write_bytes(download.body)
    return dict(id=identifier, url=download.url, rawSha256=download.sha256,
                accessedAt=download.accessed_at, route=download.route, **parsed)


def refresh(require_proxy=False):
    notices = [capture(identifier, url, require_proxy) for identifier, url in NOTICES]
    attribution = '\n'.join(b['text'] for b in notices[0]['blocks'])
    if 'CC-BY-SA' not in attribution or '2.5' not in attribution:
        raise ValueError('MDN attribution terms changed; inspect before retaining articles.')
    if 'CC0 1.0 Universal' not in notices[2]['blocks'][0]['text']:
        raise ValueError('MDN learning examples licence changed.')
    documents = []
    for identifier, course_id, url in SOURCES:
        item = capture(identifier, url, require_proxy)
        item['courseId'] = course_id
        documents.append(item)
    manifest = dict(schemaVersion=1, capturedAt=datetime.now(timezone.utc).isoformat(),
                    documents=documents, notices=notices)
    CACHE.mkdir(parents=True, exist_ok=True)
    (CACHE / 'manifest.json').write_text(json.dumps(manifest, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
    return manifest


def extend_library(package):
    captures = json.loads((CACHE / 'manifest.json').read_text(encoding='utf-8'))
    notice_ids = []
    for item in captures['notices']:
        text = '\n\n'.join(b['text'] for b in item['blocks'])
        notice_ids.append(item['id'])
        package['notices'].append(dict(id=item['id'], title=item['title'], url=item['url'],
                                      text=text, sha256=sha(text), rawSha256=item['rawSha256']))
    for item in captures['documents']:
        python = item['courseId'] == 'python'
        identifier = item['id'] + '-' + item['rawSha256'][:16]
        edition = re.search(r'Documentation Python ([\d.]+)', item['title']) if python else None
        if python and not edition:
            raise ValueError('Python edition absent.')
        blocks = [{**block, 'id': identifier + ':' + str(index), 'anchor': block['anchor'] or ''}
                  for index, block in enumerate(item['blocks'])]
        package['documents'].append(dict(
            id=identifier, sourceId='reference-' + item['courseId'], courseId=item['courseId'],
            title=next(b['text'] for b in blocks if b['kind'] == 'heading'), url=item['url'],
            edition=edition.group(1) if python else 'Capture du ' + item['accessedAt'][:10],
            language='fr', publisher='Python Software Foundation' if python else 'Mozilla Contributors · MDN Web Docs',
            publishedAt=None, publicationUnknownReason='Date de publication non établie ; version de capture conservée.',
            accessedAt=item['accessedAt'], route=item['route'], rawSha256=item['rawSha256'],
            extractor=item['extractor'], status='original_capture', reviewedAt=None,
            license='PSF-2.0' if python else 'CC-BY-SA-2.5 ou ultérieure (texte) ; exemples MDN, voir notice',
            licenseUrl='https://docs.python.org/fr/3.10/license.html' if python else NOTICES[1][1],
            noticeIds=['python-copyright', 'python-license'] if python else notice_ids,
            transformation='Extraits originaux, espaces de prose normalisés ; code conservé. '
                           'Illustrations et mise en page non reproduites. Aucune traduction ni reformulation.',
            rights=dict(retainText=True, redistribute=True, lexicalIndex=True,
                        sendToModel=False, embed=False, adapt=False), blocks=blocks,
        ))
    package['generatedAt'] = captures['capturedAt']
    return package


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--refresh', action='store_true')
    parser.add_argument('--require-proxy', action='store_true')
    args = parser.parse_args()
    if not args.refresh:
        parser.error('Use --refresh for this explicit source consultation.')
    result = refresh(args.require_proxy)
    print(json.dumps({'documents': len(result['documents']), 'notices': len(result['notices'])}))
