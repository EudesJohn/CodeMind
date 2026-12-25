"""Local, standard-library bridge to OpenCode V2. Run with --help for options."""

from __future__ import annotations

import argparse
from concurrent.futures import ThreadPoolExecutor, as_completed
from copy import deepcopy
from datetime import datetime, timezone
import hashlib
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
import ipaddress
import json
import os
from pathlib import Path
import re
import shutil
import socket
import subprocess
import sys
import threading
from urllib.parse import parse_qs, urlencode, urlsplit


PROJECT = Path(__file__).resolve().parents[2]
DEFAULT_COORDINATOR = "ses_db0b8bc1affeu1orxIB9UYa4h3"
SESSION_ID = re.compile(r"ses_[A-Za-z0-9_-]{1,100}\Z")
REQUEST_ID = re.compile(r"[A-Za-z0-9_.:-]{1,128}\Z")
TURN_LIMIT = re.compile(r"session_turn_limit_exceeded|\b100\s+model\s+turns\b|100\s*轮", re.I)
AGENT_NOTICE = re.compile(r"^\[[^\]\r\n]{1,90}\b(ses_[A-Za-z0-9_-]{1,100})\]\s*")
DELEGATION = "You are a subagent spawned by another session.\n"
MAX_TEXT = 16_000
MAX_BODY = 80_000
MAX_MESSAGES = 2_000
RECENT_SESSIONS = 12
MAX_AUTO_RELAYS = 4
CONTINUITY_NOTICES = {
    "idle": "La coordination est au repos depuis au moins quinze minutes. Vérifie les dernières remises et poursuis la mission en cours. Vérifie toute campagne déjà lancée avant de continuer.",
    "review": "Une étape de vérification attend ton avis. Consulte evidence/supervision-20261213/independent/RELAIS.md et les nouveaux reçus de préparation ou de fin de compilation. Transmets le résultat à la coordination.",
    "handoff": "La session approche de sa limite. Actualise ta remise avec les tâches restantes, les preuves et les processus actifs. Prépare un relais unique et informe l’équipe.",
    "interruption": "La coordination ou le contrôle indépendant a rencontré une interruption. Vérifie son état et les relais confirmés dans le salon avant de réattribuer le travail restant.",
    "team": "Une équipe de contenu a rencontré une interruption. Vérifie ses derniers messages, les réservations et les éventuels relais avec son responsable.",
}
STATIC_FILES = {"/": "index.html", "/index.html": "index.html", "/app.js": "app.js", "/styles.css": "styles.css"}


def now_iso():
    return datetime.now(timezone.utc).isoformat(timespec="milliseconds").replace("+00:00", "Z")


def timestamp(value):
    if isinstance(value, (int, float)) and value > 0:
        try:
            return datetime.fromtimestamp(value / 1000, timezone.utc).isoformat(timespec="milliseconds").replace("+00:00", "Z")
        except (ValueError, OverflowError, OSError):
            pass
    return now_iso()


def same_directory(value, project=PROJECT):
    if not isinstance(value, str):
        return False
    return os.path.normcase(os.path.abspath(value)) == os.path.normcase(os.path.abspath(project))


def supervision_paths(project):
    """Follow the current reservation pointers, keeping old handoffs usable."""
    project = Path(project).resolve()
    ownership = project / "evidence/supervision-20261207/ownership.json"
    report = project / "docs/SUPERVISION-AGENTS-2026-12-07.md"
    try:
        record = json.loads(ownership.read_text(encoding="utf-8-sig"))
    except (OSError, ValueError):
        return report, ownership
    if not isinstance(record, dict):
        return report, ownership
    for key, current in (("currentReport", "report"), ("currentOwnership", "ownership")):
        relative = record.get(key)
        if not isinstance(relative, str):
            continue
        path = (project / relative).resolve()
        if not path.is_relative_to(project) or not path.is_file():
            continue
        if current == "report":
            report = path
        else:
            ownership = path
    return report, ownership


class ChatError(Exception):
    def __init__(self, message, status=502):
        super().__init__(message)
        self.status = status


def find_cli():
    """Use a native executable: .cmd would interpret query strings on Windows."""
    executable = shutil.which("opencode.exe")
    if executable:
        return executable
    if os.name != "nt":
        executable = shutil.which("opencode")
        if executable:
            return executable
    roots = []
    if os.environ.get("APPDATA"):
        roots.append(Path(os.environ["APPDATA"]) / "npm")
    for name in ("opencode", "opencode.cmd", "opencode.ps1"):
        wrapper = shutil.which(name)
        if wrapper:
            roots.append(Path(wrapper).parent)
    for root in roots:
        candidate = root / "node_modules" / "@opencode" / "cli" / "bin" / "opencode.exe"
        if candidate.is_file():
            return str(candidate)
    raise ChatError("Exécutable natif OpenCode introuvable. Installez la CLI OpenCode V2.", 503)


