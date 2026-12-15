# ReadUB1

## Rule

Fault on an invalid pointee lookup. The revised manuscript (§4.3, Fig. 7, p. 16) defines [ReadUB1](rule.tex).

## Rust example

Compilation-only. The example dereferences a null pointer.

## MIR correspondence

Source-level fault illustration. These are instructions in the compiler dumps of the runtime MIR phase acquired by CREMA. The relevant CREMA block records are in [crema-blocks.json](mir/crema-blocks.json).

- [main.mir](mir/main.mir) · main::bb2
  `_2 = copy (*_1);`

_1 is p′, _2 is p. Null motivates a symbolic address a outside dom(c). The compiler’s alignment guard is surrounding MIR and supplies no validity premise for a.

## Concrete pre-state

H = ∅ and S(p′) = (Allocated, a). The destination is uninitialized and a denotes neither an in-domain heap address nor a stack local.

## Premises

The source local is allocated and holds a. The first disjunct a ∉ dom(c) holds. The second disjunct would also accept an in-domain cell whose state is not Allocated or whose value is ⊥.

The redundant closing parenthesis in the source-stack-cell premise of
Fig. 7 is omitted in the fragment. An allocated Raw target with payload
⊥ is an in-domain fault case here. The revised [ReadRaw](../ReadRaw/README.md)
requires a defined payload. A canonical freed target may also satisfy
[ReadUB2](../ReadUB2/README.md), with the same UB result.

## Concrete transition

(bb2, p ← *p′, H × S) → (bb2, UB, H × S).

## Concrete post-state

The original stack and heap are retained, with no result assignment. No particular actual process outcome follows.

## Official Rust documentation

- An access through a dangling or invalid pointer can violate the language’s validity requirements. [Rust Reference · Undefined behavior](https://doc.rust-lang.org/reference/behavior-considered-undefined.html)
- A null pointer is invalid for this nonzero-sized access. [std::ptr · Safety](https://doc.rust-lang.org/std/ptr/index.html#safety)

## Reproduction

Follow the [common reproduction setup](../README.md#reproduction-setup) to set `CQPL_PREFIX` and `OUT`. From the repository root:

```bash
python3 concrete_semantics/reproduce.py --rule ReadUB1 --prefix "$CQPL_PREFIX" --output "$OUT"
```

Compilation and static extraction only. The driver does not run the Rust subject. [Provenance](provenance.json) and the [extraction log](extraction.log) record the actual commands and evidence.
