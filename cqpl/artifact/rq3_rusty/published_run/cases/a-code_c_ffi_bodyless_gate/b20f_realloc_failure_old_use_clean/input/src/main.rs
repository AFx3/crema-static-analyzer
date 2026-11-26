#![feature(bench_black_box)]
use std::ffi::c_void;
use std::hint::black_box;
extern "C" { fn gate_seed_malloc(size: usize) -> *mut c_void; fn realloc(p:*mut c_void,n:usize)->*mut c_void; fn free(p:*mut c_void); }
fn main(){ unsafe { let p=gate_seed_malloc(16); if p.is_null(){return;} let q=realloc(p,64); if q.is_null(){ black_box(std::ptr::read_volatile(p.cast::<u8>())); free(p); } else { free(q); } } }