class OpenCodeAPI:
    def __init__(self, project=PROJECT, executable=None, runner=subprocess.run):
        self.project = Path(project).resolve()
        self.executable = executable or find_cli()
        if os.name == "nt" and Path(self.executable).suffix.lower() != ".exe":
            raise ChatError("La CLI doit être un exécutable natif .exe.", 503)
        self.runner = runner

    def call(self, method, path, body=None):
        output = self.command(method, path, body)
        try:
            response = json.loads(output)
        except (ValueError, TypeError) as exc:
            raise ChatError("Réponse OpenCode illisible.") from exc
        if not isinstance(response, dict) or "data" not in response:
            raise ChatError("Réponse OpenCode inattendue.")
        return response

    def command(self, method, path, body=None):
        args = [self.executable, "api", method.lower(), path]
        if body is not None:
            args += ["--data", json.dumps(body, ensure_ascii=False, separators=(",", ":"))]
        if os.name == "nt" and len(subprocess.list2cmdline(args).encode("utf-16-le")) // 2 >= 32_000:
            raise ChatError("Le message encodé est trop long pour la CLI Windows. Réduisez sa taille.", 413)
        try:
            result = self.runner(
                args, cwd=str(self.project), shell=False, capture_output=True,
                text=True, encoding="utf-8", errors="replace", timeout=40,
                creationflags=getattr(subprocess, "CREATE_NO_WINDOW", 0),
            )
        except subprocess.TimeoutExpired as exc:
            raise ChatError("OpenCode ne répond pas. La même demande peut être réessayée sans doublon.", 504) from exc
        except OSError as exc:
            raise ChatError("Impossible de joindre OpenCode par sa CLI.", 503) from exc
        # Neither stderr nor native provider responses are ever returned to the browser.
        if result.returncode:
            raise ChatError("La requête OpenCode a échoué. Réessayez avec le même identifiant de demande.")
        return result.stdout

    def session(self, session_id):
        return self.call("get", f"/api/session/{session_id}")["data"]

    def messages(self, session_id, limit=50, kind=None, cursor=None, order="desc"):
        query = {"limit": str(limit)}
        if cursor:
            query["cursor"] = cursor
        else:
            query["order"] = order
        if kind:
            query["type"] = kind
        return self.call("get", f"/api/session/{session_id}/message?{urlencode(query)}")

    def execution_error(self, session_id):
        """Inspect only recent lifecycle errors, including limits before a model turn.

        A high cursor first returns log.synced with the current sequence. The
        second query therefore reads at most the last 64 durable events, rather
        than downloading an entire session's tools and reasoning.
        """
        path = f"/api/experimental/session/{session_id}/log?follow=false&after="

        def events(output):
            for line in output.splitlines():
                if line.startswith("data: "):
                    try:
                        event = json.loads(line[6:])
                    except ValueError:
                        continue
                    if isinstance(event, dict):
                        yield event

        synced = list(events(self.command("get", path + "9007199254740991")))
        seq = next((event.get("seq") for event in synced if event.get("type") == "log.synced"), None)
        if not isinstance(seq, int) or seq < 0:
            raise ChatError("Journal des événements OpenCode indisponible.")
        latest = None
        for event in events(self.command("get", path + str(max(0, seq - 64)))):
            if event.get("type") not in ("session.execution.started", "session.execution.failed", "session.execution.succeeded", "session.execution.interrupted"):
                continue
            if event.get("data", {}).get("sessionID") != session_id:
                continue
            location = event.get("location")
            if location and not same_directory(location.get("directory"), self.project):
                continue
            if latest is None or event.get("durable", {}).get("seq", 0) > latest.get("durable", {}).get("seq", 0):
                latest = event
        if latest and latest["type"] == "session.execution.failed":
            return latest.get("data", {}).get("error")
        return None


class StateStore:
    """Atomic journal containing only public messages and bridge bookkeeping."""
    def __init__(self, directory, project=PROJECT):
        self.directory = Path(directory).resolve()
        self.directory.mkdir(parents=True, exist_ok=True)
        self.path = self.directory / "state.json"
        self.lock = threading.RLock()
        self.data = {"version": 1, "project": str(Path(project).resolve()), "relays": {}, "requests": {}, "messages": []}
        if self.path.exists():
            try:
                loaded = json.loads(self.path.read_text(encoding="utf-8"))
                if not same_directory(loaded.get("project"), project):
                    raise ValueError("project mismatch")
                if not all(isinstance(loaded.get(key), kind) for key, kind in (("relays", dict), ("requests", dict), ("messages", list))):
                    raise ValueError("invalid journal")
                self.data = loaded
            except (ValueError, OSError, AttributeError) as exc:
                raise ChatError("Le journal du chat est invalide ou appartient à un autre projet.", 503) from exc

    def write(self):
        with self.lock:
            temporary = self.path.with_suffix(".tmp")
            with temporary.open("w", encoding="utf-8", newline="\n") as stream:
                json.dump(self.data, stream, ensure_ascii=False, separators=(",", ":"))
                stream.flush()
                os.fsync(stream.fileno())
            os.replace(temporary, self.path)

    def handoff(self, session_id, text):
        path = self.directory / f"handoff_{session_id}.md"
        temporary = path.with_suffix(".tmp")
        with temporary.open("w", encoding="utf-8", newline="\n") as stream:
            stream.write(text)
            stream.flush()
            os.fsync(stream.fileno())
        os.replace(temporary, path)
        return path


def public_text(part):
    if not isinstance(part, dict) or part.get("type") != "text":
        return ""
    # The V2 schema leaves native opaque. Inspect only the known phase field;
    # none of the native data is projected, stored, logged or sent in a handoff.
    phase = part.get("phase")
    native = part.get("native")
    if phase is None and isinstance(native, dict):
        phase = native.get("phase")
    if phase is not None and phase not in ("commentary", "final", "final_answer"):
        return ""
    return part.get("text", "") if isinstance(part.get("text"), str) else ""


def project_message(raw, session):
    kind = raw.get("type")
    if kind == "assistant":
        text = "\n\n".join(filter(None, (public_text(part) for part in raw.get("content", []) if isinstance(part, dict))))
        role, author = "assistant", session.get("title") or session.get("agent") or "Assistant"
    elif kind in ("user", "synthetic"):
        text = raw.get("text", "")
        role, author = ("user", "Utilisateur") if kind == "user" else ("system", "Coordination entre agents")
    else:
        # System prompts, shell output, compactions and native events are private.
        return None
    if not isinstance(text, str) or not text.strip():
        return None
    # Background tool completions can arrive as user/synthetic messages.
    if re.search(r"<background-result\b|<system-update\b", text):
        return None
    message_id = raw.get("id")
    if not isinstance(message_id, str):
        return None
    return {"id": message_id, "sessionID": session["id"], "author": author,
            "role": role, "text": text[:MAX_TEXT], "createdAt": timestamp(raw.get("time", {}).get("created"))}


def session_error(messages):
    for raw in sorted((m for m in messages if isinstance(m, dict)), key=lambda m: m.get("time", {}).get("created", 0), reverse=True):
        if raw.get("type") != "assistant":
            continue
        error = raw.get("error")
        if isinstance(error, dict):
            # Inspect errors privately for the exact limit, never expose response bodies.
            is_limit = bool(TURN_LIMIT.search(json.dumps(error, ensure_ascii=False)))
            return is_limit, "Limite de session atteinte (100 tours)." if is_limit else "La session a rencontré une erreur."
        if raw.get("finish") == "error":
            return False, "La session a rencontré une erreur."
        # Ignore historical failures once a newer assistant turn succeeded/started.
        return False, None
    return False, None


