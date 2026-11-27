fn main() {
    cc::Build::new()
        .file("src/c.c")
        .compile("ffi");
}
