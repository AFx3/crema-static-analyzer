# CallFFI

## Rule

Project an admissible foreign effect and resume with its result. The revised manuscript (§4.3, Fig. 3, p. 13) defines [CallFFI](rule.tex).

## Rust example

Rust transfers a raw pointer to C. C stores 9 at that address and returns the integer 3.

## MIR correspondence

Formal state instantiation. These are instructions in the compiler dumps of the runtime MIR phase acquired by CREMA. The relevant CREMA block records are in [crema-blocks.json](mir/crema-blocks.json).

- [main.mir](mir/main.mir) · main::bb2
  `_3 = store_value(copy _2) -> [return: bb3, unwind unreachable];`

_2 supplies the actual address a, _3 is p, and main::bb3 is ℓ′. The C source and Clang IR show the pointee write and integer return. The foreign function has its own temporaries and touches no Rust stack cell. The formal destination-state premise is instantiated separately from the MIR call target.

The [native source](native/store.c), [Cargo link setup](build.rs), [CREMA FFI declarations](mir/ffi_functions.json) and [Clang IR supplied to SVF](mir/ffi.ll) are separate from the Rust MIR. The C denotation used below is an assumption witnessed by the source store and return.

## Concrete pre-state

H = {a ↦ (Allocated, 7, Raw, none)}. S has _2 ↦ (Allocated, a) and p ↦ (Allocated, 0). The preceding into_raw illustrates the Raw attribute.

## Premises

Take the denotational result (H′, 3) with H′(a) = (Allocated, 9, Raw, none). 3 ≠ ⊥, H″ is H′ restricted to dom(H) = {a}, and S(p) has state Allocated. G(main::bb3) supplies the continuation. For the sole original address a, the allocated, defined Raw/no-borrow form is preserved. The antecedent for preserving all other kinds of original cell is false for a.

## Concrete transition

(main::bb2, p ← ffi_call(store_value, [a], main::bb3), H × S) → (main::bb3, continuation, H″ × S[p ↦ (Allocated, 3)]).

## Concrete post-state

Only H″(a) and S(p) differ from the input. The modeled stack assignment is performed by the rule after the foreign call. The restriction would discard fresh addresses in H′ outside dom(H).

## Official Rust documentation

- An extern block declares the foreign signature and its ABI. [Rust Reference · External blocks](https://doc.rust-lang.org/reference/items/external-blocks.html)
- An unsafe foreign call must meet the callee’s pointer and ABI requirements. [Rustonomicon · FFI](https://doc.rust-lang.org/nomicon/ffi.html)

## Reproduction

Follow the [common reproduction setup](../README.md#reproduction-setup) to set `CQPL_PREFIX` and `OUT`. From the repository root:

```bash
python3 concrete_semantics/reproduce.py --rule CallFFI --prefix "$CQPL_PREFIX" --output "$OUT"
```

Compilation and static extraction only. The driver does not run the Rust subject. [Provenance](provenance.json) and the [extraction log](extraction.log) record the actual commands and evidence.
