# shellcheck shell=bash
# Sourced by installed launchers and the verification script.
die() { printf 'CQPL: %s\n' "$*" >&2; exit 1; }

resolve_clang() {
    local clang
    clang=${CREMA_CLANG:-$(command -v clang-14 || true)}
    [[ $clang == /* && -x $clang ]] || die "set CREMA_CLANG to the absolute path of the pinned Clang 14 executable"
    realpath -e -- "$clang"
}

rust_environment() {
    local version cargo_version
    command -v rustup >/dev/null || die "rustup is required"
    # RUST_TOOLCHAIN comes from the adjacent toolchain.env.
    # shellcheck disable=SC2153
    RUST_SYSROOT=$(rustup run "$RUST_TOOLCHAIN" rustc --print sysroot) ||
        die "install $RUST_TOOLCHAIN and its rustc-dev, rust-src and llvm-tools-preview components"
    version=$(rustup run "$RUST_TOOLCHAIN" rustc -vV)
    cargo_version=$(rustup run "$RUST_TOOLCHAIN" cargo --version)
    [[ $version == *"commit-hash: $RUSTC_COMMIT"* &&
       $version == *"LLVM version: 19.1.3"* &&
       $version == *"host: x86_64-unknown-linux-gnu"* &&
       $cargo_version == "$CARGO_PREFIX" ]] || die "Rust compiler or Cargo version differs from the pin"
    compgen -G "$RUST_SYSROOT/lib/librustc_driver-*.so" >/dev/null ||
        die "missing librustc_driver in $RUST_SYSROOT/lib"
    export RUSTUP_TOOLCHAIN="$RUST_TOOLCHAIN"
    export PATH="$RUST_SYSROOT/bin:$PATH"
    export RUSTC="$RUST_SYSROOT/bin/rustc" CARGO="$RUST_SYSROOT/bin/cargo"
    export LD_LIBRARY_PATH="$RUST_SYSROOT/lib${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
}

check_clang() {
    local version
    version=$("$1" --version)
    [[ ${version%%$'\n'*} == "$CLANG_FRONTEND" ]] ||
        die "expected $CLANG_FRONTEND, got ${version%%$'\n'*}"
}

native_compilers() {
    CC=$(command -v "${CQPL_CC:-gcc-11}") || die "missing GCC $GCC_VERSION"
    CXX=$(command -v "${CQPL_CXX:-g++-11}") || die "missing G++ $GCC_VERSION"
    CC=$(realpath -e -- "$CC")
    CXX=$(realpath -e -- "$CXX")
    [[ $("$CC" -dumpfullversion) == "$GCC_VERSION" &&
       $("$CXX" -dumpfullversion) == "$GCC_VERSION" ]] || die "expected GCC and G++ $GCC_VERSION"
    export CC CXX
}

check_rust_components() {
    local component
    RUST_COMPONENTS=$(rustup component list --toolchain "$RUST_TOOLCHAIN" --installed)
    for component in rustc-dev rust-src 'llvm-tools(-preview)?'; do
        grep -Eq "^$component(-x86_64-unknown-linux-gnu)?$" <<<"$RUST_COMPONENTS" ||
            die "missing Rust component $component"
    done
}
