# DropErr

## Rule

Abort a formal drop with a missing or freed pointee. The revised manuscript (§4.3, Fig. 6, p. 15) defines [DropErr](rule.tex).

## Rust example

An ordinary scoped nested Box supplies an authentic drop terminator. The selected Rust owner is valid.

## MIR correspondence

Formal state instantiation. These are instructions in the compiler dumps of the runtime MIR phase acquired by CREMA. The relevant CREMA block records are in [crema-blocks.json](mir/crema-blocks.json).

- [main.mir](mir/main.mir) · main::bb2
  `drop(_1) -> [return: bb3, unwind continue];`

_1 is p. main::bb3 is the normal continuation of the actual drop. For the fault derivation, replace the modeled pointee state independently of the source.

## Concrete pre-state

S(p) = (Allocated, a). H contains a ↦ (Freed, ⊥, none, none).

## Premises

The source local is initialized to a. The address is in dom(H) and its state is Freed, satisfying the first disjunct. The displayed rule also admits an address absent from dom(H).

The Freed heap cell is canonical under Invariant 2, and the stack address
does not create a safe *heap* edge under Invariant 5. This mathematical
configuration is well formed under Def. A.2. It does not show that a safe
compiler-generated drop can reach the same state under Assumption A.1.

## Concrete transition

(bb2, drop of p, H × S) → (bb2, ABORT, Unitheap × ε).

## Concrete post-state

The terminal configuration has the canonical uninitialized heap and empty stack. This ABORT differs from the paper’s UB configuration, which retains the input memory. The actual Rust drop shown does not demonstrate a failed drop.

## Official Rust documentation

- The source has a normal drop when a valid initialized owner leaves scope. [Rust Reference · Destructors](https://doc.rust-lang.org/reference/destructors.html)

## Reproduction

Follow the [common reproduction setup](../README.md#reproduction-setup) to set `CQPL_PREFIX` and `OUT`. From the repository root:

```bash
python3 concrete_semantics/reproduce.py --rule DropErr --prefix "$CQPL_PREFIX" --output "$OUT"
```

Compilation and static extraction only. The driver does not run the Rust subject. [Provenance](provenance.json) and the [extraction log](extraction.log) record the actual commands and evidence.
