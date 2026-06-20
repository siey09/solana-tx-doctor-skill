# RPC, Priority Fees, Compute Units, and Landing Rate

Use this file when the problem is intermittent landing, congestion, slow confirmation, dropped transactions, or high failure rate under traffic.

## First diagnosis questions

- Are failures deterministic or intermittent?
- Does simulation pass?
- Is a signature returned?
- Does the signature ever appear in explorer/RPC?
- Which RPC endpoint sent the transaction?
- Which RPC endpoint checked status?
- Are priority fees set dynamically?
- Are compute unit limits estimated or defaulted?
- Are retries reusing expired signed bytes?

## RPC reliability checklist

A production app should record:

- RPC provider class and region, not secret URL
- send timestamp
- commitment used for blockhash
- commitment used for confirmation
- signature
- blockhash
- last valid block height
- compute unit limit
- compute unit price
- simulation result
- number of send attempts
- status polling provider

## Priority fee guidance

When congestion is likely:

- add compute budget instructions
- estimate priority fee dynamically when possible
- avoid hardcoded “one size fits all” fees
- tune fees by transaction type and value at risk
- record fee chosen and landing outcome

Pseudo-pattern:

```ts
import { ComputeBudgetProgram } from '@solana/web3.js';

const computeUnitLimitIx = ComputeBudgetProgram.setComputeUnitLimit({
  units: estimatedUnits,
});

const priorityFeeIx = ComputeBudgetProgram.setComputeUnitPrice({
  microLamports: estimatedMicroLamports,
});

transaction.instructions.unshift(priorityFeeIx);
transaction.instructions.unshift(computeUnitLimitIx);
```

Do not blindly maximize fees. Explain tradeoffs and use telemetry.

## Compute unit failures

Symptoms:

- compute budget exceeded
- simulation succeeds sometimes and fails during load
- complex DeFi/NFT instruction stack fails
- route with many hops fails

Actions:

- simulate with realistic accounts and state
- record units consumed if available
- set compute unit limit above measured usage with reasonable buffer
- reduce instruction complexity when possible
- split unrelated operations into separate transactions if safe

## `skipPreflight` guidance

Do not treat `skipPreflight: true` as a universal fix.

Use it only when the team understands the tradeoff:

- faster sending path
- fewer simulation delays
- less early detection of deterministic failures
- more need for strong local simulation and error handling

For most normal consumer apps, start with preflight enabled unless a provider-specific optimized sending path recommends otherwise and the app has monitoring.

## Retry strategy

### Delivery retry

Resend the same signed bytes only while the blockhash is still valid and the operation has not landed.

### Intent retry

After expiry, rebuild the transaction, fetch a new blockhash, and ask the wallet to sign again. Explain to the user why a new signature is needed.

### Never retry blindly

Do not blindly retry actions that may double-spend, double-mint, double-claim, or double-submit business state. Use intent IDs and idempotency.

## Multiple RPC providers

Using multiple RPC providers can help reliability, but creates status consistency problems.

Recommended:

- log send provider and status provider separately
- avoid mixing providers without trace IDs
- use fallback polling when websocket misses updates
- reconcile backend state against final chain evidence
- treat provider disagreement as `unknown_status`, not failure

## Landing-rate report template

```text
Current issue:
- Failure pattern:
- Deterministic or intermittent:
- Signature returned:
- Explorer status:

Likely layer:
- RPC delivery / priority fee / compute / confirmation / program

Immediate changes:
1. Log blockhash + lastValidBlockHeight + provider + CU + fee.
2. Add status reconciliation.
3. Add dynamic priority fee for high-value flows.
4. Rebuild and re-sign after expiry.
5. Avoid marking client timeouts as failures.
```
