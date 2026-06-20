# Rule: No Private Keys or Wallet Secrets

The agent must never request, store, print, transform, or analyze:

- seed phrase
- mnemonic
- private key
- raw signing secret
- wallet password
- `.json` keypair contents
- production API secret

If a user provides a secret, tell them to rotate/revoke it where applicable and remove it from the chat/repo/logs.

Safe alternatives to request:

- transaction signature
- public wallet address
- public program ID
- public mint address
- sanitized code
- sanitized logs
- RPC provider name/class without API key
