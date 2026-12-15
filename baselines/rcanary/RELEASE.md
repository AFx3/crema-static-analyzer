# Paper image release preparation

## rCanary

The recorded Linux amd64 image is `cqpl-rcanary:smt-ab40b813`, config ID
`sha256:3f243282f24e97803d85c459accd28b76de20c69be418a790b10ed9ed828edfd`.
The historical checkout is clean at
`ab40b8133303068654284623f0b6693ab82760fb` (tree
`626282fc2deb8208877cc538392a37c66a7f1254`). The OCI revision and source labels
identify that checkout. The byte-identical [Dockerfile](Dockerfile) uses
`ubuntu@sha256:b000e69a50ff940390233025e7a337fb8469b509e2334fa4d018ac30f3e18cdb`,
rustup-init 1.27.1, Rust nightly-2024-10-12 with rustc-dev, rust-src and
llvm-tools-preview, and Ubuntu Z3 4.8.12 (package `z3=4.8.12-1`).
It installs RAP with the upstream lockfile and preserves the toolchain,
package, solver, lockfile, binary hash and linkage receipts in
`/opt/provenance`. Those receipts, the source input archive and its checksums
are in the external provenance bundle. There is no RAP source patch in the
recorded build. The runner-binding patch applies to the host-side experiment.
The recipe uses live APT repositories and registry inputs. Rebuilding with it
requires verifying the historical package and binary receipts, and equality of
the resulting OCI image must be checked independently.

The researcher confirmed redistribution authorization for the published image.
The measured local image was tagged and pushed without rebuilding as
`andreafranceschi/rcanary:smt-ab40b813`. Use the
[immutable registry reference](DOCKERHUB_IMAGE.txt) for reproduction.
The [registry manifest](DOCKERHUB_MANIFEST.json) names the
[measured config digest](DOCKER_IMAGE_ID.txt). Anonymous Docker Hub access
verified the tag, manifest bytes, config bytes, Linux amd64 platform, and
root filesystem diff IDs. The check retrieved two small manifests and one
config blob. [Publication provenance](PUBLICATION.json) records the method and
original receipt checksums separately from the sealed experiment.

Inspect the published manifest without pulling layers:

```bash
rc_image=$(cat baselines/rcanary/DOCKERHUB_IMAGE.txt)
rc_config=$(cat baselines/rcanary/DOCKER_IMAGE_ID.txt)
docker buildx imagetools inspect "$rc_image"
docker buildx imagetools inspect --raw "$rc_image" | python3 -c \
  'import json,sys; assert json.load(sys.stdin)["config"]["digest"] == sys.argv[1]' "$rc_config"
```

On a host that will run the comparison, acquire the image explicitly with
`docker pull --platform linux/amd64 "$rc_image"`. The launcher inspects
the local reference and uses the verified config ID for execution. The
historical tag `cqpl-rcanary:smt-ab40b813` remains usable with `--image`
and undergoes the same config and platform checks.

## CREMA/CQPL

The checkout provides native packaging through `scripts/bootstrap.sh`,
`scripts/verify.sh`, the launchers and [the build guide](../../scripts/BUILD.md).
It contains no tracked CREMA OCI recipe. The prospective image is
`andreafranceschi/crema-tool:paper-0edaf89`. Its binaries should come from the
checksum-verified `qualified-install.tar.gz` composite. It carries the measured
CREMA binary, reused checker and SVF driver, `ffi_extraction`, launchers,
local Z3/JSONCpp, pinned `extapi.bc`, the captured `extapi.pre.bc` and the
installation receipts. The composite kept the historical configuration header
with appended candidate provenance. The source manifest and candidate patch
identify the measured CREMA checkpoint. SVF uses statically linked LLVM/SVF;
Rust binaries require the pinned sysroot and rustc driver. Use Ubuntu 22.04
amd64 with the exact Clang 14 bytes and GCC/G++ 11.4.0, GNU binutils,
matching runtime libraries, and Rust nightly-2024-11-21 at rustc commit
`3fee0f12e4f595948f8f54f57c8b7a7a58127124`. Preserve the prescribed
`/usr/bin/clang-14` location for the frozen build scripts. Use the receipts and
`scripts/verify.sh` to qualify the runtime base and the packaged prefix.
The base image digest and package snapshot need independent qualification.
Building the analyzer from source is a distinct reconstruction and would need
binary equivalence checks.

SVF writes the intermediate `extapi.pre.bc` beside `extapi.bc`. The failed
rusant receipt reports an LLVM output-stream error. The successful recovery
used a private writable installation and produced `extapi.pre.bc`. Allocate a
private prefix copy per invocation group and a writable scratch directory,
verify the prefix before execution, and keep the portable image and checkout
read-only during analysis. Retain the intermediate and before/after hashes
when qualifying the image. Keep the existing sandbox flags.

Once a pinned runtime base and rights clearance are available, stage the
qualified prefix and verification script into a new build context. These
commands package the binary payload and verify it at build and container
startup. The runtime base must already contain the specified compiler/sysroot
and system libraries. The commands must be run later by the researcher.

```bash
set -euo pipefail
ctx=$(mktemp -d)
tar -xzf "$bundle/qualified-install.tar.gz" -C "$ctx"
cp scripts/verify.sh "$ctx/verify.sh"
cp scripts/crema-runtime.Dockerfile "$ctx/Dockerfile"
: "${CREMA_RUNTIME_BASE:?set to qualified linux/amd64 base reference pinned by digest}"
local_crema=crema-paper:0edaf89
public_crema=andreafranceschi/crema-tool:paper-0edaf89
docker build --platform linux/amd64 --network=none --build-arg "RUNTIME_BASE=$CREMA_RUNTIME_BASE" \
  --tag "$local_crema" "$ctx"
docker run --rm --platform linux/amd64 --network=none --read-only "$local_crema"
expected_crema=$(docker image inspect --format '{{.Id}}' "$local_crema")
# After native smoke and writable-prefix rusant qualification
docker tag "$local_crema" "$public_crema"
docker push "$public_crema"
docker buildx imagetools inspect "$public_crema"
docker buildx imagetools inspect --raw "$public_crema" | python3 -c \
  'import json,sys; assert json.load(sys.stdin)["config"]["digest"] == sys.argv[1]' "$expected_crema"
```

For the native smoke after staging the runtime environment, use
`bash scripts/verify.sh /path/to/install` and
`CQPL_PREFIX=/path/to/install bash scripts/smoke.sh`. Qualify the recovered
rusant case using the existing RQ3 preparation and a private writable prefix.
See [the evaluation instructions](../../evaluation/README.md) for the RQ3
archive and project switches. Record the measured scientific commit separately
from the packaging commit and the registry digest.
