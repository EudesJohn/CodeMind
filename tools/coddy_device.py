"""Observe the connected Coddy installation using the standard Android ADB tools."""

from __future__ import annotations

import argparse
from datetime import datetime
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import xml.etree.ElementTree as ET


PACKAGE = "tech.coddy.coddyapp"
ACTIVITY = f"{PACKAGE}/.MainActivity"
ROOT = Path(__file__).resolve().parents[1]


def find_adb(explicit: str | None) -> str:
    candidates = [explicit, shutil.which("adb")]
    for variable in ("ANDROID_HOME", "ANDROID_SDK_ROOT"):
        if os.environ.get(variable):
            candidates.append(str(Path(os.environ[variable]) / "platform-tools" / "adb.exe"))
    candidates.extend([
        r"D:\android\sdk\platform-tools\adb.exe",
        r"C:\platform-tools\adb.exe",
        str(Path.home() / "AppData/Local/Android/Sdk/platform-tools/adb.exe"),
    ])
    if explicit and not Path(explicit).is_file():
        raise RuntimeError(f"Binaire ADB introuvable : {explicit}")
    for candidate in candidates:
        if candidate and Path(candidate).is_file():
            return candidate
    raise RuntimeError("ADB introuvable. Utiliser --adb avec le chemin vers adb.exe.")


def run(adb: str, serial: str | None, *args: str) -> bytes:
    command = [adb]
    if serial:
        command += ["-s", serial]
    result = subprocess.run(command + list(args), capture_output=True, timeout=40)
    if result.returncode:
        message = result.stderr.decode("utf-8", errors="replace").strip()
        raise RuntimeError(f"Echec ADB ({result.returncode}) : {message}")
    return result.stdout


def text(adb: str, serial: str | None, *args: str) -> str:
    return run(adb, serial, *args).decode("utf-8", errors="replace").strip()


def device_serial(adb: str, requested: str | None) -> str:
    rows = text(adb, None, "devices").splitlines()[1:]
    devices = [row.split() for row in rows if row.strip()]
    ready = [row[0] for row in devices if len(row) >= 2 and row[1] == "device"]
    if requested:
        if requested not in ready:
            raise RuntimeError("Le telephone demande est absent, hors ligne ou non autorise.")
        return requested
    if len(ready) != 1:
        raise RuntimeError("Brancher et autoriser un seul telephone, ou preciser --serial.")
    return ready[0]


def focus(adb: str, serial: str) -> str:
    windows = text(adb, serial, "shell", "dumpsys", "window")
    return next((line.strip() for line in windows.splitlines() if "mCurrentFocus=" in line), "")


def inspect(adb: str, serial: str) -> dict:
    packages = text(adb, serial, "shell", "pm", "list", "packages", PACKAGE).splitlines()
    if f"package:{PACKAGE}" not in packages:
        raise RuntimeError("Coddy n'est pas installe sur le telephone selectionne.")
    package_info = text(adb, serial, "shell", "dumpsys", "package", PACKAGE)
    properties = {}
    for field, expression in {
        "version_name": r"versionName=([^\s]+)",
        "version_code": r"versionCode=(\d+)",
        "min_sdk": r"minSdk=(\d+)",
        "target_sdk": r"targetSdk=(\d+)",
        "abi": r"primaryCpuAbi=([^\s]+)",
    }.items():
        match = re.search(expression, package_info)
        properties[field] = match.group(1) if match else None
    return {
        "captured_at": datetime.now().astimezone().isoformat(),
        "package": PACKAGE,
        "app": properties,
        "device": {
            "model": text(adb, serial, "shell", "getprop", "ro.product.model"),
            "android": text(adb, serial, "shell", "getprop", "ro.build.version.release"),
            "size": text(adb, serial, "shell", "wm", "size"),
            "density": text(adb, serial, "shell", "wm", "density"),
        },
        "focus": focus(adb, serial),
    }


