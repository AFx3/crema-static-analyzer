# Relocatable CREMA, CQPL and SVF installation

AE-2 supplies a Linux x86-64 source build and a moveable installation prefix. Local build, smoke and relocation passed, with 639 CREMA tests passed and one ignored, 352 CQPL tests passed, and 37/37 consumed SVF outputs matched. Independent clean-host native reconstruction remains unvalidated. Use the installed executables for the smoke and the [unified evaluation](../evaluation/README.md).

## Prerequisites and evidence

| Input | Pin and provenance |
|---|---|
| Rust | `nightly-2024-11-21-x86_64-unknown-linux-gnu`, rustc 1.84.0-nightly `3fee0f12e4f595948f8f54f57c8b7a7a58127124`, Cargo 1.84.0-nightly `66221abde`, internal LLVM 19.1.3. Install `rustc-dev`, `rust-src` and `llvm-tools-preview`. |
| C frontend | Ubuntu Clang 14.0.0-1ubuntu1.1 for CREMA C IR and native objects. The reference Clang executable SHA-256 is in [SVF_REBUILD_AUDIT.txt](../reference-results/toolchain/SVF_REBUILD_AUDIT.txt). The bootstrap pins the version and records the acquired binary digest, which the installed launcher verifies. |
| Native driver build | GCC/G++ 11.4.0 and CMake 3.31.4. The reference generator used GNU Make 4.3. Linux binutils, libstdc++, glibc and the system LLVM link dependencies (zlib, zstd, terminfo, libxml2 development headers/libraries) must be available. The complete historical system-package snapshot was not recorded. |
| LLVM | 16.0.4, upstream `llvmorg-16.0.4` at `ae42196bc493ffe877a7e3dff8be32035dea4d07`, Release static libraries, RTTI and exceptions off. Use its Clang 16.0.4 to construct SVF's external API module and its `llvm-as` for the producer tests. This LLVM is separate from Rust's internal LLVM and the Clang 14 frontend. |
| SVF | 3.1, Release static archives, assertions enabled, RTTI and exceptions off. The observed source checkout was `c28040934003d16c4740faa36610147a9b96d823`. The archived library digests establish the reference bytes. Their exact source-to-binary provenance remains open, so the checkout is the reconstruction candidate. |
| Z3 and jsoncpp | The linked Z3 runtime is 4.8.8.0. The driver used system Z3 4.8.12.0 headers. SVF itself was built against its 4.8.8 headers. jsoncpp 1.9.5 matches the local package evidence and the recorded `libjsoncpp.so.25` ABI. The historical distribution package build provenance for these libraries remains incomplete. |
| External API | Reference `extapi.bc` SHA-256 `4a69cca93f7031982011012bfd6e6b11440363032556c1012bde9a3c96e4d020`. The reference payload is preserved under `rebuild/prerequisites/extapi.bc` in the restricted SVF archive. A fresh build can embed different source paths. Any substitute requires an explicit candidate digest and the operational-equivalence gate. |

CREMA, its standalone extractor and CQPL use the historical Cargo debug profile. Cargo tool builds are offline, locked and nonincremental. The SVF driver uses Debug GNU++17 with PIC, `-O0 -g`, no RTTI and no exceptions, linked to Release LLVM/SVF archives. The installed driver uses a prefix-relative ELF RUNPATH for jsoncpp and for Z3 when the driver has a dynamic Z3 dependency. Verification checks the bundled Z3 resolution only when ELF declares that dependency. The pinned Z3 build input still applies. CREMA discovers the matching Rust sysroot at runtime, checks the Clang digest, and launches the bundled driver and extractor by prefix-relative paths. It uses a private directory for each invocation's FFI summaries, Cargo target, SVF sidecars, DOT output and native archive. Caller-specified output paths still resolve from the caller's working directory. Use disposable input copies for cases whose Cargo build scripts or lockfile resolution write source-side files. The legacy no-`--analysis-mode` path still expects a prebuilt subject under that subject's `target/debug`.

## 1. Prepare dependencies

The commands below are for a fresh workspace. Use an Ubuntu x86-64 environment or matching package snapshot that supplies the pinned GCC, Clang and native headers, plus CMake 3.31.4. Acquire and verify upstream source snapshots before building. Put the revision-pinned Git checkouts or authenticated release snapshots under `$CQPL_DEPS_DIR/src/{llvm-project,z3,jsoncpp,SVF}`. Use Z3 tag `z3-4.8.8`, jsoncpp tag `1.9.5`, and a Git checkout for SVF. Supply 4.8.12 development headers independently, for example Jammy-compatible `libz3-dev` headers from a verified package with that version. Retain source archive digests, package versions and acquisition receipts. The build procedure does not fetch or install OS packages.

