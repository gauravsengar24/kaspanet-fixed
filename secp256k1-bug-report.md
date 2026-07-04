# Bug Report: secp256k1 (C library)

**Repo**: `/Users/gauravsengar/kaspanet-fixed/secp256k1`
**Branch(es)**: `master`

## Build Results

### master branch
- `./autogen.sh && ./configure && make`: PASS (compiles successfully)

## Bugs Found

### 1. Bitwise AND used where logical AND was intended
**File**: `src/ecdsa_impl.h:312`
**Code**: `return !secp256k1_scalar_is_zero(sigr) & !secp256k1_scalar_is_zero(sigs);`
**Fix**: Changed `&` to `&&`
**Status**: FIXED

The bitwise `&` with boolean operands triggers a compiler warning (`-Wbitwise-instead-of-logical`) and is semantically incorrect for boolean logic since it does not short-circuit.

### 2. OpenSSL 3.x deprecated API usage (warnings only, not fixed)
Multiple files use OpenSSL 3.0-deprecated EC_KEY functions:
- `src/bench_verify.c`: `EC_KEY_new`, `EC_KEY_set_group`, `o2i_ECPublicKey`, `ECDSA_verify`, `EC_KEY_free`
- `src/tests.c`: `EC_KEY_new_by_curve_name`, `d2i_ECPrivateKey`, `EC_KEY_check_key`, `ECDSA_sign`, `ECDSA_verify`, `EC_KEY_free`

These are deprecated in OpenSSL 3.0+ and produce warnings. A proper fix would require migrating to the EVP API (`EVP_PKEY`, `EVP_PKEY_CTX`, etc.), which is a larger refactor. Not fixed in this pass.

## Summary
One real bug (bitwise `&` → `&&`) was found and fixed. OpenSSL 3.x deprecation warnings remain as they require a larger migration.
