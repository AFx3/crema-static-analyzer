use std::ffi::c_int;

extern "C" {
    fn store_value(target: *mut c_int) -> c_int;
}

fn main() {
    let owner = Box::new(7);
    let raw = Box::into_raw(owner);
    // C updates the still-live allocation with ownership suspended.
    let _status = unsafe { store_value(raw) };
    let _restored = unsafe { Box::from_raw(raw) };
}
