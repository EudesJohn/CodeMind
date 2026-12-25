"""Execute the explicitly reviewed Go/Rust test workshops from a frozen input.

Go's exported example contains two named files; their exact concatenation must
equal the untouched export. Rust's source is used unchanged, both as a program
and with rustc --test. Expected names, counts and intentional failures are literal
contracts. No Cargo, package download, Flutter, global installation or PATH edit.
"""
from __future__ import annotations

import argparse
from datetime import datetime, timezone
import json
from pathlib import Path
import re
import sys

import check_external_foundations as checker

CONTRACTS = {
    "go": {"id": "go-zero-unit-tests", "sha256": "c1a4ebe9f46a4bb214e053f85c5e143ee9fbcb4aa853fad19538325f855abddb"},
    "rust": {"id": "rust-zero-unit-tests", "sha256": "36818cca7518071639b0b6ce810c6f74055c19d3f8a380c9645d53fe39154e5d"},
}
RUST_LIST = "aucun_billet: test\ntrois_billets: test\nun_billet: test\n\n3 tests, 0 benchmarks\n"
RUST_PASS = (r"\nrunning 3 tests\ntest aucun_billet \.\.\. ok\ntest trois_billets \.\.\. ok\n"
             r"test un_billet \.\.\. ok\n\ntest result: ok\. 3 passed; 0 failed; 0 ignored; "
             r"0 measured; 0 filtered out; finished in [0-9]+\.[0-9]+s\n\n")


def split_go_example(example: str) -> dict[str, str]:
    marker = "// Fichier main_test.go\n"
    if not example.startswith("// Fichier main.go\n") or example.count(marker) != 1:
        raise ValueError("Unreviewed Go file boundaries")
    position = example.index(marker)
    files = {"main.go": example[:position], "main_test.go": example[position:]}
    if any(code.count("package main\n") != 1 for code in files.values()):
        raise ValueError("Expected one package declaration per reviewed Go file")
    if "".join(files.values()) != example:
        raise ValueError("Go split changed exported source bytes")
    return files


def go_test_verdict(command: dict, *, intentional_failure: bool = False) -> tuple[bool, str]:
    if command.get("launchError") or command.get("timedOut") or command.get("exitCode") is None:
        return False, "go_tests_not_observed"
    if command.get("stderr"):
        return False, "unexpected_stderr"
    if (command["exitCode"] != 0) != intentional_failure:
        return False, "unexpected_exit"
    try:
        events = [json.loads(line) for line in command["stdout"].splitlines()]
        if not all(isinstance(event, dict) for event in events):
            raise ValueError("Non-object Go event")
    except (ValueError, TypeError):
        return False, "invalid_go_test_events"
    expected_action = "fail" if intentional_failure else "pass"
    terminal = [(event.get("Test"), event.get("Action")) for event in events
                if event.get("Test") and event.get("Action") in ("pass", "fail", "skip")]
    package_terminal = [event.get("Action") for event in events if not event.get("Test")
                        and event.get("Action") in ("pass", "fail", "skip")]
    runs = [event.get("Test") for event in events if event.get("Action") == "run"]
    if terminal != [("TestPrix", expected_action)] or package_terminal != [expected_action] or runs != ["TestPrix"]:
        return False, "expected_go_test_not_executed_once"
    if intentional_failure and not any("trois billets : 12 attendu" in event.get("Output", "") for event in events):
        return False, "expected_assertion_diagnostic_missing"
    return True, "named_go_test_contract_matched"


def regex_verdict(command: dict, pattern: str) -> tuple[bool, str]:
    if command.get("launchError") or command.get("timedOut") or command.get("exitCode") != 0:
        return False, "rust_tests_not_observed"
    if command.get("stderr"):
        return False, "unexpected_stderr"
    return (True, "named_rust_tests_contract_matched") if re.fullmatch(
        pattern, checker.normalize_output(command["stdout"])) else (False, "rust_test_output_mismatch")


