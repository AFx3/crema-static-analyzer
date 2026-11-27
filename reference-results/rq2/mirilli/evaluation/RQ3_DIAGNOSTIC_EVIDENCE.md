# Diagnostic evidence (no oracle labels)

## a-code_c_ffi/branch_df_mem_leak_ffi#1

Automatic label: AM. Rule: explicit incompatible heap header. Operation: `Undefined Behavior: deallocating alloc1247, which is Rust heap memory, using C heap deallocation operation`

```text
---- Foreign Error Trace ----
/case/tests_and_target_repos/a-code_c_ffi/branch_df_mem_leak_ffi/src/ffi.c:6:5
src/main.rs:15:12: 15:26
-----------------------------

error: Undefined Behavior: deallocating alloc1247, which is Rust heap memory, using C heap deallocation operation
  |
  = note: deallocating alloc1247, which is Rust heap memory, using C heap deallocation operation
  = note: (no span available)
  = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
  = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
  = note: BACKTRACE on thread `unnamed-1`:

error: aborting due to 1 previous error


```

## a-code_c_ffi/cstr_cargo_df_ffi#1

Automatic label: AM. Rule: explicit incompatible heap header. Operation: `Undefined Behavior: deallocating alloc1236, which is Rust heap memory, using C heap deallocation operation`

```text
---- Foreign Error Trace ----
/case/tests_and_target_repos/a-code_c_ffi/cstr_cargo_df_ffi/src/ffi.c:6:5
src/main.rs:49:5: 49:22
-----------------------------

error: Undefined Behavior: deallocating alloc1236, which is Rust heap memory, using C heap deallocation operation
  |
  = note: deallocating alloc1236, which is Rust heap memory, using C heap deallocation operation
  = note: (no span available)
  = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
  = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
  = note: BACKTRACE on thread `unnamed-1`:

error: aborting due to 1 previous error; 3 warnings emitted


```

## a-code_c_ffi/cstr_expect_uaf_and_ub_ffi#1

Automatic label: AM. Rule: explicit incompatible heap header. Operation: `Undefined Behavior: deallocating alloc1242, which is Rust heap memory, using C heap deallocation operation`

```text
---- Foreign Error Trace ----
/case/tests_and_target_repos/a-code_c_ffi/cstr_expect_uaf_and_ub_ffi/src/ffi.c:6:5
src/main.rs:24:5: 24:22
-----------------------------

error: Undefined Behavior: deallocating alloc1242, which is Rust heap memory, using C heap deallocation operation
  |
  = note: deallocating alloc1242, which is Rust heap memory, using C heap deallocation operation
  = note: (no span available)
  = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
  = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
  = note: BACKTRACE on thread `unnamed-1`:

error: aborting due to 1 previous error; 2 warnings emitted


```

## a-code_c_ffi/cstringcargo_df_ffi#1

Automatic label: AM. Rule: explicit incompatible heap header. Operation: `Undefined Behavior: deallocating alloc1236, which is Rust heap memory, using C heap deallocation operation`

```text
---- Foreign Error Trace ----
/case/tests_and_target_repos/a-code_c_ffi/cstringcargo_df_ffi/src/ffi.c:15:4
src/main.rs:63:1: 63:28
-----------------------------

error: Undefined Behavior: deallocating alloc1236, which is Rust heap memory, using C heap deallocation operation
  |
  = note: deallocating alloc1236, which is Rust heap memory, using C heap deallocation operation
  = note: (no span available)
  = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
  = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
  = note: BACKTRACE on thread `unnamed-1`:

error: aborting due to 1 previous error


```

## a-code_c_ffi/df_rand_cargo_c_ffi#1

Automatic label: AM. Rule: explicit incompatible heap header. Operation: `Undefined Behavior: deallocating alloc1196, which is Rust heap memory, using C heap deallocation operation`

```text
---- Foreign Error Trace ----
/case/tests_and_target_repos/a-code_c_ffi/df_rand_cargo_c_ffi/src/ffi.c:11:9
src/main.rs:19:9: 19:20
-----------------------------

error: Undefined Behavior: deallocating alloc1196, which is Rust heap memory, using C heap deallocation operation
  |
  = note: deallocating alloc1196, which is Rust heap memory, using C heap deallocation operation
  = note: (no span available)
  = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
  = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
  = note: BACKTRACE on thread `unnamed-1`:

error: aborting due to 1 previous error


```

## a-code_c_ffi/for_df_ffi#1

Automatic label: AM. Rule: explicit incompatible heap header. Operation: `Undefined Behavior: deallocating alloc1359, which is Rust heap memory, using C heap deallocation operation`

```text
---- Foreign Error Trace ----
/case/tests_and_target_repos/a-code_c_ffi/for_df_ffi/src/ffi.c:6:5
src/main.rs:17:13: 17:30
-----------------------------

error: Undefined Behavior: deallocating alloc1359, which is Rust heap memory, using C heap deallocation operation
  |
  = note: deallocating alloc1359, which is Rust heap memory, using C heap deallocation operation
  = note: (no span available)
  = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
  = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
  = note: BACKTRACE on thread `unnamed-1`:

error: aborting due to 1 previous error; 2 warnings emitted


```

## a-code_c_ffi/for_memory_leak_ffi#1

Automatic label: ML. Rule: explicit leak header. Operation: `memory leaked: alloc1932 (Rust heap, size: 6, align: 1), allocated here:`

```text
error: memory leaked: alloc1932 (Rust heap, size: 6, align: 1), allocated here:
   --> /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:100:9
    |
100 |         __rust_alloc(layout.size(), layout.align())
    |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: BACKTRACE:
    = note: inside `std::alloc::alloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:100:9: 100:52
    = note: inside `std::alloc::Global::alloc_impl` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:183:73: 183:86
    = note: inside `<std::alloc::Global as std::alloc::Allocator>::allocate` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:243:9: 243:39
    = note: inside `alloc::raw_vec::RawVec::<u8>::try_allocate_in` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/raw_vec.rs:230:45: 230:67
    = note: inside `alloc::raw_vec::RawVec::<u8>::with_capacity_in` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/raw_vec.rs:158:15: 158:79
    = note: inside `std::vec::Vec::<u8>::with_capacity_in` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/vec/mod.rs:699:20: 699:61
    = note: inside `std::vec::Vec::<u8>::with_capacity` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/vec/mod.rs:481:9: 481:49
    = note: inside `std::ffi::CString::new::spec_new_impl_bytes` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/ffi/c_str.rs:290:30: 290:58
    = note: inside `<&str as std::ffi::CString::new::SpecNewImpl>::spec_new_impl` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/ffi/c_str.rs:309:17: 309:53
    = note: inside `std::ffi::CString::new::<&str>` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/ffi/c_str.rs:319:9: 319:26
note: inside `main`
   --> src/main.rs:14:24
    |
14  |         let c_string = CString::new(*s).expect("CString::new failed");
    |                        ^^^^^^^^^^^^^^^^


```

## a-code_c_ffi/for_memory_leak_ffi#2

Automatic label: ML. Rule: explicit leak header. Operation: `memory leaked: alloc1647 (Rust heap, size: 5, align: 1), allocated here:`

```text
error: memory leaked: alloc1647 (Rust heap, size: 5, align: 1), allocated here:
   --> /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:100:9
    |
100 |         __rust_alloc(layout.size(), layout.align())
    |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: BACKTRACE:
    = note: inside `std::alloc::alloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:100:9: 100:52
    = note: inside `std::alloc::Global::alloc_impl` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:183:73: 183:86
    = note: inside `<std::alloc::Global as std::alloc::Allocator>::allocate` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:243:9: 243:39
    = note: inside `alloc::raw_vec::RawVec::<u8>::try_allocate_in` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/raw_vec.rs:230:45: 230:67
    = note: inside `alloc::raw_vec::RawVec::<u8>::with_capacity_in` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/raw_vec.rs:158:15: 158:79
    = note: inside `std::vec::Vec::<u8>::with_capacity_in` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/vec/mod.rs:699:20: 699:61
    = note: inside `std::vec::Vec::<u8>::with_capacity` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/vec/mod.rs:481:9: 481:49
    = note: inside `std::ffi::CString::new::spec_new_impl_bytes` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/ffi/c_str.rs:290:30: 290:58
    = note: inside `<&str as std::ffi::CString::new::SpecNewImpl>::spec_new_impl` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/ffi/c_str.rs:309:17: 309:53
    = note: inside `std::ffi::CString::new::<&str>` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/ffi/c_str.rs:319:9: 319:26
note: inside `main`
   --> src/main.rs:14:24
    |
14  |         let c_string = CString::new(*s).expect("CString::new failed");
    |                        ^^^^^^^^^^^^^^^^


```

## a-code_c_ffi/for_memory_leak_ffi#3

Automatic label: ML. Rule: explicit leak header. Operation: `memory leaked: alloc1359 (Rust heap, size: 5, align: 1), allocated here:`

```text
error: memory leaked: alloc1359 (Rust heap, size: 5, align: 1), allocated here:
   --> /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:100:9
    |
100 |         __rust_alloc(layout.size(), layout.align())
    |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: BACKTRACE:
    = note: inside `std::alloc::alloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:100:9: 100:52
    = note: inside `std::alloc::Global::alloc_impl` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:183:73: 183:86
    = note: inside `<std::alloc::Global as std::alloc::Allocator>::allocate` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:243:9: 243:39
    = note: inside `alloc::raw_vec::RawVec::<u8>::try_allocate_in` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/raw_vec.rs:230:45: 230:67
    = note: inside `alloc::raw_vec::RawVec::<u8>::with_capacity_in` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/raw_vec.rs:158:15: 158:79
    = note: inside `std::vec::Vec::<u8>::with_capacity_in` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/vec/mod.rs:699:20: 699:61
    = note: inside `std::vec::Vec::<u8>::with_capacity` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/vec/mod.rs:481:9: 481:49
    = note: inside `std::ffi::CString::new::spec_new_impl_bytes` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/ffi/c_str.rs:290:30: 290:58
    = note: inside `<&str as std::ffi::CString::new::SpecNewImpl>::spec_new_impl` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/ffi/c_str.rs:309:17: 309:53
    = note: inside `std::ffi::CString::new::<&str>` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/ffi/c_str.rs:319:9: 319:26
note: inside `main`
   --> src/main.rs:14:24
    |
14  |         let c_string = CString::new(*s).expect("CString::new failed");
    |                        ^^^^^^^^^^^^^^^^

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

note: the evaluated program leaked memory, pass `-Zmiri-ignore-leaks` to disable this check

error: aborting due to 3 previous errors; 2 warnings emitted


```

## a-code_c_ffi/uaf-df-mail-lillo#1

Automatic label: AM. Rule: explicit incompatible heap header. Operation: `Undefined Behavior: deallocating alloc1188, which is Rust heap memory, using C heap deallocation operation`

```text
---- Foreign Error Trace ----
/case/tests_and_target_repos/a-code_c_ffi/uaf-df-mail-lillo/src/ffi.c:4:5
src/main.rs:8:20: 8:29
-----------------------------

error: Undefined Behavior: deallocating alloc1188, which is Rust heap memory, using C heap deallocation operation
  |
  = note: deallocating alloc1188, which is Rust heap memory, using C heap deallocation operation
  = note: (no span available)
  = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
  = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
  = note: BACKTRACE on thread `unnamed-1`:

error: aborting due to 1 previous error; 3 warnings emitted


```

## a-code_c_ffi/uaf_mem_leak_ffi#1

Automatic label: AM. Rule: explicit incompatible heap header. Operation: `Undefined Behavior: deallocating alloc1202, which is Rust heap memory, using C heap deallocation operation`

```text
---- Foreign Error Trace ----
/case/tests_and_target_repos/a-code_c_ffi/uaf_mem_leak_ffi/src/ffi.c:21:6
src/main.rs:14:9: 14:26
-----------------------------

error: Undefined Behavior: deallocating alloc1202, which is Rust heap memory, using C heap deallocation operation
  |
  = note: deallocating alloc1202, which is Rust heap memory, using C heap deallocation operation
  = note: (no span available)
  = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
  = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
  = note: BACKTRACE on thread `unnamed-1`:

error: aborting due to 1 previous error; 5 warnings emitted


```

## a-code_c_ffi/vuln_only_mem_leak_but_df_branch_overapprox_FFI#1

Automatic label: AM. Rule: explicit incompatible heap header. Operation: `Undefined Behavior: deallocating alloc1243, which is Rust heap memory, using C heap deallocation operation`

```text
---- Foreign Error Trace ----
/case/tests_and_target_repos/a-code_c_ffi/vuln_only_mem_leak_but_df_branch_overapprox_FFI/src/ffi.c:6:5
src/main.rs:15:12: 15:26
-----------------------------

error: Undefined Behavior: deallocating alloc1243, which is Rust heap memory, using C heap deallocation operation
  |
  = note: deallocating alloc1243, which is Rust heap memory, using C heap deallocation operation
  = note: (no span available)
  = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
  = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
  = note: BACKTRACE on thread `unnamed-1`:

error: aborting due to 1 previous error


```

## a-code_c_ffi/warning_ub_bool#1

Automatic label: AM. Rule: explicit incompatible heap header. Operation: `Undefined Behavior: deallocating alloc1188, which is Rust heap memory, using C heap deallocation operation`

```text
---- Foreign Error Trace ----
/case/tests_and_target_repos/a-code_c_ffi/warning_ub_bool/src/ffi.c:12:9
src/main.rs:13:13: 13:27
-----------------------------

error: Undefined Behavior: deallocating alloc1188, which is Rust heap memory, using C heap deallocation operation
  |
  = note: deallocating alloc1188, which is Rust heap memory, using C heap deallocation operation
  = note: (no span available)
  = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
  = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
  = note: BACKTRACE on thread `unnamed-1`:

error: aborting due to 1 previous error; 1 warning emitted


```

## a-code_c_ffi/warning_ub_int#1

Automatic label: AM. Rule: explicit incompatible heap header. Operation: `Undefined Behavior: deallocating alloc1188, which is Rust heap memory, using C heap deallocation operation`

```text
---- Foreign Error Trace ----
/case/tests_and_target_repos/a-code_c_ffi/warning_ub_int/src/ffi.c:19:6
src/main.rs:14:13: 14:26
-----------------------------

error: Undefined Behavior: deallocating alloc1188, which is Rust heap memory, using C heap deallocation operation
  |
  = note: deallocating alloc1188, which is Rust heap memory, using C heap deallocation operation
  = note: (no span available)
  = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
  = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
  = note: BACKTRACE on thread `unnamed-1`:

error: aborting due to 1 previous error; 1 warning emitted


```

## a-code_c_ffi/warning_ub_mult#1

Automatic label: AM. Rule: explicit incompatible heap header. Operation: `Undefined Behavior: deallocating alloc1189, which is Rust heap memory, using C heap deallocation operation`

```text
---- Foreign Error Trace ----
/case/tests_and_target_repos/a-code_c_ffi/warning_ub_mult/src/ffi.c:6:9
src/main.rs:16:9: 16:23
-----------------------------

error: Undefined Behavior: deallocating alloc1189, which is Rust heap memory, using C heap deallocation operation
  |
  = note: deallocating alloc1189, which is Rust heap memory, using C heap deallocation operation
  = note: (no span available)
  = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
  = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
  = note: BACKTRACE on thread `unnamed-1`:

error: aborting due to 1 previous error


```

## a-code_c_ffi/warning_ub_string#1

Automatic label: AM. Rule: explicit incompatible heap header. Operation: `Undefined Behavior: deallocating alloc1188, which is Rust heap memory, using C heap deallocation operation`

```text
---- Foreign Error Trace ----
/case/tests_and_target_repos/a-code_c_ffi/warning_ub_string/src/ffi.c:12:9
src/main.rs:15:9: 15:22
-----------------------------

error: Undefined Behavior: deallocating alloc1188, which is Rust heap memory, using C heap deallocation operation
  |
  = note: deallocating alloc1188, which is Rust heap memory, using C heap deallocation operation
  = note: (no span available)
  = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
  = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
  = note: BACKTRACE on thread `unnamed-1`:

error: aborting due to 1 previous error