```sh
REPO=$(pwd -P)                       # run this assignment at the repository root
export CQPL_DEPS_DIR="$REPO/.ae2/deps"
export CQPL_BUILD_DIR="$REPO/.ae2/build"
export CQPL_PREFIX="$REPO/.ae2/install"
export CQPL_SCRATCH_DIR="$REPO/.ae2/scratch"
export CQPL_JOBS=2
export CQPL_CC=gcc-11 CQPL_CXX=g++-11
export CREMA_CLANG="$(command -v clang-14)"
export Z3_INCLUDE_DIR=/usr/include     # only if this contains the pinned 4.8.12 headers

source "$REPO/scripts/toolchain.env"
rustup toolchain install "$RUST_TOOLCHAIN" --profile minimal \
  --component rustc-dev,rust-src,llvm-tools-preview
rustup run "$RUST_TOOLCHAIN" cargo fetch --locked --manifest-path "$REPO/crema/Cargo.toml"
rustup run "$RUST_TOOLCHAIN" cargo fetch --locked --manifest-path "$REPO/cqpl/cqpl_checker/Cargo.toml"
# Prepare dependencies for the bounded FFI smoke in the same Cargo cache.
rustup run "$RUST_TOOLCHAIN" cargo fetch --locked \
  --manifest-path "$REPO/tests_and_target_repos/a-code_c_to_rust_alloc/c_malloc_c_free_clean/Cargo.toml"

D=$CQPL_DEPS_DIR
test "$(git -C "$D/src/llvm-project" rev-parse HEAD)" = ae42196bc493ffe877a7e3dff8be32035dea4d07
test "$(git -C "$D/src/SVF" rev-parse HEAD)" = "$SVF_REVISION"
export CC="$CQPL_CC" CXX="$CQPL_CXX"

cmake -S "$D/src/z3" -B "$D/build-z3" \
  -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX="$D/z3" \
  -DCMAKE_INSTALL_LIBDIR=lib -DZ3_BUILD_LIBZ3_SHARED=ON
cmake --build "$D/build-z3" --parallel "$CQPL_JOBS"
cmake --install "$D/build-z3"

cmake -S "$D/src/jsoncpp" -B "$D/build-jsoncpp" \
  -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX="$D/jsoncpp" \
  -DCMAKE_INSTALL_LIBDIR=lib -DBUILD_SHARED_LIBS=ON \
  -DJSONCPP_WITH_TESTS=OFF -DJSONCPP_WITH_POST_BUILD_UNITTEST=OFF
cmake --build "$D/build-jsoncpp" --parallel "$CQPL_JOBS"
cmake --install "$D/build-jsoncpp"

cmake -S "$D/src/llvm-project/llvm" -B "$D/build-llvm" \
  -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX="$D/llvm" \
  -DLLVM_ENABLE_PROJECTS=clang -DLLVM_TARGETS_TO_BUILD=X86 \
  -DLLVM_ENABLE_RTTI=OFF -DLLVM_ENABLE_EH=OFF -DLLVM_ENABLE_ASSERTIONS=OFF \
  -DBUILD_SHARED_LIBS=OFF -DLLVM_BUILD_LLVM_DYLIB=OFF -DLLVM_LINK_LLVM_DYLIB=OFF \
  -DLLVM_INCLUDE_TESTS=OFF -DCLANG_INCLUDE_TESTS=OFF
cmake --build "$D/build-llvm" --parallel "$CQPL_JOBS"
cmake --install "$D/build-llvm"

cmake -S "$D/src/SVF" -B "$D/build-svf" \
  -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX="$D/svf" \
  -DCMAKE_INSTALL_LIBDIR=lib -DSVF_ENABLE_ASSERTIONS=ON -DBUILD_SHARED_LIBS=OFF \
  -DLLVM_DIR="$D/llvm/lib/cmake/llvm" -DLLVM_CLANG="$D/llvm/bin/clang" \
  -DZ3_LIBRARIES="$D/z3/lib/libz3.so" -DZ3_INCLUDES="$D/z3/include"
cmake --build "$D/build-svf" --parallel "$CQPL_JOBS"
cmake --install "$D/build-svf"
export LLVM16_AS="$D/llvm/bin/llvm-as"
```

The native build commands are a reconstruction recipe. X86-only LLVM and omitted upstream test targets bound storage use. The reference package's complete LLVM target list and vendor build flags are unresolved. An existing independently prepared native dependency tree can be used by setting the paths below and retaining the same input pins. The recipe's `src/llvm-project` check expects a Git checkout. For the other projects keep the authenticated source receipts alongside the build.

