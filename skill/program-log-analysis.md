# Program Log Analysis

Use this file when logs include Anchor errors, custom program errors, instruction errors, CPI failures, Token Program errors, or account constraint failures.

## First pass

Extract:

- instruction index that failed
- program ID that failed
- custom error code if present
- Anchor error name if present
- account names if shown
- log line immediately before failure
- consumed compute units
- CPI nesting level

## Anchor error workflow

1. Find the custom error code.
2. Map it to the IDL or program source.
3. Identify which account constraint or instruction branch emitted it.
4. Explain the business meaning, not only the raw error.
5. Suggest preflight checks and UX copy.

Common Anchor-style categories:

- `ConstraintSeeds`
- `ConstraintOwner`
- `ConstraintMut`
- `ConstraintSigner`
- `ConstraintHasOne`
- `AccountNotInitialized`
- `AccountDidNotDeserialize`
- custom `#[error_code]`

## Token/account checks

When token or account errors appear, check:

- account owner
- token mint
- associated token account derivation
- token program ID: Token vs Token-2022
- rent exemption
- delegate/authority
- closed account state
- decimals assumptions

## CPI failures

CPI issues often look like the callee failed, but the caller passed wrong accounts or data.

Check:

- all required programs included
- all signer seeds are correct
- PDA bump matches
- account order matches callee
- remaining accounts are passed correctly
- compute budget is sufficient

## Instruction index mapping

If logs say instruction 2 failed, map index 2 to the transaction builder:

```text
0: ComputeBudget.setComputeUnitLimit
1: ComputeBudget.setComputeUnitPrice
2: Program.deposit
3: TokenProgram.transferChecked
```

This prevents blaming the wrong instruction.

## Output pattern

```text
Program failure analysis
- Failing instruction:
- Failing program:
- Error code/name:
- Human meaning:
- Why it likely happened:
- How to verify:
- Code fix:
- UX message:
- Test to add:
```

## User-facing translation examples

Raw:

```text
custom program error: 0x1771
```

Better:

```text
The transaction reached the program, but the program rejected it because the selected account did not meet the required condition. No app action was completed. Network fees may still apply.
```

Raw:

```text
AccountNotInitialized
```

Better:

```text
One required account has not been created yet. The app should create it first or guide the user through setup.
```

## Tests to recommend

- wrong mint
- wrong owner
- missing ATA
- insufficient SOL for rent
- wrong PDA seed
- wrong signer
- closed account
- Token vs Token-2022 mismatch
- expired/invalid state transition
