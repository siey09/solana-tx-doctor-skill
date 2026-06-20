# Failure Taxonomy

Use this file to classify the failure before recommending fixes. A useful diagnosis starts by naming the failure class.

## A. Pre-signing and construction failures

Symptoms:

- invalid account metas
- missing signer
- invalid recent blockhash before signing
- malformed instruction data
- token account not found
- wrong program ID
- wrong cluster address

Likely causes:

- deriving PDA with wrong seeds or bump
- using devnet addresses on mainnet or vice versa
- building instructions before required associated token accounts exist
- missing compute budget instructions for heavy transactions
- mixing `@solana/kit` and `@solana/web3.js` incorrectly at adapter boundaries

Verification:

- inspect instruction list before signing
- compare program IDs and token mints to target cluster
- run local/simulated transaction before wallet handoff

Fix:

- validate cluster, program ID, mint, and account owner before signing
- ensure required ATAs exist or add create-ATA instructions
- add account derivation tests

## B. Wallet rejection or signing failures

Symptoms:

- user rejected request
- wallet popup closes
- signature verification failed
- wallet signs but app cannot submit
- wallet adapter error with unclear message

Likely causes:

- user rejected intentionally
- transaction mutated after signing
- wrong signer order or missing fee payer
- unsupported transaction version or lookup table behavior
- wallet network mismatch

Verification:

- compare serialized transaction before and after signing
- log wallet name, adapter, cluster, tx version
- verify fee payer and signers

Fix:

- never mutate transaction bytes after signature
- separate user cancellation from technical failure
- show cluster mismatch guidance

## C. Simulation failures

Symptoms:

- `Transaction simulation failed`
- `custom program error: 0x...`
- `insufficient funds for rent`
- `AccountNotInitialized`
- `InvalidAccountOwner`
- `ConstraintSeeds`
- `ConstraintOwner`
- `ComputationalBudgetExceeded`

Likely causes:

- program/account constraint failure
- insufficient SOL for rent or fees
- token account missing
- stale or incompatible account state
- compute budget too low
- slippage/route state changed before execution

Verification:

- inspect simulation logs
- map Anchor custom error codes to IDL
- compare account ownership, balance, mint, and initialization state

Fix:

- fix account setup or instruction order
- surface exact user action needed
- add preflight checks for balances and accounts

## D. Sending and landing failures

Symptoms:

- `Blockhash not found`
- `TransactionExpiredBlockheightExceededError`
- `Transaction was not confirmed in X seconds`
- signature returned but no transaction appears
- intermittent landing during congestion

Likely causes:

- stale blockhash
- RPC dropped send or did not forward efficiently
- blockhash fetched at mismatched commitment
- confirmation logic waited past `lastValidBlockHeight`
- not rebuilding/re-signing after expiry
- priority fee too low for congestion

Verification:

- record `blockhash`, `lastValidBlockHeight`, `sendTime`, `currentBlockHeight`
- check `getSignatureStatuses` and `getTransaction`
- inspect whether code reuses a signed transaction after expiry

Fix:

- fetch fresh blockhash close to signing
- pass `lastValidBlockHeight` into confirmation logic
- rebuild and re-sign after expiry
- add priority fee and compute budget strategy
- use robust retry logic without duplicating non-idempotent actions

## E. Confirmation and UI state mismatches

Symptoms:

- transaction succeeded but UI shows failed
- user sees pending forever
- app says failed but explorer shows success
- websocket listener missed update
- backend and frontend disagree

Likely causes:

- relying only on websocket subscription
- using one RPC for send and another for status with inconsistent view
- treating timeout as chain failure
- not reconciling with `getSignatureStatuses`
- no durable status in backend

Verification:

- inspect explorer/chain status for signature
- compare app status transitions to chain status
- log commitment level and RPC endpoint used for every status update

Fix:

- treat timeout as `unknown`, not `failed`
- poll status as fallback to websocket
- persist signature and reconcile asynchronously

## F. Program/runtime failures

Symptoms:

- instruction error at specific index
- Anchor constraint error
- custom program error
- CPI failure
- token program error

Likely causes:

- wrong account order
- account owner mismatch
- PDA derivation mismatch
- uninitialized or closed account
- CPI program missing or incorrect
- token extension mismatch

Verification:

- decode program logs
- map instruction index to instruction builder
- map custom error to IDL or source
- inspect account owners and data layout

Fix:

- add account validation before build
- improve error mapping from program code to UX copy
- add integration tests for failing account states

## G. Protocol-specific failures

### Jupiter swaps

Symptoms:

- slippage exceeded
- route no longer valid
- insufficient token account balance
- shared account or ALT issue
- compute budget exceeded

### Metaplex/NFT mints

Symptoms:

- mint sold out
- candy guard failure
- allowlist failure
- invalid mint phase
- token metadata account issue

Handle these with the protocol-specific files.

## H. Support-only reports

Symptoms:

- “Funds were deducted”
- “I paid but got nothing”
- “Transaction failed but SOL disappeared”
- “Wallet charged me twice”

Likely reality:

- fee may have been spent even if transaction failed
- funds may not have transferred if runtime failed
- user may be looking at authorization/signing, not confirmed transfer
- UI may have shown failure despite successful settlement

Required response:

- ask for signature, wallet address, time, wallet, cluster
- never promise refund or recovery before chain evidence
- explain fees vs transferred funds clearly
