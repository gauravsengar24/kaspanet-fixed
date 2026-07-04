/// Triage a return value of windows handle to `Some(handle)` or `None`
#[cfg(target_os = "windows")]
pub trait HandleUpgrade: Sized {
    fn upgrade(self) -> Option<std::num::NonZeroIsize>;
}

#[cfg(target_os = "windows")]
impl HandleUpgrade for isize {
    #[inline]
    fn upgrade(self) -> Option<std::num::NonZeroIsize> {
        std::num::NonZeroIsize::new(self)
    }
}