def run_go(topic: dict, executable: str, work: Path) -> dict:
    files = split_go_example(topic["example"])
    record = {"kind": "reviewed_multifile_test_project", "commands": [], "files": [],
              "sourceUnmodified": True, "materialization": "Two named file segments; exact concatenation equals exported example",
              "expectedTestNames": ["TestPrix"], "cacheDisabled": True}
    for name, code in files.items():
        target = work / name
        target.write_bytes(code.encode("utf-8"))
        record["files"].append({"path": str(target), "sha256": checker.digest(target.read_bytes())})
    command = checker.run_command([executable, "test", "-json", "-count=1", "main.go", "main_test.go"], work, 240)
    record["commands"].append({"phase": "published_tests", **command})
    passed, reason = go_test_verdict(command)
    if not passed:
        return {**record, "status": "toolchain_blocked" if command.get("winError") == 4551 or command.get("timedOut") else "failed", "reason": reason}
    negative = work / "intentional-failure"
    negative.mkdir()
    before, after = "if prix(3) != 12 {", "if prix(3) != 13 {"
    if files["main_test.go"].count(before) != 1:
        raise ValueError("Intentional Go failure anchor changed")
    (negative / "main.go").write_bytes(files["main.go"].encode("utf-8"))
    (negative / "main_test.go").write_bytes(files["main_test.go"].replace(before, after, 1).encode("utf-8"))
    command = checker.run_command([executable, "test", "-json", "-count=1", "main.go", "main_test.go"], negative, 120)
    record["commands"].append({"phase": "intentional_assertion_failure", **command})
    passed, reason = go_test_verdict(command, intentional_failure=True)
    record["negativeControl"] = {"changes": [{"before": before, "after": after}], "sourceUnmodified": False,
                                 "status": "verified" if passed else "failed", "reason": reason}
    return {**record, "status": "verified" if passed else "failed", "reason": reason}


