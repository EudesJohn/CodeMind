"""Negative controls for the external foundation verifier.

Real subprocesses test failure handling. Java controls use the actual JDK if
available. These controls are not counted as successful foundation examples.
"""
from __future__ import annotations

import json
from contextlib import redirect_stdout
import io
from pathlib import Path
import shutil
import sys
import tempfile
import unittest
from unittest.mock import patch

import check_external_foundations as checker
import check_progression_examples as progression_checker


class ProgressionProjectControls(unittest.TestCase):
    def test_go_file_split_retains_exact_exported_bytes(self):
        example = "// Fichier main.go\npackage main\nfunc main() {}\n\n// Fichier main_test.go\npackage main\n"
        files = progression_checker.split_go_example(example)
        self.assertEqual("".join(files.values()), example)
        self.assertEqual(set(files), {"main.go", "main_test.go"})
        with self.assertRaises(ValueError):
            progression_checker.split_go_example(example.replace("// Fichier main_test.go", "// renamed.go"))

    def test_go_success_without_named_tests_is_rejected(self):
        command = {"exitCode": 0, "stderr": "", "stdout": json.dumps({"Action": "pass", "Package": "p"})}
        self.assertFalse(progression_checker.go_test_verdict(command)[0])

    def test_go_skipped_or_unexpected_test_is_rejected(self):
        for name, action in (("TestPrix", "skip"), ("TestOther", "pass")):
            events = [{"Action": "run", "Test": name}, {"Action": action, "Test": name}, {"Action": "pass"}]
            command = {"exitCode": 0, "stderr": "", "stdout": "\n".join(json.dumps(e) for e in events)}
            self.assertFalse(progression_checker.go_test_verdict(command)[0])

    def test_missing_go_test_executable_cannot_be_an_intentional_failure(self):
        command = {"exitCode": None, "launchError": "OSError", "stdout": "", "stderr": "blocked"}
        self.assertFalse(progression_checker.go_test_verdict(command, intentional_failure=True)[0])


class VerdictTests(unittest.TestCase):
    def setUp(self):
        self.directory = checker.TEMP_ROOT / "external-foundations-negative-controls"
        self.directory.mkdir(parents=True, exist_ok=True)

    def process(self, code, timeout=5):
        return checker.run_command([sys.executable, "-c", code], self.directory, timeout)

    def test_exact_stdout_accepts_real_process(self):
        result = self.process('print("12")')
        self.assertEqual(checker.output_verdict(result, "12\n"), (True, "exact_stdout_match"))

    def test_wrong_stdout_is_rejected(self):
        result = self.process('print("13")')
        self.assertEqual(checker.output_verdict(result, "12\n"), (False, "stdout_mismatch"))

    def test_extra_whitespace_is_rejected(self):
        result = self.process('print("12 ")')
        self.assertFalse(checker.output_verdict(result, "12\n")[0])

    def test_nonzero_exit_is_not_hidden_by_expected_stdout(self):
        result = self.process('import sys; print("12"); sys.exit(7)')
        self.assertEqual(result["exitCode"], 7)
        self.assertEqual(checker.output_verdict(result, "12\n"), (False, "nonzero_exit"))

    def test_diagnostic_is_not_hidden_by_expected_stdout(self):
        result = self.process('import sys; print("12"); print("warning", file=sys.stderr)')
        self.assertIn("warning", result["stderr"])
        self.assertEqual(checker.output_verdict(result, "12\n"), (False, "unexpected_stderr"))

    def test_timeout_preserves_partial_stdout(self):
        result = self.process('import time; print("started", flush=True); time.sleep(30)', 8)
        self.assertTrue(result["timedOut"])
        self.assertIn("started", result["stdout"])
        self.assertEqual(checker.output_verdict(result, "started\n"), (False, "timeout"))

    def test_launch_failure_is_retained(self):
        result = checker.run_command([str(self.directory / "nonexistent-compiler.exe")], self.directory)
        self.assertIsNone(result["exitCode"])
        self.assertTrue(result["stderr"])
        self.assertIn("launchError", result)

    def test_crlf_is_the_only_output_normalization(self):
        self.assertEqual(checker.normalize_output("a\r\nb\r"), "a\nb\r")

    def test_expected_rejection_requires_real_nonzero_exit_and_diagnostic(self):
        result = self.process('import sys; print("intentional diagnostic", file=sys.stderr); sys.exit(3)')
        self.assertEqual(checker.rejection_verdict(result, "intentional diagnostic"),
                         (True, "expected_rejection_observed"))
        self.assertEqual(checker.rejection_verdict(result, "different diagnostic"),
                         (False, "expected_diagnostic_missing"))

    def test_expected_rejection_cannot_accept_success(self):
        result = self.process('print("intentional diagnostic")')
        self.assertEqual(checker.rejection_verdict(result, "intentional diagnostic"),
                         (False, "expected_rejection_but_succeeded"))

    def test_expected_rejection_cannot_accept_missing_executable(self):
        result = checker.run_command([str(self.directory / "absent-tool.exe")], self.directory)
        self.assertEqual(checker.rejection_verdict(result, ".*"), (False, "rejection_not_observed"))


