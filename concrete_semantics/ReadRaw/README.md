# ReadRaw

## Rule

Read either a raw heap cell or an allocated stack cell. The revised manuscript (§4.3, Fig. 7, p. 16) defines [ReadRaw](rule.tex).

## Rust example

One helper reads a live raw Box allocation. The other reads a stack integer through its address.

## MIR correspondence

Formal state instantiation with two mir witnesses. These are instructions in the compiler dumps of the runtime MIR phase acquired by CREMA. The relevant CREMA block records are in [crema-blocks.json](mir/crema-blocks.json).

- [read_heap.mir](mir/read_heap.mir) · read_heap::bb5
  `_3 = copy (*_1);`
- [read_stack.mir](mir/read_stack.mir) · read_stack::bb1
  `_3 = copy (*_2);`

The heap case uses p = _3, p′ = _1, and symbolic x = a. The stack case uses p = _3, p′ = _2, and x = _1. The guards in runtime MIR are surrounding compiler instructions. S(p) is explicitly Allocated in both derivations, independently of the representation of the destination temporary in the compiler.

## Concrete pre-state

Heap case: S(p) = (Allocated, 0), S(p′) = (Allocated, a), H(a) = (Allocated, 7, Raw, none). Stack case: H = ∅, S(p) = (Allocated, 0), S(p′) = (Allocated, x), and S(x) = (Allocated, 9).

## Premises

Both destination locals are allocated and both source pointers have
defined payloads. In the heap case `a ∈ dom(H)` and
`H(a) = (Allocated, 7, Raw, none)`, with defined payload 7. In the stack
case `x ∉ dom(H)` and the allocated stack payload 9 is defined. The
normal rule requires a defined stored value in either branch.

## Concrete transition

(ℓ, p ← *p′, H × S) → H × S[p ↦ (Allocated, 7)] in read_heap and H × S[p ↦ (Allocated, 9)] in read_stack.

## Concrete post-state

Only the destination changes in each derivation. The pointer, underlying cells and all heap attributes are preserved.

Def. A.2, Invariant 4 deliberately permits a Raw heap cell to contain
bottom. With an allocated pointer local and an allocated destination:

| Target condition | Applicable read rule |
|---|---|
| Allocated Raw heap cell with a defined payload | `ReadRaw` produces the stored value. |
| Allocated Raw heap cell with payload ⊥ | [ReadUB1](../ReadUB1/README.md) produces UB. |
| Canonical Freed heap cell | [ReadUB1](../ReadUB1/README.md) and [ReadUB2](../ReadUB2/README.md) both produce the same UB configuration. |
| Address absent from the domain of the concrete memory | [ReadUB1](../ReadUB1/README.md) produces UB. |

The strengthened premise restricts successful reads. It neither changes
Invariant 4 nor removes bottom-payload Raw cells from the concretization of
`MV` (Def. A.14, pp. 49–50). Lemmas A.11, A.12 and A.14 concern the defined
evaluation and normal assignment cases. These read rules do not supply a
general priority convention for overlapping rules. In particular, §4.3's
prose about aborting on a bottom RHS and the generic `WriteStack` premise,
which has no explicit non-bottom test, should be read with the
partial-evaluation convention in §4.2. If a dereference yielding ⊥ is
treated as defined there and the generic assignment rule can also apply,
the displayed premises do not show that the fault is exclusive.

## Official Rust documentation

- Validity of a pointer is defined relative to an access, and a pointer can address a live stack or heap object. [std::ptr · Safety](https://doc.rust-lang.org/std/ptr/index.html#safety)
- Raw-pointer dereference requires an unsafe context. [Rust Reference · Dereference operator](https://doc.rust-lang.org/reference/expressions/operator-expr.html#the-dereference-operator)

## Reproduction

Follow the [common reproduction setup](../README.md#reproduction-setup) to set `CQPL_PREFIX` and `OUT`. From the repository root:

```bash
python3 concrete_semantics/reproduce.py --rule ReadRaw --prefix "$CQPL_PREFIX" --output "$OUT"
```

Compilation and static extraction only. The driver does not run the Rust subject. [Provenance](provenance.json) and the [extraction log](extraction.log) record the actual commands and evidence.
