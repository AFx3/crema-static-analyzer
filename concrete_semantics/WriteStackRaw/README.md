# WriteStackRaw

## Rule

Initialize an uninitialized stack payload through its address. The revised manuscript (§4.3, Fig. 7, p. 16) defines [WriteStackRaw](rule.tex).

## Rust example

MaybeUninit provides storage for an i32 payload without first creating an initialized i32. The code writes through as_mut_ptr.

## MIR correspondence

Source-level illustration with payload projection. These are instructions in the compiler dumps of the runtime MIR phase acquired by CREMA. The relevant CREMA block records are in [crema-blocks.json](mir/crema-blocks.json).

- [main.mir](mir/main.mir) · main::bb3
  `(*_2) = const 9_i32;`

p is _2 and p′ denotes the projected i32 payload of storage _1. The wrapper value is a valid MaybeUninit, while its contained i32 is uninitialized. The flat core stack binding represents the payload alone.

## Concrete pre-state

H = ∅. S(p) = (Allocated, p′) and S(p′) = (Uninitialized, ⊥).

## Premises

The pointer denotes the payload slot and the slot has exactly the required Uninitialized/⊥ state. The literal evaluates to 9. There is no read of the prior integer payload.

## Concrete transition

(bb3, *p ← 9, H × S) → H × S[p′ ↦ (Allocated, 9)].

## Concrete post-state

The payload slot becomes allocated with value 9. The pointer local and heap are preserved.

## Official Rust documentation

- The method returns the address of the payload, which must be initialized before reading. [MaybeUninit::as_mut_ptr](https://doc.rust-lang.org/std/mem/union.MaybeUninit.html#method.as_mut_ptr)
- The assignment stores the evaluated right-hand operand. [Rust Reference · Assignment expressions](https://doc.rust-lang.org/reference/expressions/operator-expr.html#assignment-expressions)

## Reproduction

Follow the [common reproduction setup](../README.md#reproduction-setup) to set `CQPL_PREFIX` and `OUT`. From the repository root:

```bash
python3 concrete_semantics/reproduce.py --rule WriteStackRaw --prefix "$CQPL_PREFIX" --output "$OUT"
```

Compilation and static extraction only. The driver does not run the Rust subject. [Provenance](provenance.json) and the [extraction log](extraction.log) record the actual commands and evidence.
