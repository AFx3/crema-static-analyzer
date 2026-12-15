# FromRawUb2

## Rule

Reject a missing or nonallocated inner target of a Raw cell. The revised manuscript (§4.3, Fig. 6, p. 15) defines [FromRawUb2](rule.tex).

## Rust example

The supplied nested-Box round trip is a valid illustration of the call shape. The faulty inner cell below is an independent formal configuration.

## MIR correspondence

Formal state instantiation. These are instructions in the compiler dumps of the runtime MIR phase acquired by CREMA. The relevant CREMA block records are in [crema-blocks.json](mir/crema-blocks.json).

- [main.mir](mir/main.mir) · main::bb3
  `_4 = std::boxed::Box::<std::boxed::Box<i32>>::from_raw(copy _3) -> [return: bb4, unwind continue];`

_3 is p′, _4 is p, and main::bb4 is the normal call successor. The example itself retains a live nested owner.

## Concrete pre-state

S(p′) = (Allocated, a), S(p) = (Uninitialized, ⊥). H(a) = (Allocated, x, Raw, none) with x ∈ Addr and H(x) = (Freed, ⊥, none, none).

## Premises

The rule permits any outer state in its Raw/no-borrow cell pattern, and Allocated is the chosen one. The address-valued x is present but its state is Freed, satisfying the second inner-target alternative. The alternative x ∉ dom(H) is independent.

The concrete pre-state satisfies Def. A.2: its uninitialized destination
and Freed heap cell have canonical contents, the Raw cell has allowed
attributes, and there are no safe or owned heap edges. Invariant 5 allows
the Raw payload to refer to the Freed inner cell. Assumption A.1 does not
validate unsafe ownership restoration; this is a mathematical example of
its fault check, not a Rust execution claim.

## Concrete transition

(bb3, p ← from_raw(p′, bb4), H × S) → (bb3, UB, H × S).

## Concrete post-state

Both cells and the stack are preserved in the fault. The existence of the MIR call supplies no evidence that the inner target is freed in the Rust example.

## Official Rust documentation

- The documented pointer-adoption contract supplies source context. The inner-target condition is from the paper. [Box::from_raw](https://doc.rust-lang.org/std/boxed/struct.Box.html#method.from_raw)

## Reproduction

Follow the [common reproduction setup](../README.md#reproduction-setup) to set `CQPL_PREFIX` and `OUT`. From the repository root:

```bash
python3 concrete_semantics/reproduce.py --rule FromRawUb2 --prefix "$CQPL_PREFIX" --output "$OUT"
```

Compilation and static extraction only. The driver does not run the Rust subject. [Provenance](provenance.json) and the [extraction log](extraction.log) record the actual commands and evidence.
