#!/usr/bin/env bash
set -euo pipefail
export LC_ALL=C
here=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
root=$(cd -- "$here/.." && pwd -P)
source "$here/toolchain.env"
source "$here/runtime.sh"

stage=all
case ${1:-} in
    --help|-h)
        printf '%s\n' 'Usage: bash scripts/bootstrap.sh [--stage preflight|rust|svf|install|all]' \
            'See scripts/BUILD.md for CQPL_PREFIX, CQPL_BUILD_DIR, CQPL_SCRATCH_DIR and native dependency inputs.'
        exit 0;;
    --stage) [[ $# == 2 ]] || die "--stage requires one value"; stage=$2;;
    '') [[ $# == 0 ]] || die "unexpected argument";;
    *) die "unrecognized option $1";;
esac
case $stage in preflight|rust|svf|install|all) ;; *) die "unknown stage $stage";; esac

[[ $(uname -sm) == 'Linux x86_64' ]] || die "the pinned toolchain requires Linux x86-64"
for tool in git cmake make python3 realpath sha256sum readelf ldd flock df ar; do
    command -v "$tool" >/dev/null || die "missing prerequisite $tool"
done
[[ ${CQPL_JOBS:-2} =~ ^[1-9][0-9]*$ ]] || die "CQPL_JOBS must be a positive integer"
jobs=${CQPL_JOBS:-2}
prefix_arg=${CQPL_PREFIX:-$root/.ae2/install}
[[ ! -e $prefix_arg && ! -L $prefix_arg ]] || die "installation prefix already exists: $prefix_arg"
prefix=$(realpath -m -- "$prefix_arg")
build=$(realpath -m -- "${CQPL_BUILD_DIR:-$root/.ae2/build}")
scratch=$(realpath -m -- "${CQPL_SCRATCH_DIR:-$build/tmp}")
deps=$(realpath -m -- "${CQPL_DEPS_DIR:-$root/.ae2/deps}")
for output in "$prefix" "$build" "$scratch"; do
    case "$output/" in
        "$root/.ae2/"*) ;;
        "$root/"*) die "choose an output directory outside the source tree or under $root/.ae2";;
    esac
done
[[ "$prefix/" != "$build/"* && "$build/" != "$prefix/"* &&
   "$scratch/" != "$prefix/"* && "$prefix/" != "$scratch/"* &&
   "$build/" != "$deps/"* && "$deps/" != "$build/"* &&
   "$prefix/" != "$deps/"* && "$deps/" != "$prefix/"* &&
   "$scratch/" != "$deps/"* && "$deps/" != "$scratch/"* ]] ||
    die "installation, dependency, build and scratch paths overlap"

unset LD_LIBRARY_PATH LD_PRELOAD LD_AUDIT
rust_environment
check_rust_components
clang=$(resolve_clang)
check_clang "$clang"
cmake_version=$(cmake --version)
[[ ${cmake_version%%$'\n'*} == "cmake version $CMAKE_VERSION" ]] || die "expected CMake $CMAKE_VERSION"
native_compilers
cc=$CC
cxx=$CXX
llvm=$(realpath -m -- "${LLVM_DIR:-$deps/llvm/lib/cmake/llvm}")
svf=$(realpath -m -- "${SVF_DIR:-$deps/svf/lib/cmake/SVF}")
svf_source=$(realpath -m -- "${CQPL_SVF_SOURCE:-$deps/src/SVF}")
jsoncpp=$(realpath -m -- "${jsoncpp_DIR:-$deps/jsoncpp/lib/cmake/jsoncpp}")
z3=$(realpath -m -- "${Z3_LIBRARY:-$deps/z3/lib/libz3.so}")
z3_headers=$(realpath -m -- "${Z3_INCLUDE_DIR:-$deps/z3-headers/include}")
extapi=$(realpath -m -- "${CQPL_EXTAPI:-$svf/../../extapi.bc}")
extapi_expected=${CQPL_EXTAPI_SHA256:-$EXTAPI_REFERENCE_SHA}
[[ $extapi_expected =~ ^[0-9a-f]{64}$ ]] || die "CQPL_EXTAPI_SHA256 must be a lowercase SHA-256"
for file in "$llvm/LLVMConfig.cmake" "$svf/SVFConfig.cmake" \
    "$svf/../../libSvfLLVM.a" "$svf/../../libSvfCore.a" "$jsoncpp/jsoncppConfig.cmake" \
    "$z3" "$z3_headers/z3++.h" "$z3_headers/z3_version.h" "$extapi"; do
    [[ -s $file ]] || die "missing native prerequisite $file (see scripts/BUILD.md)"
done
[[ $(git -C "$svf_source" rev-parse HEAD) == "$SVF_REVISION" ]] ||
    die "expected SVF reconstruction checkout $SVF_REVISION"
