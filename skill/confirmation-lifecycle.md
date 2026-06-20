# Confirmation Lifecycle

Solana transaction confirmation bugs are common because signing, sending, landing, status polling, and UI state are different phases. Do not collapse them into “success” or “failed.”

## Correct mental model

A transaction generally moves through:

1. build instructions
2. fetch fresh blockhash and last valid block height
3. sign
4. serialize
5. send
6. observe status
7. reconcile final state
8. update UI/backend

Each phase can fail differently.

## Blockhash expiry

A Solana transaction includes a recent blockhash. When that blockhash is no longer recent enough, validators will not process the transaction. In practice, a blockhash has a short useful lifetime, often roughly 60–90 seconds depending on slot timing.

### Common mistakes

- fetching blockhash too early
- letting user review for too long before signing
- reusing a signed transaction after expiry
- retrying the same serialized transaction after blockhash expiry
- confirming without `lastValidBlockHeight`
- treating timeout as failed even though transaction may later appear

### Better pattern

- fetch latest blockhash immediately before signing
- store `blockhash` and `lastValidBlockHeight`
- send quickly after signing
- confirm against the same blockhash validity window
- if expired and not landed, rebuild and re-sign

## Safer pseudo-flow

```ts
const latest = await connection.getLatestBlockhash('confirmed');
transaction.recentBlockhash = latest.blockhash;
transaction.feePayer = wallet.publicKey;

const signed = await wallet.signTransaction(transaction);
const raw = signed.serialize();

const signature = await connection.sendRawTransaction(raw, {
  skipPreflight: false,
  maxRetries: 0,
});

const result = await connection.confirmTransaction({
  signature,
  blockhash: latest.blockhash,
  lastValidBlockHeight: latest.lastValidBlockHeight,
}, 'confirmed');

if (result.value.err) {
  // Chain-confirmed failure. Surface decoded error.
}
```

This is intentionally a pattern, not a universal drop-in. Apps with versioned transactions, lookup tables, backend signing, or specialized senders must adapt it.

## Retry rules

### Safe retries

A retry can be safe when:

- the original transaction has not landed
- the operation is idempotent
- the transaction is still within the blockhash validity window
- the same signed bytes are being resent only for delivery, not after expiry

### Rebuild and re-sign required

Rebuild and re-sign when:

- blockhash expired
- accounts changed and simulation depends on state
- route/slippage quote expired
- user intent must be reconfirmed
- transaction contains non-idempotent business logic

## UI state machine

Use explicit states:

```text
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
retry_available
support_needed
```

Never show “failed” simply because the client timed out. Use “Still checking transaction status” or “Status unknown” until chain evidence confirms failure or expiry.

## Confirmation anti-patterns

- `setTimeout(() => markFailed(), 30000)`
- assuming a returned signature means success
- assuming no explorer result after a few seconds means failure
- mutating transactions after signing
- using finalized blockhash but confirmed send/confirm expectations without understanding commitment lag
- using multiple RPC providers without recording which provider performed each action
- no status reconciliation after page reload

## Backend reconciliation

For production flows, store:

- user ID/session
- wallet public key
- intent ID/order ID
- transaction signature
- blockhash
- last valid block height
- send timestamp
- RPC provider class/region
- commitment
- current status
- last status check timestamp

Then run background reconciliation using `getSignatureStatuses` and `getTransaction` when possible.

## Explaining expiry to users

Good user copy:

```text
Your wallet approved the request, but the transaction did not confirm before its network time window expired. No app action was completed. Please try again with a fresh transaction.
```

Avoid:

```text
The transaction failed. Try again.
```

The first explains the lifecycle. The second creates panic and support tickets.