def run_rust(topic: dict, executable: str, work: Path) -> dict:
    program = checker.execute_program("rust", topic, "12\n", work / "published-program", {"rust": executable})
    record = {"kind": "program_and_named_unit_tests", "program": program, "commands": [],
              "sourceUnmodified": True, "expectedTestNames": ["aucun_billet", "trois_billets", "un_billet"],
              "expectedListStdout": RUST_LIST, "expectedTestStdoutRegex": RUST_PASS}
    if program["status"] != "verified":
        return {**record, "status": program["status"], "reason": "published_program_failed"}
    source = Path(program["sourceFile"])
    artifact = work / "tests.exe"
    compiled = checker.run_command([executable, "--edition=2021", "--test", str(source), "-o", str(artifact)], work, 90)
    record["commands"].append({"phase": "compile_published_tests", **compiled})
    if compiled["exitCode"] != 0 or not artifact.is_file():
        return {**record, "status": "toolchain_blocked" if compiled.get("winError") == 4551 else "failed", "reason": "test_compilation_failed"}
    listed = checker.run_command([str(artifact), "--list"], work, 20)
    record["commands"].append({"phase": "list_published_tests", **listed})
    passed, reason = checker.output_verdict(listed, RUST_LIST)
    if not passed:
        return {**record, "status": "toolchain_blocked" if listed.get("winError") == 4551 else "failed", "reason": reason}
    tested = checker.run_command([str(artifact), "--test-threads=1", "--format=pretty"], work, 20)
    record["commands"].append({"phase": "run_published_tests", **tested})
    passed, reason = regex_verdict(tested, RUST_PASS)
    if not passed:
        return {**record, "status": "toolchain_blocked" if tested.get("winError") == 4551 else "failed", "reason": reason}
    negative = work / "intentional-failure"
    negative.mkdir()
    before, after = "assert_eq!(prix(3), 12);", "assert_eq!(prix(3), 13);"
    if topic["example"].count(before) != 1:
        raise ValueError("Intentional Rust failure anchor changed")
    changed = negative / "main.rs"
    changed.write_bytes(topic["example"].replace(before, after, 1).encode("utf-8"))
    rejected = negative / "tests.exe"
    compiled = checker.run_command([executable, "--edition=2021", "--test", str(changed), "-o", str(rejected)], negative, 90)
    record["commands"].append({"phase": "compile_intentional_assertion_failure", **compiled})
    if compiled["exitCode"] != 0 or not rejected.is_file():
        return {**record, "status": "failed", "reason": "negative_control_not_compiled"}
    tested = checker.run_command([str(rejected), "--test-threads=1", "--format=pretty"], negative, 20)
    record["commands"].append({"phase": "intentional_assertion_failure", **tested})
    passed, reason = checker.rejection_verdict(tested, r"test trois_billets \.\.\. FAILED")
    if passed and "2 passed; 1 failed; 0 ignored" not in tested["stdout"]:
        passed, reason = False, "negative_test_counts_mismatch"
    record["negativeControl"] = {"changes": [{"before": before, "after": after}], "sourceUnmodified": False,
                                 "status": "verified" if passed else "failed", "reason": reason}
    return {**record, "status": "verified" if passed else "failed", "reason": reason}


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--snapshot", type=Path, required=True)
    parser.add_argument("--sources", type=Path, required=True)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--courses", nargs="+", choices=("go", "rust"), default=["go", "rust"])
    parser.add_argument("--tool", action="append", default=[])
    args = parser.parse_args(argv)
    output = args.output.resolve()
    output.mkdir(parents=True, exist_ok=False)
    report = {"status": "partial", "startedAt": datetime.now(timezone.utc).isoformat(), "examples": [],
              "snapshotSha256": checker.digest(args.snapshot.read_bytes()), "verifierSha256": checker.digest(Path(__file__).read_bytes()),
              "limitations": ["Exact source examples and explicit test contracts only; no claim that the current Dart catalogue compiles.",
                              "Go's displayed example is a two-file project; the source segments are retained without adding a main."]}
    core_source = Path(checker.__file__).read_bytes()
    report["coreVerifierSha256"] = checker.digest(core_source)
    (output / "core-verifier-source.py").write_bytes(core_source)
    (output / "verifier-source.py").write_bytes(Path(__file__).read_bytes())
    (output / "foundations.snapshot.json").write_bytes(args.snapshot.read_bytes())
    overrides = {}
    for value in args.tool:
        key, separator, path = value.partition("=")
        if not separator or key not in ("go", "rust") or not path:
            parser.error("--tool requires go=PATH or rust=PATH")
        overrides[key] = path
    try:
        courses = checker.index_snapshot(json.loads(args.snapshot.read_bytes()))
        tools, report["tools"] = checker.find_tools(overrides)
        source = args.sources / "foundations_languages.dart"
        (output / source.name).write_bytes(source.read_bytes())
        report["sourceSha256"] = checker.digest(source.read_bytes())
        for course in dict.fromkeys(args.courses):
            contract = CONTRACTS[course]
            topic = next((t for t in courses.get(course, {}).get("topics", []) if t["id"] == contract["id"]), None)
            record = {"id": contract["id"], "course": course, "status": "unreviewed_contract"}
            original = checker.dart_examples(source, course).get(contract["id"], {})
            if topic is None:
                record["status"] = "missing_snapshot_example"
            elif topic["example"] != original.get("example"):
                record["status"] = "source_snapshot_mismatch"
            elif checker.digest(topic["example"].encode("utf-8")) != contract["sha256"]:
                record["reason"] = "Exact workshop bytes have not been reviewed"
            elif not tools.get(course):
                record["status"] = "tool_missing"
            else:
                work = output / contract["id"]
                work.mkdir()
                (work / "exported-example.txt").write_bytes(topic["example"].encode("utf-8"))
                record.update(sourceParity=True, exampleSha256=contract["sha256"],
                              **(run_go(topic, tools[course], work) if course == "go" else run_rust(topic, tools[course], work)))
            report["examples"].append(record)
    except (OSError, ValueError, KeyError, TypeError) as error:
        report["inputDiagnostic"] = f"{type(error).__name__}: {error}"
    report["status"], code = checker.coverage_status(report["examples"], [])
    if report.get("inputDiagnostic"):
        report["status"], code = "partial", 2
    report.update(exitCode=code, completedAt=datetime.now(timezone.utc).isoformat())
    report["coreVerifierChangedDuringRun"] = Path(checker.__file__).read_bytes() != core_source
    checker.write_json(output / "report.json", report)
    print(json.dumps({"status": report["status"], "exitCode": code,
                      "examples": [{k: t.get(k) for k in ("id", "status", "reason")} for t in report["examples"]],
                      "report": str(output / "report.json")}, ensure_ascii=False, indent=2))
    return code


if __name__ == "__main__":
    raise SystemExit(main())
