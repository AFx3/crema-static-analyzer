# New

## Rule

Initialize a fresh, owned heap cell. The revised manuscript (§4.3, Fig. 4, p. 14) defines [New](rule.tex).

## Rust example

Box::new takes a nonzero-sized integer value and produces a Box.

## MIR correspondence

Source-level illustration. These are instructions in the compiler dumps of the runtime MIR phase acquired by CREMA. The relevant CREMA block records are in [crema-blocks.json](mir/crema-blocks.json).

- [main.mir](mir/main.mir) · main::bb0
  `_1 = std::boxed::Box::<i32>::new(const 7_i32) -> [return: bb1, unwind continue];`

_1 is destination p and the operand o is const 7_i32. Collapse the library call to new(7, main::bb1), omitting its unwind edge.

## Concrete pre-state

H = ∅ and S(p) = (Uninitialized, ⊥). Choose symbolic fresh address a.

## Premises

Operand evaluation yields the integer z = 7. The fresh a is absent from dom(H). G(main::bb1) gives the displayed drop block as continuation.

## Concrete transition

(main::bb0, p ← new(7, main::bb1), H × S) → (main::bb1, continuation, H[a ↦ (Allocated, 7, Owned, none)] × S[p ↦ (Allocated, a)]).

## Concrete post-state

The only new heap entry is a and the destination local holds a. The later drop is a separate transition.

## Official Rust documentation

- Box::new places its nonzero-sized argument in a heap allocation. [Box::new](https://doc.rust-lang.org/std/boxed/struct.Box.html#method.new)

## Reproduction

Follow the [common reproduction setup](../README.md#reproduction-setup) to set `CQPL_PREFIX` and `OUT`. From the repository root:

```bash
python3 concrete_semantics/reproduce.py --rule New --prefix "$CQPL_PREFIX" --output "$OUT"
```

Compilation and static extraction only. The driver does not run the Rust subject. [Provenance](provenance.json) and the [extraction log](extraction.log) record the actual commands and evidence.
