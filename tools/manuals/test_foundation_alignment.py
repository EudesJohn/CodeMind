"""Fixtures for the read-only foundation/source alignment audit."""
from __future__ import annotations

import json
import hashlib
import subprocess
import sys
from pathlib import Path
from tempfile import TemporaryDirectory
import unittest

import audit_foundation_alignment as audit


class FoundationParserTest(unittest.TestCase):
    def test_scans_raw_triplets_and_lists_without_interpolating_dollar_text(self):
        source = r'''part of 'catalog.dart';
const topics = <String, List<FoundationTopic>>{
  'demo': [
    FoundationTopic(
      id: 'introduction',
      title: 'Introduction à Café',
      example: r''' + "'''" + r'''print("$name")''' + "'''" + r''',
      documentTopics: [
        r''' + "'''" + r'''manual-demo: Café — démarrage''' + "'''" + r''',
        'manual-demo: L\'été',
        'manuel_interne: notes',
      ],
    ),
    // FoundationTopic(id: 'not-real', title: 'Ignored', documentTopics: []),
  ],
};
'''
        parsed = audit.parse_foundation_text(source, "fixture.dart")

        self.assertEqual(len(parsed), 1)
        topic = parsed[0]
        self.assertEqual(topic.course_id, "demo")
        self.assertEqual(topic.topic_id, "introduction")
        self.assertEqual(topic.title, "Introduction à Café")
        self.assertEqual(
            topic.document_topics,
            ["manual-demo: Café — démarrage", "manual-demo: L'été", "manuel_interne: notes"],
        )

    def test_nested_string_literals_do_not_become_source_anchors(self):
        source = ''''  demo': [
  FoundationTopic(
    id: 'environment',
    title: 'Installer',
    example: "documentTopics: ['fake']",
    documentTopics: ['Manual title'],
  ),
]'''
        parsed = audit.parse_foundation_text(source, "fixture.dart")
        self.assertEqual(len(parsed), 1)
        self.assertEqual(parsed[0].document_topics, ["Manual title"])

    def test_adjacent_literals_nested_comments_and_unicode_escapes(self):
        source = r"""const topics = {'demo': [
          /* outer /* FoundationTopic(id: 'fake') */ still comment */
          FoundationTopic(id: 'intro' 'duction', title: '\u00c9crire',
            documentTopics: const ['manual-demo: ' r'$literal', 'L\'\u00e9t\u00e9']),
        ]};"""
        topic = audit.parse_foundation_text(source, "fixture.dart")[0]
        self.assertEqual(topic.topic_id, "introduction")
        self.assertEqual(topic.title, "Écrire")
        self.assertEqual(topic.document_topics, ["manual-demo: $literal", "L'été"])

    def test_computed_anchor_lists_are_rejected_instead_of_silently_ignored(self):
        with self.assertRaises(ValueError):
            audit.parse_foundation_text(
                "const topics = {'demo': [FoundationTopic(id: 'x', title: 'X', documentTopics: makeAnchors())]};",
                "fixture.dart",
            )

    def test_delimiter_strings_are_data_inside_fields_and_lists(self):
        source = "const t = {'demo': [FoundationTopic(id: 'x', title: '(', example: ')', documentTopics: ['[', ',', ']'])]};"
        topic = audit.parse_foundation_text(source, "fixture.dart")[0]
        self.assertEqual(topic.title, "(")
        self.assertEqual(topic.document_topics, ["[", ",", "]"])


