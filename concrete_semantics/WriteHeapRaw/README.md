# WriteHeapRaw

## Rule

Update a live raw heap cell without changing its tags. The revised manuscript (§4.3, Fig. 7, p. 16) defines [WriteHeapRaw](rule.tex).

## Rust example

The code writes through a pointer returned by Box::into_raw, then restores ownership.

## MIR correspondence

Source-level illustration. These are instructions in the compiler dumps of the runtime MIR phase acquired by CREMA. The relevant CREMA block records are in [crema-blocks.json](mir/crema-blocks.json).

- [main.mir](mir/main.mir) · main::bb5
  `(*_1) = const 9_i32;`

_1 is p and the literal 9 is e. The later from_raw terminator does not participate in this write step.

## Concrete pre-state

S(p) = (Allocated, a), H(a) = (Allocated, 7, Raw, none).

## Premises

Evaluation yields 9. The source local denotes a and H(a) is an allocated Raw cell with borrow kind none in this example. The printed premise uses an arbitrary bkind and the conclusion carries the same bkind forward.

## Concrete transition

(bb5, *p ← 9, H × S) → H[a ↦ (Allocated, 9, Raw, none)] × S.

## Concrete post-state

The payload is 9. The state, ownership and borrow kind are preserved, as are all stack bindings.

## Official Rust documentation

- The raw pointer addresses the still-live Box allocation. [Box::into_raw](https://doc.rust-lang.org/std/boxed/struct.Box.html#method.into_raw)
- The pointer must be valid for a write of the corresponding type and size. [std::ptr · Safety](https://doc.rust-lang.org/std/ptr/index.html#safety)

## Reproduction

Follow the [common reproduction setup](../README.md#reproduction-setup) to set `CQPL_PREFIX` and `OUT`. From the repository root:

```bash
python3 concrete_semantics/reproduce.py --rule WriteHeapRaw --prefix "$CQPL_PREFIX" --output "$OUT"
```

Compilation and static extraction only. The driver does not run the Rust subject. [Provenance](provenance.json) and the [extraction log](extraction.log) record the actual commands and evidence.
