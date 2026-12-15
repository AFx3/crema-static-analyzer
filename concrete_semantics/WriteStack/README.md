# WriteStack

## Rule

Assign a value to an allowed stack cell. The revised manuscript (§4.3, Fig. 7, p. 16) defines [WriteStack](rule.tex).

## Rust example

The source initializes an integer local and uses its value. Rustc forwards the constant to the copy’s local in the runtime body.

## MIR correspondence

Source-level illustration. These are instructions in the compiler dumps of the runtime MIR phase acquired by CREMA. The relevant CREMA block records are in [crema-blocks.json](mir/crema-blocks.json).

- [main.mir](mir/main.mir) · main::bb0
  `_1 = const 7_i32;`

p is _1 in the displayed runtime assignment, with e = const 7_i32. The source variable value is annotated as constant 7 in that dump. The NLL dump also preserves the source-level initialization of value.

## Concrete pre-state

H = ∅. S(p) = (Uninitialized, ⊥).

## Premises

The destination is in an allowed state and expression evaluation is defined with result 7. The Allocated destination alternative would replace its old payload by the same rule.

## Concrete transition

(bb0, p ← 7, H × S) → H × S[p ↦ (Allocated, 7)].

## Concrete post-state

Only p changes. The common stack state is unchanged elsewhere and H remains empty.

## Official Rust documentation

- An assignment writes the evaluated right-hand value to the destination place. [Rust Reference · Assignment expressions](https://doc.rust-lang.org/reference/expressions/operator-expr.html#assignment-expressions)

## Reproduction

Follow the [common reproduction setup](../README.md#reproduction-setup) to set `CQPL_PREFIX` and `OUT`. From the repository root:

```bash
python3 concrete_semantics/reproduce.py --rule WriteStack --prefix "$CQPL_PREFIX" --output "$OUT"
```

Compilation and static extraction only. The driver does not run the Rust subject. [Provenance](provenance.json) and the [extraction log](extraction.log) record the actual commands and evidence.
