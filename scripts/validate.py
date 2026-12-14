#!/usr/bin/env python3
"""Validate the skill, the plugin manifests and version consistency."""
import json
import re
import sys
from pathlib import Path

import yaml

ROOT = Path(__file__).resolve().parent.parent
NAME = "tasneem-ui-ux"
PLUGIN = ROOT / "plugins" / NAME
SKILL = PLUGIN / "skills" / NAME
errors = []


def check(ok, message):
    if not ok:
        errors.append(message)


def read(path):
    return path.read_text(encoding="utf-8")


# SKILL.md and its frontmatter
text = read(SKILL / "SKILL.md")
match = re.match(r"\A---\n(.*?)\n---\n", text, re.S)
check(match, "SKILL.md: missing YAML frontmatter")
meta = yaml.safe_load(match.group(1)) if match else {}
name = str(meta.get("name", ""))
description = str(meta.get("description", ""))
check(name == NAME, "SKILL.md: name must equal the folder name")
check(re.fullmatch(r"[a-z0-9]+(-[a-z0-9]+)*", name) and len(name) <= 64,
      "SKILL.md: name must be lowercase/hyphenated, max 64 characters")
check(0 < len(description) <= 1024, "SKILL.md: description must be 1-1024 characters")
allowed = {"name", "description", "license", "allowed-tools", "metadata", "compatibility"}
check(set(meta) <= allowed, f"SKILL.md: non-portable frontmatter keys {set(meta) - allowed}")

# JSON files
manifests = {}
for path in ROOT.rglob("*.json"):
    if ".git" in path.parts or "dist" in path.parts:
        continue
    try:
        manifests[path.relative_to(ROOT).as_posix()] = json.loads(read(path))
    except ValueError as exc:
        errors.append(f"{path.relative_to(ROOT)}: invalid JSON ({exc})")

market = manifests.get(".claude-plugin/marketplace.json", {})
plugin = manifests.get(f"plugins/{NAME}/.claude-plugin/plugin.json", {})
check(market.get("name") and market.get("owner", {}).get("name"), "marketplace.json: name and owner.name required")
for entry in market.get("plugins", []):
    check((ROOT / entry.get("source", "missing")).is_dir(), "marketplace.json: plugin source does not exist")
check([e.get("name") for e in market.get("plugins", [])] == [plugin.get("name")],
      "marketplace.json and plugin.json names differ")

# One version everywhere
version = plugin.get("version", "")
check(re.fullmatch(r"\d+\.\d+\.\d+", version), "plugin.json: version must be MAJOR.MINOR.PATCH")
check(str(meta.get("metadata", {}).get("version")) == version, "SKILL.md version differs from plugin.json")
check(f"## [{version}]" in read(ROOT / "CHANGELOG.md"), f"CHANGELOG.md has no section for {version}")
if len(sys.argv) > 1:
    check(sys.argv[1] == f"v{version}", f"tag {sys.argv[1]} does not match version {version}")

# Required files and relative references
for required in ("README.md", "README.ar.md", "LICENSE", "SECURITY.md", "CONTRIBUTING.md"):
    check((ROOT / required).is_file(), f"missing {required}")
check(read(ROOT / "LICENSE") == read(SKILL / "LICENSE.txt"), "LICENSE and skill LICENSE.txt differ")
refs = re.findall(r"`((?:references|workflows|evaluations|preferences|tokens|templates|demo|examples)/[\w./-]*)`", text)
refs += re.findall(r"`(README[\w-]*\.md)`", text)
for ref in refs:
    check((SKILL / ref).exists(), f"SKILL.md references missing path {ref}")
for doc in ROOT.glob("*.md"):
    for link in re.findall(r"\]\((?!https?:|#|mailto:)([^)#]+)", read(doc)):
        check((ROOT / link).exists(), f"{doc.name}: broken link {link}")
for path in SKILL.rglob("*"):
    check(not path.is_file() or path.stat().st_size > 0, f"empty file {path.name}")

# Obvious leaks
leak = re.compile(r"(gh[pousr]_[A-Za-z0-9]{20,}|sk-[A-Za-z0-9_-]{20,}|AKIA[0-9A-Z]{16}|BEGIN [A-Z ]*PRIVATE KEY|[A-Za-z]:\\Users\\|/Users/[a-z]|/home/[a-z])")
for path in SKILL.rglob("*"):
    if path.is_file():
        check(not leak.search(path.read_text(encoding="utf-8", errors="ignore")),
              f"possible secret or local path in {path.relative_to(ROOT)}")

for error in errors:
    print("ERROR:", error)
print(f"{'FAILED' if errors else 'OK'}: {len(errors)} error(s), {len(refs)} references checked, version {version}")
sys.exit(1 if errors else 0)
