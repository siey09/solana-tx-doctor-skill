# Telemetry and Monitoring

Use this file to help a team prevent repeat transaction issues.

## Minimum transaction event model

Log these events:

```text
tx_intent_created
tx_built
tx_simulated
tx_wallet_requested
tx_wallet_rejected
tx_signed
tx_submitted
tx_seen_processed
tx_confirmed
tx_finalized
tx_chain_failed
tx_expired
tx_status_unknown
tx_reconciled
```

## Required fields

```ts
type TxTelemetry = {
  intentId: string;
  userId?: string;
  walletPublicKey: string;
  cluster: string;
  action: string;
  signature?: string;
  blockhash?: string;
  lastValidBlockHeight?: number;
  commitmentForBlockhash?: string;
  commitmentForConfirmation?: string;
  txVersion?: 'legacy' | 'v0';
  rpcSendProvider?: string;
  rpcStatusProvider?: string;
  computeUnitLimit?: number;
  computeUnitPriceMicroLamports?: number;
  simulationErr?: string;
  chainErr?: string;
  walletName?: string;
  walletError?: string;
  createdAt: string;
  updatedAt: string;
};
```

Never log seed phrases, private keys, raw wallet secrets, full API keys, or signing payloads that expose secrets.

## Dashboard widgets

Recommended dashboard:

- transaction success rate by action
- failure rate by class
- expired transaction count
- status unknown count
- median time to confirmed
- p95 time to confirmed
- wallet rejection rate
- simulation failure rate
- chain failure rate
- RPC provider error rate
- priority fee vs landing outcome
- compute units consumed vs limit

## Alerts

Alert when:

- expired transactions spike
- status unknown count grows
- success rate drops below baseline
- p95 confirmation time spikes
- specific program error spikes
- support tickets mention failed funds more than normal

## Correlation IDs

Every transaction flow should have:

- `intentId` for app business action
- `signature` for chain action
- `requestId` for RPC/API call
- `sessionId` for frontend session

Use these to connect user reports to chain evidence.

## Reconciliation job

A backend job should:

1. find intents in `submitted` or `unknown_status`
2. query signature status
3. update to confirmed/finalized/failed/expired/unknown
4. reconcile app state
5. generate alert if chain success and app state mismatch

## Postmortem questions

- Did we know the signature?
- Did we know whether it landed?
- Did the UI mark timeout as failure?
- Did the app recover after reload?
- Could support answer with evidence?
- Did telemetry include blockhash and last valid block height?
- Was this preventable through better preflight, priority fees, or retries?
