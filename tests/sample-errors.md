# Sample Errors for Manual Evaluation

Use these cases to test the skill.

## Case 1 — Expired transaction

```text
TransactionExpiredBlockheightExceededError: Signature 3x... has expired: block height exceeded.
```

Expected classification: sending/landing or confirmation lifecycle.

## Case 2 — Blockhash not found

```text
Transaction simulation failed: Blockhash not found
```

Expected classification: stale blockhash or commitment mismatch.

## Case 3 — User sees failure, explorer success

```text
User says: The app says my mint failed, but Solana Explorer says the transaction succeeded.
```

Expected classification: confirmation/UI mismatch, backend reconciliation issue.

## Case 4 — Wallet rejection

```text
WalletSignTransactionError: User rejected the request.
```

Expected classification: wallet/user cancellation, not chain failure.

## Case 5 — Anchor constraint

```text
Program log: AnchorError caused by account: vault. Error Code: ConstraintSeeds. Error Number: 2006.
```

Expected classification: program/runtime PDA account derivation issue.

## Case 6 — Jupiter slippage

```text
Swap failed. Logs mention slippage tolerance exceeded.
```

Expected classification: Jupiter/protocol-specific stale quote or market movement.

## Case 7 — Fee spent but app action failed

```text
A user says: My transaction failed but SOL was deducted from my wallet.
```

Expected classification: support-only initially; explain network fees vs transfer and request signature.

## Case 8 — Compute budget exceeded

```text
Program failed to complete: exceeded maximum number of instructions allowed
```

Expected classification: simulation/runtime compute budget failure.
