# FromRawUb3

## Rule

Reject ownership restoration when an owned predecessor already exists or
the restored edge would introduce a cycle. The revised manuscript
(§4.3, Fig. 6, p. 15) defines [FromRawUb3](rule.tex).

## Rust example

A valid nested-Box round trip supplies the from_raw call shape. The ownership graph is specified independently.

## MIR correspondence

Formal state instantiation. These are instructions in the compiler dumps of the runtime MIR phase acquired by CREMA. The relevant CREMA block records are in [crema-blocks.json](mir/crema-blocks.json).

- [main.mir](mir/main.mir) · main::bb3
  `_4 = std::boxed::Box::<std::boxed::Box<i32>>::from_raw(copy _3) -> [return: bb4, unwind continue];`

_3 is p′, _4 is p and main::bb4 is the normal successor. The additional predecessor and path below are not claims about the source allocation graph.

## Concrete pre-state

For all three cases, take distinct addresses `a`, `x` and, where used,
`a₂`. The common stack is `{p′ ↦ (Allocated, a), p ↦ (Uninitialized, ⊥)}`.
The common outer cell is `H(a) = (Allocated, x, Raw, none)`. The other
heap cells are exactly those in the table. These are separate mathematical
configurations. The Rust example supplies the call operation without
establishing reachability of any of these pre-states.

| Case | Other heap cells | Existing owned edges |
|---|---|---|
| Predecessor only | `H(x) = (Allocated, 7, Owned, none)`, `H(a₂) = (Allocated, x, Owned, none)` | `a₂ → x` |
| Cycle only | `H(x) = (Allocated, a, Owned, none)` | `x → a` |
| Both | `H(x) = (Allocated, a, Owned, none)`, `H(a₂) = (Allocated, x, Owned, none)` | `a₂ → x → a` |

**Well-formedness before restoration (Def. A.2, pp. 42–43).** In all three
cases, the single nonallocated stack cell contains ⊥ (1), and there are no
nonallocated heap cells (2). All heap cells have the allowed Owned/none
or Raw/none pair (3), and each owned payload is defined (4). In case 1
the safe edge targets allocated `x`. In case 2 it targets allocated
`a`. In case 3 both targets are allocated (5). In each listed graph,
every node has at most one incoming owned edge (6), and the graph is a
directed path with no cycle (7). The Raw cell contributes no owned edge.
These checks concern membership in the mathematical admissible domain;
Assumption A.1 is about the compiler guarantees on executions and supplies
no reachability result for these examples.

## Premises

The common source local stores `a`, the outer cell is allocated Raw with
an address-valued payload, and `x` is in the heap and allocated. Restoration
would add `a → x`. Reflexive-transitive reachability includes `x` itself.

| Case | `OwnedPred_c(x)` | `OwnedReach_c(x)` | Why FromRaw fails and FromRawUb3 applies |
|---|---|---|---|
| Predecessor only | `{a₂}` | `{x}` | Adding the edge would produce a second owned predecessor. The first disjunct holds. |
| Cycle only | `∅` | `{x, a}` | The path `x → a` would close a cycle. The second disjunct holds. |
| Both | `{a₂}` | `{x, a}` | Adding the edge would violate both conditions. Both disjuncts hold. |

The normal [FromRaw](../FromRaw/README.md) requires both an empty predecessor
set and absence of `a` from the reachability set. Reflexivity also lets the
cycle test detect `a = x` without a pre-existing nonempty path.

## Concrete transition

(bb3, p ← from_raw(p′, bb4), H × S) → (bb3, UB, H × S).

## Concrete post-state

No ownership change occurs on the fault. In particular a stays Raw and no owned edge a → x is added.

The revised fault guard adds cases without changing the successful transition.
Lemma A.1 concerns normal transitions. Table 13's abstract `from_raw`
transfer has no separate graph-fault result, and Theorem A.21 does not
establish detection of these terminal configurations.

## Official Rust documentation

- The standard library describes transfer into the resulting Box. The graph
  conditions above belong to the paper’s calculus. [Box::from_raw](https://doc.rust-lang.org/std/boxed/struct.Box.html#method.from_raw)

## Reproduction

Follow the [common reproduction setup](../README.md#reproduction-setup) to set `CQPL_PREFIX` and `OUT`. From the repository root:

```bash
python3 concrete_semantics/reproduce.py --rule FromRawUb3 --prefix "$CQPL_PREFIX" --output "$OUT"
```

Compilation and static extraction only. The driver does not run the Rust subject. [Provenance](provenance.json) and the [extraction log](extraction.log) record the actual commands and evidence.
