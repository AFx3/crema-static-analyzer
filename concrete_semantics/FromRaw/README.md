# FromRaw

## Rule

Restore ownership with scalar and valid address-valued payloads. The revised manuscript (§4.3, Fig. 6, p. 15) defines [FromRaw](rule.tex).

## Rust example

Two functions round-trip a scalar Box and a nested Box through raw pointers.

## MIR correspondence

Source-level illustration with separate graph instantiation. These are instructions in the compiler dumps of the runtime MIR phase acquired by CREMA. The relevant CREMA block records are in [crema-blocks.json](mir/crema-blocks.json).

- [scalar.mir](mir/scalar.mir) · scalar::bb2
  `_3 = std::boxed::Box::<i32>::from_raw(copy _1) -> [return: bb3, unwind continue];`
- [nested.mir](mir/nested.mir) · nested::bb3
  `_4 = std::boxed::Box::<std::boxed::Box<i32>>::from_raw(copy _1) -> [return: bb4, unwind continue];`

In scalar, p′ is _1, p is _3 and ℓ′ is scalar::bb3. In nested, p′ is _1, p is _4 and ℓ′ is nested::bb4. Each call copies the input pointer. The nested source motivates the separately stated address-valued heap projection.

## Concrete pre-state

In both cases S(p′) = (Allocated, a) and S(p) = (Uninitialized, ⊥). Scalar H(a) = (Allocated, 7, Raw, none). Nested H(a) = (Allocated, x, Raw, none) and H(x) = (Allocated, 7, Owned, none), with a ≠ x and no other heap entries.

## Premises

The operand and normal successor satisfy the stack and G premises. a is live Raw/no-borrow with defined payload. Scalar payload 7 is in ℤ. In the nested configuration x is in Addr and dom(H), and H(x) is Allocated. Raw a gives no owned edge to x. x stores an integer and has no owned successor. Thus OwnedPred_c(x) = ∅ and OwnedReach_c(x) = {x}, so a is absent.

**Preservation (Def. A.2 and Lemma A.1, pp. 42–44).** In the scalar case
the tag change adds no heap edge. In the address case the new safe edge
`a → x` targets an allocated cell (Invariant 5), and previously safe
edges still have allocated targets because no cell is deallocated.
The empty predecessor set gives exactly one owned predecessor of `x`
after restoration (6). A new cycle would have to contain the added edge
and an old path from `x` to `a`, including a zero-length path if `x = a`;
the reachability premise excludes it (7). The owned cell has a defined
payload and borrow kind `none`, and the written destination is allocated
(Invariants 1–4). [FromRawUb3](../FromRawUb3/README.md) handles either
graph-premise violation.

**Abstract transfer (Def. A.14 and Table 13).** When the source is
`MV`, Table 13 sets the destination and source to `ALLOC`. An unchanged
alias previously represented by `MV` still has a representation,
since the concretization of `MV` includes the defined Owned layout.
A top source leads to a conservative top store. This accounts for a
successful restoration, independently of fault classification.
The accompanying prose in §6.2 (p. 23) also assigns `FREED` to the same
source `v₂` after naming it as `ALLOC`. Figure 6 preserves that source
binding, and Table 13 assigns `ALLOC` to both locals in the `MV` case.

## Concrete transition

(ℓ, p ← from_raw(p′, ℓ′), H × S) → (ℓ′, continuation, H′ × S[p ↦ (Allocated, a)]), with H′(a) = (Allocated, 7 or x, Owned, none) in the respective case.

## Concrete post-state

Ownership at a changes to Owned on the same address. S(p′) remains (Allocated, a). In the nested case x is preserved and the edge a → x is now owned.

## Official Rust documentation

- The resulting Box takes responsibility for the original allocation, with a matching layout and allocation requirement. [Box::from_raw](https://doc.rust-lang.org/std/boxed/struct.Box.html#method.from_raw)

## Reproduction

Follow the [common reproduction setup](../README.md#reproduction-setup) to set `CQPL_PREFIX` and `OUT`. From the repository root:

```bash
python3 concrete_semantics/reproduce.py --rule FromRaw --prefix "$CQPL_PREFIX" --output "$OUT"
```

Compilation and static extraction only. The driver does not run the Rust subject. [Provenance](provenance.json) and the [extraction log](extraction.log) record the actual commands and evidence.