class FoundationAlignmentTest(unittest.TestCase):
    def setUp(self):
        temporary = TemporaryDirectory()
        self.addCleanup(temporary.cleanup)
        self.root = Path(temporary.name)
        self.write(
            "app/lib/data/foundations_languages.dart",
            """const topics = {
  'demo': [
    FoundationTopic(id: 'introduction', title: 'Introduction', documentTopics: [
      'manual-demo: Exact chapter',
      'manual-demo: Cafe basics',
      'demo-pdf/variables',
      'professional_languages: internal teaching note',
      'manual-demo: $literal is not interpolated',
    ]),
    FoundationTopic(id: 'environment', title: 'Environment setup', documentTopics: []),
    FoundationTopic(id: 'variables', title: 'Variables', documentTopics: ['manual-demo: Exact chapter']),
  ],
};
""",
        )
        self.write(
            "app/assets/manuals/index.json",
            {
                "schemaVersion": 1,
                "courses": [{"id": "demo", "sources": ["manual-demo"]}],
                "sources": [
                    {
                        "id": "manual-demo",
                        "title": "Demo manual",
                        "offline": True,
                        "coverage": "snapshot",
                        "sections": [
                            {"id": "section-exact", "title": "Exact chapter", "url": "https://example.test/exact"},
                            {"id": "section-normalized", "title": "Café basics", "url": "https://example.test/cafe"},
                            {"id": "section-normalized-duplicate", "title": "Cafe basics", "url": "https://example.test/cafe-duplicate"},
                        ],
                    }
                ],
            },
        )
        self.write(
            "app/assets/manuals/manual-demo.json",
            {
                "schemaVersion": 1,
                "id": "manual-demo",
                "sections": [
                    {"id": "section-exact", "title": "Exact chapter"},
                    {"id": "section-normalized", "title": "Café basics"},
                    {"id": "section-normalized-duplicate", "title": "Cafe basics"},
                ],
            },
        )
        self.write(
            "app/assets/documentary/course_documents.json",
            {
                "schemaVersion": 1,
                "documents": [
                    {
                        "id": "demo-pdf",
                        "title": "Demo supplied PDF",
                        "courseIds": ["demo"],
                        "chapters": [
                            {"id": "variables", "title": "Variables", "page": 4}
                        ],
                    }
                ],
            },
        )

    def write(self, relative, value):
        path = self.root / relative
        path.parent.mkdir(parents=True, exist_ok=True)
        if isinstance(value, str):
            path.write_text(value, encoding="utf-8")
        else:
            path.write_text(json.dumps(value, ensure_ascii=False), encoding="utf-8")

    def test_exact_normalized_pdf_legacy_and_unresolved_are_distinct(self):
        report = audit.audit(self.root)
        course = report["courses"][0]
        topic = course["topics"][0]
        self.assertEqual(
            [anchor["status"] for anchor in topic["anchors"]],
            ["exact", "normalized_substring", "exact", "internal_legacy_only", "unresolved"],
        )
        self.assertEqual(topic["anchors"][0]["matches"][0]["title"], "Exact chapter")
        self.assertEqual(len(topic["anchors"][1]["matches"]), 1)
        self.assertEqual(topic["anchors"][2]["matches"][0]["kind"], "supplied_pdf_chapter")
        self.assertTrue(topic["has_gap"])
        self.assertTrue(course["introduction_exists"])
        self.assertTrue(course["environment_exists"])

    def test_missing_anchor_is_a_gap_and_repeated_title_does_not_duplicate_match(self):
        report = audit.audit(self.root)
        course = report["courses"][0]
        environment = next(row for row in course["topics"] if row["topic_id"] == "environment")
        self.assertEqual(environment["anchors"], [])
        self.assertTrue(environment["has_gap"])

        topic = course["topics"][0]
        normalized_anchor = topic["anchors"][1]
        self.assertEqual(len(normalized_anchor["matches"]), 1)

    def test_title_matches_are_explicitly_not_pedagogical_validation(self):
        report = audit.audit(self.root)
        self.assertFalse(report["humanReview"])
        self.assertIn("not pedagogical validation", report["interpretation"])
        self.assertEqual(report["summary"]["courses"], 1)
        self.assertEqual(report["summary"]["courses_with_gaps"], 1)

    def test_external_urls_are_not_mistaken_for_supplied_pdf_chapters(self):
        index = json.loads((self.root / audit.MANUAL_INDEX).read_text(encoding="utf-8"))
        documents = json.loads((self.root / audit.PDF_INDEX).read_text(encoding="utf-8"))
        evidence = audit.Evidence(self.root, index, documents)
        for anchor in (
            "https://docs.example.org/language/arrays.html#arrays",
            "Documentation: conditions if/else — https://docs.example.org/guide/",
        ):
            with self.subTest(anchor=anchor):
                result = evidence.resolve(anchor, "demo")
                self.assertEqual(result["status"], "external_reference")
                self.assertFalse(result["integrity_error"])
                self.assertFalse(result["pedagogical_validation"])
                self.assertFalse(result["matches"][0]["passage_verified"])

        prose = evidence.resolve("manual-demo: Chapter about if/else", "demo")
        self.assertEqual(prose["status"], "unresolved")
        self.assertFalse(prose["integrity_error"])

    def test_url_match_requires_the_exact_local_passage_and_its_verified_blocks(self):
        manual_path = "app/assets/manuals/manual-demo.json"
        original = "https://docs.example.org/guide/arrays.html#indices"
        self.write(manual_path, {
            "schemaVersion": 1, "id": "manual-demo", "sections": [
                {"id": "arrays", "title": "Indices", "url": original,
                 "blocks": [{"kind": "text", "text": "Arrays start at zero."}]},
            ],
        })
        index = json.loads((self.root / audit.MANUAL_INDEX).read_text(encoding="utf-8"))
        documents = json.loads((self.root / audit.PDF_INDEX).read_text(encoding="utf-8"))
        evidence = audit.Evidence(self.root, index, documents)
        result = evidence.resolve(original, "demo")
        self.assertEqual(result["status"], "exact")
        self.assertEqual(result["matches"][0]["id"], "arrays")
        self.assertTrue(result["matches"][0]["passage_verified"])
        absent = evidence.resolve(original.replace("#indices", "#missing"), "demo")
        self.assertEqual(absent["status"], "external_reference")
        foreign = evidence.resolve(original, "different-course")
        self.assertEqual(foreign["status"], "external_reference")

    def test_normalized_duplicates_keep_their_distinct_ids_as_candidates(self):
        anchor = audit.audit(self.root)["courses"][0]["topics"][0]["anchors"][1]
        self.assertEqual(anchor["status"], "normalized_substring")
        self.assertEqual(
            {row["id"] for row in anchor["matches"][0]["candidates"]},
            {"section-normalized", "section-normalized-duplicate"},
        )
        self.assertFalse(anchor["pedagogical_validation"])

    def write_pdf_reading(self):
        part = {"schemaVersion": 1, "documentId": "demo-pdf", "pages": [
            {"number": 4, "id": "demo-pdf-p0004", "text": "Variables: a name receives a value."}
        ]}
        asset = "assets/documentary/course_documents/demo-pdf-001.json"
        self.write("app/" + asset, part)
        digest = hashlib.sha256((self.root / ("app/" + asset)).read_bytes()).hexdigest()
        mapping = json.loads((self.root / audit.PDF_INDEX).read_text(encoding="utf-8"))
        mapping["documents"][0].update(pageCount=4, parts=[
            {"asset": asset, "sha256": digest, "firstPage": 4, "lastPage": 4}
        ])
        self.write(audit.PDF_INDEX, mapping)
        return asset

    def test_compound_page_anchor_checks_every_reference_and_physical_page(self):
        self.write_pdf_reading()
        index = json.loads((self.root / audit.MANUAL_INDEX).read_text(encoding="utf-8"))
        documents = json.loads((self.root / audit.PDF_INDEX).read_text(encoding="utf-8"))
        evidence = audit.Evidence(self.root, index, documents)
        valid = evidence.resolve("demo-pdf-p0004: variables", "demo")
        self.assertEqual(valid["status"], "exact")
        self.assertTrue(valid["matches"][0]["passage_verified"])
        broken = evidence.resolve("demo-pdf-p0004; demo-pdf-p0005: variables", "demo")
        self.assertEqual(broken["status"], "unresolved")
        self.assertIn("out of range", broken["reason"])
        without_separator = evidence.resolve("demo-pdf-p0004 and demo-pdf-p0005", "demo")
        self.assertEqual(without_separator["status"], "unresolved")
        self.assertIn("out of range", without_separator["reason"])
        description = evidence.resolve("demo-pdf-p0004: Quantum gravity", "demo")
        self.assertEqual(description["status"], "exact")
        self.assertFalse(description["pedagogical_validation"])
        missing = evidence.resolve("demo-pdf/unknown", "demo")
        self.assertEqual(missing["status"], "unresolved")
        self.assertIn("Unknown PDF chapter", missing["reason"])

    def test_pdf_part_tampering_is_an_integrity_error(self):
        asset = self.write_pdf_reading()
        self.write("app/" + asset, {"schemaVersion": 1, "documentId": "demo-pdf", "pages": []})
        report = audit.audit(self.root)
        anchor = report["courses"][0]["topics"][0]["anchors"][2]
        self.assertEqual(anchor["status"], "unresolved")
        self.assertTrue(anchor["integrity_error"])
        self.assertIn("SHA-256 mismatch", report["errors"][0]["message"])

    def test_indexed_manual_section_without_its_passage_is_not_exact(self):
        asset = "assets/manuals/parts/manual-demo-001.json"
        self.write("app/" + asset, {"sections": [{"id": "other", "blocks": [{"kind": "text", "text": "Other"}]}]})
        self.write("app/assets/manuals/manual-demo.json", {
            "schemaVersion": 2, "id": "manual-demo",
            "sections": [{"id": "section-exact", "title": "Exact chapter", "part": asset}],
            "parts": [{"asset": asset, "sha256": hashlib.sha256((self.root / ("app/" + asset)).read_bytes()).hexdigest()}],
        })
        anchor = audit.audit(self.root)["courses"][0]["topics"][0]["anchors"][0]
        self.assertEqual(anchor["status"], "unresolved")
        self.assertIn("passage absent", anchor["reason"])

    def test_audit_does_not_write_or_treat_unknown_course_as_success(self):
        before = {path: path.read_bytes() for path in self.root.rglob("*") if path.is_file()}
        report = audit.audit(self.root, course_ids=["missing"])
        self.assertTrue(report["errors"])
        self.assertEqual(report["summary"]["courses"], 0)
        self.assertEqual(before, {path: path.read_bytes() for path in self.root.rglob("*") if path.is_file()})

    def test_preview_headings_without_ids_do_not_replace_local_section_records(self):
        index = json.loads((self.root / audit.MANUAL_INDEX).read_text(encoding="utf-8"))
        index["sources"][0]["sections"] = [{"title": "Preview only", "url": "https://example.test/preview"}]
        self.write(audit.MANUAL_INDEX, index)
        report = audit.audit(self.root)
        self.assertEqual(report["errors"], [])
        self.assertEqual(report["courses"][0]["topics"][0]["anchors"][0]["status"], "exact")

    def test_stable_manual_id_requires_the_exact_id_and_local_blocks(self):
        stable_id = "manual-demo-" + "a" * 20
        asset = "assets/manuals/parts/manual-demo-001.json"
        self.write("app/" + asset, {"schemaVersion": 1, "sections": [
            {"id": stable_id, "blocks": [{"kind": "text", "text": "A real local passage"}]}
        ]})
        self.write("app/assets/manuals/manual-demo.json", {
            "schemaVersion": 2, "id": "manual-demo",
            "sections": [{"id": stable_id, "title": "Exact chapter", "part": asset}],
            "parts": [{"asset": asset, "sha256": hashlib.sha256((self.root / ("app/" + asset)).read_bytes()).hexdigest()}],
        })
        index = json.loads((self.root / audit.MANUAL_INDEX).read_text(encoding="utf-8"))
        documents = json.loads((self.root / audit.PDF_INDEX).read_text(encoding="utf-8"))
        evidence = audit.Evidence(self.root, index, documents)
        actual = evidence.resolve(stable_id, "demo")
        self.assertEqual(actual["status"], "exact")
        self.assertTrue(actual["matches"][0]["passage_verified"])
        missing = evidence.resolve("manual-demo-" + "b" * 20, "demo")
        self.assertEqual(missing["status"], "unresolved")
        self.assertEqual(missing["matches"], [])

    def test_cli_exits_nonzero_for_gaps_and_for_input_errors(self):
        command = [sys.executable, "-B", "-X", "utf8", str(Path(audit.__file__).resolve()), "--root", str(self.root), "--json"]
        gaps = subprocess.run(command, capture_output=True, text=True, encoding="utf-8", check=False)
        self.assertEqual(gaps.returncode, 1, gaps.stderr)
        self.assertFalse(json.loads(gaps.stdout)["humanReview"])
        broken = subprocess.run(command + ["--course", "unknown"], capture_output=True, text=True, encoding="utf-8", check=False)
        self.assertEqual(broken.returncode, 2, broken.stderr)

    def test_exported_metadata_can_be_audited_without_a_dart_execution(self):
        source = self.root / "app/lib/data/foundations_languages.dart"
        topics = audit.parse_foundation_text(source.read_text(encoding="utf-8"), str(source))
        self.write("export.json", [{"id": "demo", "topics": [
            {"id": "demo-zero-" + topic.topic_id, "title": topic.title, "documentTopics": topic.document_topics}
            for topic in topics
        ]}])
        native = audit.audit(self.root)
        exported = audit.audit(self.root, foundation_export=self.root / "export.json")
        self.assertEqual(native["summary"], exported["summary"])
        self.assertEqual(exported["errors"], [])


if __name__ == "__main__":
    unittest.main()
