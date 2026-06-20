#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

required=(
  "README.md"
  "LICENSE"
  "CLAUDE.md"
  "skill/SKILL.md"
  "skill/failure-taxonomy.md"
  "skill/triage-protocol.md"
  "skill/confirmation-lifecycle.md"
  "skill/wallet-error-ux.md"
  "skill/rpc-priority-fees.md"
  "skill/program-log-analysis.md"
  "skill/support-playbooks.md"
  "install.sh"
  "install-custom.sh"
)

for file in "${required[@]}"; do
  if [[ ! -f "$ROOT_DIR/$file" ]]; then
    echo "Missing required file: $file" >&2
    exit 1
  fi
done

if ! grep -q "Progressive disclosure" "$ROOT_DIR/skill/SKILL.md" && ! grep -q "Progressive disclosure" "$ROOT_DIR/README.md"; then
  echo "Missing progressive disclosure documentation" >&2
  exit 1
fi

if ! grep -qi "private key" "$ROOT_DIR/rules/no-private-keys.md"; then
  echo "Missing private key safety rule" >&2
  exit 1
fi

if ! grep -qi "TransactionExpiredBlockheightExceededError" "$ROOT_DIR/tests/sample-errors.md"; then
  echo "Missing blockheight exceeded sample" >&2
  exit 1
fi

if [[ ! -x "$ROOT_DIR/install.sh" ]]; then
  echo "install.sh is not executable" >&2
  exit 1
fi

if [[ ! -x "$ROOT_DIR/install-custom.sh" ]]; then
  echo "install-custom.sh is not executable" >&2
  exit 1
fi

echo "solana-tx-doctor-skill validation passed."
