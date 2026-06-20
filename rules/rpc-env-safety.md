# Rule: RPC and Environment Safety

Do not ask users to paste full private RPC URLs containing API keys.

Ask for:

- RPC provider name
- region, if known
- free/paid/staked class, if known
- commitment settings
- sanitized endpoint host only if needed

Never recommend unknown transaction relays or opaque executables.

When suggesting multiple RPC providers, remind the user to log which provider sends and which provider checks status, because inconsistent provider views can create false UI failures.