```

## a-code_c_ffi_bodyless_gate/b01_malloc_leak#1

Automatic label: ML. Rule: explicit leak header. Operation: `memory leaked: alloc1169 (C heap, size: 32, align: 16), allocated here:`

```text
error: memory leaked: alloc1169 (C heap, size: 32, align: 16), allocated here:
  --> src/main.rs:10:17
   |
10 |         let p = malloc(32);
   |                 ^^^^^^^^^^
   |
   = note: BACKTRACE:
   = note: inside `main` at src/main.rs:10:17: 10:27

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

note: the evaluated program leaked memory, pass `-Zmiri-ignore-leaks` to disable this check

error: aborting due to 1 previous error


```

## a-code_c_ffi_bodyless_gate/b03_malloc_double_free#1

Automatic label: DF. Rule: free primary span. Operation: `free(p)`

```text
error: Undefined Behavior: memory access failed: alloc1170 has been freed, so this pointer is dangling
  --> src/main.rs:13:13
   |
13 |             free(p);
   |             ^^^^^^^ memory access failed: alloc1170 has been freed, so this pointer is dangling
   |
   = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
   = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
   = help: alloc1170 was allocated here:
help: alloc1170 was deallocated here:
  --> src/main.rs:12:13
   |
12 |             free(p);
   |             ^^^^^^^
   = note: BACKTRACE (of the first span):
   = note: inside `main` at src/main.rs:13:13: 13:20

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error


```

## a-code_c_ffi_bodyless_gate/b04_free_then_strlen_uaf_read#1

Automatic label: UAF. Rule: memory-accessing library call primary span. Operation: `strlen(p.cast::<u8>() as *const c_char)`

```text
error: Undefined Behavior: memory access failed: alloc1190 has been freed, so this pointer is dangling
  --> src/main.rs:12:19
   |
12 |         black_box(strlen(p.cast::<u8>() as *const c_char));
   |                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ memory access failed: alloc1190 has been freed, so this pointer is dangling
   |
   = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
   = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
help: alloc1190 was allocated here:
  --> src/main.rs:9:27
   |
9  |     let p = Box::into_raw(Box::new([b'A', 0, 0, 0, 0, 0, 0, 0]));
   |                           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
help: alloc1190 was deallocated here:
  --> src/main.rs:11:9
   |
11 |         drop(Box::from_raw(p));
   |         ^^^^^^^^^^^^^^^^^^^^^^
   = note: BACKTRACE (of the first span):
   = note: inside `main` at src/main.rs:12:19: 12:58

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error


```

## a-code_c_ffi_bodyless_gate/b05_free_then_memset_uaf_write#1

Automatic label: UAF. Rule: memory-accessing library call primary span. Operation: `memset(p.cast::<c_void>(), 0, 16)`

```text
error: Undefined Behavior: memory access failed: alloc1190 has been freed, so this pointer is dangling
  --> src/main.rs:12:19
   |
12 |         black_box(memset(p.cast::<c_void>(), 0, 16));
   |                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ memory access failed: alloc1190 has been freed, so this pointer is dangling
   |
   = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
   = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
help: alloc1190 was allocated here:
  --> src/main.rs:9:27
   |
9  |     let p = Box::into_raw(Box::new([0u8; 16]));
   |                           ^^^^^^^^^^^^^^^^^^^
help: alloc1190 was deallocated here:
  --> src/main.rs:11:9
   |
11 |         drop(Box::from_raw(p));
   |         ^^^^^^^^^^^^^^^^^^^^^^
   = note: BACKTRACE (of the first span):
   = note: inside `main` at src/main.rs:12:19: 12:52

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error


```

## a-code_c_ffi_bodyless_gate/b06_free_src_then_memcpy_uaf_read#1

Automatic label: UAF. Rule: memory-accessing library call primary span. Operation: `memcpy(`

```text
error: Undefined Behavior: memory access failed: alloc1190 has been freed, so this pointer is dangling
  --> src/main.rs:13:19
   |
13 |           black_box(memcpy(
   |  ___________________^
14 | |             dst.cast::<c_void>(),
15 | |             src.cast::<u8>() as *const c_void,
16 | |             16,
17 | |         ));
   | |_________^ memory access failed: alloc1190 has been freed, so this pointer is dangling
   |
   = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
   = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
help: alloc1190 was allocated here:
  --> src/main.rs:9:29
   |
9  |     let src = Box::into_raw(Box::new([1u8; 16]));
   |                             ^^^^^^^^^^^^^^^^^^^
help: alloc1190 was deallocated here:
  --> src/main.rs:12:9
   |
12 |         drop(Box::from_raw(src));
   |         ^^^^^^^^^^^^^^^^^^^^^^^^
   = note: BACKTRACE (of the first span):
   = note: inside `main` at src/main.rs:13:19: 17:10

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error


```

## a-code_c_ffi_bodyless_gate/b07_free_dst_then_memcpy_uaf_write#1

Automatic label: UAF. Rule: memory-accessing library call primary span. Operation: `memcpy(`

```text
error: Undefined Behavior: memory access failed: alloc1260 has been freed, so this pointer is dangling
  --> src/main.rs:13:19
   |
13 |           black_box(memcpy(
   |  ___________________^
14 | |             dst.cast::<c_void>(),
15 | |             src.cast::<u8>() as *const c_void,
16 | |             16,
17 | |         ));
   | |_________^ memory access failed: alloc1260 has been freed, so this pointer is dangling
   |
   = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
   = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
help: alloc1260 was allocated here:
  --> src/main.rs:10:29
   |
10 |     let dst = Box::into_raw(Box::new([2u8; 16]));
   |                             ^^^^^^^^^^^^^^^^^^^
help: alloc1260 was deallocated here:
  --> src/main.rs:12:9
   |
12 |         drop(Box::from_raw(dst));
   |         ^^^^^^^^^^^^^^^^^^^^^^^^
   = note: BACKTRACE (of the first span):
   = note: inside `main` at src/main.rs:13:19: 17:10

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error


```

## a-code_c_ffi_bodyless_gate/b08a_rust_box_then_c_free_mismatch#1

Automatic label: AM. Rule: explicit incompatible heap header. Operation: `Undefined Behavior: deallocating alloc1190, which is Rust heap memory, using C heap deallocation operation`

```text
error: Undefined Behavior: deallocating alloc1190, which is Rust heap memory, using C heap deallocation operation
  --> src/main.rs:10:9
   |
10 |         free(p.cast::<c_void>());
   |         ^^^^^^^^^^^^^^^^^^^^^^^^ deallocating alloc1190, which is Rust heap memory, using C heap deallocation operation
   |
   = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
   = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
   = note: BACKTRACE:
   = note: inside `main` at src/main.rs:10:9: 10:33

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error


```

## a-code_c_ffi_bodyless_gate/b08b_c_malloc_then_rust_dealloc_mismatch#1

Automatic label: AM. Rule: explicit incompatible heap header. Operation: `Undefined Behavior: deallocating alloc1169, which is C heap memory, using Rust heap deallocation operation`

```text
error: Undefined Behavior: deallocating alloc1169, which is C heap memory, using Rust heap deallocation operation
   --> /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:119:14
    |
119 |     unsafe { __rust_dealloc(ptr, layout.size(), layout.align()) }
    |              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ deallocating alloc1169, which is C heap memory, using Rust heap deallocation operation
    |
    = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
    = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
    = note: BACKTRACE:
    = note: inside `std::alloc::dealloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:119:14: 119:64
note: inside `main`
   --> src/main.rs:15:9
    |
15  |         dealloc(p, layout);
    |         ^^^^^^^^^^^^^^^^^^

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error


```

## a-code_c_ffi_bodyless_gate/b10b_realloc_then_old_use#1

Automatic label: UAF. Rule: pointer read primary span. Operation: `std::ptr::read_volatile(p.cast::<u8>())`

```text
error: Undefined Behavior: memory access failed: alloc1170 has been freed, so this pointer is dangling
  --> src/main.rs:20:23
   |
20 |             black_box(std::ptr::read_volatile(p.cast::<u8>()));
   |                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ memory access failed: alloc1170 has been freed, so this pointer is dangling
   |
   = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
   = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
   = help: alloc1170 was allocated here:
help: alloc1170 was deallocated here:
  --> src/main.rs:16:17
   |
16 |         let q = realloc(p, 64);
   |                 ^^^^^^^^^^^^^^
   = note: BACKTRACE (of the first span):
   = note: inside `main` at src/main.rs:20:23: 20:62

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error


```

## a-code_c_ffi_bodyless_gate/b10c_realloc_then_old_free#1

Automatic label: DF. Rule: free primary span. Operation: `free(p)`

```text
error: Undefined Behavior: memory access failed: alloc1170 has been freed, so this pointer is dangling
  --> src/main.rs:19:13
   |
19 |             free(p);
   |             ^^^^^^^ memory access failed: alloc1170 has been freed, so this pointer is dangling
   |
   = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
   = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
   = help: alloc1170 was allocated here:
help: alloc1170 was deallocated here:
  --> src/main.rs:15:17
   |
15 |         let q = realloc(p, 64);
   |                 ^^^^^^^^^^^^^^
   = note: BACKTRACE (of the first span):
   = note: inside `main` at src/main.rs:19:13: 19:20

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error


```

## a-code_c_ffi_bodyless_gate/b19_calloc_leak#1

Automatic label: ML. Rule: explicit leak header. Operation: `memory leaked: alloc1169 (C heap, size: 64, align: 16), allocated here:`

```text
error: memory leaked: alloc1169 (C heap, size: 64, align: 16), allocated here:
  --> src/main.rs:10:19
   |
10 |         black_box(calloc(4, 16));
   |                   ^^^^^^^^^^^^^
   |
   = note: BACKTRACE:
   = note: inside `main` at src/main.rs:10:19: 10:32

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

note: the evaluated program leaked memory, pass `-Zmiri-ignore-leaks` to disable this check

error: aborting due to 1 previous error


```

## a-code_c_ffi_bodyless_gate/b20b_realloc_result_redefined_before_free#1

Automatic label: DF. Rule: free primary span. Operation: `free(q)`

```text
error: Undefined Behavior: memory access failed: alloc1170 has been freed, so this pointer is dangling
 --> src/main.rs:3:134
  |
3 | ...l(){free(p)} else { q=p; free(q); } } }
  |                             ^^^^^^^ memory access failed: alloc1170 has been freed, so this pointer is dangling
  |
  = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
  = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
  = help: alloc1170 was allocated here:
help: alloc1170 was deallocated here:
 --> src/main.rs:3:83
  |
3 | fn main(){ unsafe { let p=gate_seed_malloc(16); if p.is_null(){return;} let mut q=realloc(p,64); if q.is_null(){free(p)} else { q=p; free...
  |                                                                                   ^^^^^^^^^^^^^
  = note: BACKTRACE (of the first span):
  = note: inside `main` at src/main.rs:3:134: 3:141

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error


```

## a-code_c_ffi_bodyless_gate/b20c_realloc_zero_size_fail_closed#1

Automatic label: OTHER_UB. Rule: explicit non-target UB header. Operation: `Undefined Behavior: `realloc` with a size of zero`

```text
error: Undefined Behavior: `realloc` with a size of zero
 --> src/main.rs:3:79
  |
3 | fn main(){ unsafe { let p=gate_seed_malloc(16); if p.is_null(){return;} let q=realloc(p,0); if q.is_null(){return;} free(q); } }
  |                                                                               ^^^^^^^^^^^^ `realloc` with a size of zero
  |
  = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
  = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
  = note: BACKTRACE:
  = note: inside `main` at src/main.rs:3:79: 3:91

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error


```

## a-code_c_ffi_bodyless_gate/b20g_realloc_success_result_use_clean#1

Automatic label: OTHER_UB. Rule: explicit non-target UB header. Operation: `Undefined Behavior: using uninitialized data, but this operation requires initialized memory`

```text
error: Undefined Behavior: using uninitialized data, but this operation requires initialized memory
 --> src/main.rs:4:135
  |
4 | ... black_box(std::ptr::read_volatile(q.cast::<u8>())); free(q); } } }
  |               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ using uninitialized data, but this operation requires initialized memory
  |
  = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
  = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
  = note: BACKTRACE:
  = note: inside `main` at src/main.rs:4:135: 4:174

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error


```

## a-code_c_ffi_bodyless_gate/b20k_rust_box_realloc_mismatch_scope#1

Automatic label: AM. Rule: explicit incompatible heap header. Operation: `Undefined Behavior: deallocating alloc1190, which is Rust heap memory, using C heap deallocation operation`

```text
error: Undefined Behavior: deallocating alloc1190, which is Rust heap memory, using C heap deallocation operation
 --> src/main.rs:3:68
  |
3 | ...{ let q=realloc(p.cast::<c_void>(),64); if q.is_null(){ drop(Box::from_raw(p)); } else { free(q); } } }
  |            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ deallocating alloc1190, which is Rust heap memory, using C heap deallocation operation
  |
  = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
  = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
  = note: BACKTRACE:
  = note: inside `main` at src/main.rs:3:68: 3:98

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error


```

## a-code_c_ffi_bodyless_gate/b22_calloc_rust_dealloc_mismatch#1

Automatic label: AM. Rule: explicit incompatible heap header. Operation: `Undefined Behavior: deallocating alloc1169, which is C heap memory, using Rust heap deallocation operation`

```text
error: Undefined Behavior: deallocating alloc1169, which is C heap memory, using Rust heap deallocation operation
   --> /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:119:14
    |
119 |     unsafe { __rust_dealloc(ptr, layout.size(), layout.align()) }
    |              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ deallocating alloc1169, which is C heap memory, using Rust heap deallocation operation
    |
    = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
    = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
    = note: BACKTRACE:
    = note: inside `std::alloc::dealloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:119:14: 119:64
note: inside `main`
   --> src/main.rs:3:75
    |
3   | fn main(){ unsafe { let p=calloc(4,8) as *mut u8; if p.is_null(){return;} dealloc(p,Layout::from_size_align(32,8).unwrap()); } }
    |                                                                           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error


```

## a-code_c_ffi_bodyless_gate/b24_memcmp_freed_left_uaf#1

Automatic label: UAF. Rule: memory-accessing library call primary span. Operation: `memcmp(a.cast::<u8>() as *const c_void,b.as_ptr() as *const c_void,8)`

```text
error: Undefined Behavior: memory access failed: alloc1190 has been freed, so this pointer is dangling
 --> src/main.rs:3:120
  |
3 | ...:from_raw(a)); black_box(memcmp(a.cast::<u8>() as *const c_void,b.as_ptr() as *const c_void,8)); } drop(b); }
  |                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ memory access failed: alloc1190 has been freed, so this pointer is dangling
  |
  = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
  = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
help: alloc1190 was allocated here:
 --> src/main.rs:3:32
  |