class TeamChat:
    def __init__(self, api, state_dir, coordinator=DEFAULT_COORDINATOR, project=PROJECT, relay_sessions=None):
        if not SESSION_ID.fullmatch(coordinator):
            raise ChatError("Identifiant de coordinateur invalide.", 400)
        if relay_sessions is not None and any(not isinstance(sid, str) or not SESSION_ID.fullmatch(sid) for sid in relay_sessions):
            raise ChatError("Identifiant de session autorisée au relais invalide.", 400)
        self.relay_sessions = None if relay_sessions is None else frozenset(relay_sessions)
        self.project = Path(project).resolve()
        self.api = api
        self.store = StateStore(state_dir, self.project)
        self.coordinator = coordinator
        self.lock = self.store.lock
        self.actions = threading.RLock()
        self.poll_lock = threading.Lock()
        self.sessions = {}
        self.messages = {m["id"]: m for m in self.store.data["messages"]}
        self.active_seen = set()
        self.failure_cache = {}
        self.message_cache = {}
        self.connected = False
        self.updated_at = None
        self.connection_error = None
        # Follow durable coordinator mappings without waking the previous coordinator.
        seen = set()
        while self.coordinator in self.store.data["relays"] and self.coordinator not in seen:
            seen.add(self.coordinator)
            relay = self.store.data["relays"][self.coordinator]
            if relay.get("status") != "queued":
                break
            self.coordinator = relay["successorID"]

    def relay_allowed(self, session_id):
        if self.relay_sessions is None:
            return True
        with self.lock:
            allowed = set(self.relay_sessions)
            # Only a confirmed handoff transfers the same reservation to its successor.
            pending = list(self.store.data["relays"].values())
            while pending:
                remaining = []
                for relay in pending:
                    if relay.get("status") == "queued" and relay.get("sourceID") in allowed:
                        allowed.add(relay["successorID"])
                    else:
                        remaining.append(relay)
                if len(remaining) == len(pending):
                    break
                pending = remaining
            return session_id in allowed

    def checked_session(self, session_id):
        if not isinstance(session_id, str) or not SESSION_ID.fullmatch(session_id):
            raise ChatError("Identifiant de session invalide.", 400)
        session = self.api.session(session_id)
        if not isinstance(session, dict) or session.get("id") != session_id or not same_directory(session.get("location", {}).get("directory"), self.project):
            raise ChatError("Cette session n’appartient pas à ce projet.", 404)
        return session

    def merge_messages(self, messages, persist=False):
        with self.lock:
            for message in messages:
                if message:
                    self.messages[message["id"]] = message
            ordered = sorted(self.messages.values(), key=lambda m: (m["createdAt"], m["id"]))[-MAX_MESSAGES:]
            self.messages = {m["id"]: m for m in ordered}
            if persist:
                self.store.data["messages"] = ordered
                self.store.write()

    def display_messages(self, messages):
        # OpenCode may deliver agent assignments and signed team notices as
        # user prompts. Preserve the original instructions for a future relay.
        with self.lock:
            browser = {r["messageID"] for r in self.store.data["requests"].values()}
            transfers = {r.get("messageID") for r in self.store.data["relays"].values()}
            result = []
            for item in messages:
                message = item.copy()
                result.append(message)
                if message["role"] == "assistant" or message["id"] in browser:
                    continue
                text = message["text"]
                notice = AGENT_NOTICE.match(text)
                if message["id"] in transfers:
                    message.update(role="system", author="Relais de mission")
                elif text.startswith(DELEGATION):
                    message.update(role="system", author="Mission confiée à un agent", text=text[len(DELEGATION):])
                elif notice and (notice[1] in self.sessions or notice[1] == self.coordinator):
                    author = self.sessions.get(notice[1], {}).get("title") or "Coordination entre agents"
                    message.update(role="system", author=author, text=text[notice.end():] or text)
            return result

    def snapshot(self):
        with self.lock:
            sessions = deepcopy(list(self.sessions.values()))
            for session in sessions:
                relay = self.store.data["relays"].get(session["id"])
                if relay and relay.get("status") == "queued":
                    session["successorID"] = relay["successorID"]
                    session["status"] = "relayed"
                    session["canRelay"] = False
            result = {"project": str(self.project), "stateDirectory": str(self.store.directory.resolve()),
                      "coordinatorSessionID": self.coordinator,
                      "connected": self.connected, "updatedAt": self.updated_at,
                      "sessions": sorted(sessions, key=lambda s: (s["id"] != self.coordinator, s["title"].lower())),
                      "messages": self.display_messages(sorted(self.messages.values(), key=lambda m: (m["createdAt"], m["id"]))),
                      "relays": deepcopy(list(self.store.data["relays"].values())),
                      "relayPolicy": {"mode": "project" if self.relay_sessions is None else "reserved_sessions",
                                      "sessionIDs": sorted(self.relay_sessions or ())}}
            if self.connection_error:
                result["error"] = self.connection_error
            return result

    def poll(self):
        if not self.poll_lock.acquire(blocking=False):
            return
        try:
            with ThreadPoolExecutor(max_workers=2) as pool:
                active_future = pool.submit(self.api.call, "get", "/api/session/active")
                query = urlencode({"directory": str(self.project), "limit": "100", "order": "desc", "archived": "false"})
                listing_future = pool.submit(self.api.call, "get", f"/api/session?{query}")
                active = active_future.result()["data"]
                listing = listing_future.result()["data"]
            if not isinstance(active, dict) or not isinstance(listing, list):
                raise ChatError("Liste des sessions OpenCode invalide.")
            scoped = {s["id"]: s for s in listing if isinstance(s, dict) and SESSION_ID.fullmatch(s.get("id", ""))
                      and same_directory(s.get("location", {}).get("directory"), self.project)}
            # Active sessions can be older than the first page of recent sessions.
            wanted = set(active) | self.active_seen | {self.coordinator}
            with ThreadPoolExecutor(max_workers=4) as pool:
                missing = {pool.submit(self.checked_session, sid): sid for sid in wanted - scoped.keys()}
                for future in as_completed(missing):
                    try:
                        scoped[missing[future]] = future.result()
                    except ChatError:
                        continue
            self.active_seen.update(session_id for session_id in active if session_id in scoped and not scoped[session_id].get("time", {}).get("archived"))
            with self.lock:
                # The service connection is established before downloading history.
                # Publish sessions immediately so old, large threads do not keep
                # the whole chat unavailable during a cold start.
                if not self.sessions:
                    self.sessions = {
                        sid: {"id": sid, "title": info.get("title") or sid,
                              "parentID": info.get("parentID"), "agent": info.get("agent") or "",
                              "status": "archived" if info.get("time", {}).get("archived") else "running" if sid in active else "idle",
                              "canRelay": False}
                        for sid, info in scoped.items()
                    }
                    self.connected = True
                    self.updated_at = now_iso()
            recent = sorted(scoped, key=lambda sid: scoped[sid].get("time", {}).get("updated", 0), reverse=True)[:RECENT_SESSIONS]
            priority = set(recent) | set(active) | self.active_seen | {self.coordinator}
            fetched = {}
            failures = False
            with ThreadPoolExecutor(max_workers=4) as pool:
                futures = {}
                for session_id, session in scoped.items():
                    version = session.get("time", {}).get("updated")
                    cached = self.message_cache.get(session_id)
                    if session_id not in active and cached and cached[0] == version and not cached[2]:
                        fetched[session_id] = cached[1]
                    elif session_id not in priority:
                        # Historical conversations are fetched on demand by history().
                        # They must not delay live replies or block a cold start.
                        fetched[session_id] = cached[1] if cached else []
                    else:
                        futures[pool.submit(self.api.messages, session_id, 40)] = session_id
                for future in as_completed(futures):
                    try:
                        page = future.result()
                        if not isinstance(page.get("data"), list):
                            raise ChatError("Historique OpenCode invalide.")
                        fetched[futures[future]] = page["data"][:40]
                        self.message_cache[futures[future]] = (scoped[futures[future]].get("time", {}).get("updated"), page["data"][:40], futures[future] in active)
                        self.merge_messages((project_message(raw, scoped[futures[future]])
                                             for raw in page["data"][:40] if isinstance(raw, dict)))
                    except (ChatError, ValueError, TypeError):
                        failures = True
            sessions, projected, candidates = {}, [], []
            for session_id, session in scoped.items():
                raw_messages = fetched.get(session_id, [])
                is_limit, error = session_error(raw_messages)
                archived = bool(session.get("time", {}).get("archived"))
                running = session_id in active
                with self.lock:
                    relay_record = deepcopy(self.store.data["relays"].get(session_id))
                # A turn limit can fail execution before an assistant message exists.
                if (not is_limit and not running and not archived and session.get("outcome") == "failed"
                        and (session_id in self.active_seen or relay_record)):
                    key = (session_id, session.get("time", {}).get("updated"))
                    try:
                        if key not in self.failure_cache:
                            failure = self.api.execution_error(session_id)
                            self.failure_cache[key] = (bool(TURN_LIMIT.search(json.dumps(failure, ensure_ascii=False))), bool(failure))
                        is_limit, has_failure = self.failure_cache[key]
                        if has_failure:
                            error = "Limite de session atteinte (100 tours)." if is_limit else "La session a rencontré une erreur."
                    except ChatError:
                        failures = True
                retry_pending = bool(relay_record and relay_record.get("status") in ("preparing", "created", "error"))
                if retry_pending and not running and not archived:
                    error = error or "Le relais n’a pas été confirmé ; une reprise manuelle est nécessaire."
                status = "archived" if archived else "running" if running else "error" if error or session.get("outcome") == "failed" else "idle"
                model = session.get("model")
                can_relay = bool((is_limit or retry_pending) and status == "error" and self.relay_allowed(session_id)
                                 and session.get("agent") and isinstance(model, dict) and model.get("id") and model.get("providerID"))
                public = {"id": session_id, "title": session.get("title") or session_id,
                          "parentID": session.get("parentID"), "agent": session.get("agent") or "",
                          "status": status, "canRelay": can_relay}
                if error:
                    public["error"] = error
                sessions[session_id] = public
                projected.extend(project_message(raw, session) for raw in raw_messages if isinstance(raw, dict))
                if is_limit and not running and not archived and session_id in self.active_seen and self.relay_allowed(session_id):
                    candidates.append(session_id)
            with self.lock:
                self.sessions = sessions
                self.connected = not failures
                self.updated_at = now_iso()
                self.connection_error = "Certains historiques OpenCode sont temporairement indisponibles." if failures else None
                self.merge_messages(projected, persist=True)
            # Only sessions observed running by this process can trigger auto relay.
            for session_id in candidates:
                if session_id in self.store.data["relays"]:
                    continue
                try:
                    self.relay(session_id, automatic=True)
                except ChatError:
                    pass  # The durable relay record contains the public failure state.
        except (ChatError, OSError, ValueError, TypeError, KeyError) as exc:
            with self.lock:
                self.connected = False
                self.connection_error = str(exc) if isinstance(exc, ChatError) else "OpenCode est temporairement indisponible."
        finally:
            self.poll_lock.release()

    def history(self, session_id, limit=50, cursor=None):
        session = self.checked_session(session_id)
        page = self.api.messages(session_id, limit, cursor=cursor)
        messages = [project_message(raw, session) for raw in page["data"][:limit] if isinstance(raw, dict)]
        messages = sorted(filter(None, messages), key=lambda m: (m["createdAt"], m["id"]))
        self.merge_messages(messages, persist=True)
        return {"sessionID": session_id, "messages": self.display_messages(messages), "cursor": page.get("cursor", {})}

    def send(self, session_id, text, request_id):
        if not isinstance(text, str) or not text.strip() or len(text) > MAX_TEXT:
            raise ChatError(f"Le message doit contenir entre 1 et {MAX_TEXT} caractères.", 400)
        if not isinstance(request_id, str) or not REQUEST_ID.fullmatch(request_id):
            raise ChatError("requestID est obligatoire (1 à 128 caractères simples).", 400)
        fingerprint = hashlib.sha256(json.dumps([session_id, text], ensure_ascii=False).encode()).hexdigest()
        key = hashlib.sha256(request_id.encode()).hexdigest()
        with self.actions:
            with self.lock:
                previous = self.store.data["requests"].get(key)
                if previous and previous["fingerprint"] != fingerprint:
                    raise ChatError("Ce requestID a déjà été utilisé pour un autre message.", 409)
                if previous and previous.get("status") == "sent":
                    return {"ok": True, "messageID": previous["messageID"], "sessionID": previous["sessionID"]}
                relay = self.store.data["relays"].get(session_id)
                if relay and relay.get("status") == "queued":
                    raise ChatError("Cette session a été remplacée. Choisissez son relais pour une nouvelle consigne.", 409)
            session = self.checked_session(session_id)
            if session.get("time", {}).get("archived"):
                raise ChatError("Cette session est archivée.", 409)
            with self.lock:
                record = previous or {"fingerprint": fingerprint, "messageID": "msg_" + hashlib.sha256((str(self.project) + request_id).encode()).hexdigest()[:32],
                                      "sessionID": session_id, "createdAt": now_iso(), "status": "pending"}
                self.store.data["requests"][key] = record
                self.store.write()
            response = self.api.call("post", f"/api/session/{session_id}/prompt",
                                     {"id": record["messageID"], "text": text, "delivery": "steer", "resume": True})["data"]
            if not isinstance(response, dict) or response.get("id") != record["messageID"] or response.get("sessionID") != session_id:
                raise ChatError("OpenCode n’a pas confirmé la mise en file du message.")
            with self.lock:
                record["status"] = "sent"
                self.merge_messages([{"id": record["messageID"], "sessionID": session_id, "author": "Utilisateur", "role": "user",
                                      "text": text, "createdAt": record["createdAt"]}], persist=True)
            return {"ok": True, "messageID": record["messageID"], "sessionID": session_id}

    def continuity(self, session_id, coordinator, kind, request_id):
        """Deliver a fixed coordination notice under the same lock as a relay."""
        if (not isinstance(kind, str) or kind not in CONTINUITY_NOTICES or not isinstance(request_id, str)
                or not re.fullmatch(r"[a-f0-9]{32}", request_id)):
            raise ChatError("Notification de continuité invalide.", 400)
        with self.actions:
            if (self.relay_sessions is None or not isinstance(session_id, str)
                    or not self.relay_allowed(session_id) or coordinator != self.coordinator
                    or (kind in {"idle", "team"} and session_id != coordinator)):
                raise ChatError("La réservation de cette mission a changé.", 409)
            message_id = "msg_" + hashlib.sha256(f"continuity/{session_id}/{kind}/{request_id}".encode()).hexdigest()[:32]
            result = {"ok": True, "sessionID": session_id, "messageID": message_id}
            with self.lock:
                if any(sid in self.store.data["relays"] for sid in (coordinator, session_id)):
                    raise ChatError("Une transmission est en cours ou déjà effectuée.", 409)
                previous = self.store.data.get("continuity", {}).get(message_id)
                if previous == "sent":
                    return result
                if previous:
                    raise ChatError("Une notification attend la vérification de son accusé.", 409)
            session = self.checked_session(session_id)
            active = self.api.call("get", "/api/session/active")["data"]
            if (not isinstance(active, dict) or session.get("time", {}).get("archived")
                    or (session_id not in active and session.get("outcome") in {"failed", "interrupted"})
                    or (kind in {"idle", "review"} and session_id in active)):
                raise ChatError("L’état de la session ne permet plus cette notification.", 409)
            if kind == "idle":
                idle = session.get("time", {}).get("idle")
                if (session.get("outcome") != "succeeded" or not isinstance(idle, int)
                        or datetime.now(timezone.utc).timestamp() - idle / 1000 < 900):
                    raise ChatError("Le coordinateur a repris le travail.", 409)
            # Relire le registre après les appels OpenCode, toujours sous le verrou des transferts.
            _, registry = supervision_paths(self.project)
            try:
                owner = json.loads(registry.read_text(encoding="utf-8-sig"))
            except (OSError, ValueError) as exc:
                raise ChatError("Le registre de coordination est indisponible.", 409) from exc
            if (not isinstance(owner, dict) or owner.get("supervisorSessionID") != coordinator
                    or owner.get("buildOwnerSessionID") != coordinator
                    or owner.get("buildState") in {"completed", "delivery_verified", "cancelled_by_user", "cancelled"}
                    or not isinstance(owner.get("chatRuntime"), str)
                    or (self.project / owner["chatRuntime"]).resolve() != self.store.directory):
                raise ChatError("La mission a changé ou est terminée.", 409)
            with self.lock:
                self.store.data.setdefault("continuity", {})[message_id] = "pending"
                self.store.write()
            response = self.api.call("post", f"/api/session/{session_id}/synthetic", {
                "id": message_id, "delivery": "steer", "resume": session_id not in active,
                "description": "Suivi de la livraison Android", "text": "[Suivi de secours] " + CONTINUITY_NOTICES[kind],
            })["data"]
            if not isinstance(response, dict) or response.get("id") != message_id or response.get("sessionID") != session_id:
                raise ChatError("La notification n’a pas été confirmée.")
            with self.lock:
                self.store.data["continuity"][message_id] = "sent"
                self.store.write()
            return result

    def make_handoff(self, source, successor):
        first = self.api.messages(source["id"], 1, kind="user", order="asc")["data"]
        latest_users = self.api.messages(source["id"], 3, kind="user")["data"]
        public_assistant = []
        cursor = None
        for _ in range(4):
            page = self.api.messages(source["id"], 40, kind="assistant", cursor=cursor)
            public_assistant.extend(filter(None, (project_message(raw, source) for raw in page["data"][:40] if raw.get("type") == "assistant")))
            cursor = page.get("cursor", {}).get("next")
            if len(public_assistant) >= 4 or not cursor:
                break
        prompts = []
        seen = set()
        for raw in first[:1] + list(reversed(latest_users[:3])):
            message = project_message(raw, source)
            if message and message["id"] not in seen and raw.get("type") == "user":
                prompts.append(message["text"])
                seen.add(message["id"])
        follow_up = self.project / "docs" / "SUIVI-COMPILATION-2026-12-07.md"
        supervision, ownership = supervision_paths(self.project)
        current = (
            f"Lis aussi les attributions actuelles : {supervision} et {ownership}. "
            "Elles priment sur les responsabilités historiques du suivi de compilation. "
            "La coordination des contenus conserve ses auteurs et fichiers partagés ; ne les reprends pas. "
            "Aucun Flutter, pub ou Gradle avant son gel explicite avec inventaire, empreintes et revues. "
            "Si tu remplaces le superviseur, préviens directement la coordination des contenus et son soutien, "
            "puis consigne le transfert exclusif de supervision dans ces documents.\n\n"
        ) if supervision.is_file() and ownership.is_file() else ""
        recent = sorted(public_assistant, key=lambda m: m["createdAt"])[-4:]
        return (
            f"# Relais de session OpenCode\n\nSource : {source['id']}\nSuccesseur : {successor}\nProjet : {self.project}\n\n"
            "Reprends seulement les tâches encore ouvertes de cette mission. Préserve les modifications et les responsabilités des autres agents. "
            "Une interruption ou une limite de 100 tours ne signifie pas que le travail est terminé. Vérifie les preuves des bilans avant de conclure. "
            "Ne réaffecte aucun fichier à un autre agent de ta propre initiative. Ne crée pas de sous-agents sans autorisation applicable. "
            "La compilation reste centralisée chez le coordinateur, après stabilisation.\n\n" +
            current + f"Lis le suivi de compilation : {follow_up}. Conserve ses preuves historiques et consulte les attributions actuelles. "
            f"Le coordinateur courant est {successor if source['id'] == self.coordinator else self.coordinator}. Ne réveille pas les anciennes sessions archivées ou remplacées.\n\n"
            "## Instructions utilisateur de la mission\n\n" + "\n\n---\n\n".join(prompts)[:24_000] +
            "\n\n## Derniers bilans publics de la session\n\n" + "\n\n---\n\n".join(m["text"] for m in recent)[:24_000] +
            "\n\nCommence par identifier les restes vérifiables et continue uniquement ce périmètre. "
            "Signale les fichiers, les contrôles exécutés, les résultats et les limites dans tes messages publics.\n"
        )

    def relay(self, session_id, automatic=False, only_if_new=False):
        with self.actions:
            source = self.checked_session(session_id)
            if not self.relay_allowed(session_id):
                raise ChatError("Le relais de cette session appartient à sa coordination. Il est désactivé dans ce salon.", 403)
            if source.get("time", {}).get("archived"):
                raise ChatError("Cette session est archivée ; son relais automatique est désactivé.", 409)
            active = self.api.call("get", "/api/session/active")["data"]
            if not isinstance(active, dict):
                raise ChatError("L’activité de la session ne peut pas être confirmée.")
            if session_id in active:
                raise ChatError("Cette session travaille encore. Attendez son arrêt avant de créer un relais.", 409)
            with self.lock:
                existing = self.store.data["relays"].get(session_id)
                if existing and existing.get("status") == "queued":
                    return {"ok": True, "sessionID": session_id, "successorID": existing["successorID"], "relay": deepcopy(existing)}
                if existing and (only_if_new or automatic):
                    raise ChatError("Une transmission existe déjà. Vérifiez son état avant de la reprendre.", 409)
                if only_if_new and not self.sessions.get(session_id, {}).get("canRelay"):
                    raise ChatError("La limite de session n’est pas confirmée.", 409)
                parent_relay = next((r for r in self.store.data["relays"].values() if r.get("successorID") == session_id), None)
                depth = parent_relay.get("depth", 0) + 1 if parent_relay else 1
                if automatic and (depth > MAX_AUTO_RELAYS or sum(r.get("automatic", False) for r in self.store.data["relays"].values()) >= 12):
                    raise ChatError("La borne des relais automatiques est atteinte. Un relais manuel reste possible.", 409)
                if not source.get("agent") or not isinstance(source.get("model"), dict) or not source["model"].get("id") or not source["model"].get("providerID"):
                    raise ChatError("Le modèle ou l’agent de cette session est inconnu ; relais suspendu.", 409)
                if not existing:
                    digest = hashlib.sha256((str(self.project) + session_id).encode()).hexdigest()[:32]
                    existing = {"sourceID": session_id, "successorID": "ses_" + digest, "messageID": "msg_" + digest,
                                "status": "preparing", "automatic": automatic, "depth": depth,
                                "reason": "session_turn_limit_exceeded" if automatic else "user_request", "createdAt": now_iso(), "updatedAt": now_iso()}
                    self.store.data["relays"][session_id] = existing
                    self.store.write()
            try:
                handoff_path = self.store.directory / f"handoff_{session_id}.md"
                handoff = handoff_path.read_text(encoding="utf-8") if handoff_path.exists() else self.make_handoff(source, existing["successorID"])
                self.store.handoff(session_id, handoff)
                body = {"id": existing["successorID"], "title": ((source.get("title") or session_id) + " — relais")[:180],
                        "agent": source["agent"], "model": source["model"], "location": {"directory": str(self.project)},
                        "metadata": {"teamChatRelayFrom": session_id}}
                if session_id != self.coordinator:
                    coordinator = self.checked_session(self.coordinator)
                    if not coordinator.get("time", {}).get("archived"):
                        body["parentID"] = self.coordinator
                if isinstance(source.get("permissions"), list):
                    body["permissions"] = source["permissions"]
                created = self.api.call("post", "/api/session", body)["data"]
                if not isinstance(created, dict) or created.get("id") != existing["successorID"] or not same_directory(created.get("location", {}).get("directory"), self.project):
                    raise ChatError("OpenCode n’a pas confirmé la nouvelle session dans ce projet.")
                if created.get("agent") != source["agent"] or created.get("model") != source["model"]:
                    raise ChatError("Le modèle ou l’agent du successeur ne correspond pas à la session source.")
                with self.lock:
                    existing.update(status="created", updatedAt=now_iso())
                    existing.pop("error", None)
                    self.store.write()
                # Keep the complete handoff in a file; Windows command lines have
                # a 32K UTF-16 limit, including JSON quoting and executable paths.
                supervision, ownership = supervision_paths(self.project)
                prompt = (
                    f"Reprise autorisée de {session_id} dans {self.project}. "
                    f"Lis intégralement le handoff persistant : {handoff_path}\n"
                    "Ce fichier contient la mission utilisateur et les derniers bilans publics, sans raisonnement ni sorties outils. "
                    f"Lis aussi {self.project / 'docs' / 'SUIVI-COMPILATION-2026-12-07.md'}. "
                    f"Vérifie également {supervision} "
                    f"et {ownership} lorsqu’ils existent ; "
                    "leurs attributions actuelles priment sur un ancien handoff. "
                    "Reprends seulement les tâches encore ouvertes ; préserve les fichiers et les responsables existants. "
                    "Une limite de session ne signifie pas un achèvement. La compilation reste centralisée après stabilisation. "
                    "Continue la mission après ces lectures et présente des résultats vérifiés."
                )
                accepted = self.api.call("post", f"/api/session/{existing['successorID']}/prompt",
                                         {"id": existing["messageID"], "text": prompt, "delivery": "steer", "resume": True})["data"]
                if not isinstance(accepted, dict) or accepted.get("id") != existing["messageID"] or accepted.get("sessionID") != existing["successorID"]:
                    raise ChatError("OpenCode n’a pas confirmé la mise en file du relais.")
                with self.lock:
                    existing.update(status="queued", updatedAt=now_iso())
                    if session_id == self.coordinator:
                        self.coordinator = existing["successorID"]
                    self.sessions[created["id"]] = {"id": created["id"], "title": created.get("title") or created["id"],
                                                   "parentID": created.get("parentID"), "agent": created["agent"],
                                                   "status": "idle", "canRelay": False}
                    self.store.write()
                return {"ok": True, "sessionID": session_id, "successorID": existing["successorID"], "relay": deepcopy(existing)}
            except (ChatError, OSError) as exc:
                with self.lock:
                    existing.update(status="error", error=str(exc) if isinstance(exc, ChatError) else "Écriture du handoff impossible.", updatedAt=now_iso())
                    self.store.write()
                raise ChatError(existing["error"]) from exc


