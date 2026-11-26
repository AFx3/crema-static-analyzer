#![feature(bench_black_box)]
use std::ffi::c_void;
use std::hint::black_box;

extern "C" {
    fn memcpy(dst: *mut c_void, src: *const c_void, n: usize) -> *mut c_void;
}

fn main() {
    let src = Box::into_raw(Box::new([1u8; 16]));
    let dst = Box::into_raw(Box::new([2u8; 16]));
    unsafe {
        let r = memcpy(
            dst.cast::<c_void>(),
            src.cast::<u8>() as *const c_void,
            16,
        );
        black_box(r);
        drop(Box::from_raw(src));
        drop(Box::from_raw(dst));
    }
}
