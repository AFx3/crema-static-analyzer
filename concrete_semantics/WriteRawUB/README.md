# WriteRawUB

## Rule

Fault on a raw write to a missing or freed cell. The revised manuscript (§4.3, Fig. 7, p. 16) defines [WriteRawUB](rule.tex).

## Rust example

Compilation-only. The source drops a reconstructed Box and then writes through the saved raw pointer.

## MIR correspondence

Source-level fault illustration. These are instructions in the compiler dumps of the runtime MIR phase acquired by CREMA. The relevant CREMA block records are in [crema-blocks.json](mir/crema-blocks.json).

- [main.mir](mir/main.mir) · main::bb5
  `(*_1) = const 9_i32;`

_1 is p, and the literal is e. The prior Rust drop motivates the freed-cell case, with a symbolic tombstone in the model.

## Concrete pre-state

S(p) = (Allocated, a), H(a) = (Freed, ⊥, none, none).

## Premises

The pointer local is allocated and identifies a. The second alternative holds since H(a) has state Freed, with payload and attributes instantiated as ⊥, none, none. Another permissible formal instance has a ∉ dom(H). The rule has no premise requiring evaluation of the right-hand expression.

## Concrete transition

(bb5, *p ← 9, H × S) → (bb5, UB, H × S).

## Concrete post-state

The write does not update the cell in this fault configuration. The original heap and stack are retained, and the example makes no claim about actual process termination.

## Official Rust documentation

- A store through a dangling pointer violates the relevant access conditions. [Rust Reference · Undefined behavior](https://doc.rust-lang.org/reference/behavior-considered-undefined.html)
- Dropping the resulting Box releases the allocation. [Box::from_raw](https://doc.rust-lang.org/std/boxed/struct.Box.html#method.from_raw)

## Reproduction

Follow the [common reproduction setup](../README.md#reproduction-setup) to set `CQPL_PREFIX` and `OUT`. From the repository root:

```bash
python3 concrete_semantics/reproduce.py --rule WriteRawUB --prefix "$CQPL_PREFIX" --output "$OUT"
```

Compilation and static extraction only. The driver does not run the Rust subject. [Provenance](provenance.json) and the [extraction log](extraction.log) record the actual commands and evidence.
