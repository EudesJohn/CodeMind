"""Behavioral tests with a fake OpenCode API; no real prompts or model calls."""

from copy import deepcopy
from concurrent.futures import ThreadPoolExecutor
import http.client
import io
import json
from pathlib import Path
import tempfile
import threading
from types import SimpleNamespace
import unittest
from unittest.mock import patch
from urllib.parse import parse_qs, urlsplit

import server
import start_local


COORDINATOR = "ses_coordinator"
WORKER = "ses_worker"
OTHER = "ses_otherproject"


def session(session_id, title="Mission", directory=None, **extra):
    return {"id": session_id, "title": title, "agent": "general",
            "model": {"providerID": "existing-provider", "id": "existing-model", "variant": "default"},
            "location": {"directory": str(directory or server.PROJECT)},
            "time": {"created": 1_796_600_000_000, "updated": 1_796_600_000_001}, **extra}


def user(message_id="msg_user", text="Finir seulement le lot attribué.", kind="user", created=1_796_600_000_100):
    return {"id": message_id, "type": kind, "text": text, "time": {"created": created}}


def assistant(message_id="msg_assistant", text="Il reste la vérification ciblée.", error=None, created=1_796_600_000_200):
    value = {"id": message_id, "type": "assistant", "content": [{"type": "text", "text": text, "native": {"phase": "final"}}],
             "time": {"created": created}, "finish": "stop"}
    if error:
        value["error"] = {"type": "ProviderRequestError", "message": error, "response": {"body": "PRIVATE_PROVIDER_BODY"}}
        value["finish"] = "error"
    return value


class FakeAPI:
    session = server.OpenCodeAPI.session
    messages = server.OpenCodeAPI.messages

    def __init__(self):
        self.sessions = {COORDINATOR: session(COORDINATOR), WORKER: session(WORKER)}
        self.histories = {WORKER: [user(), assistant()]}
        self.active = {}
        self.calls = []
        self.prompts = {}
        self.fail = None
        self.lose_prompt_ack = False
        self.execution_errors = {}

    def execution_error(self, session_id):
        return self.execution_errors.get(session_id)

    def call(self, method, path, body=None):
        self.calls.append((method, path, deepcopy(body)))
        url = urlsplit(path)
        query = parse_qs(url.query)
        if self.fail:
            raise server.ChatError(self.fail)
        if method == "get" and url.path == "/api/session/active":
            return {"data": deepcopy(self.active)}
        if method == "get" and url.path == "/api/session":
            # Deliberately ignore filters: the bridge must enforce scope itself.
            return {"data": deepcopy(list(self.sessions.values())), "cursor": {}}
        if method == "post" and url.path == "/api/session":
            value = self.sessions.setdefault(body["id"], session(body["id"], **{k: v for k, v in body.items() if k != "id"}))
            return {"data": deepcopy(value)}
        parts = url.path.split("/")
        session_id = parts[3] if len(parts) > 3 else None
        if method == "get" and len(parts) == 4:
            if session_id not in self.sessions:
                raise server.ChatError("Session introuvable.", 404)
            return {"data": deepcopy(self.sessions[session_id])}
        if method == "get" and parts[-1] == "message":
            values = deepcopy(self.histories.get(session_id, []))
            if "type" in query:
                values = [m for m in values if m["type"] == query["type"][0]]
            values.sort(key=lambda m: m["time"]["created"], reverse=query.get("order", ["desc"])[0] != "asc")
            offset = int(query.get("cursor", ["0"])[0])
            limit = int(query.get("limit", ["50"])[0])
            return {"data": values[offset:offset + limit], "cursor": {"next": str(offset + limit) if len(values) > offset + limit else None}}
        if method == "post" and parts[-1] == "prompt":
            self.prompts.setdefault(body["id"], {"sessionID": session_id, "text": body["text"]})
            if self.lose_prompt_ack:
                self.lose_prompt_ack = False
                raise server.ChatError("Accusé de réception perdu.", 504)
            return {"data": {"id": body["id"], "sessionID": session_id}}
        raise AssertionError((method, path, body))


