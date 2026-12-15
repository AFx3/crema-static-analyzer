fn main() {
    let raw = Box::into_raw(Box::new(7_i32));
    // Dropping a copy of the pointer leaves its allocation live.
    std::mem::drop(raw);
}