class CoverageTests(unittest.TestCase):
    def test_only_instructions_never_claims_verified_programs(self):
        self.assertEqual(checker.coverage_status([{"status": "instructions_not_program"}], []), ("partial", 2))

    def test_unknown_fragment_is_not_treated_as_installation_instructions(self):
        for language in ("", "HTML", "PowerShell", "SwiftUI"):
            with self.subTest(language=language):
                self.assertEqual(checker.classify("swift", {"id": "swift-zero-new-fragment", "language": language}),
                                 "unreviewed_program")

    def test_empty_export_never_becomes_success(self):
        self.assertEqual(checker.coverage_status([], []), ("partial", 2))

    def test_partial_integration_never_becomes_success(self):
        self.assertEqual(checker.coverage_status([{"status": "verified"}], [{"status": "partial"}]), ("partial", 2))

    def test_missing_language_never_becomes_global_pass(self):
        records = [{"status": "verified"}, {"status": "tool_missing"}]
        self.assertEqual(checker.coverage_status(records, []), ("partial", 2))

    def test_blocked_compiler_never_becomes_global_pass(self):
        self.assertEqual(checker.coverage_status([{"status": "toolchain_blocked"}], []), ("partial", 2))

    def test_source_mismatch_never_becomes_pass(self):
        self.assertEqual(checker.coverage_status([{"status": "source_snapshot_mismatch"}], []), ("partial", 2))

    def test_http_failure_is_not_hidden_by_cli_pass(self):
        self.assertEqual(checker.coverage_status([{"status": "verified"}], [{"status": "failed"}]), ("failed", 1))

    def test_instructions_are_distinct_from_programs(self):
        self.assertEqual(checker.classify("java", {"id": "java-zero-environment", "language": ""}), "instructions_not_program")

    def test_unknown_example_requires_reviewed_contract(self):
        self.assertEqual(checker.classify("java", {"id": "java-zero-new-example", "language": "Java"}), "unreviewed_program")

    def test_wrong_language_label_does_not_hide_known_program(self):
        self.assertEqual(checker.classify("java", {"id": "java-zero-values", "language": "PowerShell"}), "unreviewed_program")

    def test_missing_reviewed_example_does_not_pass(self):
        self.assertEqual(checker.coverage_status([{"status": "missing_snapshot_example"}], []), ("partial", 2))

    def test_html_landing_page_requires_http_execution(self):
        self.assertEqual(checker.classify("php", {"id": "php-zero-projet-local", "language": "HTML"}), "http_page")

    def test_php_library_is_verified_by_calls_in_addition_to_loading_definitions(self):
        self.assertEqual(checker.classify("php", {"id": "php-zero-validation-reutilisable", "language": "PHP"}), "php_library")