For the exact reference external API, privately extract one member from the [checksum-indexed local archive](../reference-results/SOURCES.json).

```sh
SVF_EVIDENCE="$REPO/reference-results/local-archives/svf-operational-equivalence.tar.gz"
extapi_dir=$(mktemp -d "$CQPL_DEPS_DIR/extapi.XXXXXXXX")
tar -xOf "$SVF_EVIDENCE" rebuild/prerequisites/extapi.bc > "$extapi_dir/extapi.bc"
export CQPL_EXTAPI="$extapi_dir/extapi.bc"
```

To test the freshly built candidate instead, inspect the generated IR and verify its origin, then select and record its digest explicitly:

```sh
export CQPL_EXTAPI="$CQPL_DEPS_DIR/svf/lib/extapi.bc"
extapi_receipt=$(sha256sum -- "$CQPL_EXTAPI")
export CQPL_EXTAPI_SHA256=${extapi_receipt%% *}
```

An override selects a candidate for validation. A checksum match alone does not establish its operational equivalence.

## 2. Build and verify the tools

```sh
bash "$REPO/scripts/bootstrap.sh" --stage preflight
bash "$REPO/scripts/bootstrap.sh"
bash "$REPO/scripts/verify.sh"
```

The default build executes the `rust`, `svf` and `install` stages. Run them individually via `--stage rust`, `--stage svf` and `--stage install` to isolate a failure. Optional dependency overrides are `LLVM_DIR`, `SVF_DIR` and `jsoncpp_DIR` for CMake package directories, `Z3_LIBRARY` and `Z3_INCLUDE_DIR` for exact native inputs and `CQPL_SVF_SOURCE` for the pinned source checkout. Supply absolute paths to `CREMA_CLANG` and `LLVM16_AS`. The installer refuses an existing prefix and publishes only after checking a staged prefix. Set `CQPL_PREFIX` or pass an explicit prefix to `verify.sh` when working outside the default. Set `CREMA_SCRATCH_DIR` or `CQPL_SCRATCH_DIR` at runtime to redirect per-invocation files to a writable location outside subject trees.

Expected markers are `[install] PASS` and `PASS installation checksums, pinned Rust/Clang, extapi.bc and ELF dependencies`. Build logs and the configuration receipt are in `$CQPL_BUILD_DIR`. Installed receipts are under `share/cqpl/`. If a stage fails, inspect its log and fix the prerequisite. Repeat a failed stage with the same inputs. For changed inputs use a new build directory, and for a reinstall choose a fresh prefix. Failed installation staging remains available for diagnosis. Leave historical tools and binaries in place.

### Storage

The preserved audit measured a 6.2 GiB historical LLVM tree, a 5.2 GiB CREMA target tree, and a roughly 24 MiB SVF driver. These are historical directory or file sizes. No new peak was measured. Budget **at least 30–40 GiB free** for dependency sources, separate native build and install trees with two jobs, and **8–12 GiB** for the analyzer builds and local tool smoke. Allow **0.5–1 GiB** for the new application prefix, plus the external Rust installation and Cargo caches. Bootstrap checks a minimum of 8 GiB on the build filesystem and reserves capacity checks of 2 GiB for scratch and 1 GiB for the prefix. Bootstrap adds the allowances on shared filesystems. Budget additional capacity for dependency builds and caches.

## 3. Researcher validation gates

The bounded smoke requires the verified prefix, its pinned Rust and Clang tools, Python 3, GNU `timeout`, `tar`, the standard Linux checksum and shell utilities, a writable scratch root outside the fixture source directories, and the offline Cargo cache for both copied fixtures. In particular, export `LLVM16_AS` as an absolute executable path to **LLVM 16.0.4** `llvm-as`. The assembler is supplied by the native LLVM installation and is separate from Rust's internal LLVM and Clang 14. The dependency preparation section exports it for the layout shown there.

```sh
export LLVM16_AS="$CQPL_DEPS_DIR/llvm/bin/llvm-as"
bash "$REPO/scripts/smoke.sh" "$CQPL_PREFIX"
```

Smoke follows the RQ1 entry protocol. CREMA receives an override only for subjects listed in the existing override map. Both smoke subjects currently use its default application root. CQPL uses the entry in the exported model. An omitted `supporting_findings` array counts as zero in a valid explanation. A malformed array fails validation. An installed CREMA invocation requires its private FFI metadata file even for Rust-only inputs, which produce a valid empty declaration list.

