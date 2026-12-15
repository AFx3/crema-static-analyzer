fn main() {
    let owner = Box::new(7_i32);
    // Consume the Box and retain its address as a raw pointer.
    let _raw = Box::into_raw(owner);
}