def loopback_host(value):
    try:
        if not ipaddress.ip_address(value).is_loopback:
            raise ValueError
    except ValueError:
        raise argparse.ArgumentTypeError("Utilisez une adresse IP de boucle locale, par exemple 127.0.0.1.") from None
    return value


class ChatHTTPServer(ThreadingHTTPServer):
    daemon_threads = True
    allow_reuse_address = os.name != "nt"

    def __init__(self, address, chat, static_dir=None):
        loopback_host(address[0])
        if ipaddress.ip_address(address[0]).version == 6:
            self.address_family = socket.AF_INET6
        self.chat = chat
        self.static_dir = Path(static_dir or Path(__file__).parent)
        super().__init__(address, ChatHandler)

    def server_bind(self):
        # Windows SO_REUSEADDR permits unrelated listeners to share a port.
        # Reserve it exclusively so a second project's chat cannot take over.
        if os.name == "nt" and hasattr(socket, "SO_EXCLUSIVEADDRUSE"):
            self.socket.setsockopt(socket.SOL_SOCKET, socket.SO_EXCLUSIVEADDRUSE, 1)
        super().server_bind()


class ChatHandler(BaseHTTPRequestHandler):
    server_version = "CoddyTeamChat/1"

    def setup(self):
        super().setup()
        self.connection.settimeout(15)

    def log_message(self, *_args):
        pass

    def end_headers(self):
        self.send_header("Cache-Control", "no-store")
        self.send_header("X-Content-Type-Options", "nosniff")
        self.send_header("Referrer-Policy", "no-referrer")
        self.send_header("Content-Security-Policy", "default-src 'self'; script-src 'self'; style-src 'self'; connect-src 'self'; img-src 'self' data:; object-src 'none'; base-uri 'none'; frame-ancestors 'none'; form-action 'self'")
        super().end_headers()

    def json_response(self, status, body):
        data = json.dumps(body, ensure_ascii=False).encode("utf-8")
        self.send_response(status)
        self.send_header("Content-Type", "application/json; charset=utf-8")
        self.send_header("Content-Length", str(len(data)))
        self.end_headers()
        self.wfile.write(data)

    def check_host(self):
        values = self.headers.get_all("Host", [])
        if len(values) != 1:
            raise ChatError("En-tête Host invalide.", 403)
        try:
            parsed = urlsplit("http://" + values[0])
            host = parsed.hostname
            port = parsed.port or 80
            valid = host == "localhost" or ipaddress.ip_address(host).is_loopback
        except (ValueError, TypeError):
            raise ChatError("En-tête Host invalide.", 403) from None
        if not valid or port != self.server.server_port or parsed.username or parsed.password or parsed.path or parsed.query or parsed.fragment:
            raise ChatError("Seules les requêtes locales sont acceptées.", 403)
        return values[0]

    def check_origin(self, host):
        origins = self.headers.get_all("Origin", [])
        if len(origins) > 1 or (origins and origins[0] != "http://" + host):
            raise ChatError("L’origine de la requête est refusée.", 403)
        fetch_site = self.headers.get("Sec-Fetch-Site")
        if fetch_site and fetch_site not in ("same-origin", "none"):
            raise ChatError("L’origine de la requête est refusée.", 403)
        # JSON + exact-origin when present rejects browser form and fetch CSRF.
        if self.headers.get_content_type() != "application/json":
            raise ChatError("Content-Type application/json est obligatoire.", 415)

    def do_GET(self):
        try:
            self.check_host()
            url = urlsplit(self.path)
            if url.path == "/health":
                state = self.server.chat.snapshot()
                self.json_response(200, {"ok": True, "connected": state["connected"], "updatedAt": state["updatedAt"]})
            elif url.path == "/api/state":
                self.json_response(200, self.server.chat.snapshot())
            elif match := re.fullmatch(r"/api/session/(ses_[A-Za-z0-9_-]{1,100})/messages", url.path):
                query = parse_qs(url.query)
                try:
                    limit = int(query.get("limit", ["50"])[0])
                except ValueError:
                    raise ChatError("Limite invalide.", 400) from None
                cursor = query.get("cursor", [None])[0]
                if not 1 <= limit <= 100 or (cursor and len(cursor) > 4096):
                    raise ChatError("Pagination invalide.", 400)
                self.json_response(200, self.server.chat.history(match[1], limit, cursor))
            elif url.path in STATIC_FILES:
                path = self.server.static_dir / STATIC_FILES[url.path]
                if not path.is_file():
                    raise ChatError("Fichier introuvable.", 404)
                data = path.read_bytes()
                mime = {".html": "text/html", ".js": "text/javascript", ".css": "text/css"}[path.suffix]
                self.send_response(200)
                self.send_header("Content-Type", mime + "; charset=utf-8")
                self.send_header("Content-Length", str(len(data)))
                self.end_headers()
                self.wfile.write(data)
            else:
                raise ChatError("Route introuvable.", 404)
        except ChatError as exc:
            self.json_response(exc.status, {"ok": False, "error": str(exc)})
        except (OSError, ValueError, TypeError, KeyError):
            self.json_response(500, {"ok": False, "error": "Le serveur local n’a pas pu traiter la requête."})

    def do_POST(self):
        try:
            host = self.check_host()
            self.check_origin(host)
            if self.headers.get("Transfer-Encoding") or len(self.headers.get_all("Content-Length", [])) != 1:
                raise ChatError("Une taille de requête explicite est obligatoire.", 400)
            try:
                size = int(self.headers["Content-Length"])
            except ValueError:
                raise ChatError("Taille de requête invalide.", 400) from None
            if not 0 < size <= MAX_BODY:
                raise ChatError("La requête est trop volumineuse.", 413)
            try:
                body = json.loads(self.rfile.read(size).decode("utf-8"))
            except (ValueError, UnicodeError):
                raise ChatError("Corps JSON invalide.", 400) from None
            if not isinstance(body, dict):
                raise ChatError("Un objet JSON est obligatoire.", 400)
            if self.path == "/api/messages":
                result = self.server.chat.send(body.get("sessionID"), body.get("text"), body.get("requestID"))
            elif self.path == "/api/continuity":
                result = self.server.chat.continuity(body.get("sessionID"), body.get("coordinatorSessionID"),
                                                     body.get("kind"), body.get("requestID"))
            elif self.path == "/api/relay":
                result = self.server.chat.relay(body.get("sessionID"), only_if_new=body.get("onlyIfNew") is True)
            else:
                raise ChatError("Route introuvable.", 404)
            self.json_response(200, result)
        except ChatError as exc:
            self.json_response(exc.status, {"ok": False, "error": str(exc)})
        except (OSError, ValueError, TypeError, KeyError):
            self.json_response(500, {"ok": False, "error": "Le serveur local n’a pas pu traiter la requête."})


