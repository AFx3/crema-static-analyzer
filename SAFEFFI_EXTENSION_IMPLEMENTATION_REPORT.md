# SafeFFI and extension-v2 implementation report

## A. Starting state

Work began on `artifact/cqpl-dataset-extension` at
`bd7cadfe064b2c7e4f7e2adce8d27d194f1ac573`, with the uncommitted extension-v1
implementation already present. The branch and base revision are the same.
The earlier implementation report, v1 data, and existing run directories
were retained.

## B. Verified input provenance

| Input | SHA-256 |
|---|---|
| Original `2026-03-10_usenix_artefact_eval.zip` | `8c229e8d600d0ef81c9bba4c18f150b66808792f2fc931a62a540ca96eabbda5` |
| Original `CQPL_SAFEFFI_EXTENSION_REVIEW.zip` | `6131cbe1a99618c5dab700152efb2c442336d18c342bbc6f5892beb30b592252` |
| Sealed extension-v1 run's `SHA256SUMS` | `135cef63d6e018cb537efd2077b977d6ab4b280a563eb58afe1dca0f6c2171e5` |
| Historical 175-row oracle | `6a191f753d74fa49ed48418e5af81f70bfaf89408782473f1a25f7147af2854a` |

Both original ZIPs were present under `~/Scaricati` and their whole-file
digests matched. The review directory's nine manifest entries and exact file
inventory matched. The SafeFFI source root is
`~/Scaricati/2026-03-10_usenix_artefact_eval/SafeFFIArtifact/SafeFFI`.
Verified **75 reviewed source members and 14 source sets** against the
member and sorted source-set digests. Both standalone cases are under the
top-level `safeffi-tests/` tree. The systematic project is under
`playground/safeffi-systematic-tests/`.

`COMPATIBILITY_RUN_LATEST.txt` resolves to the stated
`20261202T074306938506Z-all-3dvj2349` run. Its checksum manifest and the
referenced completed v1 preparation were checked. The v1 worktree
candidate-manifest digest remains
`53d68e259d147c3bc717e065d3c3880313e7ef33a3902cdc89d0d9a98c6dbe47`.

## C. Retained and excluded RUSTY / FFIChecker

Nine RUSTY and ten FFIChecker rows are carried forward byte-for-field from
the approved v1 annotations. All 19 have sealed native `COMPATIBLE` evidence.

- **function-pointer-test** retains ML/DF/UAF/AM **0/1/1/1**. CREMA exported a
  model and the FFI index lists `c_func`. The indirect call stayed opaque
  and no reachable C body was established. The recorded status is
  `FFI_COVERAGE_REVIEW_REQUIRED`. The researcher excluded it from v2 with
  `CROSS_LANGUAGE_COVERAGE_NOT_ESTABLISHED`. It is absent from both new-run plans.
- **rust-in-c-uaf** built from the original C entry and Makefile. CREMA
  returned `is not a valid Cargo project`. The v2 evidence links that stderr
  to the original build and records `UNSUPPORTED_ORIGINAL_C_ENTRY`.
  It was already outside the v1 oracle.
- The other v1 exclusions, duplicate and suspended rows remain documented
  in v1. The technical report includes them without filling blank labels.

Where a selected subject path requires an original supplied C body, its
native compatibility record must establish reachable modeled C coverage
from the selected Rust entry. A known opaque call elsewhere is not a
general exclusion rule. The retained represented cases passed the existing
C reachability gate. Bodyless cases without supplied reachable C sources
have a separate status, and the reviewed SafeFFI pure Rust selectors are
checked individually from their feature closure. Detection accuracy plays
no part in this gate.

## D–E. SafeFFI candidates and scientific status

The [complete 59-case review inventory](evaluation/datasets/extension-v2/review/SAFEFFI_CANDIDATES.tsv)
contains **46 systematic configurations** and **13 standalone screenings**.
The paper reports 45 systematic cases. Static parsing of the verified
generator's dimensions and stack filters yields 46, with 23 for each
representation, matching all reviewed systematic selectors. The generator
was not invoked.