class SnapshotTests(unittest.TestCase):
    def test_literal_diagnostic_mode_preserves_examples_without_claiming_dart_execution(self):
        checker.TEMP_ROOT.mkdir(parents=True, exist_ok=True)
        with tempfile.TemporaryDirectory(prefix="external-literal-control-", dir=checker.TEMP_ROOT) as directory:
            snapshot, sources, info = checker.freeze_literal_inputs(Path(directory), ["ruby", "php"])
            self.assertEqual(info["mode"], "literal_source_extraction")
            self.assertEqual(info["commands"], [])
            self.assertIn("No Dart execution", info["runtimeClaim"])
            parsed = checker.index_snapshot(json.loads(snapshot.read_bytes()))
            for course in ("ruby", "php"):
                source = sources / ("foundations_frameworks.dart" if course == "php" else "foundations_languages.dart")
                original = checker.dart_examples(source, course)
                self.assertEqual({t["id"] for t in parsed[course]["topics"]}, set(original))
                for topic in parsed[course]["topics"]:
                    self.assertEqual(topic["example"], original[topic["id"]]["example"])
            landing = next(t for t in parsed["php"]["topics"] if t["id"] == "php-zero-projet-local")
            self.assertEqual(landing["language"], "HTML")

    def test_changed_source_with_same_expected_output_never_reaches_execution(self):
        checker.TEMP_ROOT.mkdir(parents=True, exist_ok=True)
        with tempfile.TemporaryDirectory(prefix="external-contract-control-", dir=checker.TEMP_ROOT) as directory:
            work = Path(directory)
            code = "<?php echo 'Bienvenue au club !'; // independently unreviewed replacement"
            topic = {"id": "php-zero-introduction", "title": "Fixture", "language": "PHP", "example": code}
            snapshot = work / "foundations.json"
            checker.write_json(snapshot, [{"id": "php", "topics": [topic]}])
            source = work / "foundations_frameworks.dart"
            source.write_text("  'php': [\n    FoundationTopic(\n      id: 'introduction',\n      example: r'''" + code + "''',\n    ),\n  ],\n", encoding="utf-8")
            with patch.object(checker, "find_tools", return_value=({"php": sys.executable}, {})), \
                    patch.object(checker, "execute_program", side_effect=AssertionError("Unreviewed code was executed")), \
                    redirect_stdout(io.StringIO()):
                exit_code = checker.main(["--snapshot", str(snapshot), "--sources", str(work),
                                          "--output", str(work / "run"), "--courses", "php"])
            report = json.loads((work / "run/report.json").read_bytes())
            self.assertEqual(exit_code, 2)
            self.assertTrue(report["examples"][0]["sourceParity"])
            self.assertEqual(report["examples"][0]["status"], "unreviewed_contract")
            self.assertEqual(report["integrations"], [])

    def test_exact_source_contract_rejects_changed_code_even_with_same_output(self):
        original = {"id": "ruby-zero-introduction", "example": 'puts "Bonjour Ruby"'}
        self.assertTrue(checker.reviewed_example(original))
        self.assertFalse(checker.reviewed_example({**original, "example": original["example"] + "\n# changed"}))
        self.assertFalse(checker.reviewed_example({**original, "id": "ruby-zero-unknown"}))

    def test_duplicate_course_is_rejected(self):
        course = {"id": "java", "topics": []}
        with self.assertRaisesRegex(ValueError, "Duplicate course"):
            checker.index_snapshot([course, course])

    def test_duplicate_topic_is_rejected(self):
        topic = {"id": "java-zero-values", "example": "code"}
        with self.assertRaisesRegex(ValueError, "Duplicate topic"):
            checker.index_snapshot([{"id": "java", "topics": [topic, topic]}])

    def test_unsafe_topic_path_is_rejected(self):
        with self.assertRaisesRegex(ValueError, "Invalid topic"):
            checker.index_snapshot([{"id": "java", "topics": [{"id": "../file", "example": "code"}]}])

    def test_only_new_skips_identical_examples_but_selects_changed_old_example(self):
        before = [{"id": "java-zero-values", "example": "old", "language": "Java"},
                  {"id": "java-zero-methods", "example": "same", "language": "Java"}]
        after = [{"id": "java-zero-values", "example": "new", "language": "Java"}, before[1],
                 {"id": "java-zero-instances", "example": "new", "language": "Java"}]
        selected, excluded = checker.select_topics(after, before)
        self.assertEqual([t["id"] for t in selected], ["java-zero-values", "java-zero-instances"])
        self.assertEqual([t["id"] for t in excluded], ["java-zero-methods"])

    def test_default_addition_selection_does_not_hide_unknown_new_ids(self):
        topics = [{"id": "java-zero-values", "example": "old"},
                  {"id": "java-zero-instances", "example": "new"},
                  {"id": "java-zero-future-topic", "example": "needs review"}]
        selected, excluded = checker.select_added_topics("java", topics)
        self.assertEqual([t["id"] for t in selected], ["java-zero-instances", "java-zero-future-topic"])
        self.assertEqual([t["id"] for t in excluded], ["java-zero-values"])

    def test_variant_anchor_drift_fails_instead_of_testing_unmodified_program(self):
        with self.assertRaisesRegex(ValueError, "edit anchor occurs 0 times"):
            checker.learning_variants("ruby", {"id": "ruby-zero-each-block", "example": 'puts "changed"'})

    def test_missing_dart_produces_partial_report(self):
        checker.TEMP_ROOT.mkdir(parents=True, exist_ok=True)
        with tempfile.TemporaryDirectory(prefix="external-missing-dart-", dir=checker.TEMP_ROOT) as directory:
            work = Path(directory)
            with redirect_stdout(io.StringIO()):
                code = checker.main(["--tool", f"dart={work / 'absent.exe'}", "--output", str(work / "run")])
            report = json.loads((work / "run/report.json").read_bytes())
            self.assertEqual(code, 2)
            self.assertEqual(report["inputDiagnostic"], "dart_tool_missing")
            self.assertEqual(report["examples"], [])


class LiveDartExportTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        executable = checker.find_dart()
        if not executable:
            raise unittest.SkipTest("No real Dart VM available")
        checker.TEMP_ROOT.mkdir(parents=True, exist_ok=True)
        cls.work = Path(tempfile.mkdtemp(prefix="external-live-dart-control-", dir=checker.TEMP_ROOT))
        cls.snapshot, cls.sources, cls.result = checker.export_current(cls.work, executable)

    def test_export_uses_real_dart_vm_and_stable_inputs(self):
        self.assertEqual(self.result["status"], "verified", self.result)
        self.assertEqual(self.result["changedDuringExport"], [])
        self.assertTrue(all(c["exitCode"] == 0 for c in self.result["commands"]))

    def test_exported_examples_match_the_frozen_dart_sources(self):
        courses = checker.index_snapshot(json.loads(self.snapshot.read_bytes()))
        for course in checker.COURSES:
            source = self.sources / ("foundations_frameworks.dart" if course == "php" else "foundations_languages.dart")
            frozen = checker.dart_examples(source, course)
            self.assertEqual(set(frozen), {t["id"] for t in courses[course]["topics"]})
            for topic in courses[course]["topics"]:
                self.assertEqual(frozen[topic["id"]]["example"], topic["example"])

    def test_all_available_runtime_variants_have_unambiguous_edit_anchors(self):
        courses = checker.index_snapshot(json.loads(self.snapshot.read_bytes()))
        cases = []
        for course in ("java", "kotlin", "php", "ruby"):
            for topic in courses[course]["topics"]:
                for variant in checker.learning_variants(course, topic):
                    self.assertTrue(variant["example"] != topic["example"] or variant["supportFiles"] is not None)
                    cases.append(variant)
        self.assertEqual(len(cases), 45)

    def test_default_additions_match_explicit_historical_baseline_when_available(self):
        historical = checker.EVIDENCE / "inputs/foundations.json"
        if not historical.is_file():
            self.skipTest("Optional historical evidence is absent; live export remains independent of it")
        baseline = checker.index_snapshot(json.loads(historical.read_bytes()))
        current = checker.index_snapshot(json.loads(self.snapshot.read_bytes()))
        for course in checker.COURSES:
            default, _ = checker.select_added_topics(course, current[course]["topics"])
            explicit, _ = checker.select_topics(current[course]["topics"], baseline[course]["topics"])
            self.assertEqual([t["id"] for t in default], [t["id"] for t in explicit])


