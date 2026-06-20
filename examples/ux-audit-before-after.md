# Example: Transaction UX State Audit

## Input

```text
/tx-ux-audit

Our states are: idle, loading, success, failed.
```

## Expected response shape

```text
Issue:
The state model is too coarse. It hides important differences between wallet cancellation, submitted-but-pending, confirmed failure, blockhash expiry, and unknown status.

Recommended state machine:
idle
building
awaiting_wallet_signature
user_rejected
signed
submitting
submitted
confirming
confirmed
finalized
chain_failed
expired
unknown_status
support_needed

Key copy changes:
- User rejected: “You cancelled the wallet request. No transaction was sent.”
- Unknown: “Your transaction was submitted and we are still checking its status.”
- Expired: “The transaction did not confirm before its network time window expired.”
```
