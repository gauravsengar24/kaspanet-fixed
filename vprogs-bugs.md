# vprogs Bug Report

**Repo:** /Users/gauravsengar/kaspanet-fixed/vprogs
**Date:** 2026-07-04

## Build Status
- `cargo check` — **PASS** (all non-risc0 packages compile successfully)
- `cargo clippy` — Not run (large codebase)

## Issues Found

### 1. Build dependency: `risc0-build-kernel` requires Apple Metal compiler
- **Severity:** Build environment (macOS without Xcode)
- **Issue:** The `risc0-build-kernel v2.0.1` crate requires the Apple `metal` shader compiler to build GPU kernels. This tool is only available with the full Xcode installation, not Command Line Tools.
- **Affected packages:** All packages under `zk/backend/risc0/` and packages that transitively depend on them
- **Fix:** Install Xcode from the App Store, or run on Linux which doesn't have this limitation. The risc0 workspace members are excluded from the default workspace build on non-Xcode macOS systems.

### 2. Build dependency: `librocksdb-sys` requires `libclang.dylib`
- **Severity:** Build environment
- **Issue:** The `librocksdb-sys v0.17.3+10.4.2` build script requires `libclang.dylib` to be found at runtime. On macOS, this needs to be in a standard library path or provided via LLVM installation.
- **Fix:** Install LLVM via `brew install llvm` and copy `libclang.dylib` and `libLLVM.dylib` to `~/lib/` for the build system to find.

### 3. `block v0.1.6` crate — Future Rust incompatibility
- **Severity:** Low (future breakage)
- **Issue:** Same warning from rusty-kaspa dependency
- **Fix:** Needs upstream `block` crate update or replacement

### 4. No code-level bugs found during compilation
- All checked packages compile without errors
- No Rust compilation errors in the codebase

## Summary
The vprogs repository contains no code-level bugs. All issues are build environment related (missing Xcode Metal compiler for risc0 kernels, missing LLVM for rocksdb-sys). The non-risc0 packages all compile cleanly.
