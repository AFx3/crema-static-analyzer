# CQPL Query Syntax

A CQPL file consists of zero or more declarations followed by exactly one state formula. Formulas combine Boolean connectives, quantification over program variables or abstract allocation identities, and CTL-style temporal operators. CQPL evaluates the formula over the abstract control-flow model exported by CREMA and reports a three-valued result.

## Reference grammar

The EBNF below reproduces the manuscript’s “CQPL query syntax” subsection (Appendix A.6, Table 15). The text that follows specifies the lexicon, document checks and grouping choices of the checker.

```ebnf
document          ::= declaration* formula

declaration       ::= "requires" identifier ";"
                    | "assessment_scope" scope ";"

scope             ::= "all_execution"
                    | "normal_execution"

formula           ::= conjunction ("||" conjunction)*

conjunction       ::= unary ("&&" unary)*

unary             ::= ("!" | "not") unary
                    | quantifier identifier "." formula
                    | temporal_operator unary
                    | explicit_path
                    | primary

quantifier        ::= "exists"
                    | "forall"
                    | "exists_alloc"
                    | "forall_alloc"

temporal_operator ::= "EX" | "AX"
                    | "EF" | "AF"
                    | "EG" | "AG"

explicit_path     ::= path_quantifier "[" formula "U" formula "]"
                    | path_quantifier "(" path_body ")"
                    | path_quantifier path_body

path_quantifier   ::= "E" | "A"

path_body         ::= ("X" | "F" | "G") formula
                    | formula

primary           ::= "(" formula ")"
                    | predicate "(" identifier ")"
```

## Lexicon and declarations

