# IntoRaw

## Rule

Suspend ownership while preserving the address. The revised manuscript (§4.3, Fig. 6, p. 15) defines [IntoRaw](rule.tex).

## Rust example

A Box owner is consumed and the returned raw pointer is retained.

## MIR correspondence

Source-level illustration. These are instructions in the compiler dumps of the runtime MIR phase acquired by CREMA. The relevant CREMA block records are in [crema-blocks.json](mir/crema-blocks.json).

- [main.mir](mir/main.mir) · main::bb1
  `_2 = std::boxed::Box::<i32>::into_raw(move _1) -> [return: bb2, unwind continue];`

_1 is p′, _2 is p, and main::bb2 is ℓ′. The normal call edge represents the core continuation.

## Concrete pre-state

S(p′) = (Allocated, a) and S(p) = (Uninitialized, ⊥). H(a) = (Allocated, 7, Owned, none).

## Premises

The source local points to a and a contains a defined Owned/no-borrow payload. H′ changes a’s ownership to Raw. S′ clears p′ and writes a to p. G(main::bb2) gives the return block.

## Concrete transition

(bb1, p ← into_raw(move p′, bb2), H × S) → (bb2, return, H′ × S′).

## Concrete post-state

H′(a) = (Allocated, 7, Raw, none). S′(p′) = (Freed, ⊥) and S′(p) = (Allocated, a). Address a and its payload are preserved.

The Freed source pair invalidates the modeled binding. The allocation remains live at a under the Raw tag.

## Official Rust documentation

- The function consumes its Box and yields its pointer while leaving the allocation for the caller to manage. [Box::into_raw](https://doc.rust-lang.org/std/boxed/struct.Box.html#method.into_raw)

## Reproduction

Follow the [common reproduction setup](../README.md#reproduction-setup) to set `CQPL_PREFIX` and `OUT`. From the repository root:

```bash
python3 concrete_semantics/reproduce.py --rule IntoRaw --prefix "$CQPL_PREFIX" --output "$OUT"
```

Compilation and static extraction only. The driver does not run the Rust subject. [Provenance](provenance.json) and the [extraction log](extraction.log) record the actual commands and evidence.
