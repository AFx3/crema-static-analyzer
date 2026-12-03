# Projected stores and CQPL schema 3

## Transfer contract

For a non-local assignment, Table 6 of the manuscript returns either
`TOP_Sigma` or `BOTTOM_Sigma`. In particular, its dereference rule also
requires an admissible abstract carrier and a non-bottom RHS. CREMA's
projected-store fallback maps both formal outcomes to `TOP_Sigma`: the
normal result is unchanged and the fault-only result is widened by
`BOTTOM_Sigma <= TOP_Sigma`. The fallback is constant and monotone. A
missing key or an unresolved subject does not establish a fault or a
nonexistent control-flow path. Global TOP defaults every unlisted location
to TOP and admits every alias configuration.

On the supported local copy/move path, the destination receives the
abstract source value. This read does not itself invalidate the source.
Scope-preserving literal and copy refinements modify only the explicit
destination. A heap effect through unknown aliases can invalidate these
refinements. An unrepresented call's unwind effect widens possible
observers, without a return-place assignment. A represented callee entry
uses the body transfer, and a matched normal return uses the return bridge.

The implementation order is the memory order (cell values and MAY aliases)
times per-name inclusion of provenance markers. Weak effects join their
effects into all possible observers. Expanding the observer relation can
only add affected locations. Copy and bridge provenance follows the
represented binding, and the snapshot and predecessor joins union the
markers. In particular, a join does not synthesize markers from a test for
an exact CellValue, since increasing that value to TOP could suppress the
marker. The separate identity incompleteness bit is propagated by OR.

The implementation retains the entry-and-predecessor-join form of
Definition 11.7 with its actual graph, matched edge contributions and
auxiliary state. Its operator differs from the manuscript operator.
Pointwise domination of Table 6 is established for the non-local
assignment relaxation above. A global analogue of Theorem 11.17 also
requires sound transfers at the other instructions and boundaries, a
covering entry state, and simulation of the relevant concrete transitions.
Given these conditions, concrete collecting semantics applied to the
concretization of a stable abstract solution is included in that
concretization. The pre-fixpoint argument of Corollary 11.18 then applies.
It gives collecting-state coverage, not arbitrary CTL preservation.

## Predicate contract

- **Program-variable labels** in schema 3 use bivalent membership of the
  producer's syntactic label relation (Definition 7.5 and Lemma 11.23).
  They do not use alias expansion or incomplete event-subject records.
  Syntactic occurrence alone does not establish dynamic execution.
  Schema 1 and 2 retain their existing compatibility behavior.
- **Program-variable state MAY predicates** test the original CellValue
  atoms against the post-state (Definition 7.4), including the explicit
  global default. Theorem 11.21 and Corollary 11.22 concern the specified
  local memory predicates. Allocation-bound state atoms additionally
  depend on the implementation's allocation projection and its coverage.
- **Allocation-event MAY predicates** return `unk` when a represented
  candidate matches. With incomplete subject coverage, they also return
  `unk` for any declared allocation that could be the subject of an
  admitted event kind. Outside that envelope or with complete unmatched
  coverage they return `ff`. Fresh allocation occurrences still require
  producer-backed origins. An owning drop, a syntactic destructor and an
  allocator-family mismatch have distinct evidence requirements.

The contextual identity fixed point routes call and return contributions to
their matching contexts. CQPL receives the flat successor relation and a
MAY join of the contextual states at each exported node. The join can mark a
shared return incomplete even though one of its matched caller continuations
has complete identity. The exporter seeds its post-identity summary with the
joined post bits and marks exactly their forward-reachable nodes, including
exceptional successors. This is the least successor-closed extension.

At an actual node the outgoing summary includes all incoming uncertainty.
The event envelope combines this summary with the local event-identity bit.
Event-only uncertainty does not seed propagation. Existing known MAY
identities and event kinds remain grounded in the original transfers and
local operations. The unresolved call-effect envelope and the existing
obligation and return guards consume the widened event bit. Conditional
reallocation remains fail-closed when its required event provenance is
incomplete. Quiescent completion copies state uncertainty and has no event
uncertainty.

The producer must cover the modeled event kinds independently of subject
resolution. The checker validates the overlay and its continuity, preserves
the declared finite domains when a projected scope has uncertainty, and
keeps state-only uncertainty on synthetic completion nodes. No event is
replayed there. The extension covers events admitted by the producer model.
It does not add a concrete contract for unsupported operations. Negative
certificates require coverage of the specific state, event, or return
evidence they use. The truth algebra, temporal operators and policy for
mapping supported evidence to operational detection are unchanged.

The historical obligation assessment still selects its positive witnesses
from represented handoffs, returns, and disposition evidence. When a
selected path has unresolved relevant effects or return subjects, the
finding stays observational. Exact and refuting certificates still require
the coverage their premises use.