3 | fn main(){ let a=Box::into_raw(Box::new([1u8;8])); let b=Box::new([2u8;8]); unsafe { drop(Box::from_raw(a)); black_box(memcmp(a.cast::<u8...
  |                                ^^^^^^^^^^^^^^^^^
help: alloc1190 was deallocated here:
 --> src/main.rs:3:86
  |
3 | fn main(){ let a=Box::into_raw(Box::new([1u8;8])); let b=Box::new([2u8;8]); unsafe { drop(Box::from_raw(a)); black_box(memcmp(a.cast::<u8...
  |                                                                                      ^^^^^^^^^^^^^^^^^^^^^^
  = note: BACKTRACE (of the first span):
  = note: inside `main` at src/main.rs:3:120: 3:189

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error


```

## a-code_c_ffi_bodyless_gate/b25_memcmp_freed_right_uaf#1

Automatic label: UAF. Rule: memory-accessing library call primary span. Operation: `memcmp(a.as_ptr() as *const c_void,b.cast::<u8>() as *const c_void,8)`

```text
error: Undefined Behavior: memory access failed: alloc1246 has been freed, so this pointer is dangling
 --> src/main.rs:3:120
  |
3 | ...:from_raw(b)); black_box(memcmp(a.as_ptr() as *const c_void,b.cast::<u8>() as *const c_void,8)); } drop(a); }
  |                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ memory access failed: alloc1246 has been freed, so this pointer is dangling
  |
  = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
  = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
help: alloc1246 was allocated here:
 --> src/main.rs:3:57
  |
3 | fn main(){ let a=Box::new([1u8;8]); let b=Box::into_raw(Box::new([2u8;8])); unsafe { drop(Box::from_raw(b)); black_box(memcmp(a.as_ptr() ...
  |                                                         ^^^^^^^^^^^^^^^^^
help: alloc1246 was deallocated here:
 --> src/main.rs:3:86
  |
3 | fn main(){ let a=Box::new([1u8;8]); let b=Box::into_raw(Box::new([2u8;8])); unsafe { drop(Box::from_raw(b)); black_box(memcmp(a.as_ptr() ...
  |                                                                                      ^^^^^^^^^^^^^^^^^^^^^^
  = note: BACKTRACE (of the first span):
  = note: inside `main` at src/main.rs:3:120: 3:189

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error


```

## a-code_c_ffi_bodyless_gate/b26_write_after_free_uaf#1

Automatic label: UAF. Rule: memory-accessing library call primary span. Operation: `write(1,p.cast::<u8>() as *const c_void,1)`

```text
error: Undefined Behavior: memory access failed: alloc1190 has been freed, so this pointer is dangling
 --> src/main.rs:3:96
  |
3 | ...ack_box(write(1,p.cast::<u8>() as *const c_void,1)); } }
  |            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ memory access failed: alloc1190 has been freed, so this pointer is dangling
  |
  = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
  = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
help: alloc1190 was allocated here:
 --> src/main.rs:3:32
  |
3 | fn main(){ let p=Box::into_raw(Box::new([b'Z';8])); unsafe { drop(Box::from_raw(p)); black_box(write(1,p.cast::<u8>() as *const c_void,1)...
  |                                ^^^^^^^^^^^^^^^^^^
help: alloc1190 was deallocated here:
 --> src/main.rs:3:62
  |
3 | fn main(){ let p=Box::into_raw(Box::new([b'Z';8])); unsafe { drop(Box::from_raw(p)); black_box(write(1,p.cast::<u8>() as *const c_void,1)...
  |                                                              ^^^^^^^^^^^^^^^^^^^^^^
  = note: BACKTRACE (of the first span):
  = note: inside `main` at src/main.rs:3:96: 3:138

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error


```

## a-code_c_ffi_bodyless_gate/b27_body_present_reader_after_free#1

Automatic label: UAF. Rule: foreign LLVM load/store. Operation: `%5 = load i8, ptr %4, align 1, !dbg !18`

```text
---- Foreign Error Trace ----

@ %5 = load i8, ptr %4, align 1, !dbg !18

/case/tests_and_target_repos/a-code_c_ffi_bodyless_gate/b27_body_present_reader_after_free/src/ffi.c:1:72
src/main.rs:3:95: 3:134
-----------------------------

error: Undefined Behavior: memory access failed: alloc1190 has been freed, so this pointer is dangling
  |
  = note: memory access failed: alloc1190 has been freed, so this pointer is dangling
  = note: (no span available)
  = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
  = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
help: alloc1190 was allocated here:
 --> src/main.rs:3:32
  |
3 | fn main(){ let p=Box::into_raw(Box::new([9u8;8])); unsafe { drop(Box::from_raw(p)); black_box(body_present_read_first(p.cast::<u8>())); } }
  |                                ^^^^^^^^^^^^^^^^^
help: alloc1190 was deallocated here:
 --> src/main.rs:3:61
  |
3 | fn main(){ let p=Box::into_raw(Box::new([9u8;8])); unsafe { drop(Box::from_raw(p)); black_box(body_present_read_first(p.cast::<u8>())); } }
  |                                                             ^^^^^^^^^^^^^^^^^^^^^^
  = note: BACKTRACE (of the first span) on thread `unnamed-1`:

error: aborting due to 1 previous error


```

## a-code_c_ffi_bodyless_gate/b28_body_present_writer_after_free#1

Automatic label: UAF. Rule: foreign LLVM load/store. Operation: `store i8 7, ptr %4, align 1, !dbg !18`

```text
---- Foreign Error Trace ----

@ store i8 7, ptr %4, align 1, !dbg !18

/case/tests_and_target_repos/a-code_c_ffi_bodyless_gate/b28_body_present_writer_after_free/src/ffi.c:1:56
src/main.rs:2:85: 2:125
-----------------------------

error: Undefined Behavior: memory access failed: alloc1190 has been freed, so this pointer is dangling
  |
  = note: memory access failed: alloc1190 has been freed, so this pointer is dangling
  = note: (no span available)
  = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
  = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
help: alloc1190 was allocated here:
 --> src/main.rs:2:32
  |
2 | fn main(){ let p=Box::into_raw(Box::new([9u8;8])); unsafe { drop(Box::from_raw(p)); body_present_write_first(p.cast::<u8>()); } }
  |                                ^^^^^^^^^^^^^^^^^
help: alloc1190 was deallocated here:
 --> src/main.rs:2:61
  |
2 | fn main(){ let p=Box::into_raw(Box::new([9u8;8])); unsafe { drop(Box::from_raw(p)); body_present_write_first(p.cast::<u8>()); } }
  |                                                             ^^^^^^^^^^^^^^^^^^^^^^
  = note: BACKTRACE (of the first span) on thread `unnamed-1`:

error: aborting due to 1 previous error


```

## a-code_c_ffi_bodyless_gate/b36_realloc_null_leak#1

Automatic label: ML. Rule: explicit leak header. Operation: `memory leaked: alloc1173 (C heap, size: 64, align: 16), allocated here:`

```text
error: memory leaked: alloc1173 (C heap, size: 64, align: 16), allocated here:
  --> src/main.rs:10:18
   |
10 |         let _q = realloc(null_mut(), 64);
   |                  ^^^^^^^^^^^^^^^^^^^^^^^
   |
   = note: BACKTRACE:
   = note: inside `main` at src/main.rs:10:18: 10:41

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

note: the evaluated program leaked memory, pass `-Zmiri-ignore-leaks` to disable this check

error: aborting due to 1 previous error


```

## a-code_c_ffi_bodyless_gate/b37_realloc_null_copy_leak#1

Automatic label: ML. Rule: explicit leak header. Operation: `memory leaked: alloc1173 (C heap, size: 64, align: 16), allocated here:`

```text
error: memory leaked: alloc1173 (C heap, size: 64, align: 16), allocated here:
  --> src/main.rs:12:18
   |
12 |         let _q = realloc(r, 64);
   |                  ^^^^^^^^^^^^^^
   |
   = note: BACKTRACE:
   = note: inside `main` at src/main.rs:12:18: 12:32

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

note: the evaluated program leaked memory, pass `-Zmiri-ignore-leaks` to disable this check

error: aborting due to 1 previous error


```

## a-code_c_ffi_bodyless_gate/b38_realloc_null_zero_size_leak#1

Automatic label: ML. Rule: explicit leak header. Operation: `memory leaked: alloc1173 (C heap, size: 0, align: 1), allocated here:`

```text
error: memory leaked: alloc1173 (C heap, size: 0, align: 1), allocated here:
  --> src/main.rs:10:18
   |
10 |         let _q = realloc(null_mut(), 0);
   |                  ^^^^^^^^^^^^^^^^^^^^^^
   |
   = note: BACKTRACE:
   = note: inside `main` at src/main.rs:10:18: 10:40

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

note: the evaluated program leaked memory, pass `-Zmiri-ignore-leaks` to disable this check

error: aborting due to 1 previous error


```

## a-code_c_ffi_bodyless_gate/b41_realloc_null_free_then_use_uaf#1

Automatic label: UAF. Rule: dereference primary span. Operation: `*(q.cast::<u8>() as *const u8)`

```text
error: Undefined Behavior: memory access failed: alloc1173 has been freed, so this pointer is dangling
  --> src/main.rs:14:25
   |
14 |             let _byte = *(q.cast::<u8>() as *const u8);
   |                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ memory access failed: alloc1173 has been freed, so this pointer is dangling
   |
   = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
   = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
help: alloc1173 was allocated here:
  --> src/main.rs:11:17
   |
11 |         let q = realloc(null_mut(), 64);
   |                 ^^^^^^^^^^^^^^^^^^^^^^^
help: alloc1173 was deallocated here:
  --> src/main.rs:13:13
   |
13 |             free(q);
   |             ^^^^^^^
   = note: BACKTRACE (of the first span):
   = note: inside `main` at src/main.rs:14:25: 14:55

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error


```

## a-code_c_ffi_bodyless_gate/b43_realloc_null_cast_leak#1

Automatic label: ML. Rule: explicit leak header. Operation: `memory leaked: alloc1173 (C heap, size: 64, align: 16), allocated here:`

```text
error: memory leaked: alloc1173 (C heap, size: 64, align: 16), allocated here:
  --> src/main.rs:12:18
   |
12 |         let _q = realloc(v, 64);
   |                  ^^^^^^^^^^^^^^
   |
   = note: BACKTRACE:
   = note: inside `main` at src/main.rs:12:18: 12:32

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

note: the evaluated program leaked memory, pass `-Zmiri-ignore-leaks` to disable this check

error: aborting due to 1 previous error


```

## a-code_c_ffi_bodyless_gate/b46_memchr_freed_buffer_uaf_read#1

Automatic label: UAF. Rule: memory-accessing library call primary span. Operation: `memchr(buf.cast::<u8>().cast::<c_void>(), 4, 8)`

```text
error: Undefined Behavior: memory access failed: alloc1190 has been freed, so this pointer is dangling
  --> src/main.rs:12:19
   |
12 |         black_box(memchr(buf.cast::<u8>().cast::<c_void>(), 4, 8));
   |                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ memory access failed: alloc1190 has been freed, so this pointer is dangling
   |
   = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
   = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
help: alloc1190 was allocated here:
  --> src/main.rs:9:29
   |
9  |     let buf = Box::into_raw(Box::new([1_u8, 2, 3, 4, 5, 6, 7, 8]));
   |                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
help: alloc1190 was deallocated here:
  --> src/main.rs:11:9
   |
11 |         drop(Box::from_raw(buf));
   |         ^^^^^^^^^^^^^^^^^^^^^^^^
   = note: BACKTRACE (of the first span):
   = note: inside `main` at src/main.rs:12:19: 12:66

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error


```

## a-code_c_ffi_bodyless_gate/b52_memcpy_return_exact_alias_uaf#1

Automatic label: UAF. Rule: dereference primary span. Operation: `*(returned as *const u8)`

```text
error: Undefined Behavior: memory access failed: alloc1190 has been freed, so this pointer is dangling
  --> src/main.rs:10:23
   |
10 |             black_box(*(returned as *const u8));
   |                       ^^^^^^^^^^^^^^^^^^^^^^^^ memory access failed: alloc1190 has been freed, so this pointer is dangling
   |
   = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
   = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
help: alloc1190 was allocated here:
  --> src/main.rs:5:30
   |
5  |     let base = Box::into_raw(Box::new([b'A', b'B', b'C', 0_u8, 1, 2, 3, 4]));
   |                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
help: alloc1190 was deallocated here:
  --> src/main.rs:9:9
   |
9  |         drop(Box::from_raw(base));
   |         ^^^^^^^^^^^^^^^^^^^^^^^^^
   = note: BACKTRACE (of the first span):
   = note: inside `main` at src/main.rs:10:23: 10:47

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error


```

## a-code_c_ffi_bodyless_gate/b54_memset_return_exact_alias_uaf#1

Automatic label: UAF. Rule: dereference primary span. Operation: `*(returned as *const u8)`

```text
error: Undefined Behavior: memory access failed: alloc1190 has been freed, so this pointer is dangling
 --> src/main.rs:9:23
  |
9 |             black_box(*(returned as *const u8));
  |                       ^^^^^^^^^^^^^^^^^^^^^^^^ memory access failed: alloc1190 has been freed, so this pointer is dangling
  |
  = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
  = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
help: alloc1190 was allocated here:
 --> src/main.rs:5:30
  |
5 |     let base = Box::into_raw(Box::new([b'A', b'B', b'C', 0_u8, 1, 2, 3, 4]));
  |                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
help: alloc1190 was deallocated here:
 --> src/main.rs:8:9
  |
8 |         drop(Box::from_raw(base));
  |         ^^^^^^^^^^^^^^^^^^^^^^^^^
  = note: BACKTRACE (of the first span):
  = note: inside `main` at src/main.rs:9:23: 9:47

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error


```

## a-code_c_ffi_bodyless_gate/b55_memchr_return_derived_alias_uaf#1

Automatic label: UAF. Rule: dereference primary span. Operation: `*(returned as *const u8)`

```text
error: Undefined Behavior: memory access failed: alloc1190 has been freed, so this pointer is dangling
  --> src/main.rs:10:23
   |
10 |             black_box(*(returned as *const u8));
   |                       ^^^^^^^^^^^^^^^^^^^^^^^^ memory access failed: alloc1190 has been freed, so this pointer is dangling
   |
   = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
   = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
help: alloc1190 was allocated here:
  --> src/main.rs:5:30
   |
5  |     let base = Box::into_raw(Box::new([b'A', b'B', b'C', 0_u8, 1, 2, 3, 4]));
   |                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
help: alloc1190 was deallocated here:
  --> src/main.rs:9:13
   |
9  |             drop(Box::from_raw(base));
   |             ^^^^^^^^^^^^^^^^^^^^^^^^^
   = note: BACKTRACE (of the first span):
   = note: inside `main` at src/main.rs:10:23: 10:47

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error


```

## a-code_c_to_rust_alloc/c_calloc_leak_ml#1

Automatic label: ML. Rule: explicit leak header. Operation: `memory leaked: alloc1175 (C heap, size: 8, align: 8), allocated here:`

```text
error: memory leaked: alloc1175 (C heap, size: 8, align: 8), allocated here:
  |
  = note: (no span available)
  = note: BACKTRACE:

note: the evaluated program leaked memory, pass `-Zmiri-ignore-leaks` to disable this check

error: aborting due to 1 previous error


```

## a-code_c_to_rust_alloc/c_malloc_c_double_free_df#1

Automatic label: DF. Rule: foreign trace resolves to C free statement. Operation: `tests_and_target_repos/a-code_c_to_rust_alloc/c_malloc_c_double_free_df/src/ffi.c:13:5: free(p);`

```text
---- Foreign Error Trace ----
/case/tests_and_target_repos/a-code_c_to_rust_alloc/c_malloc_c_double_free_df/src/ffi.c:13:5
src/main.rs:17:9: 17:22
-----------------------------

error: Undefined Behavior: memory access failed: alloc1171 has been freed, so this pointer is dangling
  |
  = note: memory access failed: alloc1171 has been freed, so this pointer is dangling
  = note: (no span available)
  = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
  = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
  = help: alloc1171 was allocated here:
  = help: alloc1171 was deallocated here:
  = note: BACKTRACE (of the first span) on thread `unnamed-3`:

error: aborting due to 1 previous error


```

## a-code_c_to_rust_alloc/c_malloc_c_free_then_rust_use_uaf#1

Automatic label: UAF. Rule: pointer read primary span. Operation: `ptr::read(p)`

```text
error: Undefined Behavior: memory access failed: alloc1171 has been freed, so this pointer is dangling
  --> src/main.rs:19:27
   |
19 |         let _after_free = ptr::read(p);
   |                           ^^^^^^^^^^^^ memory access failed: alloc1171 has been freed, so this pointer is dangling
   |
   = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
   = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
   = help: alloc1171 was allocated here:
   = help: alloc1171 was deallocated here:
   = note: BACKTRACE (of the first span):
   = note: inside `main` at src/main.rs:19:27: 19:39

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error


```

## a-code_c_to_rust_alloc/c_malloc_leak_ml#1

Automatic label: ML. Rule: explicit leak header. Operation: `memory leaked: alloc1177 (C heap, size: 4, align: 4), allocated here:`

```text
error: memory leaked: alloc1177 (C heap, size: 4, align: 4), allocated here:
  |
  = note: (no span available)
  = note: BACKTRACE:

note: the evaluated program leaked memory, pass `-Zmiri-ignore-leaks` to disable this check

error: aborting due to 1 previous error


```

## a-code_c_to_rust_alloc/c_malloc_rust_box_from_raw_ub#1

Automatic label: AM. Rule: explicit incompatible heap header. Operation: `Undefined Behavior: deallocating alloc1177, which is C heap memory, using Rust heap deallocation operation`

```text
error: Undefined Behavior: deallocating alloc1177, which is C heap memory, using Rust heap deallocation operation
   --> /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:119:14
    |
119 |     unsafe { __rust_dealloc(ptr, layout.size(), layout.align()) }
    |              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ deallocating alloc1177, which is C heap memory, using Rust heap deallocation operation
    |
    = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
    = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
    = note: BACKTRACE:
    = note: inside `std::alloc::dealloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:119:14: 119:64
    = note: inside `<std::alloc::Global as std::alloc::Allocator>::deallocate` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:256:22: 256:51
    = note: inside `<std::boxed::Box<i32> as std::ops::Drop>::drop` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/boxed.rs:1287:17: 1287:66
    = note: inside `std::ptr::drop_in_place::<std::boxed::Box<i32>> - shim(Some(std::boxed::Box<i32>))` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/core/src/ptr/mod.rs:542:1: 542:56
note: inside `main`
   --> src/main.rs:13:5
    |
13  |     }
    |     ^

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error


```

## a-code_c_to_rust_alloc/c_malloc_rust_cstring_from_raw_ub#1

Automatic label: AM. Rule: explicit incompatible heap header. Operation: `Undefined Behavior: deallocating alloc1180, which is C heap memory, using Rust heap deallocation operation`

```text
error: Undefined Behavior: deallocating alloc1180, which is C heap memory, using Rust heap deallocation operation
   --> /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:119:14
    |
119 |     unsafe { __rust_dealloc(ptr, layout.size(), layout.align()) }
    |              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ deallocating alloc1180, which is C heap memory, using Rust heap deallocation operation
    |
    = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
    = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
    = note: BACKTRACE:
    = note: inside `std::alloc::dealloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:119:14: 119:64
    = note: inside `<std::alloc::Global as std::alloc::Allocator>::deallocate` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:256:22: 256:51
    = note: inside `<std::boxed::Box<[u8]> as std::ops::Drop>::drop` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/boxed.rs:1287:17: 1287:66
    = note: inside `std::ptr::drop_in_place::<std::boxed::Box<[u8]>> - shim(Some(std::boxed::Box<[u8]>))` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/core/src/ptr/mod.rs:542:1: 542:56
    = note: inside `std::ptr::drop_in_place::<std::ffi::CString> - shim(Some(std::ffi::CString))` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/core/src/ptr/mod.rs:542:1: 542:56
note: inside `main`
   --> src/main.rs:14:5
    |
14  |     }
    |     ^

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error


```

## a-code_c_to_rust_alloc/c_malloc_rust_double_free_df#1

Automatic label: DF. Rule: free primary span. Operation: `free(p.cast::<c_void>())`

```text
error: Undefined Behavior: memory access failed: alloc1171 has been freed, so this pointer is dangling
  --> src/main.rs:17:9
   |
17 |         free(p.cast::<c_void>());
   |         ^^^^^^^^^^^^^^^^^^^^^^^^ memory access failed: alloc1171 has been freed, so this pointer is dangling
   |
   = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
   = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
   = help: alloc1171 was allocated here:
help: alloc1171 was deallocated here:
  --> src/main.rs:16:9
   |
16 |         free(p.cast::<c_void>());
   |         ^^^^^^^^^^^^^^^^^^^^^^^^
   = note: BACKTRACE (of the first span):
   = note: inside `main` at src/main.rs:17:9: 17:33

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error


```

## a-code_c_to_rust_alloc/c_malloc_rust_free_then_use_uaf#1

Automatic label: UAF. Rule: pointer read primary span. Operation: `ptr::read(p)`

```text
error: Undefined Behavior: memory access failed: alloc1171 has been freed, so this pointer is dangling
  --> src/main.rs:20:27
   |
20 |         let _after_free = ptr::read(p);
   |                           ^^^^^^^^^^^^ memory access failed: alloc1171 has been freed, so this pointer is dangling
   |
   = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
   = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
   = help: alloc1171 was allocated here:
help: alloc1171 was deallocated here:
  --> src/main.rs:17:9
   |
17 |         free(p.cast::<c_void>());
   |         ^^^^^^^^^^^^^^^^^^^^^^^^
   = note: BACKTRACE (of the first span):
   = note: inside `main` at src/main.rs:20:27: 20:39

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error


```

## a-code_c_to_rust_alloc/c_malloc_rust_std_dealloc_ub#1

Automatic label: AM. Rule: explicit incompatible heap header. Operation: `Undefined Behavior: deallocating alloc1169, which is C heap memory, using Rust heap deallocation operation`

```text
error: Undefined Behavior: deallocating alloc1169, which is C heap memory, using Rust heap deallocation operation
   --> /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:119:14
    |
119 |     unsafe { __rust_dealloc(ptr, layout.size(), layout.align()) }
    |              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ deallocating alloc1169, which is C heap memory, using Rust heap deallocation operation
    |
    = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
    = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
    = note: BACKTRACE:
    = note: inside `std::alloc::dealloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:119:14: 119:64
note: inside `main`
   --> src/main.rs:13:9
    |
13  |         dealloc(p, layout);
    |         ^^^^^^^^^^^^^^^^^^

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error


```

## a-code_c_to_rust_alloc/c_malloc_rust_string_from_raw_parts_ub#1

Automatic label: AM. Rule: explicit incompatible heap header. Operation: `Undefined Behavior: deallocating alloc1176, which is C heap memory, using Rust heap deallocation operation`

```text
error: Undefined Behavior: deallocating alloc1176, which is C heap memory, using Rust heap deallocation operation
   --> /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:119:14
    |
119 |     unsafe { __rust_dealloc(ptr, layout.size(), layout.align()) }
    |              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ deallocating alloc1176, which is C heap memory, using Rust heap deallocation operation
    |
    = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
    = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
    = note: BACKTRACE:
    = note: inside `std::alloc::dealloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:119:14: 119:64
    = note: inside `<std::alloc::Global as std::alloc::Allocator>::deallocate` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:256:22: 256:51
    = note: inside `<alloc::raw_vec::RawVec<u8> as std::ops::Drop>::drop` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/raw_vec.rs:583:22: 583:56
    = note: inside `std::ptr::drop_in_place::<alloc::raw_vec::RawVec<u8>> - shim(Some(alloc::raw_vec::RawVec<u8>))` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/core/src/ptr/mod.rs:542:1: 542:56
    = note: inside `std::ptr::drop_in_place::<std::vec::Vec<u8>> - shim(Some(std::vec::Vec<u8>))` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/core/src/ptr/mod.rs:542:1: 542:56
    = note: inside `std::ptr::drop_in_place::<std::string::String> - shim(Some(std::string::String))` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/core/src/ptr/mod.rs:542:1: 542:56
note: inside `main`
   --> src/main.rs:17:5
    |
17  |     }
    |     ^

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error


```

## a-code_c_to_rust_alloc/c_malloc_rust_vec_from_raw_parts_ub#1

Automatic label: AM. Rule: explicit incompatible heap header. Operation: `Undefined Behavior: deallocating alloc1176, which is C heap memory, using Rust heap deallocation operation`

```text
error: Undefined Behavior: deallocating alloc1176, which is C heap memory, using Rust heap deallocation operation
   --> /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:119:14
    |
119 |     unsafe { __rust_dealloc(ptr, layout.size(), layout.align()) }
    |              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ deallocating alloc1176, which is C heap memory, using Rust heap deallocation operation
    |
    = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
    = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
    = note: BACKTRACE:
    = note: inside `std::alloc::dealloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:119:14: 119:64
    = note: inside `<std::alloc::Global as std::alloc::Allocator>::deallocate` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:256:22: 256:51
    = note: inside `<alloc::raw_vec::RawVec<i32> as std::ops::Drop>::drop` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/raw_vec.rs:583:22: 583:56
    = note: inside `std::ptr::drop_in_place::<alloc::raw_vec::RawVec<i32>> - shim(Some(alloc::raw_vec::RawVec<i32>))` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/core/src/ptr/mod.rs:542:1: 542:56
    = note: inside `std::ptr::drop_in_place::<std::vec::Vec<i32>> - shim(Some(std::vec::Vec<i32>))` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/core/src/ptr/mod.rs:542:1: 542:56
note: inside `main`
   --> src/main.rs:13:5
    |
13  |     }
    |     ^

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error


```

## a-code_c_to_rust_alloc/rust_box_direct_c_free_ub#1

Automatic label: AM. Rule: explicit incompatible heap header. Operation: `Undefined Behavior: deallocating alloc1188, which is Rust heap memory, using C heap deallocation operation`

```text
error: Undefined Behavior: deallocating alloc1188, which is Rust heap memory, using C heap deallocation operation
  --> src/main.rs:14:9
   |
14 |         free(raw.cast::<c_void>());
   |         ^^^^^^^^^^^^^^^^^^^^^^^^^^ deallocating alloc1188, which is Rust heap memory, using C heap deallocation operation
   |
   = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
   = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
   = note: BACKTRACE:
   = note: inside `main` at src/main.rs:14:9: 14:35

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error


```

## a-code_full_rust/a-double_free_full_rust_literals/boxed_bool#1

Automatic label: DF. Rule: Rust deallocation primary span. Operation: `__rust_dealloc(ptr, layout.size(), layout.align())`

```text
error: Undefined Behavior: memory access failed: alloc1194 has been freed, so this pointer is dangling
   --> /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:119:14
    |
119 |     unsafe { __rust_dealloc(ptr, layout.size(), layout.align()) }
    |              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ memory access failed: alloc1194 has been freed, so this pointer is dangling
    |
    = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
    = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
help: alloc1194 was allocated here:
   --> src/main.rs:3:26
    |
3   |     let  b1: Box<bool> = Box::new(true);
    |                          ^^^^^^^^^^^^^^
help: alloc1194 was deallocated here:
   --> src/main.rs:13:1
    |
13  | }
    | ^
    = note: BACKTRACE (of the first span):
    = note: inside `std::alloc::dealloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:119:14: 119:64
    = note: inside `<std::alloc::Global as std::alloc::Allocator>::deallocate` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:256:22: 256:51
    = note: inside `<std::boxed::Box<bool> as std::ops::Drop>::drop` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/boxed.rs:1287:17: 1287:66
    = note: inside `std::ptr::drop_in_place::<std::boxed::Box<bool>> - shim(Some(std::boxed::Box<bool>))` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/core/src/ptr/mod.rs:542:1: 542:56
note: inside `main`
   --> src/main.rs:13:1
    |
13  | }
    | ^

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error; 2 warnings emitted


```

## a-code_full_rust/a-double_free_full_rust_literals/boxed_char#1

Automatic label: DF. Rule: Rust deallocation primary span. Operation: `__rust_dealloc(ptr, layout.size(), layout.align())`

```text
error: Undefined Behavior: memory access failed: alloc1194 has been freed, so this pointer is dangling
   --> /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:119:14
    |
119 |     unsafe { __rust_dealloc(ptr, layout.size(), layout.align()) }
    |              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ memory access failed: alloc1194 has been freed, so this pointer is dangling
    |
    = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
    = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
help: alloc1194 was allocated here:
   --> src/main.rs:3:25
    |
3   |    let  b1: Box<char> = Box::new('a');
    |                         ^^^^^^^^^^^^^
help: alloc1194 was deallocated here:
   --> src/main.rs:13:1
    |
13  | }
    | ^
    = note: BACKTRACE (of the first span):
    = note: inside `std::alloc::dealloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:119:14: 119:64
    = note: inside `<std::alloc::Global as std::alloc::Allocator>::deallocate` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:256:22: 256:51
    = note: inside `<std::boxed::Box<char> as std::ops::Drop>::drop` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/boxed.rs:1287:17: 1287:66
    = note: inside `std::ptr::drop_in_place::<std::boxed::Box<char>> - shim(Some(std::boxed::Box<char>))` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/core/src/ptr/mod.rs:542:1: 542:56
note: inside `main`
   --> src/main.rs:13:1
    |
13  | }
    | ^

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error; 2 warnings emitted


```

## a-code_full_rust/a-double_free_full_rust_literals/boxed_f32#1

Automatic label: DF. Rule: Rust deallocation primary span. Operation: `__rust_dealloc(ptr, layout.size(), layout.align())`

```text
error: Undefined Behavior: memory access failed: alloc1194 has been freed, so this pointer is dangling
   --> /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:119:14
    |
119 |     unsafe { __rust_dealloc(ptr, layout.size(), layout.align()) }
    |              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ memory access failed: alloc1194 has been freed, so this pointer is dangling
    |
    = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
    = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
help: alloc1194 was allocated here:
   --> src/main.rs:3:24
    |
3   |    let  b1: Box<f32> = Box::new(-113.75);
    |                        ^^^^^^^^^^^^^^^^^
help: alloc1194 was deallocated here:
   --> src/main.rs:13:1
    |
13  | }
    | ^
    = note: BACKTRACE (of the first span):
    = note: inside `std::alloc::dealloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:119:14: 119:64
    = note: inside `<std::alloc::Global as std::alloc::Allocator>::deallocate` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:256:22: 256:51
    = note: inside `<std::boxed::Box<f32> as std::ops::Drop>::drop` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/boxed.rs:1287:17: 1287:66
    = note: inside `std::ptr::drop_in_place::<std::boxed::Box<f32>> - shim(Some(std::boxed::Box<f32>))` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/core/src/ptr/mod.rs:542:1: 542:56
note: inside `main`
   --> src/main.rs:13:1
    |
13  | }
    | ^

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error; 2 warnings emitted


```

## a-code_full_rust/a-double_free_full_rust_literals/boxed_f64#1

Automatic label: DF. Rule: Rust deallocation primary span. Operation: `__rust_dealloc(ptr, layout.size(), layout.align())`

```text
error: Undefined Behavior: memory access failed: alloc1194 has been freed, so this pointer is dangling
   --> /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:119:14
    |
119 |     unsafe { __rust_dealloc(ptr, layout.size(), layout.align()) }
    |              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ memory access failed: alloc1194 has been freed, so this pointer is dangling
    |
    = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
    = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
help: alloc1194 was allocated here:
   --> src/main.rs:3:23
    |
3   |   let  b1: Box<f64> = Box::new(2.2204460492503131E-16f64);
    |                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
help: alloc1194 was deallocated here:
   --> src/main.rs:13:1
    |
13  | }
    | ^
    = note: BACKTRACE (of the first span):
    = note: inside `std::alloc::dealloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:119:14: 119:64
    = note: inside `<std::alloc::Global as std::alloc::Allocator>::deallocate` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:256:22: 256:51
    = note: inside `<std::boxed::Box<f64> as std::ops::Drop>::drop` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/boxed.rs:1287:17: 1287:66
    = note: inside `std::ptr::drop_in_place::<std::boxed::Box<f64>> - shim(Some(std::boxed::Box<f64>))` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/core/src/ptr/mod.rs:542:1: 542:56
note: inside `main`
   --> src/main.rs:13:1
    |
13  | }
    | ^

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error; 2 warnings emitted


```

## a-code_full_rust/a-double_free_full_rust_literals/boxed_i128#1

Automatic label: DF. Rule: Rust deallocation primary span. Operation: `__rust_dealloc(ptr, layout.size(), layout.align())`

```text
error: Undefined Behavior: memory access failed: alloc1194 has been freed, so this pointer is dangling
   --> /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:119:14
    |
119 |     unsafe { __rust_dealloc(ptr, layout.size(), layout.align()) }
    |              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ memory access failed: alloc1194 has been freed, so this pointer is dangling
    |
    = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
    = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
help: alloc1194 was allocated here:
   --> src/main.rs:3:24
    |
3   |   let  b1: Box<i128> = Box::new(-170141183460469231731687303715884105728);
    |                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
help: alloc1194 was deallocated here:
   --> src/main.rs:13:1
    |
13  | }
    | ^
    = note: BACKTRACE (of the first span):
    = note: inside `std::alloc::dealloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:119:14: 119:64
    = note: inside `<std::alloc::Global as std::alloc::Allocator>::deallocate` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:256:22: 256:51
    = note: inside `<std::boxed::Box<i128> as std::ops::Drop>::drop` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/boxed.rs:1287:17: 1287:66
    = note: inside `std::ptr::drop_in_place::<std::boxed::Box<i128>> - shim(Some(std::boxed::Box<i128>))` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/core/src/ptr/mod.rs:542:1: 542:56
note: inside `main`
   --> src/main.rs:13:1
    |
13  | }
    | ^

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error; 2 warnings emitted


```

## a-code_full_rust/a-double_free_full_rust_literals/boxed_i16#1

Automatic label: DF. Rule: Rust deallocation primary span. Operation: `__rust_dealloc(ptr, layout.size(), layout.align())`

```text
error: Undefined Behavior: memory access failed: alloc1194 has been freed, so this pointer is dangling
   --> /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:119:14
    |
119 |     unsafe { __rust_dealloc(ptr, layout.size(), layout.align()) }
    |              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ memory access failed: alloc1194 has been freed, so this pointer is dangling
    |
    = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
    = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
help: alloc1194 was allocated here:
   --> src/main.rs:3:25
    |
3   |     let  b1: Box<i16> = Box::new(-32_768);
    |                         ^^^^^^^^^^^^^^^^^
help: alloc1194 was deallocated here:
   --> src/main.rs:17:1
    |
17  | }
    | ^
    = note: BACKTRACE (of the first span):
    = note: inside `std::alloc::dealloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:119:14: 119:64
    = note: inside `<std::alloc::Global as std::alloc::Allocator>::deallocate` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:256:22: 256:51
    = note: inside `<std::boxed::Box<i16> as std::ops::Drop>::drop` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/boxed.rs:1287:17: 1287:66
    = note: inside `std::ptr::drop_in_place::<std::boxed::Box<i16>> - shim(Some(std::boxed::Box<i16>))` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/core/src/ptr/mod.rs:542:1: 542:56
note: inside `main`
   --> src/main.rs:17:1
    |
17  | }
    | ^

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error; 2 warnings emitted


```

## a-code_full_rust/a-double_free_full_rust_literals/boxed_i32#1

Automatic label: DF. Rule: Rust deallocation primary span. Operation: `__rust_dealloc(ptr, layout.size(), layout.align())`

```text
error: Undefined Behavior: memory access failed: alloc1194 has been freed, so this pointer is dangling
   --> /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:119:14
    |
119 |     unsafe { __rust_dealloc(ptr, layout.size(), layout.align()) }
    |              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ memory access failed: alloc1194 has been freed, so this pointer is dangling
    |
    = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
    = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
help: alloc1194 was allocated here:
   --> src/main.rs:3:23
    |
3   |   let  b1: Box<i32> = Box::new(-2_147_483_648);
    |                       ^^^^^^^^^^^^^^^^^^^^^^^^
help: alloc1194 was deallocated here:
   --> src/main.rs:12:1
    |
12  | }
    | ^
    = note: BACKTRACE (of the first span):
    = note: inside `std::alloc::dealloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:119:14: 119:64
    = note: inside `<std::alloc::Global as std::alloc::Allocator>::deallocate` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:256:22: 256:51
    = note: inside `<std::boxed::Box<i32> as std::ops::Drop>::drop` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/boxed.rs:1287:17: 1287:66
    = note: inside `std::ptr::drop_in_place::<std::boxed::Box<i32>> - shim(Some(std::boxed::Box<i32>))` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/core/src/ptr/mod.rs:542:1: 542:56
note: inside `main`
   --> src/main.rs:12:1
    |
12  | }
    | ^

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error; 2 warnings emitted


```

## a-code_full_rust/a-double_free_full_rust_literals/boxed_i64#1

Automatic label: DF. Rule: Rust deallocation primary span. Operation: `__rust_dealloc(ptr, layout.size(), layout.align())`

```text
error: Undefined Behavior: memory access failed: alloc1194 has been freed, so this pointer is dangling
   --> /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:119:14
    |
119 |     unsafe { __rust_dealloc(ptr, layout.size(), layout.align()) }
    |              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ memory access failed: alloc1194 has been freed, so this pointer is dangling
    |
    = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
    = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
help: alloc1194 was allocated here:
   --> src/main.rs:3:23
    |
3   |   let  b1: Box<i64> = Box::new(-9_223_372_036_854_775_808);
    |                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
help: alloc1194 was deallocated here:
   --> src/main.rs:11:1
    |
11  | }
    | ^
    = note: BACKTRACE (of the first span):
    = note: inside `std::alloc::dealloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:119:14: 119:64
    = note: inside `<std::alloc::Global as std::alloc::Allocator>::deallocate` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:256:22: 256:51
    = note: inside `<std::boxed::Box<i64> as std::ops::Drop>::drop` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/boxed.rs:1287:17: 1287:66
    = note: inside `std::ptr::drop_in_place::<std::boxed::Box<i64>> - shim(Some(std::boxed::Box<i64>))` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/core/src/ptr/mod.rs:542:1: 542:56
note: inside `main`
   --> src/main.rs:11:1
    |
11  | }
    | ^

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error; 2 warnings emitted


```

## a-code_full_rust/a-double_free_full_rust_literals/boxed_i8#1

Automatic label: DF. Rule: Rust deallocation primary span. Operation: `__rust_dealloc(ptr, layout.size(), layout.align())`

```text
error: Undefined Behavior: memory access failed: alloc1194 has been freed, so this pointer is dangling
   --> /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:119:14
    |
119 |     unsafe { __rust_dealloc(ptr, layout.size(), layout.align()) }
    |              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ memory access failed: alloc1194 has been freed, so this pointer is dangling
    |
    = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
    = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
help: alloc1194 was allocated here:
   --> src/main.rs:3:24
    |
3   |     let  b1: Box<i8> = Box::new(-1);
    |                        ^^^^^^^^^^^^
help: alloc1194 was deallocated here:
   --> src/main.rs:12:1
    |
12  | }
    | ^
    = note: BACKTRACE (of the first span):
    = note: inside `std::alloc::dealloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:119:14: 119:64
    = note: inside `<std::alloc::Global as std::alloc::Allocator>::deallocate` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:256:22: 256:51
    = note: inside `<std::boxed::Box<i8> as std::ops::Drop>::drop` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/boxed.rs:1287:17: 1287:66
    = note: inside `std::ptr::drop_in_place::<std::boxed::Box<i8>> - shim(Some(std::boxed::Box<i8>))` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/core/src/ptr/mod.rs:542:1: 542:56
note: inside `main`
   --> src/main.rs:12:1
    |
12  | }
    | ^

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error; 2 warnings emitted


```

## a-code_full_rust/a-double_free_full_rust_literals/boxed_isize#1

Automatic label: DF. Rule: Rust deallocation primary span. Operation: `__rust_dealloc(ptr, layout.size(), layout.align())`

```text
error: Undefined Behavior: memory access failed: alloc1194 has been freed, so this pointer is dangling
   --> /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:119:14
    |
119 |     unsafe { __rust_dealloc(ptr, layout.size(), layout.align()) }
    |              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ memory access failed: alloc1194 has been freed, so this pointer is dangling
    |
    = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
    = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
help: alloc1194 was allocated here:
   --> src/main.rs:3:26
    |
3   |    let  b1: Box<isize> = Box::new(-9_223_372_036_854_775_808);
    |                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
help: alloc1194 was deallocated here:
   --> src/main.rs:13:1
    |
13  | }
    | ^
    = note: BACKTRACE (of the first span):
    = note: inside `std::alloc::dealloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:119:14: 119:64
    = note: inside `<std::alloc::Global as std::alloc::Allocator>::deallocate` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:256:22: 256:51
    = note: inside `<std::boxed::Box<isize> as std::ops::Drop>::drop` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/boxed.rs:1287:17: 1287:66
    = note: inside `std::ptr::drop_in_place::<std::boxed::Box<isize>> - shim(Some(std::boxed::Box<isize>))` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/core/src/ptr/mod.rs:542:1: 542:56
note: inside `main`
   --> src/main.rs:13:1
    |
13  | }
    | ^

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error; 2 warnings emitted


```

## a-code_full_rust/a-double_free_full_rust_literals/boxed_u128#1

Automatic label: DF. Rule: Rust deallocation primary span. Operation: `__rust_dealloc(ptr, layout.size(), layout.align())`

```text
error: Undefined Behavior: memory access failed: alloc1194 has been freed, so this pointer is dangling
   --> /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:119:14
    |
119 |     unsafe { __rust_dealloc(ptr, layout.size(), layout.align()) }
    |              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ memory access failed: alloc1194 has been freed, so this pointer is dangling
    |
    = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
    = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
help: alloc1194 was allocated here:
   --> src/main.rs:3:24
    |
3   |   let  b1: Box<u128> = Box::new(340_282_366_920_938_463_463_374_607_431_768_211_455);
    |                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
help: alloc1194 was deallocated here:
   --> src/main.rs:13:1
    |
13  | }
    | ^
    = note: BACKTRACE (of the first span):
    = note: inside `std::alloc::dealloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:119:14: 119:64
    = note: inside `<std::alloc::Global as std::alloc::Allocator>::deallocate` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:256:22: 256:51
    = note: inside `<std::boxed::Box<u128> as std::ops::Drop>::drop` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/boxed.rs:1287:17: 1287:66
    = note: inside `std::ptr::drop_in_place::<std::boxed::Box<u128>> - shim(Some(std::boxed::Box<u128>))` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/core/src/ptr/mod.rs:542:1: 542:56
note: inside `main`
   --> src/main.rs:13:1
    |
13  | }
    | ^

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error; 2 warnings emitted


```

## a-code_full_rust/a-double_free_full_rust_literals/boxed_u16#1

Automatic label: DF. Rule: Rust deallocation primary span. Operation: `__rust_dealloc(ptr, layout.size(), layout.align())`

```text
error: Undefined Behavior: memory access failed: alloc1194 has been freed, so this pointer is dangling
   --> /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:119:14
    |
119 |     unsafe { __rust_dealloc(ptr, layout.size(), layout.align()) }
    |              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ memory access failed: alloc1194 has been freed, so this pointer is dangling
    |
    = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
    = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
help: alloc1194 was allocated here:
   --> src/main.rs:3:25
    |
3   |     let  b1: Box<u16> = Box::new(65535);
    |                         ^^^^^^^^^^^^^^^
help: alloc1194 was deallocated here:
   --> src/main.rs:13:1
    |
13  | }
    | ^
    = note: BACKTRACE (of the first span):
    = note: inside `std::alloc::dealloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:119:14: 119:64
    = note: inside `<std::alloc::Global as std::alloc::Allocator>::deallocate` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:256:22: 256:51
    = note: inside `<std::boxed::Box<u16> as std::ops::Drop>::drop` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/boxed.rs:1287:17: 1287:66
    = note: inside `std::ptr::drop_in_place::<std::boxed::Box<u16>> - shim(Some(std::boxed::Box<u16>))` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/core/src/ptr/mod.rs:542:1: 542:56
note: inside `main`
   --> src/main.rs:13:1
    |
13  | }
    | ^

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error; 2 warnings emitted


```

## a-code_full_rust/a-double_free_full_rust_literals/boxed_u32#1

Automatic label: DF. Rule: Rust deallocation primary span. Operation: `__rust_dealloc(ptr, layout.size(), layout.align())`

```text
error: Undefined Behavior: memory access failed: alloc1194 has been freed, so this pointer is dangling
   --> /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:119:14
    |
119 |     unsafe { __rust_dealloc(ptr, layout.size(), layout.align()) }
    |              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ memory access failed: alloc1194 has been freed, so this pointer is dangling
    |
    = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
    = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
help: alloc1194 was allocated here:
   --> src/main.rs:3:23
    |
3   |   let  b1: Box<u32> = Box::new(4294967295);
    |                       ^^^^^^^^^^^^^^^^^^^^
help: alloc1194 was deallocated here:
   --> src/main.rs:14:1
    |
14  | }
    | ^
    = note: BACKTRACE (of the first span):
    = note: inside `std::alloc::dealloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:119:14: 119:64
    = note: inside `<std::alloc::Global as std::alloc::Allocator>::deallocate` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:256:22: 256:51
    = note: inside `<std::boxed::Box<u32> as std::ops::Drop>::drop` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/boxed.rs:1287:17: 1287:66
    = note: inside `std::ptr::drop_in_place::<std::boxed::Box<u32>> - shim(Some(std::boxed::Box<u32>))` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/core/src/ptr/mod.rs:542:1: 542:56
note: inside `main`
   --> src/main.rs:14:1
    |
14  | }
    | ^

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error; 2 warnings emitted


```

## a-code_full_rust/a-double_free_full_rust_literals/boxed_u64#1

Automatic label: DF. Rule: Rust deallocation primary span. Operation: `__rust_dealloc(ptr, layout.size(), layout.align())`

```text
error: Undefined Behavior: memory access failed: alloc1194 has been freed, so this pointer is dangling
   --> /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:119:14
    |
119 |     unsafe { __rust_dealloc(ptr, layout.size(), layout.align()) }
    |              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ memory access failed: alloc1194 has been freed, so this pointer is dangling
    |
    = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
    = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
help: alloc1194 was allocated here:
   --> src/main.rs:3:23
    |
3   |   let  b1: Box<u64> = Box::new(18_446_744_073_709_551_615);
    |                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
help: alloc1194 was deallocated here:
   --> src/main.rs:14:1
    |
14  | }
    | ^
    = note: BACKTRACE (of the first span):
    = note: inside `std::alloc::dealloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:119:14: 119:64
    = note: inside `<std::alloc::Global as std::alloc::Allocator>::deallocate` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:256:22: 256:51
    = note: inside `<std::boxed::Box<u64> as std::ops::Drop>::drop` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/boxed.rs:1287:17: 1287:66
    = note: inside `std::ptr::drop_in_place::<std::boxed::Box<u64>> - shim(Some(std::boxed::Box<u64>))` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/core/src/ptr/mod.rs:542:1: 542:56
note: inside `main`
   --> src/main.rs:14:1
    |
14  | }
    | ^

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error; 2 warnings emitted


```

## a-code_full_rust/a-double_free_full_rust_literals/boxed_u8#1

Automatic label: DF. Rule: Rust deallocation primary span. Operation: `__rust_dealloc(ptr, layout.size(), layout.align())`

```text
error: Undefined Behavior: memory access failed: alloc1194 has been freed, so this pointer is dangling
   --> /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:119:14
    |
119 |     unsafe { __rust_dealloc(ptr, layout.size(), layout.align()) }
    |              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ memory access failed: alloc1194 has been freed, so this pointer is dangling
    |
    = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
    = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
help: alloc1194 was allocated here:
   --> src/main.rs:3:24
    |
3   |     let  b1: Box<u8> = Box::new(255);
    |                        ^^^^^^^^^^^^^
help: alloc1194 was deallocated here:
   --> src/main.rs:11:1
    |
11  | }
    | ^
    = note: BACKTRACE (of the first span):
    = note: inside `std::alloc::dealloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:119:14: 119:64
    = note: inside `<std::alloc::Global as std::alloc::Allocator>::deallocate` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:256:22: 256:51
    = note: inside `<std::boxed::Box<u8> as std::ops::Drop>::drop` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/boxed.rs:1287:17: 1287:66
    = note: inside `std::ptr::drop_in_place::<std::boxed::Box<u8>> - shim(Some(std::boxed::Box<u8>))` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/core/src/ptr/mod.rs:542:1: 542:56
note: inside `main`
   --> src/main.rs:11:1
    |
11  | }
    | ^

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error; 2 warnings emitted


