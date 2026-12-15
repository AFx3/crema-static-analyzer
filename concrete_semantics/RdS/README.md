# RdS

## Rule

Apply the paper’s stack-indirection rule. The revised manuscript (§4.3, Fig. 5, p. 14) defines [RdS](rule.tex).

## Rust example

A reference points to an initialized stack integer and is dereferenced.

## MIR correspondence

Source-level illustration. The [runtime MIR](mir/main.mir) and the corroborating
[CREMA block record](mir/crema-blocks.json) show the stack read.

- `main::bb0` · `_3 = copy (*_2);`

The destination `p` is `_3`, the reference `p′` is `_2`, and the referenced
stack local `p″` is `_1`. Both plain MIR and the rule load the integer stored
in the referenced local. In §4.2, place evaluation `pe` yields that stored
value, while `loc` gives the location. [RdH](../RdH/README.md) makes the
corresponding value read from an owned heap cell.

## Concrete pre-state

H = ∅. S(p) = (Uninitialized, ⊥), S(p′) = (Allocated, p″), and S(p″) = (Allocated, 7).

## Premises

The destination state is in {Uninitialized, Allocated}. The reference local is initialized to p″ and the referenced local is allocated with defined payload 7.

## Concrete transition

(bb0, p ← *p′, H × S) → H × S[p ↦ (Allocated, 7)].

## Concrete post-state

Only `p` changes. Its new payload is the integer 7, and both the reference
and the referenced local are unchanged. Invariant 1 of Def. A.2 holds for
the allocated destination and all heap invariants are preserved.

**Abstract correspondence.** Defs. A.21–A.22 and Lemma A.11 represent the
value read by place evaluation. Def. A.25 forwards that result to the
rvalue (Lemma A.12), and Def. A.26, Table 12 and the local-assignment case
of Lemma A.14 update the destination with its abstract representation. In
this example, Def. A.13 can represent the stack address in the source
reference by top, so the abstract dereference can also yield top even
though the concrete result is the integer 7.

## Official Rust documentation

- Dereferencing a reference denotes the pointed-to place, whose value may be copied in value position. [Rust Reference · Dereference operator](https://doc.rust-lang.org/reference/expressions/operator-expr.html#the-dereference-operator)

## Reproduction

Follow the [common reproduction setup](../README.md#reproduction-setup) to set `CQPL_PREFIX` and `OUT`. From the repository root:

```bash
python3 concrete_semantics/reproduce.py --rule RdS --prefix "$CQPL_PREFIX" --output "$OUT"
```

Compilation and static extraction only. The driver does not run the Rust subject. [Provenance](provenance.json) and the [extraction log](extraction.log) record the actual commands and evidence.
