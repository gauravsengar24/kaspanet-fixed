# workflow-perf-monitor-rs Bug Report

**Repo**: `/Users/gauravsengar/kaspanet-fixed/workflow-perf-monitor-rs`
**Branch**: `master`

## Summary

`cargo check` passed with 3 warnings; `cargo clippy --all-targets` revealed 8 additional warnings (3 unique clippy issues). All have been fixed.

## Issues Found & Fixes Applied

### 1. Unnecessary cast `KERN_SUCCESS as i32` (clippy::unnecessary_cast)

**File**: `src/cpu/ios_macos.rs:34`

```rust
// Before:
if ret != KERN_SUCCESS as i32 {

// After:
if ret != KERN_SUCCESS {
```

`KERN_SUCCESS` is already an `i32`, so the cast is redundant.

### 2. Deprecated `mach_thread_self` from `libc`

**File**: `src/cpu/ios_macos.rs:2,19`

`libc::mach_thread_self` is deprecated in favor of the `mach2` crate. Since the project already depends on `mach` (not `mach2`), the deprecation was suppressed with `#[allow(deprecated)]` and the import changed to use `libc::mach_thread_self` directly via its full path rather than a `use` import.

### 3. Unused item `HandleUpgrade` trait (dead_code)

**File**: `src/utils/ptr_upgrade.rs:1-13`

The `HandleUpgrade` trait is only used on Windows (`src/cpu/windows/thread_times.rs`, `src/fd/windows.rs`). On non-Windows targets it triggered a dead_code warning. Gated the trait + impl with `#[cfg(target_os = "windows")]` and moved `NonZeroIsize` to use full path.

### 4. `Error::new(ErrorKind::Other, ...)` → `Error::other(...)` (clippy::io_other_error)

**File**: `src/mem/process_memory_info.rs:139`

```rust
// Before:
return Err(Error::new(
    std::io::ErrorKind::Other,
    format!("DARWIN_KERN_RET_CODE:{}", kern_ret),
));

// After:
return Err(Error::other(format!("DARWIN_KERN_RET_CODE:{}", kern_ret)));
```

Uses the more concise `Error::other()` constructor available since Rust 1.78.

### 5. Doc list item without indentation (clippy::doc_lazy_continuation)

**File**: `src/fd/mod.rs:15-16`

Added 2-space indentation to doc comment continuation lines.

### 6. Unnecessary `map` identity (clippy::map_identity)

**File**: `src/fd/mod.rs:58`

```rust
// Before:
platform::fd_count_cur().map(|count| count as usize)

// After:
platform::fd_count_cur()
```

The platform function already returns `Result<usize>`, so the identity map was redundant.

### 7. Useless `.into_iter()` on Range (clippy::useless_conversion)

**Files**: `examples/activity_monitor.rs:30,66`

```rust
// Before:
let _ = (0..1_000).into_iter().sum::<i128>();
let _ = (0..9_000).into_iter().sum::<i128>();

// After:
let _ = (0..1_000).sum::<i128>();
let _ = (0..9_000).sum::<i128>();
```

## Verification

- `cargo check` — PASS
- `cargo clippy --all-targets` — PASS (0 warnings)
