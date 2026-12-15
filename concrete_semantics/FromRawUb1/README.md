# FromRawUb1

## Rule

Reject a pointer without a suitable outer Raw cell. The revised manuscript (§4.3, Fig. 6, p. 15) defines [FromRawUb1](rule.tex).

## Rust example

Compilation-only. A null pointer is supplied to Box::from_raw.

## MIR correspondence

Source-level fault illustration. These are instructions in the compiler dumps of the runtime MIR phase acquired by CREMA. The relevant CREMA block records are in [crema-blocks.json](mir/crema-blocks.json).

- [main.mir](mir/main.mir) · main::bb1
  `_2 = std::boxed::Box::<i32>::from_raw(copy _1) -> [return: bb2, unwind continue];`

_1 is p′, _2 is p, and main::bb2 names the displayed normal successor. Use symbolic a for the invalid target. The UB transition does not use the normal edge.

## Concrete pre-state

H = ∅, S(p′) = (Allocated, a), and S(p) = (Uninitialized, ⊥). a is outside dom(H).

## Premises

The source local has the required initialized address and the first disjunct a ∉ dom(H) holds. The other disjunct covers an existing outer cell that cannot match the rule’s allocated, defined, Raw/no-borrow integer-or-address pattern.

## Concrete transition

(bb1, p ← from_raw(p′, bb2), H × S) → (bb1, UB, H × S).

## Concrete post-state

The original memory is retained and p receives no result. The unsafe source violates the library contract. The formal fault describes no particular process outcome.

## Official Rust documentation

- Only a pointer that meets the allocation and layout safety conditions can be adopted by a Box. [Box::from_raw](https://doc.rust-lang.org/std/boxed/struct.Box.html#method.from_raw)

## Reproduction

Follow the [common reproduction setup](../README.md#reproduction-setup) to set `CQPL_PREFIX` and `OUT`. From the repository root:

```bash
python3 concrete_semantics/reproduce.py --rule FromRawUb1 --prefix "$CQPL_PREFIX" --output "$OUT"
```

Compilation and static extraction only. The driver does not run the Rust subject. [Provenance](provenance.json) and the [extraction log](extraction.log) record the actual commands and evidence.
