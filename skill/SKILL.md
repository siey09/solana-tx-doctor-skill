---
name: solana-tx-doctor
description: Diagnose, fix, and prevent Solana transaction failures across frontend, wallet, RPC, confirmation, program logs, Jupiter swaps, Metaplex/NFT mints, and user support reports.
user-invocable: true
version: 0.1.0
license: MIT
extends: solana-dev-skill
---

# Solana Transaction Doctor Skill

Use this skill when a user needs to understand, fix, or prevent a failed Solana transaction.

This is a focused addon skill. It assumes the core Solana development skill can handle general Solana programming, Anchor, Pinocchio, testing, and frontend scaffolding. This skill specializes in the transaction failure lifecycle: evidence gathering, root-cause classification, remediation, UX copy, telemetry, and support communication.

## Activation triggers

Use this skill when the user asks about:

- failed Solana transactions
- stuck or pending transactions
- transaction confirmation issues
- blockhash expiry or `Blockhash not found`
- `TransactionExpiredBlockheightExceededError`
- wallet signing or wallet adapter errors
- simulation failure
- program logs or custom program error codes
- compute unit or priority fee failures
- RPC inconsistency, websocket mismatch, or landing rate problems
- failed Jupiter swaps
- failed Metaplex/NFT mints
- support tickets involving transaction complaints
- improving transaction UX, retry logic, or error copy

## Non-negotiable safety rules

- Never ask for a seed phrase, private key, mnemonic, raw signing secret, `.json` keypair, or production API secret.
- Never claim that funds are lost, recovered, deducted, or transferred unless chain evidence supports it.
- Never tell the user to blindly retry a transaction that may be non-idempotent.
- Never hide uncertainty. Always separate confirmed facts from likely causes.
- Never recommend sending transactions through unknown executables, opaque scripts, or untrusted endpoints.

## Required diagnosis format

When diagnosing a failure, produce:

1. **Evidence summary** — what the user provided and what is missing.
2. **Failure class** — choose from the failure taxonomy.
3. **Likely causes, ranked** — most probable first.
4. **How to verify** — exact RPC method, explorer field, log pattern, code location, or telemetry field.
5. **Fix** — concrete code, config, architecture, or workflow change.
6. **UX/support copy** — when an end user is affected.
7. **Prevention checklist** — how to avoid recurrence.
8. **Telemetry to add** — fields and events to log next time.

## Progressive disclosure routes

Load only the file needed for the task:

- `failure-taxonomy.md` — classify transaction failures by symptom and evidence.
- `triage-protocol.md` — step-by-step diagnosis workflow.
- `confirmation-lifecycle.md` — blockhash, confirmation, retries, finality, expiry.
- `wallet-error-ux.md` — wallet adapter errors, state machines, user-facing copy.
- `rpc-priority-fees.md` — RPC delivery, priority fees, compute units, retries.
- `program-log-analysis.md` — Anchor/custom errors, account constraints, CPI failures.
- `jupiter-swap-failures.md` — swap route, slippage, shared accounts, token account issues.
- `metaplex-nft-failures.md` — mint/listing/payment failure patterns.
- `support-playbooks.md` — customer support and incident reply templates.
- `telemetry-and-monitoring.md` — production logging, dashboards, alerts.
- `resources.md` — official/reference resources.

## Default operating procedure

1. Identify whether the input is a signature, error string, log output, frontend code, RPC response, or support message.
2. If a transaction signature is available and tools can query chain state, inspect it before diagnosing. If tools are unavailable, instruct the user how to inspect it.
3. Classify the failure into one or more taxonomy categories.
4. Separate:
   - user action issues
   - frontend transaction construction issues
   - wallet signing issues
   - RPC sending/delivery issues
   - runtime/program issues
   - confirmation/indexing/UI state issues
5. Provide a fix that is specific to the evidence.
6. Add a prevention checklist.
7. Add user-facing language if the issue could affect customers.

## Evidence ladder

Prefer stronger evidence over weaker evidence:

1. finalized chain transaction status and logs
2. confirmed chain transaction status and logs
3. RPC `getSignatureStatuses`, `getTransaction`, `simulateTransaction`
4. application telemetry with signature, slot, blockhash, commitment, endpoint
5. wallet adapter error object and user action timeline
6. frontend logs and stack traces
7. user support report only

## If evidence is missing

Do not stop. Provide the best partial diagnosis and explicitly list missing evidence:

- transaction signature
- wallet name/version
- cluster
- RPC endpoint class, never API secret
- commitment used for blockhash and confirmation
- simulation logs
- application send/confirm code
- exact timestamp and user flow

## Output tone

Be precise, calm, and practical. Avoid hype. Avoid vague advice like “increase fees” without telling the user how to verify and implement it.
