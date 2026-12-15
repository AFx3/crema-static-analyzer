use std::ffi::c_int;

extern "C" {
    fn store_value(target: *mut c_int) -> c_int;
}

fn main() {
    let mut owner = Box::new(7);
    let raw = &raw mut *owner;
    // C changes the allocation while the Box still owns it.
    let _status = unsafe { store_value(raw) };
}
