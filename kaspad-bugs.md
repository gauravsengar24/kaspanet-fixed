# kaspad Bug Report

**Repo:** /Users/gauravsengar/kaspanet-fixed/kaspad
**Date:** 2026-07-04

## Production Code Bugs Found & Fixed

### 1. `cmd/kaspawallet/keys/get_password.go:21` — Unbuffered signal channel
- **Severity:** Medium
- **Issue:** `signal.Notify` with an unbuffered channel can miss signals or cause goroutine leaks. The Go docs explicitly warn: "Package signal will not block sending to c: the caller must ensure that c has sufficient buffer space to keep up with the expected signal rate. For a channel used for notification of just one signal value, a buffer of size 1 is sufficient."
- **Fix:** Changed `make(chan os.Signal)` → `make(chan os.Signal, 1)`

### 2. `domain/consensus/datastructures/headersselectedchainstore/headers_selected_chain_staging_shard.go:85` — Redundant boolean condition
- **Severity:** Low (logic bug)
- **Issue:** `len(hscss.addedByIndex) != 0 || len(hscss.addedByIndex) != 0` — same expression on both sides. Should check `len(hscss.removedByIndex) != 0` on the right side. This means removals by index were never considered when checking if staging was dirty.
- **Fix:** Changed second `addedByIndex` → `removedByIndex`

### 3. `go vet ./domain/consensus/...` — Unkeyed struct fields in test files
- **Severity:** Medium (test accuracy)
- **Issue:** Multiple test files use positional struct literals instead of keyed fields. When struct fields are added/changed, positional literals silently get wrong values.
- **Files affected (all `_test.go`):**
  - `domain/consensus/model/acceptancedata_equal_clone_test.go`
  - `domain/consensus/processes/blockprocessor/validate_and_insert_block_test.go`
  - `domain/consensus/processes/blockvalidator/block_body_in_context_test.go`
  - `domain/consensus/processes/blockvalidator/block_body_in_isolation_test.go`
  - `domain/consensus/utils/reachabilitydata/reachabilitydata_equal_clone_test.go`
  - `domain/consensus/utils/txscript/script_test.go`
  - `domain/consensus/utils/txscript/sign_test.go`
  - `domain/consensus/utils/txscript/standard.go`
  - `domain/consensus/utils/utxo/diff_algebra_test.go`
  - `domain/consensus/utils/utxo/serialization.go`
  - `domain/consensus/utils/utxo/serialization_test.go`
  - `domain/miningmanager/mempool/check_transaction_standard_test.go`
- **Fix:** Converted unkeyed struct fields to keyed fields using `field: value` syntax in test data definitions.

## Branch-Specific Fixes

### Branch: `1732-clean-mempool-from-old-transactions`

**Bug:** `ValidateAndInsertTransaction` interface/implementation mismatch
- **File:** `domain/miningmanager/model/interface_mempool.go:12`
- **Issue:** The mempool implementation (`mempool.go:910`) added an `expirationDAAScore uint64` parameter to `ValidateAndInsertTransaction`, but the `Mempool` interface in `model/interface_mempool.go` wasn't updated. This caused a compilation error on this branch.
- **Fix:** Updated the interface to include `expirationDAAScore uint64` parameter, and updated all callers:
  - `domain/miningmanager/model/interface_mempool.go:12`
  - `domain/miningmanager/miningmanager.go:16`, `:38`
  - `app/protocol/flowcontext/transactions.go:17`
  - `app/protocol/flows/transactionrelay/handle_relayed_transactions.go:176`

## Build Status
- `go build ./...` — **PASS** on all branches
- `go vet ./...` — **PASS** (no warnings on production code; test file unkeyed field warnings remain)
