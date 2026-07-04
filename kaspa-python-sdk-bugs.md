# kaspa-python-sdk Bug Report

**Repo**: `/Users/gauravsengar/kaspanet-fixed/kaspa-python-sdk`
**Branch**: `main`

## Summary

`cargo check` failed with a compilation error in the `pyo3-stub-gen` v0.17.2 transitive dependency. The project uses Python 3.9, but `pyo3-stub-gen` unconditionally references `PyEncodingWarning`, which is only available when pyo3 targets Python >= 3.10 (gated by `#[cfg(Py_3_10)]` in pyo3).

## Root Cause

The system has Python 3.9.6 installed. The `pyo3` crate conditionally defines `PyEncodingWarning` only when compiled against Python 3.10+ (`#[cfg(Py_3_10)]`). However, `pyo3-stub-gen` v0.17.2's `src/exception.rs:70` unconditionally calls:

```rust
impl_exception_stub_type!(PyEncodingWarning, "EncodingWarning");
```

This causes a compile error because `PyEncodingWarning` does not exist in the pyo3 scope when targeting Python 3.9.

## Fix Applied

1. Created a patched local copy of `pyo3-stub-gen` v0.17.2 at `patches/pyo3-stub-gen/`
2. Added `#[cfg(Py_3_10)]` gate around the `PyEncodingWarning` line in `patches/pyo3-stub-gen/src/exception.rs:70`:

```rust
#[cfg(Py_3_10)]
impl_exception_stub_type!(PyEncodingWarning, "EncodingWarning");
```

3. Added `[patch.crates-io]` section to the workspace `Cargo.toml` to override `pyo3-stub-gen` with the patched local version.

## Alternative Fixes Considered

- Upgrading Python to 3.12+ (restrictive for the build environment)
- Using `pyo3/abi3-py310` feature (would change the ABI)
- Pinning an older `pyo3-stub-gen` version (none available that both works with pyo3 0.27.x and lacks this reference)
- Upgrading `pyo3-stub-gen` to a newer version (would also fix but may introduce other incompatibilities)

## Verification

- `cargo check` — PASS (patch resolves the compilation error)
- `cargo clippy --all-targets` — PASS (only pre-existing warnings from the patched dependency remain)