On failure, the smoke prints the fixture, stage, exit status and evidence directory. Inspect `crema.log` for export or private FFI evidence failures, `query.stderr` for checker failures, and the top-level `smoke.log` for other stages. GNU `timeout` status 124 identifies a timeout. Keep the printed EFX1 evidence path for individual SVF producer fixture logs. After a source correction, build into a new prefix and use fresh scratch. Installation verification alone checks the installed files and dependencies.

1. On a clean Linux x86-64 account with no historical tools on PATH and no author checkout, build into an empty prefix. Keep `configuration.txt`, checksums and stage logs. Confirm `verify.sh` uses the pinned sysroot and loads Z3 and jsoncpp from the prefix.
2. Copy the verified prefix to a new path and make the original unavailable for the relocation test. From an unrelated directory, repeat verification and the bounded smoke. Keep separate scratch and output directories for both runs.

   ```sh
   RELOCATED="$CQPL_PREFIX-relocated"
   test ! -e "$RELOCATED" && cp -a -- "$CQPL_PREFIX" "$RELOCATED"
   unrelated=$(mktemp -d "$CQPL_SCRATCH_DIR/relocation.XXXXXXXX")
   (cd "$unrelated" && bash "$REPO/scripts/verify.sh" "$CQPL_PREFIX")
   (cd "$unrelated" && bash "$REPO/scripts/smoke.sh" "$CQPL_PREFIX")
   (
     set -e
     held="$CQPL_PREFIX-held-for-relocation"
     test ! -e "$held" && test ! -L "$held"
     mv -T -- "$CQPL_PREFIX" "$held"
     trap 'mv -T -- "$held" "$CQPL_PREFIX"' EXIT
     test ! -e "$CQPL_PREFIX"
     cd "$unrelated"
     bash "$REPO/scripts/verify.sh" "$RELOCATED"
     CQPL_SCRATCH_DIR="$unrelated/scratch" bash "$REPO/scripts/smoke.sh" "$RELOCATED"
   )
   ```

   Smoke checks the frozen ML result, assessment and finding count for one Rust-only and one FFI fixture. It checks SVF sidecars, private output paths, and the existing EFX1 fixtures for memory effects, solved points-to and positional formal mapping. Run it twice with separate scratch roots and a read-only source checkout. Expect `EFX1_PRODUCER_FIXTURES: PASS` and `PASS bounded smoke`. On mismatch, retain the evidence and compare stages before running anything larger.
3. Compare the new driver against the [recorded operational equivalence evidence](../reference-results/toolchain/svf-equivalence/OPERATIONAL_EQUIVALENCE.json) using the authorized sealed archive. Each of the 12 IR fixtures runs in its own directory. The script gates on all 37 consumed outputs and records diagnostic differences separately. Different ELF digests alone do not invalidate equivalence. Investigate any consumed-output discrepancy before accepting the driver or candidate external API.

   ```sh
   svf_receipt=$(mktemp -d "$CQPL_SCRATCH_DIR/svf-equivalence.XXXXXXXX")
   python3 "$REPO/scripts/verify-svf-equivalence.py" --prefix "$RELOCATED" \
     --out "$svf_receipt/check"
   ```

   Supply `--archive /path/to/authorized/svf-operational-equivalence.tar.gz` if the archive was acquired separately. Expect `PASS SVF operational outputs 37/37 across 12 fixtures`. Keep the archived fixtures private unless cleared.
4. Before final campaigns run the existing CREMA and CQPL tests, including CREMA's MIR dereference-write export tests, with the pinned sysroot and isolated build caches. Check unchanged queries, profiles and oracle with `sha256sum -c reference-results/INPUTS_SHA256SUMS` and check the benchmark trees against the frozen Git commit. For example, from the repository root:

   ```sh
   source scripts/toolchain.env
   sysroot=$(rustup run "$RUST_TOOLCHAIN" rustc --print sysroot)
   export LD_LIBRARY_PATH="$sysroot/lib"
   rustup run "$RUST_TOOLCHAIN" cargo test --locked --offline \
     --manifest-path crema/Cargo.toml --target-dir "$CQPL_BUILD_DIR/test-crema"
   rustup run "$RUST_TOOLCHAIN" cargo test --locked --offline \
     --manifest-path cqpl/cqpl_checker/Cargo.toml --target-dir "$CQPL_BUILD_DIR/test-cqpl"
   sha256sum --quiet -c reference-results/INPUTS_SHA256SUMS
   git diff --exit-code efae4b9 -- tests_and_target_repos test_and_target_repos_experimental \
     cqpl/queries cqpl/queries_v2 cqpl/queries_v3 cqpl/queries_experimental cqpl/analysis_profiles
   ```

5. Keep the tracked historical driver until clean-host, relocation and operational gates pass. Public acquisition of all native inputs and rights for distributing a bundled payload remain separate release checks.