[[ -z $(git -C "$svf_source" status --porcelain) ]] || die "SVF reconstruction checkout must be clean"
grep -Fxq 'set(PACKAGE_VERSION "16.0.4")' "$llvm/LLVMConfigVersion.cmake" ||
    die "expected LLVM 16.0.4 at $llvm"
grep -Fxq 'set(PACKAGE_VERSION "3.1")' "$svf/SVFConfigVersion.cmake" ||
    die "expected SVF 3.1 at $svf"
grep -Fxq 'set(PACKAGE_VERSION "1.9.5")' "$jsoncpp/jsoncppConfigVersion.cmake" ||
    die "expected jsoncpp 1.9.5 at $jsoncpp"
grep -Eq '^#define Z3_FULL_VERSION[[:space:]]+"4\.8\.12\.0"' "$z3_headers/z3_version.h" ||
    die "expected the recorded Z3 4.8.12 driver headers"
python3 - "$z3" <<'PYZ3'
from ctypes import CDLL, POINTER, byref, c_uint
import sys

get_version = CDLL(sys.argv[1]).Z3_get_version
get_version.argtypes = [POINTER(c_uint)] * 4
get_version.restype = None
version = [c_uint() for _ in range(4)]
get_version(*(byref(part) for part in version))
actual = tuple(part.value for part in version)
if actual != (4, 8, 8, 0):
    sys.exit(f"Expected Z3 runtime 4.8.8.0, found {actual}")
PYZ3
printf '%s  %s\n' "$extapi_expected" "$extapi" | sha256sum --check --status ||
    die "extapi.bc checksum mismatch. Supply the historical file or an explicitly reviewed candidate and its digest"

declare -A required_kib space_probe
budget_space() {
    local probe=$1 gib=$2 device
    while [[ ! -d $probe ]]; do probe=$(dirname -- "$probe"); done
    device=$(stat -c %d -- "$probe")
    required_kib[$device]=$(( ${required_kib[$device]:-0} + gib * 1024 * 1024 ))
    space_probe[$device]=$probe
}

if [[ $stage != install ]]; then
    budget_space "$build" 8
fi
budget_space "$scratch" 2
budget_space "$prefix" 1
for device in "${!required_kib[@]}"; do
    probe=${space_probe[$device]}
    available=$(df -Pk -- "$probe" | awk 'NR==2 {print $4}')
    needed=${required_kib[$device]}
    [[ $available =~ ^[0-9]+$ && $available -ge $needed ]] ||
        die "need at least $((needed / 1024 / 1024)) GiB free on the filesystem at $probe"
done
printf '[preflight] prerequisites found; dependency and compiler configuration recorded at build time\n'
[[ $stage != preflight ]] || exit 0

if [[ -d $build && ! -f $build/.cqpl-build && -n $(ls -A -- "$build") ]]; then
    die "use a new build directory or one created by this bootstrap"
fi
mkdir -p -- "$build" "$scratch" "$(dirname -- "$prefix")"
exec 9>"$build/.cqpl-build"
flock -n 9 || die "another bootstrap holds $build"
export TMPDIR="$scratch" CARGO_INCREMENTAL=0 CC="$cc" CXX="$cxx"
unset RUSTFLAGS CARGO_ENCODED_RUSTFLAGS RUSTC_WRAPPER RUSTC_WORKSPACE_WRAPPER

configuration=$(mktemp "$build/configuration.XXXXXX")
(
    cd "$root"
    printf 'source_commit=%s\n' "$(git rev-parse HEAD)"
    printf 'source_tree=%s\n' "$(git rev-parse 'HEAD^{tree}')"
    printf 'rust_toolchain=%s\nrust_sysroot=%s\n' "$RUST_TOOLCHAIN" "$RUST_SYSROOT"
    rustc -vV
    cargo --version
    "$clang" --version
    "$cc" --version
    cmake --version
    printf 'gcc=%s\ngxx=%s\nllvm=%s\nsvf=%s\nsvf_revision=%s\njsoncpp=%s\nz3_runtime=%s\nz3_headers=%s\n' \
        "$cc" "$cxx" "$llvm" "$svf" "$SVF_REVISION" "$jsoncpp" "$z3" "$z3_headers"
    printf 'profile_rust=debug (locked, offline, nonincremental)\nprofile_svf=Debug (Release static LLVM/SVF)\n'
    printf '%s\n' "$RUST_COMPONENTS"
    printf 'jobs=%s\ncargo_home=%s\nbuild=%s\nscratch=%s\n' "$jobs" "${CARGO_HOME:-<rust default>}" "$build" "$scratch"
    sha256sum -- "$llvm/LLVMConfig.cmake" "$svf/SVFConfig.cmake" "$svf/../../libSvfLLVM.a" \
        "$svf/../../libSvfCore.a" "$jsoncpp/jsoncppConfig.cmake" "$z3" \
        "$z3_headers/z3_version.h" "$extapi" "$clang"
    git ls-files -z -- crema/src crema/ffi_extraction/src crema/Cargo.toml crema/Cargo.lock \
        crema/build.rs cqpl/cqpl_checker/src cqpl/cqpl_checker/Cargo.toml cqpl/cqpl_checker/Cargo.lock \
        SVF-example/CMakeLists.txt SVF-example/src/CMakeLists.txt SVF-example/src/svf-ex.cpp | \
        xargs -0 sha256sum --
    sha256sum -- crema/ffi_extraction/Cargo.toml scripts/bootstrap.sh scripts/toolchain.env \
        scripts/runtime.sh scripts/verify.sh scripts/crema-launcher scripts/svf-launcher
) > "$configuration"
if [[ -f $build/configuration.txt ]]; then
    cmp -s -- "$configuration" "$build/configuration.txt" ||
        die "source or build inputs changed; use a new CQPL_BUILD_DIR"
