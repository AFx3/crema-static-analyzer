# SwitchInt

## Rule

Select a successor from the evaluated discriminant. The revised manuscript (§4.3, Fig. 5, p. 14) defines [SwitchInt](rule.tex).

## Rust example

The caller passes false to a function with a two-armed if expression.

## MIR correspondence

Source-level illustration. These are instructions in the compiler dumps of the runtime MIR phase acquired by CREMA. The relevant CREMA block records are in [crema-blocks.json](mir/crema-blocks.json).

- [choose.mir](mir/choose.mir) · choose::bb0
  `switchInt(copy _1) -> [0: bb2, otherwise: bb1];`

The Boolean operand _1 is mapped to the integer encoding 0 for false and 1 for true. Use the core vector [choose::bb2, choose::bb1] for this example. In the actual MIR only the value 0 is listed explicitly and all remaining values select the otherwise target. General MIR switches can map sparse values to labels.

## Concrete pre-state

H = ∅. S(_1) = (Allocated, 0) in the core encoding.

## Premises

Operand evaluation yields z = 0. With n = 1, z ≤ n selects the first element, ℓ₀ = choose::bb2. G maps that label to its assignment and goto.

## Concrete transition

(choose::bb0, SwitchInt(_1, [choose::bb2, choose::bb1]), H × S) → (choose::bb2, false-arm body, H × S).

## Concrete post-state

Memory is preserved until the selected block executes its assignment.

## Official Rust documentation

- The Boolean condition determines the executed branch. [Rust Reference · If expressions](https://doc.rust-lang.org/reference/expressions/if-expr.html)
- MIR control-flow terminators encode branch targets. [Rust Compiler Development Guide · MIR](https://rustc-dev-guide.rust-lang.org/mir/index.html)

## Reproduction

Follow the [common reproduction setup](../README.md#reproduction-setup) to set `CQPL_PREFIX` and `OUT`. From the repository root:

```bash
python3 concrete_semantics/reproduce.py --rule SwitchInt --prefix "$CQPL_PREFIX" --output "$OUT"
```

Compilation and static extraction only. The driver does not run the Rust subject. [Provenance](provenance.json) and the [extraction log](extraction.log) record the actual commands and evidence.
