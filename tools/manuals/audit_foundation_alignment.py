"""Read-only traceability audit for FoundationTopic.documentTopics.

Title and chapter matches demonstrate locator correspondence only. They do not
establish that a lesson teaches, exercises, or correctly interprets a source.
This module uses Python's standard library and never rewrites course data.
"""
from __future__ import annotations

import argparse
from collections import Counter
from dataclasses import asdict, dataclass
import hashlib
import json
from pathlib import Path
import re
import sys
import unicodedata
from urllib.parse import urldefrag, urlsplit


ROOT = Path(__file__).resolve().parents[2]
FOUNDATION_FILES = (
    "app/lib/data/foundations_languages.dart",
    "app/lib/data/foundations_frameworks.dart",
    "app/lib/data/foundations_applied.dart",
)
MANUAL_INDEX = "app/assets/manuals/index.json"
PDF_INDEX = "app/assets/documentary/course_documents.json"
LEGACY_PREFIXES = (
    "professional_",
    "foundation_",
    "discovery_",
    "legacy_",
    "basecourses",
)


@dataclass(frozen=True)
class Token:
    kind: str
    value: str
    offset: int


@dataclass(frozen=True)
class FoundationTopic:
    course_id: str
    topic_id: str
    title: str
    document_topics: list[str]
    path: str
    line: int


def _decode_escape(text: str, index: int) -> tuple[str, int]:
    """Decode one Dart string escape; preserve unknown escaped characters."""
    if index >= len(text):
        return "\\", index
    character = text[index]
    simple = {
        "n": "\n", "r": "\r", "t": "\t", "b": "\b", "f": "\f",
        "v": "\v", "\\": "\\", "'": "'", '"': '"', "$": "$",
    }
    if character in simple:
        return simple[character], index + 1
    if character == "x" and index + 2 < len(text):
        digits = text[index + 1:index + 3]
        if re.fullmatch(r"[0-9a-fA-F]{2}", digits):
            return chr(int(digits, 16)), index + 3
    if character == "u":
        if index + 1 < len(text) and text[index + 1] == "{":
            end = text.find("}", index + 2)
            if end >= 0:
                digits = text[index + 2:end]
                if re.fullmatch(r"[0-9a-fA-F]{1,6}", digits):
                    return chr(int(digits, 16)), end + 1
        digits = text[index + 1:index + 5]
        if len(digits) == 4 and re.fullmatch(r"[0-9a-fA-F]{4}", digits):
            return chr(int(digits, 16)), index + 5
    if character == "\n":
        return "", index + 1
    return "\\" + character, index + 1


def lex_dart(source: str) -> list[Token]:
    """Tokenize enough Dart syntax for map entries and FoundationTopic fields.

    Strings are data: interpolation is intentionally never evaluated. Nested
    block comments and raw/single/triple-quoted strings are recognized.
    """
    result: list[Token] = []
    index = 0
    length = len(source)
    while index < length:
        char = source[index]
        if char.isspace():
            index += 1
            continue
        if source.startswith("//", index):
            newline = source.find("\n", index + 2)
            index = length if newline < 0 else newline + 1
            continue
        if source.startswith("/*", index):
            depth = 1
            index += 2
            while index < length and depth:
                if source.startswith("/*", index):
                    depth += 1
                    index += 2
                elif source.startswith("*/", index):
                    depth -= 1
                    index += 2
                else:
                    index += 1
            if depth:
                raise ValueError("Unterminated Dart block comment")
            continue

        start = index
        raw = False
        if char in "rR" and index + 1 < length and source[index + 1] in "'\"":
            raw = True
            index += 1
            char = source[index]
        if char in "'\"":
            quote = char
            triple = source.startswith(quote * 3, index)
            delimiter = quote * (3 if triple else 1)
            index += len(delimiter)
            value: list[str] = []
            while index < length:
                if source.startswith(delimiter, index):
                    index += len(delimiter)
                    break
                if not raw and source[index] == "\\":
                    decoded, index = _decode_escape(source, index + 1)
                    value.append(decoded)
                else:
                    value.append(source[index])
                    index += 1
            else:
                raise ValueError("Unterminated Dart string literal")
            result.append(Token("string", "".join(value), start))
            continue
        if char.isalpha() or char in "_$":
            index += 1
            while index < length and (source[index].isalnum() or source[index] in "_$"):
                index += 1
            result.append(Token("identifier", source[start:index], start))
            continue
        result.append(Token("punctuation", char, start))
        index += 1
    return result


def _matching(tokens: list[Token], start: int, opening: str, closing: str) -> int:
    depth = 0
    for index in range(start, len(tokens)):
        if tokens[index].kind != "punctuation":
            continue
        value = tokens[index].value
        if value == opening:
            depth += 1
        elif value == closing:
            depth -= 1
            if depth == 0:
                return index
    raise ValueError(f"Unclosed Dart delimiter {opening}")


