fn main() {
    let owner = Box::new(7_i32);
    // Transfer the owner to mem::drop.
    std::mem::drop(owner);
}
