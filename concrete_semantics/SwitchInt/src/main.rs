fn choose(flag: bool) -> i32 {
    // Join the two assignments at the return block.
    if flag { 7 } else { 9 }
}

fn main() {
    let _choice = choose(false);
}
