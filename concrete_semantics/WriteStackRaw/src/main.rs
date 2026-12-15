use std::mem::MaybeUninit;

fn main() {
    let mut storage = MaybeUninit::<i32>::uninit();
    let raw = storage.as_mut_ptr();
    // Initialize the payload without reading it first.
    unsafe { *raw = 9; }
}
