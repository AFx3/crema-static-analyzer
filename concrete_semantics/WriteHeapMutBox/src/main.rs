fn main() {
    let mut owner = Box::new(7_i32);
    // Change the Box payload through its owning place.
    *owner = 9;
}
