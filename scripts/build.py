#!/usr/bin/env python3
"""Build deterministic release assets in dist/ from the canonical skill folder."""
import hashlib
import json
import shutil
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
NAME = "tasneem-ui-ux"
SKILL = ROOT / "plugins" / NAME / "skills" / NAME
DIST = ROOT / "dist"

version = json.loads((ROOT / "plugins" / NAME / ".claude-plugin" / "plugin.json").read_text(encoding="utf-8"))["version"]
shutil.rmtree(DIST, ignore_errors=True)
DIST.mkdir()
files = sorted((p for p in SKILL.rglob("*") if p.is_file()), key=lambda p: p.relative_to(SKILL).as_posix())
versioned = DIST / f"{NAME}-v{version}.zip"
with zipfile.ZipFile(versioned, "w", zipfile.ZIP_DEFLATED) as archive:
    for path in files:
        info = zipfile.ZipInfo(f"{NAME}/{path.relative_to(SKILL).as_posix()}", (1980, 1, 1, 0, 0, 0))
        info.compress_type = zipfile.ZIP_DEFLATED
        info.external_attr = 0o644 << 16
        archive.writestr(info, path.read_bytes())

with zipfile.ZipFile(versioned) as archive:
    assert archive.testzip() is None, "corrupt archive"
    assert f"{NAME}/SKILL.md" in archive.namelist(), "SKILL.md missing"
    assert len(archive.namelist()) == len(files), "file count mismatch"

shutil.copy(versioned, DIST / f"{NAME}.zip")  # stable name for releases/latest/download
for script in ("install.sh", "install.ps1"):
    shutil.copy(ROOT / "scripts" / script, DIST / script)
sums = "".join(f"{hashlib.sha256(p.read_bytes()).hexdigest()}  {p.name}\n" for p in sorted(DIST.iterdir()))
(DIST / "SHA256SUMS.txt").write_bytes(sums.encode())
print(f"Built {versioned.name} with {len(files)} files")
print(sums, end="")
