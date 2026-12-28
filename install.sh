#!/usr/bin/env bash
# Install medical-guidelines-apac skill for Codex / Muse / Agent Skills tools (macOS/Linux)
# Usage: bash install.sh [codex|Muse|agents]
set -euo pipefail
TARGET="${1:-codex}"
REPO_URL="https://github.com/v22jasonh/medical-guidelines-apac.git"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

case "$TARGET" in
  codex) SKILLS_DIRS=("$HOME/.codex/skills" "$HOME/.agents/skills") ;;
  agents) SKILLS_DIRS=("$HOME/.agents/skills") ;;
  Muse)       SKILLS_DIRS=("$HOME/.muse/skills") ;;
  *) echo "Unknown target: $TARGET (use codex|Muse|agents)" >&2; exit 1 ;;
esac

git clone --depth 1 "$REPO_URL" "$TMP/repo"
SRC="$TMP/repo/skills/medical-guidelines-apac"
[ -f "$SRC/SKILL.md" ] || { echo "SKILL.md not found in clone: $SRC" >&2; exit 1; }

for SKILLS_DIR in "${SKILLS_DIRS[@]}"; do
  mkdir -p "$SKILLS_DIR"
  rm -rf "$SKILLS_DIR/medical-guidelines-apac"
  cp -R "$SRC" "$SKILLS_DIR/medical-guidelines-apac"
  echo "Installed to $SKILLS_DIR/medical-guidelines-apac"
  find "$SKILLS_DIR/medical-guidelines-apac" -type f
done
echo "Restart Codex / Muse to load the skill."
