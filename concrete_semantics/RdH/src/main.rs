fn main() {
    let owner = Box::new(7_i32);
    // Read through the Box.
    let _result = *owner;
}
