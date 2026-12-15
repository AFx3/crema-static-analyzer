# Concrete MIR semantics companion

This companion illustrates the 30 explicit rules of the paper’s core MIR
calculus by connecting Rust examples, compiler evidence and formal
derivations. 
The examples illustrate the calculus.

## Quick start

From the repository root, list the rules, read the [rule index](RULE_INDEX.md)
or an individual example, and verify the distributed evidence:

```bash
python3 concrete_semantics/reproduce.py --list
cat concrete_semantics/New/README.md concrete_semantics/New/mir/main.mir
python3 concrete_semantics/verify.py
(cd concrete_semantics && sha256sum -c SHA256SUMS)
```

### Reproduction setup

Each subject crate is standalone. The complete reproduction and verification
workflow uses the CQPL/CREMA checkout and its
[pinned analysis profile](../cqpl/analysis_profiles/full_memory_safety_v1.json).
Reproduction additionally requires the qualified installation, its pinned
Rust toolchain and native compiler environment. Reading and verifying the
distributed evidence require no installed analyzer or compiler. Use Linux
x86-64 and Python 3.10 or later for reproduction. Set `RUSTUP_HOME` if rustup’s
installation is outside its usual location.

Set `CQPL_PREFIX` to the qualified installation and `OUT` to a new or empty
directory outside `concrete_semantics/`. Use a fresh `OUT` for each invocation.
From the repository root:

```bash
export CQPL_PREFIX=/absolute/path/to/qualified/install
OUT=$(mktemp -d)
python3 concrete_semantics/reproduce.py --rule New --prefix "$CQPL_PREFIX" --output "$OUT"
python3 concrete_semantics/verify.py --reproduced "$OUT"

OUT=$(mktemp -d)
python3 concrete_semantics/reproduce.py --all --prefix "$CQPL_PREFIX" --output "$OUT"
python3 concrete_semantics/verify.py --reproduced "$OUT"
```

## Rule directory contents

| Path | Contents |
|---|---|
| `README.md`, `rule.tex` | Rule explanation, MIR correspondence, instantiated derivation, and the LaTeX rule extracted from the snapshot. |
| `Cargo.toml`, `Cargo.lock`, `src/main.rs` | Standalone Rust example. FFI examples also include `build.rs` and C source. |
| `mir/main.mir` and other unsuffixed `*.mir` files | Compiler-generated runtime MIR from the same invocation used by CREMA. |
| `mir/*.nll.mir` | Supplementary compiler-generated NLL dumps from borrow checking. |
| `mir/crema-blocks.json` | CREMA’s own MIR-derived block records. |
| `provenance.json`, `extraction.log` | Original extraction identities, commands, artifact hashes and diagnostics. |

[The specification snapshot](specification.tex) follows the revised manuscript
(73 pages), §4.3, Figures 3–7 (pp. 13–16). Its internal LaTeX labels retain
their original numbering, `fig:operational_semantics_1` through
`fig:operational_semantics_5`. The [manifest](manifest.json) records the PDF
digest, the current transcribed snapshot digest and the previous snapshot
digest. The revised LaTeX source was unavailable. The fragments preserve the
existing TeX notation and were compared mathematically against the PDF.
The three revised rules are [RdS](RdS/README.md), [ReadRaw](ReadRaw/README.md)
and [FromRawUb3](FromRawUb3/README.md). [ReadUB1](ReadUB1/README.md) omits a
redundant closing parenthesis in its source-stack-cell premise. Other printed
punctuation, including the extra closing parenthesis in `WriteHeapRaw` and the
primed continuation variables in `DropMove` whose premise uses unprimed
variables, is retained.

The original extraction receipts retain their previous snapshot identity.
Verification binds those receipts to that identity and checks the current
formal snapshot separately. The alignment uses the existing Rust, MIR and
CREMA evidence.

## Worked example · New

The [source](New/src/main.rs) binds a newly allocated `Box<i32>`:

```rust
let _owner = Box::new(7_i32);
```

The [runtime MIR](New/mir/main.mir) contains this instruction in `main::bb0`:

```text
_1 = std::boxed::Box::<i32>::new(const 7_i32) -> [return: bb1, unwind continue];
```

