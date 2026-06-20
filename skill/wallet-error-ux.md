# Wallet Error UX

Wallet errors are not only engineering errors. They are user experience moments. The agent should help builders distinguish user cancellation, wallet/network mismatch, signature problems, and chain failures.

## Required distinction

Do not merge these into one generic “Transaction failed” message:

- user rejected signing
- wallet locked or unavailable
- wallet connected to wrong cluster
- wallet signed but RPC send failed
- wallet signed and sent but status unknown
- transaction landed and failed on-chain
- transaction landed and succeeded but app did not update

## Recommended user-facing copy

### User rejected

```text
You cancelled the wallet request. No transaction was sent.
```

### Wallet unavailable

```text
We could not connect to your wallet. Please unlock your wallet and try again.
```

### Cluster mismatch

```text
Your wallet appears to be on a different network than this app. Please switch to the correct Solana network and try again.
```

### Signing succeeded, submit failed

```text
Your wallet approved the request, but the app could not submit the transaction to the network. No confirmation was detected. Please try again.
```

### Pending / unknown

```text
Your transaction was submitted and we are still checking its status. You can keep this page open or check again using the transaction signature.
```

### Chain failed

```text
The transaction reached the network but failed during execution. No app action was completed. Network fees may still apply.
```

### Success but app state stale

```text
The transaction appears confirmed on-chain. We are refreshing your app state now. If the update does not appear, contact support with the transaction signature.
```

## Error mapping table

| Symptom | User message | Developer action |
|---|---|---|
| User rejected | User cancelled signing | No retry unless user clicks again |
| Wallet disconnected | Wallet unavailable | Reconnect wallet |
| Signature verification failed | Transaction could not be signed correctly | Check mutation after signing |
| Blockhash expired | Transaction time window expired | Rebuild and re-sign |
| Simulation failed | Transaction would fail on-chain | Decode logs and explain cause |
| Status timeout | Still checking status | Poll/reconcile, do not mark failed |
| Chain err exists | Transaction failed on-chain | Decode and show precise reason |

## Frontend state machine checklist

A production wallet flow should include:

- clear disabled/loading button state
- visible wallet-signing state
- separate user cancellation path
- transaction signature persistence after send
- explorer link only after signature exists
- status polling fallback
- reload recovery
- duplicate-click protection
- idempotency key for backend actions
- user-friendly decoded error messages

## Support-aware UI

Every failure screen should include:

- transaction signature if available
- timestamp
- action attempted
- whether transaction was sent
- current status label
- a copy button for support

Avoid showing raw custom errors to users unless translated. Raw logs are useful for developers, not customers.

## Good failure component fields

```ts
type TxFailureViewModel = {
  intentId: string;
  signature?: string;
  status: 'user_rejected' | 'not_submitted' | 'submitted' | 'unknown' | 'expired' | 'chain_failed';
  userTitle: string;
  userMessage: string;
  developerCode?: string;
  explorerUrl?: string;
  supportPayload: {
    wallet: string;
    cluster: string;
    timestamp: string;
    action: string;
  };
};
```