Each row below represents two systematic candidates, one for each of
`raw_ptr` and `reference`. The [16-row proposed oracle](evaluation/datasets/extension-v2/PROPOSED_ANNOTATIONS.csv)
contains their exact target IDs, plus the two standalone rows.

| Allocation / invalidation or example | Family | ML | DF | UAF | AM |
|---|---|---:|---:|---:|---:|
| Rust heap / Rust deallocation | Pure Rust | 0 | 1 | 1 | 0 |
| Rust heap / C free | General FFI | 0 | 1 | 1 | 1 |
| C heap / Rust deallocation | C-to-Rust allocation | 0 | 1 | 1 | 1 |
| C heap / C free | C-to-Rust allocation | 0 | 1 | 1 | 0 |
| Rust heap / no invalidation | Pure Rust | 0 | 0 | 0 | 0 |
| C heap / no invalidation | C-to-Rust allocation | 0 | 0 | 0 | 0 |
| Global / no invalidation | Pure Rust | 0 | 0 | 0 | 0 |
| Original simple-sanitizer UAF example | Pure Rust | 0 | 0 | 1 | 0 |
| Original minimal working example | C-to-Rust allocation | 0 | 0 | 0 | 1 |

For the eight heap-invalidation configurations, the selected source first
invalidates the heap pointer, then performs the typed operation in
`dereference` and reaches `normal_heap_dealloc` along the abstract normal
path. That cleanup selects the allocator based on the creation feature.
This is the reviewed DF_NORMAL lifecycle interpretation. It does not
predict concrete execution after UB. The simple sanitizer example retains
its original unused read. In the minimal working example the original
spatial violation is outside scope. The proposed AM concerns the
independent C allocation / Rust Box reclamation contract. Both the counts
and the family require confirmation. Labels for suspended stack, invalid
nonheap/interior free, known-vulnerability and unresolved cases remain in
review status only. All 16 proposed annotations are explicitly
`PROPOSED_NOT_APPROVED`.

## F–G. Feature and packaging identities

[Packaging provenance](evaluation/datasets/extension-v2/PACKAGING_PROVENANCE.json)
lists all 16 cases, original member hashes, the per-tool package files,
manifest/build diffs, Cargo targets, locks, feature closure and packaging
SHA-256. The review directory preserves the original 211-row preview and
source-set hashes. The separately generated v2 preview removes
function-pointer-test.

- Each systematic case selects one representation, one
  `flow_creationInvalidation` allocation and one invalidation, with the
  original transitive closure. Native invokes the exact feature list with
  `--no-default-features`. Baseline packaging sets those same features as
  the only defaults so the existing analyzers receive them through their
  original Cargo entry points. Offline metadata checks the effective
  closure. The native producer's actual Cargo plan is audited as well.
- The native systematic target is the original `safeffi-simple-tests`
  binary, at its original `main`. C-active configurations compile the
  original C source and headers via `cc=1.0.72`, using the analyzer's
  existing compiler/bitcode acquisition. This substitutes its build-only
  mechanism for the artifact's prebuilt archive path. The pin and exact
  checksum come from the artifact's minimal working example lock. The
  selected pure Rust branches enable neither C allocation nor C free and
  exclude the stack selectors. Their build script omits the unused C link.
  Original C files remain byte-identical.
- Simple-sanitizer uses the original `use-after-free` Cargo example on the
  native path. The baseline package selects one bin at the same file and
  relocates the empty upstream auxiliary library file so it cannot become
  a second Cargo target. No new application `main` is introduced.
- The minimal example uses its upstream manifest, build script and lock
  verbatim. It does not receive a sanitizer or platform-specific runtime.

These are packaging and static source checks. Compiler acceptance, FFI
direction/representation and ABI evidence on the resulting models remain
part of selective validation. The original C/Rust application and header
bytes are verified. No closed-world claim about analyzer outputs follows
from the static packaging check.

## H. Dependency repair and cache isolation

For the nine retained failed FFIChecker-origin cases, the original
format-3 locks select these registry closures. They are the same across
all four baseline packages for this source group.