In the [formal derivation](New/README.md), `_1` is the destination `p`,
the operand evaluates to `7`, and `bb1` supplies the normal continuation.
The pre-state has an empty heap `H` and `S(p) = (Uninitialized, ⊥)`.
With a fresh address `a`, the `New` step transfers control to `bb1` with
heap `H[a ↦ (Allocated, 7, Owned, none)]` and stack
`S[p ↦ (Allocated, a)]`.
These are mathematical states. The [NLL dump](New/mir/main.nll.mir) and
[CREMA block records](New/mir/crema-blocks.json) provide supplementary compiler
and analyzer evidence for this source-level illustration.

## Evidence and MIR phase

1. **Source.** Each directory is a standalone dependency-free Cargo crate.
   The two foreign-call examples include C source and a Cargo build script.
2. **Compiler-generated MIR.** Each `*.nll.mir` is a complete compiler
   borrow-checker dump for the named function. It reflects the NLL body and
   region inference in the successful build. It is supplementary evidence.
3. **MIR acquired by CREMA.** The qualified CREMA Cargo wrapper invokes
   `rustc_driver::RunCompiler`. Its `MirExtractor::after_analysis` uses
   `tcx.optimized_mir` for the local functions. This is post-borrow-check
   `Runtime(Optimized)` MIR, even with Cargo’s unoptimized dev profile.
   `mir/main.mir` and the other unsuffixed `*.mir` files are untouched
   rustc text dumps produced in that same Phase B invocation. CREMA’s own
   [MIR block records](Call/mir/crema-blocks.json) are projections of its
   operational ICFG containing the selected local bodies, including the
   instructions used to corroborate the text dumps. CREMA does not export
   the complete text bodies through its normal CLI.
4. **Core-calculus mapping.** Each example identifies the relevant
   operation, names and control-flow edge. Compiler checks, projected
   Box pointers, unwind edges and unit-result places have only the
   correspondence described in the relevant rule directory.
5. **Formal derivation.** The pre-state and post-state are mathematical
   configurations. A compiler instruction establishes the operation’s
   presence. Separate reasoning establishes the premises of the chosen
   formal configuration. Where the source establishes only the operation,
   the documentation identifies a formal state instantiation.

