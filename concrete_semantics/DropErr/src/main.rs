fn main() {
    // The pair of owners leaves scope at the normal return.
    let _owner = Box::new(Box::new(7_i32));
}
