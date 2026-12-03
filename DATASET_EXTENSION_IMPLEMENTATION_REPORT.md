# CQPL dataset extension implementation report

## A. Starting branch and commit

The publication worktree was clean at `artifact/cqpl-publication`,
`bd7cadfe064b2c7e4f7e2adce8d27d194f1ac573`. The new development branch is
`artifact/cqpl-dataset-extension` at that same commit, with the implementation
in the working tree for review.

## B. Verified archives

| Input | SHA-256 | Verified local copy |
|---|---|---|
| `CQPL_ORACLE_EXTENSION_PRELIMINARY.zip` | `cb1912a4e211a9e908b5bb8c912a24eb855195889fdc2f33bbdbf0f5a8c547ed` | `~/Scaricati` |
| `rusty-master.zip` | `4a897837d6e0ec61704c715af95568ef4d8f9ef56a25132cebcbe0ed2fa2283b` | `/mnt/wsx-storage/af/CQPL8_RQ3_RUSTY/artifact` |
| `rust-ffi-checker-master.zip` | `a3977c28a1df1112b51b1bc6db64f66ec5ab3650986179c506684e0b61e96c88` | `~/.local/share/Trash/files` |
| `demo.zip` | `78931e318c6fd14c300a31471b910f9a313230f69bcbd120dc4bf26bd4a7f025` | `~/Scaricati`; audit only |

The preliminary bundle's complete member list and all entries in its internal
`SHA256SUMS` matched. The two requested upstream ZIPs were absent from
`~/Scaricati`. Exact matching local copies were available at the paths above.
The source checks matched all **31** case records and **135** per-case member
records, including the shared MiriLLI files listed separately for each variant.
Each candidate directory was checked for an exact member set and its sorted
aggregate source digest. The upstream ZIP identity is enforced by whole-file
SHA-256 before extraction and source hashes are enforced separately.

## C. Inventory and source provenance

The [candidate manifest](evaluation/datasets/extension-v1/CANDIDATE_MANIFEST.tsv)
and [member hashes](evaluation/datasets/extension-v1/SOURCE_FILES_SHA256.tsv)
retain upstream paths, exact target IDs, families, Table II provenance and
exclusion reasons. The active candidate inventory contains nine RUSTY and
eleven FFIChecker rows. The supplied case-level multiplicities are preserved.

| Other inventory entries | Disposition |
|---|---|
| RUSTY `np-01` | NPD is outside scope. |
| RUSTY `df-04`, `uaf-02` | Historical C-root coverage was not established. The prior evidence and ambiguous Table II row references remain in the manifest and historical records. |
| FFIChecker `c-in-rust-uaf` | Duplicate of `c-in-rust-doublefree`. Both source references are retained. The source and build files matched byte for byte, and Cargo manifests and locks matched after normalizing the package name. |
| FFIChecker `mix-box-free`, `rust-uaf-df` | Suspended. The unresolved fields remain blank and the latter's provisional DF_FULL observation cannot populate DF_NORMAL. |
| FFIChecker `rust-in-c-uaf` | Separate C-root investigation. Its provisional ML/DF/UAF/AM counts of 0/1/0/1 are retained as provenance. |
| MiriLLI Figure 3/4 bug and fix variants | Four out-of-scope entries. Variant selectors and member hashes retained. |

All source packages are materialized from verified archives in disposable
work directories. No new application source is stored in the repository.

## D. Source and build packaging

[Packaging provenance](evaluation/datasets/extension-v1/PACKAGING_PROVENANCE.json)
lists each source/package SHA-256 and a patch for each variant. Staging checks
its result against that inventory.

- **RUSTY native.** The nine original `rs.rs` and `c.c` pairs move unchanged
  under `src/`. The existing per-case Cargo manifest, lock and C build script
  are reused and checked against the historical paired-input receipt. CREMA
  uses the existing library mode with the original Rust `main` as its explicit
  API root.
- **RUSTY cases on RUSTY and FFIChecker.** Use the previously audited RUSTY
  baseline package with its exact `cc=1.0.72` lock and unchanged program
  sources. Using this package for FFIChecker is a prospective compatibility
  choice for the older image. Its operation remains to be validated there.
- **RUSTY cases on Pincer and MiriLLI.** Use the native package and lock with
  the manifest's `[lib]` changed to `[[bin]]`, pointing at the same original
  Rust `main` source. This gives tools expecting executable targets the
  original entry function without a wrapper, new Rust body, or dependency
  update. Verify build, root and FFI behavior in the compatibility pass.
