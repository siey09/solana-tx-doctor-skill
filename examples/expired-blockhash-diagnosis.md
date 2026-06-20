# Example: Expired Blockhash Diagnosis

## Input

```text
/tx-doctor

My app gets this error on mainnet:
TransactionExpiredBlockheightExceededError: Signature has expired: block height exceeded.

We fetch a blockhash when the user opens the checkout page, then they review details and sign later. If it fails, we retry the same serialized transaction.
```

## Expected response shape

```text
Diagnosis
- Failure class: sending/landing + confirmation lifecycle
- Confidence: high
- Short explanation: the transaction likely uses a stale blockhash and the app retries signed bytes after the validity window.

Evidence
- Provided: error string and flow description
- Missing: exact code, signature, lastValidBlockHeight, send timestamp

Likely root causes
1. Blockhash fetched too early before wallet signing.
2. Same serialized transaction retried after expiry.
3. UI treats expiry as generic failure instead of asking for a fresh signature.

Fix plan
1. Fetch latest blockhash immediately before signing.
2. Track blockhash + lastValidBlockHeight.
3. Retry delivery only while still valid.
4. After expiry, rebuild and ask wallet to sign a new transaction.
5. Show user copy explaining the transaction time window expired.
```
