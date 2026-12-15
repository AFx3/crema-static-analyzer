fn main() {
    let raw = std::ptr::null_mut::<i32>();
    // Compilation only. Null does not identify a Box allocation.
    let _invalid = unsafe { Box::from_raw(raw) };
}
