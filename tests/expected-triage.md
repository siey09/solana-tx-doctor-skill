# Expected Triage Characteristics

A good response from this skill should include the following.

## For expired/blockhash errors

- identifies blockhash expiry
- asks whether blockhash was fetched near signing
- checks `lastValidBlockHeight`
- warns not to reuse expired signed bytes
- recommends rebuild and re-sign after expiry
- adds status `expired` or `unknown`, not generic failed

## For wallet rejection

- identifies user cancellation
- says no transaction was sent if signing was rejected before submission
- recommends clear UI copy
- does not treat it as chain failure

## For explorer success but app failure

- classifies as UI/backend reconciliation
- checks signature chain status
- recommends updating app state from chain evidence
- adds monitoring for app-state mismatch

## For custom program errors

- maps error to instruction/program/account when possible
- recommends IDL/source lookup
- suggests preflight validation and UX translation

## For support reports

- asks for signature and wallet public address only if needed
- never asks for seed phrase/private key
- explains fees vs transferred funds
- avoids promises before evidence
