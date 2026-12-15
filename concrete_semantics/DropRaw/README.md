# DropRaw

## Rule

Discard the modeled raw-pointer binding while retaining its allocation. The revised manuscript (§4.3, Fig. 6, p. 15) defines [DropRaw](rule.tex).

## Rust example

The raw pointer returned by Box::into_raw is passed to std::mem::drop.

## MIR correspondence

Formal state instantiation. These are instructions in the compiler dumps of the runtime MIR phase acquired by CREMA. The relevant CREMA block records are in [crema-blocks.json](mir/crema-blocks.json).

- [main.mir](mir/main.mir) · main::bb2
  `_3 = std::mem::drop::<*mut i32>(copy _1) -> [return: bb3, unwind continue];`

_1 is p′, _3 is the unit-result place p, and main::bb3 is the continuation. MIR copies _1 because raw pointers implement Copy. The paper frees the modeled binding in this rule. The MIR does not invalidate the original Rust pointer variable.

## Concrete pre-state

S(p′) = (Allocated, a), S(p) = (Uninitialized, ⊥). H(a) = (Allocated, 7, Raw, none).

## Premises

The preceding into_raw supplies the address and the allocated, defined Raw/no-borrow cell. G(main::bb3) maps to return.

## Concrete transition

(bb2, p ← mem::drop(p′, bb3), H × S) → (bb3, return, H × S[p′ ↦ (Freed, ⊥), p ↦ (Uninitialized, ⊥)]).

## Concrete post-state

The modeled pointer local is cleared, the result place has the paper’s uninitialized unit representation, and a remains allocated Raw with payload 7.

The update invalidates only the selected binding p′. Any other pointer copy and the Raw heap allocation are preserved in this step.

## Official Rust documentation

- Dropping a Copy argument drops only the copy passed to the function. [std::mem::drop](https://doc.rust-lang.org/std/mem/fn.drop.html)
- The raw pointer alone does not provide automatic reclamation. [Box::into_raw](https://doc.rust-lang.org/std/boxed/struct.Box.html#method.into_raw)

## Reproduction

Follow the [common reproduction setup](../README.md#reproduction-setup) to set `CQPL_PREFIX` and `OUT`. From the repository root:

```bash
python3 concrete_semantics/reproduce.py --rule DropRaw --prefix "$CQPL_PREFIX" --output "$OUT"
```

Compilation and static extraction only. The driver does not run the Rust subject. [Provenance](provenance.json) and the [extraction log](extraction.log) record the actual commands and evidence.
