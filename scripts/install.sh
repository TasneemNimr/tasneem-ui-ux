#!/usr/bin/env bash
# Install, update or remove the tasneem-ui-ux skill for Claude Code (macOS / Linux).
set -euo pipefail

NAME="tasneem-ui-ux"
REPO="TasneemNimr/tasneem-ui-ux"
PROJECT="" SOURCE="" VERSION="" FORCE=0 UNINSTALL=0

usage() {
  cat <<USAGE
Usage: install.sh [options]
  (no options)       install or update for your user (~/.claude/skills)
  --project DIR      install into DIR/.claude/skills instead
  --version X.Y.Z    install a specific release (default: latest)
  --source FILE.zip  install from a local ZIP instead of downloading
  --force            replace a modified copy (it is backed up first)
  --uninstall        remove the skill
USAGE
}
die() { echo "Error: $*" >&2; exit 1; }

while [ $# -gt 0 ]; do
  case "$1" in
    --project) PROJECT="${2:?--project needs a folder}"; shift 2 ;;
    --version) VERSION="${2:?--version needs a number}"; shift 2 ;;
    --source)  SOURCE="${2:?--source needs a file}"; shift 2 ;;
    --force)   FORCE=1; shift ;;
    --uninstall) UNINSTALL=1; shift ;;
    -h|--help) usage; exit 0 ;;
    *) usage; die "unknown option $1" ;;
  esac
done

if [ -n "$PROJECT" ]; then
  [ -d "$PROJECT" ] || die "project folder not found: $PROJECT"
  BASE="$PROJECT/.claude"
else
  BASE="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
fi
DEST="$BASE/skills/$NAME"

sha() { if command -v sha256sum >/dev/null; then sha256sum "$@"; else shasum -a 256 "$@"; fi; }
manifest() { # fingerprint of every installed file
  (cd "$1" && find . -type f ! -name .install-manifest | LC_ALL=C sort | while IFS= read -r f; do sha "$f" | tr -d '*'; done)
}
unmodified() { [ -f "$DEST/.install-manifest" ] && [ "$(manifest "$DEST")" = "$(cat "$DEST/.install-manifest")" ]; }
backup() {
  local to="$BASE/skill-backups/$NAME-$(date +%Y%m%d-%H%M%S)-$$"
  mkdir -p "$BASE/skill-backups" && mv "$DEST" "$to"
  echo "Your previous copy was saved to: $to"
}
guard() {
  if [ -e "$DEST" ] && ! unmodified && [ "$FORCE" -ne 1 ]; then
    die "$DEST has local changes or was not installed by this script. Nothing was changed. Use --force to back it up and continue."
  fi
}

if [ "$UNINSTALL" -eq 1 ]; then
  [ -e "$DEST" ] || { echo "Not installed at $DEST"; exit 0; }
  guard
  if unmodified; then rm -rf "$DEST"; else backup; fi
  echo "Uninstalled $NAME"
  exit 0
fi

command -v unzip >/dev/null || die "'unzip' is required"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

if [ -z "$SOURCE" ]; then
  command -v curl >/dev/null || die "'curl' is required"
  if [ -n "$VERSION" ]; then
    URL="https://github.com/$REPO/releases/download/v$VERSION"; FILE="$NAME-v$VERSION.zip"
  else
    URL="https://github.com/$REPO/releases/latest/download"; FILE="$NAME.zip"
  fi
  curl -fsSL "$URL/$FILE" -o "$TMP/$FILE" || die "download failed: $URL/$FILE"
  curl -fsSL "$URL/SHA256SUMS.txt" -o "$TMP/SHA256SUMS.txt" || die "could not download checksums"
  WANT="$(awk -v f="$FILE" '$2 == f {print $1}' "$TMP/SHA256SUMS.txt")"
  [ -n "$WANT" ] && [ "$WANT" = "$(sha "$TMP/$FILE" | awk '{print $1}')" ] || die "checksum mismatch, nothing installed"
  SOURCE="$TMP/$FILE"
fi

[ -f "$SOURCE" ] || die "file not found: $SOURCE"
unzip -q "$SOURCE" -d "$TMP/unpacked" || die "cannot extract $SOURCE"
NEW="$TMP/unpacked/$NAME"
[ -f "$NEW/SKILL.md" ] || die "invalid package: $NAME/SKILL.md not found"
grep -q "^name: $NAME" "$NEW/SKILL.md" || die "invalid package: unexpected skill name"
manifest "$NEW" > "$TMP/manifest"

guard
if [ -e "$DEST" ]; then
  if unmodified; then rm -rf "$DEST"; else backup; fi
fi
mkdir -p "$BASE/skills"
mv "$NEW" "$DEST"
cp "$TMP/manifest" "$DEST/.install-manifest"
echo "Installed $NAME to $DEST"
echo "Start a new Claude Code session and type: /$NAME"
