#!/usr/bin/env python3
"""Build fixed archives from the renamed original ZIPs + the fixed/ patch tree.

Usage:
    python3 apply_fixes.py

Inputs (in this directory):
    apktool_smali_resources.zip   original apktool smali + resources dump
    jadx_sources.zip              original jadx Java sources dump
    fixed/apktool/...             patched/added apktool files
    fixed/jadx/...                patched/added jadx files

Outputs:
    apktool_smali_resources_fixed.zip
    jadx_sources_fixed.zip
"""
import shutil
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent
PAIRS = [
    ("apktool_smali_resources.zip", "apktool", "apktool_smali_resources_fixed.zip"),
    ("jadx_sources.zip", "jadx", "jadx_sources_fixed.zip"),
]


def build(src_name: str, kind: str, dst_name: str) -> None:
    src = ROOT / src_name
    patch_dir = ROOT / "fixed" / kind
    dst = ROOT / dst_name
    if not src.is_file():
        raise SystemExit(f"missing original archive: {src}")
    if not patch_dir.is_dir():
        raise SystemExit(f"missing patch tree: {patch_dir}")

    with zipfile.ZipFile(src, "r") as zin, zipfile.ZipFile(dst, "w", zipfile.ZIP_DEFLATED) as zout:
        covered = set()
        for item in zin.infolist():
            data = zin.read(item.filename)
            patch = patch_dir / item.filename
            if patch.is_file():
                data = patch.read_bytes()
                covered.add(item.filename)
            zout.writestr(item, data)
        for patch in sorted(patch_dir.rglob("*")):
            if patch.is_file():
                rel = patch.relative_to(patch_dir).as_posix()
                if rel not in covered:
                    zout.write(patch, rel)
                    print(f"  + added {rel}")
    print(f"wrote {dst_name} ({dst.stat().st_size:,} bytes)")


if __name__ == "__main__":
    for pair in PAIRS:
        build(*pair)
