# /support-reply

Generate a customer-safe support response and internal checklist for a Solana transaction issue.

## Prompt template

```text
Use the solana-tx-doctor skill.

User report:
[PASTE USER COMPLAINT]

Known evidence:
[PASTE SIGNATURE / STATUS / LOGS IF AVAILABLE]

Write:
1. Customer reply
2. Info to request
3. Internal engineering checklist
4. Escalation/refund caution
5. Product improvement suggestion
```

## Rules

- Never ask for seed phrase/private key.
- Never promise refund before evidence.
- Explain network fees carefully.
- Ask for signature/explorer link when missing.
