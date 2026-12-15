# CallFFIUB

## Rule

Reject a change outside the formal foreign heap contract. The revised manuscript (§4.3, Fig. 3, p. 13) defines [CallFFIUB](rule.tex).

## Rust example

A mutable raw pointer derived from a still-owned Box is passed to the same C store function.

## MIR correspondence

Formal state instantiation. These are instructions in the compiler dumps of the runtime MIR phase acquired by CREMA. The relevant CREMA block records are in [crema-blocks.json](mir/crema-blocks.json).

- [main.mir](mir/main.mir) · main::bb1
  `_3 = store_value(copy _2) -> [return: bb2, unwind unreachable];`

_2 supplies a, _3 is p, and main::bb2 is the normal successor at the MIR level. The raw pointer type does not by itself suspend Box ownership in the model. The projected effect below violates the paper’s permission on an Owned cell. For the supplied Rust/C operation, an in-bounds write through the live, exclusively derived pointer can be permitted by Rust/C.

The [native source](native/store.c), [Cargo link setup](build.rs), [CREMA FFI declarations](mir/ffi_functions.json) and [Clang IR supplied to SVF](mir/ffi.ll) are separate from the Rust MIR. The C denotation used below is an assumption witnessed by the source store and return.

## Concrete pre-state

H = {a ↦ (Allocated, 7, Owned, none)}. S has _2 ↦ (Allocated, a) and p ↦ (Allocated, 0). The Box remains in scope.

## Premises

The assumed foreign result is (H′, 3), so the return-bottom disjunct is false. The projection H″ = H′ restricted to {a} has a ↦ (Allocated, 9, Owned, none). Original a is not an allocated, defined Raw/no-borrow cell, and H″(a) ≠ H(a). This is the second alternative within the address witness disjunction. C does not touch the Rust stack.

## Concrete transition

(main::bb1, p ← ffi_call(store_value, [a], main::bb2), H × S) → (main::bb1, UB, H × S).

## Concrete post-state

The fault retains the original a ↦ (Allocated, 7, Owned, none) and S, including the original p. The projected write and result are discarded by the rule. The fault is in the formal model.

## Official Rust documentation

- The C ABI declaration gives the binary-level call interface. [Rust Reference · External blocks](https://doc.rust-lang.org/reference/items/external-blocks.html)
- Rust’s pointer-access conditions govern the real source operation. [Rust Reference · Undefined behavior](https://doc.rust-lang.org/reference/behavior-considered-undefined.html)

## Reproduction

Follow the [common reproduction setup](../README.md#reproduction-setup) to set `CQPL_PREFIX` and `OUT`. From the repository root:

```bash
python3 concrete_semantics/reproduce.py --rule CallFFIUB --prefix "$CQPL_PREFIX" --output "$OUT"
```

Compilation and static extraction only. The driver does not run the Rust subject. [Provenance](provenance.json) and the [extraction log](extraction.log) record the actual commands and evidence.
