#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Solana Transaction Doctor Skill - Custom Installer"
echo

echo "Choose install target:"
echo "1) Personal Claude directory (~/.claude)"
echo "2) Project-local directory (./.claude)"
echo "3) Custom directory"
read -r -p "Selection [1-3]: " choice

case "${choice:-1}" in
  1) BASE_DIR="$HOME/.claude" ;;
  2) BASE_DIR="$(pwd)/.claude" ;;
  3) read -r -p "Enter target directory: " BASE_DIR ;;
  *) echo "Invalid choice"; exit 1 ;;
esac

SKILL_TARGET="$BASE_DIR/skills/solana-tx-doctor"
AGENT_TARGET="$BASE_DIR/agents/solana-tx-doctor"
COMMAND_TARGET="$BASE_DIR/commands/solana-tx-doctor"
RULE_TARGET="$BASE_DIR/rules/solana-tx-doctor"
CLAUDE_TARGET="$BASE_DIR/CLAUDE-solana-tx-doctor.md"

echo
echo "Will install to: $BASE_DIR"
read -r -p "Proceed? [Y/n] " reply
if [[ -n "${reply:-}" && ! "$reply" =~ ^[Yy]$ ]]; then
  echo "Install cancelled."
  exit 0
fi

mkdir -p "$SKILL_TARGET" "$AGENT_TARGET" "$COMMAND_TARGET" "$RULE_TARGET"
cp -R "$ROOT_DIR/skill/." "$SKILL_TARGET/"
cp -R "$ROOT_DIR/agents/." "$AGENT_TARGET/"
cp -R "$ROOT_DIR/commands/." "$COMMAND_TARGET/"
cp -R "$ROOT_DIR/rules/." "$RULE_TARGET/"
cp "$ROOT_DIR/CLAUDE.md" "$CLAUDE_TARGET"

echo
echo "Installed successfully:"
echo "- Skill:    $SKILL_TARGET"
echo "- Agents:   $AGENT_TARGET"
echo "- Commands: $COMMAND_TARGET"
echo "- Rules:    $RULE_TARGET"
echo "- Config:   $CLAUDE_TARGET"
echo
echo "Recommended next step: add this skill to your Solana AI Kit workflow and run /tx-doctor against the sample errors in tests/."
