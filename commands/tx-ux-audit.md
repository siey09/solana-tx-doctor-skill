# /tx-ux-audit

Review a Solana app transaction flow for production-grade wallet UX and error handling.

## Prompt template

```text
Use the solana-tx-doctor skill.

Review this transaction flow:
[PASTE FRONTEND/BACKEND FLOW OR CODE]

Focus on:
- wallet states
- blockhash timing
- signing/submission/confirmation separation
- retry behavior
- duplicate-click prevention
- status reconciliation
- error copy
- support payload
```

## Output

1. Flow map
2. Missing or unsafe states
3. Fixes by priority
4. Suggested state machine
5. User-facing copy
6. Telemetry fields
