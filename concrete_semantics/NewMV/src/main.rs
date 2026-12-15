fn main() {
    let inner = Box::new(7_i32);
    // Move the existing owner into a new Box.
    let _outer = Box::new(inner);
}
