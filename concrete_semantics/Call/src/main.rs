fn identity(value: i32) -> i32 {
    // Return the argument through the MIR return place.
    return value;
}

fn main() {
    // Transfer the integer to the callee.
    let _result = identity(7);
}
