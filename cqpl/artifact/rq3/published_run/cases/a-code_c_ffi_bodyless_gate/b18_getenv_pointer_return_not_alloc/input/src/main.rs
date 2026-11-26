#![feature(bench_black_box)]
use std::os::raw::{c_char}; use std::ffi::{CString};
use std::hint::black_box;

extern "C" {
    fn getenv(name: *const c_char) -> *mut c_char;
}

fn main() {
    let name = CString::new("PATH").unwrap();
    unsafe {
        black_box(getenv(name.as_ptr()));
    }
}