| Cases | Exact crate versions |
|---|---|
| c-in-rust-doublefree | cc 1.0.69 |
| c-in-rust-memleak | cc 1.0.69, libc 0.2.101 |
| cstring-test, rc-test, return-value-test, side-effects-test, string-test, vec-test | cc 1.0.73 |
| mix-mem-allocator | cc 1.0.73, fs_extra 1.2.0, jemalloc-sys 0.3.2, jemallocator 0.3.2, libc 0.2.122 |

The existing `ffi-simplest` lock has no registry packages. SafeFFI's pure
systematic and simple-sanitizer locks have no registry dependencies. Its
C-active packages use the exact cc pin above. The implementation derives
and records each crate/version/checksum from its local package lock, plus
the active resolved dependency set from offline metadata.

The online phase seeds a separate cache from each validated historical
image/cache and fetches with that tool's own pinned Cargo. FFIChecker's
Cargo 1.58 nightly uses the Git registry. RUSTY's Cargo 1.73 nightly
follows the seed's Git/sparse registry convention, Pincer's 1.83 nightly
uses its own isolated seed and registry behavior, and MiriLLI uses its
registered custom client. Client identity is recorded inside each pinned
image. Container preparation uses `cargo fetch --locked` during the online
step. Metadata and build prerequisites are tested with `--network none`,
and subject executables are not launched in preparation. Cache archives and
metadata are retained and sealed. RUSTY/Pincer use new separately identified
cache tarballs, FFIChecker receives a disposable clone via an explicit mount,
and MiriLLI uses a copy of the isolated portable cache. The old caches and
images remain intact.

The online cache hydration and per-client build probes were not run during
implementation. Locked format problems, unavailable crates, checksum or
feature failures and build failures are reportable outcomes. A failed
preparation cannot turn into a negative prediction. Cases with invalid
configuration or unverifiable resolved crate bytes cannot invoke the
adapter. Old Git registry transport and image permissions must be verified
on the executor.

## I. MiriLLI diagnostic review

The [read-only review output](/tmp/cqpl-safeffi-v2-final/review-mirilli/review.json)
records the exact original stderr, source snapshot and classified diagnostic
references with hashes. It reapplies the frozen classifier to the sealed
logs and confirms the result matches the saved diagnostics and baseline
prediction flags. All nine cases returned exit code 1 with diagnostics.

| RUSTY case | Existing mapping | Operation context |
|---|---|---|
| df-01, df-03, ub-01, ub-02, ub-03 | AM | Explicit cross-allocator diagnostics. |
| df-02 | DF | Dangling pointer in a Rust deallocation operation. |
| uaf-01 | OTHER_UB | Box pointer validity check before a memory access or deallocation. No UAF or DF is inferred. |
| leak-01 | ML | Two leak diagnostics in one case. |
| leak-02 | ML | One leak diagnostic. |

The prediction flags describe categories actually reported by this
normalizer, including its recognized non-primary `OTHER_UB` result.
They do not certify what the subject would do after diagnostic termination.

## J–K. Reuse and selective execution

The verified static plan selected the following scope:

| Stream | Reused from sealed v1 | New selective checks |
|---|---:|---:|
| Native | 19 | 16 |
| FFIChecker | 10 | 18 |
| RUSTY | 10 | 18 |
| Pincer | 10 | 25 |
| MiriLLI | 10, including nine reviewed diagnostics | 25 |

The baseline counts are nine repaired FFIChecker-origin cases plus the
applicable SafeFFI candidates. The 10 reused baseline records per tool are
the nine RUSTY-origin cases and ffi-simplest. The two researcher exclusions
remain evidence references. They are absent from every fresh attempt.

Reuse checks the v1 seal and preparation seal, verified installation and
Clang pin, original and materialized inputs, legacy Cargo home and locked
crate identities, query bytes, selected mode and entry, pinned images
and historical baseline input identities, and recorded invocation receipts.
MiriLLI's legacy preparation did not seal a byte-for-byte sysroot-cache
snapshot. The reuse claim is limited to the already sealed diagnostics on
the validated historical package and invocation, with current locked
crate checks and the original cache lineage. The extended caches are
used for fresh attempts and do not replace the input lineage on a reused
receipt. Per-case proof failures add only the affected cases to the
selective plan and record the reason. A shared version/identity mismatch
blocks the workflow rather than silently broadening it.