def capture(adb: str, serial: str, label: str, image_only: bool = False) -> dict:
    if not re.fullmatch(r"[A-Za-z0-9][A-Za-z0-9_-]{0,79}", label):
        raise RuntimeError("Label attendu : lettres, chiffres, tirets, 80 caracteres maximum.")
    current_focus = focus(adb, serial)
    if f"{PACKAGE}/" not in current_focus:
        raise RuntimeError("Capture refusee : deverrouiller le telephone et afficher Coddy.")
    stamp = datetime.now().astimezone().strftime("%Y%m%d-%H%M%S-%f")
    target = ROOT / "evidence" / "screens" / f"{stamp}-{label}"
    target.parent.mkdir(parents=True, exist_ok=True)
    image = run(adb, serial, "exec-out", "screencap", "-p")
    if not image.startswith(b"\x89PNG\r\n\x1a\n"):
        raise RuntimeError("La capture retournee par ADB n'est pas un PNG valide.")
    if f"{PACKAGE}/" not in focus(adb, serial):
        raise RuntimeError("L'application au premier plan a change pendant la capture.")
    target.with_suffix(".png").write_bytes(image)
    metadata = {
        "captured_at": datetime.now().astimezone().isoformat(),
        "package": PACKAGE,
        "label": label,
        "focus": current_focus,
        "png": str(target.with_suffix(".png").relative_to(ROOT)),
    }
    remote = f"/data/local/tmp/coddy-rebuild-{stamp}.xml"
    try:
        if image_only:
            metadata["xml_status"] = "not_requested"
        else:
            dump_report = text(adb, serial, "shell", "uiautomator", "dump", remote)
            if "ERROR:" in dump_report:
                raise RuntimeError(dump_report)
            raw_xml = run(adb, serial, "exec-out", "cat", remote)
            tree = ET.fromstring(raw_xml)
            if not any(node.attrib.get("package") == PACKAGE for node in tree.iter("node")):
                raise RuntimeError("L'arbre d'interface ne contient pas Coddy.")
            target.with_suffix(".xml").write_bytes(raw_xml)
            metadata["xml"] = str(target.with_suffix(".xml").relative_to(ROOT))
            metadata["node_count"] = sum(1 for _ in tree.iter("node"))
    except (RuntimeError, ET.ParseError, subprocess.TimeoutExpired) as error:
        metadata["xml_warning"] = str(error)
    finally:
        if not image_only:
            run(adb, serial, "shell", "rm", "-f", remote)
    target.with_suffix(".json").write_text(
        json.dumps(metadata, ensure_ascii=False, indent=2) + "\n", encoding="utf-8"
    )
    return metadata


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--adb", help="Chemin explicite vers adb.exe")
    parser.add_argument("--serial", help="Telephone a utiliser si plusieurs sont connectes")
    commands = parser.add_subparsers(dest="command", required=True)
    commands.add_parser("inspect", help="Lire les informations techniques sans les modifier")
    commands.add_parser("launch", help="Ouvrir Coddy, sans modifier ses donnees")
    capture_parser = commands.add_parser("capture", help="Sauvegarder l'ecran et son arbre UI")
    capture_parser.add_argument("--label", required=True)
    capture_parser.add_argument("--image-only", action="store_true", help="Ne pas demander l'arbre UI")
    args = parser.parse_args()
    try:
        adb = find_adb(args.adb)
        serial = device_serial(adb, args.serial)
        if args.command == "inspect":
            result = inspect(adb, serial)
        elif args.command == "launch":
            result = {"launch": text(adb, serial, "shell", "am", "start", "-W", "-n", ACTIVITY)}
        else:
            result = capture(adb, serial, args.label, args.image_only)
        print(json.dumps(result, ensure_ascii=False, indent=2))
        return 0
    except (RuntimeError, OSError, subprocess.TimeoutExpired) as error:
        print(f"Erreur : {error}", file=sys.stderr)
        return 1


if __name__ == "__main__":
    raise SystemExit(main())
