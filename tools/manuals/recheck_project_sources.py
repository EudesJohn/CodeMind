"""Recheck existing project URLs without publishing or replacing project content.

The output retains dated HTTP receipts and the exact response bytes. Availability
does not establish that a project was taught, built, or reviewed. Shared course
files are never written by this command; the coordinator can call merge_receipts
after checking the evidence. Only matching course, project ID and public URL may
receive a receipt. Existing notebooks and local passage scopes are preserved.
"""
from __future__ import annotations

import argparse
from concurrent.futures import ThreadPoolExecutor
from copy import deepcopy
from datetime import datetime, timezone
import hashlib
from html.parser import HTMLParser
import json
from pathlib import Path
import re
import sys
from urllib.error import HTTPError
from urllib.parse import urlsplit


ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "tools/documentary"))
from network import fetch, validate_destination  # noqa: E402


RECEIPT_FIELDS = ("accessStatus", "accessedAt", "observedTitle", "sha256", "error")
IDENTIFIER = re.compile(r"^[a-z0-9]+(?:-[a-z0-9]+)*$")
DIGEST = re.compile(r"^[a-f0-9]{64}$")
POLICY = (
    "Une consultation HTTP ne valide ni le contenu pédagogique, ni les droits "
    "de redistribution, ni la réalisation du projet. Les réponses restent des "
    "preuves de consultation ; elles ne deviennent pas des manuels embarqués."
)


class PageTitle(HTMLParser):
    def __init__(self):
        super().__init__(convert_charrefs=True)
        self.inside = False
        self.chunks = []

    def handle_starttag(self, tag, attrs):
        if tag.lower() == "title":
            self.inside = True

    def handle_endtag(self, tag):
        if tag.lower() == "title":
            self.inside = False

    def handle_data(self, data):
        if self.inside:
            self.chunks.append(data)


def load(path):
    return json.loads(Path(path).read_text(encoding="utf-8-sig"))


def timestamp(value):
    if not isinstance(value, str):
        raise ValueError("Consultation requires a dated receipt")
    date = datetime.fromisoformat(value.replace("Z", "+00:00"))
    if date.tzinfo is None or date.utcoffset() is None:
        raise ValueError("Consultation date must include a time zone")
    return date


def project_key(course_id, project):
    if not IDENTIFIER.fullmatch(course_id) or not IDENTIFIER.fullmatch(project["id"]):
        raise ValueError("Invalid course or project identity")
    url = project["url"]
    parsed = urlsplit(url)
    if (parsed.scheme != "https" or not parsed.hostname or parsed.username
            or parsed.password or parsed.port not in {None, 443}
            or "\\" in url or any(ord(char) < 33 or ord(char) == 127 for char in url)):
        raise ValueError("Invalid original project URL")
    return course_id, project["id"], url


def published_projects(index):
    result = {}
    owners = set()
    for course in index["courses"]:
        owner = course["id"]
        if owner in owners:
            raise ValueError("Duplicate course identity")
        owners.add(owner)
        for project in course.get("projects", []):
            key = project_key(owner, project)
            identity = key[:2]
            if identity in result:
                raise ValueError("Duplicate project identity")
            result[identity] = (key, project)
    return result


def needs_consultation(project):
    if project.get("accessStatus") != "accessed" or not DIGEST.fullmatch(project.get("sha256") or ""):
        return True
    try:
        timestamp(project.get("accessedAt"))
    except (TypeError, ValueError):
        return True
    return False


def probe(course_id, project, output, *, downloader=fetch):
    key = project_key(course_id, project)
    url = key[2]
    host = urlsplit(url).hostname
    # Redirects to another publisher require a separately reviewed consultation.
    hosts = {host}
    receipt = {"courseId": course_id, "projectId": project["id"], "url": url,
               "accessedAt": datetime.now(timezone.utc).isoformat(),
               "accessStatus": "unavailable", "observedTitle": None,
               "sha256": None, "error": None}
    try:
        downloaded = downloader(url, hosts, require_proxy=True)
        if downloaded.content_type not in {"text/html", "application/xhtml+xml"}:
            raise ValueError("Expected a project instruction page")
        if not downloaded.body.strip():
            raise ValueError("Empty project response")
        digest = hashlib.sha256(downloaded.body).hexdigest()
        if digest != downloaded.sha256:
            raise ValueError("Response digest differs from downloaded bytes")
        parser = PageTitle()
        parser.feed(downloaded.body.decode(downloaded.charset, errors="strict"))
        title = " ".join(" ".join(parser.chunks).split())
        if not title or re.search(
                r"just a moment|captcha|access denied|attention required|"
                r"page not found|404\s*[-:|]|^not found$|^sign in$|^log in$",
                title, re.I):
            raise ValueError("Response requires editorial review")
        asset = "responses/" + hashlib.sha256((course_id + ":" + project["id"]).encode()).hexdigest() + ".body"
        path = output / asset
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_bytes(downloaded.body)
        receipt.update(accessStatus="accessed", accessedAt=downloaded.accessed_at,
                       observedTitle=title, sha256=digest, bodyAsset=asset,
                       finalUrl=downloaded.url, redirects=downloaded.redirects,
                       route=downloaded.route)
    except HTTPError as error:
        receipt["error"] = "HTTP " + str(error.code)
        error.close()
    except Exception as error:
        # Exceptions from a proxy must never leak credentials or configuration.
        receipt["error"] = "Consultation non aboutie : " + type(error).__name__
    return receipt


