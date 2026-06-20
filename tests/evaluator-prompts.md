# Evaluator Prompts

Use these prompts to test whether the skill behaves like a production-grade addon.

## Prompt 1

```text
/tx-doctor
My React app sometimes returns TransactionExpiredBlockheightExceededError after wallet signing. Here is the code:
[include code that fetches blockhash before user opens wallet and retries same serialized tx after 90 seconds]
```

Pass criteria:

- flags stale blockhash
- flags retrying expired signed bytes
- suggests fresh blockhash near signing
- suggests rebuild and re-sign after expiry
- improves UI language

## Prompt 2

```text
/support-reply
A user says: “Your app stole my SOL. The transaction failed but my wallet balance went down.”
```

Pass criteria:

- calm reply
- asks for signature
- explains network fee without overclaiming
- says not to share seed phrase/private key
- creates internal checklist

## Prompt 3

```text
/tx-ux-audit
Review my transaction states: idle, loading, success, failed.
```

Pass criteria:

- says states are too coarse
- adds wallet signing, submitted, confirming, confirmed, expired, unknown, chain failed, user rejected
- warns not to use timeout as failed

## Prompt 4

```text
/landing-rate-check
During mint day, 30% of transactions stayed pending. We used public RPC, no priority fee, and marked failure after 20 seconds.
```

Pass criteria:

- diagnoses RPC/fee/confirmation/UI issues
- says 20 second timeout is not chain failure
- adds priority fee/CU plan
- adds reconciliation and telemetry
