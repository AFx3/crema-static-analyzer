fn main() {
    let owner = Box::new(Box::new(7_i32));
    let raw = Box::into_raw(owner);
    // Restore ownership of the outer Box.
    let _restored = unsafe { Box::from_raw(raw) };
}
