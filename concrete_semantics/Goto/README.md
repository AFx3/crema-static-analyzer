# Goto

## Rule

Transfer control to an unconditional successor. The revised manuscript (§4.3, Fig. 5, p. 14) defines [Goto](rule.tex).

## Rust example

The false arm of choose assigns 9 and joins the common return block.

## MIR correspondence

Source-level illustration. These are instructions in the compiler dumps of the runtime MIR phase acquired by CREMA. The relevant CREMA block records are in [crema-blocks.json](mir/crema-blocks.json).

- [choose.mir](mir/choose.mir) · choose::bb2
  `goto -> bb3;`

The selected MIR terminator is the core GOTO with ℓ′ = choose::bb3.

## Concrete pre-state

H = ∅. After the false arm’s assignment, S(_0) = (Allocated, 9) and the flag holds the false encoding 0.

## Premises

G(choose::bb3) is defined and its body consists of return.

## Concrete transition

(choose::bb2, GOTO choose::bb3, H × S) → (choose::bb3, return, H × S).

## Concrete post-state

The heap and every stack binding are preserved.

## Official Rust documentation

- A MIR terminator transfers control at a basic-block boundary. [Rust Compiler Development Guide · MIR](https://rustc-dev-guide.rust-lang.org/mir/index.html)

## Reproduction

Follow the [common reproduction setup](../README.md#reproduction-setup) to set `CQPL_PREFIX` and `OUT`. From the repository root:

```bash
python3 concrete_semantics/reproduce.py --rule Goto --prefix "$CQPL_PREFIX" --output "$OUT"
```

Compilation and static extraction only. The driver does not run the Rust subject. [Provenance](provenance.json) and the [extraction log](extraction.log) record the actual commands and evidence.