New compatibility phases are sealed separately. The aggregate cites their
digests, points back to the original v1 run, and includes a technical
coverage summary and case detail. Prior failed records remain available in
that run. The aggregate cannot be used as measurement input.

## L–M. Conditional totals and baseline cohorts

| Source | Projects |
|---|---:|
| Publication | 175 |
| RUSTY | 9 |
| FFIChecker | 10 |
| SafeFFI | 16 |
| Conditional total | 210 |

| Family or property | Count |
|---|---:|
| Pure Rust / General FFI / C-to-Rust allocation / External calls | 68 / 31 / 26 / 85 |
| ML positive / negative | 41 / 169 |
| DF_NORMAL positive / negative | 49 / 161 |
| UAF positive / negative | 62 / 148 |
| AM positive / negative | 42 / 168 |
| Primary observations | 840, with 194 positives and 646 negatives |

| Tool | Prospective projects | Prospective observations |
|---|---:|---:|
| CQPL | 210 | 840 |
| FFIChecker | 142 | 426 |
| RUSTY | 142 | 568 |
| Pincer | 210 | 420 |
| MiriLLI | 210 | 840 |

Final denominators derive from frozen membership and actual evaluable
outputs. Existing property scope, pairing, timings, FFIChecker UAF/AM
disjunction, and undefined precision remain in force. SafeFFI is a source
dataset. Extended reports use the shared benchmark and source coverage
tables. Historical external RUSTY reporting remains available.

## N. Licensing

FFIChecker has an identified MIT license. RUSTY's test redistribution
permission remains unresolved. The inspected SafeFFI artifact root and
the three requested source components had no standalone LICENSE or COPYING
file. Licenses were present in other bundled crate and vulnerability
directories. Their scope does not establish a grant for these three
source sets. SafeFFI and RUSTY originals stay in local verified packages.
The tracked additions contain metadata, build-only diffs, and checksums.
Review redistribution permissions before exposing any original program
or source-bearing evidence.

## O. Lightweight verification

All **51 tests passed**, including the original 43. Combined historical
RQ1/RQ2/RQ3 frozen report-only regeneration completed, with historical
external RUSTY and RQ3 reporting intact. `git diff --check` passed. A
path-limited diff against HEAD was empty for analyzer code, query/profile
trees, original benchmark sources, original oracle, RQ3 inputs and
historical reference records. Static verification checked both original ZIPs,
all review checksums, both legacy seals, SafeFFI configuration-specific
packages, dependency closures, the actual selective reuse plan, and the
original nine MiriLLI classifications. No preparation containers, subject
builds, native analyzers, selective compatibility attempts or full
measurements were launched during implementation.

## P. Researcher commands

From the repository root, run these Bash commands in order where indicated.
The default workspace is
`/mnt/dara/cqpl-dataset-extension-validation/extension-v2/`.
Each phase writes its own persistent sealed receipt. Commands can run from
separate shell sessions. If needed, put the pinned rustup shim on PATH with
`export PATH="/mnt/dara/dara-dev/toolchains/cargo/bin:$PATH"`.
Run container phases as the configured non-root Docker user.

```bash
cd /mnt/wsx-storage/af/a-phd-cqpl8-rq1-integration

# A. Verify local review, original ZIPs when present, and previous receipts.
python3 -B -m evaluation.safeffi_workflow verify

# C. Materialize all reviewed candidate package variants.
python3 -B -m evaluation.safeffi_workflow materialize

# Inspect the exact selective scope before any tool execution.
python3 -B -m evaluation.safeffi_workflow plan

# B. Explicit online cache repair and offline build prerequisites.
python3 -B -m evaluation.safeffi_workflow prepare

# D. Check sealed prerequisites and pinned installations.
python3 -B -m evaluation.safeffi_workflow preflight

# E–F. Selective, offline compatibility only. They may run in separate sessions.
python3 -B -m evaluation.safeffi_workflow native
python3 -B -m evaluation.safeffi_workflow baselines

# G. Read and classify the nine existing MiriLLI diagnostics. Independent of B–F.
python3 -B -m evaluation.safeffi_workflow review-mirilli

# H. Aggregate and seal after E and F have completed.
python3 -B -m evaluation.safeffi_workflow aggregate

# I. Read the resulting technical coverage report.
cat /mnt/dara/cqpl-dataset-extension-validation/extension-v2/aggregate/technical-coverage.md
```

