# ReadUB2

## Rule

Fault on the specific freed-heap-cell pattern. The revised manuscript (§4.3, Fig. 7, p. 16) defines [ReadUB2](rule.tex).

## Rust example

Compilation-only. A Box is reconstructed and dropped before a saved raw pointer is read.

## MIR correspondence

Source-level fault illustration. These are instructions in the compiler dumps of the runtime MIR phase acquired by CREMA. The relevant CREMA block records are in [crema-blocks.json](mir/crema-blocks.json).

- [main.mir](mir/main.mir) · main::bb5
  `_5 = copy (*_1);`

_1 is p′ and _5 is p. The earlier drop consumes the reconstructed owner. The formal freed cell is the deallocation tombstone, independently of physical allocator reuse or memory contents.

## Concrete pre-state

S(p′) = (Allocated, a), S(p) = (Uninitialized, ⊥), and H(a) = (Freed, ⊥, none, none).

## Premises

The preserved pointer local still holds a and the heap cell has the exact Freed/⊥/none/none shape. This state also satisfies the in-domain alternative of ReadUB1, so the selected rule is not exclusive.

The revised [ReadRaw](../ReadRaw/README.md) requires an allocated target
with a defined payload. The pointer in this example is still an allocated
stack binding. Its pointee is Freed. Def. A.2, Invariant 5 constrains safe
heap edges, so a held raw address can remain dangling.

## Concrete transition

(bb5, p ← *p′, H × S) → (bb5, UB, H × S).

## Concrete post-state

The fault retains the original heap tombstone and pointer local. It does not initialize p.

## Official Rust documentation

- The resulting Box is responsible for destruction and release. [Box::from_raw](https://doc.rust-lang.org/std/boxed/struct.Box.html#method.from_raw)
- Reading through a dangling pointer can violate the language’s access conditions. [Rust Reference · Undefined behavior](https://doc.rust-lang.org/reference/behavior-considered-undefined.html)

## Reproduction

Follow the [common reproduction setup](../README.md#reproduction-setup) to set `CQPL_PREFIX` and `OUT`. From the repository root:

```bash
python3 concrete_semantics/reproduce.py --rule ReadUB2 --prefix "$CQPL_PREFIX" --output "$OUT"
```

Compilation and static extraction only. The driver does not run the Rust subject. [Provenance](provenance.json) and the [extraction log](extraction.log) record the actual commands and evidence.