else
    mv -- "$configuration" "$build/configuration.txt"
fi

rust_build() (
    printf '[rust] building CREMA, FFI extractor and CQPL\n'
    cd "$root"
    cargo build --locked --offline --jobs "$jobs" --manifest-path crema/Cargo.toml \
        --workspace --target-dir "$build/crema"
    cargo build --locked --offline --jobs "$jobs" --manifest-path cqpl/cqpl_checker/Cargo.toml \
        --target-dir "$build/cqpl"
    cd "$build"
    sha256sum crema/debug/crema crema/debug/ffi_extraction cqpl/debug/cqpl_checker > rust.sha256
)

svf_build() (
    printf '[svf] configuring and building driver out of source\n'
    cmake -S "$root/SVF-example" -B "$build/svf" -G "Unix Makefiles" \
        -DCMAKE_BUILD_TYPE=Debug -DCMAKE_C_COMPILER="$cc" -DCMAKE_CXX_COMPILER="$cxx" \
        -DLLVM_DIR="$llvm" -DSVF_DIR="$svf" -Djsoncpp_DIR="$jsoncpp" \
        -DZ3_LIBRARY="$z3" -DZ3_INCLUDE_DIR="$z3_headers"
    cmake --build "$build/svf" --parallel "$jobs"
    cd "$build"
    mapfile -t libraries < svf/runtime-libs.txt
    sha256sum svf/src/svf-example svf/runtime-libs.txt "${libraries[@]}" > svf.sha256
)

install_tools() (
    printf '[install] assembling a new prefix\n'
    cd "$build"
    sha256sum --check --quiet rust.sha256 svf.sha256 || die "complete and verify both build stages before installing"
    staging=$(mktemp -d "$(dirname -- "$prefix")/.cqpl-install.XXXXXXXX")
    printf '[install] staging at %s\n' "$staging"
    install -d -- "$staging"/{bin,lib,libexec,share/cqpl}
    cmake --install "$build/svf" --prefix "$staging"
    install -m 755 crema/debug/{crema,ffi_extraction} "$staging/libexec/"
    install -m 755 cqpl/debug/cqpl_checker "$staging/bin/"
    install -m 755 "$here/crema-launcher" "$staging/bin/crema"
    install -m 755 "$here/svf-launcher" "$staging/bin/svf-example"
    install -m 644 "$here"/{toolchain.env,runtime.sh} configuration.txt "$staging/share/cqpl/"
    install -m 644 "$extapi" "$staging/share/cqpl/extapi.bc"
    printf '%s\n' "$extapi_expected" > "$staging/share/cqpl/extapi.sha256"
    clang_hash=$(sha256sum -- "$clang")
    printf '%s\n' "${clang_hash%% *}" > "$staging/share/cqpl/clang.sha256"
    while IFS= read -r library; do
        soname=$(readelf -d -- "$library" | sed -n 's/.*(SONAME).*\[\([^/]*\)\].*/\1/p')
        [[ $soname == libz3.so* || $soname == libjsoncpp.so* ]] ||
            die "unexpected shared-library SONAME in $library"
        install -m 644 "$library" "$staging/lib/$soname"
    done < svf/runtime-libs.txt
    (
        cd "$staging"
        find bin lib libexec share/cqpl -type f ! -name SHA256SUMS -print0 |
            sort -z | xargs -0 sha256sum > share/cqpl/SHA256SUMS
    )
    CQPL_PREFIX="$staging" CREMA_CLANG="$clang" bash "$here/verify.sh"
    mv -T -n -- "$staging" "$prefix"
    [[ ! -e $staging ]] || die "prefix already exists; staged installation retained at $staging"
    printf '[install] PASS %s\n' "$prefix"
)

case $stage in rust|all) rust_build 2>&1 | tee "$build/rust.log";; esac
case $stage in svf|all) svf_build 2>&1 | tee "$build/svf.log";; esac
case $stage in install|all) install_tools 2>&1 | tee "$build/install.log";; esac
