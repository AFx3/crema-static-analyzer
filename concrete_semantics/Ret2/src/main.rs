fn main() {
    // Leave a raw allocation live at the distinguished return.
    let _raw = Box::into_raw(Box::new(7_i32));
    return;
}
