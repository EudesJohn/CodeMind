"""Regression checks for project receipts, notebook identity and real evidence."""
from copy import deepcopy
from datetime import datetime, timezone
import hashlib
import json
from pathlib import Path
import tempfile
from types import SimpleNamespace
import unittest
from unittest.mock import patch
from urllib.error import HTTPError

import recheck_project_sources as checker


TEMP_ROOT = Path(tempfile.gettempdir()) / "opencode"


class ProjectConsultationsTest(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory(dir=TEMP_ROOT if TEMP_ROOT.is_dir() else None)
        self.addCleanup(self.temp.cleanup)
        self.folder = Path(self.temp.name)
        self.project = {"id": "first-app", "url": "https://docs.example.org/tutorial",
                        "scope": "https://docs.example.org/archive/tutorial",
                        "until": "https://docs.example.org/archive/next",
                        "requires": ["dart"], "review": {"executionStatus": "not_run"},
                        "accessStatus": "unavailable", "accessedAt": None,
                        "error": "Aucune copie de consultation locale disponible."}
        self.index = {"courses": [{"id": "flutter", "projects": [deepcopy(self.project)],
                                  "stages": [{"id": "projects", "projects": [deepcopy(self.project)]}]}]}

    def download(self, url, hosts, *, require_proxy):
        self.assertEqual(hosts, {"docs.example.org"})
        self.assertTrue(require_proxy)
        body = b"<html><title>Build &amp; test</title><main>Original instructions</main></html>"
        return SimpleNamespace(body=body, sha256=hashlib.sha256(body).hexdigest(),
                               content_type="text/html", charset="utf-8", url=url,
                               accessed_at="2026-12-07T12:00:00+00:00", redirects=[], route="configured_proxy")

    def bundle(self):
        receipt = checker.probe("flutter", self.project, self.folder, downloader=self.download)
        return {"schemaVersion": 1, "publishable": True, "receipts": [receipt]}

    def test_fresh_receipts_preserve_notebook_identity_scopes_and_production_status(self):
        before = deepcopy(self.index)
        merged = checker.merge_receipts(self.index, self.bundle(), self.folder)
        self.assertEqual(self.index, before)
        course = merged["courses"][0]
        for project in [course["projects"][0], course["stages"][0]["projects"][0]]:
            self.assertEqual(project["id"], self.project["id"])
            self.assertEqual(project["scope"], self.project["scope"])
            self.assertEqual(project["until"], self.project["until"])
            self.assertEqual(project["requires"], ["dart"])
            self.assertEqual(project["review"], {"executionStatus": "not_run"})
            self.assertEqual(project["observedTitle"], "Build & test")
            self.assertEqual(project["accessStatus"], "accessed")
            self.assertIsNone(project["error"])

    def test_response_bytes_must_still_match_the_receipt(self):
        bundle = self.bundle()
        (self.folder / bundle["receipts"][0]["bodyAsset"]).write_bytes(b"altered response")
        with self.assertRaisesRegex(ValueError, "altered"):
            checker.merge_receipts(self.index, bundle, self.folder)

    def test_changed_url_unknown_project_duplicate_and_newer_receipt_are_refused(self):
        bundle = self.bundle()
        for mutation in ("url", "id", "duplicate", "newer", "newer-stage", "stage", "unpublishable"):
            with self.subTest(mutation=mutation):
                index, delivery = deepcopy(self.index), deepcopy(bundle)
                if mutation == "url":
                    index["courses"][0]["projects"][0]["url"] += "/different"
                elif mutation == "id":
                    delivery["receipts"][0]["projectId"] = "another-project"
                elif mutation == "duplicate":
                    delivery["receipts"] *= 2
                elif mutation == "newer":
                    index["courses"][0]["projects"][0]["accessedAt"] = "2026-12-08T12:00:00+00:00"
                elif mutation == "newer-stage":
                    index["courses"][0]["stages"][0]["projects"][0]["accessedAt"] = "2026-12-08T12:00:00+00:00"
                elif mutation == "stage":
                    index["courses"][0]["stages"][0]["projects"][0]["url"] += "/different"
                else:
                    delivery["publishable"] = False
                with self.assertRaises(ValueError):
                    checker.merge_receipts(index, delivery, self.folder)

    def test_missing_local_cache_is_not_a_valid_dated_success(self):
        self.assertTrue(checker.needs_consultation(self.project))
        for date in (None, "not a date", "2026-12-07T12:00:00"):
            with self.subTest(date=date):
                project = {**self.project, "accessStatus": "accessed", "sha256": "a" * 64, "accessedAt": date}
                self.assertTrue(checker.needs_consultation(project))
        project["accessedAt"] = "2026-12-07T12:00:00Z"
        self.assertFalse(checker.needs_consultation(project))

    def test_http_error_is_dated_and_proxy_errors_never_leak_credentials(self):
        for exception, message in [(HTTPError(self.project["url"], 404, "Not Found", {}, None), "HTTP 404"),
                                   (OSError("https://user:secret@proxy.internal"), "Consultation non aboutie : OSError")]:
            with self.subTest(exception=type(exception).__name__):
                def fail(*args, **kwargs):
                    raise exception
                receipt = checker.probe("flutter", self.project, self.folder, downloader=fail)
                checker.validate_receipt(receipt, self.folder)
                self.assertEqual(receipt["accessStatus"], "unavailable")
                self.assertEqual(receipt["error"], message)
                self.assertNotIn("secret", json.dumps(receipt))
                self.assertLessEqual(checker.timestamp(receipt["accessedAt"]), datetime.now(timezone.utc))

    def test_captcha_and_non_html_responses_are_not_successful_consultations(self):
        for kind in ("captcha", "soft-404", "login", "non-html", "empty", "bad-hash"):
            with self.subTest(kind=kind):
                def download(*args, **kwargs):
                    data = self.download(*args, **kwargs)
                    if kind == "captcha":
                        data.body = b"<title>Just a moment...</title>"
                        data.sha256 = hashlib.sha256(data.body).hexdigest()
                    elif kind in {"soft-404", "login"}:
                        data.body = b"<title>Page not found</title>" if kind == "soft-404" else b"<title>Sign in</title>"
                        data.sha256 = hashlib.sha256(data.body).hexdigest()
                    elif kind == "non-html":
                        data.content_type = "application/json"
                    elif kind == "empty":
                        data.body = b" "
                    else:
                        data.sha256 = "0" * 64
                    return data
                receipt = checker.probe("flutter", self.project, self.folder, downloader=download)
                checker.validate_receipt(receipt, self.folder)
                self.assertEqual(receipt["accessStatus"], "unavailable")
                self.assertIsNone(receipt["sha256"])

    def test_unknown_selection_writes_nothing_and_drift_prevents_integration(self):
        path = self.folder / "index.json"
        path.write_text(json.dumps(self.index), encoding="utf-8")
        output = self.folder / "consultation"
        with self.assertRaises(ValueError):
            checker.run(path, output, [("flutter", "absent")])
        self.assertFalse(output.exists())

        def changing_download(*args, **kwargs):
            data = self.download(*args, **kwargs)
            changed = deepcopy(self.index)
            changed["courses"][0]["projects"][0]["url"] += "/changed"
            path.write_text(json.dumps(changed), encoding="utf-8")
            return data

        with patch.object(checker, "validate_destination"):
            bundle = checker.run(path, output, downloader=changing_download, workers=1)
        self.assertFalse(bundle["publishable"])
        self.assertTrue((output / "consultations.json").is_file())
        with self.assertRaisesRegex(ValueError, "not ready"):
            checker.merge_receipts(self.index, bundle, output)

    def test_evidence_traversal_and_undated_receipts_are_refused(self):
        for field, value in [("bodyAsset", "../other.body"), ("accessedAt", None),
                             ("bodyAsset", "responses/" + "0" * 64 + ".body"),
                             ("accessedAt", "2026-12-07T12:00:00")]:
            bundle = self.bundle()
            bundle["receipts"][0][field] = value
            with self.subTest(field=field, value=value), self.assertRaises(ValueError):
                checker.merge_receipts(self.index, bundle, self.folder)


if __name__ == "__main__":
    unittest.main()
