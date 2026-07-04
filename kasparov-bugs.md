# Kasparov Bug Report

## Repository: `/Users/gauravsengar/kaspanet-fixed/kasparov`

## Bugs Found & Fixed

### 1. kaspad version incompatibility — `replace` directive pointed to wrong version

**File:** `go.mod`
**Line:** 17

**Before:**
```
replace github.com/kaspanet/kaspad => ../kaspad
```

**After:**
```
replace github.com/kaspanet/kaspad => ../kaspad-0.6.2
```

**Root Cause:** The local `../kaspad` directory contains a modern version of kaspad (v0.12.x+) that has undergone a comprehensive package restructuring. All the packages imported by kasparov (which was written for kaspad v0.6.2) had been moved or removed:
- `kaspad/logs` → `kaspad/infrastructure/logger`
- `kaspad/config` → `kaspad/infrastructure/config`
- `kaspad/dagconfig` → `kaspad/domain/dagconfig`
- `kaspad/signal` → `kaspad/infrastructure/os/signal`
- `kaspad/domainmessage` → `kaspad/app/appmessage`
- `kaspad/rpc/model` → removed (JSON-RPC API replaced by gRPC)
- `kaspad/rpc/client` → removed (JSON-RPC client replaced by gRPC client)
- `kaspad/util/daghash` → removed
- `kaspad/util/pointers` → removed
- `kaspad/util/subnetworkid` → `kaspad/domain/consensus/utils/subnetworks`
- `kaspad/blockdag` → `kaspad/domain/consensus`
- `kaspad/txscript` → `kaspad/domain/consensus/utils/txscript`

The `replace` directive has been updated to point to a worktree checkout of kaspad at tag `v0.6.2`, which matches the version expected by kasparov.

### 2. `go-secp256k1` version incompatibility — required version mismatch

**File:** `go.mod`
**Line:** 12

**Before:**
```
github.com/kaspanet/go-secp256k1 v0.0.7
```

**After:**
```
github.com/kaspanet/go-secp256k1 v0.0.2
```

**Root Cause:** kaspad v0.6.2 requires `go-secp256k1 v0.0.2`, but kasparov was requiring `v0.0.7`. The newer version of `go-secp256k1` removed the `secp256k1.PrivateKey` type (renamed/restructured the API), causing compilation errors in kaspad's `txscript/sign.go`:
```
../kaspad-0.6.2/txscript/sign.go:19:39: undefined: secp256k1.PrivateKey
```

## Important Note

The `kaspad-0.6.2` worktree was created using `git worktree add` from the main kaspad repo at tag `v0.6.2`. This is required for kasparov to compile since the modern kaspad's API is incompatible with kasparov's codebase.

## Build/Vet Status

- `go build ./...` — PASS
- `go vet ./...` — PASS
