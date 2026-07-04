# DNS Seeder Bug Report

## Repository: `/Users/gauravsengar/kaspanet-fixed/dnsseeder`

## Bugs Found & Fixed

### 1. `grpc_test.go:39` - Wrong argument types in `amgr.Good()` call

**File:** `grpc_test.go`
**Line:** 39

**Before:**
```go
amgr.Good(ip, nil)
```

**After:**
```go
amgr.Good(netAddress, nil, nil)
```

**Root Cause:** The `Manager.Good()` method (defined in `manager.go:197`) expects `(*appmessage.NetAddress, *string, *externalapi.DomainSubnetworkID)` as arguments, but the test was passing `(net.IP, nil)`. The `netAddress` variable was already created on line 37 and should have been used instead of `ip`.

## Build/Vet Status

- `go build ./...` — PASS
- `go vet ./...` — PASS
