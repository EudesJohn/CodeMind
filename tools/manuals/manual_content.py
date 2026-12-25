"""Turn a fixed manual snapshot into source sections, without lesson quotas."""
from __future__ import annotations

import hashlib
import html
from html.parser import HTMLParser
import io
import posixpath
from pathlib import PurePosixPath
import re
from urllib.parse import unquote, urldefrag, urljoin, urlsplit
import zipfile

VOID = {'area', 'base', 'br', 'col', 'embed', 'hr', 'img', 'input', 'link', 'meta', 'param', 'source', 'track', 'wbr'}
SKIP = {'script', 'style', 'nav', 'header', 'footer', 'noscript', 'button'}
TEXT = {'p', 'pre', 'li', 'dt', 'dd', 'tr', 'h1', 'h2', 'h3', 'h4', 'h5', 'h6'}


class ManualParser(HTMLParser):
    def __init__(self, url, fallback_body=False):
        super().__init__(convert_charrefs=True)
        self.url = url
        self.stack = []
        self.active = False
        self.skip = False
        self.anchor = ''
        self.blocks = []
        self.current = None
        self.links = []
        self.link = None
        self.navigation_links = []
        self.navigation_link = None
        self.next_pages = []
        self.title = []
        self.in_title = False
        self.row_cell = 0
        self.fallback_body = fallback_body

    def flush(self):
        if self.current is None:
            return
        value = self.current
        text = ''.join(value['parts'])
        if value['tag'] != 'pre':
            text = ' '.join(text.split())
        if text.strip():
            kind = 'code' if value['tag'] == 'pre' else 'heading' if re.fullmatch(r'h[1-6]', value['tag']) else 'text'
            block = {'kind': kind, 'text': text, 'anchor': value['anchor']}
            if kind == 'heading':
                block['depth'] = int(value['tag'][1])
            self.blocks.append(block)
        self.current = None

    def handle_starttag(self, tag, attrs):
        attr = dict(attrs)
        self.stack.append((tag, self.active, self.skip, self.anchor)) if tag not in VOID else None
        if tag == 'title':
            self.in_title = True
        classes = (attr.get('class') or '').split()
        if tag in {'main', 'article'} or (tag == 'body' and self.fallback_body) or attr.get('role') == 'main' or 'body' in classes or attr.get('id') in {'content', 'main-content', 'manual'}:
            self.active = True
        self.skip = self.skip or tag in SKIP or any(c in {'headerlink', 'sphinxsidebar', 'sidebar', 'toc', 'toc-drawer', 'page-toc', 'breadcrumbs'} for c in classes)
        if self.active and not self.skip:
            if tag in TEXT:
                self.flush()
            if attr.get('id'):
                self.anchor = attr['id']
            if tag in TEXT:
                self.current = {'tag': tag, 'anchor': self.anchor, 'parts': []}
            if tag == 'tr':
                self.row_cell = 0
            if tag in {'td', 'th'} and self.current:
                if self.row_cell:
                    self.current['parts'].append(' | ')
                self.row_cell += 1
            if tag == 'br' and self.current:
                self.current['parts'].append('\n')
        if tag == 'a' and attr.get('href') and self.active and not self.skip:
            self.link = {'href': attr['href'], 'parts': []}
        if tag == 'a' and attr.get('href'):
            self.navigation_link = {'href': attr['href'], 'parts': []}
        if tag in {'a', 'link'} and attr.get('href') and 'next' in (attr.get('rel') or '').split():
            self.next_pages.append(urljoin(self.url, attr['href']))

    def handle_endtag(self, tag):
        if tag == 'title':
            self.in_title = False
        if tag == 'a' and self.link:
            title = ' '.join(''.join(self.link['parts']).split())
            if title:
                self.links.append({'url': urljoin(self.url, self.link['href']), 'title': title})
            self.link = None
        if tag == 'a' and self.navigation_link:
            title = ' '.join(''.join(self.navigation_link['parts']).split())
            if title:
                self.navigation_links.append({'url': urljoin(self.url, self.navigation_link['href']), 'title': title})
            self.navigation_link = None
        if self.current and self.current['tag'] == tag:
            self.flush()
        for index in range(len(self.stack) - 1, -1, -1):
            if self.stack[index][0] == tag:
                _, self.active, self.skip, self.anchor = self.stack[index]
                del self.stack[index:]
                break

    def handle_data(self, data):
        if self.in_title:
            self.title.append(data)
        if self.active and not self.skip:
            # Nested lists/paragraphs may flush their parent. Keep its tail.
            if self.current is None and data.strip():
                self.current = {'tag': 'p', 'anchor': self.anchor, 'parts': []}
            if self.current:
                self.current['parts'].append(data)
        if self.link and not self.skip:
            self.link['parts'].append(data)
        if self.navigation_link:
            self.navigation_link['parts'].append(data)


def extract_page(content: str, url: str) -> dict:
    parser = ManualParser(url)
    parser.feed(content)
    parser.flush()
    if not parser.blocks:
        parser = ManualParser(url, fallback_body=True)
        parser.feed(content)
        parser.flush()
    title = ' '.join(''.join(parser.title).split())
    if not title:
        title = next((block['text'] for block in parser.blocks if block['kind'] == 'heading'), '')
    if not title or re.search(r'access denied|just a moment|verify you are human|page not found|404 not found', title, re.I):
        raise ValueError('No readable manual at ' + url)
    return {'title': title, 'blocks': parser.blocks, 'links': parser.links,
            'navigationLinks': parser.navigation_links, 'nextPages': parser.next_pages}


