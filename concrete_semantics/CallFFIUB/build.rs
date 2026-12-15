use std::{env, path::PathBuf, process::Command};

fn main() {
    let out = PathBuf::from(env::var_os("OUT_DIR").expect("Cargo OUT_DIR"));
    let object = out.join("store.o");
    let archive = out.join("libstore_value.a");
    let clang = env::var_os("CREMA_CLANG").unwrap_or_else(|| "clang-14".into());
    let status = Command::new(clang)
        .args(["-std=c11", "-O0", "-g", "-c", "native/store.c", "-o"])
        .arg(&object)
        .status()
        .expect("run Clang");
    assert!(status.success(), "C compilation failed");
    let status = Command::new("ar")
        .arg("crs")
        .arg(&archive)
        .arg(&object)
        .status()
        .expect("run ar");
    assert!(status.success(), "C archive creation failed");
    println!("cargo:rustc-link-search=native={}", out.display());
    println!("cargo:rustc-link-lib=static=store_value");
    println!("cargo:rerun-if-changed=native/store.c");
    println!("cargo:rerun-if-env-changed=CREMA_CLANG");
}