- **FFIChecker cases on all tools.** Copy the original project, Cargo.lock,
  Cargo.toml and build.rs byte for byte. Historical target-specific edits are
  applied only to their historical targets. The first compatibility pass can
  therefore expose old Cargo lock formats, unavailable dependency versions,
  frontend/bitcode limitations and linking failures directly. No lock is
  regenerated for these prepared candidate inputs.

The packaging records describe build inputs and make no claim of equivalent
analyzer behavior. Additional changes whose semantic neutrality is uncertain
require researcher approval before use.

## E. Versioned oracle and dataset

`publication-175` remains the default. The SHA-256 of
`evaluation/oracles/RQ1_ORACLE_175.csv` is
`6a191f753d74fa49ed48418e5af81f70bfaf89408782473f1a25f7147af2854a`.

`extension-v1` uses protocol `extension-pair-observed-v1`. Its candidate CSV
has the original file as an exact byte prefix and appends the 20 approved
rows. Approval and technical eligibility are separate records. The candidate
manifest, approved counts, target list and packaging inputs have a checksum
manifest. Technical status is initially `UNVALIDATED`.

| Candidate total | Value |
|---|---:|
| Unique targets | 195 |
| Primary observations | 780 |
| Positive / negative | 175 / 605 |
| Positive ML / DF / UAF / AM | 41 / 42 / 54 / 38 |
| Pure Rust / General FFI / C-to-Rust allocation / External calls | 61 / 30 / 19 / 85 |

A count above zero supplies one positive observation. DF_NORMAL remains
primary and DF_FULL remains diagnostic. Analyzer results do not set the
oracle, the approved family, or source membership.

## F. Historical versus extended evaluation

Historical selection, reference comparison, masks, timing boundaries and
external RUSTY report are retained. RQ3 uses its existing sources, settings
and reporting. Reports for the extension use repetition-one scientific
records and the existing timing procedures. RQ1 uses evaluable cells for
classification totals and supplies expected and evaluable counts. RQ2 uses
paired cells for totals, with expected and paired counts by source dataset,
family and property. Both retain the paper table types and micro aggregation.
Precision with no predicted positives remains undefined. Extended RQ2 has
no separate external RUSTY comparison.

Preparation receipts, workspace reuse and sealed reports check the dataset
identity. A compatibility preparation receipt cannot become a measurement
preparation receipt. A sealed extended measurement with a recorded
infrastructure interruption can be rendered from its available sealed
records and retains the source-run status. Compatibility evidence is a
separate run type and cannot act as report-only measurement input.

## G. Cohorts and eligibility proposal

| Tool | Prospective projects | Comparison properties | Source routing for additions |
|---|---:|---|---|
| FFIChecker | 134 | ML, DF, UAF/AM | Append eligible approved records to the isolated adapter's selected rows and mount verified packaged subjects. |
| RUSTY | 134 | ML, DF, UAF, AM | Use the explicit selected target list and mount new staged subjects instead of requiring a historical case directory. |
| Pincer | 195 | DF, UAF | Stage the candidate under the standard per-case relative path and initialize an empty result record. Use pinned metadata/completion checks. |
| MiriLLI | 195 | ML, DF, UAF, AM | Copy new verified packages into disposable cases. Old targets continue through the pinned Git extraction and existing adaptation plans. |

The old paired mask is still used for historical replay. The proposed extended
policy is `prospective-observed-v1`. Keep the structural FFI restriction for
FFIChecker/RUSTY and each tool's existing mapped property scope. Reapply the
existing runtime, diagnostic and review requirements to each attempt.
Historical execution outcomes do not serve as a prospective ban. The saved
historical masks include **28 RUSTY cells with analysis failure** and
**52 MiriLLI cells with unsupported review**. Report those statuses if they
recur. A tool with usable negative detection on a known positive receives FN.
A failed or unsupported attempt leaves the prediction unavailable. Each
unpaired record retains tool status, CQPL query statuses and missing-side
reasons. FFIChecker's UAF/AM truth and predictions continue to use logical
disjunction, with both CQPL component predictions required to be available.

## H. Compatibility validation procedure

Prepare online once, then use the sealed receipt for offline compatibility.
The procedure selects only the 20 additions and four baseline tools. It
preserves the original 175 as reference input and does not run them. RQ3 is
outside the compatibility scope.

- Preflight checks input archives and files, the installed producer/checker
  receipt and each pinned image/cache. Preparation captures locked native
  Cargo fetch receipts even when individual dependencies are unavailable.