Preparation can download from crates.io using the pinned baseline
clients. Check `prepare/<tool>/cases/<target>/receipt.json` for offline
metadata/build and checksum results. If a phase is already sealed,
keep it. To repeat the staged workflow in a separate location, pass
the same new `--session /mnt/dara/cqpl-dataset-extension-validation/NAME`
to each phase. Edited or incomplete receipts will fail verification.

## Q. Modified files

| Area | Files |
|---|---|
| Existing implementation extended for v2 | `artifact.py`, `evaluation/dataset_extension.py`, `evaluation/cqpl_run.py`, `evaluation/baselines_run.py`, `evaluation/extension_compatibility.py` |
| New phases and evidence | `evaluation/safeffi_inputs.py`, `evaluation/safeffi_evidence.py`, `evaluation/extension_dependencies.py`, `evaluation/safeffi_workflow.py` |
| Data | `evaluation/datasets/extension-v2/{dataset.json,TARGETS.txt,EXCLUSIONS.json,APPROVED_ANNOTATIONS.csv,PROPOSED_ANNOTATIONS.csv,ORACLE_210_CANDIDATE.csv,PACKAGING_PROVENANCE.json,SHA256SUMS}` and the complete ten-file `review/` copy |
| Tests and documentation | `evaluation/test_safeffi_extension.py`, `evaluation/README.md`, `SAFEFFI_EXTENSION_IMPLEMENTATION_REPORT.md` |

The previous extension-v1 working-tree changes are additional to the v2
delta shown here.

## R. Before final freezing

1. Run selective preparation and compatibility and review the technical
   coverage summary and raw evidence. Resolve any build/bitcode issues
   with recorded, semantics-preserving packaging or technical dispositions.
2. Confirm each admitted SafeFFI case's scientific counts and family.
   In particular, adjudicate AM and the unrelated OOB in the minimal
   example. Keep genuinely uncertain rows as
   `NOT_SCIENTIFICALLY_CONFIRMED`.
3. After review, create a separate authorized freeze JSON with
   `dataset=extension-v2`, `protocol=extension-pair-observed-v2`,
   `candidate_sha256` from the v2 `SHA256SUMS` file,
   `eligibility_policy=prospective-observed-v1`, `approved_by`, the absolute
   aggregate directory as `compatibility_run`, and the aggregate
   `SHA256SUMS` digest as `compatibility_manifest_sha256`.
   `decisions` must cover all 35 rows. Each has a `status` and `reason`.
   Admitted SafeFFI rows must explicitly supply `confirmed_family` as the
   family key and `confirmed_counts` with integer values for property keys
   `ML`, `DF`, `UAF`, `ALLOC_MISMATCH`. A technical exclusion of a
   native-compatible candidate needs `native_or_structural_evidence`.
   Baseline failures remain reflected in coverage.
4. Only after explicit authorization, invoke `artifact.py --dataset extension-v2`
   with the approved `--dataset-freeze`, the matching `--v2-session`, and
   the same `--work-root`. `--preflight --check-cargo` checks the actual
   selected historical and new locks against private copies of the prepared
   home. The compatibility preparation focuses on the additions. If a
   historical dependency was absent from the inherited native cache, its
   offline preflight receipt will identify it for a separately authorized
   reproducible cache preparation. Report-only regeneration supplies the
   same freeze and `--report-only --from-run`. The freeze and its linked
   sealed evidence must remain available. No approved freeze has been
   generated.

## S. Git status

The tracked diff includes eight files (414 insertions and 75 deletions),
including the earlier extension-v1 work. The new report, implementation,
tests and versioned metadata are untracked pending review.

The branch is still `artifact/cqpl-dataset-extension` at the publication
base. Changes are in the working tree. No commit, push or publication
occurred. The original source trees, analyzer code, query/profile and
detection inputs, original oracle, RQ3 and historical results are outside
the v2 diff.
