# Seq

## Rule

Step the leading statement of a block and retain its suffix. The revised manuscript (§4.3, Fig. 5, p. 14) defines [Seq](rule.tex).

## Rust example

Two literal values feed a tuple expression. Their compiler-emitted assignments are consecutive in bb0.

## MIR correspondence

Source-level illustration. These are instructions in the compiler dumps of the runtime MIR phase acquired by CREMA. The relevant CREMA block records are in [crema-blocks.json](mir/crema-blocks.json).

- [main.mir](mir/main.mir) · main::bb0
  `_2 = const 3_i32;`
- [main.mir](mir/main.mir) · main::bb0
  `_3 = const 7_i32;`

The _2 assignment is s and the _3 assignment begins s⃗. The tuple construction remains in the suffix as surrounding MIR. The demonstrated Seq step needs no translation of the tuple rvalue.

## Concrete pre-state

H = ∅. S(_2) = S(_3) = (Uninitialized, ⊥).

## Premises

WriteStack applies to _2 because its state is Uninitialized and literal evaluation yields 3, giving c′ = H × S[_2 ↦ (Allocated, 3)]. This instantiates Seq’s statement-step premise.

## Concrete transition

(bb0, s . s⃗ . t, H × S) → (bb0, s⃗ . t, c′).

## Concrete post-state

Control stays in bb0 at the _3 assignment. Only _2 holds the new value. The step has yet to initialize _3.

## Official Rust documentation

- A block executes statements in sequence. [Rust Reference · Block expressions](https://doc.rust-lang.org/reference/expressions/block-expr.html)
- A block contains a statement list followed by a terminator. [Rust Compiler Development Guide · MIR](https://rustc-dev-guide.rust-lang.org/mir/index.html)

## Reproduction

Follow the [common reproduction setup](../README.md#reproduction-setup) to set `CQPL_PREFIX` and `OUT`. From the repository root:

```bash
python3 concrete_semantics/reproduce.py --rule Seq --prefix "$CQPL_PREFIX" --output "$OUT"
```

Compilation and static extraction only. The driver does not run the Rust subject. [Provenance](provenance.json) and the [extraction log](extraction.log) record the actual commands and evidence.
