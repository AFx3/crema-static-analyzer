fn main() {
    let raw = Box::into_raw(Box::new(7_i32));
    // Change the payload while ownership is suspended.
    unsafe { *raw = 9; }
    let _restored = unsafe { Box::from_raw(raw) };
}
