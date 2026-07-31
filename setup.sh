#!/bin/bash
# Portable Claude SDLC Kit — non-destructive setup
# Adds your personal config on top of any existing Claude setup without overwriting it.

set -e

KIT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE_DIR="$HOME/.claude"
SHELL_RC="$HOME/.bashrc"
[[ "$SHELL" == *"zsh"* ]] && SHELL_RC="$HOME/.zshrc"

echo "==> Installing SDLC kit from: $KIT_DIR"

# 1. Install skills (additive — only copies missing ones)
mkdir -p "$CLAUDE_DIR/skills"
INSTALLED=0
for skill_dir in "$KIT_DIR/skills"/*/; do
  skill_name="$(basename "$skill_dir")"
  if [ ! -d "$CLAUDE_DIR/skills/$skill_name" ]; then
    cp -r "$skill_dir" "$CLAUDE_DIR/skills/$skill_name"
    echo "    + skill: $skill_name"
    INSTALLED=$((INSTALLED + 1))
  else
    echo "    ~ skill already exists, skipping: $skill_name"
  fi
done
echo "==> Skills: $INSTALLED installed"

# 2. Add shell alias (non-destructive — checks before adding)
ALIAS_LINE="alias claude='claude --append-system-prompt-file \"$KIT_DIR/CLAUDE.md\" --settings \"$KIT_DIR/settings.json\"'"
MARKER="# claude-sdlc-kit"

if grep -q "$MARKER" "$SHELL_RC" 2>/dev/null; then
  echo "==> Alias already present in $SHELL_RC, skipping"
else
  echo "" >> "$SHELL_RC"
  echo "$MARKER" >> "$SHELL_RC"
  echo "$ALIAS_LINE" >> "$SHELL_RC"
  echo "==> Alias added to $SHELL_RC"
fi

echo ""
echo "Done. Run: source $SHELL_RC"
echo "Then use 'claude' as normal — your SDLC workflow is layered on top."
echo ""
echo "To uninstall: run uninstall.sh"
