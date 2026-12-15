fn read_heap() {
    let raw = Box::into_raw(Box::new(7_i32));
    // Read from the live allocation with ownership suspended.
    let _result = unsafe { *raw };
    let _restored = unsafe { Box::from_raw(raw) };
}

fn read_stack() {
    let value = 9_i32;
    let raw = &raw const value;
    // Read from a live stack local.
    let _result = unsafe { *raw };
}

fn main() {
    read_heap();
    read_stack();
}
