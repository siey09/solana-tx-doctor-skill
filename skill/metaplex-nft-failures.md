# Metaplex and NFT Mint Failure Patterns

Use this file for NFT mints, candy machine/candy guard flows, compressed NFT mints, metadata account errors, and listing/purchase flows.

## Common mint failures

### Sold out or supply changed

Symptoms:

- simulation or runtime rejects mint
- UI showed supply available but transaction failed
- high-traffic mint

Fix:

- refresh supply before signing
- make UI optimistic but honest
- explain that availability changed before confirmation

### Mint phase or guard failure

Symptoms:

- allowlist failure
- start/end time issue
- payment guard issue
- bot tax / guard-specific error

Fix:

- decode guard error
- pre-check wallet eligibility
- show phase-specific reason

### Insufficient SOL or token payment

Symptoms:

- insufficient funds for fee/rent/payment
- payment token ATA missing

Fix:

- pre-check full cost: mint price + rent + network fee + priority fee
- create missing ATAs if needed
- surface exact balance requirement

### Metadata/account issue

Symptoms:

- metadata account exists/invalid
- edition account issue
- collection verification issue
- wrong update authority

Fix:

- verify account derivations
- verify program IDs and collection accounts
- add integration tests for metadata creation

## NFT mint UX states

Use precise states:

```text
checking_eligibility
awaiting_wallet
submitted
mint_confirmed
mint_failed
sold_out_before_confirmation
eligibility_failed
payment_failed
unknown_status
```

## User-facing copy

### Sold out before confirmation

```text
Your wallet approved the mint request, but the mint sold out before your transaction confirmed. No NFT was minted. Network fees may still apply if the transaction reached the network.
```

### Eligibility failed

```text
The mint program rejected this wallet for the current phase. Please check the allowlist, mint phase, or wallet requirements.
```

### Payment/fee issue

```text
The wallet does not have enough balance to cover the mint price and required network/rent fees.
```

## Builder checklist

- pre-check eligibility
- pre-check balance including rent and priority fee
- refresh supply before signing
- show mint phase and cutoff time
- persist signature and mint intent
- reconcile minted asset after confirmation
- provide support payload with wallet, mint, signature, phase, and timestamp