- The offline phase logs locked Cargo fetch and standalone build status. A
  fresh copy supplies the producer and five unchanged queries. Records
  include subprocess arguments, exit codes, stdout and stderr, model and
  sidecar hashes, Cargo target, Rust/Cargo versions from the plan, entry and
  relevant reachable C coverage. Missing represented C coverage is a review
  status. Absence of a supplied C body is recorded separately.
- Each baseline gets its source variant, frozen normalization and existing
  offline cache. Baseline preparation/execution status, stage, exit code,
  exact invocation and original diagnostics are retained. Image config IDs
  in preflight identify the toolchain for each pinned baseline.
- See `raw/compatibility.json` and `raw/compatibility/` in the printed run.
  No scientific tables or admission decisions are issued by this mode.
  A completed run can contain individual technical failures.

## I. Original C-root FFIChecker case

Static evidence establishes a limitation at the original entry point. The
verified directory has only `Makefile`, `src/main.c` and
`src/rust_function.rs`. The Makefile builds the C object and Rust static
archive, then links the C program with `-pthread -ldl`. No Cargo.toml exists.
The producer's `discover_analysis_plan` checks for a Cargo manifest before
metadata or model construction. Library roots in that plan specify Rust
def-paths. The production loop builds and extracts the selected Rust target
before resolving the exported entry. An API root pointing at the Rust
callee would start after the original C `main` and cannot represent that
original execution under the current interface.

Reproduce this evidence with the compatibility command below. It runs the
original Makefile on a disposable copy for a compile/link check, then probes
the pinned producer against a second unchanged copy using the existing
application profile. It records `c-root-original-build.*` and
`c-root-producer-probe.*` under `raw/compatibility/c-root/`. The expected
producer diagnostic is `is not a Cargo manifest root`. Another failure or
unexpected success is retained for review. The case is absent from every
extension execution and freeze plan. No synthetic Rust entry is generated.

## J. Licensing and redistribution

The FFIChecker root `LICENSE` is MIT, copyright 2022 Li Zhuohua. Preserve
its notice for any future distribution. No RUSTY root license was found.
Licenses in bundled SVF do not establish redistribution permission for the
RUSTY tests. Use the checksum-pinned authorized ZIP for these sources.
Source-bearing or diagnostic outputs of compatibility runs should be
reviewed before redistribution. This branch carries metadata and build
provenance rather than the upstream program bytes.

## K. Tests and verification

`python3 -B -m unittest discover -s evaluation -q`: **43 tests passed**.
The new tests cover candidate/approval totals, byte-exact historical oracle
preservation, structural cohorts, prospective pairing, diagnostic DF
exclusion, missing cells versus negative results, merged UAF/AM, undefined
precision, candidate and freeze gates, incompatible receipts, generated
adapter syntax and synthetic reports. Existing tests cover historical reports
and RQ3 behavior. A separate static check verified all four source archives
and staged and checked the 20 source packages. `git diff --check` passed.

The historical combined frozen report-only path was also checked in a new
temporary workspace. No native build, analyzer, Docker container or
experimental campaign was run during implementation. Synthetic results are
test fixtures.

## L. Modified files

| Path | Change |
|---|---|
| `artifact.py` | Dataset selector, freeze and compatibility gates, prospective execution plans, sealed identity checks and run provenance. |
| `evaluation/dataset_extension.py` | Manifest/approval validation, source and packaging checks, prospective scopes and researcher freeze receipt validation. |
| `evaluation/extension_compatibility.py` | Separate bounded validation runner and original C-root probe. |
| `evaluation/cqpl_run.py` | Route staged candidates to the existing native execution path, select existing library mode for RUSTY input packages. |
| `evaluation/baselines_run.py` | New-target sourcing for all four isolated baseline adapters and identity-independent prospective pairing. |
| `evaluation/prepare_inputs.py` | Dataset-aware source/lock preparation and structured dependency failures. |
| `evaluation/workspace.py` | Dataset identity and compatibility scope on registered receipts. |
| `evaluation/reporting.py`, `evaluation/table-schema.json` | Extended metrics and detailed source/family/property coverage tables. |
| `evaluation/test_dataset_extension.py` | Eight extension regression tests. |
| `evaluation/README.md`, `DATASET_EXTENSION_IMPLEMENTATION_REPORT.md` | Entry points, validation commands, provenance and review status. |

New files under `evaluation/datasets/extension-v1/`:

