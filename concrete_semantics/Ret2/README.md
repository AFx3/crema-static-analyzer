# Ret2

## Rule

Terminate the entry function and discard the stack. The revised manuscript (§4.3, Fig. 3, p. 13) defines [Ret2](rule.tex).

## Rust example

The entry function suspends ownership of a Box and returns without restoring it.

## MIR correspondence

Source-level illustration. These are instructions in the compiler dumps of the runtime MIR phase acquired by CREMA. The relevant CREMA block records are in [crema-blocks.json](mir/crema-blocks.json).

- [main.mir](mir/main.mir) · main::bb1
  `_1 = std::boxed::Box::<i32>::into_raw(move _2) -> [return: bb2, unwind continue];`
- [main.mir](mir/main.mir) · main::bb2
  `return;`

The return in main::bb2 instantiates the main-function terminal label ℓ_main. The preceding raw-pointer destination _1 represents local r.

## Concrete pre-state

H = {a ↦ (Allocated, 7, Raw, none)} and S contains r ↦ (Allocated, a). No caller frame is needed.

## Premises

The displayed rule has no side premise. The configuration is the distinguished main return.

## Concrete transition

(main::bb2, return, H × S) → H × ε.

## Concrete post-state

The formal execution terminates with empty stack and the same allocated cell a. This witnesses the paper’s never-free condition. It makes no claim about operating-system reclamation on process exit.

The empty stack represents modeled cleanup at main’s return. The retained heap is the paper’s post-state for observing an allocation that was never freed.

## Official Rust documentation

- The binary entry function is main. [Rust Reference · Binary crates](https://doc.rust-lang.org/reference/crates-and-source-files.html#main-functions)
- The caller becomes responsible for releasing the allocation. [Box::into_raw](https://doc.rust-lang.org/std/boxed/struct.Box.html#method.into_raw)

## Reproduction

Follow the [common reproduction setup](../README.md#reproduction-setup) to set `CQPL_PREFIX` and `OUT`. From the repository root:

```bash
python3 concrete_semantics/reproduce.py --rule Ret2 --prefix "$CQPL_PREFIX" --output "$OUT"
```

Compilation and static extraction only. The driver does not run the Rust subject. [Provenance](provenance.json) and the [extraction log](extraction.log) record the actual commands and evidence.
