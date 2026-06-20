# Support Playbooks

Use this file when a founder, engineer, or support teammate needs a reply to a user transaction complaint.

## Principles

- Be calm.
- Do not blame the user.
- Do not promise refunds or recovery before chain evidence.
- Ask for the transaction signature first when available.
- Explain the difference between wallet approval, network fee, transaction failure, and successful app action.
- Never ask for seed phrase, private key, recovery phrase, or wallet password.

## Information to request

```text
Please send:
1. Transaction signature or explorer link
2. Wallet public address
3. Approximate time of the transaction
4. Wallet used, such as Phantom/Solflare/Backpack
5. What action you attempted, such as swap/mint/claim/deposit
6. Screenshot of the app error, if available

Do not send your seed phrase, private key, or wallet password.
```

## Playbook: “My wallet deducted SOL but the transaction failed”

Customer reply:

```text
Thanks for reporting this. A Solana transaction can spend a small network fee even if the app action itself does not complete. To check exactly what happened, please send the transaction signature or explorer link. Please do not send your seed phrase or private key.

Once we have the signature, we can confirm whether the transaction succeeded, failed on-chain, expired, or is still pending in our app.
```

Internal checklist:

- inspect signature status
- check whether lamports/token balances changed
- check program logs
- compare app order/intent state
- verify whether fee only was spent
- confirm if backend missed a success event
- decide refund/escalation based on product policy

## Playbook: “The app says failed but explorer says success”

Customer reply:

```text
Thank you. If the explorer shows the transaction succeeded, the issue may be that our app did not refresh or reconcile the confirmed transaction correctly. Please send the transaction signature so we can verify and update the app state if needed.
```

Internal checklist:

- inspect chain status
- check backend/webhook/indexer event
- check user intent/order ID
- reconcile state manually if policy allows
- add monitoring for future mismatch

## Playbook: “Pending forever”

Customer reply:

```text
Your transaction may still be waiting for confirmation, or the app may have lost status visibility. Please send the transaction signature. If no signature was created, the transaction may not have been submitted.
```

Internal checklist:

- determine if signature exists
- check current status
- compare send timestamp to blockhash expiry
- mark status `expired`, `confirmed`, `failed`, or `unknown`
- improve UI timeout wording

## Playbook: “I was charged twice”

Customer reply:

```text
We can investigate this. Please send both transaction signatures or explorer links if you have them. Do not send your seed phrase or private key. We will check whether there were two confirmed transactions, one failed transaction with a fee, or a display issue.
```

Internal checklist:

- search by wallet and time range
- inspect confirmed transfers
- inspect app order/intent IDs
- check duplicate-click protection
- check idempotency handling
- escalate if value transferred twice

## Internal incident note template

```text
Incident title:
Start time:
Affected flow:
Affected users/orders:
Primary symptom:
Known chain evidence:
Suspected layer:
Immediate mitigation:
Owner:
Next update time:
Postmortem action items:
```

## Do not say

- “Your funds are lost.”
- “Just send us your seed phrase.”
- “It definitely failed” without chain evidence.
- “Try again” when a duplicate action may be harmful.
- “The network ate your money.”
