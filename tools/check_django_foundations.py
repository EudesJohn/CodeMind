"""Execute the frozen Django foundation examples in a disposable local project.

Run this script with a temporary Python 3.12 venv containing Django>=5.2,<5.3.
It reads app/ but writes only its temporary project and the requested QA reports.
No Flutter command, listening server, account or production database is used.
The source reader accepts the raw triple-quoted examples used by these lessons;
it fails explicitly if that representation or a required lesson changes.
"""
from __future__ import annotations

import argparse
from datetime import datetime, timezone
import hashlib
import importlib.metadata
import json
import os
from pathlib import Path
import re
import shlex
import subprocess
import sys
import tempfile
import time


MARKER = "CODDY_DJANGO_QA="

# Executed in a fresh `manage.py shell` process for each application version.
# The test client exercises Django routing/middleware/templates/SQLite directly.
PROBE = r'''
import json, os
from django.conf import settings
from django.db import connection
from django.test import Client
from django.test.utils import CaptureQueriesContext
from django.urls import resolve, reverse
from django.utils.html import escape

phase = os.environ["CODDY_DJANGO_QA_PHASE"]
client = Client(HTTP_HOST="127.0.0.1")
result = {"phase": phase}
assert reverse("accueil") == "/"
assert resolve("/").func.__module__ == "missions.views"

if phase == "static":
    response = client.get("/")
    text = response.content.decode("utf-8")
    absent = client.get("/inconnue/")
    assert response.status_code == 200
    assert absent.status_code == 404
    assert "La forêt t’attend." in text
    assert response["Content-Type"] == "text/html; charset=utf-8"
    result.update(status=response.status_code, absentStatus=absent.status_code,
                  contentType=response["Content-Type"], unicode=True)
elif phase == "template":
    response = client.get("/")
    text = response.content.decode("utf-8")
    assert response.status_code == 200
    assert "<h1>La forêt des lucioles</h1>" in text
    assert "Mission ouverte." in text
    assert "{{" not in text
    assert "missions.apps.MissionsConfig" in settings.INSTALLED_APPS
    result.update(status=200, templateDiscovered=True, contextInterpolated=True)
else:
    from missions.models import Mission
    assert Mission._meta.get_field("titre").max_length == 100
    if phase == "reread":
        key = int(os.environ["CODDY_DJANGO_QA_PK"])
        assert Mission.objects.get(pk=key).titre == "Explorer le jardin"
        assert Mission.objects.count() == 1
        result.update(pk=key, title=Mission.objects.get(pk=key).titre,
                      count=1, persistentAcrossProcesses=True)
    elif phase == "seed_unicode":
        titles = ['Énigme 東京 🧭 <script>alert("x")</script> & Léo',
                  'Aube à Québec']
        assert Mission.objects.count() == 1
        for title in titles:
            row = Mission.objects.create(titre=title)
            assert Mission.objects.get(pk=row.pk).titre == title
        assert Mission.objects.count() == 3
        result.update(count=3, unicodeRoundTrip=True, addedTitles=titles)
    else:
        before = Mission.objects.count()
        responses = []
        with CaptureQueriesContext(connection) as queries:
            for attempt in range(3):
                response = client.get("/")
                assert response.status_code == 200
                assert response["Content-Type"] == "text/html; charset=utf-8"
                responses.append(response.content.decode("utf-8"))
        after = Mission.objects.count()
        assert before == after
        writes = [q["sql"] for q in queries.captured_queries
                  if q["sql"].lstrip().upper().startswith(
                      ("INSERT", "UPDATE", "DELETE", "REPLACE"))]
        assert writes == []
        expected = list(Mission.objects.order_by("titre")
                        .values_list("titre", flat=True))
        for text in responses:
            assert "{{" not in text and "{%" not in text
            if phase in ("empty_database", "empty_context"):
                assert text.count("<li>") == 1
                assert "<li>Aucune mission pour le moment.</li>" in text
                assert all(f"<li>{escape(title)}</li>" not in text
                           for title in expected)
            else:
                assert before == 3
                assert text.count("<li>") == len(expected)
                assert "Aucune mission pour le moment." not in text
                positions = [text.index(f"<li>{escape(title)}</li>")
                             for title in expected]
                assert positions == sorted(positions)
                assert "<script>" not in text
                assert "&lt;script&gt;" in text and "&amp; Léo" in text
                assert "東京 🧭" in text
        if phase == "empty_database":
            assert before == 0
        if phase == "empty_context":
            assert before == 3
        result.update(status=200, repeatedGets=3, countBefore=before,
                      countAfter=after, writeQueries=len(writes),
                      emptyState=phase in ("empty_database", "empty_context"),
                      escapedAndOrdered=phase not in
                          ("empty_database", "empty_context"))
print("CODDY_DJANGO_QA=" + json.dumps(result, ensure_ascii=False))
'''


class CheckFailure(Exception):
    """A bounded, public diagnostic suitable for the QA report."""


