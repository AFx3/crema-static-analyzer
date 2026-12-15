fn main() {
    let raw = std::ptr::null::<i32>();
    // Compilation only. The pointer has no pointee.
    let _invalid = unsafe { *raw };
}
