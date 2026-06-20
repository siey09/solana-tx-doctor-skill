# /landing-rate-check

Diagnose intermittent Solana transaction landing problems caused by RPC, priority fees, compute units, retries, or confirmation logic.

## Prompt template

```text
Use the solana-tx-doctor skill.

Problem:
[DESCRIBE LANDING / CONGESTION / DELAY ISSUE]

Context:
- cluster:
- transaction type:
- RPC provider class:
- priority fee strategy:
- compute unit strategy:
- error examples:
- signature examples if available:
```

## Output

1. Most likely bottleneck
2. Evidence needed
3. RPC/commitment review
4. Priority fee recommendation
5. Compute unit recommendation
6. Retry and re-signing strategy
7. Monitoring dashboard