```

## a-code_full_rust/a-double_free_full_rust_literals/boxed_usize#1

Automatic label: DF. Rule: Rust deallocation primary span. Operation: `__rust_dealloc(ptr, layout.size(), layout.align())`

```text
error: Undefined Behavior: memory access failed: alloc1194 has been freed, so this pointer is dangling
   --> /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:119:14
    |
119 |     unsafe { __rust_dealloc(ptr, layout.size(), layout.align()) }
    |              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ memory access failed: alloc1194 has been freed, so this pointer is dangling
    |
    = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
    = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
help: alloc1194 was allocated here:
   --> src/main.rs:3:25
    |
3   |   let  b1: Box<usize> = Box::new(18_446_744_073_709_551_615);
    |                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
help: alloc1194 was deallocated here:
   --> src/main.rs:14:1
    |
14  | }
    | ^
    = note: BACKTRACE (of the first span):
    = note: inside `std::alloc::dealloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:119:14: 119:64
    = note: inside `<std::alloc::Global as std::alloc::Allocator>::deallocate` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:256:22: 256:51
    = note: inside `<std::boxed::Box<usize> as std::ops::Drop>::drop` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/boxed.rs:1287:17: 1287:66
    = note: inside `std::ptr::drop_in_place::<std::boxed::Box<usize>> - shim(Some(std::boxed::Box<usize>))` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/core/src/ptr/mod.rs:542:1: 542:56
note: inside `main`
   --> src/main.rs:14:1
    |
14  | }
    | ^

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error; 2 warnings emitted


```

