fn main() {
    #[cfg(feature = "ffi")]
    cc::Build::new().file("step.c").compile("trait_context_step");
}
