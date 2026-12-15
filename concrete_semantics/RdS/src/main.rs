fn main() {
    let value = 7_i32;
    let reference = &value;
    // Load the value of a stack local.
    let _result = *reference;
}
