# Example: Support Reply for Fee-Spent Complaint

## Input

```text
/support-reply

A user says: “Your app stole my SOL. My transaction failed but my balance went down.”
```

## Expected response shape

```text
Customer reply:
Thanks for reporting this. A Solana transaction can spend a small network fee even if the app action itself does not complete. To check exactly what happened, please send the transaction signature or explorer link. Please do not send your seed phrase, private key, or wallet password.

Once we have the signature, we can confirm whether the transaction succeeded, failed on-chain, expired, or is only showing incorrectly in the app.

Internal checklist:
1. Inspect signature status.
2. Check token/SOL balance changes.
3. Check program logs and app intent/order state.
4. Confirm whether only a network fee was spent.
5. Escalate based on product policy.
```
