# Call

## Rule

Bind actuals to a callee frame and transfer control. The revised manuscript (§4.3, Fig. 3, p. 13) defines [Call](rule.tex).

## Rust example

The caller passes the integer 7 to an identity function.

## MIR correspondence

Source-level illustration. These are instructions in the compiler dumps of the runtime MIR phase acquired by CREMA. The relevant CREMA block records are in [crema-blocks.json](mir/crema-blocks.json).

- [main.mir](mir/main.mir) · main::bb0
  `_1 = identity(const 7_i32) -> [return: bb1, unwind continue];`
- [identity.mir](mir/identity.mir) · identity::bb0
  `_0 = copy _1;`

In the caller, _1 is p, F is identity, the actual is 7, and the normal resume marker is main::bb1. In identity, _0 is v₀ and _1 is formal v₁. Block names are qualified by function. The core retains the normal destination of the MIR call and abstracts its unwind edge.

## Concrete pre-state

H = ∅. The caller stack S contains p ↦ (Uninitialized, ⊥).

## Premises

P(identity) supplies [v₀, v₁], entry identity::bb0 and its CFG. G maps bb0 to the displayed body. Operand evaluation yields [7] and 7 ∈ ℤ. The frame S′ has v₀ ↦ (Allocated, ⊥) followed by the formal binding v₁ ↦ 7 in the figure’s notation.

## Concrete transition

(main::bb0, p ← call(identity, [7], main::bb1), H × S) → (identity::bb0, callee body, H × (S′ · main::bb1 · p · S)).

## Concrete post-state

The callee frame is above the return-block marker and the destination marker. The caller stack below those markers and H are preserved.

## Official Rust documentation

- A call supplies the values of its argument operands to the called function. [Rust Reference · Call expressions](https://doc.rust-lang.org/reference/expressions/call-expr.html)

## Reproduction

Follow the [common reproduction setup](../README.md#reproduction-setup) to set `CQPL_PREFIX` and `OUT`. From the repository root:

```bash
python3 concrete_semantics/reproduce.py --rule Call --prefix "$CQPL_PREFIX" --output "$OUT"
```

Compilation and static extraction only. The driver does not run the Rust subject. [Provenance](provenance.json) and the [extraction log](extraction.log) record the actual commands and evidence.