def sha256(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def load_topics(source: Path) -> dict[str, dict[str, str]]:
    text = source.read_text(encoding="utf-8")
    match = re.search(r"(?ms)^  'django': \[(.*?)(?=^  '[^']+': \[)", text)
    if match is None:
        raise CheckFailure("Django foundation map not found.")
    topics = {}
    for item in re.finditer(
        r"(?ms)^    FoundationTopic\(\s+id: '([^']+)',(.*?)"
        r"(?=^    FoundationTopic\(|^  \],)", match.group(1)
    ):
        fields = {}
        for field in ("example", "explanation"):
            value = re.search(rf"\b{field}:\s*r'''(.*?)'''", item.group(2), re.S)
            if value is None:
                raise CheckFailure(f"Raw {field} missing in Django/{item.group(1)}.")
            fields[field] = value.group(1)
        topics[item.group(1)] = fields
    required = {"projet", "application", "vue", "route", "gabarit", "modele-orm",
                "migrations", "donnees-shell", "liste-depuis-base", "liste-gabarit"}
    if not required <= topics.keys():
        raise CheckFailure("One or more required Django examples are missing.")
    return topics


def safe_diagnostic(text: str) -> str:
    # Never retain URLs or lines that could contain credentials/settings secrets.
    lines = [line for line in text.splitlines()
             if not re.search(r"secret|password|token|proxy|authorization", line, re.I)]
    bounded = "\n".join(lines[-12:])[-2400:]
    return re.sub(r"https?://\S+", "[URL omitted]", bounded)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--source", type=Path, default=Path(__file__).resolve()
                        .parents[1] / "app/lib/data/foundations_frameworks.dart")
    parser.add_argument("--report", type=Path, required=True)
    parser.add_argument("--log", type=Path, required=True)
    parser.add_argument("--installation-result", type=Path)
    args = parser.parse_args()
    started = time.monotonic()
    source = args.source.resolve()
    report = {
        "schemaVersion": 1, "status": "failed",
        "startedAt": datetime.now(timezone.utc).isoformat(),
        "source": str(source), "sourceSha256Before": sha256(source),
        "python": sys.version.split()[0], "isolatedVenv": sys.prefix != sys.base_prefix,
        "checks": [], "commands": [], "limitations": [
            "Django test client; no listening development server or browser was started.",
            "No forms, CSRF, authentication or production deployment were exercised.",
        ],
    }
    lines = []

    def passed(name: str, **facts) -> None:
        if "status" in facts:
            facts["httpStatus"] = facts.pop("status")
        report["checks"].append({"name": name, "status": "passed", **facts})
        lines.append(f"PASS {name}: {json.dumps(facts, ensure_ascii=False)}")

    def command(label: str, arguments: list[str], *, env_extra=None) -> str:
        env = os.environ.copy()
        env.update({"PYTHONUTF8": "1", "PYTHONDONTWRITEBYTECODE": "1",
                    "DJANGO_SETTINGS_MODULE": "config.settings"})
        if env_extra:
            env.update(env_extra)
        result = subprocess.run([sys.executable, *arguments], cwd=project, env=env,
                                capture_output=True, text=True, encoding="utf-8",
                                errors="replace", timeout=60)
        report["commands"].append({"name": label, "exitCode": result.returncode})
        lines.append(f"COMMAND {label}: exit {result.returncode}")
        if result.returncode:
            diagnostic = safe_diagnostic(result.stderr)
            report["commands"][-1]["diagnostic"] = diagnostic
            raise CheckFailure(f"{label} failed (exit {result.returncode}).")
        return result.stdout

    def probe(phase: str, **values) -> dict:
        extra = {"CODDY_DJANGO_QA_PHASE": phase, **values}
        output = command(phase, ["manage.py", "shell", "-c", PROBE], env_extra=extra)
        matches = [line[len(MARKER):] for line in output.splitlines()
                   if line.startswith(MARKER)]
        if len(matches) != 1:
            raise CheckFailure(f"{phase}: missing unambiguous probe output.")
        facts = json.loads(matches[0])
        passed(phase, **facts)
        return facts

    try:
        if not report["isolatedVenv"] or sys.version_info[:2] != (3, 12):
            raise CheckFailure("Use a temporary Python 3.12 virtual environment.")
        import django
        if django.VERSION[:2] != (5, 2):
            raise CheckFailure("The examples require Django>=5.2,<5.3.")
        report["django"] = django.get_version()
        report["packages"] = {name: importlib.metadata.version(name)
                              for name in ("Django", "asgiref", "sqlparse", "tzdata")}
        if args.installation_result:
            installation = json.loads(args.installation_result.read_text(encoding="utf-8"))
            report["installation"] = {key: installation[key] for key in (
                "installReturnCode", "proxyConfigured", "proxySchemeSelected",
                "durationSeconds") if key in installation}
            if report["installation"].get("installReturnCode") != 0:
                raise CheckFailure("Dependency installation did not succeed.")
        topics = load_topics(source)
        report["examples"] = {key: hashlib.sha256(value["example"].encode()).hexdigest()
                              for key, value in topics.items()}
        passed("frozen_examples_read", lessonCount=len(topics))
        temporary_root = Path(tempfile.gettempdir()) / "opencode"
        temporary_root.mkdir(parents=True, exist_ok=True)
        project = Path(tempfile.mkdtemp(prefix="django-foundations-project-",
                                        dir=temporary_root))
        report["temporaryProject"] = str(project)

        prefix = ".\\.venv\\Scripts\\python.exe "

        def from_lesson(topic: str, keyword: str) -> list[str]:
            candidates = [line[len(prefix):] for line in topics[topic]["example"].splitlines()
                          if line.startswith(prefix) and keyword in line]
            if len(candidates) != 1:
                raise CheckFailure(f"{topic}: ambiguous command {keyword}.")
            return shlex.split(candidates[0])

        command("lesson_startproject", from_lesson("projet", "startproject"))
        command("lesson_startapp", from_lesson("application", "startapp"))
        settings = project / "config/settings.py"
        generated = settings.read_text(encoding="utf-8")
        if generated.count("INSTALLED_APPS = [\n") != 1:
            raise CheckFailure("Generated INSTALLED_APPS marker changed.")
        settings.write_text(generated.replace("INSTALLED_APPS = [\n",
                            'INSTALLED_APPS = [\n    "missions.apps.MissionsConfig",\n'),
                            encoding="utf-8")

        def write_example(relative: str, topic: str) -> None:
            destination = project / relative
            destination.parent.mkdir(parents=True, exist_ok=True)
            destination.write_text(topics[topic]["example"], encoding="utf-8")

        write_example("config/urls.py", "route")
        write_example("missions/views.py", "vue")
        command("system_check_static", ["manage.py", "check"])
        probe("static")
        template = project / "missions/templates/missions/accueil.html"
        template.parent.mkdir(parents=True, exist_ok=True)
        inline = re.search(r"Écris-y (.*?)\. Les doubles", topics["gabarit"]["explanation"])
        if inline is None:
            raise CheckFailure("Initial template instructions changed.")
        template.write_text(inline.group(1), encoding="utf-8")
        write_example("missions/views.py", "gabarit")
        probe("template")

        write_example("missions/models.py", "modele-orm")
        for keyword in ("makemigrations", " migrate", "showmigrations"):
            output = command("lesson_" + keyword.strip(),
                             from_lesson("migrations", keyword))
            if keyword == "showmigrations" and "[X] 0001_initial" not in output:
                raise CheckFailure("Initial mission migration was not applied.")
        migration = project / "missions/migrations/0001_initial.py"
        passed("migrations_applied", initialMigrationSha256=sha256(migration), applied=True)
        command("model_matches_migration", ["manage.py", "makemigrations", "missions",
                                           "--check", "--dry-run"])
        write_example("missions/views.py", "liste-depuis-base")
        write_example("missions/templates/missions/accueil.html", "liste-gabarit")
        probe("empty_database")

        output = command("lesson_shell_create", ["manage.py", "shell", "-c",
                                                 topics["donnees-shell"]["example"]])
        tail = [line for line in output.splitlines() if line.strip()][-3:]
        if len(tail) != 3 or tail[0] != "1" or not tail[1].isdigit() or tail[2] != "Explorer le jardin":
            raise CheckFailure("Shell example output did not match its explanation.")
        passed("lesson_shell_create", output=tail)
        probe("reread", CODDY_DJANGO_QA_PK=tail[1])
        probe("seed_unicode")
        probe("populated_list")

        view = project / "missions/views.py"
        original = view.read_text(encoding="utf-8")
        collection = '"missions": Mission.objects.order_by("titre"),'
        if original.count(collection) != 1:
            raise CheckFailure("Collection context no longer matches empty-state exercise.")
        view.write_text(original.replace(collection, '"missions": [],'), encoding="utf-8")
        probe("empty_context")
        view.write_text(original, encoding="utf-8")
        probe("restored_database_list")
        command("migrate_again", ["manage.py", "migrate"])
        probe("list_after_repeated_migrate")
        command("final_system_check", ["manage.py", "check"])
        passed("migration_idempotence", finalMissionCount=3)
        report["status"] = "passed"
    except Exception as error:
        report["failure"] = {"type": type(error).__name__,
                             "message": safe_diagnostic(str(error))}
        lines.append(f"FAIL {report['failure']['type']}: {report['failure']['message']}")
    finally:
        report["sourceSha256After"] = sha256(source)
        report["sourceUnchanged"] = report["sourceSha256Before"] == report["sourceSha256After"]
        if not report["sourceUnchanged"]:
            report["status"] = "failed"
            report["failure"] = {"type": "SourceChanged", "message": "Frozen source changed during QA."}
        report["durationSeconds"] = round(time.monotonic() - started, 3)
        report["finishedAt"] = datetime.now(timezone.utc).isoformat()
        report["passedChecks"] = len(report["checks"])
        for path in (args.report, args.log):
            path.parent.mkdir(parents=True, exist_ok=True)
        args.report.write_text(json.dumps(report, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
        args.log.write_text("\n".join(lines) + "\n", encoding="utf-8")
    print(json.dumps({key: report[key] for key in ("status", "python", "passedChecks", "sourceUnchanged")},
                     ensure_ascii=False))
    return 0 if report["status"] == "passed" else 1


if __name__ == "__main__":
    raise SystemExit(main())