class InstanceLock:
    """An OS lock prevents two processes from issuing the same journal's relays."""
    def __init__(self, directory):
        self.path = Path(directory) / "server.lock"
        self.stream = None

    def __enter__(self):
        self.path.parent.mkdir(parents=True, exist_ok=True)
        self.stream = self.path.open("a+b")
        self.stream.seek(0)
        try:
            if os.name == "nt":
                import msvcrt
                if self.path.stat().st_size == 0:
                    self.stream.write(b"0")
                    self.stream.flush()
                self.stream.seek(0)
                msvcrt.locking(self.stream.fileno(), msvcrt.LK_NBLCK, 1)
            else:
                import fcntl
                fcntl.flock(self.stream.fileno(), fcntl.LOCK_EX | fcntl.LOCK_NB)
        except OSError as exc:
            self.stream.close()
            raise ChatError("Un autre serveur utilise déjà ce répertoire d’état.", 503) from exc
        return self

    def __exit__(self, *_args):
        self.stream.close()


def main(argv=None):
    default_state = Path(os.environ.get("LOCALAPPDATA", Path.home() / ".local" / "state")) / "CoddyTeamChat" / hashlib.sha256(str(PROJECT).encode()).hexdigest()[:12]
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--host", type=loopback_host, default="127.0.0.1")
    parser.add_argument("--port", type=int, default=8770)
    parser.add_argument("--coordinator", default=DEFAULT_COORDINATOR)
    parser.add_argument("--relay-session", action="append", default=None,
                        help="Session réservée dont le salon peut assurer le relais (option répétable ; inclut ses successeurs confirmés).")
    parser.add_argument("--state-dir", type=Path, default=default_state)
    parser.add_argument("--log-file", type=Path, help="Journal local du processus, utile pour un lancement sans console.")
    args = parser.parse_args(argv)
    if not 1 <= args.port <= 65535:
        parser.error("Le port doit être compris entre 1 et 65535.")
    if args.log_file:
        args.log_file.parent.mkdir(parents=True, exist_ok=True)
        sys.stdout = sys.stderr = args.log_file.open("a", encoding="utf-8", buffering=1)
    stop = threading.Event()
    try:
        with InstanceLock(args.state_dir):
            chat = TeamChat(OpenCodeAPI(), args.state_dir, args.coordinator, relay_sessions=args.relay_session)
            with ChatHTTPServer((args.host, args.port), chat) as server:
                def refresh():
                    while not stop.is_set():
                        chat.poll()
                        stop.wait(5)
                worker = threading.Thread(target=refresh, name="opencode-poll", daemon=True)
                worker.start()
                host = f"[{args.host}]" if ":" in args.host else args.host
                print(f"Chat local : http://{host}:{args.port}", flush=True)
                print(f"Projet : {PROJECT}\nÉtat persistant : {args.state_dir}", flush=True)
                try:
                    server.serve_forever(poll_interval=0.3)
                finally:
                    stop.set()
    except KeyboardInterrupt:
        return 0
    except (ChatError, OSError) as exc:
        parser.exit(1, f"Erreur : {exc}\n")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
