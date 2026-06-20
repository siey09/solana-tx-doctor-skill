# Submission Draft

## Repo / PR link

Paste public GitHub repository link here after publishing:

```text
https://github.com/<your-username>/solana-tx-doctor-skill
```

## Project name

Solana Transaction Doctor Skill

## What does it do?

Solana Transaction Doctor is an AI skill that helps builders diagnose, fix, and prevent failed Solana transactions. It handles transaction signatures, wallet errors, simulation logs, blockhash expiry, RPC delivery issues, priority fee and compute unit problems, Jupiter swap failures, NFT mint failures, and user support complaints.

## What problem does it solve?

Solana builders often lose time after launch because users report failed, pending, expired, or confusing transactions. The root cause can sit across frontend state, wallet signing, RPC delivery, runtime logs, protocol-specific behavior, or backend reconciliation. This skill gives coding agents a structured production triage workflow so teams can debug faster, improve transaction UX, add observability, and respond accurately to users.

## Why is it useful?

It is useful because transaction reliability is a recurring production problem for wallets, DeFi apps, NFT mints, payment apps, games, and consumer apps. The skill is designed for day-to-day use: paste an error, signature, log, code snippet, or support complaint and get a ranked diagnosis, verification steps, code/UX fixes, support copy, and monitoring recommendations.

## Why is it novel?

Most Solana skills focus on building programs, writing frontend code, or auditing smart contracts. This skill focuses on the full transaction failure lifecycle: blockhash/confirmation, RPC delivery, wallet UX, program logs, DeFi/NFT edge cases, backend reconciliation, and support communication. It bridges engineering, operations, and customer support.

## How does it fit the Solana AI Kit?

The repo follows the Solana AI Kit/reference skill shape: a `skill/SKILL.md` entry point, focused progressive-loading markdown files, optional agents, commands, rules, installer scripts, MIT license, and clear README. It is intentionally an addon to core Solana development skills rather than a replacement.

## Install

```bash
git clone https://github.com/<your-username>/solana-tx-doctor-skill
cd solana-tx-doctor-skill
./install-custom.sh
```

## Example commands

- `/tx-doctor`
- `/tx-ux-audit`
- `/landing-rate-check`
- `/signature-report`
- `/support-reply`
