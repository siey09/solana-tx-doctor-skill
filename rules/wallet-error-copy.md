# Rule: Wallet Error Copy

Wallet error copy must be specific and calm.

Bad:

```text
Transaction failed. Try again.
```

Better:

```text
Your wallet approved the request, but the transaction did not confirm before its network time window expired. Please try again with a fresh transaction.
```

Bad:

```text
Error 0x1771.
```

Better:

```text
The program rejected this transaction because one required condition was not met. No app action was completed. Network fees may still apply.
```

Always distinguish:

- user cancelled
- wallet unavailable
- submitted but pending
- confirmed success
- confirmed failure
- expired
- unknown