## a-code_full_rust/a-memory_leaks_full_rust_literals/boxed_bool#1

Automatic label: ML. Rule: explicit leak header. Operation: `memory leaked: alloc1194 (Rust heap, size: 1, align: 1), allocated here:`

```text
error: memory leaked: alloc1194 (Rust heap, size: 1, align: 1), allocated here:
   --> /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:100:9
    |
100 |         __rust_alloc(layout.size(), layout.align())
    |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: BACKTRACE:
    = note: inside `std::alloc::alloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:100:9: 100:52
    = note: inside `std::alloc::Global::alloc_impl` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:183:73: 183:86
    = note: inside `<std::alloc::Global as std::alloc::Allocator>::allocate` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:243:9: 243:39
    = note: inside `alloc::alloc::exchange_malloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:332:11: 332:34
    = note: inside `std::boxed::Box::<bool>::new` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/boxed.rs:258:9: 258:20
note: inside `main`
   --> src/main.rs:6:25
    |
6   |    let  b1: Box<bool> = Box::new(false);
    |                         ^^^^^^^^^^^^^^^

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

note: the evaluated program leaked memory, pass `-Zmiri-ignore-leaks` to disable this check

error: aborting due to 1 previous error; 1 warning emitted


```

## a-code_full_rust/a-memory_leaks_full_rust_literals/boxed_char#1