- `APPROVED_ANNOTATIONS.csv`
- `AUDIT_SUMMARY.json`
- `CANDIDATE_MANIFEST.tsv`
- `ORACLE_195_CANDIDATE.csv`
- `ORACLE_195_PREVIEW_NOT_FROZEN.csv`
- `ORACLE_EXTENSION_DRAFT.csv`
- `PACKAGING_PROVENANCE.json`
- `PRELIMINARY_README.md`
- `PRELIMINARY_SHA256SUMS`
- `SHA256SUMS`
- `SOURCE_FILES_SHA256.tsv`
- `TARGETS.txt`
- `TECHNICAL_ELIGIBILITY.json`
- `dataset.json`

## M. Commands for researcher validation

Run on the configured evaluator host, in Bash, from the checkout. The paths
point at the exact ZIPs and verified workstation installation/cache locations
available when audited. If the FFIChecker ZIP is moved out of Trash, point the
variable at the identical file. Run as the normal Docker-enabled user.

```bash
cd /mnt/wsx-storage/af/a-phd-cqpl8-rq1-integration
export PATH="/mnt/dara/dara-dev/toolchains/cargo/bin:$PATH"
export RUSTUP_HOME=/mnt/dara/dara-dev/toolchains/rustup
export CREMA_CLANG=/usr/lib/llvm-14/bin/clang
work="$HOME/cqpl-dataset-extension-validation"
prefix=/mnt/dara/cqpl-ae2-corrective.ZP4LQlKw/install
rusty_zip=/mnt/wsx-storage/af/CQPL8_RQ3_RUSTY/artifact/rusty-master.zip
ffi_zip="$HOME/.local/share/Trash/files/rust-ffi-checker-master.zip"
rusty_cache=/mnt/dara/cqpl-publication-evaluation/scratch/20261129T154156646713Z-rq2-d_hcnkza-inputs-_xmrdt24/registry.tar
mirilli_cache=/mnt/dara/cqpl-publication-evaluation/scratch/20261129T172310498207Z-rq2-yyrcr2mh-inputs-5twdx1ug/mirilli/portable-cache
prep_log="$(mktemp)"
set -o pipefail
python3 -B artifact.py --rq all --dataset extension-v1 --compatibility --prepare \
  --work-root "$work" --prefix "$prefix" \
  --rusty-upstream "$rusty_zip" --ffichecker-upstream "$ffi_zip" \
  --rusty-cache "$rusty_cache" --mirilli-cache "$mirilli_cache" | tee "$prep_log"
prep="$(sed -n 's/^Run directory: //p' "$prep_log")/prepared.json"
```

Only after preparation completes successfully:

```bash
python3 -B artifact.py --rq all --dataset extension-v1 --compatibility \
  --work-root "$work" --prefix "$prefix" --prepared "$prep"
```

For a prerequisites-only check, add `--preflight` to the second command.
That preflight verifies prerequisites and source archives. Per-project
offline dependency and execution checks are in the compatibility run itself.
The preparation command can use Docker during acquisition. Execution uses
existing local images and caches without network access in the baseline
containers.

## N. Before freezing

Run and review the compatibility evidence, especially older-image dependency
availability and lock support, FFI bitcode availability, and indirect FFI
coverage. Preparation uses the pinned baseline caches. If a newcomer needs a
crate missing from those caches, review its failure and authorize a reproducible
locked cache extension or a documented technical disposition. Existing package
versions, locks and analyzer settings are untouched.

After evidence review, the researcher can create a separate JSON membership
receipt containing `dataset`, `protocol`, `candidate_sha256` (the SHA-256 of
the dataset's `SHA256SUMS`), `approved_by`, `eligibility_policy` set to
`prospective-observed-v1`, `compatibility_run` with its absolute path,
`compatibility_manifest_sha256`, and `decisions` keyed by all 20 approved
target IDs. Each decision supplies `status` of `ADMITTED` or
`TECHNICALLY_EXCLUDED` and a technical `reason`. The gate requires a sealed
compatibility run covering every approved case on all four baseline tools.
Admission requires a compatible native result. Excluding a native-compatible
case requires explicit additional technical evidence. Baseline failures
remain coverage failures for admitted cases rather than automatically
removing them. A separate cache/policy change, if necessary, needs its own
evidence and approval. The researcher must authorize final membership before
using this receipt for preparation or execution. The code creates no freeze
receipt for real data.

RUSTY cases informed earlier development. The extension supports comparison
on a shared reviewed oracle and should not be described as held-out
validation.

## O. Final Git status and diff summary

The current branch is `artifact/cqpl-dataset-extension` at the unchanged
publication base commit. The diff consists of the eight tracked files in
§L and the new evaluator modules, regression tests, report and dataset
metadata in that section. The 175-row oracle, original benchmark sources,
analyzer code, queries, normalization, RQ3 inputs and historical results
remain byte-identical to the publication base. No commit or push was made.