class BackendTests(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.api = FakeAPI()
        self.chat = server.TeamChat(self.api, self.temp.name, COORDINATOR)

    def test_public_projection_excludes_reasoning_native_tools_and_private_phases(self):
        raw = assistant()
        raw["content"] = [
            {"type": "reasoning", "text": "PRIVATE_REASONING"},
            {"type": "tool", "state": {"output": "PRIVATE_TOOL_OUTPUT"}},
            {"type": "text", "text": "PRIVATE_ANALYSIS", "native": {"phase": "analysis"}},
            {"type": "text", "text": "Avancement public", "native": {"phase": "commentary", "secret": "PRIVATE_NATIVE"}},
            {"type": "text", "text": "Bilan public", "native": {"phase": "final"}},
        ]
        result = server.project_message(raw, self.api.sessions[WORKER])
        self.assertEqual(result["text"], "Avancement public\n\nBilan public")
        self.assertNotIn("PRIVATE", json.dumps(result))
        for kind in ("system", "shell", "compaction", "idle"):
            self.assertIsNone(server.project_message(user(kind=kind, text="PRIVATE"), self.api.sessions[WORKER]))
        self.assertIsNone(server.project_message(user(text='<background-result kind="tool">PRIVATE</background-result>'), self.api.sessions[WORKER]))

    def test_synthetic_transmissions_are_visible_as_coordination(self):
        raw = user(kind="synthetic", text="Le lot est gelé ; lancez les contrôles.")
        result = server.project_message(raw, self.api.sessions[WORKER])
        self.assertEqual(result["role"], "system")
        self.assertEqual(result["author"], "Coordination entre agents")
        self.assertEqual(result["text"], raw["text"])

    def test_chat_distinguishes_delegations_and_agent_notices_from_browser_instructions(self):
        notice = f"[Équipe cours {COORDINATOR}] Le lot est prêt."
        assignment = "You are a subagent spawned by another session.\nContrôle les leçons."
        self.api.sessions[WORKER]["parentID"] = COORDINATOR
        sent = self.chat.send(WORKER, notice, "quoted-notice")
        self.api.histories[WORKER] = [user("msg_mission", assignment), user("msg_notice", notice),
                                      user(sent["messageID"], notice), user("msg_owner", "Merci à tous !")]
        self.chat.poll()
        restored = server.TeamChat(self.api, self.temp.name, COORDINATOR)
        for messages in (self.chat.snapshot()["messages"], self.chat.history(WORKER)["messages"],
                         restored.snapshot()["messages"]):
            by_id = {m["id"]: m for m in messages}
            self.assertEqual(by_id["msg_notice"]["role"], "system")
            self.assertEqual(by_id["msg_mission"]["role"], "system")
            self.assertNotIn("You are a subagent", by_id["msg_mission"]["text"])
            self.assertEqual(by_id[sent["messageID"]]["role"], "user")
            self.assertEqual(by_id[sent["messageID"]]["text"], notice)
            self.assertEqual(by_id["msg_owner"]["role"], "user")
        self.assertIn("Contrôle les leçons.", self.chat.make_handoff(self.api.sessions[WORKER], "ses_new"))

    def test_snapshot_identifies_the_runtime_used_by_the_server(self):
        self.assertEqual(self.chat.snapshot()["stateDirectory"], str(Path(self.temp.name).resolve()))

    def assert_launcher_reuse(self, state, accepted):
        arguments = ["start_local.py", "--coordinator", COORDINATOR, "--relay-session", COORDINATOR,
                     "--state-dir", self.temp.name, "--log-dir", str(Path(self.temp.name) / "logs")]
        with patch("sys.argv", arguments), patch.object(start_local, "build_opener") as opener, \
                patch.object(start_local.subprocess, "Popen") as spawn, \
                patch.object(start_local, "start_with_windows_manager") as manager, \
                patch("sys.stdout", new_callable=io.StringIO) as output, \
                patch("sys.stderr", new_callable=io.StringIO):
            opener.return_value.open.return_value.__enter__.return_value = io.StringIO(json.dumps(state))
            if accepted:
                start_local.main()
                self.assertEqual(json.loads(output.getvalue())["status"], "already_running")
            else:
                with self.assertRaises(SystemExit) as error:
                    start_local.main()
                self.assertEqual(error.exception.code, 1)
            spawn.assert_not_called()
            manager.assert_not_called()
        self.assertFalse((Path(self.temp.name) / "logs").exists())

    def test_launcher_reuses_only_the_requested_runtime(self):
        state = {"project": str(server.PROJECT), "stateDirectory": self.temp.name,
                  "coordinatorSessionID": COORDINATOR,
                  "relayPolicy": {"mode": "reserved_sessions", "sessionIDs": [COORDINATOR]}}
        for runtime, accepted in ((self.temp.name, True), (self.temp.name + "-other", False), (None, False)):
            state["stateDirectory"] = runtime
            with self.subTest(runtime=runtime):
                self.assert_launcher_reuse(state, accepted)

    def test_launcher_reuses_confirmed_coordinator_successor_after_restart(self):
        self.chat = server.TeamChat(self.api, self.temp.name, COORDINATOR, relay_sessions=[COORDINATOR])
        successor = self.chat.relay(COORDINATOR)["successorID"]
        restored = server.TeamChat(self.api, self.temp.name, COORDINATOR, relay_sessions=[COORDINATOR])
        state = restored.snapshot()
        self.assertEqual(state["coordinatorSessionID"], successor)
        self.assert_launcher_reuse(state, True)

    def test_launcher_reuses_confirmed_chain_without_inheriting_unrelated_mappings(self):
        self.chat = server.TeamChat(self.api, self.temp.name, COORDINATOR, relay_sessions=[COORDINATOR])
        successor = self.chat.relay(COORDINATOR)["successorID"]
        final = self.chat.relay(successor)["successorID"]
        restored = server.TeamChat(self.api, self.temp.name, COORDINATOR, relay_sessions=[COORDINATOR])
        state = restored.snapshot()
        self.assertEqual(state["coordinatorSessionID"], final)
        state["relays"].reverse()
        state["relays"].append({"sourceID": WORKER, "successorID": WORKER, "status": "queued"})
        self.assert_launcher_reuse(state, True)

    def test_launcher_refuses_unconfirmed_coordinator_successor(self):
        for status in ("preparing", "created", "error", None):
            state = {"project": str(server.PROJECT), "stateDirectory": self.temp.name,
                     "coordinatorSessionID": WORKER,
                     "relayPolicy": {"mode": "reserved_sessions", "sessionIDs": [COORDINATOR]},
                     "relays": [{"sourceID": COORDINATOR, "successorID": WORKER, "status": status}]}
            with self.subTest(status=status):
                self.assert_launcher_reuse(state, False)

    def test_launcher_refuses_coordinator_cycles_even_when_current_id_matches(self):
        paths = [
            [(COORDINATOR, COORDINATOR)],
            [(COORDINATOR, WORKER), (WORKER, COORDINATOR)],
            [(COORDINATOR, WORKER), (WORKER, "ses_tail"), ("ses_tail", WORKER)],
        ]
        for path in paths:
            state = {"project": str(server.PROJECT), "stateDirectory": self.temp.name,
                     "coordinatorSessionID": COORDINATOR,
                     "relayPolicy": {"mode": "reserved_sessions", "sessionIDs": [COORDINATOR]},
                     "relays": [{"sourceID": source, "successorID": target, "status": "queued"}
                                for source, target in path]}
            with self.subTest(path=path):
                self.assert_launcher_reuse(state, False)

    def test_launcher_refuses_ambiguous_or_invalid_coordinator_successors(self):
        cases = [
            (WORKER, [{"sourceID": COORDINATOR, "successorID": WORKER, "status": "queued"},
                      {"sourceID": COORDINATOR, "successorID": "ses_other", "status": "queued"}]),
            ("../invalid", [{"sourceID": COORDINATOR, "successorID": "../invalid", "status": "queued"}]),
            (None, [{"sourceID": COORDINATOR, "status": "queued"}]),
            (COORDINATOR, None),
            (COORDINATOR, {}),
        ]
        for current, relays in cases:
            state = {"project": str(server.PROJECT), "stateDirectory": self.temp.name,
                     "coordinatorSessionID": current,
                     "relayPolicy": {"mode": "reserved_sessions", "sessionIDs": [COORDINATOR]},
                     "relays": relays}
            with self.subTest(current=current, relays=relays):
                self.assert_launcher_reuse(state, False)

    def test_launcher_refuses_unrelated_incomplete_or_stale_coordinator_chain(self):
        paths = [
            (WORKER, [{"sourceID": "ses_other", "successorID": WORKER, "status": "queued"}]),
            ("ses_tail", [{"sourceID": COORDINATOR, "successorID": WORKER, "status": "queued"}]),
            (WORKER, [{"sourceID": COORDINATOR, "successorID": WORKER, "status": "queued"},
                      {"sourceID": WORKER, "successorID": "ses_tail", "status": "queued"}]),
            ("ses_tail", [{"sourceID": COORDINATOR, "successorID": WORKER, "status": "queued"},
                          {"sourceID": WORKER, "successorID": "ses_tail", "status": "created"}]),
        ]
        for current, relays in paths:
            state = {"project": str(server.PROJECT), "stateDirectory": self.temp.name,
                     "coordinatorSessionID": current,
                     "relayPolicy": {"mode": "reserved_sessions", "sessionIDs": [COORDINATOR]},
                     "relays": relays}
            with self.subTest(current=current, relays=relays):
                self.assert_launcher_reuse(state, False)

    def test_launcher_keeps_project_runtime_and_policy_checks_for_confirmed_successor(self):
        original = {"project": str(server.PROJECT), "stateDirectory": self.temp.name,
                    "coordinatorSessionID": WORKER,
                    "relayPolicy": {"mode": "reserved_sessions", "sessionIDs": [COORDINATOR]},
                    "relays": [{"sourceID": COORDINATOR, "successorID": WORKER, "status": "queued"}]}
        changes = [
            {"project": str(Path(self.temp.name) / "other-project")},
            {"stateDirectory": self.temp.name + "-other"},
            {"stateDirectory": None},
            {"relayPolicy": {"mode": "project", "sessionIDs": []}},
            {"relayPolicy": {"mode": "reserved_sessions", "sessionIDs": [COORDINATOR, WORKER]}},
            {"relayPolicy": {"mode": "reserved_sessions", "sessionIDs": [WORKER]}},
        ]
        for changed in changes:
            with self.subTest(changed=changed):
                self.assert_launcher_reuse({**original, **changed}, False)

    def test_handoff_follows_current_supervision_reservations(self):
        root = Path(self.temp.name).resolve()
        registry = root / "evidence/supervision-20261207/ownership.json"
        registry.parent.mkdir(parents=True)
        current_report = root / "docs/current-supervision.md"
        current_ownership = root / "evidence/current/ownership.json"
        current_report.parent.mkdir(parents=True)
        current_ownership.parent.mkdir(parents=True)
        current_report.write_text("Current reservations", encoding="utf-8")
        current_ownership.write_text("{}", encoding="utf-8")
        registry.write_text(json.dumps({"currentReport": "docs/current-supervision.md",
                                       "currentOwnership": "evidence/current/ownership.json"}), encoding="utf-8")
        chat = server.TeamChat(self.api, root / "runtime", COORDINATOR, project=root)
        handoff = chat.make_handoff(self.api.sessions[WORKER], "ses_successor")
        self.assertIn(str(current_report), handoff)
        self.assertIn(str(current_ownership), handoff)
        registry.write_text(json.dumps({"currentReport": "../outside.md",
                                       "currentOwnership": "evidence/missing.json"}), encoding="utf-8")
        self.assertEqual(server.supervision_paths(root),
                         (root / "docs/SUPERVISION-AGENTS-2026-12-07.md", registry))

    def test_real_provider_final_answer_is_public_without_native_payload(self):
        raw = assistant(text="Bien reçu : le chat transmet vos consignes et mes réponses.")
        raw["content"][0]["native"] = {"phase": "final_answer", "secret": "PRIVATE_NATIVE"}
        result = server.project_message(raw, self.api.sessions[WORKER])
        self.assertIsNotNone(result)
        self.assertEqual(result["text"], raw["content"][0]["text"])
        self.assertNotIn("PRIVATE_NATIVE", json.dumps(result))

    def test_send_true_prompt_and_immediate_durable_echo(self):
        text = 'Consigne réelle & $(literal) `literal` "guillemets"\nDeuxième ligne.'
        result = self.chat.send(WORKER, text, "request-1")
        self.assertTrue(result["ok"])
        self.assertEqual(self.api.prompts[result["messageID"]], {"sessionID": WORKER, "text": text})
        self.assertEqual(self.chat.snapshot()["messages"][-1]["text"], text)
        restored = server.TeamChat(self.api, self.temp.name, COORDINATOR)
        self.assertEqual(restored.send(WORKER, text, "request-1"), result)
        self.assertEqual(len(self.api.prompts), 1)
        self.assertEqual(len([c for c in self.api.calls if c[0] == "post"]), 1)

    def test_idempotent_recovery_after_lost_ack_does_not_duplicate_prompt(self):
        self.api.lose_prompt_ack = True
        with self.assertRaises(server.ChatError):
            self.chat.send(WORKER, "Vérifie le résultat.", "retry-1")
        self.assertEqual(self.chat.snapshot()["messages"], [])
        restored = server.TeamChat(self.api, self.temp.name, COORDINATOR)
        result = restored.send(WORKER, "Vérifie le résultat.", "retry-1")
        self.assertEqual(len(self.api.prompts), 1)
        self.assertEqual(restored.snapshot()["messages"][0]["id"], result["messageID"])

    def test_concurrent_retries_enqueue_only_one_prompt(self):
        with ThreadPoolExecutor(max_workers=4) as pool:
            results = list(pool.map(lambda _i: self.chat.send(WORKER, "Même consigne", "concurrent"), range(8)))
        self.assertTrue(all(result == results[0] for result in results))
        self.assertEqual(len([c for c in self.api.calls if c[0] == "post"]), 1)

    def test_instance_lock_prevents_two_servers_and_releases_after_close(self):
        with server.InstanceLock(self.temp.name):
            with self.assertRaises(server.ChatError):
                with server.InstanceLock(self.temp.name):
                    self.fail("Two processes must not share one relay journal")
        with server.InstanceLock(self.temp.name):
            pass

    def test_request_id_conflict_and_bounded_text(self):
        self.chat.send(WORKER, "Première instruction", "same")
        with self.assertRaises(server.ChatError) as error:
            self.chat.send(WORKER, "Instruction différente", "same")
        self.assertEqual(error.exception.status, 409)
        for text in ("", "   ", "a" * (server.MAX_TEXT + 1), None):
            with self.assertRaises(server.ChatError):
                self.chat.send(WORKER, text, "invalid")

    def test_other_project_is_filtered_and_cannot_receive_prompts_or_relays(self):
        self.api.sessions[OTHER] = session(OTHER, directory=Path(self.temp.name) / "other")
        self.api.active = {WORKER: {"type": "running"}, OTHER: {"type": "running"}}
        self.api.histories[OTHER] = [user(text="PRIVATE_OTHER_PROJECT")]
        self.chat.poll()
        state = self.chat.snapshot()
        self.assertNotIn(OTHER, {s["id"] for s in state["sessions"]})
        self.assertNotIn("PRIVATE_OTHER_PROJECT", json.dumps(state))
        for action in (lambda: self.chat.send(OTHER, "Instruction", "other"), lambda: self.chat.relay(OTHER), lambda: self.chat.history(OTHER)):
            with self.assertRaises(server.ChatError) as error:
                action()
            self.assertEqual(error.exception.status, 404)

    def test_running_idle_error_and_connection_failure_are_distinct(self):
        self.api.active = {WORKER: {"type": "running"}}
        self.chat.poll()
        self.assertEqual(next(s for s in self.chat.snapshot()["sessions"] if s["id"] == WORKER)["status"], "running")
        self.api.active = {}
        self.api.histories[WORKER] = [assistant(error="ECONNRESET")]
        self.api.sessions[WORKER]["time"]["updated"] += 1
        self.chat.poll()
        state = self.chat.snapshot()
        self.assertEqual(next(s for s in state["sessions"] if s["id"] == WORKER)["status"], "error")
        self.assertFalse(next(s for s in state["sessions"] if s["id"] == WORKER)["canRelay"])
        self.assertEqual(state["relays"], [])
        self.assertNotIn("PRIVATE_PROVIDER_BODY", json.dumps(state))
        self.api.histories[WORKER] = [assistant()]
        self.api.sessions[WORKER]["time"]["updated"] += 1
        self.chat.poll()
        self.assertEqual(next(s for s in self.chat.snapshot()["sessions"] if s["id"] == WORKER)["status"], "idle")
        previous_update = self.chat.snapshot()["updatedAt"]
        self.api.fail = "OpenCode indisponible."
        self.chat.poll()
        self.assertFalse(self.chat.snapshot()["connected"])
        self.assertEqual(self.chat.snapshot()["updatedAt"], previous_update)

    def test_cold_start_prioritizes_live_sessions_and_history_loads_on_demand(self):
        for index in range(80):
            sid = f"ses_historical_{index}"
            self.api.sessions[sid] = session(sid)
            self.api.histories[sid] = [user(f"msg_history_{index}", f"Ancien fil {index}")]
        old_active = "ses_historical_79"
        self.api.active = {old_active: {"type": "running"}}
        self.chat.poll()
        reads = [path for method, path, _body in self.api.calls if method == "get" and "/message?" in path]
        self.assertLessEqual(len(reads), server.RECENT_SESSIONS + 1)
        self.assertTrue(any(old_active in path for path in reads))
        self.assertEqual(len(self.chat.snapshot()["sessions"]), 82)
        page = self.chat.history("ses_historical_78")
        self.assertEqual(page["messages"][0]["text"], "Ancien fil 78")
        self.assertTrue(any(m["text"] == "Ancien fil 78" for m in self.chat.snapshot()["messages"]))

    def test_cold_start_publishes_connection_before_slow_history_finishes(self):
        entered = threading.Event()
        release = threading.Event()
        original = self.api.call
        def slow_history(method, path, body=None):
            if method == "get" and "/message?" in path:
                entered.set()
                if not release.wait(timeout=5):
                    raise server.ChatError("Historique trop lent dans le test.")
            return original(method, path, body)
        self.api.call = slow_history
        poll = threading.Thread(target=self.chat.poll)
        poll.start()
        try:
            self.assertTrue(entered.wait(timeout=3))
            snapshot = self.chat.snapshot()
            self.assertTrue(snapshot["connected"])
            self.assertEqual({item["id"] for item in snapshot["sessions"]}, {WORKER, COORDINATOR})
            self.assertIsNotNone(snapshot["updatedAt"])
        finally:
            release.set()
            poll.join(timeout=5)
        self.assertFalse(poll.is_alive())
        self.assertTrue(self.chat.snapshot()["messages"])

    def test_old_inactive_failure_and_archived_session_never_auto_relay(self):
        self.api.histories[WORKER] = [assistant(error="session_turn_limit_exceeded")]
        self.chat.poll()
        self.assertEqual(self.chat.snapshot()["relays"], [])
        self.assertTrue(next(s for s in self.chat.snapshot()["sessions"] if s["id"] == WORKER)["canRelay"])
        self.api.active = {WORKER: {"type": "running"}}
        self.api.sessions[WORKER]["time"]["archived"] = 1_796_600_000_300
        self.chat.poll()
        self.api.active = {}
        self.chat.poll()
        self.assertEqual(self.chat.snapshot()["relays"], [])
        self.assertFalse(next(s for s in self.chat.snapshot()["sessions"] if s["id"] == WORKER)["canRelay"])
        with self.assertRaises(server.ChatError):
            self.chat.relay(WORKER)

    def test_explicit_limit_after_observed_activity_creates_one_successor(self):
        self.api.active = {WORKER: {"type": "running"}}
        self.chat.poll()
        self.api.active = {}
        self.api.histories[WORKER].append(assistant("msg_limit", error="Exceeded 100 model turns", created=1_796_600_000_500))
        self.api.sessions[WORKER]["time"]["updated"] += 1
        self.chat.poll()
        state = self.chat.snapshot()
        self.assertEqual(len(state["relays"]), 1)
        relay = state["relays"][0]
        self.assertEqual(relay["status"], "queued")
        self.assertTrue(relay["automatic"])
        created = self.api.sessions[relay["successorID"]]
        self.assertEqual(created["parentID"], COORDINATOR)
        self.assertEqual(created["agent"], self.api.sessions[WORKER]["agent"])
        self.assertEqual(created["model"], self.api.sessions[WORKER]["model"])
        self.assertEqual(created["location"], self.api.sessions[WORKER]["location"])
        prompt = self.api.prompts[relay["messageID"]]["text"]
        self.assertIn("SUIVI-COMPILATION-2026-12-07.md", prompt)
        self.assertNotIn("PRIVATE_PROVIDER_BODY", prompt)
        handoff = (Path(self.temp.name) / f"handoff_{WORKER}.md").read_text(encoding="utf-8")
        self.assertIn("Finir seulement le lot attribué.", handoff)
        self.assertIn("Il reste la vérification ciblée.", handoff)
        self.assertNotIn("PRIVATE_PROVIDER_BODY", handoff)
        self.chat.poll()
        restored = server.TeamChat(self.api, self.temp.name, COORDINATOR)
        self.assertEqual(restored.relay(WORKER)["successorID"], relay["successorID"])
        self.assertEqual(len(self.api.prompts), 1)
        self.assertEqual(len([c for c in self.api.calls if c[:2] == ("post", "/api/session")]), 1)

    def test_limit_recognizes_only_explicit_supported_errors(self):
        for error in ("session_turn_limit_exceeded", "The session hit 100 model turns", "已超过100轮"):
            self.assertTrue(server.session_error([assistant(error=error)])[0])
        for error in ("ECONNRESET", "timeout", "HTTP 100", "read 100 files"):
            self.assertFalse(server.session_error([assistant(error=error)])[0])
        self.assertEqual(server.session_error([assistant(error="session_turn_limit_exceeded"), assistant("msg_new", created=1_796_600_000_800)]), (False, None))

    def test_execution_limit_before_assistant_turn_is_relayed(self):
        self.api.active = {WORKER: {"type": "running"}}
        self.chat.poll()
        self.api.active = {}
        self.api.sessions[WORKER]["outcome"] = "failed"
        self.api.sessions[WORKER]["time"]["updated"] += 1
        self.api.execution_errors[WORKER] = {"type": "UnknownError", "message": "session_turn_limit_exceeded"}
        self.chat.poll()
        self.assertEqual(self.chat.snapshot()["relays"][0]["status"], "queued")

    def test_execution_log_fetches_a_bounded_tail_and_only_uses_lifecycle_errors(self):
        calls = []
        def runner(args, **_kwargs):
            calls.append(args[3])
            if "9007199254740991" in args[3]:
                output = 'data: {"type":"log.synced","seq":1000}\n\n'
            else:
                events = [
                    {"type": "session.reasoning.ended", "data": {"text": "PRIVATE_REASONING"}},
                    {"type": "session.execution.failed", "durable": {"seq": 999}, "data": {"sessionID": WORKER, "error": {"type": "UnknownError", "message": "session_turn_limit_exceeded"}}},
                    {"type": "log.synced", "seq": 1000},
                ]
                output = "\n\n".join("data: " + json.dumps(event) for event in events)
            return SimpleNamespace(returncode=0, stdout=output, stderr="")
        api = server.OpenCodeAPI(executable="C:/opencode.exe", runner=runner)
        self.assertEqual(api.execution_error(WORKER)["message"], "session_turn_limit_exceeded")
        self.assertTrue(calls[1].endswith("after=936"))

    def test_relay_retries_use_same_session_and_prompt_ids_after_restart(self):
        self.api.lose_prompt_ack = True
        with self.assertRaises(server.ChatError):
            self.chat.relay(WORKER)
        before = self.chat.snapshot()["relays"][0]
        self.assertEqual(before["status"], "error")
        restored = server.TeamChat(self.api, self.temp.name, COORDINATOR)
        result = restored.relay(WORKER)
        self.assertEqual(result["successorID"], before["successorID"])
        self.assertEqual(len(self.api.prompts), 1)
        self.assertEqual(len(self.api.sessions), 3)

    def test_replaced_source_refuses_new_sends_without_losing_sent_ack(self):
        accepted = self.chat.send(WORKER, "Consigne déjà confirmée", "before-relay")
        successor = self.chat.relay(WORKER)["successorID"]
        before = len([call for call in self.api.calls if call[0] == "post"])
        self.assertEqual(self.chat.send(WORKER, "Consigne déjà confirmée", "before-relay"), accepted)
        with self.assertRaises(server.ChatError) as error:
            self.chat.send(WORKER, "Nouvelle consigne", "after-relay")
        self.assertEqual(error.exception.status, 409)
        self.assertEqual(len([call for call in self.api.calls if call[0] == "post"]), before)
        self.assertTrue(self.chat.send(successor, "Nouvelle consigne", "to-successor")["ok"])

    def test_retry_of_unconfirmed_send_never_resumes_a_replaced_source(self):
        self.api.lose_prompt_ack = True
        with self.assertRaises(server.ChatError):
            self.chat.send(WORKER, "Accusé perdu", "unconfirmed-before-relay")
        self.chat.relay(WORKER)
        before = len([call for call in self.api.calls if call[0] == "post"])
        with self.assertRaises(server.ChatError) as error:
            self.chat.send(WORKER, "Accusé perdu", "unconfirmed-before-relay")
        self.assertEqual(error.exception.status, 409)
        self.assertEqual(len([call for call in self.api.calls if call[0] == "post"]), before)
        self.assertEqual(len(self.api.prompts), 2)

    def test_failed_relay_remains_manually_retryable_after_restart_without_auto_retry(self):
        self.api.active = {WORKER: {"type": "running"}}
        self.chat.poll()
        self.api.active = {}
        self.api.sessions[WORKER]["outcome"] = "failed"
        self.api.sessions[WORKER]["time"]["updated"] += 1
        self.api.execution_errors[WORKER] = {"type": "UnknownError", "message": "session_turn_limit_exceeded"}
        self.api.lose_prompt_ack = True
        self.chat.poll()
        relay = self.chat.snapshot()["relays"][0]
        self.assertEqual(relay["status"], "error")
        before = len([call for call in self.api.calls if call[0] == "post"])
        restored = server.TeamChat(self.api, self.temp.name, COORDINATOR, relay_sessions=[WORKER])
        restored.poll()
        worker = next(item for item in restored.snapshot()["sessions"] if item["id"] == WORKER)
        self.assertEqual(worker["status"], "error")
        self.assertTrue(worker["canRelay"])
        self.assertEqual(len([call for call in self.api.calls if call[0] == "post"]), before)
        result = restored.relay(WORKER)
        self.assertEqual(result["successorID"], relay["successorID"])
        self.assertEqual(result["relay"]["status"], "queued")
        self.assertEqual(len(self.api.prompts), 1)

    def test_coordinator_relay_is_root_and_persistently_becomes_current(self):
        self.api.sessions[COORDINATOR]["parentID"] = "ses_obsolete_coordinator"
        result = self.chat.relay(COORDINATOR)
        self.assertNotIn("parentID", self.api.sessions[result["successorID"]])
        self.assertEqual(self.chat.snapshot()["coordinatorSessionID"], result["successorID"])
        restored = server.TeamChat(self.api, self.temp.name, COORDINATOR)
        self.assertEqual(restored.snapshot()["coordinatorSessionID"], result["successorID"])

    def test_reserved_relay_policy_preserves_content_visibility_and_messaging(self):
        self.chat = server.TeamChat(self.api, self.temp.name, COORDINATOR, relay_sessions=[COORDINATOR])
        self.api.active = {WORKER: {"type": "running"}}
        self.chat.poll()
        self.api.active = {}
        self.api.sessions[WORKER]["time"]["updated"] += 1
        self.api.histories[WORKER] = [assistant(error="session_turn_limit_exceeded")]
        self.chat.poll()
        state = self.chat.snapshot()
        worker = next(item for item in state["sessions"] if item["id"] == WORKER)
        self.assertEqual(worker["status"], "error")
        self.assertFalse(worker["canRelay"])
        self.assertEqual(state["relays"], [])
        self.assertEqual(state["relayPolicy"], {"mode": "reserved_sessions", "sessionIDs": [COORDINATOR]})
        for automatic in (False, True):
            with self.assertRaises(server.ChatError) as error:
                self.chat.relay(WORKER, automatic=automatic)
            self.assertEqual(error.exception.status, 403)
        self.assertTrue(self.chat.send(WORKER, "Consigne au responsable existant", "content-message")["ok"])
        self.assertEqual(len(self.chat.history(WORKER)["messages"]), 1)
        self.assertEqual(len(self.api.sessions), 2)

    def test_reserved_relay_policy_allows_confirmed_successors_after_restart(self):
        self.chat = server.TeamChat(self.api, self.temp.name, COORDINATOR, relay_sessions=[COORDINATOR])
        successor = self.chat.relay(COORDINATOR)["successorID"]
        restored = server.TeamChat(self.api, self.temp.name, COORDINATOR, relay_sessions=[COORDINATOR])
        self.assertEqual(restored.coordinator, successor)
        self.assertTrue(restored.relay_allowed(successor))
        next_successor = restored.relay(successor)["successorID"]
        again = server.TeamChat(self.api, self.temp.name, COORDINATOR, relay_sessions=[COORDINATOR])
        self.assertTrue(again.relay_allowed(next_successor))
        self.assertEqual(again.coordinator, next_successor)
        self.assertFalse(again.relay_allowed(WORKER))

    def test_reserved_relay_policy_does_not_inherit_unconfirmed_or_unrelated_mappings(self):
        for status in ("preparing", "created", "error"):
            with self.subTest(status=status):
                self.chat.store.data["relays"] = {
                    COORDINATOR: {"sourceID": COORDINATOR, "successorID": WORKER, "status": status}}
                self.chat.store.write()
                restricted = server.TeamChat(self.api, self.temp.name, COORDINATOR, relay_sessions=[COORDINATOR])
                self.assertFalse(restricted.relay_allowed(WORKER))
                self.assertEqual(restricted.coordinator, COORDINATOR)
        self.chat.store.data["relays"] = {
            WORKER: {"sourceID": WORKER, "successorID": "ses_unrelated", "status": "queued"}}
        self.chat.store.write()
        restricted = server.TeamChat(self.api, self.temp.name, COORDINATOR, relay_sessions=[COORDINATOR])
        self.assertFalse(restricted.relay_allowed("ses_unrelated"))
        self.assertFalse(server.TeamChat(self.api, self.temp.name, COORDINATOR, relay_sessions=[]).relay_allowed(COORDINATOR))

    def test_reserved_relay_policy_rejects_invalid_session_ids(self):
        for value in ("../wrong", "", None, 123):
            with self.subTest(value=value), self.assertRaises(server.ChatError):
                server.TeamChat(self.api, self.temp.name, COORDINATOR, relay_sessions=[value])

    def test_automatic_relay_depth_is_bounded(self):
        current = WORKER
        for _ in range(server.MAX_AUTO_RELAYS):
            current = self.chat.relay(current, automatic=True)["successorID"]
        with self.assertRaises(server.ChatError) as error:
            self.chat.relay(current, automatic=True)
        self.assertEqual(error.exception.status, 409)
        self.assertEqual(len(self.chat.snapshot()["relays"]), server.MAX_AUTO_RELAYS)

    def test_stale_relay_request_cannot_duplicate_a_resumed_worker(self):
        self.api.histories[WORKER] = [assistant(error="session_turn_limit_exceeded")]
        self.chat.poll()
        self.assertTrue(next(s for s in self.chat.snapshot()["sessions"] if s["id"] == WORKER)["canRelay"])
        # The worker resumes before the browser refreshes its old eligible state.
        self.api.active = {WORKER: {"type": "running"}}
        with self.assertRaises(server.ChatError) as error:
            self.chat.relay(WORKER)
        self.assertEqual(error.exception.status, 409)
        self.assertEqual(self.chat.snapshot()["relays"], [])
        self.assertEqual(self.api.prompts, {})

    def test_journal_refuses_another_project(self):
        self.chat.send(WORKER, "Instruction", "journal")
        with self.assertRaises(server.ChatError):
            server.StateStore(self.temp.name, Path(self.temp.name) / "different")

    def test_cli_query_and_prompt_are_argument_lists_without_shell(self):
        calls = []
        def runner(args, **kwargs):
            calls.append((args, kwargs))
            return SimpleNamespace(returncode=0, stdout='{"data": []}', stderr="PRIVATE_AUTH")
        api = server.OpenCodeAPI(executable="C:/opencode.exe", runner=runner)
        api.messages(WORKER, 5, kind="assistant")
        payload = {"text": '& calc.exe $(literal) `literal` "quoted"\nline two'}
        api.call("post", f"/api/session/{WORKER}/prompt", payload)
        args, options = calls[0]
        self.assertIn("?limit=5&order=desc&type=assistant", args[3])
        self.assertFalse(options["shell"])
        self.assertEqual(json.loads(calls[1][0][-1]), payload)
        self.assertEqual(calls[1][1]["cwd"], str(server.PROJECT))

    def test_cli_errors_never_expose_auth_or_raw_response(self):
        def runner(*_args, **_kwargs):
            return SimpleNamespace(returncode=1, stdout="PRIVATE_NATIVE", stderr="Bearer PRIVATE_TOKEN")
        api = server.OpenCodeAPI(executable="C:/opencode.exe", runner=runner)
        with self.assertRaises(server.ChatError) as error:
            api.session(WORKER)
        self.assertNotIn("PRIVATE", str(error.exception))


class HTTPTests(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.api = FakeAPI()
        self.chat = server.TeamChat(self.api, self.temp.name, COORDINATOR)
        self.http = server.ChatHTTPServer(("127.0.0.1", 0), self.chat)
        self.thread = threading.Thread(target=self.http.serve_forever, kwargs={"poll_interval": 0.01}, daemon=True)
        self.thread.start()
        self.addCleanup(self.stop_server)

    def stop_server(self):
        self.http.shutdown()
        self.http.server_close()
        self.thread.join(timeout=2)

    def request(self, method, path, body=None, headers=None):
        connection = http.client.HTTPConnection("127.0.0.1", self.http.server_port, timeout=3)
        values = {"Host": f"127.0.0.1:{self.http.server_port}", "Content-Type": "application/json", **(headers or {})}
        try:
            connection.request(method, path, body=json.dumps(body) if body is not None else None, headers=values)
            response = connection.getresponse()
            data = response.read()
            return response.status, data, dict(response.getheaders())
        finally:
            connection.close()

    def test_health_state_and_true_send(self):
        self.assertEqual(self.request("GET", "/health")[0], 200)
        self.chat.poll()
        status, data, _headers = self.request("GET", "/api/state")
        self.assertEqual(status, 200)
        self.assertTrue(json.loads(data)["connected"])
        status, data, _headers = self.request("POST", "/api/messages", {"sessionID": WORKER, "text": "Instruction HTTP", "requestID": "http-1"},
                                               {"Origin": f"http://127.0.0.1:{self.http.server_port}"})
        self.assertEqual(status, 200)
        self.assertEqual(self.api.prompts[json.loads(data)["messageID"]]["text"], "Instruction HTTP")

    def test_dns_rebinding_and_cross_origin_posts_are_rejected(self):
        payload = {"sessionID": WORKER, "text": "Refusée", "requestID": "csrf"}
        for headers in ({"Host": f"attacker.test:{self.http.server_port}"}, {"Host": "127.0.0.1:1"},
                        {"Origin": "https://attacker.test"}, {"Sec-Fetch-Site": "cross-site"}):
            status, _data, _headers = self.request("POST", "/api/messages", payload, headers)
            self.assertEqual(status, 403, headers)
        self.assertEqual(self.api.prompts, {})

    def test_http_relay_cannot_bypass_reservations(self):
        self.chat.relay_sessions = frozenset([COORDINATOR])
        status, data, _headers = self.request("POST", "/api/relay", {"sessionID": WORKER})
        self.assertEqual(status, 403)
        self.assertFalse(json.loads(data)["ok"])
        self.assertEqual(self.api.prompts, {})
        self.assertEqual(self.chat.snapshot()["relays"], [])

    def test_plain_forms_oversized_payloads_and_invalid_ids_are_rejected(self):
        payload = {"sessionID": WORKER, "text": "Instruction", "requestID": "bounded"}
        self.assertEqual(self.request("POST", "/api/messages", payload, {"Content-Type": "text/plain"})[0], 415)
        self.assertEqual(self.request("POST", "/api/messages", {**payload, "text": "x" * server.MAX_BODY})[0], 413)
        self.assertEqual(self.request("POST", "/api/relay", {"sessionID": "../bad"})[0], 400)
        self.assertEqual(self.request("GET", "/api/session/ses_worker/messages?limit=101")[0], 400)
        self.assertEqual(self.api.prompts, {})

    def test_paginated_history_excludes_private_parts(self):
        self.api.histories[WORKER].append({"id": "msg_private", "type": "assistant", "time": {"created": 1_796_600_000_900},
                                           "content": [{"type": "reasoning", "text": "PRIVATE_REASONING"}]})
        status, data, _headers = self.request("GET", f"/api/session/{WORKER}/messages?limit=1")
        self.assertEqual(status, 200)
        self.assertEqual(json.loads(data)["messages"], [])
        self.assertEqual(json.loads(data)["cursor"]["next"], "1")
        self.assertNotIn(b"PRIVATE", data)

    def test_static_allowlist_and_security_headers(self):
        for path in ("/server.py", "/state.json", "/../README.md", "/README.md"):
            self.assertEqual(self.request("GET", path)[0], 404)
        status, _data, headers = self.request("GET", "/")
        self.assertEqual(status, 200)
        self.assertIn("frame-ancestors 'none'", headers["Content-Security-Policy"])
        self.assertEqual(headers["X-Content-Type-Options"], "nosniff")

    def test_nonloopback_bind_is_refused(self):
        for host in ("0.0.0.0", "192.168.1.2", "::", "example.com"):
            with self.assertRaises(Exception):
                server.ChatHTTPServer((host, 0), self.chat)

    def test_listening_port_cannot_be_shared_with_another_chat(self):
        with self.assertRaises(OSError):
            with server.ChatHTTPServer(("127.0.0.1", self.http.server_port), self.chat):
                self.fail("A second chat must not share the listening port")


if __name__ == "__main__":
    unittest.main()