def _top_level_field(tokens: list[Token], name: str) -> tuple[int, int] | None:
    parens = brackets = braces = 0
    index = 0
    while index + 1 < len(tokens):
        token = tokens[index]
        if parens == brackets == braces == 0 and token.kind == "identifier" and token.value == name and tokens[index + 1].value == ":":
            value_start = index + 2
            cursor = value_start
            nested_parens = nested_brackets = nested_braces = 0
            while cursor < len(tokens):
                if tokens[cursor].kind != "punctuation":
                    cursor += 1
                    continue
                value = tokens[cursor].value
                if value == "(" : nested_parens += 1
                elif value == ")":
                    if nested_parens == 0:
                        break
                    nested_parens -= 1
                elif value == "[": nested_brackets += 1
                elif value == "]":
                    if nested_brackets == 0: break
                    nested_brackets -= 1
                elif value == "{": nested_braces += 1
                elif value == "}":
                    if nested_braces == 0: break
                    nested_braces -= 1
                elif value == "," and nested_parens == nested_brackets == nested_braces == 0:
                    break
                cursor += 1
            return value_start, cursor
        value = token.value if token.kind == "punctuation" else ""
        if value == "(": parens += 1
        elif value == ")": parens -= 1
        elif value == "[": brackets += 1
        elif value == "]": brackets -= 1
        elif value == "{": braces += 1
        elif value == "}": braces -= 1
        index += 1
    return None


def _literal_value(tokens: list[Token]) -> str:
    if not tokens or any(token.kind != "string" for token in tokens):
        return ""
    return "".join(token.value for token in tokens)


def _read_string_list(tokens: list[Token], field: str) -> list[str]:
    if tokens and tokens[0].kind == "identifier" and tokens[0].value == "const":
        tokens = tokens[1:]
    if not tokens or tokens[0].value != "[":
        raise ValueError(f"FoundationTopic.{field} must be a literal list")
    end = _matching(tokens, 0, "[", "]")
    body = tokens[1:end]
    values: list[str] = []
    current: list[Token] = []
    for token in body + [Token("punctuation", ",", -1)]:
        if token.kind == "punctuation" and token.value == ",":
            if current:
                value = _literal_value(current)
                if not value:
                    raise ValueError(f"FoundationTopic.{field} contains a non-literal value")
                values.append(value)
                current = []
        else:
            current.append(token)
    return values


def parse_foundation_text(source: str, path: str = "<memory>") -> list[FoundationTopic]:
    """Extract course-map topics without interpreting Dart or string contents."""
    tokens = lex_dart(source)
    course_entries: list[tuple[str, int, int]] = []
    for index in range(len(tokens) - 2):
        if tokens[index].kind == "string" and tokens[index + 1].value == ":" and tokens[index + 2].value == "[":
            end = _matching(tokens, index + 2, "[", "]")
            course_entries.append((tokens[index].value, index + 3, end))

    parsed: list[FoundationTopic] = []
    for course_id, start, end in course_entries:
        index = start
        while index < end:
            if tokens[index].kind != "identifier" or tokens[index].value != "FoundationTopic":
                index += 1
                continue
            if index + 1 >= end or tokens[index + 1].value != "(":
                index += 1
                continue
            close = _matching(tokens, index + 1, "(", ")")
            if close > end:
                raise ValueError(f"FoundationTopic crosses course boundary in {path}")
            args = tokens[index + 2:close]

            def string_field(name: str) -> str:
                bounds = _top_level_field(args, name)
                return _literal_value(args[bounds[0]:bounds[1]]) if bounds else ""

            id_bounds = _top_level_field(args, "id")
            title_bounds = _top_level_field(args, "title")
            anchors_bounds = _top_level_field(args, "documentTopics")
            if not id_bounds or not title_bounds:
                raise ValueError(f"FoundationTopic lacks literal id/title in {path}")
            topic_id = _literal_value(args[id_bounds[0]:id_bounds[1]])
            title = _literal_value(args[title_bounds[0]:title_bounds[1]])
            if not topic_id or not title:
                raise ValueError(f"FoundationTopic has empty id/title in {path}")
            anchors = _read_string_list(args[anchors_bounds[0]:anchors_bounds[1]], "documentTopics") if anchors_bounds else []
            line = source.count("\n", 0, tokens[index].offset) + 1
            parsed.append(FoundationTopic(course_id.strip(), topic_id, title, anchors, path, line))
            index = close + 1
    return parsed


def normalized(value: str) -> str:
    """Case/accent/punctuation-insensitive key; never treated as validation."""
    decomposed = unicodedata.normalize("NFKD", value).casefold()
    return "".join(char for char in decomposed if char.isalnum())


