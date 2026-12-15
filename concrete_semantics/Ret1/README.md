# Ret1

## Rule

Return to a suspended caller and copy the return cell. The revised manuscript (§4.3, Fig. 3, p. 13) defines [Ret1](rule.tex).

## Rust example

The identity function explicitly returns its integer parameter.

## MIR correspondence

Source-level illustration. These are instructions in the compiler dumps of the runtime MIR phase acquired by CREMA. The relevant CREMA block records are in [crema-blocks.json](mir/crema-blocks.json).

- [identity.mir](mir/identity.mir) · identity::bb0
  `_0 = copy _1;`
- [identity.mir](mir/identity.mir) · identity::bb0
  `return;`
- [main.mir](mir/main.mir) · main::bb0
  `_1 = identity(const 7_i32) -> [return: bb1, unwind continue];`

The selected return is identity::bb0. Its _0 is v₀, the suspended main::bb1 is ℓ′ and the caller’s _1 is p. The caller’s own return would use Ret2.

## Concrete pre-state

H = ∅. S_total = S_called · main::bb1 · p · S. S_called has v₀ ↦ (Allocated, 7) after its preceding assignment and contains the formal argument. The suspended S has p ↦ (Uninitialized, ⊥).

## Premises

S_called has no occurrence of the main::bb1 marker. G(main::bb1) yields the continuation of the displayed call.

## Concrete transition

(identity::bb0, return, H × S_total) → (main::bb1, caller continuation, H × S[p ↦ S_called(v₀)]).

## Concrete post-state

The callee frame and both markers have been popped. The caller has p ↦ (Allocated, 7), with the rest of S and H preserved.

The call and return markers delimit frame cleanup in the model. Popping the callee frame removes its local bindings from this stack representation.

## Official Rust documentation

- A return writes the designated result and transfers control from the current activation to the caller. [Rust Reference · Return expressions](https://doc.rust-lang.org/reference/expressions/return-expr.html)

## Reproduction

Follow the [common reproduction setup](../README.md#reproduction-setup) to set `CQPL_PREFIX` and `OUT`. From the repository root:

```bash
python3 concrete_semantics/reproduce.py --rule Ret1 --prefix "$CQPL_PREFIX" --output "$OUT"
```

Compilation and static extraction only. The driver does not run the Rust subject. [Provenance](provenance.json) and the [extraction log](extraction.log) record the actual commands and evidence.
