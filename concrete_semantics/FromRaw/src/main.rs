fn scalar() {
    let raw = Box::into_raw(Box::new(7_i32));
    // Restore ownership of a scalar allocation.
    let _restored = unsafe { Box::from_raw(raw) };
}

fn nested() {
    let raw = Box::into_raw(Box::new(Box::new(7_i32)));
    // Restore ownership of an allocation that contains a Box.
    let _restored = unsafe { Box::from_raw(raw) };
}

fn main() {
    scalar();
    nested();
}
