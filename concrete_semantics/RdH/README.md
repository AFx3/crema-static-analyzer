# RdH

## Rule

Read the defined payload of an allocated owned heap cell. The revised manuscript (§4.3, Fig. 5, p. 14) defines [RdH](rule.tex).

## Rust example

The example reads an integer through a live Box.

## MIR correspondence

Source-level illustration. These are instructions in the compiler dumps of the runtime MIR phase acquired by CREMA. The relevant CREMA block records are in [crema-blocks.json](mir/crema-blocks.json).

- [main.mir](mir/main.mir) · main::bb3
  `_2 = copy (*_3);`

_2 is p. The raw-typed _3 is the runtime MIR projection of the Box pointer in _1. The core p′ denotes that owning access. Rustc’s internal pointer lowering does not amount to an into_raw call or a change to Raw ownership.

## Concrete pre-state

S(p) = (Uninitialized, ⊥) and S(p′) = (Allocated, a). H(a) = (Allocated, 7, Owned, none).

## Premises

The destination’s state is allowed, the projected pointer denotes a, and a is allocated, Owned, unborrowed in the core attributes, and has defined payload 7.

## Concrete transition

(bb3, p ← *p′, H × S) → H × S[p ↦ (Allocated, 7)].

## Concrete post-state

H and the owning place are preserved. p receives 7 before the later drop terminator.

## Official Rust documentation

- Box dereference yields the pointee place. [Rust Reference · Dereference operator](https://doc.rust-lang.org/reference/expressions/operator-expr.html#the-dereference-operator)
- The Box remains responsible for its allocation. [Box](https://doc.rust-lang.org/std/boxed/struct.Box.html)

## Reproduction

Follow the [common reproduction setup](../README.md#reproduction-setup) to set `CQPL_PREFIX` and `OUT`. From the repository root:

```bash
python3 concrete_semantics/reproduce.py --rule RdH --prefix "$CQPL_PREFIX" --output "$OUT"
```

Compilation and static extraction only. The driver does not run the Rust subject. [Provenance](provenance.json) and the [extraction log](extraction.log) record the actual commands and evidence.
