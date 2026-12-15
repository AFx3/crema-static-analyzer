# WriteHeapMutBox

## Rule

Update an owned heap payload while preserving its attributes. The revised manuscript (§4.3, Fig. 7, p. 16) defines [WriteHeapMutBox](rule.tex).

## Rust example

Assignment through a mutable Box changes its integer from 7 to 9.

## MIR correspondence

Source-level illustration. These are instructions in the compiler dumps of the runtime MIR phase acquired by CREMA. The relevant CREMA block records are in [crema-blocks.json](mir/crema-blocks.json).

- [main.mir](mir/main.mir) · main::bb3
  `(*_2) = const 9_i32;`

The internal pointer temporary _2 comes from the Box owner _1. Use p′ for that owning access in the core rule. Rustc’s lowered pointer type does not determine the formal ownership tag.

## Concrete pre-state

S(p′) = (Allocated, a), H(a) = (Allocated, 7, Owned, none).

## Premises

p′ stores a, whose cell is allocated and owned with defined payload and no borrow attribute in the core state. Evaluation of the literal e gives 9 ≠ ⊥.

## Concrete transition

(bb3, *p′ ← 9, H × S) → H[a ↦ (Allocated, 9, Owned, none)] × S.

## Concrete post-state

Only H(a)’s payload changes. Ownership, borrow kind, state, and the stack are preserved during the assignment. The next MIR drop is distinct.

The scalar example preserves Appendix A.1's invariants. For an
address-valued RHS `x`, the shown non-bottom premise does not establish
Invariants 5–7 by itself. After removing the old outgoing edge of `a`,
one must show that `x` is allocated in the heap, has no owned predecessor
in the residual graph, and cannot reach `a` there. For example, take
distinct `a,b,x` with `H(a) = (Allocated, 7, Owned, none)`,
`H(b) = (Allocated, x, Owned, none)` and
`H(x) = (Allocated, 9, Owned, none)`. The existing graph `b → x` is
well formed, but a write of `x` into `a` creates a second predecessor.
This is a counterexample to preservation from the displayed premises
alone, with a formal RHS local holding `x`. Its reachability in typed
Rust is not established. The last paragraph of the Lemma A.1 proof
(p. 44) invokes Assumption A.1 for safe Rust operations. An explicit
argument still needs to connect typing and valid ownership transfer to
these residual-graph conditions, including any moved source edge.
The conservative abstract store case in Table 12 and Lemma A.14 does
not prove this concrete invariant.

## Official Rust documentation

- A dereferenced mutable Box place can be assigned a value. [Rust Reference · Assignment and dereference](https://doc.rust-lang.org/reference/expressions/operator-expr.html)
- The Box remains the owning handle. [Box](https://doc.rust-lang.org/std/boxed/struct.Box.html)

## Reproduction

Follow the [common reproduction setup](../README.md#reproduction-setup) to set `CQPL_PREFIX` and `OUT`. From the repository root:

```bash
python3 concrete_semantics/reproduce.py --rule WriteHeapMutBox --prefix "$CQPL_PREFIX" --output "$OUT"
```

Compilation and static extraction only. The driver does not run the Rust subject. [Provenance](provenance.json) and the [extraction log](extraction.log) record the actual commands and evidence.