The qualified compiler source in the installed rustc-dev component confirms
the relationship between phases. In `rustc_mir_transform/src/lib.rs`,
`mir_drops_elaborated_and_const_checked` requests `mir_borrowck` before
taking the promoted body. The optimized query then runs the pass pipeline to
`Runtime(Optimized)` and returns that body. In the qualified CREMA checkout,
see `crema/src/icfg.rs` (`MirExtractor::after_analysis`) and
`crema/src/main.rs` (`run_v6o_rustc_wrapper`). The compiler diagnostic flags
are `-Zdump-mir=nll|runtime-optimized` and a private dump directory. The tool
checks that the preserved dumps were written between CREMA’s recorded Phase A
and Phase B completion receipts and corroborates the indexed operations
against the emitted CREMA records. The default MIR transformation pipeline
remains in use. The per-rule receipts preserve the actual Phase B rustc
argument vectors. [Rust Compiler Development Guide · MIR queries and passes](https://rustc-dev-guide.rust-lang.org/mir/passes.html) · [MIR debugging](https://rustc-dev-guide.rust-lang.org/mir/debugging.html)

For the FFI examples, Cargo’s build script compiles and links the one C
translation unit. CREMA’s existing FFI pipeline independently compiles the
same authored C unit with its qualified Clang 14 frontend and feeds the
resulting LLVM input to the qualified SVF driver. Both C inputs and their
provenance are distinct from the Rust MIR. The FFI acquisition uses a
private installation copy because SVF writes `extapi.pre.bc` beside the
pinned `extapi.bc`.

## Concrete memory and notation

Let H denote `\heap`, S denote `\stack`, and c = H × S. Values are variables
(stack locals or heap addresses), integers, or bottom (⊥). Stack cells are
(state, value) pairs. Heap cells are (state, value, ownership, borrow kind)
quadruples. States are Allocated, Uninitialized and Freed. Ownership takes
Owned, Raw, Borrowed or none. Borrow kind takes Mutable, Immutable or none.
H is a partial map from addresses to heap cells. We use symbolic addresses
such as a, a₁ and a₂. `Unitheap` is the paper’s uninitialized heap containing
only cells of shape (Freed, ⊥, none, none).

S is a list of local-cell bindings, block-label markers and local-variable
markers. S(v) retrieves the topmost binding for v. The product c(x) selects
the heap or stack component according to address or local membership,
respectively. Bracketed updates replace the displayed bindings and preserve
the others. ε denotes the empty stack. A fresh address is chosen as assumed
by the paper, independently of any machine pointer representation.
[New](New/README.md) shows a fresh allocation, and [Call](Call/README.md) and
[Ret1](Ret1/README.md) illustrate the two stack markers.

### Stack-cell invalidation

The core calculus abstracts from explicit MIR storage-lifetime management.
Selected rules invalidate modeled local bindings through their memory updates.
There are no separate `StorageLive` and `StorageDead` rules.

`Freed` denotes invalidation for a modeled stack binding and deallocation
for a heap cell. [Ret1](Ret1/README.md) and [Ret2](Ret2/README.md) model
function-local stack cleanup. Clearing a source binding leaves unrelated
raw-pointer copies unchanged. This distinction keeps the calculus focused on
ownership, heap lifetime and memory safety.

Ordinary `WriteStack` assigns to `Uninitialized` or `Allocated`
destinations. It does not reset a `Freed` slot. The manuscript does not
give a general mapping from later MIR storage-live or local reuse to a
fresh or reinitialized modeled binding. The companion leaves this case
unspecified.

**Place and expression evaluation.** The paper’s partial place evaluator
`pe` reads the value of an Allocated cell. Dereference follows the result
of evaluating its base place and requires the reached cell to be Allocated.
For field and index forms the paper assumes a compiler-dependent
`fieldOffset` on the base, with the displayed allocated-state conditions.
Undefined evaluations propagate through the auxiliary definitions.
The assumed partial evaluator `loc` gives the location denoted by a
place. The expression evaluator `ex` returns integer literals directly,
uses `pe` for place and move operands, evaluates the operands of binary
operators, and uses `loc` for qualified references. Operand evaluation
denoted by `oe` in the figures is used as written. The creation of safe
borrows and their qualifiers relies on the compiler’s checks. Examples of
the distinction between location and value are [RdS](RdS/README.md),
[RdH](RdH/README.md) and [WriteStackRaw](WriteStackRaw/README.md).

**Recursive deallocation.** For a ∈ dom(H), `dropSeq(a, H)` first marks a
(Freed, ⊥, none, none) and recurses on a′ if H(a) was
(Allocated, a′, Owned, none) with a′ ∈ dom(H). If that allocated,
Owned/no-borrow cell stores a value outside dom(H), the function marks
only a. In all other cases it returns H. The paper observes that this
function is convergent and idempotent. [DrpOwn](DrpOwn/README.md) exhibits
both the recursive and leaf case.

**Ownership graph.** For a, x ∈ dom(H), `OwnedEdge_c(a,x)` holds exactly
when H(a) = (Allocated, x, Owned, none). `OwnedPred_c(x)` collects the
a with an edge to x. `OwnedSucc_c(a)` collects the x with an edge from a.
`OwnedReach_c(a)` collects the in-domain endpoints of the reflexive and
transitive closure of OwnedEdge from a. Thus it includes a itself.
[FromRaw](FromRaw/README.md) shows the address-valued successful case.
[FromRawUb3](FromRawUb3/README.md) instantiates the disjunction: an existing
owned predecessor, a path closing a cycle upon restoration, or both.

### Borrow checking and well-formedness

Assumption A.1 (p. 42) preserves rustc’s static guarantees for moves,
initialization, safe borrows and safe reference accesses in the executions
considered. Definition A.2 (pp. 42–43) gives seven invariants for the
admissible mathematical configurations:

1. Freed or Uninitialized stack cells store ⊥.
2. Freed or Uninitialized heap cells have payload ⊥, ownership none and borrow kind none.
3. Allocated heap cells have one of the pairs Owned/none, Borrowed/Mutable, Borrowed/Immutable or Raw/none.
4. Allocated Owned or Borrowed heap cells have defined payloads.
5. Address-valued Owned or Borrowed heap cells point to allocated heap cells.
6. Each heap address has at most one incoming owned heap edge.
7. The owned heap graph is acyclic.

Raw heap cells can contain ⊥ and raw edges may dangle. Well-formedness
alone does not ensure that an unsafe raw dereference or ownership restoration
succeeds. The independent configurations in the fault examples illustrate
that distinction. For preservation under successful ownership restoration,
see [FromRaw](FromRaw/README.md). For the limits of the address-valued write
case of Lemma A.1, see [WriteHeapMutBox](WriteHeapMutBox/README.md).

**Control flow and FFI.** The program supplies F_main, function names and
their CFGs. P(F) yields the formals, entry label and CFG of a Rust function,
and G resolves a label to its block of statements and terminator. The
calculus retains a single normal resume label for calls. Foreign-language
denotation is assumed given. Foreign code may affect heap cells while
leaving the Rust stack alone. The permitted return and the projection
onto the original heap domain are explicit in [CallFFI](CallFFI/README.md).
[CallFFIUB](CallFFIUB/README.md) illustrates the formal contract’s rejection
of a foreign update to a still-owned cell.

**Terminal configurations.** UB retains the memory in the displayed fault
rule. [DropErr](DropErr/README.md) yields ABORT with Unitheap × ε at its
displayed label. The paper also assumes an implicit general transition to
(ℓ_main, ABORT, Unitheap × ε) when no displayed rule applies. This is an
auxiliary convention and is outside the inventory of 30 explicit rules.
These configurations describe formal execution, with no particular Rust
process crash, panic, destructor order or OS-memory behavior implied.

**Memory-error observations.** The paper observes use-after-free through
ReadUB2 or the freed-cell case of WriteRawUB. A second deallocation can
fail DrpOwn’s allocation premise and lead to DropErr, or reach FromRawUb1
when ownership was already restored. A never-free execution terminates by
Ret2 with an allocated cell remaining in H. These observations explain
the concrete basis of the corresponding CQPL memory-error properties.
The companion exercises neither the checker nor its detection policy.

**Soundness scope.** Lemma A.14 (pp. 65–67) relates nonfaulting statement
steps and terminator steps with a successor to the corresponding abstract
transfer (Def. A.26). Lemma A.15 lifts this relation to block successors.
Theorem A.17 and Corollary A.18 lift it to the global transformer and
collecting fixed point. Def. A.4 collects pairs of post-memory and successor
block, so this chain does not classify terminal UB or ABORT outcomes.
Theorem A.21 and Corollary A.22 concern atomic may predicates on the
specified reachable concrete block post-states. A concrete witness implies
`unk` and `ff` excludes such a witness. Lemma A.23 establishes syntactic
label correspondence. None of these results establishes fault detection
for all unsafe operations or arbitrary negated or temporal CQPL formulas.
[DropMove](DropMove/README.md) records the remaining distinction between
the owning library call and its displayed concrete transition.

## Reproduction details

The raw diagnostic files retain some paths from the original run.

Reproduction uses fresh private build directories and never executes a
subject binary. All Cargo work is offline. The script runs a locked Cargo
metadata check, makes the copied lockfile read-only and checks its digest
after the build. The qualified CREMA wrapper owns the actual Cargo build
invocation. It does not expose a flag for appending `--locked` to that
invocation. Reproduction writes new evidence and logs outside this
directory. Compiler dumps are compared by byte digest when checking a
fresh reproduction. The CREMA records and Clang IR can include
invocation-specific IDs and paths, so the verifier checks their recorded
hashes and their selected operation or native-function anchors.

Verification is an integrity and provenance check. It checks rule excerpts,
files, compiler phases, and MIR/CREMA instruction bindings without running
the analyzer, compiler or binaries. The companion lies outside the existing
RQ1/RQ2/RQ3 benchmark roots and inventories. Examples involving invalid source
behavior are strictly compilation-only.
