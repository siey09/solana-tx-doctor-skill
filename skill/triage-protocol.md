# Triage Protocol

This protocol is the default workflow for `/tx-doctor` and `/signature-report`.

## Step 1 — Identify the evidence type

Classify the input:

- transaction signature
- explorer link
- RPC response
- simulation logs
- program logs
- wallet adapter error
- frontend/backend code
- support message
- dashboard metric

If multiple evidence types are present, prioritize chain evidence, then logs, then code, then user report.

## Step 2 — Normalize the situation

Extract or ask for:

- cluster: mainnet-beta, devnet, testnet, localnet
- wallet and adapter
- transaction version: legacy or v0
- commitment used for blockhash
- commitment used for confirmation
- RPC provider class, not secret URL
- signature, if available
- exact error string
- timestamp
- user action: signing, sending, confirming, minting, swapping, claiming, transferring

## Step 3 — Classify failure

Use `failure-taxonomy.md` and choose one primary class:

- construction
- wallet signing
- simulation
- sending/landing
- confirmation/UI mismatch
- runtime/program
- protocol-specific
- support-only/unknown

Add secondary classes when needed.

## Step 4 — State what is known and unknown

Always produce:

```text
Known:
- ...

Unknown:
- ...

Risk of wrong conclusion:
- low / medium / high
```

Use `high` when only a support message or screenshot is available.

## Step 5 — Build ranked hypotheses

For each hypothesis:

```text
Hypothesis: stale blockhash
Why it fits: error is TransactionExpiredBlockheightExceededError
How to confirm: compare lastValidBlockHeight with current block height and inspect whether transaction was rebuilt after expiry
How to fix: fetch fresh blockhash close to signing; rebuild and re-sign after expiry
```

Prefer 2–5 hypotheses. Do not overload the user with 12 generic possibilities.

## Step 6 — Recommend fixes by layer

Separate fixes into layers:

### Frontend

- UI states
- wallet adapter handling
- transaction construction
- retry behavior

### Backend

- idempotency key
- status reconciliation
- webhook/indexer handling
- RPC failover

### Program

- account validation
- error codes
- events/logs
- tests

### Infrastructure

- RPC provider
- priority fee strategy
- compute unit strategy
- monitoring

### Support

- user reply
- info request
- escalation policy

## Step 7 — Never confuse timeout with failure

A timeout means the client did not observe finality in time. It does not always mean the transaction failed on-chain.

Use these labels:

- `signed` — wallet produced signature
- `submitted` — app/RPC accepted send request
- `seen` — RPC status exists
- `processed` — optimistic state
- `confirmed` — confirmed commitment
- `finalized` — finalized commitment
- `failed` — chain status contains error or simulation proves deterministic failure
- `expired` — blockhash exceeded and chain never landed the transaction
- `unknown` — client timed out or lost visibility

## Step 8 — Create the final answer

Use this structure:

```text
Diagnosis
- Failure class:
- Confidence:
- Short explanation:

Evidence
- Provided:
- Missing:

Likely root causes
1. ...
2. ...

Fix plan
1. Immediate fix
2. Code change
3. UX change
4. Telemetry change

Safe user-facing message
...

Prevention checklist
- ...
```

## Step 9 — Escalation cases

Escalate to deeper analysis when:

- funds appear transferred but app state not updated
- user claims double charge
- transaction succeeded but product/action missing
- CPI failure happens only on mainnet
- failure is intermittent under load
- high-value transaction or treasury interaction is involved
- program upgrade happened recently

For escalations, ask for chain signature and logs first. Do not speculate beyond evidence.
