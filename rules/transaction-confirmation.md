# Rule: Transaction Confirmation Language

Use precise status language.

Allowed status labels:

- not signed
- user rejected
- signed
- submitted
- seen
- processed
- confirmed
- finalized
- chain failed
- expired
- unknown

Do not call a transaction successful only because a signature exists.
Do not call a transaction failed only because the UI timed out.
Do not call funds lost unless chain evidence proves a transfer and recovery is impossible.

When unsure, say `status unknown` and provide verification steps.