- **`identifier`** matches `[A-Za-z_][A-Za-z0-9_]*`. Logical binding names retain their spelling, so `x` and `X` are distinct. Formula keywords are recognized without regard to ASCII case in keyword positions. `#` and `//` introduce comments through the end of the line. [Lexer and comment handling](cqpl_checker/src/parser.rs#L111-L173), [keyword and identifier handling](cqpl_checker/src/parser.rs#L223-L237).
- **`predicate`** is one of the names in the [predicate table](#predicates), recognized without regard to ASCII case. A predicate takes a single identifier in parentheses. For memory predicates that identifier names a logical binding. For structural MIR predicates it names a category. [Predicate parser](cqpl_checker/src/parser.rs#L362-L390).

Write declarations before the formula, each ending with `;`. The formula ends at end of file without a semicolon. The EBNF omits several document checks. Declaration keywords and scope values use the exact lowercase spelling shown above, with whitespace after each keyword. Each capability name may appear once and at most one `assessment_scope` may be declared. `normal_execution` requires an explicit `requires typed_edge_flow_v1;` anywhere among the leading declarations. [Document parser](cqpl_checker/src/parser.rs#L25-L108).

| Declaration | Effect |
| --- | --- |
| `requires capability;` | Requires the input annotated ICFG to declare the named capability. CQPL checks this before evaluating the formula. A missing capability produces an error. The declaration leaves the model unchanged. |
| `assessment_scope all_execution;` | The default. Diagnostic assessment uses the full transition relation available to it. |
| `assessment_scope normal_execution;` | Diagnostic assessment traverses only edges that the producer typed as normal. Formula evaluation continues to use the ordinary truth relation, which can include unwind edges. |

[Capability checks](cqpl_checker/src/model_checker.rs#L64-L95), [assessment scopes](ASSESSMENT_SCOPES.md).

## Bindings and grouping

| Quantifier | Domain | Binding requirement |
| --- | --- | --- |
| `exists x. φ` | Represented Rust and C program variables | Some binding satisfies `φ`. |
| `forall x. φ` | Represented Rust and C program variables | Every binding satisfies `φ`. |
| `exists_alloc a. φ` | Abstract allocation identities | Some binding satisfies `φ`. |
| `forall_alloc a. φ` | Abstract allocation identities | Every binding satisfies `φ`. |

Program-variable bindings identify variables represented in the model. Allocation bindings identify abstract allocations recorded in the model, independent of which program variables refer to them. They carry no concrete address. Allocation quantifiers require annotated ICFG schema v2 or later. Each quantifier binds one identifier, and an inner binder with the same spelling shadows an outer binder. For a self-contained query, bind each logical name with a quantifier. The parser also accepts free names for use with explicit checker bindings such as `--bind` or `--bind-alloc`. [Binding and sort checks](cqpl_checker/src/model_checker.rs#L98-L227).

`!` and `not` express negation. `&&` expresses conjunction and `||` expresses disjunction. `&&` binds more tightly than `||`, and chains of either connective associate to the left. Negation and the combined CTL operators take one unary operand, so `EF alloc(x) && drop_l(x)` groups as `(EF alloc(x)) && drop_l(x)`. The body after a quantifier’s dot is a full formula. In `exists x. alloc(x) || drop_l(x)`, both predicates are in the scope of `x`. Use parentheses to group a formula or delimit a quantifier’s scope. [Precedence and quantifier parsing](cqpl_checker/src/parser.rs#L252-L320).

## Temporal and path syntax

`E` selects some path through the model and `A` quantifies over all such paths. The combined operators pair a path quantifier and a temporal operator in one token.

| Path operator | Meaning along a path | Combined forms |
| --- | --- | --- |
| `X` | The operand holds at the next state. | `EX`, `AX` |
| `F` | The operand holds at some position, possibly the current state. | `EF`, `AF` |
| `G` | The operand holds at every position, including the current state. | `EG`, `AG` |
| `U` | The right operand eventually holds, possibly at the current state, and the left operand holds at each earlier position. | `E[φ U ψ]`, `A[φ U ψ]` |

For `Q` standing for either `E` or `A`, explicit paths can be written `Q(X φ)`, `Q(F φ)`, `Q(G φ)`, or with the outer parentheses omitted, as in `Q X φ`. A path body may also be a state formula alone, written `Q(φ)` or `Q φ`. The checker evaluates that body at the current state. Use `U` only inside bracketed paths, with a full state formula on each side. [Path parser](cqpl_checker/src/parser.rs#L322-L359), [path evaluation](cqpl_checker/src/model_checker.rs#L367-L412).

The explicit `X`, `F` and `G` forms take a **full formula**. In `E F alloc(x) && drop_l(x)` the conjunction is inside the eventuality. Write `E(F alloc(x)) && drop_l(x)` to put it outside. The EBNF also permits a bare path body to start with a parenthesized primary, which leaves `E (alloc(x)) && drop_l(x)` ambiguous. The parser always treats an opening `(` immediately after `E` or `A` as the path delimiter, so the conjunction in that example is outside the path. Write `E ((alloc(x)) && drop_l(x))` to include it in the path body. [Grouping in the explicit path parser](cqpl_checker/src/parser.rs#L346-L359).

## Predicates

`x` denotes a program-variable binding and `a` an abstract allocation binding. State predicates inspect abstract post-state or lifecycle facts. Event predicates inspect event evidence at the current model node. Structural predicates inspect MIR categories recorded at that node. A MAY match expresses a possibility in the model. [Predicate names](cqpl_checker/src/parser.rs#L374-L389), [binding sorts and capability checks](cqpl_checker/src/model_checker.rs#L154-L199), [predicate evaluation](cqpl_checker/src/kripke.rs#L2360-L2511).

| Predicate | Argument | Meaning |
| --- | --- | --- |
| `alloc` | `x` or `a` | MAY classification as allocated. |
| `drop` | `x` or `a` | MAY classification as freed. |
| `own_forg` (alias `ownforg`) | `x` or `a` | MAY classification as ownership suspended. |
| `repeat_drop` (alias `repeatdrop`) | `a` | MAY lifecycle evidence for repeated drop after partial destruction. |
| `alloc_l` | `x` or `a` | Allocation event label. |
| `drop_l` | `x` or `a` | Drop or deallocation event label. |
| `read_l` | `x` or `a` | Read event label. |
| `write_l` | `x` or `a` | Write event label. |
| `use_l` | `x` or `a` | Use, read or write event label. |
| `allocator_mismatch_l` (alias `dealloc_mismatch_l`) | `a` | Possible allocator-family incompatibility at a drop event or a supported C `realloc` boundary, including unresolved families. |
| `stmt_l` | MIR statement category | Presence of that statement category in the block. |
| `rvalue_l` | MIR rvalue category | Presence of that rvalue category in the block. |
| `term_l` | MIR terminator category | Presence of that terminator category in the block. |

Using `alloc`, `drop` or `own_forg` on an allocation binding requires `requires allocation_state_v1;`. Using `repeat_drop` requires `requires panic_lifecycle_state_v2;`. Using `allocator_mismatch_l` requires either `requires allocation_contracts_v1;` or `requires allocation_contracts_v2;`. The three structural predicates require `requires mir_semantic_labels_v1;`. These checks apply at evaluation time, after parsing. [Checker requirements](cqpl_checker/src/model_checker.rs#L66-L95), [argument-sort validation](cqpl_checker/src/model_checker.rs#L154-L199).

Structural predicates take one of the following category identifiers. The parser normalizes these identifiers to lowercase. They have no logical binding. [Category vocabulary](cqpl_checker/src/parser.rs#L176-L207).

| Predicate | Categories |
| --- | --- |
| `stmt_l` | `assign`, `fake_read`, `set_discriminant`, `deinit`, `storage_live`, `storage_dead`, `retag`, `place_mention`, `ascribe_user_type`, `coverage`, `intrinsic`, `const_eval_counter`, `nop`, `backward_incompatible_drop_hint`, `other` |
| `rvalue_l` | `use`, `const`, `checked_binary_op`, `ptr_metadata`, `discriminant`, `len`, `nullary_op`, `copy_for_deref`, `address_of`, `ref`, `cast`, `binary_op`, `unary_op`, `repeat`, `thread_local_ref`, `shallow_init_box`, `aggregate`, `other` |
| `term_l` | `goto`, `switch_int`, `unwind_resume`, `unwind_terminate`, `return`, `unreachable`, `drop`, `call`, `tail_call`, `assert`, `yield`, `coroutine_drop`, `false_edge`, `false_unwind`, `inline_asm`, `unhandled` |

## Examples

The [historical double-free illustration](queries/double_free.cqpl) combines a variable quantifier, Boolean connectives, combined CTL operators and an explicit existential until.

```cqpl
exists x. EF (
  alloc(x) &&
  EX EF (
    drop_l(x) &&
    EX E[(!alloc_l(x)) U drop_l(x)]
  )
)
```

The next two examples illustrate universal quantification and are intended as syntax exercises. The first uses a parenthesized universal path with `G`. The second uses universal until and declares the default assessment scope explicitly.

```cqpl
forall x. A(G (not drop_l(x) || AF alloc_l(x)))
```

```cqpl
assessment_scope all_execution;
forall_alloc a. A[!drop_l(a) U alloc_l(a)]
```

This structural example asks whether a MIR return terminator occurs at some reachable state.

```cqpl
requires mir_semantic_labels_v1;
EF term_l(return)
```

The following is the [allocation-state leak query used in the paper evaluation](queries_v3/leak_normal_completion.cqpl), with comments omitted. The [paper-aligned query set](queries_v3/README.md) lists the other evaluation queries.

```cqpl
requires allocation_state_v1;
requires typed_edge_flow_v1;
assessment_scope normal_execution;

exists_alloc a. EF (
  alloc(a) &&
  EX EG !drop(a)
)
```