Automatic label: ML. Rule: explicit leak header. Operation: `memory leaked: alloc1194 (Rust heap, size: 4, align: 4), allocated here:`

```text
error: memory leaked: alloc1194 (Rust heap, size: 4, align: 4), allocated here:
   --> /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:100:9
    |
100 |         __rust_alloc(layout.size(), layout.align())
    |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: BACKTRACE:
    = note: inside `std::alloc::alloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:100:9: 100:52
    = note: inside `std::alloc::Global::alloc_impl` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:183:73: 183:86
    = note: inside `<std::alloc::Global as std::alloc::Allocator>::allocate` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:243:9: 243:39
    = note: inside `alloc::alloc::exchange_malloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:332:11: 332:34
    = note: inside `std::boxed::Box::<char>::new` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/boxed.rs:258:9: 258:20
note: inside `main`
   --> src/main.rs:6:25
    |
6   |    let  b1: Box<char> = Box::new('a');
    |                         ^^^^^^^^^^^^^

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

note: the evaluated program leaked memory, pass `-Zmiri-ignore-leaks` to disable this check

error: aborting due to 1 previous error; 1 warning emitted


```

## a-code_full_rust/a-memory_leaks_full_rust_literals/boxed_f32#1

Automatic label: ML. Rule: explicit leak header. Operation: `memory leaked: alloc1194 (Rust heap, size: 4, align: 4), allocated here:`

```text
error: memory leaked: alloc1194 (Rust heap, size: 4, align: 4), allocated here:
   --> /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:100:9
    |
100 |         __rust_alloc(layout.size(), layout.align())
    |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: BACKTRACE:
    = note: inside `std::alloc::alloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:100:9: 100:52
    = note: inside `std::alloc::Global::alloc_impl` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:183:73: 183:86
    = note: inside `<std::alloc::Global as std::alloc::Allocator>::allocate` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:243:9: 243:39
    = note: inside `alloc::alloc::exchange_malloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:332:11: 332:34
    = note: inside `std::boxed::Box::<f32>::new` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/boxed.rs:258:9: 258:20
note: inside `main`
   --> src/main.rs:6:24
    |
6   |    let  b1: Box<f32> = Box::new(-113.75);
    |                        ^^^^^^^^^^^^^^^^^

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

note: the evaluated program leaked memory, pass `-Zmiri-ignore-leaks` to disable this check

error: aborting due to 1 previous error; 1 warning emitted


```

## a-code_full_rust/a-memory_leaks_full_rust_literals/boxed_f64#1

Automatic label: ML. Rule: explicit leak header. Operation: `memory leaked: alloc1194 (Rust heap, size: 8, align: 8), allocated here:`

```text
error: memory leaked: alloc1194 (Rust heap, size: 8, align: 8), allocated here:
   --> /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:100:9
    |
100 |         __rust_alloc(layout.size(), layout.align())
    |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: BACKTRACE:
    = note: inside `std::alloc::alloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:100:9: 100:52
    = note: inside `std::alloc::Global::alloc_impl` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:183:73: 183:86
    = note: inside `<std::alloc::Global as std::alloc::Allocator>::allocate` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:243:9: 243:39
    = note: inside `alloc::alloc::exchange_malloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:332:11: 332:34
    = note: inside `std::boxed::Box::<f64>::new` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/boxed.rs:258:9: 258:20
note: inside `main`
   --> src/main.rs:6:23
    |
6   |   let  b1: Box<f64> = Box::new(2.2204460492503131E-16f64); // machine epsilon value for f64
    |                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

note: the evaluated program leaked memory, pass `-Zmiri-ignore-leaks` to disable this check

error: aborting due to 1 previous error; 1 warning emitted


```

## a-code_full_rust/a-memory_leaks_full_rust_literals/boxed_i128#1

Automatic label: ML. Rule: explicit leak header. Operation: `memory leaked: alloc1194 (Rust heap, size: 16, align: 16), allocated here:`

```text
error: memory leaked: alloc1194 (Rust heap, size: 16, align: 16), allocated here:
   --> /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:100:9
    |
100 |         __rust_alloc(layout.size(), layout.align())
    |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: BACKTRACE:
    = note: inside `std::alloc::alloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:100:9: 100:52
    = note: inside `std::alloc::Global::alloc_impl` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:183:73: 183:86
    = note: inside `<std::alloc::Global as std::alloc::Allocator>::allocate` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:243:9: 243:39
    = note: inside `alloc::alloc::exchange_malloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:332:11: 332:34
    = note: inside `std::boxed::Box::<i128>::new` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/boxed.rs:258:9: 258:20
note: inside `main`
   --> src/main.rs:5:24
    |
5   |   let  b1: Box<i128> = Box::new(-170_141_183_460_469_231_731_687_303_715_884_105_728);
    |                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

note: the evaluated program leaked memory, pass `-Zmiri-ignore-leaks` to disable this check

error: aborting due to 1 previous error; 1 warning emitted


```

## a-code_full_rust/a-memory_leaks_full_rust_literals/boxed_i16#1

Automatic label: ML. Rule: explicit leak header. Operation: `memory leaked: alloc1194 (Rust heap, size: 2, align: 2), allocated here:`

```text
error: memory leaked: alloc1194 (Rust heap, size: 2, align: 2), allocated here:
   --> /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:100:9
    |
100 |         __rust_alloc(layout.size(), layout.align())
    |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: BACKTRACE:
    = note: inside `std::alloc::alloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:100:9: 100:52
    = note: inside `std::alloc::Global::alloc_impl` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:183:73: 183:86
    = note: inside `<std::alloc::Global as std::alloc::Allocator>::allocate` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:243:9: 243:39
    = note: inside `alloc::alloc::exchange_malloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:332:11: 332:34
    = note: inside `std::boxed::Box::<i16>::new` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/boxed.rs:258:9: 258:20
note: inside `main`
   --> src/main.rs:6:25
    |
6   |     let  b1: Box<i16> = Box::new(-32_768);
    |                         ^^^^^^^^^^^^^^^^^

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

note: the evaluated program leaked memory, pass `-Zmiri-ignore-leaks` to disable this check

error: aborting due to 1 previous error; 1 warning emitted


```

## a-code_full_rust/a-memory_leaks_full_rust_literals/boxed_i32#1

Automatic label: ML. Rule: explicit leak header. Operation: `memory leaked: alloc1194 (Rust heap, size: 4, align: 4), allocated here:`

```text
error: memory leaked: alloc1194 (Rust heap, size: 4, align: 4), allocated here:
   --> /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:100:9
    |
100 |         __rust_alloc(layout.size(), layout.align())
    |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: BACKTRACE:
    = note: inside `std::alloc::alloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:100:9: 100:52
    = note: inside `std::alloc::Global::alloc_impl` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:183:73: 183:86
    = note: inside `<std::alloc::Global as std::alloc::Allocator>::allocate` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:243:9: 243:39
    = note: inside `alloc::alloc::exchange_malloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:332:11: 332:34
    = note: inside `std::boxed::Box::<i32>::new` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/boxed.rs:258:9: 258:20
note: inside `main`
   --> src/main.rs:6:23
    |
6   |   let  b1: Box<i32> = Box::new(-2_147_483_648);
    |                       ^^^^^^^^^^^^^^^^^^^^^^^^

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

note: the evaluated program leaked memory, pass `-Zmiri-ignore-leaks` to disable this check

error: aborting due to 1 previous error; 1 warning emitted


```

## a-code_full_rust/a-memory_leaks_full_rust_literals/boxed_i64#1

Automatic label: ML. Rule: explicit leak header. Operation: `memory leaked: alloc1194 (Rust heap, size: 8, align: 8), allocated here:`

```text
error: memory leaked: alloc1194 (Rust heap, size: 8, align: 8), allocated here:
   --> /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:100:9
    |
100 |         __rust_alloc(layout.size(), layout.align())
    |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: BACKTRACE:
    = note: inside `std::alloc::alloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:100:9: 100:52
    = note: inside `std::alloc::Global::alloc_impl` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:183:73: 183:86
    = note: inside `<std::alloc::Global as std::alloc::Allocator>::allocate` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:243:9: 243:39
    = note: inside `alloc::alloc::exchange_malloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:332:11: 332:34
    = note: inside `std::boxed::Box::<i64>::new` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/boxed.rs:258:9: 258:20
note: inside `main`
   --> src/main.rs:6:23
    |
6   |   let  b1: Box<i64> = Box::new(-9_223_372_036_854_775_808); 
    |                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

note: the evaluated program leaked memory, pass `-Zmiri-ignore-leaks` to disable this check

error: aborting due to 1 previous error; 1 warning emitted


```

## a-code_full_rust/a-memory_leaks_full_rust_literals/boxed_i8#1

Automatic label: ML. Rule: explicit leak header. Operation: `memory leaked: alloc1194 (Rust heap, size: 1, align: 1), allocated here:`

```text
error: memory leaked: alloc1194 (Rust heap, size: 1, align: 1), allocated here:
   --> /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:100:9
    |
100 |         __rust_alloc(layout.size(), layout.align())
    |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: BACKTRACE:
    = note: inside `std::alloc::alloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:100:9: 100:52
    = note: inside `std::alloc::Global::alloc_impl` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:183:73: 183:86
    = note: inside `<std::alloc::Global as std::alloc::Allocator>::allocate` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:243:9: 243:39
    = note: inside `alloc::alloc::exchange_malloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:332:11: 332:34
    = note: inside `std::boxed::Box::<i8>::new` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/boxed.rs:258:9: 258:20
note: inside `main`
   --> src/main.rs:6:24
    |
6   |     let  b1: Box<i8> = Box::new(-1);
    |                        ^^^^^^^^^^^^

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

note: the evaluated program leaked memory, pass `-Zmiri-ignore-leaks` to disable this check

error: aborting due to 1 previous error; 1 warning emitted


```

## a-code_full_rust/a-memory_leaks_full_rust_literals/boxed_isize#1

Automatic label: ML. Rule: explicit leak header. Operation: `memory leaked: alloc1194 (Rust heap, size: 8, align: 8), allocated here:`

```text
error: memory leaked: alloc1194 (Rust heap, size: 8, align: 8), allocated here:
   --> /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:100:9
    |
100 |         __rust_alloc(layout.size(), layout.align())
    |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: BACKTRACE:
    = note: inside `std::alloc::alloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:100:9: 100:52
    = note: inside `std::alloc::Global::alloc_impl` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:183:73: 183:86
    = note: inside `<std::alloc::Global as std::alloc::Allocator>::allocate` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:243:9: 243:39
    = note: inside `alloc::alloc::exchange_malloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:332:11: 332:34
    = note: inside `std::boxed::Box::<isize>::new` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/boxed.rs:258:9: 258:20
note: inside `main`
   --> src/main.rs:6:26
    |
6   |    let  b1: Box<isize> = Box::new(-9_223_372_036_854_775_808);
    |                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

note: the evaluated program leaked memory, pass `-Zmiri-ignore-leaks` to disable this check

error: aborting due to 1 previous error; 1 warning emitted


```

## a-code_full_rust/a-memory_leaks_full_rust_literals/boxed_u128#1

Automatic label: ML. Rule: explicit leak header. Operation: `memory leaked: alloc1194 (Rust heap, size: 16, align: 16), allocated here:`

```text
error: memory leaked: alloc1194 (Rust heap, size: 16, align: 16), allocated here:
   --> /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:100:9
    |
100 |         __rust_alloc(layout.size(), layout.align())
    |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: BACKTRACE:
    = note: inside `std::alloc::alloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:100:9: 100:52
    = note: inside `std::alloc::Global::alloc_impl` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:183:73: 183:86
    = note: inside `<std::alloc::Global as std::alloc::Allocator>::allocate` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:243:9: 243:39
    = note: inside `alloc::alloc::exchange_malloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:332:11: 332:34
    = note: inside `std::boxed::Box::<u128>::new` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/boxed.rs:258:9: 258:20
note: inside `main`
   --> src/main.rs:5:24
    |
5   |   let  b1: Box<u128> = Box::new(340_282_366_920_938_463_463_374_607_431_768_211_455);
    |                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

note: the evaluated program leaked memory, pass `-Zmiri-ignore-leaks` to disable this check

error: aborting due to 1 previous error; 1 warning emitted


```

## a-code_full_rust/a-memory_leaks_full_rust_literals/boxed_u16#1

Automatic label: ML. Rule: explicit leak header. Operation: `memory leaked: alloc1194 (Rust heap, size: 2, align: 2), allocated here:`

```text
error: memory leaked: alloc1194 (Rust heap, size: 2, align: 2), allocated here:
   --> /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:100:9
    |
100 |         __rust_alloc(layout.size(), layout.align())
    |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: BACKTRACE:
    = note: inside `std::alloc::alloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:100:9: 100:52
    = note: inside `std::alloc::Global::alloc_impl` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:183:73: 183:86
    = note: inside `<std::alloc::Global as std::alloc::Allocator>::allocate` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:243:9: 243:39
    = note: inside `alloc::alloc::exchange_malloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:332:11: 332:34
    = note: inside `std::boxed::Box::<u16>::new` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/boxed.rs:258:9: 258:20
note: inside `main`
   --> src/main.rs:5:25
    |
5   |     let  b1: Box<u16> = Box::new(65535);
    |                         ^^^^^^^^^^^^^^^

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

note: the evaluated program leaked memory, pass `-Zmiri-ignore-leaks` to disable this check

error: aborting due to 1 previous error; 1 warning emitted


```

## a-code_full_rust/a-memory_leaks_full_rust_literals/boxed_u32#1

Automatic label: ML. Rule: explicit leak header. Operation: `memory leaked: alloc1194 (Rust heap, size: 4, align: 4), allocated here:`