def _safe_json(root: Path, relative: str) -> dict:
    path = (root / relative).resolve()
    if not path.is_relative_to(root.resolve()):
        raise ValueError(f"Unsafe data path: {relative}")
    return json.loads(path.read_text(encoding="utf-8"))


class Evidence:
    """Manual/PDF title and passage metadata resolver used by the audit."""

    def __init__(self, root: Path, manual_index: dict, pdf_index: dict):
        self.root = Path(root).resolve()
        self.manual_index = manual_index
        self.pdf_index = pdf_index
        self.sources = {row["id"]: row for row in manual_index.get("sources", [])}
        self.manual_courses = {row["id"]: row for row in manual_index.get("courses", [])}
        self.pdf_documents = {row["id"]: row for row in pdf_index.get("documents", [])}
        self.support_pdf_ids: dict[str, set[str]] = {}
        for mapping in pdf_index.get("supportMappings", []):
            ids = self.support_pdf_ids.setdefault(mapping.get("courseId", ""), set())
            ids.update(ref.split("/", 1)[0] for ref in mapping.get("orderedSectionRefs", []))
        self._manual_cache: dict[str, dict] = {}
        self._manual_errors: list[dict[str, str]] = []
        self._pdf_cache: dict[tuple[str, int], tuple[str, bool]] = {}
        self.errors: list[dict[str, str]] = []
        self._candidate_cache: dict[tuple[str, tuple[str, ...]], list[dict]] = {}
        self._passage_cache: dict[tuple[str, str], dict] = {}
        self.inventory: dict[str, str] = {}

    def _read_json(self, relative: str, expected_hash: str | None = None) -> dict:
        path = (self.root / relative).resolve()
        if not path.is_relative_to(self.root):
            raise ValueError(f"Unsafe data path: {relative}")
        raw = path.read_bytes()
        digest = hashlib.sha256(raw).hexdigest()
        previous = self.inventory.setdefault(relative, digest)
        if previous != digest:
            raise ValueError(f"Asset changed during audit: {relative}")
        if expected_hash and digest != expected_hash:
            raise ValueError(f"SHA-256 mismatch: {relative}")
        return json.loads(raw)

    def _canonical_manual(self, source_id: str) -> str:
        source = self.sources.get(source_id, {})
        return source.get("documentId") or source_id

    def _source_row(self, source_id: str) -> dict | None:
        return self.sources.get(source_id)

    def _load_manual(self, manual_id: str) -> dict | None:
        if manual_id in self._manual_cache:
            return self._manual_cache[manual_id]
        source = next((row for row in self.sources.values()
                       if (row.get("documentId") or row["id"]) == manual_id), None)
        if source is None or not source.get("offline"):
            return None
        asset = source.get("asset") or f"assets/manuals/{manual_id}.json"
        try:
            document = self._read_json("app/" + asset, source.get("assetSha256"))
            if document.get("id") != manual_id:
                raise ValueError(f"Manual id mismatch: {manual_id}")
            self._manual_cache[manual_id] = document
            return document
        except (OSError, ValueError, KeyError, TypeError, json.JSONDecodeError) as exc:
            self._manual_errors.append({"sourceId": manual_id, "message": str(exc)})
            return None

    def _manual_candidates(self, course_id: str, source_ids: set[str] | None = None) -> list[dict]:
        course = self.manual_courses.get(course_id, {})
        requested = set(source_ids) if source_ids is not None else set(course.get("sources", []))
        if source_ids is None:
            primary = {"html": "mdn-html", "css": "mdn-css", "javascript": "mdn-js-guide",
                       "terminal": "bash-manual", "c": "gnu-c"}
            for prerequisite in course.get("prerequisites", []):
                candidate = primary.get(prerequisite, prerequisite + "-manual")
                if candidate in self.sources:
                    requested.add(candidate)
        cache_key = (course_id, tuple(sorted(requested)))
        if cache_key in self._candidate_cache:
            return self._candidate_cache[cache_key]
        allowed_manuals = {self._canonical_manual(source_id) for source_id in requested if source_id in self.sources}
        rows: list[dict] = []
        for source_id, source in self.sources.items():
            manual_id = self._canonical_manual(source_id)
            if source_id not in requested and manual_id not in allowed_manuals:
                continue
            scope = "course_source" if source_id in course.get("sources", []) else "other_source"
            document = self._load_manual(manual_id)
            if document:
                for section in document.get("sections", []):
                    title = section.get("title", "")
                    if title and section.get("id"):
                        rows.append({"kind": "manual_section_title", "id": section.get("id", ""),
                                     "title": title, "sourceId": source_id,
                                      "manualId": manual_id, "scope": scope,
                                      "url": section.get("url"),
                                      "offline": True,
                                      "coverage": source.get("coverage", "snapshot")})
            elif not source.get("offline"):
                # Previews cannot stand in for a promised but missing offline part.
                for meta in source.get("sections", []):
                    if meta.get("id") and meta.get("title"):
                        rows.append({"kind": "manual_metadata_title", "id": meta["id"],
                                     "title": meta["title"], "sourceId": source_id,
                                     "manualId": manual_id, "scope": scope,
                                     "url": meta.get("url"), "offline": False,
                                     "coverage": source.get("coverage", "unknown")})
        # Collapse source aliases and duplicated metadata without losing ids.
        unique: dict[tuple[str, str, str], dict] = {}
        for row in rows:
            key = (row["kind"], row["manualId"], row["id"] or normalized(row["title"]))
            if key in unique:
                if unique[key]["scope"] != "course_source" and row["scope"] == "course_source":
                    unique[key] = row
            else:
                unique[key] = row
        result = list(unique.values())
        for row in result:
            row["normalized_title"] = normalized(row["title"])
        self._candidate_cache[cache_key] = result
        return result

    def _pdf_documents_for(self, course_id: str) -> list[dict]:
        allowed = set(self.support_pdf_ids.get(course_id, set()))
        allowed.update(doc["id"] for doc in self.pdf_documents.values()
                       if course_id in doc.get("courseIds", []))
        return [self.pdf_documents[doc_id] for doc_id in sorted(allowed)
                if doc_id in self.pdf_documents]

    @staticmethod
    def _pdf_chapters(document: dict) -> list[dict]:
        chapters = document.get("chapters") or document.get("outline") or []
        return [{"kind": "supplied_pdf_chapter", "id": row.get("id", ""),
                 "title": row.get("title", ""), "documentId": document.get("id"),
                 "page": row.get("page", row.get("pdfPage")),
                 "lastPage": row.get("lastPage"), "scope": "course_or_prerequisite"}
                for row in chapters if row.get("id") and row.get("title")]

    def _pdf_page(self, document: dict, page_number: int) -> tuple[str, bool]:
        key = (document["id"], page_number)
        if key in self._pdf_cache:
            return self._pdf_cache[key]
        count = document.get("pages", document.get("pageCount"))
        if page_number < 1 or (count is not None and page_number > count):
            raise ValueError(f"out of range physical page {page_number}")
        for part_meta in document.get("parts", []):
            if not (part_meta.get("firstPage", 0) <= page_number <= part_meta.get("lastPage", -1)):
                continue
            asset = part_meta.get("asset", "")
            if not asset.startswith("assets/documentary/course_documents/"):
                raise ValueError(f"unsafe PDF reading path: {asset}")
            part_path = (self.root / "app" / asset).resolve()
            if not part_path.is_relative_to((self.root / "app").resolve()):
                raise ValueError(f"unsafe PDF reading path: {asset}")
            payload = self._read_json("app/" + asset, part_meta.get("sha256"))
            if payload.get("schemaVersion") != 1 or payload.get("documentId") != document["id"]:
                raise ValueError(f"PDF passage part identity mismatch: {asset}")
            page = next((row for row in payload.get("pages", []) if row.get("number") == page_number), None)
            if page is None:
                raise ValueError(f"supplied PDF passage absent for physical page {page_number}")
            if page.get("id", f"{document['id']}-p{page_number:04d}") != f"{document['id']}-p{page_number:04d}":
                raise ValueError(f"supplied PDF passage has a different id at page {page_number}")
            text = page.get("text", "")
            self._pdf_cache[key] = (text, True)
            return text, True
        # Chapter-only catalogues still identify a source locator; do not claim
        # page text was checked if the page export is absent.
        if "parts" in document:
            raise ValueError(f"supplied PDF passage absent for physical page {page_number}")
        self._pdf_cache[key] = ("", False)
        return "", False

    @staticmethod
    def _legacy(anchor: str) -> bool:
        lower = anchor.strip().casefold()
        return any(lower.startswith(prefix) for prefix in LEGACY_PREFIXES)

    def resolve(self, anchor: str, course_id: str) -> dict:
        urls = re.findall(r"https://[^\s<>]+", anchor)
        if urls:
            matches, reasons, external = [], [], []
            candidates = self._manual_candidates(course_id)
            for url in dict.fromkeys(urls):
                try:
                    parsed = urlsplit(url)
                    valid = (bool(parsed.hostname) and parsed.username is None and
                             parsed.password is None and parsed.port in {None, 443} and
                             not any(ord(char) < 33 or char == "\\" for char in url))
                except ValueError:
                    valid = False
                if not valid:
                    return {**self._result(anchor, "unresolved", []),
                            "reason": "Invalid external source URL."}
                local = [row for row in candidates if row.get("url") and (
                    row["url"] == url if parsed.fragment else
                    urldefrag(row["url"])[0] == url)]
                verified = []
                for row in local:
                    match, error = self._verified_manual_match(row)
                    if error:
                        reasons.append(error)
                    elif match and match.get("passage_verified"):
                        verified.append(match)
                if verified:
                    matches.extend(verified)
                else:
                    external.append({"kind": "external_url", "url": url,
                                     "offline": False, "passage_verified": False})
            if reasons:
                return {**self._result(anchor, "unresolved", matches + external),
                        "reason": "; ".join(dict.fromkeys(reasons)),
                        "integrity_error": True}
            if external:
                return {**self._result(anchor, "external_reference", matches + external),
                        "reason": "Explicit original URL; external access and text were not verified by this offline audit."}
            return self._result(anchor, "exact", matches)

        candidates: list[dict] = []
        reasons: list[str] = []
        explicit_prefix = ""
        tail = anchor.strip()
        if ":" in tail:
            explicit_prefix, tail = tail.split(":", 1)
            explicit_prefix = explicit_prefix.strip()
            tail = tail.strip()
        prefix_source = self._source_row(explicit_prefix) if explicit_prefix else None

        if explicit_prefix and prefix_source:
            candidates.extend(self._manual_candidates(course_id, {explicit_prefix}))
        else:
            # Many inherited anchors spell out a document rather than its
            # registry id. Search only this course's manual metadata in that case.
            candidates.extend(self._manual_candidates(course_id))
            if explicit_prefix and self._legacy(anchor):
                return {"anchor": anchor, "status": "internal_legacy_only", "matches": [],
                        "reason": "Internal/legacy curriculum label; not a current manual or supplied-document locator.",
                        "integrity_error": False, "pedagogical_validation": False}

        for document in self._pdf_documents_for(course_id):
            chapters = self._pdf_chapters(document)
            candidates.extend(chapters)

        stable_id = re.fullmatch(r"(.+)-[0-9a-f]{20}(?:-\d+)?", anchor.strip())
        if stable_id and stable_id[1] in self.sources:
            candidates = self._manual_candidates(course_id, {stable_id[1]})

        # Exact section/chapter/page ids outrank title matching.
        anchor_id = anchor.strip()
        if ":" in anchor_id:
            prefix, remainder = anchor_id.split(":", 1)
            if prefix.strip() in self.sources:
                maybe_id = remainder.strip()
                for row in candidates:
                    if row.get("id") == maybe_id:
                        match, error = self._verified_manual_match(row)
                        if error:
                            reasons.append(error)
                        elif match:
                            return self._result(anchor, "exact", [match])
        else:
            for row in candidates:
                if row.get("id") == anchor_id:
                    if row.get("kind", "").startswith("manual_"):
                        match, error = self._verified_manual_match(row)
                        if error:
                            reasons.append(error)
                        elif match:
                            return self._result(anchor, "exact", [match])
                    else:
                        return self._result(anchor, "exact", [row])

        pdf_refs = self._pdf_refs(anchor.strip())
        chapter_refs = [(document_id, chapter_id) for document_id, chapter_id in
                        re.findall(r"(?<![\w/.-])([a-z0-9-]+)/(\w[\w-]*)", anchor)
                        if document_id in self.pdf_documents or "-" in document_id]
        if pdf_refs or chapter_refs:
            page_matches: list[dict] = []
            try:
                for document_id, page_no in pdf_refs:
                    document = self.pdf_documents.get(document_id)
                    if not document:
                        raise ValueError(f"unknown supplied PDF page reference {document_id}-p{page_no:04d}")
                    text, passage_verified = self._pdf_page(document, page_no)
                    # An ID locates a page. Prose following it is a claim for a
                    # person to review, not a cue for an automatic fidelity test.
                    page_matches.append({"kind": "supplied_pdf_page", "id": f"{document_id}-p{page_no:04d}",
                                         "title": document.get("title", ""), "documentId": document_id,
                                         "page": page_no, "scope": self._pdf_scope(document, course_id),
                                         "excerpt": text[:240],
                                         "passage_verified": passage_verified})
                for document_id, chapter_id in chapter_refs:
                    document = self.pdf_documents.get(document_id)
                    if document is None:
                        raise ValueError(f"Unknown supplied document: {document_id}")
                    chapter = next((row for row in self._pdf_chapters(document) if row["id"] == chapter_id), None)
                    if chapter is None:
                        return {**self._result(anchor, "unresolved", []),
                                "reason": f"Unknown PDF chapter {document_id}/{chapter_id}"}
                    text, verified = self._pdf_page(document, chapter["page"]) if "parts" in document else ("", False)
                    page_matches.append({**chapter, "id": document_id + "/" + chapter_id,
                                         "scope": self._pdf_scope(document, course_id),
                                         "passage_verified": verified, "excerpt": text[:240]})
            except (OSError, ValueError, KeyError, TypeError, json.JSONDecodeError) as exc:
                return {"anchor": anchor, "status": "unresolved", "matches": [],
                        "reason": str(exc), "integrity_error": True,
                        "pedagogical_validation": False}
            return self._result(anchor, "exact", page_matches)

        search_text = tail
        pdf_label = explicit_prefix.casefold().startswith("pdf ")
        if pdf_label:
            labels = {"pdf python": "python-2022", "pdf html et css": "html-css-2020",
                      "pdf javascript": "javascript-2020", "pdf php et mysql": "php-mysql-2020",
                      "pdf typescript": "typescript-2021"}
            document = self.pdf_documents.get(labels.get(explicit_prefix.casefold(), ""))
            candidates = self._pdf_chapters(document) if document else []
        elif explicit_prefix and not prefix_source:
            search_text = anchor.strip()
        key = normalized(search_text or anchor)
        if key:
            exact = [row for row in candidates if row.get("title", "").strip() == search_text.strip()]
            equivalent_ids = {(row.get("manualId", row.get("documentId")), row.get("id"))
                              for row in candidates if (row.get("normalized_title") or normalized(row.get("title", ""))) == key}
            if len(exact) == 1 and len(equivalent_ids) == 1:
                verified: list[dict] = []
                for row in exact:
                    if row.get("kind", "").startswith("manual_"):
                        match, error = self._verified_manual_match(row)
                        if error:
                            reasons.append(error)
                        elif match:
                            verified.append(match)
                    else:
                        verified.append(row)
                if verified:
                    return self._result(anchor, "exact", self._group_matches(verified))
                if reasons:
                    return {"anchor": anchor, "status": "unresolved", "matches": [],
                            "reason": "; ".join(dict.fromkeys(reasons)), "integrity_error": True,
                            "pedagogical_validation": False}
            partial: list[dict] = []
            for row in candidates:
                title_key = row.get("normalized_title") or normalized(row.get("title", ""))
                if title_key == key or (len(key) >= 8 and key in title_key):
                    # Suggestions are metadata candidates, never verified passages.
                    partial.append({**row, "passage_verified": False})
            if partial:
                return self._result(anchor, "normalized_substring", self._group_matches(partial))

        if self._legacy(anchor):
            return {"anchor": anchor, "status": "internal_legacy_only", "matches": [],
                    "reason": "Internal/legacy curriculum label; no current source locator found.",
                    "integrity_error": False, "pedagogical_validation": False}
        return {"anchor": anchor, "status": "unresolved", "matches": [],
                "reason": "; ".join(dict.fromkeys(reasons)) or "No matching manual section or supplied PDF chapter title.",
                "integrity_error": bool(reasons), "pedagogical_validation": False}

    @staticmethod
    def _pdf_refs(anchor: str) -> list[tuple[str, int]]:
        return [(match[1], int(match[2])) for match in
                re.finditer(r"(?<![\w-])([a-z0-9-]+)-p(\d{4,})(?!\d)", anchor)]

    def _pdf_scope(self, document: dict, course_id: str) -> str:
        if course_id in document.get("courseIds", []):
            return "course_source"
        if document["id"] in self.support_pdf_ids.get(course_id, set()):
            return "prerequisite_support"
        return "other_supplied_document"

    def _verified_manual_match(self, row: dict) -> tuple[dict | None, str | None]:
        manual_id = row.get("manualId")
        document = self._load_manual(manual_id) if manual_id else None
        if not document:
            # Link-only source: its indexed title is metadata, not offline text.
            if row.get("offline"):
                return None, f"offline manual asset unavailable: {manual_id}"
            return {**row, "passage_verified": False}, None
        section_id = row.get("id")
        cache_key = (manual_id, section_id)
        if cache_key in self._passage_cache:
            return {**row, **self._passage_cache[cache_key]}, None
        section = next((item for item in document.get("sections", []) if item.get("id") == section_id), None)
        if not section:
            return None, None
        if not section.get("part"):
            if document.get("schemaVersion") == 2:
                return None, f"manual passage absent for section {section_id}"
            return {**row, "passage_verified": bool(section.get("blocks"))}, None
        part_path = section["part"]
        if not part_path.startswith("assets/manuals/parts/"):
            return None, f"unsafe manual passage path: {part_path}"
        part_meta = next((part for part in document.get("parts", []) if part.get("asset") == part_path), None)
        if not part_meta:
            return None, f"manual passage part absent: {part_path}"
        try:
            full_path = (self.root / "app" / part_path).resolve()
            if not full_path.is_relative_to((self.root / "app").resolve()):
                return None, f"unsafe manual passage path: {part_path}"
            payload = self._read_json("app/" + part_path, part_meta.get("sha256"))
            section_payload = next((item for item in payload.get("sections", []) if item.get("id") == section_id), None)
            if not section_payload or not section_payload.get("blocks"):
                return None, f"manual passage absent for section {section_id}"
            details = {"passage_verified": True, "part": part_path,
                       "excerpt": " ".join(block["text"] for block in section_payload["blocks"])[:240]}
            self._passage_cache[cache_key] = details
            return {**row, **details}, None
        except (OSError, ValueError, KeyError, TypeError, json.JSONDecodeError) as exc:
            return None, str(exc)

    @staticmethod
    def _group_matches(rows: list[dict]) -> list[dict]:
        groups: dict[tuple[str, str, str], dict] = {}
        for row in rows:
            key = (row.get("kind", ""), row.get("manualId", row.get("documentId", "")), normalized(row.get("title", "")))
            group = groups.setdefault(key, {"kind": row.get("kind"), "title": row.get("title", ""),
                                            "sourceId": row.get("sourceId"), "manualId": row.get("manualId"),
                                            "documentId": row.get("documentId"), "scope": row.get("scope"),
                                            "passage_verified": row.get("passage_verified", False),
                                            "candidates": []})
            candidate = {key: row.get(key) for key in ("id", "sourceId", "manualId", "documentId", "page") if row.get(key) is not None}
            if candidate not in group["candidates"]:
                group["candidates"].append(candidate)
        return list(groups.values())

    @staticmethod
    def _result(anchor: str, status: str, matches: list[dict]) -> dict:
        return {"anchor": anchor, "status": status, "matches": matches,
                "reason": "Locator/title correspondence only; not evidence of teaching, exercise, correctness, or review.",
                "integrity_error": False, "pedagogical_validation": False}


