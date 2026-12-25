"""Verify real runtime bytes in a Flutter Web directory or Android APK.

This command does not build, install, execute learner code or access the network.
Use --sources-only to check vendor integrity before the coordinator builds.
"""

from __future__ import annotations

import argparse
import hashlib
import json
from pathlib import Path
import sys
import zipfile


SOURCE = Path(__file__).resolve().parents[1] / "app" / "assets" / "runtime"
CONTROLLERS = (
    "code_runner_android.html",
    "code_runner_android.js",
    "code_runner_frame.html",
    "code_runner_host.js",
    "code_runner_worker.js",
    "vendor-manifest.json",
)


def sha256(value: bytes) -> str:
    return hashlib.sha256(value).hexdigest()


def reference_files() -> dict[str, bytes]:
    manifest = json.loads((SOURCE / "vendor-manifest.json").read_text("utf-8"))
    expected = {name: (SOURCE / name).read_bytes() for name in CONTROLLERS}
    for item in manifest["files"]:
        name = item["file"]
        if Path(name).name != name or name in expected:
            raise ValueError(f"Invalid or duplicate vendor asset: {name}")
        content = (SOURCE / name).read_bytes()
        if len(content) != item["bytes"] or sha256(content) != item["sha256"]:
            raise ValueError(f"Vendor integrity mismatch: {name}")
        expected[name] = content
    return expected


def verify_bytes(name: str, content: bytes, reference: bytes) -> None:
    if len(content) != len(reference) or sha256(content) != sha256(reference):
        raise ValueError(f"Bundle differs from verified source: {name}")


def verify_directory(root: Path, expected: dict[str, bytes]) -> Path:
    candidates = (
        root / "assets" / "assets" / "runtime",  # Flutter Web output root.
        root / "assets" / "runtime",  # Flutter asset root.
        root / "assets" / "flutter_assets" / "assets" / "runtime",
        root / "flutter_assets" / "assets" / "runtime",
        root,
    )
    directory = next(
        (path for path in candidates if (path / "vendor-manifest.json").is_file()),
        None,
    )
    if directory is None:
        raise ValueError(f"No bundled assets/runtime directory in {root}")
    if directory.resolve() == SOURCE.resolve():
        raise ValueError("Use --sources-only for source assets; provide a build output to verify a bundle")
    for name, reference in expected.items():
        verify_bytes(name, (directory / name).read_bytes(), reference)
    return directory


def verify_apk(path: Path, expected: dict[str, bytes]) -> None:
    with zipfile.ZipFile(path) as archive:
        prefix = "assets/flutter_assets/assets/runtime/"
        names = archive.namelist()
        for name, reference in expected.items():
            key = prefix + name
            if names.count(key) != 1:
                raise ValueError(f"APK must contain exactly one {key}")
            if archive.getinfo(key).file_size != len(reference):
                raise ValueError(f"Unexpected APK asset size: {name}")
            verify_bytes(name, archive.read(key), reference)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("bundle", nargs="?", type=Path, help="Flutter Web output directory or Android APK")
    parser.add_argument("--sources-only", action="store_true", help="Check vendor integrity only; does not prove packaging")
    args = parser.parse_args()
    if args.sources_only == (args.bundle is not None):
        parser.error("provide either a bundle path or --sources-only")
    try:
        expected = reference_files()
        if args.sources_only:
            label = "source assets only (packaging not checked)"
        elif args.bundle.is_dir():
            label = str(verify_directory(args.bundle, expected))
        else:
            verify_apk(args.bundle, expected)
            label = str(args.bundle)
        print(f"PASS: {len(expected)} runtime assets, {sum(map(len, expected.values())):,} bytes; {label}")
        return 0
    except (OSError, ValueError, KeyError, zipfile.BadZipFile) as error:
        print(f"FAIL: {error}", file=sys.stderr)
        return 1


if __name__ == "__main__":
    raise SystemExit(main())