```text
error: memory leaked: alloc1194 (Rust heap, size: 4, align: 4), allocated here:
   --> /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:100:9
    |
100 |         __rust_alloc(layout.size(), layout.align())
    |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: BACKTRACE:
    = note: inside `std::alloc::alloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:100:9: 100:52
    = note: inside `std::alloc::Global::alloc_impl` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:183:73: 183:86
    = note: inside `<std::alloc::Global as std::alloc::Allocator>::allocate` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:243:9: 243:39
    = note: inside `alloc::alloc::exchange_malloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:332:11: 332:34
    = note: inside `std::boxed::Box::<u32>::new` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/boxed.rs:258:9: 258:20
note: inside `main`
   --> src/main.rs:6:23
    |
6   |   let  b1: Box<u32> = Box::new(4294967295);
    |                       ^^^^^^^^^^^^^^^^^^^^

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

note: the evaluated program leaked memory, pass `-Zmiri-ignore-leaks` to disable this check

error: aborting due to 1 previous error; 1 warning emitted


```

## a-code_full_rust/a-memory_leaks_full_rust_literals/boxed_u64#1

Automatic label: ML. Rule: explicit leak header. Operation: `memory leaked: alloc1194 (Rust heap, size: 8, align: 8), allocated here:`

```text
error: memory leaked: alloc1194 (Rust heap, size: 8, align: 8), allocated here:
   --> /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:100:9
    |
100 |         __rust_alloc(layout.size(), layout.align())
    |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: BACKTRACE:
    = note: inside `std::alloc::alloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:100:9: 100:52
    = note: inside `std::alloc::Global::alloc_impl` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:183:73: 183:86
    = note: inside `<std::alloc::Global as std::alloc::Allocator>::allocate` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:243:9: 243:39
    = note: inside `alloc::alloc::exchange_malloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:332:11: 332:34
    = note: inside `std::boxed::Box::<u64>::new` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/boxed.rs:258:9: 258:20
note: inside `main`
   --> src/main.rs:6:23
    |
6   |   let  b1: Box<u64> = Box::new(18_446_744_073_709_551_615);
    |                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

note: the evaluated program leaked memory, pass `-Zmiri-ignore-leaks` to disable this check

error: aborting due to 1 previous error; 1 warning emitted


```

## a-code_full_rust/a-memory_leaks_full_rust_literals/boxed_u8#1

Automatic label: ML. Rule: explicit leak header. Operation: `memory leaked: alloc1194 (Rust heap, size: 1, align: 1), allocated here:`

```text
error: memory leaked: alloc1194 (Rust heap, size: 1, align: 1), allocated here:
   --> /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:100:9
    |
100 |         __rust_alloc(layout.size(), layout.align())
    |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: BACKTRACE:
    = note: inside `std::alloc::alloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:100:9: 100:52
    = note: inside `std::alloc::Global::alloc_impl` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:183:73: 183:86
    = note: inside `<std::alloc::Global as std::alloc::Allocator>::allocate` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:243:9: 243:39
    = note: inside `alloc::alloc::exchange_malloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:332:11: 332:34
    = note: inside `std::boxed::Box::<u8>::new` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/boxed.rs:258:9: 258:20
note: inside `main`
   --> src/main.rs:6:24
    |
6   |     let  b1: Box<u8> = Box::new(0);
    |                        ^^^^^^^^^^^

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

note: the evaluated program leaked memory, pass `-Zmiri-ignore-leaks` to disable this check

error: aborting due to 1 previous error; 1 warning emitted


```

## a-code_full_rust/a-memory_leaks_full_rust_literals/boxed_usize#1

Automatic label: ML. Rule: explicit leak header. Operation: `memory leaked: alloc1194 (Rust heap, size: 8, align: 8), allocated here:`

```text
error: memory leaked: alloc1194 (Rust heap, size: 8, align: 8), allocated here:
   --> /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:100:9
    |
100 |         __rust_alloc(layout.size(), layout.align())
    |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: BACKTRACE:
    = note: inside `std::alloc::alloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:100:9: 100:52
    = note: inside `std::alloc::Global::alloc_impl` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:183:73: 183:86
    = note: inside `<std::alloc::Global as std::alloc::Allocator>::allocate` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:243:9: 243:39
    = note: inside `alloc::alloc::exchange_malloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:332:11: 332:34
    = note: inside `std::boxed::Box::<usize>::new` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/boxed.rs:258:9: 258:20
note: inside `main`
   --> src/main.rs:6:25
    |
6   |   let  b1: Box<usize> = Box::new(18_446_744_073_709_551_615);
    |                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

note: the evaluated program leaked memory, pass `-Zmiri-ignore-leaks` to disable this check

error: aborting due to 1 previous error; 1 warning emitted


```

## a-code_full_rust/a-use_after_free_full_rust_literals/boxed_bool#1

Automatic label: UAF. Rule: dereference primary span. Operation: `*raw`

```text
error: Undefined Behavior: memory access failed: alloc1200 has been freed, so this pointer is dangling
  --> src/main.rs:11:23
   |
11 |    let val = unsafe { *raw }; // DEREF after free: UB
   |                       ^^^^ memory access failed: alloc1200 has been freed, so this pointer is dangling
   |
   = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
   = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
help: alloc1200 was allocated here:
  --> src/main.rs:3:25
   |
3  |    let  b1: Box<bool> = Box::new(true);
   |                         ^^^^^^^^^^^^^^
help: alloc1200 was deallocated here:
  --> src/main.rs:10:4
   |
10 |    drop(b1_again);
   |    ^^^^^^^^^^^^^^
   = note: BACKTRACE (of the first span):
   = note: inside `main` at src/main.rs:11:23: 11:27

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error


```

## a-code_full_rust/a-use_after_free_full_rust_literals/boxed_char#1

Automatic label: UAF. Rule: dereference primary span. Operation: `*raw`

```text
error: Undefined Behavior: memory access failed: alloc1200 has been freed, so this pointer is dangling
  --> src/main.rs:13:23
   |
13 |    let val = unsafe { *raw }; // DEREF after free: UB
   |                       ^^^^ memory access failed: alloc1200 has been freed, so this pointer is dangling
   |
   = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
   = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
help: alloc1200 was allocated here:
  --> src/main.rs:3:25
   |
3  |    let  b1: Box<char> = Box::new('a');
   |                         ^^^^^^^^^^^^^
help: alloc1200 was deallocated here:
  --> src/main.rs:12:4
   |
12 |    drop(b1_again);
   |    ^^^^^^^^^^^^^^
   = note: BACKTRACE (of the first span):
   = note: inside `main` at src/main.rs:13:23: 13:27

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error


```

## a-code_full_rust/a-use_after_free_full_rust_literals/boxed_f32#1

Automatic label: UAF. Rule: dereference primary span. Operation: `*raw`

```text
error: Undefined Behavior: memory access failed: alloc1200 has been freed, so this pointer is dangling
  --> src/main.rs:13:23
   |
13 |    let val = unsafe { *raw }; // DEREF after free: UB
   |                       ^^^^ memory access failed: alloc1200 has been freed, so this pointer is dangling
   |
   = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
   = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
help: alloc1200 was allocated here:
  --> src/main.rs:3:27
   |
3  |       let  b1: Box<f32> = Box::new(-113.75);
   |                           ^^^^^^^^^^^^^^^^^
help: alloc1200 was deallocated here:
  --> src/main.rs:12:4
   |
12 |    drop(b1_again);
   |    ^^^^^^^^^^^^^^
   = note: BACKTRACE (of the first span):
   = note: inside `main` at src/main.rs:13:23: 13:27

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error


```

## a-code_full_rust/a-use_after_free_full_rust_literals/boxed_f64#1

Automatic label: UAF. Rule: dereference primary span. Operation: `*raw`

```text
error: Undefined Behavior: memory access failed: alloc1200 has been freed, so this pointer is dangling
  --> src/main.rs:11:22
   |
11 |   let val = unsafe { *raw }; // DEREF after free: UB
   |                      ^^^^ memory access failed: alloc1200 has been freed, so this pointer is dangling
   |
   = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
   = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
help: alloc1200 was allocated here:
  --> src/main.rs:3:23
   |
3  |   let  b1: Box<f64> = Box::new(2.2204460492503131E-16f64);
   |                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
help: alloc1200 was deallocated here:
  --> src/main.rs:10:3
   |
10 |   drop(b1_again);
   |   ^^^^^^^^^^^^^^
   = note: BACKTRACE (of the first span):
   = note: inside `main` at src/main.rs:11:22: 11:26

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error


```

## a-code_full_rust/a-use_after_free_full_rust_literals/boxed_i128#1

Automatic label: UAF. Rule: dereference primary span. Operation: `*raw`

```text
error: Undefined Behavior: memory access failed: alloc1200 has been freed, so this pointer is dangling
  --> src/main.rs:12:22
   |
12 |   let val = unsafe { *raw }; // DEREF after free: UB
   |                      ^^^^ memory access failed: alloc1200 has been freed, so this pointer is dangling
   |
   = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
   = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
help: alloc1200 was allocated here:
  --> src/main.rs:3:24
   |
3  |   let  b1: Box<i128> = Box::new(-170141183460469231731687303715884105728);
   |                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
help: alloc1200 was deallocated here:
  --> src/main.rs:11:3
   |
11 |   drop(b1_again);
   |   ^^^^^^^^^^^^^^
   = note: BACKTRACE (of the first span):
   = note: inside `main` at src/main.rs:12:22: 12:26

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error


```

## a-code_full_rust/a-use_after_free_full_rust_literals/boxed_i16#1

Automatic label: UAF. Rule: dereference primary span. Operation: `*raw`

```text
error: Undefined Behavior: memory access failed: alloc1200 has been freed, so this pointer is dangling
  --> src/main.rs:14:24
   |
14 |     let val = unsafe { *raw }; // DEREF after free: UB
   |                        ^^^^ memory access failed: alloc1200 has been freed, so this pointer is dangling
   |
   = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
   = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
help: alloc1200 was allocated here:
  --> src/main.rs:3:25
   |
3  |     let  b1: Box<i16> = Box::new(-32_768);
   |                         ^^^^^^^^^^^^^^^^^
help: alloc1200 was deallocated here:
  --> src/main.rs:13:5
   |
13 |     drop(b1_again);
   |     ^^^^^^^^^^^^^^
   = note: BACKTRACE (of the first span):
   = note: inside `main` at src/main.rs:14:24: 14:28

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error


```

## a-code_full_rust/a-use_after_free_full_rust_literals/boxed_i32#1

Automatic label: UAF. Rule: dereference primary span. Operation: `*raw`

```text
error: Undefined Behavior: memory access failed: alloc1200 has been freed, so this pointer is dangling
  --> src/main.rs:12:22
   |
12 |   let val = unsafe { *raw }; // DEREF after free: UB
   |                      ^^^^ memory access failed: alloc1200 has been freed, so this pointer is dangling
   |
   = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
   = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
help: alloc1200 was allocated here:
  --> src/main.rs:3:23
   |
3  |   let  b1: Box<i32> = Box::new(-2_147_483_648);
   |                       ^^^^^^^^^^^^^^^^^^^^^^^^
help: alloc1200 was deallocated here:
  --> src/main.rs:11:3
   |
11 |   drop(b1_again);
   |   ^^^^^^^^^^^^^^
   = note: BACKTRACE (of the first span):
   = note: inside `main` at src/main.rs:12:22: 12:26

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error


```

## a-code_full_rust/a-use_after_free_full_rust_literals/boxed_i64#1

Automatic label: UAF. Rule: dereference primary span. Operation: `*raw`

```text
error: Undefined Behavior: memory access failed: alloc1200 has been freed, so this pointer is dangling
  --> src/main.rs:11:22
   |
11 |   let val = unsafe { *raw }; // DEREF after free: UB
   |                      ^^^^ memory access failed: alloc1200 has been freed, so this pointer is dangling
   |
   = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
   = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
help: alloc1200 was allocated here:
  --> src/main.rs:3:23
   |
3  |   let  b1: Box<i64> = Box::new(-9_223_372_036_854_775_808);
   |                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
help: alloc1200 was deallocated here:
  --> src/main.rs:10:3
   |
10 |   drop(b1_again);
   |   ^^^^^^^^^^^^^^
   = note: BACKTRACE (of the first span):
   = note: inside `main` at src/main.rs:11:22: 11:26

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error


```

## a-code_full_rust/a-use_after_free_full_rust_literals/boxed_i8#1

Automatic label: UAF. Rule: dereference primary span. Operation: `*raw`

```text
error: Undefined Behavior: memory access failed: alloc1200 has been freed, so this pointer is dangling
  --> src/main.rs:12:24
   |
12 |     let val = unsafe { *raw }; // DEREF after free: UB
   |                        ^^^^ memory access failed: alloc1200 has been freed, so this pointer is dangling
   |
   = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
   = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
help: alloc1200 was allocated here:
  --> src/main.rs:3:24
   |
3  |     let  b1: Box<i8> = Box::new(-1);
   |                        ^^^^^^^^^^^^
help: alloc1200 was deallocated here:
  --> src/main.rs:11:5
   |
11 |     drop(b1_again);
   |     ^^^^^^^^^^^^^^
   = note: BACKTRACE (of the first span):
   = note: inside `main` at src/main.rs:12:24: 12:28

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error


```

## a-code_full_rust/a-use_after_free_full_rust_literals/boxed_isize#1

Automatic label: UAF. Rule: dereference primary span. Operation: `*raw`

```text
error: Undefined Behavior: memory access failed: alloc1200 has been freed, so this pointer is dangling
  --> src/main.rs:13:23
   |
13 |    let val = unsafe { *raw }; // DEREF after free: UB
   |                       ^^^^ memory access failed: alloc1200 has been freed, so this pointer is dangling
   |
   = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
   = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
help: alloc1200 was allocated here:
  --> src/main.rs:3:26
   |
3  |    let  b1: Box<isize> = Box::new(-9_223_372_036_854_775_808);
   |                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
help: alloc1200 was deallocated here:
  --> src/main.rs:12:4
   |
12 |    drop(b1_again);
   |    ^^^^^^^^^^^^^^
   = note: BACKTRACE (of the first span):
   = note: inside `main` at src/main.rs:13:23: 13:27

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error


```

## a-code_full_rust/a-use_after_free_full_rust_literals/boxed_u128#1

Automatic label: UAF. Rule: dereference primary span. Operation: `*raw`

```text
error: Undefined Behavior: memory access failed: alloc1200 has been freed, so this pointer is dangling
  --> src/main.rs:14:24
   |
14 |     let val = unsafe { *raw }; // DEREF after free: UB
   |                        ^^^^ memory access failed: alloc1200 has been freed, so this pointer is dangling
   |
   = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
   = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
help: alloc1200 was allocated here:
  --> src/main.rs:3:26
   |
3  |     let  b1: Box<u128> = Box::new(340_282_366_920_938_463_463_374_607_431_768_211_455);
   |                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
help: alloc1200 was deallocated here:
  --> src/main.rs:13:5
   |
13 |     drop(b1_again);
   |     ^^^^^^^^^^^^^^
   = note: BACKTRACE (of the first span):
   = note: inside `main` at src/main.rs:14:24: 14:28

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error


```

## a-code_full_rust/a-use_after_free_full_rust_literals/boxed_u16#1

Automatic label: UAF. Rule: dereference primary span. Operation: `*raw`

```text
error: Undefined Behavior: memory access failed: alloc1200 has been freed, so this pointer is dangling
  --> src/main.rs:13:24
   |
13 |     let val = unsafe { *raw }; // DEREF after free: UB
   |                        ^^^^ memory access failed: alloc1200 has been freed, so this pointer is dangling
   |
   = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
   = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
help: alloc1200 was allocated here:
  --> src/main.rs:3:25
   |
3  |     let  b1: Box<u16> = Box::new(65535);
   |                         ^^^^^^^^^^^^^^^
help: alloc1200 was deallocated here:
  --> src/main.rs:12:5
   |
12 |     drop(b1_again);
   |     ^^^^^^^^^^^^^^
   = note: BACKTRACE (of the first span):
   = note: inside `main` at src/main.rs:13:24: 13:28

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error


```

## a-code_full_rust/a-use_after_free_full_rust_literals/boxed_u32#1