def _split_anchor(anchor: str) -> list[str]:
    """Split explicitly semicolon-delimited source locators, preserving prose otherwise."""
    pieces = [piece.strip() for piece in anchor.split(";") if piece.strip()]
    return pieces or [anchor]


def _looks_environment(topic: FoundationTopic) -> bool:
    return (topic.topic_id.casefold() in {"environment", "environnement", "setup", "tools"}
            or any(word in normalized(topic.title) for word in ("environment", "environnement", "premierspas")))


def _looks_introduction(topic: FoundationTopic) -> bool:
    return (topic.topic_id.casefold() in {"introduction", "intro"}
            or "introduction" in normalized(topic.title))


def audit(root: Path = ROOT, course_ids: list[str] | None = None, *,
          foundation_export: Path | None = None) -> dict:
    root = Path(root).resolve()
    errors: list[dict[str, str]] = []
    parsed: list[FoundationTopic] = []
    source_inventory = []
    if foundation_export is not None:
        path = Path(foundation_export).resolve()
        raw = path.read_bytes()
        source_inventory.append({"path": str(path), "sha256": hashlib.sha256(raw).hexdigest()})
        for course in json.loads(raw):
            for topic in course["topics"]:
                parsed.append(FoundationTopic(course["id"], topic["id"].removeprefix(course["id"] + "-zero-"),
                                               topic["title"], topic["documentTopics"], str(path), 0))
    else:
        for relative in FOUNDATION_FILES:
            try:
                path = root / relative
                if not path.is_file():
                    continue
                raw = path.read_bytes()
                source_inventory.append({"path": relative, "sha256": hashlib.sha256(raw).hexdigest()})
                parsed.extend(parse_foundation_text(raw.decode("utf-8-sig"), relative))
            except (OSError, ValueError) as exc:
                errors.append({"path": relative, "message": str(exc)})
    if not parsed:
        errors.append({"message": "No FoundationTopic metadata parsed; this is not a successful audit"})
    try:
        manual_raw, pdf_raw = (root / MANUAL_INDEX).read_bytes(), (root / PDF_INDEX).read_bytes()
        manuals, supplied = json.loads(manual_raw), json.loads(pdf_raw)
        evidence = Evidence(root, manuals, supplied)
        evidence.inventory[MANUAL_INDEX] = hashlib.sha256(manual_raw).hexdigest()
        evidence.inventory[PDF_INDEX] = hashlib.sha256(pdf_raw).hexdigest()
    except (OSError, ValueError, KeyError, TypeError, json.JSONDecodeError) as exc:
        errors.append({"path": "catalogues", "message": str(exc)})
        manuals = {"courses": [], "sources": []}
        supplied = {"documents": []}
        evidence = Evidence(root, manuals, supplied)

    grouped: dict[str, list[FoundationTopic]] = {}
    for topic in parsed:
        grouped.setdefault(topic.course_id, []).append(topic)
    all_course_ids = set(grouped) | {row.get("id", "") for row in manuals.get("courses", [])}
    selected = set(course_ids) if course_ids is not None else all_course_ids
    unknown = selected - all_course_ids
    for course_id in sorted(unknown):
        errors.append({"courseId": course_id, "message": "Unknown course id"})

    courses = []
    status_counts: Counter[str] = Counter()
    for course_id in sorted(selected & all_course_ids):
        topics = grouped.get(course_id, [])
        seen_ids: set[str] = set()
        topic_rows = []
        for topic in topics:
            duplicate = topic.topic_id in seen_ids
            seen_ids.add(topic.topic_id)
            anchors = []
            for anchor_string in topic.document_topics:
                pieces = [anchor_string] if evidence._pdf_refs(anchor_string) or re.search(r"[a-z0-9-]+/[\w-]+", anchor_string) else _split_anchor(anchor_string)
                references = [evidence.resolve(reference, course_id) for reference in pieces]
                for reference in references:
                    status_counts[reference["status"]] += 1
                # A compound anchor is covered only when every declared locator
                # resolves. Do not let one valid half hide another missing half.
                combined_status = references[0]["status"] if len(references) == 1 else (
                    "exact" if all(row["status"] == "exact" for row in references) else
                    "normalized_substring" if all(row["status"] in {"exact", "normalized_substring"} for row in references) else
                    "unresolved")
                anchors.append({"text": anchor_string, "status": combined_status,
                                "matches": [match for row in references for match in row["matches"]],
                                "reason": "; ".join(dict.fromkeys(row["reason"] for row in references)),
                                "integrity_error": any(row.get("integrity_error", False) for row in references),
                                "pedagogical_validation": False,
                                "references": references,
                                "has_gap": any(row["status"] != "exact" for row in references)})
                for row in references:
                    if row.get("integrity_error"):
                        errors.append({"anchor": row["anchor"], "message": row["reason"]})
            topic_rows.append({"topic_id": topic.topic_id, "title": topic.title,
                               "source": {"path": topic.path, "line": topic.line},
                               "document_topic_count": len(topic.document_topics),
                               "anchors": anchors,
                               "has_gap": not anchors or any(row["has_gap"] for row in anchors),
                               "duplicate_topic_id": duplicate})
        introductions = [topic for topic in topics if _looks_introduction(topic)]
        environments = [topic for topic in topics if _looks_environment(topic)]
        courses.append({"course_id": course_id,
                        "introduction_exists": bool(introductions),
                        "environment_exists": bool(environments),
                        "introduction_topic_ids": [topic.topic_id for topic in introductions],
                        "environment_topic_ids": [topic.topic_id for topic in environments],
                        "foundation_topic_count": len(topics),
                        "topics": topic_rows,
                         "has_gap": not introductions or not environments or not topics or any(row["has_gap"] for row in topic_rows)})

    errors.extend(evidence._manual_errors)
    for row in source_inventory + [{"path": path, "sha256": digest} for path, digest in evidence.inventory.items()]:
        try:
            if hashlib.sha256((root / row["path"]).read_bytes()).hexdigest() != row["sha256"]:
                errors.append({"path": row["path"], "message": "Source/asset changed during audit"})
        except OSError as error:
            errors.append({"path": row["path"], "message": str(error)})
    errors = list({json.dumps(error, sort_keys=True): error for error in errors}.values())

    summary = {
        "courses": len(courses),
        "foundation_topics": sum(row["foundation_topic_count"] for row in courses),
        "courses_missing_introduction": sum(not row["introduction_exists"] for row in courses),
        "courses_missing_environment": sum(not row["environment_exists"] for row in courses),
        "courses_with_gaps": sum(row["has_gap"] for row in courses),
        "topics_with_gaps": sum(topic["has_gap"] for course in courses for topic in course["topics"]),
        "anchor_statuses": dict(sorted(status_counts.items())),
    }
    return {"schemaVersion": 1, "humanReview": False, "exhaustiveContentReview": False,
             "interpretation": "Title/chapter locator matching only; not pedagogical validation, source-use verification, or curriculum review.",
            "summary": summary, "courses": courses, "errors": errors,
            "sourceInventory": source_inventory,
            "assetInventory": [{"path": path, "sha256": digest} for path, digest in sorted(evidence.inventory.items())]}


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--root", type=Path, default=ROOT, help="repository root (defaults to this checkout)")
    parser.add_argument("--course", action="append", dest="courses", help="audit one course id; repeatable")
    parser.add_argument("--json", action="store_true", help="print the complete report as JSON")
    parser.add_argument("--export", type=Path, help="read a fresh export from app/tool/export_foundations.dart")
    parser.add_argument("--output", type=Path, help="write full JSON report here (optional; no repository file is changed otherwise)")
    args = parser.parse_args(argv)
    try:
        report = audit(args.root, args.courses, foundation_export=args.export)
    except (OSError, ValueError, KeyError, TypeError) as error:
        print(json.dumps({"errors": [str(error)], "humanReview": False}, ensure_ascii=False))
        return 2
    if args.output:
        args.output.parent.mkdir(parents=True, exist_ok=True)
        args.output.write_text(json.dumps(report, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(json.dumps(report if args.json else {"summary": report["summary"], "errors": report["errors"]}, ensure_ascii=False))
    return 2 if report["errors"] else 1 if report["summary"]["courses_with_gaps"] else 0


if __name__ == "__main__":
    sys.exit(main())
