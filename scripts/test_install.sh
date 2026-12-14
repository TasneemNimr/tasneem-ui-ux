#!/usr/bin/env bash
# Clean-environment test of install.sh using the locally built ZIP.
set -euo pipefail
cd "$(dirname "$0")/.."
T="$(mktemp -d)"; trap 'rm -rf "$T"' EXIT
export CLAUDE_CONFIG_DIR="$T/config"
run() { bash scripts/install.sh "$@"; }
D="$CLAUDE_CONFIG_DIR/skills/tasneem-ui-ux"
pass() { echo "PASS: $1"; }
fail() { echo "FAIL: $1"; exit 1; }

run --source dist/tasneem-ui-ux.zip >/dev/null && [ -f "$D/SKILL.md" ] && pass "clean install" || fail "clean install"
run --source dist/tasneem-ui-ux.zip >/dev/null && pass "reinstall/update unmodified" || fail "update"
echo "mine" >> "$D/preferences/feedback-log.md"
if run --source dist/tasneem-ui-ux.zip >/dev/null 2>&1; then fail "overwrote user changes"; fi
grep -q mine "$D/preferences/feedback-log.md" && pass "user changes protected" || fail "changes lost"
if run --uninstall >/dev/null 2>&1; then fail "removed modified copy without --force"; fi
pass "modified copy not removed without --force"
run --source dist/tasneem-ui-ux.zip --force >/dev/null
grep -rq mine "$CLAUDE_CONFIG_DIR/skill-backups" && pass "--force keeps a backup" || fail "no backup"
run --uninstall >/dev/null && [ ! -e "$D" ] && pass "uninstall" || fail "uninstall"
mkdir "$T/project"
run --project "$T/project" --source dist/tasneem-ui-ux.zip >/dev/null && [ -f "$T/project/.claude/skills/tasneem-ui-ux/SKILL.md" ] && pass "project install" || fail "project install"