class SourceReaderTests(unittest.TestCase):
    def test_current_additions_have_explicit_stdout_contracts(self):
        additions = {
            "java": ("compiler-diagnostics", "array-basics", "instances", "encapsulation", "growable-lists",
                     "handled-exceptions", "text-files"),
            "cpp": ("string-values", "vector-basics", "block-lifetime"),
            "php": ("tableaux-boucles", "projet-local", "validation-reutilisable", "tests-validation"),
            "ruby": ("string-interpolation", "each-block", "instances", "handled-exceptions", "text-files"),
            "go": ("unused-diagnostics", "slice-basics", "slice-sharing", "structures", "maps", "text-files"),
            "rust": ("mutable-borrow", "option-values", "vectors", "structures", "file-propagation"),
            "kotlin": ("list-basics", "safe-number", "data-classes", "when-values", "handled-exceptions"),
            "swift": ("array-basics", "safe-number", "structures", "enumerations", "dictionaries", "handled-errors"),
        }
        for course, keys in additions.items():
            for key in keys:
                with self.subTest(course=course, key=key):
                    self.assertIn(key, checker.EXPECTED[course])

    def test_frozen_dart_matches_every_requested_export(self):
        inputs = checker.EVIDENCE / "inputs"
        if not (inputs / "foundations.json").is_file():
            self.skipTest("Optional historical snapshot is absent; covered separately by live Dart export")
        courses = json.loads((inputs / "foundations.json").read_bytes())
        for course in courses:
            if course["id"] not in checker.COURSES:
                continue
            source = inputs / ("foundations_frameworks.dart" if course["id"] == "php" else "foundations_languages.dart")
            parsed = checker.dart_examples(source, course["id"])
            self.assertEqual(set(parsed), {topic["id"] for topic in course["topics"]})
            for topic in course["topics"]:
                self.assertEqual(parsed[topic["id"]]["example"], topic["example"], topic["id"])

    def test_unknown_dart_representation_fails_closed(self):
        checker.TEMP_ROOT.mkdir(parents=True, exist_ok=True)
        with tempfile.TemporaryDirectory(prefix="external-reader-control-", dir=checker.TEMP_ROOT) as directory:
            path = Path(directory) / "data.dart"
            path.write_text("  'java': [\n    FoundationTopic(\n      id: 'intro',\n      example: computeExample(),\n    ),\n  ],", encoding="utf-8")
            with self.assertRaisesRegex(ValueError, "Unsupported"):
                checker.dart_examples(path, "java")


class ToolFailureControls(unittest.TestCase):
    def test_windows_application_control_is_blocked_and_not_executed(self):
        checker.TEMP_ROOT.mkdir(parents=True, exist_ok=True)
        with tempfile.TemporaryDirectory(prefix="external-policy-control-", dir=checker.TEMP_ROOT) as work:
            error = OSError("Synthetic application-control regression fixture")
            error.winerror = 4551
            with patch.object(checker.subprocess, "run", side_effect=error):
                result = checker.execute_program("ruby", {"example": 'puts "12"'}, "12\n",
                                                 Path(work) / "run", {"ruby": "ruby.exe"})
            self.assertEqual(result["status"], "toolchain_blocked")
            self.assertFalse(result["executed"])
            self.assertEqual(result["commands"][0]["winError"], 4551)

    def test_zero_compiler_exit_without_artifact_is_not_a_success(self):
        checker.TEMP_ROOT.mkdir(parents=True, exist_ok=True)
        with tempfile.TemporaryDirectory(prefix="external-no-artifact-control-", dir=checker.TEMP_ROOT) as work:
            command = {"exitCode": 0, "timedOut": False, "stdout": "", "stderr": ""}
            with patch.object(checker, "run_command", return_value=command) as run:
                result = checker.execute_program("java", {"example": "public class Bonjour {}"}, "",
                                                 Path(work) / "run", {"javac": "javac.exe", "java": "java.exe"})
            self.assertEqual(result["status"], "failed")
            self.assertEqual(result["reason"], "compiler_did_not_create_artifact")
            self.assertFalse(result["executed"])
            self.assertEqual(run.call_count, 1)


