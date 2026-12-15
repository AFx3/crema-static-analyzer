fn main() {
    let raw = Box::into_raw(Box::new(7_i32));
    let owner = unsafe { Box::from_raw(raw) };
    drop(owner);
    // Compilation only. The former allocation has been reclaimed.
    unsafe { *raw = 9; }
}
