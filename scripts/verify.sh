#!/usr/bin/env bash
set -euo pipefail
export LC_ALL=C
here=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
if [[ ${1:-} == --help ]]; then
    printf '%s\n' 'Usage: CQPL_PREFIX=/path/to/install bash scripts/verify.sh [PREFIX]'
    exit 0
fi
[[ $# -le 1 ]] || { printf 'Expected at most one installation prefix\n' >&2; exit 2; }
prefix=$(realpath -e -- "${1:-${CQPL_PREFIX:-$here/../.ae2/install}}")
share="$prefix/share/cqpl"
[[ -f $share/SHA256SUMS ]] || { printf 'Missing installation manifest in %s\n' "$share" >&2; exit 1; }
(cd "$prefix" && sha256sum --check --quiet share/cqpl/SHA256SUMS)

# shellcheck source=toolchain.env
source "$share/toolchain.env"
# shellcheck source=runtime.sh
source "$share/runtime.sh"
unset LD_LIBRARY_PATH LD_PRELOAD LD_AUDIT
for binary in bin/{crema,cqpl_checker,svf-example} libexec/{crema,ffi_extraction,svf-example}; do
    [[ -x $prefix/$binary ]] || die "missing executable $prefix/$binary"
done
extapi_sha=$(<"$share/extapi.sha256")
printf '%s  %s\n' "$extapi_sha" "$share/extapi.bc" | sha256sum --check --status ||
    die "extapi.bc verification failed"
clang=$(resolve_clang)
check_clang "$clang"
clang_sha=$(sha256sum -- "$clang")
[[ ${clang_sha%% *} == "$(<"$share/clang.sha256")" ]] || die "Clang differs from the installation receipt"
native_compilers
command -v ar >/dev/null || die "missing archiver (ar)"

linked_libraries() {
    local binary=$1 links
    links=$(ldd -- "$binary") || die "could not inspect runtime dependencies of $binary"
    [[ $links != *"not found"* ]] || die "$binary has unresolved dependencies: $links"
    printf '%s\n' "$links"
}

resolved_library() {
    awk -v name="$1" 'index($1,name)==1 && $2=="=>" {
        sub(/^[^=]*=>[[:space:]]+/, "")
        sub(/[[:space:]]+\(0x[0-9a-fA-F]+\)$/, "")
        print
    }'
}

dynamic=$(readelf -d -- "$prefix/libexec/svf-example")
[[ $dynamic == *"[\$ORIGIN/../lib]"* ]] || die 'SVF driver lacks the required prefix-relative ELF search path'
svf_links=$(linked_libraries "$prefix/libexec/svf-example")
# Z3 may be discarded by the linker when no symbols
# are required, as observed in the historical SVF driver.
required_libs=(libjsoncpp)
if grep -qE 'NEEDED.*\[libz3\.so[^]]*\]' <<<"$dynamic"; then
    required_libs+=(libz3)
else
    printf 'INFO: no dynamic Z3 dependency (historical behavior)\n'
fi
for lib in "${required_libs[@]}"; do
    path=$(resolved_library "$lib." <<<"$svf_links")
    [[ -n $path && $(realpath -e -- "$path") == "$prefix/lib/"* ]] ||
        die "SVF does not resolve $lib from the installation"
done
[[ $svf_links != *libLLVM* && $svf_links != *libSvf* ]] || die "expected static LLVM and SVF libraries"

rust_environment
check_rust_components
for binary in "$prefix/libexec/crema" "$prefix/libexec/ffi_extraction"; do
    links=$(linked_libraries "$binary")
    driver=$(resolved_library librustc_driver- <<<"$links")
    [[ -n $driver && $(realpath -e -- "$driver") == "$(realpath -e -- "$RUST_SYSROOT")/lib/"* ]] ||
        die "$binary does not resolve librustc_driver from the pinned sysroot"
done
linked_libraries "$prefix/bin/cqpl_checker" >/dev/null
printf 'PASS installation checksums, pinned Rust/Clang, extapi.bc and ELF dependencies (%s)\n' "$prefix"