def canonical_page(link: str, base: str, scopes: list[str]) -> str | None:
    if any(ord(char) < 33 or ord(char) == 127 for char in link) or '\\' in link:
        return None
    resolved = urldefrag(urljoin(base, link))[0]
    parsed = urlsplit(resolved)
    decoded = unquote(parsed.path)
    if parsed.scheme != 'https' or parsed.username or parsed.password or parsed.port not in {None, 443} or parsed.query:
        return None
    if '..' in PurePosixPath(decoded).parts or '%' in decoded:
        return None
    if not any(parsed.netloc == urlsplit(scope).netloc and
               (decoded.startswith(urlsplit(scope).path) if urlsplit(scope).path.endswith('/')
                else decoded == urlsplit(scope).path) for scope in scopes):
        return None
    suffix = PurePosixPath(parsed.path).suffix
    if suffix and suffix not in {'.html', '.htm', '.php'}:
        return None
    return resolved


def sections(manual_id: str, url: str, blocks: list[dict]) -> list[dict]:
    result = []
    current = []
    title = ''
    anchor = ''

    def flush():
        if not current:
            return
        identity = f'{manual_id}:{url}#{anchor}'
        identifier = manual_id + '-' + hashlib.sha256(identity.encode()).hexdigest()[:20]
        result.append({'id': identifier, 'title': title or manual_id, 'url': url + ('#' + anchor if anchor else ''), 'blocks': list(current)})

    for block in blocks:
        if block['kind'] == 'heading':
            flush()
            current = []
            title = block['text']
            anchor = block.get('anchor', '')
        current.append(block)
    flush()
    # Headings without anchors can repeat. Stable occurrence suffixes keep both.
    occurrences = {}
    for row in result:
        key = row['id']
        count = occurrences.get(key, 0)
        occurrences[key] = count + 1
        if count:
            row['id'] += '-' + str(count)
    return result


def markdown_blocks(content: str) -> list[dict]:
    """Keep original Markdown prose and fenced examples as readable blocks.

    This is a text extraction, not a Markdown execution or a DocC build. Hidden
    editorial comments are excluded; code indentation and line breaks survive.
    """
    content = re.sub(r'<!--.*?-->', '', content, flags=re.S)
    blocks, paragraph, code = [], [], []
    fence = None
    anchor = ''
    anchors = {}

    def flush():
        if paragraph:
            blocks.append({'kind': 'text', 'text': '\n'.join(paragraph), 'anchor': anchor})
            paragraph.clear()

    for line in content.splitlines():
        opening = re.match(r'^\s*(`{3,}|~{3,})', line)
        if fence:
            if opening and opening[1][0] == fence[0] and len(opening[1]) >= len(fence):
                if code:
                    blocks.append({'kind': 'code', 'text': '\n'.join(code) + '\n', 'anchor': anchor})
                code, fence = [], None
            else:
                code.append(line)
            continue
        if opening:
            flush()
            fence = opening[1]
            continue
        heading = re.match(r'^(#{1,6})\s+(.+?)\s*#*$', line)
        if heading:
            flush()
            title = html.unescape(heading[2])
            key = re.sub(r'[^\w\s-]', '', title.lower()).replace(' ', '-')
            occurrence = anchors.get(key, 0)
            anchors[key] = occurrence + 1
            anchor = key + ('-' + str(occurrence) if occurrence else '')
            blocks.append({'kind': 'heading', 'text': title, 'anchor': anchor, 'depth': len(heading[1])})
        elif not line.strip():
            flush()
        else:
            paragraph.append(line)
    if fence:
        raise ValueError('Unterminated Markdown code fence')
    flush()
    return blocks


def validate_dependencies(graph: dict[str, list[str]]) -> None:
    seen, active = set(), set()

    def visit(node):
        if node not in graph:
            raise ValueError('Unknown prerequisite: ' + node)
        if node in active:
            raise ValueError('Prerequisite cycle: ' + node)
        if node in seen:
            return
        active.add(node)
        for prerequisite in graph[node]:
            visit(prerequisite)
        active.remove(node)
        seen.add(node)

    for node in graph:
        visit(node)


def read_archive(content: bytes) -> dict[str, bytes]:
    with zipfile.ZipFile(io.BytesIO(content)) as archive:
        names = []
        total = 0
        for info in archive.infolist():
            path = PurePosixPath(info.filename)
            if path.is_absolute() or '..' in path.parts or '\\' in info.filename:
                raise ValueError('Unsafe archive member')
            if info.filename.endswith('.html'):
                total += info.file_size
                names.append(info.filename)
        if total > 256 * 1024 * 1024:
            raise ValueError('Archive exceeds the extraction budget')
        prefix = posixpath.commonpath(names) if names else ''
        if prefix in names:
            prefix = posixpath.dirname(prefix)
        prefix = prefix + '/' if prefix else ''
        return {name.removeprefix(prefix): archive.read(name) for name in names}
