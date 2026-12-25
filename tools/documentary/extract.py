"""Extract document blocks without executing, translating or inventing content.

Only call this after establishing the right to retain the document's text.
HTML is converted to plain text; illustrations and layout are not reproduced.
"""
from __future__ import annotations

from html.parser import HTMLParser
import hashlib
import re


VOID = {'area', 'base', 'br', 'col', 'embed', 'hr', 'img', 'input',
        'link', 'meta', 'param', 'source', 'track', 'wbr'}
BLOCKS = {'h1', 'h2', 'h3', 'h4', 'h5', 'h6', 'p', 'pre', 'dt', 'li'}
SKIP = {'script', 'style', 'nav', 'header', 'footer'}


class DocumentParser(HTMLParser):
    def __init__(self):
        super().__init__(convert_charrefs=True)
        self.stack: list[tuple[str, bool, bool, str]] = []
        self.active = False
        self.skipping = False
        self.title_parts: list[str] = []
        self.in_title = False
        self.heading = ''
        self.anchor = ''
        self.block: dict | None = None
        self.blocks: list[dict] = []
        self.links: list[dict] = []
        self.link: dict | None = None

    def flush(self):
        if self.block is None:
            return
        tag = self.block['tag']
        raw = ''.join(self.block['parts'])
        text = raw.strip('\n') if tag == 'pre' else ' '.join(raw.split())
        if text.strip():
            if len(text) > 64000:
                raise ValueError('Document block exceeds the extraction budget.')
            if tag.startswith('h'):
                self.heading = text
            self.blocks.append({
                'kind': 'code' if tag == 'pre' else 'heading' if tag.startswith('h') else 'text',
                'text': text, 'anchor': self.block['anchor'], 'heading': self.heading,
                'sha256': hashlib.sha256(text.encode('utf-8')).hexdigest(),
            })
        self.block = None

    def handle_starttag(self, tag, attrs):
        attr = dict(attrs)
        previous = (tag, self.active, self.skipping, self.anchor)
        if tag == 'title':
            self.in_title = True
        if tag == 'main' or attr.get('role') == 'main' or 'body' in attr.get('class', '').split():
            self.active = True
        self.skipping = self.skipping or tag in SKIP or attr.get('class') == 'headerlink'
        if self.active and not self.skipping:
            if tag in BLOCKS:
                # Nested paragraphs/lists must not close their parent prematurely.
                self.flush()
            if tag in {'section', *BLOCKS} and attr.get('id'):
                self.anchor = attr['id']
            if tag in BLOCKS:
                self.block = {'tag': tag, 'depth': len(self.stack),
                              'anchor': self.anchor, 'parts': []}
            if tag == 'a' and attr.get('href'):
                self.link = {'href': attr['href'], 'parts': []}
            if tag == 'br' and self.block:
                self.block['parts'].append('\n')
        if tag not in VOID:
            self.stack.append(previous)

    def handle_endtag(self, tag):
        if tag == 'title':
            self.in_title = False
        if tag == 'a' and self.link is not None:
            text = ' '.join(''.join(self.link['parts']).split())
            if text:
                self.links.append({'href': self.link['href'], 'title': text})
            self.link = None
        for index in range(len(self.stack) - 1, -1, -1):
            if self.stack[index][0] == tag:
                if self.block and self.block['depth'] >= index:
                    self.flush()
                _, self.active, self.skipping, self.anchor = self.stack[index]
                del self.stack[index:]
                break

    def handle_data(self, data):
        if self.in_title:
            self.title_parts.append(data)
        if self.active and not self.skipping:
            if self.block is not None:
                self.block['parts'].append(data)
            if self.link is not None:
                self.link['parts'].append(data)

    @property
    def title(self):
        return ' '.join(''.join(self.title_parts).split())


def extract_html(text: str) -> dict:
    parser = DocumentParser()
    parser.feed(text)
    parser.flush()
    if not parser.title or not parser.blocks:
        raise ValueError('Expected a document title and readable main content.')
    if re.search(r'just a moment|access denied|verify you are human', parser.title, re.I):
        raise ValueError('Access challenge is not a readable source document.')
    return {'title': parser.title, 'blocks': parser.blocks, 'links': parser.links,
            'extractor': 'code-libre-html/2'}
