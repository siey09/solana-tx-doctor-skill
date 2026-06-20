# /tx-doctor

Diagnose a Solana transaction failure from an error string, signature, logs, wallet report, or code snippet.

## Prompt template

```text
Use the solana-tx-doctor skill.

Input:
[PASTE ERROR / SIGNATURE / LOGS / CODE / SUPPORT MESSAGE]

Return:
1. Evidence summary
2. Failure class
3. Ranked likely causes
4. Verification steps
5. Fix plan
6. UX/support copy
7. Prevention checklist
8. Telemetry to add
```

## Required behavior

- If a signature exists and chain tools are available, inspect it.
- If no chain tools are available, explain exactly how to inspect it.
- Do not ask for private keys or seed phrases.
- Do not mark timeout as failure without evidence.
