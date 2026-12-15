# DropMove

## Rule

Consume the owned local at the formal mem::drop transition. The revised manuscript (§4.3, Fig. 6, p. 15) defines [DropMove](rule.tex).

## Rust example

The Box is passed by move to std::mem::drop.

## MIR correspondence

Formal state instantiation. The [runtime MIR](mir/main.mir) includes the
moved operand. The [archived CREMA block record](mir/crema-blocks.json)
classifies the same call site.

- `main::bb1` · `_2 = std::mem::drop::<std::boxed::Box<i32>>(move _1) -> [return: bb2, unwind continue];`

`_1` is `p` and `main::bb2` is the normal continuation. Figure 6 does
not update the MIR unit-result temporary `_2`. At Rust source level
the moved value is destroyed within the library call. The formal rule
keeps the heap unchanged in the displayed step.

## Concrete pre-state

S(p) = (Allocated, a). H(a) = (Allocated, 7, Owned, none).

## Premises

G(main::bb2) yields return. The source is allocated and points to an allocated, defined Owned/no-borrow cell.

## Concrete transition

(bb1, mem::drop(move p, bb2), H × S) → (bb2, return, H × S[p ↦ (Freed, ⊥)]).

## Concrete post-state

Only the modeled binding `p` is invalidated. `H(a)` remains
`(Allocated, 7, Owned, none)`. This preserves Invariants 1–7 for the
displayed rule. The abstract `FREED` result for `p` in Table 13
(p. 63) includes the canonical freed stack pair in its concretization
(Def. A.13). It does not establish deallocation of `a`. The rule
as written leaves the heap-dependent observations of other bindings
unchanged.

**Focused manuscript and implementation check.** §§3.1 and 4.1
(pp. 7, 11) describe the full owning library call as deallocating the
heap cell, or behaving as plain drop. Figure 6 (p. 15) gives the
standard-library primitive a direct normal continuation with heap
unchanged. §5, Def. 5.1 and Algorithm 1 (pp. 17–18) describe syntactic
labels and call/return edges. They do not specify an intervening
`DrpOwn` transition for this primitive. Def. A.26, Table 13 updates
only `p` in the `ALLOC` case. A syntactic `drop` label records an
operation at a block and does not change the concrete heap.

The qualified producer's
[`rust_call_deallocator_evidence`](../../crema/src/icfg.rs#L308)
certifies the exact owning `mem::drop(Box<T, Global>)` call. The stored
`bb1` record contains `mem_drop_owned_box_global`, has an empty
`resolved_instance_callees` list, and returns to `bb2`. The latter
contains only a return. CREMA's
[owning call transfer](../../crema/src/abstract_domain.rs#L3119)
applies [`conservative_drop_effect`](../../crema/src/abstract_domain.rs#L1893)
at the call site. It widens heap-dependent observers and weakly
includes `FREED` for the consumed target.
[The exporter](../../crema/src/cqpl_export.rs#L3521) uses the certified
call evidence for the deallocator contract at that same operation.
The qualified implementation therefore represents a conservative
deallocation effect at the call site. A separate destructor transition
or represented callee supplying the missing *concrete* heap update was
not found in the cited formal definitions or the archived example.

**Pending researcher decision.** If the intended atomic operation is the
full pure owning deallocation described in §4.1, the smallest candidate
is to replace the unchanged heap in `DropMove` by `dropSeq(a, H)` and
retain its stack update and continuation. On the abstract side,
Table 13's `ALLOC` branch would then need the alias treatment of
Table 12's `H_drop(σ,p)`: a surviving alias to `a`, or to a freed
owned descendant, may cease to satisfy its previous heap-sensitive
abstract value. Lemma A.1's safe-edge argument for `DrpOwn` and
Lemma A.14's alias/concretization argument would have to cover the
extended rule. This proposal assumes pure destruction in the modeled
fragment and does not summarize arbitrary destructor effects. The
companion retains the approved unchanged-heap rule.

## Official Rust documentation

- The by-value argument is consumed and dropped. [std::mem::drop](https://doc.rust-lang.org/std/mem/fn.drop.html)
- The destructor performs type-specific cleanup. [Rust Reference · Destructors](https://doc.rust-lang.org/reference/destructors.html)

## Reproduction

Follow the [common reproduction setup](../README.md#reproduction-setup) to set `CQPL_PREFIX` and `OUT`. From the repository root:

```bash
python3 concrete_semantics/reproduce.py --rule DropMove --prefix "$CQPL_PREFIX" --output "$OUT"
```

Compilation and static extraction only. The driver does not run the Rust subject. [Provenance](provenance.json) and the [extraction log](extraction.log) record the actual commands and evidence.
