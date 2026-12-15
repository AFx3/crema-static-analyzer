# DrpOwn

## Rule

Reclaim an owned cell and its eligible owned successors. The revised manuscript (§4.3, Fig. 4, p. 14) defines [DrpOwn](rule.tex).

## Rust example

The nested Box leaves scope and MIR supplies an explicit normal drop terminator.

## MIR correspondence

Source-level illustration. These are instructions in the compiler dumps of the runtime MIR phase acquired by CREMA. The relevant CREMA block records are in [crema-blocks.json](mir/crema-blocks.json).

- [main.mir](mir/main.mir) · main::bb2
  `drop(_1) -> [return: bb3, unwind continue];`

_1 is p and main::bb3 is ℓ′. The nested layout motivates an address-valued cell in a separate dropSeq instantiation. These are the inputs to DrpOwn, independently of how NewMV abstracts an earlier allocation.

## Concrete pre-state

S(p) = (Allocated, a₁). H(a₁) = (Allocated, a₂, Owned, none) and H(a₂) = (Allocated, 7, Owned, none), with distinct a₁ and a₂.

## Premises

p points to allocated a₁ with defined value a₂ and Owned/no-borrow attributes. G(main::bb3) maps to the return block. For dropSeq, a₂ ∈ dom(H) gives the recursive case at a₁. At a₂, 7 ∉ dom(H), giving the scalar leaf case.

## Concrete transition

(main::bb2, drop(p, main::bb3), H × S) → (main::bb3, return, dropSeq(a₁, H) × S[p ↦ (Freed, ⊥)]).

## Concrete post-state

Both a₁ and a₂ are (Freed, ⊥, none, none). p is (Freed, ⊥). Applying dropSeq again at a₁ takes the unchanged case.

The Freed stack pair invalidates p. The separate heap operation dropSeq deallocates the selected owned chain. Lemma A.1 (p. 44) uses Assumption A.1 to exclude surviving safe edges into this chain at a reachable safe drop. Raw aliases may survive with unchanged addresses. In Lemma A.14 (pp. 65–67), Table 12’s H_drop gives p the abstract FREED label and widens potentially affected heap-dependent aliases.

## Official Rust documentation

- Dropping a value recursively drops its owned fields as dictated by its type. [Rust Reference · Destructors](https://doc.rust-lang.org/reference/destructors.html)
- A Box owns its allocation and releases it on destruction. [Box · Ownership and destruction](https://doc.rust-lang.org/std/boxed/struct.Box.html)

## Reproduction

Follow the [common reproduction setup](../README.md#reproduction-setup) to set `CQPL_PREFIX` and `OUT`. From the repository root:

```bash
python3 concrete_semantics/reproduce.py --rule DrpOwn --prefix "$CQPL_PREFIX" --output "$OUT"
```

Compilation and static extraction only. The driver does not run the Rust subject. [Provenance](provenance.json) and the [extraction log](extraction.log) record the actual commands and evidence.
