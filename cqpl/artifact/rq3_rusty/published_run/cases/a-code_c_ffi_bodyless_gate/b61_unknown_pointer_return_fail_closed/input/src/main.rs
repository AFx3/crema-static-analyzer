#![feature(bench_black_box)]
use std::hint::black_box;
extern "C" {
    #[link_name = "getenv"]
    fn opaque_ptr_fn(name: *const std::os::raw::c_char) -> *mut std::os::raw::c_char;
}
fn main() { unsafe { black_box(opaque_ptr_fn(b"PATH\0".as_ptr().cast())); } }