Automatic label: UAF. Rule: dereference primary span. Operation: `*raw`

```text
error: Undefined Behavior: memory access failed: alloc1200 has been freed, so this pointer is dangling
  --> src/main.rs:12:24
   |
12 |     let val = unsafe { *raw }; // DEREF after free: UB
   |                        ^^^^ memory access failed: alloc1200 has been freed, so this pointer is dangling
   |
   = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
   = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
help: alloc1200 was allocated here:
  --> src/main.rs:3:25
   |
3  |     let  b1: Box<u32> = Box::new(4294967295);
   |                         ^^^^^^^^^^^^^^^^^^^^
help: alloc1200 was deallocated here:
  --> src/main.rs:11:5
   |
11 |     drop(b1_again);
   |     ^^^^^^^^^^^^^^
   = note: BACKTRACE (of the first span):
   = note: inside `main` at src/main.rs:12:24: 12:28

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error


```

## a-code_full_rust/a-use_after_free_full_rust_literals/boxed_u64#1

Automatic label: UAF. Rule: dereference primary span. Operation: `*raw`

```text
error: Undefined Behavior: memory access failed: alloc1200 has been freed, so this pointer is dangling
  --> src/main.rs:12:24
   |
12 |     let val = unsafe { *raw }; // DEREF after free: UB
   |                        ^^^^ memory access failed: alloc1200 has been freed, so this pointer is dangling
   |
   = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
   = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
help: alloc1200 was allocated here:
  --> src/main.rs:3:25
   |
3  |     let  b1: Box<u64> = Box::new(18_446_744_073_709_551_615);
   |                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
help: alloc1200 was deallocated here:
  --> src/main.rs:11:5
   |
11 |     drop(b1_again);
   |     ^^^^^^^^^^^^^^
   = note: BACKTRACE (of the first span):
   = note: inside `main` at src/main.rs:12:24: 12:28

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error


```

## a-code_full_rust/a-use_after_free_full_rust_literals/boxed_u8#1

Automatic label: UAF. Rule: dereference primary span. Operation: `*raw`

```text
error: Undefined Behavior: memory access failed: alloc1200 has been freed, so this pointer is dangling
  --> src/main.rs:12:24
   |
12 |     let val = unsafe { *raw }; // DEREF after free: UB!
   |                        ^^^^ memory access failed: alloc1200 has been freed, so this pointer is dangling
   |
   = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
   = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
help: alloc1200 was allocated here:
  --> src/main.rs:3:24
   |
3  |     let  b1: Box<u8> = Box::new(0);
   |                        ^^^^^^^^^^^
help: alloc1200 was deallocated here:
  --> src/main.rs:11:5
   |
11 |     drop(b1_again);
   |     ^^^^^^^^^^^^^^
   = note: BACKTRACE (of the first span):
   = note: inside `main` at src/main.rs:12:24: 12:28

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error


```

## a-code_full_rust/a-use_after_free_full_rust_literals/boxed_usize#1

Automatic label: UAF. Rule: dereference primary span. Operation: `*raw`

```text
error: Undefined Behavior: memory access failed: alloc1200 has been freed, so this pointer is dangling
  --> src/main.rs:12:24
   |
12 |     let val = unsafe { *raw }; // DEREF after free: UB
   |                        ^^^^ memory access failed: alloc1200 has been freed, so this pointer is dangling
   |
   = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
   = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
help: alloc1200 was allocated here:
  --> src/main.rs:3:27
   |
3  |     let  b1: Box<usize> = Box::new(18_446_744_073_709_551_615);
   |                           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
help: alloc1200 was deallocated here:
  --> src/main.rs:11:5
   |
11 |     drop(b1_again);
   |     ^^^^^^^^^^^^^^
   = note: BACKTRACE (of the first span):
   = note: inside `main` at src/main.rs:12:24: 12:28

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error


```

## a-code_full_rust/closure_df#1

Automatic label: OTHER_UB. Rule: Box pointer validity check before deallocation/access. Operation: `Box(unsafe { Unique::new_unchecked(raw) }, alloc)`

```text
error: Undefined Behavior: out-of-bounds pointer use: alloc1188 has been freed, so this pointer is dangling
    --> /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/boxed.rs:1048:9
     |
1048 |         Box(unsafe { Unique::new_unchecked(raw) }, alloc)
     |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ out-of-bounds pointer use: alloc1188 has been freed, so this pointer is dangling
     |
     = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
     = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
help: alloc1188 was allocated here:
    --> src/main.rs:27:13
     |
27   |     let b = Box::new(42);
     |             ^^^^^^^^^^^^
help: alloc1188 was deallocated here:
    --> src/main.rs:35:9
     |
35   |         drop(Box::from_raw(ptr));
     |         ^^^^^^^^^^^^^^^^^^^^^^^^
     = note: BACKTRACE (of the first span):
     = note: inside `std::boxed::Box::<i32>::from_raw_in` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/boxed.rs:1048:9: 1048:58
     = note: inside `std::boxed::Box::<i32>::from_raw` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/boxed.rs:992:18: 992:48
note: inside closure
    --> src/main.rs:37:14
     |
37   |         drop(Box::from_raw(ptr));
     |              ^^^^^^^^^^^^^^^^^^
note: inside `main`
    --> src/main.rs:41:5
     |
41   |     double_free();
     |     ^^^^^^^^^^^^^

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error; 1 warning emitted


```

## a-code_full_rust/cstring_df_only_rust#1

Automatic label: UAF. Rule: memory-accessing library call primary span. Operation: `strlen(ptr)`

```text
error: Undefined Behavior: memory access failed: alloc1228 has been freed, so this pointer is dangling
   --> /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/ffi/c_str.rs:411:23
    |
411 |             let len = strlen(ptr) + 1; // Including the NUL byte
    |                       ^^^^^^^^^^^ memory access failed: alloc1228 has been freed, so this pointer is dangling
    |
    = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
    = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
help: alloc1228 was allocated here:
   --> src/main.rs:12:20
    |
12  |     let c_string = CString::new("ciao").unwrap();
    |                    ^^^^^^^^^^^^^^^^^^^^
help: alloc1228 was deallocated here:
   --> src/main.rs:21:9
    |
21  |         drop(reclaimed1);
    |         ^^^^^^^^^^^^^^^^
    = note: BACKTRACE (of the first span):
    = note: inside `std::ffi::CString::from_raw` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/ffi/c_str.rs:411:23: 411:34
note: inside `main`
   --> src/main.rs:24:26
    |
24  |         let reclaimed2 = CString::from_raw(ptr);
    |                          ^^^^^^^^^^^^^^^^^^^^^^

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error; 5 warnings emitted


```

## a-code_full_rust/cstringcargo_enum_df_only_rust#1

Automatic label: UAF. Rule: memory-accessing library call primary span. Operation: `strlen(ptr)`

```text
error: Undefined Behavior: memory access failed: alloc1342 has been freed, so this pointer is dangling
   --> /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/ffi/c_str.rs:411:23
    |
411 |             let len = strlen(ptr) + 1; // Including the NUL byte
    |                       ^^^^^^^^^^^ memory access failed: alloc1342 has been freed, so this pointer is dangling
    |
    = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
    = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
help: alloc1342 was allocated here:
   --> src/main.rs:17:40
    |
17  |        let c_name_ptr: *mut i8 = match CString::new(name) {
    |                                        ^^^^^^^^^^^^^^^^^^
help: alloc1342 was deallocated here:
   --> src/main.rs:29:50
    |
29  |             let _ = CString::from_raw(c_name_ptr);
    |                                                  ^
    = note: BACKTRACE (of the first span):
    = note: inside `std::ffi::CString::from_raw` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/ffi/c_str.rs:411:23: 411:34
note: inside `main`
   --> src/main.rs:35:21
    |
35  |             let _ = CString::from_raw(c_name_ptr);
    |                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error; 1 warning emitted


```

## a-code_full_rust/drop_raw_ptr_no_free#1

Automatic label: ML. Rule: explicit leak header. Operation: `memory leaked: alloc1194 (Rust heap, size: 4, align: 4), allocated here:`

```text
error: memory leaked: alloc1194 (Rust heap, size: 4, align: 4), allocated here:
   --> /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:100:9
    |
100 |         __rust_alloc(layout.size(), layout.align())
    |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: BACKTRACE:
    = note: inside `std::alloc::alloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:100:9: 100:52
    = note: inside `std::alloc::Global::alloc_impl` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:183:73: 183:86
    = note: inside `<std::alloc::Global as std::alloc::Allocator>::allocate` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:243:9: 243:39
    = note: inside `alloc::alloc::exchange_malloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:332:11: 332:34
    = note: inside `std::boxed::Box::<i32>::new` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/boxed.rs:258:9: 258:20
note: inside `main`
   --> src/main.rs:2:17
    |
2   |     let boxed = Box::new(42_i32);
    |                 ^^^^^^^^^^^^^^^^

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

note: the evaluated program leaked memory, pass `-Zmiri-ignore-leaks` to disable this check

error: aborting due to 1 previous error; 1 warning emitted


```

## a-code_full_rust/explicit_drop_df_only_rust#1

Automatic label: OTHER_UB. Rule: Box pointer validity check before deallocation/access. Operation: `Box(unsafe { Unique::new_unchecked(raw) }, alloc)`

```text
error: Undefined Behavior: out-of-bounds pointer use: alloc1188 has been freed, so this pointer is dangling
    --> /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/boxed.rs:1048:9
     |
1048 |         Box(unsafe { Unique::new_unchecked(raw) }, alloc)
     |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ out-of-bounds pointer use: alloc1188 has been freed, so this pointer is dangling
     |
     = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
     = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
help: alloc1188 was allocated here:
    --> src/main.rs:3:13
     |
3    |     let b = Box::new(6);
     |             ^^^^^^^^^^^
help: alloc1188 was deallocated here:
    --> src/main.rs:7:9
     |
7    |         drop(Box::from_raw(ptr));
     |         ^^^^^^^^^^^^^^^^^^^^^^^^
     = note: BACKTRACE (of the first span):
     = note: inside `std::boxed::Box::<i32>::from_raw_in` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/boxed.rs:1048:9: 1048:58
     = note: inside `std::boxed::Box::<i32>::from_raw` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/boxed.rs:992:18: 992:48
note: inside `main`
    --> src/main.rs:8:14
     |
8    |         drop(Box::from_raw(ptr));
     |              ^^^^^^^^^^^^^^^^^^

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error


```

## a-code_full_rust/std_mem_forget_mem_leak_rust#1

Automatic label: ML. Rule: explicit leak header. Operation: `memory leaked: alloc1194 (Rust heap, size: 16, align: 8), allocated here:`

```text
error: memory leaked: alloc1194 (Rust heap, size: 16, align: 8), allocated here:
   --> /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:100:9
    |
100 |         __rust_alloc(layout.size(), layout.align())
    |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: BACKTRACE:
    = note: inside `std::alloc::alloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:100:9: 100:52
    = note: inside `std::alloc::Global::alloc_impl` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:183:73: 183:86
    = note: inside `<std::alloc::Global as std::alloc::Allocator>::allocate` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:243:9: 243:39
    = note: inside `alloc::alloc::exchange_malloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:332:11: 332:34
    = note: inside `std::boxed::Box::<&str>::new` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/boxed.rs:258:9: 258:20
note: inside `main`
   --> src/main.rs:6:13
    |
6   |     let p = Box::new("astro");
    |             ^^^^^^^^^^^^^^^^^

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

note: the evaluated program leaked memory, pass `-Zmiri-ignore-leaks` to disable this check

error: aborting due to 1 previous error


```

## a-code_full_rust/struct_point_df_only_rust#1

Automatic label: OTHER_UB. Rule: Box pointer validity check before deallocation/access. Operation: `Box(unsafe { Unique::new_unchecked(raw) }, alloc)`

```text
error: Undefined Behavior: out-of-bounds pointer use: alloc1262 has been freed, so this pointer is dangling
    --> /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/boxed.rs:1048:9
     |
1048 |         Box(unsafe { Unique::new_unchecked(raw) }, alloc)
     |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ out-of-bounds pointer use: alloc1262 has been freed, so this pointer is dangling
     |
     = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
     = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
help: alloc1262 was allocated here:
    --> src/main.rs:14:5
     |
14   |     Box::new(Point { x, y })
     |     ^^^^^^^^^^^^^^^^^^^^^^^^
help: alloc1262 was deallocated here:
    --> src/main.rs:44:43
     |
44   |     let _ = unsafe { Box::from_raw(raw2) };
     |                                           ^
     = note: BACKTRACE (of the first span):
     = note: inside `std::boxed::Box::<Point>::from_raw_in` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/boxed.rs:1048:9: 1048:58
     = note: inside `std::boxed::Box::<Point>::from_raw` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/boxed.rs:992:18: 992:48
note: inside `main`
    --> src/main.rs:45:22
     |
45   |     let _ = unsafe { Box::from_raw(raw2) };
     |                      ^^^^^^^^^^^^^^^^^^^

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error


```

## a-code_full_rust/struct_point_mem_leak#1

Automatic label: ML. Rule: explicit leak header. Operation: `memory leaked: alloc1206 (Rust heap, size: 2, align: 1), allocated here:`

```text
error: memory leaked: alloc1206 (Rust heap, size: 2, align: 1), allocated here:
   --> /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:100:9
    |
100 |         __rust_alloc(layout.size(), layout.align())
    |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: BACKTRACE:
    = note: inside `std::alloc::alloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:100:9: 100:52
    = note: inside `std::alloc::Global::alloc_impl` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:183:73: 183:86
    = note: inside `<std::alloc::Global as std::alloc::Allocator>::allocate` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:243:9: 243:39
    = note: inside `alloc::alloc::exchange_malloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:332:11: 332:34
    = note: inside `std::boxed::Box::<Point>::new` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/boxed.rs:258:9: 258:20
note: inside `build_boxed_point`
   --> src/main.rs:14:5
    |
14  |     Box::new(Point { x, y, })
    |     ^^^^^^^^^^^^^^^^^^^^^^^^^
note: inside `main`
   --> src/main.rs:27:18
    |
27  |     let boxed1 = build_boxed_point(0, 5);
    |                  ^^^^^^^^^^^^^^^^^^^^^^^

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

note: the evaluated program leaked memory, pass `-Zmiri-ignore-leaks` to disable this check

error: aborting due to 1 previous error


```

## a-code_full_rust/uaf_read_ptr#1

Automatic label: OTHER_UB. Rule: explicit non-target UB header. Operation: `Undefined Behavior: incorrect layout on deallocation: alloc1235 has size 5 and alignment 1, but gave size 1 and alignment 1`

```text
error: Undefined Behavior: incorrect layout on deallocation: alloc1235 has size 5 and alignment 1, but gave size 1 and alignment 1
   --> /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:119:14
    |
119 |     unsafe { __rust_dealloc(ptr, layout.size(), layout.align()) }
    |              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ incorrect layout on deallocation: alloc1235 has size 5 and alignment 1, but gave size 1 and alignment 1
    |
    = help: this indicates a bug in the program: it performed an invalid operation, and caused Undefined Behavior
    = help: see https://doc.rust-lang.org/nightly/reference/behavior-considered-undefined.html for further information
    = note: BACKTRACE:
    = note: inside `std::alloc::dealloc` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:119:14: 119:64
    = note: inside `<std::alloc::Global as std::alloc::Allocator>::deallocate` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/alloc.rs:256:22: 256:51
    = note: inside `<std::boxed::Box<i8> as std::ops::Drop>::drop` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/alloc/src/boxed.rs:1287:17: 1287:66
    = note: inside `std::ptr::drop_in_place::<std::boxed::Box<i8>> - shim(Some(std::boxed::Box<i8>))` at /usr/src/mirilli/rust-install/lib/rustlib/src/rust/library/core/src/ptr/mod.rs:542:1: 542:56
note: inside `main`
   --> src/main.rs:10:40
    |
10  |   let _ = unsafe { Box::from_raw(ptr) };
    |                                        ^

note: some details are omitted, run with `MIRIFLAGS=-Zmiri-backtrace=full` for a verbose backtrace

error: aborting due to 1 previous error


```