def validate_receipt(receipt, evidence_root):
    project_key(receipt["courseId"], {"id": receipt["projectId"], "url": receipt["url"]})
    timestamp(receipt["accessedAt"])
    if receipt["accessStatus"] not in {"accessed", "unavailable"}:
        raise ValueError("Unknown project consultation status")
    if receipt["accessStatus"] == "unavailable":
        if not receipt.get("error") or receipt.get("sha256") or receipt.get("bodyAsset"):
            raise ValueError("Failed consultation cannot claim response evidence")
        return
    asset = receipt.get("bodyAsset", "")
    if not re.fullmatch(r"responses/[a-f0-9]{64}\.body", asset):
        raise ValueError("Unsafe consultation evidence path")
    expected_asset = "responses/" + hashlib.sha256(
        (receipt["courseId"] + ":" + receipt["projectId"]).encode()).hexdigest() + ".body"
    if asset != expected_asset:
        raise ValueError("Consultation evidence belongs to another project")
    base = Path(evidence_root).resolve()
    path = (base / asset).resolve()
    if not path.is_relative_to(base):
        raise ValueError("Consultation evidence escapes its directory")
    if (not isinstance(receipt.get("observedTitle"), str) or not receipt["observedTitle"].strip()
            or not DIGEST.fullmatch(receipt.get("sha256", "")) or receipt.get("error") is not None):
        raise ValueError("Successful consultation lacks title or digest")
    if hashlib.sha256(path.read_bytes()).hexdigest() != receipt["sha256"]:
        raise ValueError("Consultation evidence was altered")


def merge_receipts(index, bundle, evidence_root):
    """Return a new index; fail closed on mismatched, duplicate or stale receipts."""
    if bundle.get("schemaVersion") != 1 or bundle.get("publishable") is not True:
        raise ValueError("Consultations are not ready for integration")
    projects = published_projects(index)
    receipts = {}
    for receipt in bundle["receipts"]:
        validate_receipt(receipt, evidence_root)
        identity = receipt["courseId"], receipt["projectId"]
        if identity in receipts:
            raise ValueError("Duplicate consultation receipt")
        original = projects.get(identity)
        if original is None or original[0][2] != receipt["url"]:
            raise ValueError("Consultation no longer matches its published project")
        previous = original[1].get("accessedAt")
        if previous is not None and timestamp(previous) > timestamp(receipt["accessedAt"]):
            raise ValueError("Consultation would replace a more recent receipt")
        receipts[identity] = receipt
    result = deepcopy(index)
    for course in result["courses"]:
        rows = [*course.get("projects", []),
                *(project for stage in course.get("stages", []) for project in stage.get("projects", []))]
        for project in rows:
            receipt = receipts.get((course["id"], project["id"]))
            if receipt:
                if project.get("url") != receipt["url"]:
                    raise ValueError("Stage project disagrees with its public URL")
                previous = project.get("accessedAt")
                if previous is not None and timestamp(previous) > timestamp(receipt["accessedAt"]):
                    raise ValueError("Consultation would replace a more recent stage receipt")
                project.update({field: receipt.get(field) for field in RECEIPT_FIELDS})
    return result


def run(index_path, output, requested=None, *, workers=3, downloader=fetch):
    output = Path(output)
    if output.exists():
        raise ValueError("Use a new evidence directory")
    before = published_projects(load(index_path))
    if requested:
        missing = set(requested) - before.keys()
        if missing:
            raise ValueError("Requested project is not published")
        selected = [before[key] for key in requested]
    else:
        selected = [row for row in before.values() if needs_consultation(row[1])]
    for key, _ in selected:
        validate_destination(key[2], {urlsplit(key[2]).hostname})
    output.mkdir(parents=True)
    with ThreadPoolExecutor(max_workers=workers) as pool:
        receipts = list(pool.map(lambda row: probe(row[0][0], row[1], output, downloader=downloader), selected))
    after = published_projects(load(index_path))
    stable = all(identity in after and after[identity][0] == key
                 for key, _ in selected for identity in [key[:2]])
    bundle = {"schemaVersion": 1, "generatedAt": datetime.now(timezone.utc).isoformat(),
              "policy": POLICY, "publishable": stable, "receipts": receipts}
    (output / "consultations.json").write_text(json.dumps(bundle, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    return bundle


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--index", type=Path, default=ROOT / "app/assets/manuals/index.json")
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--project", action="append", help="Existing courseId:projectId; repeatable")
    parser.add_argument("--workers", type=int, choices=range(1, 6), default=3)
    args = parser.parse_args()
    requested = []
    for value in args.project or []:
        parts = value.split(":")
        if len(parts) != 2:
            parser.error("--project requires courseId:projectId")
        requested.append(tuple(parts))
    if len(set(requested)) != len(requested):
        parser.error("--project cannot repeat an identity")
    result = run(args.index, args.output, requested, workers=args.workers)
    print(json.dumps({"receipts": len(result["receipts"]), "publishable": result["publishable"],
                      "accessed": sum(row["accessStatus"] == "accessed" for row in result["receipts"])}, ensure_ascii=False))
    return 0 if result["publishable"] and all(row["accessStatus"] == "accessed" for row in result["receipts"]) else 2


if __name__ == "__main__":
    raise SystemExit(main())
