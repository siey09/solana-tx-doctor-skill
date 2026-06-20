# Solana Transaction Doctor Skill

> Diagnose, fix, and prevent failed Solana transactions across frontend, wallet, RPC, program logs, DeFi swaps, NFT mints, and user support workflows.

`solana-tx-doctor-skill` is an addon skill for the Solana AI Kit / Claude Code-style skill ecosystem. It is designed for a painful production problem: builders often know how to send a transaction, but lose hours diagnosing why a real user transaction expired, failed simulation, landed without the UI noticing, or produced unclear wallet/support errors.

This skill turns an AI coding agent into a practical Solana transaction reliability engineer. It does not replace `solana-dev-skill`; it complements it by specializing in transaction failure triage, confirmation lifecycle bugs, wallet UX, RPC reliability, priority fees, monitoring, and support-ready explanations.

## Why this exists

Solana transaction issues are rarely one-dimensional. A failed flow can involve:

- stale or expired blockhashes
- incorrect confirmation strategy
- dropped or slow RPC delivery
- websocket/status mismatch
- simulation failures
- compute unit and priority fee misconfiguration
- account/rent/token account errors
- Anchor or custom program errors
- wallet adapter rejection or signing mismatch
- DeFi route/slippage failures
- NFT mint/payment edge cases
- confusing customer support claims such as “my wallet deducted SOL but the app says failed”

Most developer skills focus on writing programs or generating app code. This skill focuses on the after-the-code reality: making transaction flows understandable, recoverable, observable, and supportable.

## What is included

```text
solana-tx-doctor-skill/
├── README.md
├── LICENSE
├── install.sh
├── install-custom.sh
├── CLAUDE.md
│
├── skill/
│   ├── SKILL.md
│   ├── failure-taxonomy.md
│   ├── triage-protocol.md
│   ├── confirmation-lifecycle.md
│   ├── wallet-error-ux.md
│   ├── rpc-priority-fees.md
│   ├── program-log-analysis.md
│   ├── jupiter-swap-failures.md
│   ├── metaplex-nft-failures.md
│   ├── support-playbooks.md
│   ├── telemetry-and-monitoring.md
│   └── resources.md
│
├── agents/
│   ├── tx-doctor.md
│   ├── frontend-reliability-engineer.md
│   ├── rpc-ops-engineer.md
│   └── support-incident-writer.md
│
├── commands/
│   ├── tx-doctor.md
│   ├── tx-ux-audit.md
│   ├── landing-rate-check.md
│   ├── signature-report.md
│   └── support-reply.md
│
├── rules/
│   ├── no-private-keys.md
│   ├── transaction-confirmation.md
│   ├── wallet-error-copy.md
│   └── rpc-env-safety.md
│
└── tests/
    ├── sample-errors.md
    ├── expected-triage.md
    └── evaluator-prompts.md
```

## Main workflows

### `/tx-doctor`

Use when a builder has a failed transaction, error log, transaction signature, simulation output, Anchor logs, wallet error, or user report.

Output format:

1. Evidence summary
2. Failure classification
3. Ranked likely causes
4. How to confirm or disprove each cause
5. Code-level fix
6. User-facing explanation
7. Prevention checklist
8. Telemetry to add

### `/tx-ux-audit`

Use when reviewing a frontend transaction flow.

Output format:

1. Current flow map
2. Failure states missing from UI
3. Retry and re-signing risks
4. Wallet error copy improvements
5. State machine recommendation
6. Code patch suggestions

### `/landing-rate-check`

Use when an app has intermittent failed or delayed transactions, congestion-related failures, or high-value flows requiring better delivery.

Output format:

1. Sending path diagnosis
2. RPC and commitment review
3. Priority fee strategy
4. Compute unit strategy
5. Retry/rebuild strategy
6. Monitoring dashboard fields

### `/support-reply`

Use when a founder or support engineer needs a calm, accurate response to a user complaint.

Output format:

1. Customer-facing reply
2. Information to request
3. Internal engineering checklist
4. Escalation/refund policy notes
5. Follow-up template

### `/signature-report`

Use when a transaction signature is available. The agent should inspect chain evidence if tools are available; otherwise it should tell the user exactly what to check using Solana Explorer, RPC methods, or provider dashboards.

Output format:

1. Signature status
2. Slot/block time if known
3. Confirmation/finality state
4. Error or success evidence
5. Program logs summary
6. UX/support explanation

## Install

### Standard install

```bash
./install.sh
```

Non-interactive:

```bash
./install.sh -y
```

By default this copies:

- `skill/` to `~/.claude/skills/solana-tx-doctor/`
- `agents/` to `~/.claude/agents/solana-tx-doctor/`
- `commands/` to `~/.claude/commands/solana-tx-doctor/`
- `rules/` to `~/.claude/rules/solana-tx-doctor/`
- `CLAUDE.md` to `~/.claude/CLAUDE-solana-tx-doctor.md`

### Custom install

```bash
./install-custom.sh
```

The custom installer lets you choose a personal install, project-local install, or custom target directory.

## Example prompts

```text
/tx-doctor

My app gets TransactionExpiredBlockheightExceededError on mainnet. Here is the send/confirm code:
[paste code]
```

```text
/tx-ux-audit

Review this React wallet transaction flow and make the error handling production-ready.
```

```text
/landing-rate-check

During high traffic, our mint transactions remain pending or fail. We use a public RPC and default compute settings.
```

```text
/support-reply

A user says: “My swap failed but my wallet deducted SOL.” Write a reply and internal checklist.
```

## Design principles

- Progressive loading: `SKILL.md` routes only to focused files when needed.
- Evidence-first diagnosis: never claim success without chain evidence.
- Safety-first: never request private keys, seed phrases, wallet secrets, or production API secrets.
- Practical fixes: every diagnosis should include code, UX, telemetry, or operational next steps.
- Founder-friendly: support replies and incident guidance are included because production problems are not only code problems.

## Scope boundaries

This skill does not:

- sign transactions
- custody funds
- ask for private keys or seed phrases
- provide legal, tax, or financial advice
- guarantee transaction landing
- replace formal program audits
- claim chain success without verifiable evidence

## Compatibility

Built as an addon skill that can sit beside the Solana AI Kit, `solana-dev-skill`, and protocol-specific skills. For core program architecture, testing frameworks, or Solana Kit/web3.js migration, delegate to the core development skill. For transaction reliability and failure diagnosis, use this skill.

## Quality and validation

This repo includes:

- `scripts/validate.sh` for required-file and safety-rule validation
- GitHub Actions workflow in `.github/workflows/validate.yml`
- realistic evaluator prompts in `tests/`
- example expected outputs in `examples/`
- `SECURITY.md` to prevent secret leakage in issues and prompts
- `CONTRIBUTING.md` for production-grade skill contributions

## License

MIT. See [LICENSE](LICENSE).
