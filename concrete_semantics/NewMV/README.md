# NewMV

## Rule

Transfer an existing modeled owner to the allocation destination. The revised manuscript (§4.3, Fig. 4, p. 14) defines [NewMV](rule.tex).

## Rust example

An inner Box is moved as the argument of a second Box::new.

## MIR correspondence

Formal state instantiation. These are instructions in the compiler dumps of the runtime MIR phase acquired by CREMA. The relevant CREMA block records are in [crema-blocks.json](mir/crema-blocks.json).

- [main.mir](mir/main.mir) · main::bb1
  `_2 = std::boxed::Box::<std::boxed::Box<i32>>::new(move _1) -> [return: bb2, unwind continue];`

The moved _1 is p′, _2 is p, and main::bb2 is ℓ′. The core rule follows the existing allocation through the ownership transfer. A real nested Box also allocates outer storage, which the conclusion of this rule abstracts away.

## Concrete pre-state

H = {a ↦ (Allocated, 7, Owned, none)}. S = {p′ ↦ (Allocated, a), p ↦ (Uninitialized, ⊥)} for the selected locals.

## Premises

The first call supplies the allocated non-bottom Owned/no-borrow cell a, p′ stores a, and G(main::bb2) supplies the continuation.

## Concrete transition

(main::bb1, p ← new(move p′, main::bb2), H × S) → (main::bb2, continuation, H × S[p′ ↦ (Freed, ⊥), p ↦ (Allocated, a)]).

## Concrete post-state

H is exactly H, including the payload 7. Only the two stack bindings are updated.

The Freed source pair invalidates the modeled binding. The rule preserves H and makes no update to physical stack storage.

## Official Rust documentation

- Box allocates storage for its argument. [Box::new](https://doc.rust-lang.org/std/boxed/struct.Box.html#method.new)
- A non-Copy value passed by value can be moved out of its place. [Rust Reference · Moved places](https://doc.rust-lang.org/reference/expressions.html#moved-and-copied-types)

## Reproduction

Follow the [common reproduction setup](../README.md#reproduction-setup) to set `CQPL_PREFIX` and `OUT`. From the repository root:

```bash
python3 concrete_semantics/reproduce.py --rule NewMV --prefix "$CQPL_PREFIX" --output "$OUT"
```

Compilation and static extraction only. The driver does not run the Rust subject. [Provenance](provenance.json) and the [extraction log](extraction.log) record the actual commands and evidence.