class RealJavaNegativeControls(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        jbr = Path(r"C:\Program Files\Android\Android Studio\jbr\bin")
        cls.tools = {name: shutil.which(name) or str(jbr / f"{name}.exe") for name in ("java", "javac")}
        if not all(Path(path).is_file() for path in cls.tools.values()):
            raise unittest.SkipTest("No real JDK available for Java negative controls")
        checker.TEMP_ROOT.mkdir(parents=True, exist_ok=True)
        cls.work = Path(tempfile.mkdtemp(prefix="external-java-negative-controls-", dir=checker.TEMP_ROOT))
        cls.records = []

    @classmethod
    def tearDownClass(cls):
        checker.write_json(cls.work / "negative-controls.json", cls.records)
        print(f"Java negative-control evidence: {cls.work / 'negative-controls.json'}")

    def test_real_compilation_error_retains_javac_diagnostic(self):
        topic = {"example": 'public class Bonjour { public static void main(String[] args) { System.out.println("Bonjour Java") } }'}
        result = checker.execute_program("java", topic, "Bonjour Java\n", self.work / "syntax-error", self.tools)
        self.records.append({"control": "intentional_syntax_error", **result})
        self.assertEqual(result["status"], "failed")
        self.assertEqual(len(result["commands"]), 1)
        self.assertNotEqual(result["commands"][0]["exitCode"], 0)
        self.assertTrue(result["commands"][0]["stderr"])

    def test_real_wrong_output_is_rejected(self):
        topic = {"example": 'public class Bonjour { public static void main(String[] args) { System.out.println("WRONG"); } }'}
        result = checker.execute_program("java", topic, "Bonjour Java\n", self.work / "wrong-output", self.tools)
        self.records.append({"control": "intentional_wrong_output", **result})
        self.assertEqual(result["status"], "failed")
        self.assertEqual(result["reason"], "stdout_mismatch")
        self.assertEqual(result["commands"][-1]["exitCode"], 0)
        self.assertEqual(result["classMajorVersion"], 65)

    def test_real_unicode_stdout_is_utf8_when_captured_on_windows(self):
        topic = {"example": 'public class Bonjour { public static void main(String[] args) { System.out.println("Léo 東京"); } }'}
        result = checker.execute_program("java", topic, "Léo 東京\n", self.work / "unicode-output", self.tools)
        self.records.append({"control": "utf8_redirected_stdout", **result})
        self.assertEqual(result["status"], "verified", result)
        self.assertEqual(checker.normalize_output(result["commands"][-1]["stdout"]), "Léo 東京\n")

    def test_real_runtime_error_is_rejected(self):
        topic = {"example": 'public class Bonjour { public static void main(String[] args) { int[] a = {1}; System.out.println(a[2]); } }'}
        result = checker.execute_program("java", topic, "1\n", self.work / "runtime-error", self.tools)
        self.records.append({"control": "intentional_runtime_error", **result})
        self.assertEqual(result["status"], "failed")
        self.assertEqual(result["reason"], "nonzero_exit")
        self.assertIn("ArrayIndexOutOfBoundsException", result["commands"][-1]["stderr"])

    def test_file_stdout_does_not_certify_a_file_that_was_never_written(self):
        topic = {"example": 'public class Bonjour { public static void main(String[] args) { System.out.println("Carte trouvee"); } }',
                 "expectedFiles": {"notes-atelier.txt": "Carte trouvee"}}
        result = checker.execute_program("java", topic, "Carte trouvee\n", self.work / "missing-output-file", self.tools)
        self.records.append({"control": "intentional_missing_output_file", **result})
        self.assertEqual(result["status"], "failed")
        self.assertEqual(result["reason"], "file_content_mismatch")
        self.assertEqual(result["commands"][-1]["exitCode"], 0)


class RealPhpCoverageControl(unittest.TestCase):
    def test_missing_php_example_returns_partial_report_without_crashing(self):
        candidates = [Path(path) for path in (shutil.which("php"),) if path]
        candidates.extend(checker.TEMP_ROOT.glob("php-runtime-*/runtime/php.exe"))
        executable = next((path for path in candidates if path.is_file()), None)
        if executable is None:
            self.skipTest("No real PHP available for the incomplete-snapshot control")
        work = Path(tempfile.mkdtemp(prefix="external-php-missing-control-", dir=checker.TEMP_ROOT))
        source = checker.APP / "lib/data/foundations_frameworks.dart"
        introduction = checker.dart_examples(source, "php")["php-zero-introduction"]["example"]
        course = {"id": "php", "topics": [{"id": "php-zero-introduction", "title": "Introduction",
                                            "language": "PHP", "example": introduction}]}
        snapshot = work / "incomplete.json"
        checker.write_json(snapshot, [course])
        arguments = ["--snapshot", str(snapshot), "--sources", str(source.parent),
                     "--output", str(work / "run"), "--courses", "php", "--tool", f"php={executable}"]
        for name in ("java", "javac", "c", "cpp", "ruby", "go", "rust", "kotlin", "swift"):
            arguments.extend(["--tool", f"{name}={work / 'missing.exe'}"])
        with redirect_stdout(io.StringIO()):
            exit_code = checker.main(arguments)
        report = json.loads((work / "run/report.json").read_bytes())
        self.assertEqual(exit_code, 2)
        self.assertEqual(report["status"], "partial")
        self.assertEqual(report["counts"]["verified"], 1)
        self.assertEqual(report["counts"]["missing_snapshot_example"], len(checker.dart_examples(source, "php")) - 1)
        self.assertEqual(report["integrations"], [])
        print(f"PHP incomplete-snapshot evidence: {work / 'run/report.json'}")


if __name__ == "__main__":
    unittest.main(verbosity=2)
