#!/usr/bin/env bash
set -euo pipefail

YES=false
if [[ "${1:-}" == "-y" || "${1:-}" == "--yes" ]]; then
  YES=true
fi

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE_HOME="${CLAUDE_HOME:-$HOME/.claude}"
SKILL_TARGET="$CLAUDE_HOME/skills/solana-tx-doctor"
AGENT_TARGET="$CLAUDE_HOME/agents/solana-tx-doctor"
COMMAND_TARGET="$CLAUDE_HOME/commands/solana-tx-doctor"
RULE_TARGET="$CLAUDE_HOME/rules/solana-tx-doctor"
CLAUDE_TARGET="$CLAUDE_HOME/CLAUDE-solana-tx-doctor.md"

confirm() {
  if [[ "$YES" == true ]]; then
    return 0
  fi
  read -r -p "$1 [Y/n] " reply
  [[ -z "$reply" || "$reply" =~ ^[Yy]$ ]]
}

echo "Installing Solana Transaction Doctor Skill"
echo "Target: $CLAUDE_HOME"

if confirm "Continue?"; then
  mkdir -p "$SKILL_TARGET" "$AGENT_TARGET" "$COMMAND_TARGET" "$RULE_TARGET"
  cp -R "$ROOT_DIR/skill/." "$SKILL_TARGET/"
  cp -R "$ROOT_DIR/agents/." "$AGENT_TARGET/"
  cp -R "$ROOT_DIR/commands/." "$COMMAND_TARGET/"
  cp -R "$ROOT_DIR/rules/." "$RULE_TARGET/"
  cp "$ROOT_DIR/CLAUDE.md" "$CLAUDE_TARGET"
  echo "Installed:"
  echo "- $SKILL_TARGET"
  echo "- $AGENT_TARGET"
  echo "- $COMMAND_TARGET"
  echo "- $RULE_TARGET"
  echo "- $CLAUDE_TARGET"
else
  echo "Install cancelled."
fi
