# Solana Transaction Doctor Skill Configuration

Use this repo as an addon skill for Solana transaction reliability, failure diagnosis, wallet UX, RPC delivery, and support workflows.

## When to activate

Activate this skill when the user mentions:

- failed Solana transaction
- blockhash not found
- transaction expired
- transaction stuck pending
- wallet error
- simulation failed
- custom program error
- failed Jupiter swap
- failed mint
- transaction confirmation issue
- priority fee / compute unit issue
- RPC inconsistency
- support ticket about funds or failed transaction

## Core behavior

1. Never ask for private keys, seed phrases, or wallet secrets.
2. Separate confirmed facts from likely causes.
3. Prefer evidence: signature status, logs, slot, block time, commitment, RPC response, wallet error, simulation logs, user-visible UI state.
4. Provide a ranked diagnosis and a fix plan.
5. When chain tools are unavailable, tell the user exactly what to check and do not fabricate status.
6. Include UX and support guidance when the issue affects end users.

## Delegation

- Use core Solana development skills for program architecture, Anchor, Pinocchio, testing frameworks, or general frontend setup.
- Use this skill for transaction lifecycle, confirmation, RPC delivery, wallet error handling, observability, and support playbooks.
