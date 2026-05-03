#!/usr/bin/env bash
set -e

# ── Config ────────────────────────────────────────────────────────────────────
SKILLS_REPO_DIR="$(cd "$(dirname "$0")" && pwd)/skills"
CLAUDE_SKILLS_DIR="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"
# ─────────────────────────────────────────────────────────────────────────────

echo "→ Installing Claude skills to: $CLAUDE_SKILLS_DIR"
mkdir -p "$CLAUDE_SKILLS_DIR"

# Symlink each skill folder (not copy — so git pull keeps them updated)
for skill_dir in "$SKILLS_REPO_DIR"/*/; do
  skill_name=$(basename "$skill_dir")
  target="$CLAUDE_SKILLS_DIR/$skill_name"

  if [ -L "$target" ]; then
    echo "  ✓ $skill_name (already linked)"
  else
    ln -s "$skill_dir" "$target"
    echo "  + $skill_name (linked)"
  fi
done

echo "✅ Done. $(ls "$SKILLS_REPO_DIR" | wc -l | tr -d ' ') skill(s) installed."
