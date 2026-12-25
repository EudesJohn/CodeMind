"""Regressions for checking each exported Python source field independently."""
from __future__ import annotations

import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest

from check_foundation_examples import check


class SourceFieldTests(unittest.TestCase):
    def topic(self, **fields):
        return {"id": "python-field-fixture", "language": "Python", **fields}

    def result(self, **fields):
        return check([{"topics": [self.topic(**fields)]}])

    def test_valid_starter_does_not_hide_invalid_example(self):
        result = self.result(example="def :", starter="print(123)")
        self.assertTrue(result["failures"], "An invalid example must fail even with a valid starter")
        self.assertEqual({row["field"] for row in result["failures"]}, {"example"})
        self.assertEqual(result["failures"][0]["id"], "python-field-fixture")
        self.assertEqual(result["failures"][0]["line"], 1)
        self.assertEqual(result["pythonSyntaxChecked"], 0)

    def test_valid_example_does_not_hide_invalid_starter(self):
        result = self.result(example="print(123)", starter="def :")
        self.assertTrue(result["failures"])
        self.assertEqual({row["field"] for row in result["failures"]}, {"starter"})

    def test_both_invalid_fields_are_reported(self):
        result = self.result(example="def :", starter="if :")
        self.assertEqual({row["field"] for row in result["failures"]}, {"example", "starter"})
        self.assertEqual(len(result["failures"]), 2)

    def test_distinct_valid_fields_count_one_topic_and_represent_both_fields(self):
        result = self.result(example="print(123)", starter="print(456)")
        self.assertEqual(result["failures"], [])
        self.assertEqual(result["pythonSyntaxChecked"], 1)
        self.assertEqual([row["field"] for row in result["fieldChecks"]], ["example", "starter"])
        self.assertTrue(all(row["syntax"] == "passed" for row in result["fieldChecks"]))

    def test_identical_fields_still_represent_both_fields_without_inflating_topic_count(self):
        result = self.result(example="print(123)", starter="print(123)")
        self.assertEqual(result["failures"], [])
        self.assertEqual(result["pythonSyntaxChecked"], 1)
        self.assertEqual({row["field"] for row in result["fieldChecks"]}, {"example", "starter"})

    def test_nonempty_starter_is_checked_when_example_is_empty_or_missing(self):
        for fields in ({"example": " \n", "starter": "def :"}, {"starter": "def :"}):
            with self.subTest(fields=fields):
                result = self.result(**fields)
                self.assertTrue(result["failures"], "A starter-only topic must not be skipped")
                self.assertEqual(result["failures"][0]["field"], "starter")

    def test_whitespace_only_fields_are_skipped(self):
        result = self.result(example=" \n", starter="\t")
        self.assertEqual(result["pythonSyntaxChecked"], 0)
        self.assertEqual(result["failures"], [])
        self.assertEqual(result["fieldChecks"], [])

    def test_missing_or_whitespace_only_starter_does_not_hide_example(self):
        for fields in ({"example": "def :"}, {"example": "def :", "starter": " \n"}):
            with self.subTest(fields=fields):
                result = self.result(**fields)
                self.assertEqual(result["failures"][0]["field"], "example")

    def test_other_language_is_not_counted_as_python(self):
        result = check([{"topics": [{"id": "js", "language": "JavaScript", "example": "const x = 1;"}]}])
        self.assertEqual(result["pythonSyntaxChecked"], 0)
        self.assertEqual(result["failures"], [])
        self.assertEqual(result["fieldChecks"], [])

    def test_real_export_file_cli_rejects_hidden_error_and_writes_field_report(self):
        temporary_root = Path(os.environ.get("LOCALAPPDATA", tempfile.gettempdir())) / "Temp/opencode"
        temporary_root.mkdir(parents=True, exist_ok=True)
        with tempfile.TemporaryDirectory(prefix="foundation-python-fields-", dir=temporary_root) as temporary:
            directory = Path(temporary)
            source = directory / "export.json"
            report = directory / "report.json"
            source.write_text(json.dumps([{"topics": [self.topic(example="def :", starter="print(123)")]}]), encoding="utf-8")
            command = [sys.executable, "-B", "-X", "utf8", str(Path(__file__).with_name("check_foundation_examples.py")),
                       str(source), "--report", str(report)]
            process = subprocess.run(command, capture_output=True, text=True, encoding="utf-8", timeout=30)
            self.assertEqual(process.returncode, 1, process.stdout + process.stderr)
            self.assertEqual(process.stderr, "")
            result = json.loads(process.stdout)
            self.assertEqual(json.loads(report.read_text(encoding="utf-8")), result)
            self.assertEqual(result["failures"][0]["field"], "example")


if __name__ == "__main__":
    unittest.main(verbosity=2)
