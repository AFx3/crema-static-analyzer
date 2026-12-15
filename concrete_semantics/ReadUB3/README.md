# ReadUB3

## Rule

Fault on a freed source local or an undefined source value. The revised manuscript (§4.3, Fig. 7, p. 16) defines [ReadUB3](rule.tex).

## Rust example

The code dereferences a valid raw stack pointer. It illustrates the instruction shape while the fault premise is instantiated separately.

## MIR correspondence

Formal state instantiation. These are instructions in the compiler dumps of the runtime MIR phase acquired by CREMA. The relevant CREMA block records are in [crema-blocks.json](mir/crema-blocks.json).

- [main.mir](mir/main.mir) · main::bb1
  `_3 = copy (*_2);`

_2 is p′ and _3 is p. The actual raw pointer is initialized. No compiler bypass is used to introduce a moved or uninitialized pointer local.

## Concrete pre-state

Use H = ∅ and S(p′) = (Uninitialized, ⊥) for the formal configuration, with S(p) = (Uninitialized, ⊥).

## Premises

The source is present as a state/value pair, and its value is ⊥. This satisfies the value arm of the disjunction. Separately, a source state Freed suffices by the other arm. No pointee lookup is required by this rule.

Both uninitialized stack bindings contain ⊥ (Invariant 1) and the heap
invariants are vacuous. Assumption A.1 retains rustc's initialization
checks; using an unsafe dereference with a valid raw pointer in the
example does not bypass those checks or demonstrate this pre-state.

## Concrete transition

(bb1, p ← *p′, H × S) → (bb1, UB, H × S).

## Concrete post-state

The source remains uninitialized, the destination is unchanged and the heap stays empty. The faulty configuration is not established by the source example.

## Official Rust documentation

- Using invalid values or accessing invalid places is subject to Rust’s validity rules. [Rust Reference · Undefined behavior](https://doc.rust-lang.org/reference/behavior-considered-undefined.html)
- The compiler uses MIR for flow-sensitive checks, including borrow checking. [Rust Compiler Development Guide · MIR](https://rustc-dev-guide.rust-lang.org/mir/index.html)

## Reproduction

Follow the [common reproduction setup](../README.md#reproduction-setup) to set `CQPL_PREFIX` and `OUT`. From the repository root:

```bash
python3 concrete_semantics/reproduce.py --rule ReadUB3 --prefix "$CQPL_PREFIX" --output "$OUT"
```

Compilation and static extraction only. The driver does not run the Rust subject. [Provenance](provenance.json) and the [extraction log](extraction.log) record the actual commands and evidence.
