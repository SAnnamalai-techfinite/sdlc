#!/bin/bash
# Remove only what setup.sh added — never touches existing host config

SHELL_RC="$HOME/.bashrc"
[[ "$SHELL" == *"zsh"* ]] && SHELL_RC="$HOME/.zshrc"

MARKER="# claude-sdlc-kit"

if grep -q "$MARKER" "$SHELL_RC" 2>/dev/null; then
  # Remove the marker line and the alias line that follows it
  sed -i "/$MARKER/,+1d" "$SHELL_RC"
  echo "==> Alias removed from $SHELL_RC"
else
  echo "==> No alias found in $SHELL_RC, nothing to remove"
fi

echo "Done. Run: source $SHELL_RC"
echo "Note: Installed skills are left in place. Remove manually from ~/.claude/skills/ if needed."
