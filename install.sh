#!/usr/bin/env bash
# cyber-lab-design — installer (macOS / Linux / WSL)
# Copies the skill into your global Claude Code skills directory.
# Run from the repo root:  bash install.sh
set -euo pipefail

SKILL_NAME="cyber-lab-design"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="$SCRIPT_DIR/SKILL.md"
DEST_DIR="$HOME/.claude/skills/$SKILL_NAME"

echo "=== $SKILL_NAME installer ==="

if [ ! -f "$SRC" ]; then
    echo "[FAIL] SKILL.md not found at $SRC — run this from the repo root."
    exit 1
fi

if ! command -v claude &>/dev/null; then
    echo "[WARN] Claude Code not found on PATH. Install: npm install -g @anthropic-ai/claude-code"
fi

mkdir -p "$DEST_DIR"
if [ -f "$DEST_DIR/SKILL.md" ]; then
    echo "[..]  Overwriting existing install at $DEST_DIR"
fi
cp "$SRC" "$DEST_DIR/SKILL.md"

echo "[OK]  Installed to $DEST_DIR/SKILL.md"
echo ""
echo "Verify: start 'claude' and ask -> \"design a lab so I can practice kerberoasting\""
echo "It should run the 5-question interview before designing."
