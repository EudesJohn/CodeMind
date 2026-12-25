"""Start the local chat outside OpenCode's cancellable shell process tree."""

import argparse
from datetime import datetime, timezone
import json
import os
from pathlib import Path
import subprocess
import sys
from urllib.error import HTTPError, URLError
from urllib.request import ProxyHandler, Request, build_opener

from server import PROJECT, SESSION_ID


def confirmed_coordinator(requested, relays):
    """Resolve the requested coordinator's unambiguous, confirmed lineage."""
    if not isinstance(relays, list):
        return None
    current = requested
    seen = set()
    while current not in seen:
        seen.add(current)
        matches = [relay for relay in relays if isinstance(relay, dict) and relay.get("sourceID") == current]
        if not matches:
            return current
        if len(matches) != 1:
            return None
        relay = matches[0]
        if relay.get("status") != "queued":
            return current
        successor = relay.get("successorID")
        if not isinstance(successor, str) or not SESSION_ID.fullmatch(successor):
            return None
        current = successor
    return None


def start_with_windows_manager(command):
    # Windows' process manager creates this same-user local process independently
    # of the terminal job. Values travel as JSON, never as PowerShell source.
    script = """
$ErrorActionPreference = 'Stop'
$launchRequest = [Console]::In.ReadToEnd() | ConvertFrom-Json
$startup = New-CimInstance -ClassName Win32_ProcessStartup -ClientOnly -Property @{ ShowWindow = [UInt16]0 }
$result = Invoke-CimMethod -ClassName Win32_Process -MethodName Create -Arguments @{
    CommandLine = [string]$launchRequest.commandLine
    CurrentDirectory = [string]$launchRequest.directory
    ProcessStartupInformation = $startup
}
$result | Select-Object ReturnValue, ProcessId | ConvertTo-Json -Compress
"""
    result = subprocess.run(
        ["powershell.exe", "-NoLogo", "-NoProfile", "-NonInteractive", "-Command", script],
        input=json.dumps({"commandLine": subprocess.list2cmdline(command), "directory": str(PROJECT)}),
        capture_output=True, text=True, encoding="utf-8", errors="replace", timeout=25,
        creationflags=subprocess.CREATE_NO_WINDOW, check=True,
    )
    created = json.loads(result.stdout)
    if created.get("ReturnValue") != 0 or not created.get("ProcessId"):
        raise RuntimeError(f"Le gestionnaire Windows a refusé le lancement (code {created.get('ReturnValue')}).")
    return created["ProcessId"]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--port", type=int, default=8770)
    parser.add_argument("--coordinator", required=True)
    parser.add_argument("--relay-session", action="append", required=True)
    parser.add_argument("--state-dir", type=Path, required=True)
    parser.add_argument("--log-dir", type=Path, required=True)
    args = parser.parse_args()
    if not 1 <= args.port <= 65535 or any(not SESSION_ID.fullmatch(sid) for sid in [args.coordinator, *args.relay_session]):
        parser.error("Port ou identifiant de session invalide.")
    url = f"http://127.0.0.1:{args.port}"
    # Never stop or replace another listener. Reuse a matching process if present.
    opener = build_opener(ProxyHandler({}))
    try:
        with opener.open(Request(url + "/api/state"), timeout=3) as response:
            state = json.load(response)
    except HTTPError as exc:
        parser.exit(1, f"Un service occupe déjà ce port (HTTP {exc.code}).\n")
    except URLError as exc:
        if not isinstance(exc.reason, ConnectionRefusedError):
            parser.exit(1, "L'état du port ne peut pas être confirmé ; aucun second serveur lancé.\n")
    else:
        expected = {"mode": "reserved_sessions", "sessionIDs": sorted(set(args.relay_session))}
        coordinator = confirmed_coordinator(args.coordinator, state.get("relays", []))
        if (Path(state.get("project", "")).resolve() != PROJECT.resolve()
                or not state.get("stateDirectory")
                or Path(state["stateDirectory"]).resolve() != args.state_dir.resolve()
                or coordinator is None or state.get("coordinatorSessionID") != coordinator
                or state.get("relayPolicy") != expected):
            parser.exit(1, "Un autre serveur, journal ou attribution occupe ce port.\n")
        print(json.dumps({"status": "already_running", "url": url}, ensure_ascii=False))
        return

    state_dir = args.state_dir.resolve()
    log_dir = args.log_dir.resolve()
    state_dir.mkdir(parents=True, exist_ok=True)
    log_dir.mkdir(parents=True, exist_ok=True)
    stamp = datetime.now(timezone.utc).strftime("%Y%m%dT%H%M%S%fZ")
    log = log_dir / f"server-{stamp}.log"
    command = [sys.executable, "-B", "-X", "utf8", str(Path(__file__).with_name("server.py").resolve()),
               "--host", "127.0.0.1", "--port", str(args.port), "--coordinator", args.coordinator,
               "--state-dir", str(state_dir), "--log-file", str(log)]
    for session in args.relay_session:
        command.extend(["--relay-session", session])
    options = {"cwd": str(PROJECT), "stdin": subprocess.DEVNULL, "stderr": subprocess.STDOUT,
               "close_fds": True, "shell": False}
    if os.name == "nt":
        # Break out of the harness job as well as detaching the Windows console.
        options["creationflags"] = (subprocess.DETACHED_PROCESS | subprocess.CREATE_NEW_PROCESS_GROUP
                                    | subprocess.CREATE_BREAKAWAY_FROM_JOB)
    else:
        options["start_new_session"] = True
    method = "windows_job_breakaway" if os.name == "nt" else "new_process_session"
    try:
        with log.open("ab", buffering=0) as stream:
            process = subprocess.Popen(command, stdout=stream, **options)
        process_id = process.pid
    except PermissionError as exc:
        if os.name != "nt" or getattr(exc, "winerror", None) != 5:
            raise
        process_id = start_with_windows_manager(command)
        method = "windows_process_manager"
    receipt = {"at": datetime.now(timezone.utc).isoformat(), "status": "spawned_verification_pending",
               "pid": process_id, "url": url, "project": str(PROJECT), "command": command,
               "stateDirectory": str(state_dir), "log": str(log), "detached": True,
               "launchMethod": method, "windowsJobBreakawayRequested": os.name == "nt",
               "windowsJobBreakawayGranted": method == "windows_job_breakaway"}
    path = log_dir / f"launch-{stamp}.json"
    path.write_text(json.dumps(receipt, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(json.dumps({**receipt, "receipt": str(path)}, ensure_ascii=False))


if __name__ == "__main__":
    main()
