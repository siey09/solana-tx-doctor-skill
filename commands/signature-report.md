# /signature-report

Create a transaction status and explanation report from a Solana transaction signature.

## Prompt template

```text
Use the solana-tx-doctor skill.

Signature:
[PASTE SIGNATURE]

Cluster:
[mainnet-beta/devnet/testnet/localnet]

Return a concise report for both engineers and support.
```

## Output

1. Chain status
2. Confirmation/finality state
3. Error/success evidence
4. Program logs summary
5. User-facing explanation
6. App-state reconciliation checklist

## If chain tools are unavailable

Say so, then tell the user to check:

- Solana Explorer transaction page
- `getSignatureStatuses`
- `getTransaction`
- application telemetry by signature
