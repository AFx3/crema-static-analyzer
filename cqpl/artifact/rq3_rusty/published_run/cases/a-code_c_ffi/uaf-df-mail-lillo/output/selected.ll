; ModuleID = 'rusty-main-module'
source_filename = "rusty-main-module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"std::sys::common::thread_local::fast_local::Key<core::cell::Cell<(u64, u64)>>" = type { %"std::sys::common::thread_local::lazy::LazyKeyInner<core::cell::Cell<(u64, u64)>>", i8, [7 x i8] }
%"std::sys::common::thread_local::lazy::LazyKeyInner<core::cell::Cell<(u64, u64)>>" = type { %"core::cell::UnsafeCell<core::option::Option<core::cell::Cell<(u64, u64)>>>" }
%"core::cell::UnsafeCell<core::option::Option<core::cell::Cell<(u64, u64)>>>" = type { %"core::option::Option<core::cell::Cell<(u64, u64)>>" }
%"core::option::Option<core::cell::Cell<(u64, u64)>>" = type { i64, [2 x i64] }
%"core::sync::atomic::AtomicUsize" = type { i64 }
%"core::marker::PhantomData<i32>" = type {}

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hb68f54d4f870eaccE", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h6e9e2f7a70f57debE", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17ha2cdc11dbbc9f48cE", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17ha2cdc11dbbc9f48cE" }>, align 8, !dbg !0
@alloc_38a9d1c1fccd92e612dd2762da060982 = private unnamed_addr constant <{}> zeroinitializer, align 1
@alloc_3ba7eeeabd3d9c4a56f56d0cfe62277d = private unnamed_addr constant <{ [11 x i8] }> <{ [11 x i8] c"src/main.rs" }>, align 1
@alloc_8187c4230d344a01a95933403000786a = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_3ba7eeeabd3d9c4a56f56d0cfe62277d, [16 x i8] c"\0B\00\00\00\00\00\00\00\09\00\00\00\1C\00\00\00" }>, align 8
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1
@alloc_ec595fc0e82ef92fc59bd74f68296eae = private unnamed_addr constant <{ [73 x i8] }> <{ [73 x i8] c"assertion failed: 0 < pointee_size && pointee_size <= isize::MAX as usize" }>, align 1
@alloc_e60fd291d40bce8510e2de59d7e5edb3 = private unnamed_addr constant <{ [81 x i8] }> <{ [81 x i8] c"/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/const_ptr.rs" }>, align 1
@alloc_5cf89b2dc0fd21188c378fbdb8004940 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_e60fd291d40bce8510e2de59d7e5edb3, [16 x i8] c"Q\00\00\00\00\00\00\00\1E\03\00\00\09\00\00\00" }>, align 8
@str.0 = internal constant [72 x i8] c"attempted to zero-initialize type `std::path::PathBuf`, which is invalid"
@str.1 = internal constant [75 x i8] c"attempted to zero-initialize type `alloc::string::String`, which is invalid"
@alloc_7f47db5a3f978d2c06d1c89027a2cd73 = private unnamed_addr constant <{ [91 x i8] }> <{ [91 x i8] c"/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/iter/adapters/enumerate.rs" }>, align 1
@alloc_4b29385b98a9211c61098b0cc92676ea = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_7f47db5a3f978d2c06d1c89027a2cd73, [16 x i8] c"[\00\00\00\00\00\00\001\00\00\00\09\00\00\00" }>, align 8
@str.2 = internal constant [28 x i8] c"attempt to add with overflow"
@alloc_31365cfefba383c4d2bf6b6a04cc10aa = private unnamed_addr constant <{ [17 x i8] }> <{ [17 x i8] c"capacity overflow" }>, align 1
@alloc_f46abc98c715b23ffca66bc0b2445e96 = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_31365cfefba383c4d2bf6b6a04cc10aa, [8 x i8] c"\11\00\00\00\00\00\00\00" }>, align 8
@alloc_513570631223a12912d85da2bec3b15a = private unnamed_addr constant <{}> zeroinitializer, align 8
@alloc_73e5b09a0058024606ef48ecb218ef40 = private unnamed_addr constant <{ [94 x i8] }> <{ [94 x i8] c"/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/vec/spec_from_iter_nested.rs" }>, align 1
@alloc_8eba74d93e634091618486e1f851f63c = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_73e5b09a0058024606ef48ecb218ef40, [16 x i8] c"^\00\00\00\00\00\00\00;\00\00\00\12\00\00\00" }>, align 8
@alloc_91c7fa63c3cfeaa3c795652d5cf060e4 = private unnamed_addr constant <{ [12 x i8] }> <{ [12 x i8] c"invalid args" }>, align 1
@alloc_560206a49c61adca6f3f0639a12632eb = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_91c7fa63c3cfeaa3c795652d5cf060e4, [8 x i8] c"\0C\00\00\00\00\00\00\00" }>, align 8
@alloc_33f8616dbd09cdbee3a04bcce5733bbd = private unnamed_addr constant <{ [75 x i8] }> <{ [75 x i8] c"/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/fmt/mod.rs" }>, align 1
@alloc_4b7b20d801a39226560bbb523e3d8b5f = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_33f8616dbd09cdbee3a04bcce5733bbd, [16 x i8] c"K\00\00\00\00\00\00\00+\01\00\00\0D\00\00\00" }>, align 8
@_ZN3std11collections4hash3map11RandomState3new4KEYS7__getit5__KEY17h9e3e4f9153120b1eE = external thread_local global %"std::sys::common::thread_local::fast_local::Key<core::cell::Cell<(u64, u64)>>"
@alloc_8a10683b6319c996e2618a53aad4500c = private unnamed_addr constant <{ ptr }> <{ ptr @_ZN3std11collections4hash3map11RandomState3new4KEYS7__getit17h6323cbaf41a7d759E }>, align 8
@alloc_2ee7ba9733a263ad3a32ba87b5ec3eae = private unnamed_addr constant <{ [70 x i8] }> <{ [70 x i8] c"cannot access a Thread Local Storage value during or after destruction" }>, align 1
@alloc_3d8658fb4f6b4754f0522b1cc72dd0b0 = private unnamed_addr constant <{ [79 x i8] }> <{ [79 x i8] c"/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/thread/local.rs" }>, align 1
@alloc_7644fd01151aab7dd69cfaa6ca041409 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_3d8658fb4f6b4754f0522b1cc72dd0b0, [16 x i8] c"O\00\00\00\00\00\00\00\F6\00\00\00\1A\00\00\00" }>, align 8
@alloc_d0776666182ad032bd1011cf266e2f3a = private unnamed_addr constant <{ [16 x i8] }> <{ [16 x i8] c"\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF\FF" }>, align 16
@alloc_6f725ce9b5a93c3388a160889785e5e7 = private unnamed_addr constant <{ [73 x i8] }> <{ [73 x i8] c"/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/io/mod.rs" }>, align 1
@alloc_41c4b845d2868fae235ed14b510d2fe2 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_6f725ce9b5a93c3388a160889785e5e7, [16 x i8] c"I\00\00\00\00\00\00\00\9F\07\00\00,\00\00\00" }>, align 8
@alloc_915544995c76d19b0d8d87d991dcd459 = private unnamed_addr constant <{ [1 x i8] }> <{ [1 x i8] c"#" }>, align 1
@alloc_8d68fcbc011419193bd208f22e2789d1 = private unnamed_addr constant <{ [28 x i8] }> <{ [28 x i8] c"failed to write whole buffer" }>, align 1
@alloc_78d696235fc639063c16f3f5a360b973 = private unnamed_addr constant <{ ptr, [9 x i8], [7 x i8] }> <{ ptr @alloc_8d68fcbc011419193bd208f22e2789d1, [9 x i8] c"\1C\00\00\00\00\00\00\00\17", [7 x i8] undef }>, align 8
@alloc_3853ae684cbcf60d6d61605f84a9d038 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_6f725ce9b5a93c3388a160889785e5e7, [16 x i8] c"I\00\00\00\00\00\00\00-\06\00\00!\00\00\00" }>, align 8
@vtable.3 = private unnamed_addr constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr92drop_in_place$LT$std..io..Write..write_fmt..Adapter$LT$std..sys..unix..stdio..Stderr$GT$$GT$17hb0850e010d7947d8E", [16 x i8] c"\10\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN80_$LT$std..io..Write..write_fmt..Adapter$LT$T$GT$$u20$as$u20$core..fmt..Write$GT$9write_str17h506df0c344f35d25E", ptr @_ZN4core3fmt5Write10write_char17hd7da66f509080aedE, ptr @_ZN4core3fmt5Write9write_fmt17hf82cb8ce7bf9f424E }>, align 8
@alloc_118e5dd62e18907a47aec3e2be501119 = private unnamed_addr constant <{ [15 x i8] }> <{ [15 x i8] c"formatter error" }>, align 1
@alloc_8bb4120231b65ad69880f6a736762954 = private unnamed_addr constant <{ ptr, [9 x i8], [7 x i8] }> <{ ptr @alloc_118e5dd62e18907a47aec3e2be501119, [9 x i8] c"\0F\00\00\00\00\00\00\00(", [7 x i8] undef }>, align 8
@vtable.4 = private unnamed_addr constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr76drop_in_place$LT$std..io..Write..write_fmt..Adapter$LT$std..fs..File$GT$$GT$17h564dded9033e55c5E", [16 x i8] c"\10\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN80_$LT$std..io..Write..write_fmt..Adapter$LT$T$GT$$u20$as$u20$core..fmt..Write$GT$9write_str17h8dbd2a32a32b6d8fE", ptr @_ZN4core3fmt5Write10write_char17hd85289f1b501ae67E, ptr @_ZN4core3fmt5Write9write_fmt17hd1487a5e970220d6E }>, align 8
@alloc_a500d906b91607583596fa15e63c2ada = private unnamed_addr constant <{ [40 x i8] }> <{ [40 x i8] c"internal error: entered unreachable code" }>, align 1
@alloc_f9c01581d5a46288bd3be0ad3dbeb9a0 = private unnamed_addr constant <{ [90 x i8] }> <{ [90 x i8] c"/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/io/error/repr_bitpacked.rs" }>, align 1
@alloc_a7a47785d1571a189a80aae9ae37fef3 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_f9c01581d5a46288bd3be0ad3dbeb9a0, [16 x i8] c"Z\00\00\00\00\00\00\00\18\01\00\00\0D\00\00\00" }>, align 8
@alloc_1ccfc410ce4ba7704b8709f0d6e60294 = private unnamed_addr constant <{ [51 x i8] }> <{ [51 x i8] c"fatal runtime error: thread local panicked on drop\0A" }>, align 1
@alloc_bc9a36428eaaa782b70a9d10c575dae1 = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_1ccfc410ce4ba7704b8709f0d6e60294, [8 x i8] c"3\00\00\00\00\00\00\00" }>, align 8
@alloc_5f55955de67e57c79064b537689facea = private unnamed_addr constant <{ [43 x i8] }> <{ [43 x i8] c"called `Option::unwrap()` on a `None` value" }>, align 1
@alloc_17e1c23973f34870cd409af28ccf2744 = private unnamed_addr constant <{ [77 x i8] }> <{ [77 x i8] c"/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/thread/mod.rs" }>, align 1
@alloc_cc14d5a462d0a271c6bb16721609157b = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_17e1c23973f34870cd409af28ccf2744, [16 x i8] c"M\00\00\00\00\00\00\00\9F\05\00\00(\00\00\00" }>, align 8
@alloc_be9836e1b593081b1ab20b83deacdcd3 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_17e1c23973f34870cd409af28ccf2744, [16 x i8] c"M\00\00\00\00\00\00\00\9F\05\00\00I\00\00\00" }>, align 8
@alloc_e3605bf48dd8479a638909176cc37fce = private unnamed_addr constant <{ [22 x i8] }> <{ [22 x i8] c"failed to spawn thread" }>, align 1
@alloc_d4c96d2c7eabb6c25e17745163af9644 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_17e1c23973f34870cd409af28ccf2744, [16 x i8] c"M\00\00\00\00\00\00\00\AE\02\00\00\1D\00\00\00" }>, align 8
@alloc_498705839b3ae85466bce6e7ebfe4996 = private unnamed_addr constant <{ [47 x i8] }> <{ [47 x i8] c"thread name may not contain interior null bytes" }>, align 1
@alloc_8780c6ec49cb871cb573d8b47923f0e3 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_17e1c23973f34870cd409af28ccf2744, [16 x i8] c"M\00\00\00\00\00\00\00\DC\01\00\00 \00\00\00" }>, align 8
@vtable.5 = private unnamed_addr constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr145drop_in_place$LT$std..thread..Builder..spawn_unchecked_$LT$cc..spawn..$u7b$$u7b$closure$u7d$$u7d$$C$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hf30e72a5f9659da8E", [16 x i8] c"H\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hb487727425e50bc3E" }>, align 8
@vtable.6 = private unnamed_addr constant <{ ptr, [16 x i8], ptr, ptr }> <{ ptr @"_ZN4core3ptr77drop_in_place$LT$std..panicking..begin_panic..PanicPayload$LT$$RF$str$GT$$GT$17ha070313326088dd9E", [16 x i8] c"\10\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN91_$LT$std..panicking..begin_panic..PanicPayload$LT$A$GT$$u20$as$u20$core..panic..BoxMeUp$GT$8take_box17hd0a2f67c4cbd9518E", ptr @"_ZN91_$LT$std..panicking..begin_panic..PanicPayload$LT$A$GT$$u20$as$u20$core..panic..BoxMeUp$GT$3get17h12f8b08a30ccb478E" }>, align 8
@_ZN3std9panicking11panic_count18GLOBAL_PANIC_COUNT17hdd93fb20fc1007c0E = external global %"core::sync::atomic::AtomicUsize"
@vtable.7 = private unnamed_addr constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr42drop_in_place$LT$alloc..string..String$GT$17h3e59e13fcf99300fE", [16 x i8] c"\18\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN58_$LT$alloc..string..String$u20$as$u20$core..fmt..Write$GT$9write_str17h232658c58ed90a4bE", ptr @"_ZN58_$LT$alloc..string..String$u20$as$u20$core..fmt..Write$GT$10write_char17hd24dfc5abef2dcedE", ptr @_ZN4core3fmt5Write9write_fmt17hc4c5ca194b227cf0E }>, align 8
@alloc_cc656815297f75969399c3f4b1ad3de4 = private unnamed_addr constant <{ [55 x i8] }> <{ [55 x i8] c"a Display implementation returned an error unexpectedly" }>, align 1
@alloc_3b3e8c3fd739bf0d624af8ac4d150915 = private unnamed_addr constant <{ [75 x i8] }> <{ [75 x i8] c"/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/string.rs" }>, align 1
@alloc_103e9ab93f003cf31d04bca29580167a = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_3b3e8c3fd739bf0d624af8ac4d150915, [16 x i8] c"K\00\00\00\00\00\00\00\DD\09\00\00\0E\00\00\00" }>, align 8
@vtable.8 = private unnamed_addr constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr54drop_in_place$LT$$RF$mut$u20$alloc..string..String$GT$17h0b60401374ac7bd4E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN50_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$9write_str17h5b5bd2b56428bf67E", ptr @"_ZN50_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$10write_char17he04f5d557cdab85bE", ptr @"_ZN50_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$9write_fmt17h5fac5e6d970ed8eaE" }>, align 8
@vtable.9 = private unnamed_addr constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr88drop_in_place$LT$$RF$mut$u20$std..io..Write..write_fmt..Adapter$LT$std..fs..File$GT$$GT$17h7dafdd1e6ac65979E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN50_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$9write_str17hc91522923a37c801E", ptr @"_ZN50_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$10write_char17h6724db407222d3a7E", ptr @"_ZN50_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$9write_fmt17h8680b3ac49cb2b1eE" }>, align 8
@vtable.a = private unnamed_addr constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr104drop_in_place$LT$$RF$mut$u20$std..io..Write..write_fmt..Adapter$LT$std..sys..unix..stdio..Stderr$GT$$GT$17h19395f6d98074ddeE", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN50_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$9write_str17h05d8d486cd61f04bE", ptr @"_ZN50_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$10write_char17hd72f415aeac933c6E", ptr @"_ZN50_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$9write_fmt17ha46185d75998022fE" }>, align 8
@vtable.b = private unnamed_addr constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr46drop_in_place$LT$$RF$alloc..string..String$GT$17h88a74b788d537230E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17he0ac0a6d4a0642ceE" }>, align 8
@vtable.c = private unnamed_addr constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr51drop_in_place$LT$$RF$std..ffi..os_str..OsString$GT$17h9b4a72eb225c317bE", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17h34543778541cf204E" }>, align 8
@vtable.d = private unnamed_addr constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr29drop_in_place$LT$$RF$bool$GT$17hf357cb2ac6ec3438E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17h1aaecbed244b3e2cE" }>, align 8
@vtable.e = private unnamed_addr constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr74drop_in_place$LT$$RF$core..option..Option$LT$alloc..string..String$GT$$GT$17hb9dfc21d71001c14E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17h855ef391caed6adcE" }>, align 8
@vtable.f = private unnamed_addr constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr106drop_in_place$LT$$RF$$LP$alloc..string..String$C$core..option..Option$LT$alloc..string..String$GT$$RP$$GT$17h702f65487fff2d03E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17h16149e97fbb7cbb1E" }>, align 8
@vtable.g = private unnamed_addr constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr88drop_in_place$LT$$RF$$LP$std..ffi..os_str..OsString$C$std..ffi..os_str..OsString$RP$$GT$17h412338f4306d9faaE", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17h141b6e8b74282dd2E" }>, align 8
@vtable.h = private unnamed_addr constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr43drop_in_place$LT$$RF$std..path..PathBuf$GT$17h4fe890980469e901E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17hf4521acbb770eaa3E" }>, align 8
@alloc_9045ad2aab67df252f84709a62d3063f = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_33f8616dbd09cdbee3a04bcce5733bbd, [16 x i8] c"K\00\00\00\00\00\00\005\01\00\00\0D\00\00\00" }>, align 8
@alloc_c495893617ff2f8afcdad602e02b926b = private unnamed_addr constant <{ [75 x i8] }> <{ [75 x i8] c"/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/mod.rs" }>, align 1
@alloc_07adcf19e12a4f0259ff16e573efe7ee = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_c495893617ff2f8afcdad602e02b926b, [16 x i8] c"K\00\00\00\00\00\00\00\F3\04\00\00\05\00\00\00" }>, align 8
@str.i = internal constant [25 x i8] c"attempt to divide by zero"
@str.j = internal constant [57 x i8] c"attempt to calculate the remainder with a divisor of zero"
@alloc_8736b82ed20fa80ffcdf93c0d26c001a = private unnamed_addr constant <{ [75 x i8] }> <{ [75 x i8] c"/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/str/mod.rs" }>, align 1
@alloc_891a176b83af1251d2cc6e2b0d297ab7 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_8736b82ed20fa80ffcdf93c0d26c001a, [16 x i8] c"K\00\00\00\00\00\00\00\93\02\00\00\0D\00\00\00" }>, align 8
@alloc_450243fb9239b838be8bc516a4910f31 = private unnamed_addr constant <{ [79 x i8] }> <{ [79 x i8] c"/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/str/pattern.rs" }>, align 1
@alloc_eb3bb3ad68c6b9b9e79f6207ad8f1e16 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_450243fb9239b838be8bc516a4910f31, [16 x i8] c"O\00\00\00\00\00\00\00\CF\06\00\00\17\00\00\00" }>, align 8
@alloc_f582d7d831d6f3507db59260db4052a3 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_450243fb9239b838be8bc516a4910f31, [16 x i8] c"O\00\00\00\00\00\00\00\E9\06\00\00,\00\00\00" }>, align 8
@alloc_4e6e9bd263ae8ab39a0423afd7489c7a = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_450243fb9239b838be8bc516a4910f31, [16 x i8] c"O\00\00\00\00\00\00\00#\07\00\00\18\00\00\00" }>, align 8
@alloc_444ecbbb5ca0c2b381ff72a5005966df = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_450243fb9239b838be8bc516a4910f31, [16 x i8] c"O\00\00\00\00\00\00\00 \07\00\00\0D\00\00\00" }>, align 8
@alloc_81ddda49e116d14d1770a176702475d7 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_450243fb9239b838be8bc516a4910f31, [16 x i8] c"O\00\00\00\00\00\00\00\EC\06\00\00\1B\00\00\00" }>, align 8
@alloc_d0b5540d38aa67683bd942cb6db4a43b = private unnamed_addr constant <{ [28 x i8] }> <{ [28 x i8] c"window size must be non-zero" }>, align 1
@alloc_901e50241cc0eb892e77ae67cfec8385 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_450243fb9239b838be8bc516a4910f31, [16 x i8] c"O\00\00\00\00\00\00\00\E5\06\00\00\1E\00\00\00" }>, align 8
@alloc_8821998f047ca62cad40e6bc4e4d87c4 = private unnamed_addr constant <{ [1 x i8] }> <{ [1 x i8] c"\01" }>, align 1
@alloc_0b98fcde49c9d157123597a63ac92359 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_450243fb9239b838be8bc516a4910f31, [16 x i8] c"O\00\00\00\00\00\00\00\DA\06\00\00I\00\00\00" }>, align 8
@alloc_e96c9375b3cbe2811d6dbdacd27dff78 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_450243fb9239b838be8bc516a4910f31, [16 x i8] c"O\00\00\00\00\00\00\00\B3\05\00\00\14\00\00\00" }>, align 8
@alloc_5d6b95bd3a5c28267112cd5618d4abf2 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_450243fb9239b838be8bc516a4910f31, [16 x i8] c"O\00\00\00\00\00\00\00\B3\05\00\00!\00\00\00" }>, align 8
@alloc_891da98b0c36ca1a621f66d1f1cee476 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_450243fb9239b838be8bc516a4910f31, [16 x i8] c"O\00\00\00\00\00\00\00\A7\05\00\00\14\00\00\00" }>, align 8
@alloc_d7041b04e01aa29c32c981f814e0a71f = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_450243fb9239b838be8bc516a4910f31, [16 x i8] c"O\00\00\00\00\00\00\00\A7\05\00\00!\00\00\00" }>, align 8
@alloc_d2944821a2c8041f7e74f54a48b577fa = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_450243fb9239b838be8bc516a4910f31, [16 x i8] c"O\00\00\00\00\00\00\00\0A\06\00\00\14\00\00\00" }>, align 8
@alloc_1c60f6f2cd830025eab8d338308d36b8 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_450243fb9239b838be8bc516a4910f31, [16 x i8] c"O\00\00\00\00\00\00\00\0A\06\00\00!\00\00\00" }>, align 8
@alloc_98f26179b2f7ba6c50b9ca2f4c313ac0 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_450243fb9239b838be8bc516a4910f31, [16 x i8] c"O\00\00\00\00\00\00\00\FE\05\00\00\14\00\00\00" }>, align 8
@alloc_5e96279216bbe4dc3547b5ff14c1575d = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_450243fb9239b838be8bc516a4910f31, [16 x i8] c"O\00\00\00\00\00\00\00\FE\05\00\00!\00\00\00" }>, align 8
@alloc_3e531b672dbedc25af56f59e48ed4ff0 = private unnamed_addr constant <{ [80 x i8] }> <{ [80 x i8] c"/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/char/methods.rs" }>, align 1
@alloc_a80beaf919b49d536fa0ab45d04f8ca7 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_3e531b672dbedc25af56f59e48ed4ff0, [16 x i8] c"P\00\00\00\00\00\00\00\D1\06\00\00\0A\00\00\00" }>, align 8
@alloc_6b031f9bca8204235732c7c365d04a1d = private unnamed_addr constant <{ [18 x i8] }> <{ [18 x i8] c"encode_utf8: need " }>, align 1
@alloc_28d13efb0f9a95ccb5d02ec33dd195cf = private unnamed_addr constant <{ [19 x i8] }> <{ [19 x i8] c" bytes to encode U+" }>, align 1
@alloc_0d928972d2befd736e581c7fcc5a2f9a = private unnamed_addr constant <{ [21 x i8] }> <{ [21 x i8] c", but the buffer has " }>, align 1
@alloc_d29a6390632466693e1aaac961799525 = private unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_6b031f9bca8204235732c7c365d04a1d, [8 x i8] c"\12\00\00\00\00\00\00\00", ptr @alloc_28d13efb0f9a95ccb5d02ec33dd195cf, [8 x i8] c"\13\00\00\00\00\00\00\00", ptr @alloc_0d928972d2befd736e581c7fcc5a2f9a, [8 x i8] c"\15\00\00\00\00\00\00\00" }>, align 8
@alloc_3e27e85d45dd3803ed2aad28b6469b76 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_3e531b672dbedc25af56f59e48ed4ff0, [16 x i8] c"P\00\00\00\00\00\00\00\CA\06\00\00\0E\00\00\00" }>, align 8
@alloc_e912bab12dffd446106d549f942c8b88 = private unnamed_addr constant <{ [90 x i8] }> <{ [90 x i8] c"/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/iter/traits/exact_size.rs" }>, align 1
@alloc_4cc62018295b99b1950f217e3be4dad6 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_e912bab12dffd446106d549f942c8b88, [16 x i8] c"Z\00\00\00\00\00\00\00z\00\00\00\09\00\00\00" }>, align 8
@alloc_2727625b409177bf102dc032627d29f5 = private unnamed_addr constant <{ [88 x i8] }> <{ [88 x i8] c"/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/iter/traits/iterator.rs" }>, align 1
@alloc_4a4f9e314fa9c6f420a4e9ce0861f4a9 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_2727625b409177bf102dc032627d29f5, [16 x i8] c"X\00\00\00\00\00\00\00\0D\01\00\00\18\00\00\00" }>, align 8
@alloc_4aead6e2018a46d0df208d5729447de7 = private unnamed_addr constant <{ [27 x i8] }> <{ [27 x i8] c"assertion failed: step != 0" }>, align 1
@alloc_24ff2774718ce819f6397c5326f4c0bc = private unnamed_addr constant <{ [89 x i8] }> <{ [89 x i8] c"/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/iter/adapters/step_by.rs" }>, align 1
@alloc_96d6de990f76ebbd8d5da2bc5e546881 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_24ff2774718ce819f6397c5326f4c0bc, [16 x i8] c"Y\00\00\00\00\00\00\00!\00\00\00\09\00\00\00" }>, align 8
@alloc_9cd20c3e415f4d39f0ceb012cb758628 = private unnamed_addr constant <{ [40 x i8] }> <{ [40 x i8] c"there is no such thing as a release load" }>, align 1
@alloc_c986ce739acfc2550367c92bb47d7476 = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_9cd20c3e415f4d39f0ceb012cb758628, [8 x i8] c"(\00\00\00\00\00\00\00" }>, align 8
@alloc_4a06c4eee757f850934cf33ca635ff5b = private unnamed_addr constant <{ [79 x i8] }> <{ [79 x i8] c"/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/sync/atomic.rs" }>, align 1
@alloc_73331e5fbc483273449de2e04cadbd94 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_4a06c4eee757f850934cf33ca635ff5b, [16 x i8] c"O\00\00\00\00\00\00\00E\0C\00\00\18\00\00\00" }>, align 8
@alloc_96ab912d0054b46da785b206a96c9a45 = private unnamed_addr constant <{ [49 x i8] }> <{ [49 x i8] c"there is no such thing as an acquire-release load" }>, align 1
@alloc_e1829842c862d95248bdb87a26e1372f = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_96ab912d0054b46da785b206a96c9a45, [8 x i8] c"1\00\00\00\00\00\00\00" }>, align 8
@alloc_9b0bc080d5ea1fefb0ce0a40dadc1ef8 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_4a06c4eee757f850934cf33ca635ff5b, [16 x i8] c"O\00\00\00\00\00\00\00F\0C\00\00\17\00\00\00" }>, align 8
@alloc_bf39103a6db665396aab4632362d9353 = private unnamed_addr constant <{ [42 x i8] }> <{ [42 x i8] c"there is no such thing as an acquire store" }>, align 1
@alloc_a5cc7fc528e53ce267236c14ebed42c5 = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_bf39103a6db665396aab4632362d9353, [8 x i8] c"*\00\00\00\00\00\00\00" }>, align 8
@alloc_218f1f222a6a4a5fdf1261c019a519aa = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_4a06c4eee757f850934cf33ca635ff5b, [16 x i8] c"O\00\00\00\00\00\00\006\0C\00\00\18\00\00\00" }>, align 8
@alloc_00c0bce0fa6327f8ec8e69d6d765d508 = private unnamed_addr constant <{ [50 x i8] }> <{ [50 x i8] c"there is no such thing as an acquire-release store" }>, align 1
@alloc_e8a173a411485b7e37220624c537a890 = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_00c0bce0fa6327f8ec8e69d6d765d508, [8 x i8] c"2\00\00\00\00\00\00\00" }>, align 8
@alloc_7da16714c1f4d6977adc6032199c517a = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_4a06c4eee757f850934cf33ca635ff5b, [16 x i8] c"O\00\00\00\00\00\00\007\0C\00\00\17\00\00\00" }>, align 8
@alloc_5a43f8d94dd4505c1dba43832ce73af8 = private unnamed_addr constant <{ [52 x i8] }> <{ [52 x i8] c"there is no such thing as a release failure ordering" }>, align 1
@alloc_406c3ccfb949c60617508c1453ca62ba = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_5a43f8d94dd4505c1dba43832ce73af8, [8 x i8] c"4\00\00\00\00\00\00\00" }>, align 8
@alloc_c394ef1488fc4b8850f5268ffc7a49a2 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_4a06c4eee757f850934cf33ca635ff5b, [16 x i8] c"O\00\00\00\00\00\00\00\9A\0C\00\00\1D\00\00\00" }>, align 8
@alloc_7adef5546d83b439c7829602020737c6 = private unnamed_addr constant <{ [61 x i8] }> <{ [61 x i8] c"there is no such thing as an acquire-release failure ordering" }>, align 1
@alloc_53963eedc63e9e4352c653ec571ba638 = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_7adef5546d83b439c7829602020737c6, [8 x i8] c"=\00\00\00\00\00\00\00" }>, align 8
@alloc_6670080f7bb15977224e874d45d937e7 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_4a06c4eee757f850934cf33ca635ff5b, [16 x i8] c"O\00\00\00\00\00\00\00\99\0C\00\00\1C\00\00\00" }>, align 8
@alloc_cecbd9aa5c4843c73a58d47d7ef5964b = private unnamed_addr constant <{ [80 x i8] }> <{ [80 x i8] c"/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/alloc/layout.rs" }>, align 1
@alloc_6f6f46d92a967aa11189a8dff743a777 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_cecbd9aa5c4843c73a58d47d7ef5964b, [16 x i8] c"P\00\00\00\00\00\00\00\BF\01\00\00)\00\00\00" }>, align 8
@alloc_7ab5af60fe191469aac4e6cf28c46486 = private unnamed_addr constant <{ [77 x i8] }> <{ [77 x i8] c"/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/slice/mod.rs" }>, align 1
@alloc_aebe8e1c0fb858ff8a1d3a0cfb4dac98 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_7ab5af60fe191469aac4e6cf28c46486, [16 x i8] c"M\00\00\00\00\00\00\00\F1\09\00\00'\00\00\00" }>, align 8
@alloc_a6e8913658d98d0dbd0444b57ddfd811 = private unnamed_addr constant <{ [27 x i8] }> <{ [27 x i8] c"chunk size must be non-zero" }>, align 1
@alloc_0f83884b2acca5751806fbf0f8f672be = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_a6e8913658d98d0dbd0444b57ddfd811, [8 x i8] c"\1B\00\00\00\00\00\00\00" }>, align 8
@alloc_fddaeef1fe1a23c45402ef8f58614acb = private unnamed_addr constant <{ [35 x i8] }> <{ [35 x i8] c"assertion failed: mid <= self.len()" }>, align 1
@alloc_5db9ce03e6bcf3de3e9ea805903e0ce8 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_7ab5af60fe191469aac4e6cf28c46486, [16 x i8] c"M\00\00\00\00\00\00\00\0F\0A\00\00\1E\00\00\00" }>, align 8
@alloc_3d8c49209c73ffc5dacc77e2433d6da1 = private unnamed_addr constant <{ [80 x i8] }> <{ [80 x i8] c"/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/slice/memchr.rs" }>, align 1
@alloc_12e9e081dd44749d0042044dbdd0b29b = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_3d8c49209c73ffc5dacc77e2433d6da1, [16 x i8] c"P\00\00\00\00\00\00\009\00\00\00\0C\00\00\00" }>, align 8
@vtable.k = private unnamed_addr constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr52drop_in_place$LT$std..thread..local..AccessError$GT$17h53ae110f4b69ee8aE", [16 x i8] c"\00\00\00\00\00\00\00\00\01\00\00\00\00\00\00\00", ptr @"_ZN68_$LT$std..thread..local..AccessError$u20$as$u20$core..fmt..Debug$GT$3fmt17hda943b29dd2fc323E" }>, align 8
@vtable.l = private unnamed_addr constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr37drop_in_place$LT$core..fmt..Error$GT$17hbf9a60b8036c9f7dE", [16 x i8] c"\00\00\00\00\00\00\00\00\01\00\00\00\00\00\00\00", ptr @"_ZN53_$LT$core..fmt..Error$u20$as$u20$core..fmt..Debug$GT$3fmt17ha74bef7099f03da9E" }>, align 8
@vtable.m = private unnamed_addr constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr48drop_in_place$LT$alloc..ffi..c_str..NulError$GT$17h33372f4b9159e14fE", [16 x i8] c" \00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN64_$LT$alloc..ffi..c_str..NulError$u20$as$u20$core..fmt..Debug$GT$3fmt17hfa3fe58b0da03993E" }>, align 8
@vtable.n = private unnamed_addr constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr42drop_in_place$LT$std..io..error..Error$GT$17h1a1f039b2d98e036E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN58_$LT$std..io..error..Error$u20$as$u20$core..fmt..Debug$GT$3fmt17h8a8322dbd30d4b1eE" }>, align 8
@vtable.o = private unnamed_addr constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr189drop_in_place$LT$std..sync..poison..PoisonError$LT$std..sync..mutex..MutexGuard$LT$std..collections..hash..map..HashMap$LT$alloc..string..String$C$std..ffi..os_str..OsString$GT$$GT$$GT$$GT$17hf3ebbd5c16013348E", [16 x i8] c"\10\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN76_$LT$std..sync..poison..PoisonError$LT$T$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17hacf5df0751da60b0E" }>, align 8
@alloc_00ae4b301f7fab8ac9617c03fcbd7274 = private unnamed_addr constant <{ [43 x i8] }> <{ [43 x i8] c"called `Result::unwrap()` on an `Err` value" }>, align 1
@vtable.p = private unnamed_addr constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr91drop_in_place$LT$alloc..boxed..Box$LT$dyn$u20$core..any..Any$u2b$core..marker..Send$GT$$GT$17hdf5237c0e8b2b97dE", [16 x i8] c"\10\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN67_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17h7f58b430da25e8c0E" }>, align 8
@vtable.q = private unnamed_addr constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr39drop_in_place$LT$std..env..VarError$GT$17h433663f9e7d85113E", [16 x i8] c"\18\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN55_$LT$std..env..VarError$u20$as$u20$core..fmt..Debug$GT$3fmt17h64b75bc4596f3324E" }>, align 8
@vtable.r = private unnamed_addr constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr167drop_in_place$LT$std..sync..poison..PoisonError$LT$std..sync..mutex..MutexGuard$LT$std..collections..hash..map..HashMap$LT$alloc..string..String$C$bool$GT$$GT$$GT$$GT$17hb667d2bf76e65c80E", [16 x i8] c"\10\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN76_$LT$std..sync..poison..PoisonError$LT$T$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17h3eaa5eb1e0b8f2c0E" }>, align 8
@vtable.s = private unnamed_addr constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr212drop_in_place$LT$std..sync..poison..PoisonError$LT$std..sync..mutex..MutexGuard$LT$std..collections..hash..map..HashMap$LT$alloc..string..String$C$core..option..Option$LT$alloc..string..String$GT$$GT$$GT$$GT$$GT$17hbd92a206d157a20dE", [16 x i8] c"\10\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN76_$LT$std..sync..poison..PoisonError$LT$T$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17h78abaee8be0d35bbE" }>, align 8
@_ZN4core7unicode12unicode_data11white_space14WHITESPACE_MAP17h4498d5b64694f27dE = external global [256 x i8]
@alloc_591542d1205d4b48963e7763c17926cb = private unnamed_addr constant <{ [88 x i8] }> <{ [88 x i8] c"/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/unicode/unicode_data.rs" }>, align 1
@alloc_bc6b5f432018a45641c770b20603595a = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_591542d1205d4b48963e7763c17926cb, [16 x i8] c"X\00\00\00\00\00\00\00<\02\00\00\12\00\00\00" }>, align 8
@alloc_167f3120b86554d612d3290490188fcf = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_591542d1205d4b48963e7763c17926cb, [16 x i8] c"X\00\00\00\00\00\00\00>\02\00\00\13\00\00\00" }>, align 8
@vtable.t = private unnamed_addr constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr58drop_in_place$LT$$RF$core..option..Option$LT$usize$GT$$GT$17hd89f57a613dcab0dE", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17h52d0d837bc5abc96E" }>, align 8
@alloc_4bbd6f6798398c192e3de2980337da31 = private unnamed_addr constant <{ [74 x i8] }> <{ [74 x i8] c"/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/slice.rs" }>, align 1
@alloc_4ffbb80157f8d14b046650f855ac0d76 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_4bbd6f6798398c192e3de2980337da31, [16 x i8] c"J\00\00\00\00\00\00\00\92\00\00\00\11\00\00\00" }>, align 8
@alloc_1ddd97a0ebb9c77d1947a176f5b5a431 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_450243fb9239b838be8bc516a4910f31, [16 x i8] c"O\00\00\00\00\00\00\00\C0\03\00\00:\00\00\00" }>, align 8
@alloc_19c56bf225416d3f236f0391acf9aa62 = private unnamed_addr constant <{ [95 x i8] }> <{ [95 x i8] c"/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/collections/btree/navigate.rs" }>, align 1
@alloc_98afdeaf82b313d51856dd20dedd2799 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_19c56bf225416d3f236f0391acf9aa62, [16 x i8] c"_\00\00\00\00\00\00\00Y\02\00\000\00\00\00" }>, align 8
@alloc_74f0fd3e7bddf9c54bcc8fcb97dae9b3 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_19c56bf225416d3f236f0391acf9aa62, [16 x i8] c"_\00\00\00\00\00\00\00\C7\00\00\00'\00\00\00" }>, align 8
@alloc_d6b5e9eaf14f981dfc47b1275282ed80 = private unnamed_addr constant <{ [76 x i8] }> <{ [76 x i8] c"/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/vec/mod.rs" }>, align 1
@alloc_607f3853fcf55b33915a3005acbd2304 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d6b5e9eaf14f981dfc47b1275282ed80, [16 x i8] c"L\00\00\00\00\00\00\00\1A\0B\00\00\0D\00\00\00" }>, align 8
@__rust_no_alloc_shim_is_unstable = external global i8
@alloc_f761e9de8cc394b2a537b2bc5eb1019b = private unnamed_addr constant <{ [83 x i8] }> <{ [83 x i8] c"/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/vec/partial_eq.rs" }>, align 1
@alloc_c0f4eceb2883ddfba59631badfb5c2d1 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_f761e9de8cc394b2a537b2bc5eb1019b, [16 x i8] c"S\00\00\00\00\00\00\00\17\00\00\00\01\00\00\00" }>, align 8
@alloc_37d2e53432a03a1f90b3e7253015eaf9 = private unnamed_addr constant <{ [4 x i8] }> <{ [4 x i8] c"None" }>, align 1
@alloc_9535bf4c204f3eb9b19ec2c83e446e52 = private unnamed_addr constant <{ [4 x i8] }> <{ [4 x i8] c"Some" }>, align 1
@vtable.u = private unnamed_addr constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr30drop_in_place$LT$$RF$usize$GT$17h09914d65a688549cE", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17hda322ca8d60cc87fE" }>, align 8
@alloc_146cdbcee2ca1daae8d2f82a75846c0e = private unnamed_addr constant <{ [5 x i8] }> <{ [5 x i8] c"Mutex" }>, align 1
@alloc_1143f07fefcd705b3d341a339521c9b4 = private unnamed_addr constant <{ [4 x i8] }> <{ [4 x i8] c"data" }>, align 1
@vtable.v = private unnamed_addr constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr119drop_in_place$LT$$RF$std..collections..hash..map..HashMap$LT$alloc..string..String$C$std..ffi..os_str..OsString$GT$$GT$17h0fce56de8f9cb8a1E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17hf813d1a7d7c9ccd1E" }>, align 8
@vtable.w = private unnamed_addr constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr113drop_in_place$LT$$LT$std..sync..mutex..Mutex$LT$T$GT$$u20$as$u20$core..fmt..Debug$GT$..fmt..LockedPlaceholder$GT$17he3048dde98f63725E", [16 x i8] c"\00\00\00\00\00\00\00\00\01\00\00\00\00\00\00\00", ptr @"_ZN129_$LT$$LT$std..sync..mutex..Mutex$LT$T$GT$$u20$as$u20$core..fmt..Debug$GT$..fmt..LockedPlaceholder$u20$as$u20$core..fmt..Debug$GT$3fmt17hf70f4326df8a3539E" }>, align 8
@alloc_a95dcc2b546265fe51dc710e0ec4e047 = private unnamed_addr constant <{ [8 x i8] }> <{ [8 x i8] c"poisoned" }>, align 1
@vtable.x = private unnamed_addr constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr25drop_in_place$LT$bool$GT$17h561e182466416a16E", [16 x i8] c"\01\00\00\00\00\00\00\00\01\00\00\00\00\00\00\00", ptr @"_ZN41_$LT$bool$u20$as$u20$core..fmt..Debug$GT$3fmt17h7d772c402b120b87E" }>, align 8
@vtable.y = private unnamed_addr constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr97drop_in_place$LT$$RF$std..collections..hash..map..HashMap$LT$alloc..string..String$C$bool$GT$$GT$17h268dad37fc13935aE", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17h8affa63f587a28f7E" }>, align 8
@vtable.z = private unnamed_addr constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr142drop_in_place$LT$$RF$std..collections..hash..map..HashMap$LT$alloc..string..String$C$core..option..Option$LT$alloc..string..String$GT$$GT$$GT$17ha19941005e96b228E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17h31a08cef6488de6fE" }>, align 8
@alloc_3b99cf3889855522042186bfbc89cd01 = private unnamed_addr constant <{ [52 x i8] }> <{ [52 x i8] c"fatal runtime error: thread result panicked on drop\0A" }>, align 1
@alloc_7100c5f26c0d4dda30dad448bba7df1e = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_3b99cf3889855522042186bfbc89cd01, [8 x i8] c"4\00\00\00\00\00\00\00" }>, align 8
@alloc_8e2410b80645266732854088d21653bc = private unnamed_addr constant <{ [11 x i8] }> <{ [11 x i8] c"PoisonError" }>, align 1
@alloc_87be7dde0f90ae0b7029bd20d224d8d8 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_450243fb9239b838be8bc516a4910f31, [16 x i8] c"O\00\00\00\00\00\00\007\04\00\00\17\00\00\00" }>, align 8
@alloc_e2a597fffa26389fb242d40043a1950b = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_450243fb9239b838be8bc516a4910f31, [16 x i8] c"O\00\00\00\00\00\00\00\B8\01\00\00&\00\00\00" }>, align 8
@alloc_e8e80011f9831cad457b601a82b31eca = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_6f725ce9b5a93c3388a160889785e5e7, [16 x i8] c"I\00\00\00\00\00\00\00\0D\0B\00\00\14\00\00\00" }>, align 8
@alloc_18c5cdea6ebb528f964f9c39be98fd24 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_450243fb9239b838be8bc516a4910f31, [16 x i8] c"O\00\00\00\00\00\00\00\8B\04\00\00\17\00\00\00" }>, align 8
@alloc_255712cab66ff39f11f8d04d57ce348b = private unnamed_addr constant <{ [78 x i8] }> <{ [78 x i8] c"/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/slice/iter.rs" }>, align 1
@alloc_83e9b9104d3d1c9ac99947ba47e65880 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_255712cab66ff39f11f8d04d57ce348b, [16 x i8] c"N\00\00\00\00\00\00\00\83\00\00\00\01\00\00\00" }>, align 8
@vtable.A = private unnamed_addr constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr28drop_in_place$LT$$RF$str$GT$17h865a468ec7e7c029E", [16 x i8] c"\10\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN36_$LT$T$u20$as$u20$core..any..Any$GT$7type_id17h459d73b077f0b560E" }>, align 8
@alloc_76736a95d8705705d364c941ee7a1149 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_255712cab66ff39f11f8d04d57ce348b, [16 x i8] c"N\00\00\00\00\00\00\00\C3\05\00\00%\00\00\00" }>, align 8
@alloc_8eb92e5a5f14402755ee3e1709eba03c = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_255712cab66ff39f11f8d04d57ce348b, [16 x i8] c"N\00\00\00\00\00\00\00.\05\00\00\1D\00\00\00" }>, align 8
@alloc_206b7d47621f00cc550d3c3d4abb4d7f = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_255712cab66ff39f11f8d04d57ce348b, [16 x i8] c"N\00\00\00\00\00\00\00/\05\00\00\17\00\00\00" }>, align 8
@alloc_2028077396d8f48b4dd079662cebd15f = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_255712cab66ff39f11f8d04d57ce348b, [16 x i8] c"N\00\00\00\00\00\00\00\CC\01\00\00!\00\00\00" }>, align 8
@alloc_b798cd73fd5d5a90f59508e41c6fb3b7 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_255712cab66ff39f11f8d04d57ce348b, [16 x i8] c"N\00\00\00\00\00\00\00\CD\01\00\00\1B\00\00\00" }>, align 8
@vtable.B = private unnamed_addr constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr321drop_in_place$LT$hashbrown..raw..RawTable$LT$$LP$alloc..string..String$C$std..ffi..os_str..OsString$RP$$GT$..reserve_rehash$LT$hashbrown..map..make_hasher$LT$alloc..string..String$C$std..ffi..os_str..OsString$C$std..collections..hash..map..RandomState$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hc146f52b300ec524E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h96b841ce16b0752cE", ptr @"_ZN9hashbrown3raw21RawTable$LT$T$C$A$GT$14reserve_rehash28_$u7b$$u7b$closure$u7d$$u7d$17hae0373d6f84de5a0E", ptr @"_ZN9hashbrown3raw21RawTable$LT$T$C$A$GT$14reserve_rehash28_$u7b$$u7b$closure$u7d$$u7d$17hae0373d6f84de5a0E" }>, align 8
@vtable.C = private unnamed_addr constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr277drop_in_place$LT$hashbrown..raw..RawTable$LT$$LP$alloc..string..String$C$bool$RP$$GT$..reserve_rehash$LT$hashbrown..map..make_hasher$LT$alloc..string..String$C$bool$C$std..collections..hash..map..RandomState$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h5de46748a214a139E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hf59b333d95e7315bE", ptr @"_ZN9hashbrown3raw21RawTable$LT$T$C$A$GT$14reserve_rehash28_$u7b$$u7b$closure$u7d$$u7d$17h092d55dd672a1f44E", ptr @"_ZN9hashbrown3raw21RawTable$LT$T$C$A$GT$14reserve_rehash28_$u7b$$u7b$closure$u7d$$u7d$17h092d55dd672a1f44E" }>, align 8
@vtable.D = private unnamed_addr constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr367drop_in_place$LT$hashbrown..raw..RawTable$LT$$LP$alloc..string..String$C$core..option..Option$LT$alloc..string..String$GT$$RP$$GT$..reserve_rehash$LT$hashbrown..map..make_hasher$LT$alloc..string..String$C$core..option..Option$LT$alloc..string..String$GT$$C$std..collections..hash..map..RandomState$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h9d2f2395611a520dE", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h4b52acb90f84b711E", ptr @"_ZN9hashbrown3raw21RawTable$LT$T$C$A$GT$14reserve_rehash28_$u7b$$u7b$closure$u7d$$u7d$17h72ace7157289a1ebE", ptr @"_ZN9hashbrown3raw21RawTable$LT$T$C$A$GT$14reserve_rehash28_$u7b$$u7b$closure$u7d$$u7d$17h72ace7157289a1ebE" }>, align 8
@vtable.E = private unnamed_addr constant <{ ptr, [16 x i8], ptr, ptr }> <{ ptr @"_ZN4core3ptr475drop_in_place$LT$hashbrown..raw..RawTable$LT$$LP$alloc..string..String$C$std..ffi..os_str..OsString$RP$$GT$..find_or_find_insert_slot$LT$hashbrown..map..equivalent_key$LT$alloc..string..String$C$alloc..string..String$C$std..ffi..os_str..OsString$GT$..$u7b$$u7b$closure$u7d$$u7d$$C$hashbrown..map..make_hasher$LT$alloc..string..String$C$std..ffi..os_str..OsString$C$std..collections..hash..map..RandomState$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h95d734adc57c891dE", [16 x i8] c"\10\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hb294cc0ac13ea81eE", ptr @"_ZN9hashbrown3raw21RawTable$LT$T$C$A$GT$24find_or_find_insert_slot28_$u7b$$u7b$closure$u7d$$u7d$17hc0e32a4d88c10a18E" }>, align 8
@vtable.F = private unnamed_addr constant <{ ptr, [16 x i8], ptr, ptr }> <{ ptr @"_ZN4core3ptr409drop_in_place$LT$hashbrown..raw..RawTable$LT$$LP$alloc..string..String$C$bool$RP$$GT$..find_or_find_insert_slot$LT$hashbrown..map..equivalent_key$LT$alloc..string..String$C$alloc..string..String$C$bool$GT$..$u7b$$u7b$closure$u7d$$u7d$$C$hashbrown..map..make_hasher$LT$alloc..string..String$C$bool$C$std..collections..hash..map..RandomState$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hd024379b599d2272E", [16 x i8] c"\10\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hbaaf513f4d9b719fE", ptr @"_ZN9hashbrown3raw21RawTable$LT$T$C$A$GT$24find_or_find_insert_slot28_$u7b$$u7b$closure$u7d$$u7d$17h997d3364b495808cE" }>, align 8
@vtable.G = private unnamed_addr constant <{ ptr, [16 x i8], ptr, ptr }> <{ ptr @"_ZN4core3ptr544drop_in_place$LT$hashbrown..raw..RawTable$LT$$LP$alloc..string..String$C$core..option..Option$LT$alloc..string..String$GT$$RP$$GT$..find_or_find_insert_slot$LT$hashbrown..map..equivalent_key$LT$alloc..string..String$C$alloc..string..String$C$core..option..Option$LT$alloc..string..String$GT$$GT$..$u7b$$u7b$closure$u7d$$u7d$$C$hashbrown..map..make_hasher$LT$alloc..string..String$C$core..option..Option$LT$alloc..string..String$GT$$C$std..collections..hash..map..RandomState$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17ha848d5782cd8cee9E", [16 x i8] c"\10\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hf58474f7bdadc391E", ptr @"_ZN9hashbrown3raw21RawTable$LT$T$C$A$GT$24find_or_find_insert_slot28_$u7b$$u7b$closure$u7d$$u7d$17h174ef08058ac3310E" }>, align 8
@vtable.H = private unnamed_addr constant <{ ptr, [16 x i8], ptr, ptr }> <{ ptr @"_ZN4core3ptr233drop_in_place$LT$hashbrown..raw..RawTable$LT$$LP$alloc..string..String$C$bool$RP$$GT$..find$LT$hashbrown..map..equivalent_key$LT$str$C$alloc..string..String$C$bool$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h7fddbc24b29c0686E", [16 x i8] c"\10\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h43708262b36a9f06E", ptr @"_ZN9hashbrown3raw21RawTable$LT$T$C$A$GT$4find28_$u7b$$u7b$closure$u7d$$u7d$17h6afc14b5efbc7fd7E" }>, align 8
@vtable.I = private unnamed_addr constant <{ ptr, [16 x i8], ptr, ptr }> <{ ptr @"_ZN4core3ptr277drop_in_place$LT$hashbrown..raw..RawTable$LT$$LP$alloc..string..String$C$std..ffi..os_str..OsString$RP$$GT$..find$LT$hashbrown..map..equivalent_key$LT$str$C$alloc..string..String$C$std..ffi..os_str..OsString$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h8c0dc311dbc5505dE", [16 x i8] c"\10\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h40debaf0e7c60e80E", ptr @"_ZN9hashbrown3raw21RawTable$LT$T$C$A$GT$4find28_$u7b$$u7b$closure$u7d$$u7d$17h614dfd36ea602763E" }>, align 8
@vtable.J = private unnamed_addr constant <{ ptr, [16 x i8], ptr, ptr }> <{ ptr @"_ZN4core3ptr323drop_in_place$LT$hashbrown..raw..RawTable$LT$$LP$alloc..string..String$C$core..option..Option$LT$alloc..string..String$GT$$RP$$GT$..find$LT$hashbrown..map..equivalent_key$LT$str$C$alloc..string..String$C$core..option..Option$LT$alloc..string..String$GT$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h3d0fec6785522b36E", [16 x i8] c"\10\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h7c060b5c566da8e2E", ptr @"_ZN9hashbrown3raw21RawTable$LT$T$C$A$GT$4find28_$u7b$$u7b$closure$u7d$$u7d$17h04e8fb416ae6f307E" }>, align 8
@alloc_b6dbd3ee50468999982d8a4bed1c3175 = private unnamed_addr constant <{ [84 x i8] }> <{ [84 x i8] c"/cargo/registry/src/index.crates.io-6f17d22bba15001f/hashbrown-0.14.0/src/raw/mod.rs" }>, align 1
@alloc_d57a7835fdec8c71a45c918584f2edf4 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_b6dbd3ee50468999982d8a4bed1c3175, [16 x i8] c"T\00\00\00\00\00\00\00\86\06\00\00'\00\00\00" }>, align 8
@alloc_1dcc695a3e7f226f36719e4f92d5f4e2 = private unnamed_addr constant <{ [11 x i8] }> <{ [11 x i8] c"not windows" }>, align 1
@alloc_972e1efd0469539c0ccecb2d0dec0c06 = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_1dcc695a3e7f226f36719e4f92d5f4e2, [8 x i8] c"\0B\00\00\00\00\00\00\00" }>, align 8
@alloc_ffa3cdb3ae88e54a1cc225f31dd07672 = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_513570631223a12912d85da2bec3b15a, [8 x i8] zeroinitializer }>, align 8
@alloc_556e4180596b5b612bb6ed6c0cbb55e1 = private unnamed_addr constant <{ [2 x i8] }> <{ [2 x i8] c": " }>, align 1
@alloc_e20051483819269d1312cd17356065e3 = private unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_513570631223a12912d85da2bec3b15a, [8 x i8] zeroinitializer, ptr @alloc_556e4180596b5b612bb6ed6c0cbb55e1, [8 x i8] c"\02\00\00\00\00\00\00\00" }>, align 8
@alloc_3dab445e65091a1e21eb00badad52a1e = private unnamed_addr constant <{ [2 x i8] }> <{ [2 x i8] c"-g" }>, align 1
@alloc_1227fb75aad8e84cb5fe0a893c460318 = private unnamed_addr constant <{ [3 x i8] }> <{ [3 x i8] c"-Z7" }>, align 1
@alloc_5aa1318ff48a51acd16540cfbfb0dc6f = private unnamed_addr constant <{ [23 x i8] }> <{ [23 x i8] c"-fno-omit-frame-pointer" }>, align 1
@alloc_cea4121bf9f027e5426e265438620c71 = private unnamed_addr constant <{ [5 x i8] }> <{ [5 x i8] c"-Wall" }>, align 1
@alloc_ec6ff53102008e4cfd820fbbf082b11f = private unnamed_addr constant <{ [3 x i8] }> <{ [3 x i8] c"-W4" }>, align 1
@alloc_24be49e4419b0f99ccf9075e915e594b = private unnamed_addr constant <{ [7 x i8] }> <{ [7 x i8] c"-Wextra" }>, align 1
@alloc_09caf2bb4d1777371d8924c6336efda5 = private unnamed_addr constant <{ [7 x i8] }> <{ [7 x i8] c"-Werror" }>, align 1
@alloc_fed9106aaa596e462c13b9b5fe7fe8a0 = private unnamed_addr constant <{ [3 x i8] }> <{ [3 x i8] c"-WX" }>, align 1
@alloc_5ef25d47ce7abcce53750a8a2a946f9a = private unnamed_addr constant <{ [1 x i8] }> <{ [1 x i8] c"\03" }>, align 1
@alloc_6d58eab333e814423d7ee16b0f49208c = private unnamed_addr constant <{ [12 x i8] }> <{ [12 x i8] c"flag_check.c" }>, align 1
@alloc_719c8bd5f8fcdcb4b1bcf079b3e30817 = private unnamed_addr constant <{ [14 x i8] }> <{ [14 x i8] c"flag_check.cpp" }>, align 1
@alloc_6f02c32342e4caecd7fc9989c7aecfcc = private unnamed_addr constant <{ [13 x i8] }> <{ [13 x i8] c"flag_check.cu" }>, align 1
@alloc_019ac3ca216018590cb5bbc5c6347384 = private unnamed_addr constant <{ [28 x i8] }> <{ [28 x i8] c"int main(void) { return 0; }" }>, align 1
@alloc_da4abee0b0613540c7253ed05cbe08df = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_019ac3ca216018590cb5bbc5c6347384, [8 x i8] c"\1C\00\00\00\00\00\00\00" }>, align 8
@alloc_d9426861bfcb602e48a03f4fb590938d = private unnamed_addr constant <{ [78 x i8] }> <{ [78 x i8] c"/tmp/rusty-cargo/registry/src/github.com-1ecc6299db9ec823/cc-1.0.72/src/lib.rs" }>, align 1
@alloc_7b8ff069896ea66d544505cb8da6abd1 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\B9\01\00\00\0D\00\00\00" }>, align 8
@alloc_a50114c5ec065450fa31829cbcdede01 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\B8\01\00\00\19\00\00\00" }>, align 8
@alloc_534e346535c7dde752f3b849a700fb02 = private unnamed_addr constant <{ [26 x i8] }> <{ [26 x i8] c"assertion failed: self.cpp" }>, align 1
@alloc_42fce44ac26552c05a2c09abb93e79c8 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\AF\01\00\00\0D\00\00\00" }>, align 8
@alloc_8a34f6263f3ffdad9bf0dd7a1ecc238f = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\AD\01\00\00\17\00\00\00" }>, align 8
@alloc_c4660aa04c46f50a0a1b88c732144501 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\CB\01\00\00F\00\00\00" }>, align 8
@alloc_840d21baf72eba43e2c3df9807d93d9d = private unnamed_addr constant <{ [10 x i8] }> <{ [10 x i8] c"flag_check" }>, align 1
@alloc_a2f792a0c477f12c23a1de15423d983b = private unnamed_addr constant <{ [2 x i8] }> <{ [2 x i8] c"-v" }>, align 1
@alloc_a1239a7299ff261e47dc48b0b02c8ca1 = private unnamed_addr constant <{ [7 x i8] }> <{ [7 x i8] c"aarch64" }>, align 8
@alloc_47a9989c9cdbb2533988a7be89b9cc42 = private unnamed_addr constant <{ [3 x i8] }> <{ [3 x i8] c"arm" }>, align 4
@alloc_0b31f4562230d243936ff2637ae71e88 = private unnamed_addr constant <{ [4 x i8] }> <{ [4 x i8] c"msvc" }>, align 1
@alloc_67ccabdad2816db0bc423d4b86f5defa = private unnamed_addr constant <{ [2 x i8] }> <{ [2 x i8] c"-c" }>, align 1
@alloc_90d6b35adae4d6167ffff3df427a9326 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\FA\01\00\00\16\00\00\00" }>, align 8
@alloc_16a984831f26fbbea509b0e903fb8666 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\DD\01\00\00\1C\00\00\00" }>, align 8
@alloc_51c326f7299c1643ceb8951357e3747d = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\D4\01\00\00\14\00\00\00" }>, align 8
@alloc_09574580ce75f1492d17e9aa64fbb04a = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\D3\01\00\00\16\00\00\00" }>, align 8
@alloc_380352379849a60213d9754906195f7d = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\D1\01\00\00\13\00\00\00" }>, align 8
@alloc_f2aa2d0ff28c1d7fe388072fcf7a530d = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\D0\01\00\00\17\00\00\00" }>, align 8
@alloc_069107b717309a5526f284233dd22503 = private unnamed_addr constant <{ [6 x i8] }> <{ [6 x i8] c"static" }>, align 8
@alloc_8e7f0612b08a29ac961b0bae1e370964 = private unnamed_addr constant <{ [3 x i8] }> <{ [3 x i8] c"lib" }>, align 1
@alloc_9029e3c0cf49ae16587f116a162d4bb5 = private unnamed_addr constant <{ [2 x i8] }> <{ [2 x i8] c".a" }>, align 1
@alloc_69d226370d43608f5500c4afbda85e68 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\B6\03\00\001\00\00\00" }>, align 8
@alloc_fb8c19ed2fc2027ebb814d76fe6855de = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\B4\03\00\00\19\00\00\00" }>, align 8
@str.K = internal constant [33 x i8] c"attempt to subtract with overflow"
@alloc_85265d8ee18caf067ad3d03cb148cfaa = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\B4\03\00\00\0F\00\00\00" }>, align 8
@alloc_51d53625ce4318806bc55a05888ae3c9 = private unnamed_addr constant <{ [31 x i8] }> <{ [31 x i8] c"cargo:rustc-link-search=native=" }>, align 1
@alloc_d17aa91dcc6537eddfbb5dc3b9123db4 = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_51d53625ce4318806bc55a05888ae3c9, [8 x i8] c"\1F\00\00\00\00\00\00\00" }>, align 8
@alloc_abc156b2a82f55036e1471404d054144 = private unnamed_addr constant <{ [28 x i8] }> <{ [28 x i8] c"cargo:rustc-link-lib=static=" }>, align 1
@alloc_098b649503143fd984c716dcd130ac8d = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_abc156b2a82f55036e1471404d054144, [8 x i8] c"\1C\00\00\00\00\00\00\00" }>, align 8
@alloc_897f56c1e4bda172bd9296f2eaf1ba07 = private unnamed_addr constant <{ [21 x i8] }> <{ [21 x i8] c"cargo:rustc-link-lib=" }>, align 1
@alloc_8fa1128b3ea64005e59314042710b946 = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_897f56c1e4bda172bd9296f2eaf1ba07, [8 x i8] c"\15\00\00\00\00\00\00\00" }>, align 8
@alloc_890cb1a408d0b866810322ffa0505985 = private unnamed_addr constant <{ [4 x i8] }> <{ [4 x i8] c"none" }>, align 1
@alloc_40bb0e5314100767eecae05d774c31b5 = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_890cb1a408d0b866810322ffa0505985, [8 x i8] c"\04\00\00\00\00\00\00\00" }>, align 8
@alloc_07656b3a0de61ce5c628545e169e4a19 = private unnamed_addr constant <{ [2 x i8] }> <{ [2 x i8] c".." }>, align 1
@alloc_0d3bcf6fb685f000bc18304ea76cbac4 = private unnamed_addr constant <{ [21 x i8] }> <{ [21 x i8] c"CARGO_CFG_TARGET_ARCH" }>, align 1
@alloc_87b4fca6ec57828490642e78a072d43b = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\04\04\00\00E\00\00\00" }>, align 8
@alloc_a474269f27816792ff5786d3b8013f71 = private unnamed_addr constant <{ [6 x i8] }> <{ [6 x i8] c"x86_64" }>, align 8
@alloc_18883d1b3387bc45f8bc73cef4125882 = private unnamed_addr constant <{ [3 x i8] }> <{ [3 x i8] c"x86" }>, align 4
@alloc_789bba381fd6f84d77e009fcfb44a8a7 = private unnamed_addr constant <{ [5 x i8] }> <{ [5 x i8] c"Win32" }>, align 1
@alloc_af90be6657aa35d3a8509f2f3933f1d6 = private unnamed_addr constant <{ [3 x i8] }> <{ [3 x i8] c"x64" }>, align 1
@alloc_6cafe0678d5d62fc7bbcea0bcb6d3b45 = private unnamed_addr constant <{ [7 x i8] }> <{ [7 x i8] c"targets" }>, align 1
@alloc_1cbc2d8433cf09cf8d5170746c9a1fec = private unnamed_addr constant <{ [6 x i8] }> <{ [6 x i8] c"-linux" }>, align 1
@alloc_49a1e817e911805af64bbc7efb390101 = private unnamed_addr constant <{ [1 x i8] }> <{ [1 x i8] c"\0A" }>, align 1
@alloc_24edb0e812018ea9263a5fde6ea6bb13 = private unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_51d53625ce4318806bc55a05888ae3c9, [8 x i8] c"\1F\00\00\00\00\00\00\00", ptr @alloc_49a1e817e911805af64bbc7efb390101, [8 x i8] c"\01\00\00\00\00\00\00\00" }>, align 8
@alloc_b8fc4b47ed380692a282cf9628466ccd = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\1B\04\00\00)\00\00\00" }>, align 8
@alloc_dd7eea52336866bea1c7669c1b83462d = private unnamed_addr constant <{ [6 x i8] }> <{ [6 x i8] c"shared" }>, align 8
@alloc_c01e3ea3bfd49ca60483288247c4cc28 = private unnamed_addr constant <{ [27 x i8] }> <{ [27 x i8] c"unsupported cudart option: " }>, align 1
@alloc_07684455ddfabadd5bfd92aada84854c = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_c01e3ea3bfd49ca60483288247c4cc28, [8 x i8] c"\1B\00\00\00\00\00\00\00" }>, align 8
@alloc_395ba6d2355e11eb57157dd2a91d1ba7 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00#\04\00\00\1C\00\00\00" }>, align 8
@alloc_f3686be7d5934819531689938b8615ac = private unnamed_addr constant <{ [13 x i8] }> <{ [13 x i8] c"cudart_static" }>, align 1
@alloc_e88d5656454d78bf760d158acbb8cff2 = private unnamed_addr constant <{ [6 x i8] }> <{ [6 x i8] c"cudart" }>, align 1
@alloc_1bdd8423b07556e2b637175fab82bc8e = private unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_897f56c1e4bda172bd9296f2eaf1ba07, [8 x i8] c"\15\00\00\00\00\00\00\00", ptr @alloc_49a1e817e911805af64bbc7efb390101, [8 x i8] c"\01\00\00\00\00\00\00\00" }>, align 8
@alloc_59267453485b313f031311bc9fa6887a = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\F2\03\00\00#\00\00\00" }>, align 8
@alloc_0d05b88fe207265d2e9057122ea1376a = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\D9\03\00\00\1C\00\00\00" }>, align 8
@alloc_603db3393c3f73e141005bbeee1c14cb = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\D8\03\00\00\0C\00\00\00" }>, align 8
@alloc_fae72fd7051357c1e3f99afa952701bf = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\D6\03\00\00\09\00\00\00" }>, align 8
@alloc_ac9d28940bb0892c9a5478d7356ac77b = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\D5\03\00\00\09\00\00\00" }>, align 8
@alloc_954abd1eb0dc4cfda4898c2edbbfa60f = private unnamed_addr constant <{ [1 x i8] }> <{ [1 x i8] c"o" }>, align 1
@alloc_0059c201f064e3678f1a845e4b41f101 = private unnamed_addr constant <{ [35 x i8] }> <{ [35 x i8] c"Getting object file details failed." }>, align 1
@alloc_6ae79e7f1ba168092fbbdc31a818f597 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\CA\03\00\00\1C\00\00\00" }>, align 8
@alloc_b4fe3619a59cd4fead45e1a8f444f749 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\C2\03\00\00\1A\00\00\00" }>, align 8
@alloc_9522b2fc6e1f829bb7e7c9b43b92e1f2 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\BC\03\00\00\13\00\00\00" }>, align 8
@alloc_d7c3e8ec3e7255439729c2f7e337eed4 = private unnamed_addr constant <{ [3 x i8] }> <{ [3 x i8] c"LIB" }>, align 1
@alloc_d2a16662c6b621d992651c18be1c42ea = private unnamed_addr constant <{ [10 x i8] }> <{ [10 x i8] c"atlmfc/lib" }>, align 1
@alloc_595da70a484c916bbe2b0ca4b7fba623 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\D8\04\00\00\0D\00\00\00" }>, align 8
@alloc_fb30e4df55a4a7c53eb78eab864290eb = private unnamed_addr constant <{ [3 x i8] }> <{ [3 x i8] c"asm" }>, align 1
@alloc_afecb3190fee0724686837c127633e9c = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_fb30e4df55a4a7c53eb78eab864290eb, [8 x i8] c"\03\00\00\00\00\00\00\00" }>, align 8
@alloc_658c36e65e1b1f32f469227f242fb6b0 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\EC\04\00\00\11\00\00\00" }>, align 8
@alloc_5c4755d1f23302ce8977b839fc070ddc = private unnamed_addr constant <{ [10 x i8] }> <{ [10 x i8] c"--device-c" }>, align 1
@alloc_7a33e515699655a62abfa67c8444961d = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\02\05\00\00\09\00\00\00" }>, align 8
@alloc_0f69090c67c4e8cadb8e5655fb3540ab = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\FF\04\00\00\0D\00\00\00" }>, align 8
@alloc_056b364f240abb556c5e6a1c614d9163 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\E4\04\00\00\0D\00\00\00" }>, align 8
@alloc_2bab9125d57318a89cad3f2980f4728f = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\E1\04\00\00\18\00\00\00" }>, align 8
@alloc_0b7da19a7c44c8e897a8fa59dd13bca7 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\DF\04\00\00\16\00\00\00" }>, align 8
@alloc_3c69557d71130c12a845588d34d91679 = private unnamed_addr constant <{ [28 x i8] }> <{ [28 x i8] c"Failed to get compiler path." }>, align 1
@alloc_db68d4ebadd97fa9ca30f4c20e291794 = private unnamed_addr constant <{ [2 x i8] }> <{ [2 x i8] c"-E" }>, align 1
@alloc_eb80cdbbac0a5e0f89571f83f26fa178 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\1F\05\00\00\0C\00\00\00" }>, align 8
@alloc_c213dfa531f1607a5846fd65d309b96c = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\18\05\00\00\14\00\00\00" }>, align 8
@alloc_6481cd0e8f560fb4811e053d7273e111 = private unnamed_addr constant <{ [43 x i8] }> <{ [43 x i8] c"Expand may only be called for a single file" }>, align 1
@alloc_5e6a872fff555f31a32ad78ae55d0626 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\0F\05\00\00\09\00\00\00" }>, align 8
@alloc_e59752f3af2523b315bb44785d822191 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\08\05\00\00\18\00\00\00" }>, align 8
@alloc_270962f4bfaa8c7d51df0948f89cf3a9 = private unnamed_addr constant <{ [6 x i8] }> <{ [6 x i8] c"CFLAGS" }>, align 1
@alloc_b5496bf7775e0d7247c3c2bda6a3aa6a = private unnamed_addr constant <{ [8 x i8] }> <{ [8 x i8] c"CXXFLAGS" }>, align 1
@alloc_ab70bf495dfa11bbf32560752ef56f13 = private unnamed_addr constant <{ [20 x i8] }> <{ [20 x i8] c"CRATE_CC_NO_DEFAULTS" }>, align 1
@alloc_c20d279b09e86e5827b7358e44156654 = private unnamed_addr constant <{ [42 x i8] }> <{ [42 x i8] c"Info: default compiler flags are disabled\0A" }>, align 1
@alloc_ce3cd1d8281b1c5a1cf8d159d29b4790 = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_c20d279b09e86e5827b7358e44156654, [8 x i8] c"*\00\00\00\00\00\00\00" }>, align 8
@alloc_5e3b03477c7c95325d8c1e89a22efc6c = private unnamed_addr constant <{ [2 x i8] }> <{ [2 x i8] c"-D" }>, align 1
@alloc_219cd7325be98984893e9f7eb51114d4 = private unnamed_addr constant <{ [1 x i8] }> <{ [1 x i8] c"=" }>, align 1
@alloc_699bda3a8959562def392becb801830f = private unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_5e3b03477c7c95325d8c1e89a22efc6c, [8 x i8] c"\02\00\00\00\00\00\00\00", ptr @alloc_219cd7325be98984893e9f7eb51114d4, [8 x i8] c"\01\00\00\00\00\00\00\00" }>, align 8
@alloc_cb9ae4e3b62bb53fbb4d599d8379e46d = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_5e3b03477c7c95325d8c1e89a22efc6c, [8 x i8] c"\02\00\00\00\00\00\00\00" }>, align 8
@alloc_b471f50f2875d883237ec3311c880e52 = private unnamed_addr constant <{ [2 x i8] }> <{ [2 x i8] c"-I" }>, align 1
@alloc_a819a3c0eba659dfeee742e226da6a51 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\\\05\00\00\0D\00\00\00" }>, align 8
@alloc_500a6735e16c0408d0a9acab20a17e1a = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00U\05\00\00\17\00\00\00" }>, align 8
@alloc_4fdc9787737dfa4b79a0dd493a15c92c = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00S\05\00\00\16\00\00\00" }>, align 8
@alloc_e6fb4cfe630b06cefea5ea5e31e597ea = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00R\05\00\00\19\00\00\00" }>, align 8
@alloc_50ab75e5eb17b3d68555764b0a52038b = private unnamed_addr constant <{ [1 x i8] }> <{ [1 x i8] c"z" }>, align 1
@alloc_943e2c0827c78bd5f6909f42a414ee88 = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_50ab75e5eb17b3d68555764b0a52038b, [8 x i8] c"\01\00\00\00\00\00\00\00" }>, align 8
@alloc_5a31035de7152f2529b8f3b4fbfb96eb = private unnamed_addr constant <{ [2 x i8] }> <{ [2 x i8] c"-O" }>, align 1
@alloc_ef37bb2ac74db9c3fec34b306df8e50e = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_5a31035de7152f2529b8f3b4fbfb96eb, [8 x i8] c"\02\00\00\00\00\00\00\00" }>, align 8
@alloc_70890d3c201ebe6b1435a660c6229c9c = private unnamed_addr constant <{ [3 x i8] }> <{ [3 x i8] c"-Os" }>, align 1
@alloc_dd1a22e691f9b5df72bac133c9cd5baa = private unnamed_addr constant <{ [7 x i8] }> <{ [7 x i8] c"android" }>, align 1
@alloc_8dc811212bcc020cd95debfed80bdfc5 = private unnamed_addr constant <{ [9 x i8] }> <{ [9 x i8] c"-DANDROID" }>, align 1
@alloc_c2c096c1ab4a315ceb8e16af4ccf6218 = private unnamed_addr constant <{ [9 x i8] }> <{ [9 x i8] c"apple-ios" }>, align 1
@alloc_f51546dd1d1979fb33676bbcdc735bd7 = private unnamed_addr constant <{ [19 x i8] }> <{ [19 x i8] c"-ffunction-sections" }>, align 1
@alloc_924767b4c5cef513f8fc6edc1fb0f9cc = private unnamed_addr constant <{ [15 x i8] }> <{ [15 x i8] c"-fdata-sections" }>, align 1
@alloc_e99d286d1113f206aa65d630ca15e87c = private unnamed_addr constant <{ [7 x i8] }> <{ [7 x i8] c"windows" }>, align 1
@alloc_05b64dc45a2ee8e0f1a801b79707ba43 = private unnamed_addr constant <{ [6 x i8] }> <{ [6 x i8] c"-none-" }>, align 1
@alloc_271cc99b2bc0a2cebdfd115d766faddb = private unnamed_addr constant <{ [4 x i8] }> <{ [4 x i8] c"uefi" }>, align 1
@alloc_b5ce6ab39e88aefb0f5aae3ec59a6c8e = private unnamed_addr constant <{ [5 x i8] }> <{ [5 x i8] c"-fPIC" }>, align 1
@alloc_70a1e7dc3879e83c39c209c1ae5f1722 = private unnamed_addr constant <{ [5 x i8] }> <{ [5 x i8] c"linux" }>, align 1
@alloc_20c4c185d95bf2cb660e89941925f597 = private unnamed_addr constant <{ [8 x i8] }> <{ [8 x i8] c"-fno-plt" }>, align 1
@alloc_39456281b76d56bd7e14cd80db918c9d = private unnamed_addr constant <{ [7 x i8] }> <{ [7 x i8] c"-nologo" }>, align 1
@alloc_564b9906c46bb853f82de654a0068541 = private unnamed_addr constant <{ [24 x i8] }> <{ [24 x i8] c"CARGO_CFG_TARGET_FEATURE" }>, align 1
@alloc_f60f326b0188514c27447bf28d16d4b4 = private unnamed_addr constant <{ [10 x i8] }> <{ [10 x i8] c"crt-static" }>, align 1
@alloc_39885bd9f3f18d855f4fc1c77001f6f6 = private unnamed_addr constant <{ [3 x i8] }> <{ [3 x i8] c"-MD" }>, align 1
@alloc_115a0287d6ab0988b32ea58456da3963 = private unnamed_addr constant <{ [3 x i8] }> <{ [3 x i8] c"-MT" }>, align 1
@alloc_0b45f1e2ec11c8f0e5968c91f0648d85 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\B6\05\00\00\18\00\00\00" }>, align 8
@alloc_d6367663d649a4d41011b0328bb6ee95 = private unnamed_addr constant <{ [1 x i8] }> <{ [1 x i8] c"s" }>, align 1
@alloc_26f643e647dbf77f42e670b3488e8932 = private unnamed_addr constant <{ [1 x i8] }> <{ [1 x i8] c"1" }>, align 1
@alloc_2915479852334936e8130753f7743db9 = private unnamed_addr constant <{ [1 x i8] }> <{ [1 x i8] c"2" }>, align 1
@alloc_7d41ec57c1295544fb8684618c5cb662 = private unnamed_addr constant <{ [1 x i8] }> <{ [1 x i8] c"3" }>, align 1
@alloc_8c5610d689a2fbbbfea8cd7cce30106b = private unnamed_addr constant <{ [3 x i8] }> <{ [3 x i8] c"-O2" }>, align 1
@alloc_5e82bdab5819d5dd5c99456c46f22c96 = private unnamed_addr constant <{ [3 x i8] }> <{ [3 x i8] c"-O1" }>, align 1
@alloc_f380c26c09d6fbb20667da1575ecbf90 = private unnamed_addr constant <{ [2 x i8] }> <{ [2 x i8] c"-G" }>, align 1
@alloc_bd1f56fe9bb71b27893bc9d878ecf35c = private unnamed_addr constant <{ [4 x i8] }> <{ [4 x i8] c"i686" }>, align 4
@alloc_85716cc9083193a5fa51f6bd26c382e4 = private unnamed_addr constant <{ [4 x i8] }> <{ [4 x i8] c"i586" }>, align 1
@alloc_3464a25e69c3ce13af68dddc96c9f612 = private unnamed_addr constant <{ [27 x i8] }> <{ [27 x i8] c"x86_64-unknown-linux-gnux32" }>, align 1
@alloc_3d5ca63bdd4cd4a1ee8a55b7169a3cc3 = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_3464a25e69c3ce13af68dddc96c9f612, [8 x i8] c"\1B\00\00\00\00\00\00\00" }>, align 8
@alloc_fa1130f2f45123ef906740f12b430906 = private unnamed_addr constant <{ [9 x i8] }> <{ [9 x i8] c"powerpc64" }>, align 1
@alloc_c2e16ab895137a0383ba5f9873109a2b = private unnamed_addr constant <{ [4 x i8] }> <{ [4 x i8] c"-m64" }>, align 1
@alloc_9881ababbd463680980b09182db4a3c0 = private unnamed_addr constant <{ [5 x i8] }> <{ [5 x i8] c"-mx32" }>, align 1
@alloc_7162390b9f82b7cc5f7af4af6a3e754b = private unnamed_addr constant <{ [4 x i8] }> <{ [4 x i8] c"-m32" }>, align 1
@alloc_f94d169adac9111fbe30e54732d1cca1 = private unnamed_addr constant <{ [6 x i8] }> <{ [6 x i8] c"darwin" }>, align 1
@alloc_7e81c93e1e9c462a86a6ac26d20b6690 = private unnamed_addr constant <{ [5 x i8] }> <{ [5 x i8] c"-arch" }>, align 1
@alloc_6c6150d2d80e2db75b177fe85e2f1b79 = private unnamed_addr constant <{ [11 x i8] }> <{ [11 x i8] c"-kmc-solid_" }>, align 1
@alloc_7d1e5a4318a10b39c8d6bc94836285b1 = private unnamed_addr constant <{ [21 x i8] }> <{ [21 x i8] c"-finput-charset=utf-8" }>, align 1
@alloc_83bcf9cc8cc7aa0c7b4812c50f7d8e3b = private unnamed_addr constant <{ [7 x i8] }> <{ [7 x i8] c"-static" }>, align 1
@alloc_47bdf1c7ee6b38e67a6bacdfe1d8e572 = private unnamed_addr constant <{ [5 x i8] }> <{ [5 x i8] c"armv7" }>, align 8
@alloc_35f23e45ced3c9398449e2a0e1916535 = private unnamed_addr constant <{ [7 x i8] }> <{ [7 x i8] c"thumbv7" }>, align 8
@alloc_46e3510e72426551a8b9eef460d06472 = private unnamed_addr constant <{ [7 x i8] }> <{ [7 x i8] c"-linux-" }>, align 1
@alloc_a279721d861ac0689d6528724b41ad2d = private unnamed_addr constant <{ [14 x i8] }> <{ [14 x i8] c"-march=armv7-a" }>, align 1
@alloc_a14f5e15da94aa7e51b02b24970cd3b9 = private unnamed_addr constant <{ [6 x i8] }> <{ [6 x i8] c"eabihf" }>, align 1
@alloc_454a42746f76612b69901857574bd5a8 = private unnamed_addr constant <{ [15 x i8] }> <{ [15 x i8] c"-mfpu=vfpv3-d16" }>, align 1
@alloc_21556dd64098b8d1b4d6b87ba0d7ec0f = private unnamed_addr constant <{ [12 x i8] }> <{ [12 x i8] c"-androideabi" }>, align 1
@alloc_e424459a8cc59e9662a6b621244aa034 = private unnamed_addr constant <{ [2 x i8] }> <{ [2 x i8] c"v7" }>, align 1
@alloc_8008ed2125cede1998eaf057c7d598f3 = private unnamed_addr constant <{ [7 x i8] }> <{ [7 x i8] c"-mthumb" }>, align 1
@alloc_353962592092ddb7391642b51f35d7a5 = private unnamed_addr constant <{ [4 x i8] }> <{ [4 x i8] c"neon" }>, align 1
@alloc_d077cd3a81980b4e0aa0a882d36f66ec = private unnamed_addr constant <{ [18 x i8] }> <{ [18 x i8] c"-mfloat-abi=softfp" }>, align 1
@alloc_ab7c023f4cb5b0681818702effdd0b01 = private unnamed_addr constant <{ [16 x i8] }> <{ [16 x i8] c"-mfpu=neon-vfpv4" }>, align 1
@alloc_69deebaf0da8ca650bd497fa2c41e464 = private unnamed_addr constant <{ [21 x i8] }> <{ [21 x i8] c"armv4t-unknown-linux-" }>, align 1
@alloc_cbc0b96f3a6930c4bdb2f12e42e6fa2f = private unnamed_addr constant <{ [13 x i8] }> <{ [13 x i8] c"-march=armv4t" }>, align 1
@alloc_e81605818cc8c949698f07cabc28ca4b = private unnamed_addr constant <{ [5 x i8] }> <{ [5 x i8] c"-marm" }>, align 1
@alloc_5f6779c0f2984eefff8c61023d3d3641 = private unnamed_addr constant <{ [16 x i8] }> <{ [16 x i8] c"-mfloat-abi=soft" }>, align 1
@alloc_47565d73e3bc408e69e58d0e4ae8bac9 = private unnamed_addr constant <{ [22 x i8] }> <{ [22 x i8] c"armv5te-unknown-linux-" }>, align 1
@alloc_3be2d7b4a59f88c86e44e7326fd21ad4 = private unnamed_addr constant <{ [14 x i8] }> <{ [14 x i8] c"-march=armv5te" }>, align 1
@alloc_b4dd2339d2a67615c33b1e97c4c50e24 = private unnamed_addr constant <{ [18 x i8] }> <{ [18 x i8] c"arm-unknown-linux-" }>, align 1
@alloc_ab15248127f550519174e39625ea93f6 = private unnamed_addr constant <{ [12 x i8] }> <{ [12 x i8] c"-march=armv6" }>, align 1
@alloc_111721f13ddaf821cc9b5c03bdf2ea0b = private unnamed_addr constant <{ [2 x i8] }> <{ [2 x i8] c"hf" }>, align 1
@alloc_0155870739941eab0888c038cce15f46 = private unnamed_addr constant <{ [9 x i8] }> <{ [9 x i8] c"-mfpu=vfp" }>, align 1
@alloc_90541d5e550cf5761ea6c357fb2083d7 = private unnamed_addr constant <{ [8 x i8] }> <{ [8 x i8] c"arm-frc-" }>, align 1
@alloc_0833f3b009a9472e96d37196484d0a8c = private unnamed_addr constant <{ [15 x i8] }> <{ [15 x i8] c"-mcpu=cortex-a9" }>, align 1
@alloc_fdf41dbc7e7b61e4dcf20fea3c8c0781 = private unnamed_addr constant <{ [11 x i8] }> <{ [11 x i8] c"-mfpu=vfpv3" }>, align 1
@alloc_d4f6c006b00d7ef39a716f4cf0d15e50 = private unnamed_addr constant <{ [19 x i8] }> <{ [19 x i8] c"i586-unknown-linux-" }>, align 1
@alloc_30518641c3a46c51985dd04f987bff2d = private unnamed_addr constant <{ [14 x i8] }> <{ [14 x i8] c"-march=pentium" }>, align 1
@alloc_7c8dd53d9eec78eb232ee188392faffb = private unnamed_addr constant <{ [19 x i8] }> <{ [19 x i8] c"i686-unknown-linux-" }>, align 1
@alloc_e9fd31eeecaedbe57a6c0d9d6f70d97c = private unnamed_addr constant <{ [11 x i8] }> <{ [11 x i8] c"-march=i686" }>, align 1
@alloc_f6f596e5c66703c43cfeb0d13404f3a5 = private unnamed_addr constant <{ [23 x i8] }> <{ [23 x i8] c"i686-unknown-linux-musl" }>, align 32
@alloc_6a9031f8fc4e7b08a04e2711d5808808 = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_f6f596e5c66703c43cfeb0d13404f3a5, [8 x i8] c"\17\00\00\00\00\00\00\00" }>, align 8
@alloc_19c09be4531b094a322725cf0a11ed2f = private unnamed_addr constant <{ [23 x i8] }> <{ [23 x i8] c"i586-unknown-linux-musl" }>, align 32
@alloc_08162b1f974f9cc775dad670ba3e74c8 = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_19c09be4531b094a322725cf0a11ed2f, [8 x i8] c"\17\00\00\00\00\00\00\00" }>, align 8
@alloc_039be87febd2581b6cb7ae9d8808876a = private unnamed_addr constant <{ [14 x i8] }> <{ [14 x i8] c"-Wl,-melf_i386" }>, align 1
@alloc_0c3cbb61e273e9decf597461734e2fad = private unnamed_addr constant <{ [5 x i8] }> <{ [5 x i8] c"thumb" }>, align 1
@alloc_f2656da7298b9bdee5ee83a09b006fa5 = private unnamed_addr constant <{ [16 x i8] }> <{ [16 x i8] c"-mfloat-abi=hard" }>, align 1
@alloc_cc6952c31c7d0cb3d958b2f5eacfe929 = private unnamed_addr constant <{ [8 x i8] }> <{ [8 x i8] c"thumbv6m" }>, align 1
@alloc_a01207b4652ec6db7304d0a7e2b20d7f = private unnamed_addr constant <{ [15 x i8] }> <{ [15 x i8] c"-march=armv6s-m" }>, align 1
@alloc_9e8bcea83bc94edd17612cbf9ec7d4bd = private unnamed_addr constant <{ [9 x i8] }> <{ [9 x i8] c"thumbv7em" }>, align 1
@alloc_e57be74658b51773b549f3fed1c79d67 = private unnamed_addr constant <{ [15 x i8] }> <{ [15 x i8] c"-march=armv7e-m" }>, align 1
@alloc_f3051cfe15e158e486053f651e14743b = private unnamed_addr constant <{ [17 x i8] }> <{ [17 x i8] c"-mfpu=fpv4-sp-d16" }>, align 1
@alloc_3fcf9bf3121d12ab42f4f662c36603f4 = private unnamed_addr constant <{ [8 x i8] }> <{ [8 x i8] c"thumbv7m" }>, align 1
@alloc_f1e4857c0109cc7d1f50a6831c36a2e0 = private unnamed_addr constant <{ [14 x i8] }> <{ [14 x i8] c"-march=armv7-m" }>, align 1
@alloc_4bc30bfae0b5c5eb36e7b3d8aa0d403b = private unnamed_addr constant <{ [13 x i8] }> <{ [13 x i8] c"thumbv8m.base" }>, align 1
@alloc_0011d2513c69697cbd571ad97407203e = private unnamed_addr constant <{ [19 x i8] }> <{ [19 x i8] c"-march=armv8-m.base" }>, align 1
@alloc_429cf668086349304c951d390f4b5010 = private unnamed_addr constant <{ [13 x i8] }> <{ [13 x i8] c"thumbv8m.main" }>, align 1
@alloc_dc51b57556fb2595e85c37cc22852680 = private unnamed_addr constant <{ [19 x i8] }> <{ [19 x i8] c"-march=armv8-m.main" }>, align 1
@alloc_0568715ed8ebf02221bd41d1542c897f = private unnamed_addr constant <{ [17 x i8] }> <{ [17 x i8] c"-mfpu=fpv5-sp-d16" }>, align 1
@alloc_2228cca264dfa5db98a42d06d900f648 = private unnamed_addr constant <{ [8 x i8] }> <{ [8 x i8] c"armebv7r" }>, align 1
@alloc_9d6eeed6a2088b11cc87e5006c6d20d8 = private unnamed_addr constant <{ [6 x i8] }> <{ [6 x i8] c"armv7r" }>, align 1
@alloc_dae1c8a3ce59fa63d5d70e6cd75646fd = private unnamed_addr constant <{ [5 x i8] }> <{ [5 x i8] c"armeb" }>, align 1
@alloc_45a133c5920720a959cae3ea65bbd294 = private unnamed_addr constant <{ [15 x i8] }> <{ [15 x i8] c"-mlittle-endian" }>, align 1
@alloc_99f9925cdd02c4d8a5a40e274a61f0d1 = private unnamed_addr constant <{ [12 x i8] }> <{ [12 x i8] c"-mbig-endian" }>, align 1
@alloc_4d057683a551c3a84871be5be0892c9e = private unnamed_addr constant <{ [14 x i8] }> <{ [14 x i8] c"-march=armv7-r" }>, align 1
@alloc_2aa361d2b2561a169b2ee0e98632101b = private unnamed_addr constant <{ [6 x i8] }> <{ [6 x i8] c"armv7a" }>, align 1
@alloc_22a6d0e24a3ac3ed7016f4ca447b0cea = private unnamed_addr constant <{ [7 x i8] }> <{ [7 x i8] c"riscv32" }>, align 1
@alloc_8f8dc58223e03021a07a335aedb98959 = private unnamed_addr constant <{ [7 x i8] }> <{ [7 x i8] c"riscv64" }>, align 1
@alloc_1faf5d0354d623f7bb9ca09d861c04a0 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\FB\06\00\00%\00\00\00" }>, align 8
@alloc_8092ccd99cb94b0213fd5864ca7ee6ea = private unnamed_addr constant <{ [2 x i8] }> <{ [2 x i8] c"64" }>, align 1
@alloc_8e020aace2b3cf2c6b8375c8868270b7 = private unnamed_addr constant <{ [2 x i8] }> <{ [2 x i8] c"32" }>, align 1
@alloc_9f2e36679ac9392fa8decb41a32d8d34 = private unnamed_addr constant <{ [9 x i8] }> <{ [9 x i8] c"-march=rv" }>, align 1
@alloc_3660eaf9466a63c5011688f10013bfa9 = private unnamed_addr constant <{ [11 x i8] }> <{ [11 x i8] c"-mabi=ilp32" }>, align 1
@alloc_d22d4e41f3fb4bae931e19eb35fe9431 = private unnamed_addr constant <{ [10 x i8] }> <{ [10 x i8] c"-mabi=lp64" }>, align 1
@alloc_a7c9ca72c11093650cf44889a373033c = private unnamed_addr constant <{ [13 x i8] }> <{ [13 x i8] c"-march=rv32gc" }>, align 1
@alloc_9220c9497f1539d2a60dfa87a7f21144 = private unnamed_addr constant <{ [12 x i8] }> <{ [12 x i8] c"-mabi=ilp32d" }>, align 1
@alloc_99fa0b5888dc10f4c50aa48e291c6256 = private unnamed_addr constant <{ [13 x i8] }> <{ [13 x i8] c"-march=rv64gc" }>, align 1
@alloc_7b9555fee1299a470a2a392e4a855e22 = private unnamed_addr constant <{ [11 x i8] }> <{ [11 x i8] c"-mabi=lp64d" }>, align 1
@alloc_d237ae71b6ea8a187836abbbf75bd70f = private unnamed_addr constant <{ [15 x i8] }> <{ [15 x i8] c"-mcmodel=medany" }>, align 1
@alloc_2ede462879451aca3a36afa82b7b5797 = private unnamed_addr constant <{ [6 x i8] }> <{ [6 x i8] c"macabi" }>, align 1
@alloc_b2d37183adc33931855abdf1c8d99af3 = private unnamed_addr constant <{ [7 x i8] }> <{ [7 x i8] c"ios-sim" }>, align 1
@alloc_f250651e2d9b8f5fecd4fc1371010fb5 = private unnamed_addr constant <{ [10 x i8] }> <{ [10 x i8] c"riscv64gc-" }>, align 1
@alloc_b3f97f6819a2f7a4214dfd5fd78a1879 = private unnamed_addr constant <{ [10 x i8] }> <{ [10 x i8] c"riscv32gc-" }>, align 1
@alloc_48c3b3721263e185f13404652b82644c = private unnamed_addr constant <{ [9 x i8] }> <{ [9 x i8] c"--target=" }>, align 1
@alloc_c8adee6f996154d97a698ffa54535060 = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_48c3b3721263e185f13404652b82644c, [8 x i8] c"\09\00\00\00\00\00\00\00" }>, align 8
@alloc_5cf33120af627c07b42366ea53dca323 = private unnamed_addr constant <{ [33 x i8] }> <{ [33 x i8] c"--target=i686-unknown-windows-gnu" }>, align 1
@alloc_d6fc349918484dbbe14080c77dfdbabb = private unnamed_addr constant <{ [35 x i8] }> <{ [35 x i8] c"--target=x86_64-unknown-windows-gnu" }>, align 1
@alloc_a7b6a7eea7096436363498a441d6ae17 = private unnamed_addr constant <{ [9 x i8] }> <{ [9 x i8] c"riscv32gc" }>, align 1
@alloc_bbee0ca33ae2958e9e93e5ee15514583 = private unnamed_addr constant <{ [9 x i8] }> <{ [9 x i8] c"riscv64gc" }>, align 1
@alloc_5e6b17cca071da7d990117d26e3178ee = private unnamed_addr constant <{ [26 x i8] }> <{ [26 x i8] c"IPHONEOS_DEPLOYMENT_TARGET" }>, align 1
@alloc_00facfb8be4a97f5b6c22c6542b2c3ba = private unnamed_addr constant <{ [10 x i8] }> <{ [10 x i8] c"-apple-ios" }>, align 1
@alloc_a929a64d0ce25feaed02c060dc615591 = private unnamed_addr constant <{ [10 x i8] }> <{ [10 x i8] c"-simulator" }>, align 1
@alloc_2f1ad39d10235aaa66206a9a25b1b75e = private unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_48c3b3721263e185f13404652b82644c, [8 x i8] c"\09\00\00\00\00\00\00\00", ptr @alloc_00facfb8be4a97f5b6c22c6542b2c3ba, [8 x i8] c"\0A\00\00\00\00\00\00\00", ptr @alloc_a929a64d0ce25feaed02c060dc615591, [8 x i8] c"\0A\00\00\00\00\00\00\00" }>, align 8
@alloc_776b9bd254faeb256fc1089ede8a8fde = private unnamed_addr constant <{ [21 x i8] }> <{ [21 x i8] c"-apple-ios13.0-macabi" }>, align 1
@alloc_123b359a346e6ccba01e215a7cb3b3a6 = private unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_48c3b3721263e185f13404652b82644c, [8 x i8] c"\09\00\00\00\00\00\00\00", ptr @alloc_776b9bd254faeb256fc1089ede8a8fde, [8 x i8] c"\15\00\00\00\00\00\00\00" }>, align 8
@alloc_7941ed94f61b58dfa107625c0aeb85fb = private unnamed_addr constant <{ [13 x i8] }> <{ [13 x i8] c"-apple-darwin" }>, align 1
@alloc_7e77c00728780c85291a1df8e3323c9c = private unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_48c3b3721263e185f13404652b82644c, [8 x i8] c"\09\00\00\00\00\00\00\00", ptr @alloc_7941ed94f61b58dfa107625c0aeb85fb, [8 x i8] c"\0D\00\00\00\00\00\00\00" }>, align 8
@alloc_132e56919f12bc960c1813c9a0f5f651 = private unnamed_addr constant <{ [7 x i8] }> <{ [7 x i8] c"-Brepro" }>, align 1
@alloc_743f82f71d559d6f106648dedad90b62 = private unnamed_addr constant <{ [10 x i8] }> <{ [10 x i8] c"-arch:IA32" }>, align 1
@alloc_9f883bc2da2d0fc100b61f50ad132a5d = private unnamed_addr constant <{ [2 x i8] }> <{ [2 x i8] c"86" }>, align 1
@alloc_034b941fb76b6ce506d959ae10d96156 = private unnamed_addr constant <{ [47 x i8] }> <{ [47 x i8] c"-D_ARM_WINAPI_PARTITION_DESKTOP_SDK_AVAILABLE=1" }>, align 1
@alloc_230071e029a1fc930d798456b0bac9e4 = private unnamed_addr constant <{ [7 x i8] }> <{ [7 x i8] c"-shared" }>, align 1
@alloc_29ca32102f9cd38db81d22cc0c72cad1 = private unnamed_addr constant <{ [11 x i8] }> <{ [11 x i8] c"-stdlib=lib" }>, align 1
@alloc_a33d7790acdcf53b8e00c7f829d9ab5a = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_29ca32102f9cd38db81d22cc0c72cad1, [8 x i8] c"\0B\00\00\00\00\00\00\00" }>, align 8
@alloc_c521ab1e17b8f2d942e8a7fd021a0db1 = private unnamed_addr constant <{ [51 x i8] }> <{ [51 x i8] c"cargo:warning=cpp_set_stdlib is specified, but the " }>, align 1
@alloc_b4232875c73ae200e5cc89a33bbc8600 = private unnamed_addr constant <{ [48 x i8] }> <{ [48 x i8] c" compiler does not support this option, ignored\0A" }>, align 1
@alloc_1252b3a35338118ad8abcbd86ffdf7d4 = private unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_c521ab1e17b8f2d942e8a7fd021a0db1, [8 x i8] c"3\00\00\00\00\00\00\00", ptr @alloc_b4232875c73ae200e5cc89a33bbc8600, [8 x i8] c"0\00\00\00\00\00\00\00" }>, align 8
@alloc_5763b6a54bf8f8240c69365768c6f647 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\10\07\00\00\0D\00\00\00" }>, align 8
@alloc_d074057198797c7d4fc11d6c2ce30942 = private unnamed_addr constant <{ [3 x i8] }> <{ [3 x i8] c"7.0" }>, align 1
@alloc_7af85607d999a4b5a5481916f26b3542 = private unnamed_addr constant <{ [6 x i8] }> <{ [6 x i8] c"ml.exe" }>, align 1
@alloc_4e036210cc29d3d5269cec83d17616d1 = private unnamed_addr constant <{ [12 x i8] }> <{ [12 x i8] c"armasm64.exe" }>, align 1
@alloc_f1faf5d3a1254fbbce3d139767342bda = private unnamed_addr constant <{ [10 x i8] }> <{ [10 x i8] c"armasm.exe" }>, align 1
@alloc_17101dfd18ea3022894d1cd18cdfc86d = private unnamed_addr constant <{ [8 x i8] }> <{ [8 x i8] c"ml64.exe" }>, align 1
@alloc_a3af1659480bb1b10c0fe26e7f9f8469 = private unnamed_addr constant <{ [62 x i8] }> <{ [62 x i8] c"cargo:warning=The MSVC ARM assemblers do not support -D flags\0A" }>, align 1
@alloc_215c65334048a814eff3a175adeaa3b0 = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_a3af1659480bb1b10c0fe26e7f9f8469, [8 x i8] c">\00\00\00\00\00\00\00" }>, align 8
@alloc_c939cfaaee370d68db6de9d9ea786a7f = private unnamed_addr constant <{ [8 x i8] }> <{ [8 x i8] c"-safeseh" }>, align 1
@alloc_159fe3a8ab30ec2024a5e94108be9e1a = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\008\07\00\00\16\00\00\00" }>, align 8
@alloc_27c79903aaff568c36324265d9159faf = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00j\07\00\00\1B\00\00\00" }>, align 8
@alloc_c3f16f7c5245486b4e177850c8694440 = private unnamed_addr constant <{ [8 x i8] }> <{ [8 x i8] c"_dlink.o" }>, align 1
@alloc_a11657f3793679f7f056b48fca419e7b = private unnamed_addr constant <{ [13 x i8] }> <{ [13 x i8] c"--device-link" }>, align 1
@alloc_016f5ca81b0dbbd9f5d4343a3ee1c0bb = private unnamed_addr constant <{ [2 x i8] }> <{ [2 x i8] c"-o" }>, align 1
@alloc_45dab9e86f26259e74b4e50d284b9579 = private unnamed_addr constant <{ [4 x i8] }> <{ [4 x i8] c"nvcc" }>, align 1
@alloc_89f4a5bf8d185d232761d0579b59101f = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\96\07\00\00\0D\00\00\00" }>, align 8
@alloc_917f54eb88698f4da5ba100ef4c92088 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\95\07\00\00!\00\00\00" }>, align 8
@alloc_ca5ec81c00532c1ec9c9b006b0952509 = private unnamed_addr constant <{ [4 x i8] }> <{ [4 x i8] c".lib" }>, align 1
@alloc_0d558d8017f55332bfe2917065b4c1e7 = private unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_513570631223a12912d85da2bec3b15a, [8 x i8] zeroinitializer, ptr @alloc_ca5ec81c00532c1ec9c9b006b0952509, [8 x i8] c"\04\00\00\00\00\00\00\00" }>, align 8
@alloc_115ce9d95a11885e00c32cc5f1d9e7c2 = private unnamed_addr constant <{ [63 x i8] }> <{ [63 x i8] c"Could not copy or create a hard-link to the generated lib file." }>, align 1
@alloc_144ec2fd70839be71cc9a0b53ba234b1 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00}\07\00\00\16\00\00\00" }>, align 8
@alloc_f5f6f47c93102c94cc16108b227ff811 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00z\07\00\00\0D\00\00\00" }>, align 8
@alloc_da42b89e167431b08a8ca4f0d9153023 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00y\07\00\00\0D\00\00\00" }>, align 8
@alloc_1eaf46f2c91ec610858a6d81136b4297 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00r\07\00\00\1B\00\00\00" }>, align 8
@alloc_471870ba25b246129af66f8ea5e57076 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00k\07\00\00\0D\00\00\00" }>, align 8
@alloc_2a61735c0e82bd33af962996ecd5c650 = private unnamed_addr constant <{ [12 x i8] }> <{ [12 x i8] c"ZERO_AR_DATE" }>, align 1
@alloc_c19f8e6fdbd841a92fcbd06e3e43d2a4 = private unnamed_addr constant <{ [2 x i8] }> <{ [2 x i8] c"cq" }>, align 1
@alloc_fdcf22969251ca6d3bde23eef6bc3378 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\CB\07\00\00\0D\00\00\00" }>, align 8
@alloc_6da0a811697491476a24419b6fca421e = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\AF\07\00\00!\00\00\00" }>, align 8
@alloc_0041511d1136e43ee9f53490bf9d5142 = private unnamed_addr constant <{ [5 x i8] }> <{ [5 x i8] c"-out:" }>, align 1
@alloc_f0b2119d26c18218312e94b0675a6bf9 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\AD\07\00\00\0D\00\00\00" }>, align 8
@alloc_b38ac6c73fc67244eb0a01af36f25512 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\A0\07\00\00&\00\00\00" }>, align 8
@alloc_a3a02963d82f7a89d918ad3fa8eeaa14 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\9D\07\00\00\16\00\00\00" }>, align 8
@alloc_c264c76aca64ae3ac231ed5a95c0ae2a = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_2ede462879451aca3a36afa82b7b5797, [8 x i8] c"\06\00\00\00\00\00\00\00" }>, align 8
@alloc_c9731b7c6d9201a69478c3bc0ad4a76a = private unnamed_addr constant <{ [3 x i8] }> <{ [3 x i8] c"sim" }>, align 1
@alloc_5c9474672536834b7e3f8d1a5847a16f = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_c9731b7c6d9201a69478c3bc0ad4a76a, [8 x i8] c"\03\00\00\00\00\00\00\00" }>, align 8
@alloc_56c6c86c0c65c0ee44c306d0d635a461 = private unnamed_addr constant <{ [6 x i8] }> <{ [6 x i8] c"armv7s" }>, align 8
@alloc_c9b31bd17a1f719600fa7ddda09043a9 = private unnamed_addr constant <{ [8 x i8] }> <{ [8 x i8] c"thumbv7s" }>, align 8
@alloc_ef317edef4f11a044c5fdf10799a7192 = private unnamed_addr constant <{ [6 x i8] }> <{ [6 x i8] c"arm64e" }>, align 8
@alloc_376bdcfa405ec665cc70b7f9e8623184 = private unnamed_addr constant <{ [5 x i8] }> <{ [5 x i8] c"arm64" }>, align 8
@alloc_244175aac74fc6b7eaa65a10e9512fa9 = private unnamed_addr constant <{ [4 x i8] }> <{ [4 x i8] c"i386" }>, align 4
@alloc_12afff58fc10aaa40078fca16feb2489 = private unnamed_addr constant <{ [36 x i8] }> <{ [36 x i8] c"Unknown architecture for iOS target." }>, align 1
@alloc_5430fcd9e9c5e883ab3985ccfe705ce0 = private unnamed_addr constant <{ [46 x i8] }> <{ [46 x i8] c"Unknown architecture for iOS simulator target." }>, align 1
@alloc_92d57d3d93ccc1643a239789269400af = private unnamed_addr constant <{ [11 x i8] }> <{ [11 x i8] c"-arch arm64" }>, align 1
@alloc_6b2765f28238cf8af62f4281a7e2f9e7 = private unnamed_addr constant <{ [23 x i8] }> <{ [23 x i8] c"-miphoneos-version-min=" }>, align 1
@alloc_b5e9f6268f93aa3e2d2ee15afb830bf0 = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_6b2765f28238cf8af62f4281a7e2f9e7, [8 x i8] c"\17\00\00\00\00\00\00\00" }>, align 8
@alloc_2d4ed760b4ca67eedbf12a2ee635e4ea = private unnamed_addr constant <{ [8 x i8] }> <{ [8 x i8] c"iphoneos" }>, align 1
@alloc_32325604c39ff9b2857c9c8b2687a200 = private unnamed_addr constant <{ [28 x i8] }> <{ [28 x i8] c"-mios-simulator-version-min=" }>, align 1
@alloc_bd5c8933748b5541c4595054bc891b59 = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_32325604c39ff9b2857c9c8b2687a200, [8 x i8] c"\1C\00\00\00\00\00\00\00" }>, align 8
@alloc_d591693b3561c2db9a54cfb309e4431a = private unnamed_addr constant <{ [15 x i8] }> <{ [15 x i8] c"iphonesimulator" }>, align 1
@alloc_4f2611dc79bd9cd98c2c34da25deb4f6 = private unnamed_addr constant <{ [6 x i8] }> <{ [6 x i8] c"macosx" }>, align 1
@alloc_3eb152deda579eefed2ae0cf55ec5ee2 = private unnamed_addr constant <{ [27 x i8] }> <{ [27 x i8] c"Detecting iOS SDK path for " }>, align 1
@alloc_39a9ba2fc6d4614d455454e4cc4d68c3 = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_3eb152deda579eefed2ae0cf55ec5ee2, [8 x i8] c"\1B\00\00\00\00\00\00\00" }>, align 8
@alloc_b8bce4efae436b49abaa39fad861abfb = private unnamed_addr constant <{ [9 x i8] }> <{ [9 x i8] c"-isysroot" }>, align 1
@alloc_43c474570314f4572f62194a3c9378a9 = private unnamed_addr constant <{ [15 x i8] }> <{ [15 x i8] c"-fembed-bitcode" }>, align 1
@alloc_2349b6ad92b2cfbedc2e5d8725cb7fdd = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00&\08\00\00\18\00\00\00" }>, align 8
@alloc_c8aa5cb689f355a32d115407f3c24b0a = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\D9\07\00\00\14\00\00\00" }>, align 8
@alloc_82c2d43c87763710e78bb05c81c8ea78 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\D8\07\00\00\16\00\00\00" }>, align 8
@alloc_639bc596b99da46a1bc702d6a1f317e1 = private unnamed_addr constant <{ [2 x i8] }> <{ [2 x i8] c"CC" }>, align 1
@alloc_504d75cff5c3576097db43f0a1018a84 = private unnamed_addr constant <{ [6 x i8] }> <{ [6 x i8] c"cl.exe" }>, align 1
@alloc_fd319f2c1e1d49f0a66c3db6da75f0d9 = private unnamed_addr constant <{ [3 x i8] }> <{ [3 x i8] c"gcc" }>, align 1
@alloc_1d17e2ba4db2e63d90f8d9f3c1e50f79 = private unnamed_addr constant <{ [2 x i8] }> <{ [2 x i8] c"cc" }>, align 1
@alloc_b02cb0441008eafb9892df4255d9f1a7 = private unnamed_addr constant <{ [5 x i8] }> <{ [5 x i8] c"clang" }>, align 1
@alloc_add2f157e4bfef0d5e7d31c8008d03ed = private unnamed_addr constant <{ [3 x i8] }> <{ [3 x i8] c"CXX" }>, align 1
@alloc_cb076f0afa19e9ba03913fce6f3841a9 = private unnamed_addr constant <{ [3 x i8] }> <{ [3 x i8] c"g++" }>, align 1
@alloc_177fdeb88440eccb3bdc261f65e05f87 = private unnamed_addr constant <{ [3 x i8] }> <{ [3 x i8] c"c++" }>, align 1
@alloc_5603e93cf20df62c310667daca4473ed = private unnamed_addr constant <{ [7 x i8] }> <{ [7 x i8] c"clang++" }>, align 1
@alloc_f5ff57bad6cc6774c9b482eb6de9ccd3 = private unnamed_addr constant <{ [7 x i8] }> <{ [7 x i8] c"solaris" }>, align 1
@alloc_369c643820514fbe33fb426e73a3da06 = private unnamed_addr constant <{ [7 x i8] }> <{ [7 x i8] c"illumos" }>, align 1
@alloc_e85411c51d5ab9a408a5746520e9993a = private unnamed_addr constant <{ [8 x i8] }> <{ [8 x i8] c"cloudabi" }>, align 1
@alloc_05f1b7826099711d1fc54dcf8cba349b = private unnamed_addr constant <{ [11 x i8] }> <{ [11 x i8] c"wasm32-wasi" }>, align 1
@alloc_2346b2641b64611ab313776a27464948 = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_05f1b7826099711d1fc54dcf8cba349b, [8 x i8] c"\0B\00\00\00\00\00\00\00" }>, align 8
@alloc_1a3dc7d65223a2b6b7a0865d8566565c = private unnamed_addr constant <{ [19 x i8] }> <{ [19 x i8] c"wasm32-unknown-wasi" }>, align 1
@alloc_f68e6817d5d8bda8975f0cb0c4e548e7 = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_1a3dc7d65223a2b6b7a0865d8566565c, [8 x i8] c"\13\00\00\00\00\00\00\00" }>, align 8
@alloc_8436c7ea297c3c73cc6c2351e398f290 = private unnamed_addr constant <{ [22 x i8] }> <{ [22 x i8] c"wasm32-unknown-unknown" }>, align 1
@alloc_0716a0156d64c6fc39ea5c0d9fd278d1 = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_8436c7ea297c3c73cc6c2351e398f290, [8 x i8] c"\16\00\00\00\00\00\00\00" }>, align 8
@alloc_110857d1d1d77f8ed5bbe23627c1cbb1 = private unnamed_addr constant <{ [7 x i8] }> <{ [7 x i8] c"vxworks" }>, align 1
@alloc_3134a27d02abb6cf7466c8e44bccaa0d = private unnamed_addr constant <{ [17 x i8] }> <{ [17 x i8] c"armv7a-kmc-solid_" }>, align 1
@alloc_5e1bcd26e4ab9799b1f9097d32113a22 = private unnamed_addr constant <{ [18 x i8] }> <{ [18 x i8] c"aarch64-kmc-solid_" }>, align 1
@alloc_3bb2650aa074fcfb8c10a9c40791bfbc = private unnamed_addr constant <{ [1 x i8] }> <{ [1 x i8] c"-" }>, align 1
@alloc_0de5d60b87cea4c48c3547af75013e3e = private unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_513570631223a12912d85da2bec3b15a, [8 x i8] zeroinitializer, ptr @alloc_3bb2650aa074fcfb8c10a9c40791bfbc, [8 x i8] c"\01\00\00\00\00\00\00\00" }>, align 8
@alloc_f848e9701ca9b84cf6f7d47480b973ed = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\9F\08\00\00\1B\00\00\00" }>, align 8
@alloc_a789758bf8574a18f3f7a6a845dc0da6 = private unnamed_addr constant <{ [16 x i8] }> <{ [16 x i8] c"aarch64-kmc-elf-" }>, align 1
@alloc_887858f1a0c34327cbffaa722a2a318f = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_a789758bf8574a18f3f7a6a845dc0da6, [8 x i8] c"\10\00\00\00\00\00\00\00" }>, align 8
@alloc_0cc4263cd48b4529c7fe0d119da44a96 = private unnamed_addr constant <{ [13 x i8] }> <{ [13 x i8] c"arm-kmc-eabi-" }>, align 1
@alloc_d6132456affc35010d6d6aff1e95df05 = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_0cc4263cd48b4529c7fe0d119da44a96, [8 x i8] c"\0D\00\00\00\00\00\00\00" }>, align 8
@alloc_6109f8f528b60846529eae6e04558a98 = private unnamed_addr constant <{ [5 x i8] }> <{ [5 x i8] c"wr-cc" }>, align 1
@alloc_9ec8c6d048472a3459eb75a4ac024d72 = private unnamed_addr constant <{ [6 x i8] }> <{ [6 x i8] c"wr-c++" }>, align 1
@alloc_2eebde9b7ad4527102e6cec68a24b80e = private unnamed_addr constant <{ [4 x i8] }> <{ [4 x i8] c".exe" }>, align 1
@alloc_8f95c18a4a661b5d8d9152f155792dde = private unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_513570631223a12912d85da2bec3b15a, [8 x i8] zeroinitializer, ptr @alloc_2eebde9b7ad4527102e6cec68a24b80e, [8 x i8] c"\04\00\00\00\00\00\00\00" }>, align 8
@alloc_f1509a2da9afd613c2afd0bf46a52ef1 = private unnamed_addr constant <{ [4 x i8] }> <{ [4 x i8] c"NVCC" }>, align 1
@alloc_1d23188302ee5caf448bdc2e14c84117 = private unnamed_addr constant <{ [7 x i8] }> <{ [7 x i8] c"-ccbin=" }>, align 1
@alloc_a251c5e63303094571e74f2cd541fdd1 = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_1d23188302ee5caf448bdc2e14c84117, [8 x i8] c"\07\00\00\00\00\00\00\00" }>, align 8
@alloc_ac917e6b72d08d3093cd8e18069d7cec = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\D2\08\00\00/\00\00\00" }>, align 8
@alloc_5111a86a37bdc9b4f4d3a40bd557acd1 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\D3\08\00\00O\00\00\00" }>, align 8
@alloc_a8cad36d767672057759cbbeb9b6f676 = private unnamed_addr constant <{ [3 x i8] }> <{ [3 x i8] c"exe" }>, align 1
@alloc_7a5aebbbcd0a4974a7e7e808cab5574c = private unnamed_addr constant <{ [18 x i8] }> <{ [18 x i8] c"i686-linux-android" }>, align 32
@alloc_4a951866226d2517b8b8298a1effacd7 = private unnamed_addr constant <{ [1 x i8] }> <{ [1 x i8] c"d" }>, align 1
@alloc_c0c8213703c65c564c978b29f74b4fbc = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\DC\08\00\00J\00\00\00" }>, align 8
@alloc_2274f2201aa4d63b9a50279e95df4721 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\DC\08\00\008\00\00\00" }>, align 8
@alloc_c63fd408c4d20905f033da728e0a5e04 = private unnamed_addr constant <{ [14 x i8] }> <{ [14 x i8] c"-mstackrealign" }>, align 1
@alloc_e6c3a5329d8e64d4f19fef5f230c1e03 = private unnamed_addr constant <{ [58 x i8] }> <{ [58 x i8] c"CUDA compilation currently assumes empty pre-existing args" }>, align 1
@alloc_158177ce54d4bcb1d4a140bcbe0bbf56 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\B2\08\00\00\0D\00\00\00" }>, align 8
@alloc_8d315b232a4213ba20538d7784786205 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00F\08\00\00\16\00\00\00" }>, align 8
@alloc_ad6ced463779353c37960207ee4b5199 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00E\08\00\00\14\00\00\00" }>, align 8
@alloc_3a99d67d95499667e320013c50446bb6 = private unnamed_addr constant <{ [14 x i8] }> <{ [14 x i8] c"--driver-mode=" }>, align 1
@alloc_ed017c1da661d52aaae98975e990d7a6 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00a\08\00\00\1F\00\00\00" }>, align 8
@alloc_bafe295571c839c7be2ab08b8c189e77 = private unnamed_addr constant <{ [10 x i8] }> <{ [10 x i8] c"emscripten" }>, align 1
@alloc_e7b0dd178336291b9ad3b8b25bc77cb0 = private unnamed_addr constant <{ [4 x i8] }> <{ [4 x i8] c"emcc" }>, align 1
@alloc_251d14dcde4e57d54686f7397fa1d961 = private unnamed_addr constant <{ [4 x i8] }> <{ [4 x i8] c"em++" }>, align 1
@alloc_d0f77b2dca12c49dffa7951cbb3c8c6c = private unnamed_addr constant <{ [3 x i8] }> <{ [3 x i8] c"cmd" }>, align 1
@alloc_2c57a54d2b6a510e644057917d4e770a = private unnamed_addr constant <{ [2 x i8] }> <{ [2 x i8] c"/c" }>, align 1
@alloc_1a40f30be108ae8075e3ae279d42d5ce = private unnamed_addr constant <{ [4 x i8] }> <{ [4 x i8] c".bat" }>, align 1
@alloc_7ea3684f0e0f178fe29e0cc4cd7596c4 = private unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_513570631223a12912d85da2bec3b15a, [8 x i8] zeroinitializer, ptr @alloc_1a40f30be108ae8075e3ae279d42d5ce, [8 x i8] c"\04\00\00\00\00\00\00\00" }>, align 8
@alloc_dcbc225a8ec7dbfaaef714ff8a7176fb = private unnamed_addr constant <{ [6 x i8] }> <{ [6 x i8] c"TARGET" }>, align 1
@alloc_365e0f4ac7a4ea86a3f1f77427fa7258 = private unnamed_addr constant <{ [4 x i8] }> <{ [4 x i8] c"HOST" }>, align 1
@alloc_27cca3636828088e60ce450d2eca2060 = private unnamed_addr constant <{ [1 x i8] }> <{ [1 x i8] c"_" }>, align 1
@alloc_878aa3d0e35c7aa4e78d5f5493e47ec3 = private unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_513570631223a12912d85da2bec3b15a, [8 x i8] zeroinitializer, ptr @alloc_27cca3636828088e60ce450d2eca2060, [8 x i8] c"\01\00\00\00\00\00\00\00" }>, align 8
@alloc_f4c424ec5b1e502ca1eebf1933ca91c7 = private unnamed_addr constant <{ [36 x i8] }> <{ [36 x i8] c"Could not find environment variable " }>, align 1
@alloc_0f52f98e9fa44caf6668aeb0b1c94ca5 = private unnamed_addr constant <{ [1 x i8] }> <{ [1 x i8] c"." }>, align 1
@alloc_4b948adc160558b9edaf201bb57b1e8a = private unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_f4c424ec5b1e502ca1eebf1933ca91c7, [8 x i8] c"$\00\00\00\00\00\00\00", ptr @alloc_0f52f98e9fa44caf6668aeb0b1c94ca5, [8 x i8] c"\01\00\00\00\00\00\00\00" }>, align 8
@alloc_02a15dbc27a9dedea5e108b99577fbc0 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\00\09\00\00\14\00\00\00" }>, align 8
@alloc_e688149260268cb5cdac35591705f64b = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\FF\08\00\00\16\00\00\00" }>, align 8
@alloc_f36ce88bd5d4a921175f5521f484b675 = private unnamed_addr constant <{ [13 x i8] }> <{ [13 x i8] c"RUSTC_WRAPPER" }>, align 1
@alloc_ff1f9b5128b4dbaa8145109ac9bd03a9 = private unnamed_addr constant <{ [7 x i8] }> <{ [7 x i8] c"sccache" }>, align 1
@alloc_23bd25c9136cdd6be0785848420e4283 = private unnamed_addr constant <{ [8 x i8] }> <{ [8 x i8] c"cachepot" }>, align 1
@alloc_24b58b57f364d7794d62c191275ce4cc = private unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_ff1f9b5128b4dbaa8145109ac9bd03a9, [8 x i8] c"\07\00\00\00\00\00\00\00", ptr @alloc_23bd25c9136cdd6be0785848420e4283, [8 x i8] c"\08\00\00\00\00\00\00\00" }>, align 8
@alloc_edf2d62ef413e565963b4f7f3bfeadd0 = private unnamed_addr constant <{ [6 x i8] }> <{ [6 x i8] c"distcc" }>, align 1
@alloc_6bbf98cdd2f8d575b017c75c391abc3f = private unnamed_addr constant <{ [5 x i8] }> <{ [5 x i8] c"icecc" }>, align 1
@alloc_8e9414eacc31188d25e90783a50f15ad = private unnamed_addr constant <{ [6 x i8] }> <{ [6 x i8] c"ccache" }>, align 1
@alloc_33cade1768715886f744ac1dbd717420 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00X\09\00\00\0E\00\00\00" }>, align 8
@alloc_69b511fd77924cd1f5bb7418a3719039 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00Z\09\00\00\0E\00\00\00" }>, align 8
@alloc_2d39a53e9735d5525c18f2daf108aea4 = private unnamed_addr constant <{ [9 x i8] }> <{ [9 x i8] c"CXXSTDLIB" }>, align 1
@alloc_f5fa10d2bd50b965d2515db045847aab = private unnamed_addr constant <{ [5 x i8] }> <{ [5 x i8] c"apple" }>, align 1
@alloc_818b542fceeb7daefb5b9643dad4a966 = private unnamed_addr constant <{ [7 x i8] }> <{ [7 x i8] c"freebsd" }>, align 1
@alloc_bbf2c625fc668a66341fe2f7b20a95e9 = private unnamed_addr constant <{ [7 x i8] }> <{ [7 x i8] c"openbsd" }>, align 1
@alloc_55bd26e36f08900e5c869cb88dc9b809 = private unnamed_addr constant <{ [6 x i8] }> <{ [6 x i8] c"stdc++" }>, align 1
@alloc_340bb2ea748861c08f730caddb6aed01 = private unnamed_addr constant <{ [10 x i8] }> <{ [10 x i8] c"c++_shared" }>, align 1
@alloc_b170742f2329051727cc99aae1f86f31 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00|\09\00\00\22\00\00\00" }>, align 8
@alloc_7fa75273537df66c602def948169ae68 = private unnamed_addr constant <{ [2 x i8] }> <{ [2 x i8] c"ar" }>, align 1
@alloc_5f04fdeda956ea9f4503903ae476611b = private unnamed_addr constant <{ [2 x i8] }> <{ [2 x i8] c"AR" }>, align 1
@alloc_9b5ac6d8b5cf203e45652bff0d7ee197 = private unnamed_addr constant <{ [3 x i8] }> <{ [3 x i8] c"-ar" }>, align 1
@alloc_4234db40e1ce475463cff2f5dffd2faf = private unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_513570631223a12912d85da2bec3b15a, [8 x i8] zeroinitializer, ptr @alloc_9b5ac6d8b5cf203e45652bff0d7ee197, [8 x i8] c"\03\00\00\00\00\00\00\00" }>, align 8
@alloc_6b43daf9a0ef49426c1b7bc8ad9b7934 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\AF\09\00\00\13\00\00\00" }>, align 8
@alloc_78ccc2b93b8bcc49ca3617d49e6f3452 = private unnamed_addr constant <{ [3 x i8] }> <{ [3 x i8] c"gar" }>, align 1
@alloc_c40153064fb92a17481b20bc456ae2ca = private unnamed_addr constant <{ [7 x i8] }> <{ [7 x i8] c"lib.exe" }>, align 1
@alloc_31db561ab94738c85cb2f5162a9b40a4 = private unnamed_addr constant <{ [4 x i8] }> <{ [4 x i8] c"emar" }>, align 1
@alloc_bb8497f1315c19ecb1e58d133610f024 = private unnamed_addr constant <{ [8 x i8] }> <{ [8 x i8] c"emar.bat" }>, align 1
@alloc_19cda2ae9a169f6bf578aacdc337f472 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\97\09\00\00\16\00\00\00" }>, align 8
@alloc_1ca3ad8cd132f0931241bdb97d154ffb = private unnamed_addr constant <{ [13 x i8] }> <{ [13 x i8] c"CROSS_COMPILE" }>, align 1
@alloc_dbc646421ca0e2fd092f73f34d237504 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\C7\09\00\00!\00\00\00" }>, align 8
@alloc_6eb514f081f23f557f37bdb53fa85bba = private unnamed_addr constant <{ [25 x i8] }> <{ [25 x i8] c"aarch64-unknown-linux-gnu" }>, align 32
@alloc_c5f4d8656e39f712a38a1cd7cf2a5edb = private unnamed_addr constant <{ [26 x i8] }> <{ [26 x i8] c"aarch64-unknown-linux-musl" }>, align 32
@alloc_42e1eb5754657294e767bb5606ff9bad = private unnamed_addr constant <{ [22 x i8] }> <{ [22 x i8] c"aarch64-unknown-netbsd" }>, align 32
@alloc_03b22d37d3f6347f265782d881f65e9a = private unnamed_addr constant <{ [25 x i8] }> <{ [25 x i8] c"arm-unknown-linux-gnueabi" }>, align 32
@alloc_609be0028cef2363ef5fe7e97f7985b0 = private unnamed_addr constant <{ [28 x i8] }> <{ [28 x i8] c"armv4t-unknown-linux-gnueabi" }>, align 32
@alloc_d153d9a393388b4f2fc0178d876b95e8 = private unnamed_addr constant <{ [29 x i8] }> <{ [29 x i8] c"armv5te-unknown-linux-gnueabi" }>, align 32
@alloc_4ce8d283abf7d098a5ec110dafbeae75 = private unnamed_addr constant <{ [30 x i8] }> <{ [30 x i8] c"armv5te-unknown-linux-musleabi" }>, align 32
@alloc_b574e5bc8681fff3b1205fee014805bf = private unnamed_addr constant <{ [21 x i8] }> <{ [21 x i8] c"arm-frc-linux-gnueabi" }>, align 32
@alloc_9f00487df608cafd8fa5d6f228d0142a = private unnamed_addr constant <{ [27 x i8] }> <{ [27 x i8] c"arm-unknown-linux-gnueabihf" }>, align 32
@alloc_0531836d6312b74f1d29fd3f7ea90215 = private unnamed_addr constant <{ [26 x i8] }> <{ [26 x i8] c"arm-unknown-linux-musleabi" }>, align 32
@alloc_803e610ff004c7eb40b5ac7f58081403 = private unnamed_addr constant <{ [28 x i8] }> <{ [28 x i8] c"arm-unknown-linux-musleabihf" }>, align 32
@alloc_8faab2446ba65238b230f762a56ebe83 = private unnamed_addr constant <{ [23 x i8] }> <{ [23 x i8] c"arm-unknown-netbsd-eabi" }>, align 32
@alloc_08aa8f33c08c3a7743cd1d4ebd216ad0 = private unnamed_addr constant <{ [27 x i8] }> <{ [27 x i8] c"armv6-unknown-netbsd-eabihf" }>, align 32
@alloc_cd28e20c40898be1fe7b3feb41947d84 = private unnamed_addr constant <{ [27 x i8] }> <{ [27 x i8] c"armv7-unknown-linux-gnueabi" }>, align 32
@alloc_b07658f6217dd8cde29342dcc169b5f1 = private unnamed_addr constant <{ [29 x i8] }> <{ [29 x i8] c"armv7-unknown-linux-gnueabihf" }>, align 32
@alloc_fb8d8fd7c1c0fb638237a59a898570b8 = private unnamed_addr constant <{ [30 x i8] }> <{ [30 x i8] c"armv7-unknown-linux-musleabihf" }>, align 32
@alloc_49892c7a934691c0ad8afd1c459c04c9 = private unnamed_addr constant <{ [33 x i8] }> <{ [33 x i8] c"armv7neon-unknown-linux-gnueabihf" }>, align 64
@alloc_18bb28957d2a2781bffbd87d78fbd0ba = private unnamed_addr constant <{ [34 x i8] }> <{ [34 x i8] c"armv7neon-unknown-linux-musleabihf" }>, align 64
@alloc_8358aecf877b683ba748c72e922a440a = private unnamed_addr constant <{ [31 x i8] }> <{ [31 x i8] c"thumbv7-unknown-linux-gnueabihf" }>, align 32
@alloc_b3b33492d2cfb1f66d5ebd2f2f44c7e6 = private unnamed_addr constant <{ [32 x i8] }> <{ [32 x i8] c"thumbv7-unknown-linux-musleabihf" }>, align 32
@alloc_3c0b606dbb8412746cb57a5c3a0fd424 = private unnamed_addr constant <{ [35 x i8] }> <{ [35 x i8] c"thumbv7neon-unknown-linux-gnueabihf" }>, align 64
@alloc_3dfa33062ceb6d7cd68bf126cb34a288 = private unnamed_addr constant <{ [36 x i8] }> <{ [36 x i8] c"thumbv7neon-unknown-linux-musleabihf" }>, align 64
@alloc_3f6d64de9c08611d6c849c13df5ee908 = private unnamed_addr constant <{ [27 x i8] }> <{ [27 x i8] c"armv7-unknown-netbsd-eabihf" }>, align 32
@alloc_0ffaecb6ca604b8b0c44682da9d6891d = private unnamed_addr constant <{ [26 x i8] }> <{ [26 x i8] c"hexagon-unknown-linux-musl" }>, align 32
@alloc_7c46b25b4e6331145280efb370f55c22 = private unnamed_addr constant <{ [19 x i8] }> <{ [19 x i8] c"i686-pc-windows-gnu" }>, align 32
@alloc_73453eef03728e0d38f82a23d7ac06ad = private unnamed_addr constant <{ [20 x i8] }> <{ [20 x i8] c"i686-uwp-windows-gnu" }>, align 32
@alloc_7457e4d248b95e05623656f1e9cff698 = private unnamed_addr constant <{ [22 x i8] }> <{ [22 x i8] c"i686-unknown-linux-gnu" }>, align 32
@alloc_a19dfb1a4336cda7557bbb2cd9100e8d = private unnamed_addr constant <{ [19 x i8] }> <{ [19 x i8] c"i686-unknown-netbsd" }>, align 32
@alloc_96cae7c25c3cfada20c104004d34ac1c = private unnamed_addr constant <{ [22 x i8] }> <{ [22 x i8] c"mips-unknown-linux-gnu" }>, align 32
@alloc_9bb9c2a464c26210182df7bfaa252bb0 = private unnamed_addr constant <{ [23 x i8] }> <{ [23 x i8] c"mips-unknown-linux-musl" }>, align 32
@alloc_e81d4449d3e68d148141997e527d4990 = private unnamed_addr constant <{ [24 x i8] }> <{ [24 x i8] c"mipsel-unknown-linux-gnu" }>, align 32
@alloc_437d8bc310c6ec9002d691c73db217fc = private unnamed_addr constant <{ [25 x i8] }> <{ [25 x i8] c"mipsel-unknown-linux-musl" }>, align 32
@alloc_242776da45da55e64759642fbadd286f = private unnamed_addr constant <{ [29 x i8] }> <{ [29 x i8] c"mips64-unknown-linux-gnuabi64" }>, align 32
@alloc_48ff3ae902862db64c3af33f199a2470 = private unnamed_addr constant <{ [31 x i8] }> <{ [31 x i8] c"mips64el-unknown-linux-gnuabi64" }>, align 32
@alloc_f90d2c8cc1ca7aedcfabe0de5ad3e397 = private unnamed_addr constant <{ [29 x i8] }> <{ [29 x i8] c"mipsisa32r6-unknown-linux-gnu" }>, align 32
@alloc_6776b6ee24c60526d80fa1bde19e85b2 = private unnamed_addr constant <{ [31 x i8] }> <{ [31 x i8] c"mipsisa32r6el-unknown-linux-gnu" }>, align 32
@alloc_85dd5179698ae2eff1e4d4d43bb7a5b1 = private unnamed_addr constant <{ [34 x i8] }> <{ [34 x i8] c"mipsisa64r6-unknown-linux-gnuabi64" }>, align 64
@alloc_13c92182e8237173ae2bdf648f51c632 = private unnamed_addr constant <{ [36 x i8] }> <{ [36 x i8] c"mipsisa64r6el-unknown-linux-gnuabi64" }>, align 64
@alloc_cb2ac90b539c40b827caaf7045d32d38 = private unnamed_addr constant <{ [25 x i8] }> <{ [25 x i8] c"powerpc-unknown-linux-gnu" }>, align 32
@alloc_0220e2137173e9b5a9d3682fe34a41e2 = private unnamed_addr constant <{ [28 x i8] }> <{ [28 x i8] c"powerpc-unknown-linux-gnuspe" }>, align 32
@alloc_b3239b0caf7d353c47422863d1b7cc00 = private unnamed_addr constant <{ [22 x i8] }> <{ [22 x i8] c"powerpc-unknown-netbsd" }>, align 32
@alloc_9a0ac57e530933140dc2b1b44418c759 = private unnamed_addr constant <{ [27 x i8] }> <{ [27 x i8] c"powerpc64-unknown-linux-gnu" }>, align 32
@alloc_221f99b97a10b5f6d21edfb1fc0933de = private unnamed_addr constant <{ [29 x i8] }> <{ [29 x i8] c"powerpc64le-unknown-linux-gnu" }>, align 32
@alloc_2f08b9b90c7d77d5f83c10f46c87c0ba = private unnamed_addr constant <{ [25 x i8] }> <{ [25 x i8] c"riscv32i-unknown-none-elf" }>, align 32
@alloc_823807b12ac1dee1d7a8be26195f816d = private unnamed_addr constant <{ [28 x i8] }> <{ [28 x i8] c"riscv32imac-unknown-none-elf" }>, align 32
@alloc_098cb1bf8260b9219a597251a63a56b5 = private unnamed_addr constant <{ [27 x i8] }> <{ [27 x i8] c"riscv32imc-unknown-none-elf" }>, align 32
@alloc_b0d095bb190ea7b354a8081b134ad00f = private unnamed_addr constant <{ [26 x i8] }> <{ [26 x i8] c"riscv64gc-unknown-none-elf" }>, align 32
@alloc_c0dbe1ca2b54ff30fe0a4df0ebec3d09 = private unnamed_addr constant <{ [28 x i8] }> <{ [28 x i8] c"riscv64imac-unknown-none-elf" }>, align 32
@alloc_96f121292d480b77ce62b4ba1aced51c = private unnamed_addr constant <{ [27 x i8] }> <{ [27 x i8] c"riscv64gc-unknown-linux-gnu" }>, align 32
@alloc_f8ddfc3ad9296d0a29b46b9eaaea52e0 = private unnamed_addr constant <{ [27 x i8] }> <{ [27 x i8] c"riscv32gc-unknown-linux-gnu" }>, align 32
@alloc_7c9de29a4ec3ad3ea9efee358af4d0bf = private unnamed_addr constant <{ [28 x i8] }> <{ [28 x i8] c"riscv64gc-unknown-linux-musl" }>, align 32
@alloc_6120896e7d7b3d4518bb8b788c1ac222 = private unnamed_addr constant <{ [28 x i8] }> <{ [28 x i8] c"riscv32gc-unknown-linux-musl" }>, align 32
@alloc_00392e2e90b60750ffd7ad7c1b7fc3f7 = private unnamed_addr constant <{ [23 x i8] }> <{ [23 x i8] c"s390x-unknown-linux-gnu" }>, align 32
@alloc_132bf13132f8a44ebe13a82490dcc404 = private unnamed_addr constant <{ [23 x i8] }> <{ [23 x i8] c"sparc-unknown-linux-gnu" }>, align 32
@alloc_09e91d470803eb94960a5682f641af1d = private unnamed_addr constant <{ [25 x i8] }> <{ [25 x i8] c"sparc64-unknown-linux-gnu" }>, align 32
@alloc_6c906a73d6f6b5c0b375a5f788c34479 = private unnamed_addr constant <{ [22 x i8] }> <{ [22 x i8] c"sparc64-unknown-netbsd" }>, align 32
@alloc_7b24cac58aeeb97daae00e2c092ab5a5 = private unnamed_addr constant <{ [19 x i8] }> <{ [19 x i8] c"sparcv9-sun-solaris" }>, align 32
@alloc_95d6b615e8bcfd89afec59c502b24b75 = private unnamed_addr constant <{ [16 x i8] }> <{ [16 x i8] c"armv7a-none-eabi" }>, align 16
@alloc_35079d0511f80956d087d24a8fe59442 = private unnamed_addr constant <{ [18 x i8] }> <{ [18 x i8] c"armv7a-none-eabihf" }>, align 32
@alloc_865b9a587966f9b6943c1de929a94a93 = private unnamed_addr constant <{ [18 x i8] }> <{ [18 x i8] c"armebv7r-none-eabi" }>, align 32
@alloc_c5a52dddb33af9c0f7a085045f9ad3db = private unnamed_addr constant <{ [20 x i8] }> <{ [20 x i8] c"armebv7r-none-eabihf" }>, align 32
@alloc_3ca8e11ce2a4605672be92e05df336de = private unnamed_addr constant <{ [16 x i8] }> <{ [16 x i8] c"armv7r-none-eabi" }>, align 16
@alloc_d8ef66488da7d0890e9008f2fb8a8fa3 = private unnamed_addr constant <{ [18 x i8] }> <{ [18 x i8] c"armv7r-none-eabihf" }>, align 32
@alloc_47f386d23fe7966b982b6cffe5398928 = private unnamed_addr constant <{ [18 x i8] }> <{ [18 x i8] c"thumbv6m-none-eabi" }>, align 32
@alloc_d984db71eb8472363f14fe2a6012a963 = private unnamed_addr constant <{ [19 x i8] }> <{ [19 x i8] c"thumbv7em-none-eabi" }>, align 32
@alloc_ccf4825a49200a6a077d4fd258bb0f7e = private unnamed_addr constant <{ [21 x i8] }> <{ [21 x i8] c"thumbv7em-none-eabihf" }>, align 32
@alloc_82a793628c353db686a77ae1d7af4f5c = private unnamed_addr constant <{ [18 x i8] }> <{ [18 x i8] c"thumbv7m-none-eabi" }>, align 32
@alloc_3ceb4e6f69670f4cfe2c8316a280a5de = private unnamed_addr constant <{ [23 x i8] }> <{ [23 x i8] c"thumbv8m.base-none-eabi" }>, align 32
@alloc_95ce1fc5f3bc1620612dff1b2f46ba23 = private unnamed_addr constant <{ [23 x i8] }> <{ [23 x i8] c"thumbv8m.main-none-eabi" }>, align 32
@alloc_152333c526ddcc60c41ead69afee5cc7 = private unnamed_addr constant <{ [25 x i8] }> <{ [25 x i8] c"thumbv8m.main-none-eabihf" }>, align 32
@alloc_f379ece089cbec1d1189be6502076eeb = private unnamed_addr constant <{ [21 x i8] }> <{ [21 x i8] c"x86_64-pc-windows-gnu" }>, align 32
@alloc_46c813b31fe9b9d50a6b6d644c3f6ffb = private unnamed_addr constant <{ [22 x i8] }> <{ [22 x i8] c"x86_64-uwp-windows-gnu" }>, align 32
@alloc_a845069cdd163da99dff04baceec149c = private unnamed_addr constant <{ [21 x i8] }> <{ [21 x i8] c"x86_64-rumprun-netbsd" }>, align 32
@alloc_b44191afa0326ea12ed400a8d95c0143 = private unnamed_addr constant <{ [24 x i8] }> <{ [24 x i8] c"x86_64-unknown-linux-gnu" }>, align 32
@alloc_0e76b9c8f15f94ffabba228d97b80ebf = private unnamed_addr constant <{ [25 x i8] }> <{ [25 x i8] c"x86_64-unknown-linux-musl" }>, align 32
@alloc_70248724ced424286995e54b8c3f3f07 = private unnamed_addr constant <{ [21 x i8] }> <{ [21 x i8] c"x86_64-unknown-netbsd" }>, align 32
@alloc_eaea1581c91e81ef31e7bda94719e0d5 = private unnamed_addr constant <{ [14 x i8] }> <{ [14 x i8] c"x86_64--netbsd" }>, align 1
@alloc_ae16caaaff1dbc26be4812e24118bb00 = private unnamed_addr constant <{ [4 x i8] }> <{ [4 x i8] c"musl" }>, align 1
@alloc_1275875c8899a0dacf5c6df76dc5018d = private unnamed_addr constant <{ [16 x i8] }> <{ [16 x i8] c"x86_64-linux-gnu" }>, align 1
@alloc_39a426fa969ddc835c64951861ad9014 = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_1275875c8899a0dacf5c6df76dc5018d, [8 x i8] c"\10\00\00\00\00\00\00\00" }>, align 8
@alloc_6143df4b8163865cf4dff987496ca771 = private unnamed_addr constant <{ [18 x i8] }> <{ [18 x i8] c"x86_64-w64-mingw32" }>, align 1
@alloc_c6d1afbdc47069e51993a76d2b05f8f2 = private unnamed_addr constant <{ [13 x i8] }> <{ [13 x i8] c"arm-none-eabi" }>, align 1
@alloc_fd55e8af72952581d2f5c6d522ca0685 = private unnamed_addr constant <{ [15 x i8] }> <{ [15 x i8] c"sparc64--netbsd" }>, align 1
@alloc_08c4cfae8566ec088bac187328bf261e = private unnamed_addr constant <{ [17 x i8] }> <{ [17 x i8] c"sparc64-linux-gnu" }>, align 1
@alloc_668938ce1b3444c6e9105888aa8f4983 = private unnamed_addr constant <{ [15 x i8] }> <{ [15 x i8] c"sparc-linux-gnu" }>, align 1
@alloc_8d8f696135270c5d393271665d78aba0 = private unnamed_addr constant <{ [15 x i8] }> <{ [15 x i8] c"s390x-linux-gnu" }>, align 1
@alloc_2d7e5eac6020f41d5f1fbf60bf449e9b = private unnamed_addr constant <{ [18 x i8] }> <{ [18 x i8] c"riscv32-linux-musl" }>, align 1
@alloc_2721f0c9e33d6f1b3ccd80a15abd0b67 = private unnamed_addr constant <{ [18 x i8] }> <{ [18 x i8] c"riscv64-linux-musl" }>, align 1
@alloc_7f4aa3db224697789b605fea97a313be = private unnamed_addr constant <{ [17 x i8] }> <{ [17 x i8] c"riscv32-linux-gnu" }>, align 1
@alloc_d1c2770dfd55c5d1cf082a0931982860 = private unnamed_addr constant <{ [17 x i8] }> <{ [17 x i8] c"riscv64-linux-gnu" }>, align 1
@alloc_80466b0e6145fa2db9fc411f5111561e = private unnamed_addr constant <{ [19 x i8] }> <{ [19 x i8] c"riscv64-unknown-elf" }>, align 1
@alloc_73e63b538056fc6307ac358833f60a8f = private unnamed_addr constant <{ [19 x i8] }> <{ [19 x i8] c"riscv32-unknown-elf" }>, align 1
@alloc_b40568d6eb52eeffbba187b55cbe53e8 = private unnamed_addr constant <{ [16 x i8] }> <{ [16 x i8] c"riscv-none-embed" }>, align 1
@alloc_dc3e1bfe830b3404d1f3bb1f8e189f8f = private unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_80466b0e6145fa2db9fc411f5111561e, [8 x i8] c"\13\00\00\00\00\00\00\00", ptr @alloc_73e63b538056fc6307ac358833f60a8f, [8 x i8] c"\13\00\00\00\00\00\00\00", ptr @alloc_b40568d6eb52eeffbba187b55cbe53e8, [8 x i8] c"\10\00\00\00\00\00\00\00" }>, align 8
@alloc_2dbe9a48e63ba0238c495d436eddb4d1 = private unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_73e63b538056fc6307ac358833f60a8f, [8 x i8] c"\13\00\00\00\00\00\00\00", ptr @alloc_80466b0e6145fa2db9fc411f5111561e, [8 x i8] c"\13\00\00\00\00\00\00\00", ptr @alloc_b40568d6eb52eeffbba187b55cbe53e8, [8 x i8] c"\10\00\00\00\00\00\00\00" }>, align 8
@alloc_a058f40a452d67a2f876fd491f0af758 = private unnamed_addr constant <{ [21 x i8] }> <{ [21 x i8] c"powerpc64le-linux-gnu" }>, align 1
@alloc_567e79039577fefdeac26c9a4dc35036 = private unnamed_addr constant <{ [17 x i8] }> <{ [17 x i8] c"powerpc-linux-gnu" }>, align 1
@alloc_229d9b7c69fab010db99d6c8d2c7f89f = private unnamed_addr constant <{ [15 x i8] }> <{ [15 x i8] c"powerpc--netbsd" }>, align 1
@alloc_55974d3195a45a4fa0ebfd3de36e1803 = private unnamed_addr constant <{ [20 x i8] }> <{ [20 x i8] c"powerpc-linux-gnuspe" }>, align 1
@alloc_f7884fbf3bc040d7de46fa2be1b22608 = private unnamed_addr constant <{ [28 x i8] }> <{ [28 x i8] c"mipsisa64r6el-linux-gnuabi64" }>, align 1
@alloc_8d950710bc23d48ff72b26fba22f833d = private unnamed_addr constant <{ [26 x i8] }> <{ [26 x i8] c"mipsisa64r6-linux-gnuabi64" }>, align 1
@alloc_ec3c2699728b03e6e2f27825ee854a47 = private unnamed_addr constant <{ [23 x i8] }> <{ [23 x i8] c"mipsisa32r6el-linux-gnu" }>, align 1
@alloc_bc652ce56affa55d4b56e3cc65524f17 = private unnamed_addr constant <{ [21 x i8] }> <{ [21 x i8] c"mipsisa32r6-linux-gnu" }>, align 1
@alloc_4bb63a13c3c2adde03c018bf7e5ec0e1 = private unnamed_addr constant <{ [23 x i8] }> <{ [23 x i8] c"mips64el-linux-gnuabi64" }>, align 1
@alloc_242e338753093808e9f7df32b51cd075 = private unnamed_addr constant <{ [21 x i8] }> <{ [21 x i8] c"mips64-linux-gnuabi64" }>, align 1
@alloc_d27ed605878b1f880765cf4c8f40b63b = private unnamed_addr constant <{ [17 x i8] }> <{ [17 x i8] c"mipsel-linux-musl" }>, align 1
@alloc_5692a97b4845b1913eee04afd147bfc8 = private unnamed_addr constant <{ [16 x i8] }> <{ [16 x i8] c"mipsel-linux-gnu" }>, align 1
@alloc_f23ccc88efce976a67fcb684948548c8 = private unnamed_addr constant <{ [15 x i8] }> <{ [15 x i8] c"mips-linux-musl" }>, align 1
@alloc_9f3a877d44926e118c6a9ac67d53f2e9 = private unnamed_addr constant <{ [14 x i8] }> <{ [14 x i8] c"mips-linux-gnu" }>, align 1
@alloc_1cbe56cf51e79e7df5d298773d598365 = private unnamed_addr constant <{ [15 x i8] }> <{ [15 x i8] c"i486--netbsdelf" }>, align 1
@alloc_30ef61ba409aa4f6778a22f1dc46fa81 = private unnamed_addr constant <{ [14 x i8] }> <{ [14 x i8] c"i686-linux-gnu" }>, align 1
@alloc_bb63600f11cbb736b3f92b8b4e91a2b7 = private unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_30ef61ba409aa4f6778a22f1dc46fa81, [8 x i8] c"\0E\00\00\00\00\00\00\00", ptr @alloc_1275875c8899a0dacf5c6df76dc5018d, [8 x i8] c"\10\00\00\00\00\00\00\00" }>, align 8
@alloc_1a811e54c18397f59f42703774e4a838 = private unnamed_addr constant <{ [16 x i8] }> <{ [16 x i8] c"i686-w64-mingw32" }>, align 1
@alloc_de772e2c7cb44c0c16b312ff4b074939 = private unnamed_addr constant <{ [18 x i8] }> <{ [18 x i8] c"hexagon-linux-musl" }>, align 1
@alloc_047add84e5cf43930da993f09c723b80 = private unnamed_addr constant <{ [23 x i8] }> <{ [23 x i8] c"armv7--netbsdelf-eabihf" }>, align 1
@alloc_ba232caf9a867af0529d7714f5bf9ba1 = private unnamed_addr constant <{ [20 x i8] }> <{ [20 x i8] c"arm-linux-musleabihf" }>, align 1
@alloc_7d62458f61102badacf98ef24f00b2f5 = private unnamed_addr constant <{ [19 x i8] }> <{ [19 x i8] c"arm-linux-gnueabihf" }>, align 1
@alloc_357ca5d43d555937b99b80bfd55e8b6b = private unnamed_addr constant <{ [17 x i8] }> <{ [17 x i8] c"arm-linux-gnueabi" }>, align 1
@alloc_9fd83bbf833c46e0e2e68360c7bc4aa9 = private unnamed_addr constant <{ [23 x i8] }> <{ [23 x i8] c"armv6--netbsdelf-eabihf" }>, align 1
@alloc_6ef3e15c725cb46e4ebabb1e228c0f56 = private unnamed_addr constant <{ [19 x i8] }> <{ [19 x i8] c"arm--netbsdelf-eabi" }>, align 1
@alloc_8f1d2719c1c9666c6b9b6441b3598ab2 = private unnamed_addr constant <{ [18 x i8] }> <{ [18 x i8] c"arm-linux-musleabi" }>, align 1
@alloc_782541b233a60c91baab196b3f1047e8 = private unnamed_addr constant <{ [15 x i8] }> <{ [15 x i8] c"aarch64--netbsd" }>, align 1
@alloc_095b68cf9daf8278d8bdcdc1cc85e641 = private unnamed_addr constant <{ [18 x i8] }> <{ [18 x i8] c"aarch64-linux-musl" }>, align 1
@alloc_332e48de281e047a5afff3b790af6e4f = private unnamed_addr constant <{ [17 x i8] }> <{ [17 x i8] c"aarch64-linux-gnu" }>, align 1
@alloc_e541cbc28db9bd03525c2668ca57e552 = private unnamed_addr constant <{ [4 x i8] }> <{ [4 x i8] c"-gcc" }>, align 1
@alloc_224d3348f10bbc129fbbcdd3e5ed955b = private unnamed_addr constant <{ [4 x i8] }> <{ [4 x i8] c"-g++" }>, align 1
@alloc_0961b107d08cfdc5d889c0427a765b76 = private unnamed_addr constant <{ [4 x i8] }> <{ [4 x i8] c"PATH" }>, align 1
@alloc_d3d18af424f49a0f433555e6e2a9cb84 = private unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_513570631223a12912d85da2bec3b15a, [8 x i8] zeroinitializer, ptr @alloc_513570631223a12912d85da2bec3b15a, [8 x i8] zeroinitializer, ptr @alloc_513570631223a12912d85da2bec3b15a, [8 x i8] zeroinitializer }>, align 8
@alloc_541f329b4853e11dab64340cc88ff583 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00W\0A\00\00\18\00\00\00" }>, align 8
@alloc_cfa4d1a5e67d2bc6044e96bc0f724d66 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00^\0A\00\00\18\00\00\00" }>, align 8
@alloc_5264fb4c9ec80d4371c877450b1d79e3 = private unnamed_addr constant <{ [9 x i8] }> <{ [9 x i8] c"OPT_LEVEL" }>, align 1
@alloc_a8ad682f5272f090206f179c6ac95048 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00e\0A\00\00\18\00\00\00" }>, align 8
@alloc_7ef91ea9956d1aada07140680929d02f = private unnamed_addr constant <{ [5 x i8] }> <{ [5 x i8] c"DEBUG" }>, align 1
@alloc_6f4357e3a3c9006d5d6d935934a9de54 = private unnamed_addr constant <{ [5 x i8] }> <{ [5 x i8] c"false" }>, align 1
@alloc_9f540273f3b79d2c726146bbd3f5074c = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_6f4357e3a3c9006d5d6d935934a9de54, [8 x i8] c"\05\00\00\00\00\00\00\00" }>, align 8
@alloc_ebcdb5f66b6f511cde89ece546cbdd6d = private unnamed_addr constant <{ [7 x i8] }> <{ [7 x i8] c"OUT_DIR" }>, align 1
@alloc_f767b1976a2198bdb49f09ba192cc68d = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00w\0A\00\00\18\00\00\00" }>, align 8
@alloc_5284dd93160b28dde4a0d9dbdf1fa1b9 = private unnamed_addr constant <{ [41 x i8] }> <{ [41 x i8] c"Environment variable OUT_DIR not defined." }>, align 1
@alloc_d07411a9ad8ae9c504c0382cf06db0d8 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\81\0A\00\00/\00\00\00" }>, align 8
@alloc_998113dda678cc10281d5123c32c9b27 = private unnamed_addr constant <{ [3 x i8] }> <{ [3 x i8] c" = " }>, align 1
@alloc_dca4cffba112ab6cbbd50c0d7f3636a1 = private unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_513570631223a12912d85da2bec3b15a, [8 x i8] zeroinitializer, ptr @alloc_998113dda678cc10281d5123c32c9b27, [8 x i8] c"\03\00\00\00\00\00\00\00" }>, align 8
@alloc_ae5c0b9c4fd530770d72ae7acd87e438 = private unnamed_addr constant <{ [21 x i8] }> <{ [21 x i8] c"Environment variable " }>, align 1
@alloc_a197cc8931fe7deabaadaa007ec9bc3e = private unnamed_addr constant <{ [13 x i8] }> <{ [13 x i8] c" not defined." }>, align 1
@alloc_03962cdbb723f0e6b5cb38411a2001a2 = private unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_ae5c0b9c4fd530770d72ae7acd87e438, [8 x i8] c"\15\00\00\00\00\00\00\00", ptr @alloc_a197cc8931fe7deabaadaa007ec9bc3e, [8 x i8] c"\0D\00\00\00\00\00\00\00" }>, align 8
@alloc_4ed11f17954caf7854f80f02ae34907e = private unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_513570631223a12912d85da2bec3b15a, [8 x i8] zeroinitializer, ptr @alloc_49a1e817e911805af64bbc7efb390101, [8 x i8] c"\01\00\00\00\00\00\00\00" }>, align 8
@alloc_ce3cbb96d44b115f430409b5178e91c4 = private unnamed_addr constant <{ [12 x i8] }> <{ [12 x i8] c"apple-darwin" }>, align 1
@alloc_20e0b00b7ce3482c44ba064d3acfc6e6 = private unnamed_addr constant <{ [7 x i8] }> <{ [7 x i8] c"SDKROOT" }>, align 1
@alloc_507180629bfff09aeca207d179a4d55d = private unnamed_addr constant <{ [6 x i8] }> <{ [6 x i8] c"MacOSX" }>, align 1
@alloc_d6048972bb92610042f77f5c0fc15fd5 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\A8\0A\00\00%\00\00\00" }>, align 8
@alloc_165803a22fab94ad86ea1098a680970c = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\9D\0A\00\00\14\00\00\00" }>, align 8
@alloc_85050e9db5fd28d27507d88bb40037bc = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\9C\0A\00\00\16\00\00\00" }>, align 8
@alloc_fecf4b53237557de21ef8c8c97ce43d0 = private unnamed_addr constant <{ [32 x i8] }> <{ [32 x i8] c"apple_sdk_root_cache lock failed" }>, align 1
@alloc_01dab16c196c365388337313cdfb8803 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\B8\0A\00\00\0E\00\00\00" }>, align 8
@alloc_6c288530ec54aa5021dafafc91193486 = private unnamed_addr constant <{ [5 x i8] }> <{ [5 x i8] c"xcrun" }>, align 1
@alloc_810968004bd33f6272605b5892824887 = private unnamed_addr constant <{ [15 x i8] }> <{ [15 x i8] c"--show-sdk-path" }>, align 1
@alloc_8f1f8a4f65da222281f0253e4a5b23fe = private unnamed_addr constant <{ [5 x i8] }> <{ [5 x i8] c"--sdk" }>, align 1
@alloc_eabd75d3352bc81c1035d0c97ce9700e = private unnamed_addr constant <{ [33 x i8] }> <{ [33 x i8] c"Unable to determine iOS SDK path." }>, align 1
@alloc_9cf37aaddc4250d16b701b4723804a97 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\BD\0A\00\00\18\00\00\00" }>, align 8
@alloc_d7249e82826c4fa917bc3817b512c592 = private unnamed_addr constant <{ [8 x i8] }> <{ [8 x i8] c"clang-cl" }>, align 1
@alloc_4dfa1395bcfe14f736285a3becaa8bc5 = private unnamed_addr constant <{ [2 x i8] }> <{ [2 x i8] c"cl" }>, align 2
@alloc_ae4342c7b34584f3dcbe6f05d69895df = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_504d75cff5c3576097db43f0a1018a84, [8 x i8] c"\06\00\00\00\00\00\00\00" }>, align 8
@alloc_9955c953714d78fe8b4f1f69e9555ab6 = private unnamed_addr constant <{ [10 x i8] }> <{ [10 x i8] c"-Xcompiler" }>, align 1
@alloc_d836cf450d0efeeeec8225b95514129c = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00#\0B\00\00\22\00\00\00" }>, align 8
@alloc_98fb01e586ad980c5471b8ec107fefb9 = private unnamed_addr constant <{ [4 x i8] }> <{ [4 x i8] c"-\00\00\00" }>, align 4
@alloc_4338054fcf43194a49497db6e6cfd51b = private unnamed_addr constant <{ [4 x i8] }> <{ [4 x i8] c"/\00\00\00" }>, align 4
@alloc_9ee689fb6ee470c1a975428e108c725a = private unnamed_addr constant <{ [4 x i8] }> <{ [4 x i8] c"O\00\00\00" }>, align 4
@alloc_7b3b824551fc07e2c1cbf9cac87099f3 = private unnamed_addr constant <{ [29 x i8] }> <{ [29 x i8] c"Info: Ignoring duplicate arg " }>, align 1
@alloc_b318b9337731169e8fc1f16610686823 = private unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_7b3b824551fc07e2c1cbf9cac87099f3, [8 x i8] c"\1D\00\00\00\00\00\00\00", ptr @alloc_49a1e817e911805af64bbc7efb390101, [8 x i8] c"\01\00\00\00\00\00\00\00" }>, align 8
@alloc_0242e8ee118de705af76c627590b82cc = private unnamed_addr constant <{ [1 x i8] }> <{ [1 x i8] c" " }>, align 1
@alloc_2047fd1b8f347bfecab55929547fd5ca = private unnamed_addr constant <{ [1 x i8] }> <{ [1 x i8] c"\02" }>, align 1
@alloc_c613fd2550fbabbdd72763f4a9b6f1ea = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\BC\0B\00\00\12\00\00\00" }>, align 8
@alloc_51ebca4b1881b40c2c795b89c1f261b8 = private unnamed_addr constant <{ [8 x i8] }> <{ [8 x i8] c"Command " }>, align 1
@alloc_ef4e7cba1314270bd3a8738e61337da5 = private unnamed_addr constant <{ [11 x i8] }> <{ [11 x i8] c" with args " }>, align 1
@alloc_bfb9fa06f20fff0d766a9f0cddcce40a = private unnamed_addr constant <{ [43 x i8] }> <{ [43 x i8] c" did not execute successfully (status code " }>, align 1
@alloc_42eec85dcfccbf4641d98f5c2037c04a = private unnamed_addr constant <{ [2 x i8] }> <{ [2 x i8] c")." }>, align 1
@alloc_4a91a1eb11fe6ad87815c0366c494fae = private unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_51ebca4b1881b40c2c795b89c1f261b8, [8 x i8] c"\08\00\00\00\00\00\00\00", ptr @alloc_ef4e7cba1314270bd3a8738e61337da5, [8 x i8] c"\0B\00\00\00\00\00\00\00", ptr @alloc_bfb9fa06f20fff0d766a9f0cddcce40a, [8 x i8] c"+\00\00\00\00\00\00\00", ptr @alloc_42eec85dcfccbf4641d98f5c2037c04a, [8 x i8] c"\02\00\00\00\00\00\00\00" }>, align 8
@alloc_6741cac3d5046db40acac565d85641ba = private unnamed_addr constant <{ [49 x i8] }> <{ [49 x i8] c"Failed to wait on spawned child process, command " }>, align 1
@alloc_e4dac892c9048caa5a265b60cdc04b06 = private unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_6741cac3d5046db40acac565d85641ba, [8 x i8] c"1\00\00\00\00\00\00\00", ptr @alloc_ef4e7cba1314270bd3a8738e61337da5, [8 x i8] c"\0B\00\00\00\00\00\00\00", ptr @alloc_0f52f98e9fa44caf6668aeb0b1c94ca5, [8 x i8] c"\01\00\00\00\00\00\00\00" }>, align 8
@alloc_ed49f2e743ff57a5ced88dc7935213ff = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\AF\0B\00\00\1E\00\00\00" }>, align 8
@alloc_0302acc07bfd69adc561773be7af3d6d = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\D3\0B\00\00\0A\00\00\00" }>, align 8
@alloc_50762e029b0b11f8344dd5b36956ca46 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\D5\0B\00\00\0A\00\00\00" }>, align 8
@alloc_7a6c76e64230337cac76dffad1f999db = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\E2\0B\00\00\12\00\00\00" }>, align 8
@alloc_8af23c6bba69247212b0a04130a40802 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\CE\0B\00\00\1E\00\00\00" }>, align 8
@alloc_039036d3a998abb1379c9f5d92655b4b = private unnamed_addr constant <{ [9 x i8] }> <{ [9 x i8] c"running: " }>, align 1
@alloc_84cc20a71648ee9778b0b9a356787955 = private unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_039036d3a998abb1379c9f5d92655b4b, [8 x i8] c"\09\00\00\00\00\00\00\00", ptr @alloc_49a1e817e911805af64bbc7efb390101, [8 x i8] c"\01\00\00\00\00\00\00\00" }>, align 8
@alloc_584f0d6898ac647cd86467814677e7e6 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\FB\0B\00\00=\00\00\00" }>, align 8
@alloc_914b2c69d7eca30497b9feaf15ac92f1 = private unnamed_addr constant <{ [1 x i8] }> zeroinitializer, align 1
@alloc_f21c4ccf0b1c86fbe4a4a83cc12e9f92 = private unnamed_addr constant <{ [18 x i8] }> <{ [18 x i8] c" failed to start: " }>, align 1
@alloc_68c970046f6aad534728528fef925656 = private unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_51ebca4b1881b40c2c795b89c1f261b8, [8 x i8] c"\08\00\00\00\00\00\00\00", ptr @alloc_ef4e7cba1314270bd3a8738e61337da5, [8 x i8] c"\0B\00\00\00\00\00\00\00", ptr @alloc_f21c4ccf0b1c86fbe4a4a83cc12e9f92, [8 x i8] c"\12\00\00\00\00\00\00\00" }>, align 8
@alloc_981ba2162e72aa6bb0c64c3eb25ed83a = private unnamed_addr constant <{ [79 x i8] }> <{ [79 x i8] c" (see https://github.com/alexcrichton/cc-rs#compile-time-requirements for help)" }>, align 1
@alloc_08d3ec20eaeca63978a29f7567a5f6bc = private unnamed_addr constant <{ [25 x i8] }> <{ [25 x i8] c"Failed to find tool. Is `" }>, align 1
@alloc_6850b9223f8501694b0467385810c52e = private unnamed_addr constant <{ [12 x i8] }> <{ [12 x i8] c"` installed?" }>, align 1
@alloc_e598b7966eedbedc8e8f5759c4f5f8a2 = private unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_08d3ec20eaeca63978a29f7567a5f6bc, [8 x i8] c"\19\00\00\00\00\00\00\00", ptr @alloc_6850b9223f8501694b0467385810c52e, [8 x i8] c"\0C\00\00\00\00\00\00\00" }>, align 8
@alloc_193550056734342c897839a74973c7c2 = private unnamed_addr constant <{ [14 x i8] }> <{ [14 x i8] c"cargo:warning=" }>, align 1
@alloc_43f33d71bb9e6f3b4434c7051c85c749 = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_193550056734342c897839a74973c7c2, [8 x i8] c"\0E\00\00\00\00\00\00\00" }>, align 8
@alloc_48dace8abf5e7257cf59c0718ebf95e8 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_d9426861bfcb602e48a03f4fb590938d, [16 x i8] c"N\00\00\00\00\00\00\00\FF\0B\00\008\00\00\00" }>, align 8
@alloc_c9ee96391497c38d8031dd5302a0dd52 = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_49a1e817e911805af64bbc7efb390101, [8 x i8] c"\01\00\00\00\00\00\00\00" }>, align 8
@alloc_2aa724f73e1acfded451a4453a1417d6 = private unnamed_addr constant <{ [18 x i8] }> <{ [18 x i8] c"\0A\0Aerror occurred: " }>, align 1
@alloc_23393458039493a7dd2c95635ee3fc20 = private unnamed_addr constant <{ [3 x i8] }> <{ [3 x i8] c"\0A\0A\0A" }>, align 1
@alloc_c81ebff58ecd099d9107ec7e6a897b45 = private unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_2aa724f73e1acfded451a4453a1417d6, [8 x i8] c"\12\00\00\00\00\00\00\00", ptr @alloc_23393458039493a7dd2c95635ee3fc20, [8 x i8] c"\03\00\00\00\00\00\00\00" }>, align 8
@alloc_d5bab3bb72d5f406634e30e6bde62a03 = private unnamed_addr constant <{ [3 x i8] }> <{ [3 x i8] c"-Fo" }>, align 1
@alloc_b96eb91ca3de6c23445d318460da50c0 = private unnamed_addr constant <{ [29 x i8] }> <{ [29 x i8] c"aarch64-linux-android21-clang" }>, align 1
@alloc_180e529e82c19ea15e9031e8fa04a62b = private unnamed_addr constant <{ [32 x i8] }> <{ [32 x i8] c"armv7a-linux-androideabi16-clang" }>, align 1
@alloc_5d3b9c7ca42ce52af07627fc9d98e976 = private unnamed_addr constant <{ [26 x i8] }> <{ [26 x i8] c"i686-linux-android16-clang" }>, align 1
@alloc_84f6aeb88afff037d35a1f4ddcd78e6d = private unnamed_addr constant <{ [28 x i8] }> <{ [28 x i8] c"x86_64-linux-android21-clang" }>, align 1
@_ZN2cc32NEW_STANDALONE_ANDROID_COMPILERS17hbd68d314f42667f7E = internal constant <{ ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_b96eb91ca3de6c23445d318460da50c0, [8 x i8] c"\1D\00\00\00\00\00\00\00", ptr @alloc_180e529e82c19ea15e9031e8fa04a62b, [8 x i8] c" \00\00\00\00\00\00\00", ptr @alloc_5d3b9c7ca42ce52af07627fc9d98e976, [8 x i8] c"\1A\00\00\00\00\00\00\00", ptr @alloc_84f6aeb88afff037d35a1f4ddcd78e6d, [8 x i8] c"\1C\00\00\00\00\00\00\00" }>, align 8
@alloc_8a5e5e5d525b46f6bc6aa797f940da5c = private unnamed_addr constant <{ [21 x i8] }> <{ [21 x i8] c"aarch64-linux-android" }>, align 32
@alloc_83a45f1c71418658bb231df3b7eacacf = private unnamed_addr constant <{ [23 x i8] }> <{ [23 x i8] c"armv7-linux-androideabi" }>, align 32
@alloc_187cabc1683b2d6cc6c77ecec1532780 = private unnamed_addr constant <{ [20 x i8] }> <{ [20 x i8] c"x86_64-linux-android" }>, align 32
@alloc_b855356c88d3ad888f8892294cbd4db2 = private unnamed_addr constant <{ [9 x i8] }> <{ [9 x i8] c"armv7neon" }>, align 1
@alloc_62d6f9502e348989dee41e5cf740b107 = private unnamed_addr constant <{ [11 x i8] }> <{ [11 x i8] c"thumbv7neon" }>, align 1
@alloc_f28fff501826923a2043aa867be53fd2 = private unnamed_addr constant <{ [4 x i8] }> <{ [4 x i8] c".cmd" }>, align 1
@alloc_54d980e4e00f88f8e80e418965c5d2ac = private unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_513570631223a12912d85da2bec3b15a, [8 x i8] zeroinitializer, ptr @alloc_3bb2650aa074fcfb8c10a9c40791bfbc, [8 x i8] c"\01\00\00\00\00\00\00\00", ptr @alloc_f28fff501826923a2043aa867be53fd2, [8 x i8] c"\04\00\00\00\00\00\00\00" }>, align 8
@alloc_a9b5a5f2fd1d7df4b3771756af04a8d5 = private unnamed_addr constant <{ [7 x i8] }> <{ [7 x i8] c"powerpc" }>, align 1
@alloc_22255f20b0f498edd49040994d401bac = private unnamed_addr constant <{ [5 x i8] }> <{ [5 x i8] c"ppc64" }>, align 1
@alloc_693e8e02cae03a85ba1d1e06b3bde31c = private unnamed_addr constant <{ [3 x i8] }> <{ [3 x i8] c"ppc" }>, align 1
@alloc_5ea5cd52d9236ed35d280b1e390ff0c8 = private unnamed_addr constant <{ [4 x i8] }> <{ [4 x i8] c"Vs12" }>, align 1
@alloc_c1a205489409ce85685a51b093be7a4b = private unnamed_addr constant <{ [4 x i8] }> <{ [4 x i8] c"Vs14" }>, align 1
@alloc_9233043daaa247bbd6d902264b80d635 = private unnamed_addr constant <{ [4 x i8] }> <{ [4 x i8] c"Vs15" }>, align 1
@alloc_c0cca1a8cc983b21d042972c2a31d29c = private unnamed_addr constant <{ [4 x i8] }> <{ [4 x i8] c"Vs16" }>, align 1
@alloc_351dd70eac1329b0403588c8da9fe2e0 = private unnamed_addr constant <{ [4 x i8] }> <{ [4 x i8] c"Vs17" }>, align 1
@alloc_1934e5f90243739d1003f96b8e91baf1 = private unnamed_addr constant <{ [57 x i8] }> <{ [57 x i8] c"__Nonexhaustive_do_not_match_this_or_your_code_will_break" }>, align 1
@alloc_89289546611e2767d1d74674c2d5b1de = private unnamed_addr constant <{ [19 x i8] }> <{ [19 x i8] c"include_directories" }>, align 1
@alloc_7695f83ea205388a787d26599f9f31ea = private unnamed_addr constant <{ [11 x i8] }> <{ [11 x i8] c"definitions" }>, align 1
@alloc_f56342e8a35655dae43bebb17c87d702 = private unnamed_addr constant <{ [7 x i8] }> <{ [7 x i8] c"objects" }>, align 1
@alloc_33b38ed17f811d2d9c0ae72269382e55 = private unnamed_addr constant <{ [5 x i8] }> <{ [5 x i8] c"flags" }>, align 1
@alloc_f510a5a5431164b8bdab60d7a0e6386a = private unnamed_addr constant <{ [15 x i8] }> <{ [15 x i8] c"flags_supported" }>, align 1
@alloc_885ebfda6df24c71f3771ca24a5b4954 = private unnamed_addr constant <{ [25 x i8] }> <{ [25 x i8] c"known_flag_support_status" }>, align 1
@alloc_c1d3c59643b422428b76964f765be5d1 = private unnamed_addr constant <{ [8 x i8] }> <{ [8 x i8] c"ar_flags" }>, align 1
@alloc_50966a67892d8243443f615fabb52fee = private unnamed_addr constant <{ [16 x i8] }> <{ [16 x i8] c"no_default_flags" }>, align 1
@alloc_5e03e9f43ca89a728c56f09502cd295a = private unnamed_addr constant <{ [5 x i8] }> <{ [5 x i8] c"files" }>, align 1
@alloc_dd2fd8d394a6aa86ce189febdeca1aa4 = private unnamed_addr constant <{ [3 x i8] }> <{ [3 x i8] c"cpp" }>, align 1
@alloc_829743b9f4fa0f685691e7a11ca7b1c8 = private unnamed_addr constant <{ [15 x i8] }> <{ [15 x i8] c"cpp_link_stdlib" }>, align 1
@alloc_3ee42c40a8b775a4422dc317ab83c56c = private unnamed_addr constant <{ [14 x i8] }> <{ [14 x i8] c"cpp_set_stdlib" }>, align 1
@alloc_65974c40ec833c89a1aa862f51a233eb = private unnamed_addr constant <{ [4 x i8] }> <{ [4 x i8] c"cuda" }>, align 1
@alloc_5de5b778237022f7dfbd4b14eca9b832 = private unnamed_addr constant <{ [6 x i8] }> <{ [6 x i8] c"target" }>, align 1
@alloc_3a71082475efcf8009ba5888fafa5ac6 = private unnamed_addr constant <{ [4 x i8] }> <{ [4 x i8] c"host" }>, align 1
@alloc_25347951c4d46c600775cc795be0a067 = private unnamed_addr constant <{ [7 x i8] }> <{ [7 x i8] c"out_dir" }>, align 1
@alloc_00d6ee23a9dab2a6e07b774dcd336385 = private unnamed_addr constant <{ [9 x i8] }> <{ [9 x i8] c"opt_level" }>, align 1
@alloc_49980782a71042ae11e58a340900d8a3 = private unnamed_addr constant <{ [5 x i8] }> <{ [5 x i8] c"debug" }>, align 1
@alloc_860961a7f559f3a0803ad20fd47adf0d = private unnamed_addr constant <{ [19 x i8] }> <{ [19 x i8] c"force_frame_pointer" }>, align 1
@alloc_f611bd8c179fbb7c2a65a08db1fa1a1c = private unnamed_addr constant <{ [3 x i8] }> <{ [3 x i8] c"env" }>, align 1
@alloc_9c8bfb7b136d5640c57d38cd749370d2 = private unnamed_addr constant <{ [8 x i8] }> <{ [8 x i8] c"compiler" }>, align 1
@alloc_c447c228762b295243e325333239cd5d = private unnamed_addr constant <{ [8 x i8] }> <{ [8 x i8] c"archiver" }>, align 1
@alloc_1d47857efa6fb59e073ab76b38c20ed7 = private unnamed_addr constant <{ [14 x i8] }> <{ [14 x i8] c"cargo_metadata" }>, align 1
@alloc_0cc2eb409f4d07576c1734fa4b943714 = private unnamed_addr constant <{ [3 x i8] }> <{ [3 x i8] c"pic" }>, align 1
@alloc_7fc5ca185cd37720f4cda208f4527059 = private unnamed_addr constant <{ [7 x i8] }> <{ [7 x i8] c"use_plt" }>, align 1
@alloc_e938229d5578090b88ea74a8a5b9553d = private unnamed_addr constant <{ [10 x i8] }> <{ [10 x i8] c"static_crt" }>, align 1
@alloc_a849eebcc347979b327d1f8daa837de9 = private unnamed_addr constant <{ [11 x i8] }> <{ [11 x i8] c"shared_flag" }>, align 1
@alloc_60473b41b8766b604e4118735c364325 = private unnamed_addr constant <{ [11 x i8] }> <{ [11 x i8] c"static_flag" }>, align 1
@alloc_80e1d72f4e9e9f54f5ca7300f33e0e4f = private unnamed_addr constant <{ [20 x i8] }> <{ [20 x i8] c"warnings_into_errors" }>, align 1
@alloc_eb67ca2056818e10f22720331951d148 = private unnamed_addr constant <{ [8 x i8] }> <{ [8 x i8] c"warnings" }>, align 1
@alloc_d367287f7fe7301a6e8a7e32559e383d = private unnamed_addr constant <{ [14 x i8] }> <{ [14 x i8] c"extra_warnings" }>, align 1
@alloc_8be4cdc0efe79436108488a62271d496 = private unnamed_addr constant <{ [9 x i8] }> <{ [9 x i8] c"env_cache" }>, align 1
@alloc_cbfce6dfb0498d8e88949e3c7e904dea = private unnamed_addr constant <{ [20 x i8] }> <{ [20 x i8] c"apple_sdk_root_cache" }>, align 1
@alloc_8b1c02bd619285478e36162af101968c = private unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_89289546611e2767d1d74674c2d5b1de, [8 x i8] c"\13\00\00\00\00\00\00\00", ptr @alloc_7695f83ea205388a787d26599f9f31ea, [8 x i8] c"\0B\00\00\00\00\00\00\00", ptr @alloc_f56342e8a35655dae43bebb17c87d702, [8 x i8] c"\07\00\00\00\00\00\00\00", ptr @alloc_33b38ed17f811d2d9c0ae72269382e55, [8 x i8] c"\05\00\00\00\00\00\00\00", ptr @alloc_f510a5a5431164b8bdab60d7a0e6386a, [8 x i8] c"\0F\00\00\00\00\00\00\00", ptr @alloc_885ebfda6df24c71f3771ca24a5b4954, [8 x i8] c"\19\00\00\00\00\00\00\00", ptr @alloc_c1d3c59643b422428b76964f765be5d1, [8 x i8] c"\08\00\00\00\00\00\00\00", ptr @alloc_50966a67892d8243443f615fabb52fee, [8 x i8] c"\10\00\00\00\00\00\00\00", ptr @alloc_5e03e9f43ca89a728c56f09502cd295a, [8 x i8] c"\05\00\00\00\00\00\00\00", ptr @alloc_dd2fd8d394a6aa86ce189febdeca1aa4, [8 x i8] c"\03\00\00\00\00\00\00\00", ptr @alloc_829743b9f4fa0f685691e7a11ca7b1c8, [8 x i8] c"\0F\00\00\00\00\00\00\00", ptr @alloc_3ee42c40a8b775a4422dc317ab83c56c, [8 x i8] c"\0E\00\00\00\00\00\00\00", ptr @alloc_65974c40ec833c89a1aa862f51a233eb, [8 x i8] c"\04\00\00\00\00\00\00\00", ptr @alloc_e88d5656454d78bf760d158acbb8cff2, [8 x i8] c"\06\00\00\00\00\00\00\00", ptr @alloc_5de5b778237022f7dfbd4b14eca9b832, [8 x i8] c"\06\00\00\00\00\00\00\00", ptr @alloc_3a71082475efcf8009ba5888fafa5ac6, [8 x i8] c"\04\00\00\00\00\00\00\00", ptr @alloc_25347951c4d46c600775cc795be0a067, [8 x i8] c"\07\00\00\00\00\00\00\00", ptr @alloc_00d6ee23a9dab2a6e07b774dcd336385, [8 x i8] c"\09\00\00\00\00\00\00\00", ptr @alloc_49980782a71042ae11e58a340900d8a3, [8 x i8] c"\05\00\00\00\00\00\00\00", ptr @alloc_860961a7f559f3a0803ad20fd47adf0d, [8 x i8] c"\13\00\00\00\00\00\00\00", ptr @alloc_f611bd8c179fbb7c2a65a08db1fa1a1c, [8 x i8] c"\03\00\00\00\00\00\00\00", ptr @alloc_9c8bfb7b136d5640c57d38cd749370d2, [8 x i8] c"\08\00\00\00\00\00\00\00", ptr @alloc_c447c228762b295243e325333239cd5d, [8 x i8] c"\08\00\00\00\00\00\00\00", ptr @alloc_1d47857efa6fb59e073ab76b38c20ed7, [8 x i8] c"\0E\00\00\00\00\00\00\00", ptr @alloc_0cc2eb409f4d07576c1734fa4b943714, [8 x i8] c"\03\00\00\00\00\00\00\00", ptr @alloc_7fc5ca185cd37720f4cda208f4527059, [8 x i8] c"\07\00\00\00\00\00\00\00", ptr @alloc_e938229d5578090b88ea74a8a5b9553d, [8 x i8] c"\0A\00\00\00\00\00\00\00", ptr @alloc_a849eebcc347979b327d1f8daa837de9, [8 x i8] c"\0B\00\00\00\00\00\00\00", ptr @alloc_60473b41b8766b604e4118735c364325, [8 x i8] c"\0B\00\00\00\00\00\00\00", ptr @alloc_80e1d72f4e9e9f54f5ca7300f33e0e4f, [8 x i8] c"\14\00\00\00\00\00\00\00", ptr @alloc_eb67ca2056818e10f22720331951d148, [8 x i8] c"\08\00\00\00\00\00\00\00", ptr @alloc_d367287f7fe7301a6e8a7e32559e383d, [8 x i8] c"\0E\00\00\00\00\00\00\00", ptr @alloc_8be4cdc0efe79436108488a62271d496, [8 x i8] c"\09\00\00\00\00\00\00\00", ptr @alloc_cbfce6dfb0498d8e88949e3c7e904dea, [8 x i8] c"\14\00\00\00\00\00\00\00" }>, align 8
@vtable.L = private unnamed_addr constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr62drop_in_place$LT$alloc..vec..Vec$LT$std..path..PathBuf$GT$$GT$17h97ab7e649091d897E", [16 x i8] c"\18\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN65_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17h13f558dc195ab03aE" }>, align 8
@vtable.M = private unnamed_addr constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr125drop_in_place$LT$alloc..vec..Vec$LT$$LP$alloc..string..String$C$core..option..Option$LT$alloc..string..String$GT$$RP$$GT$$GT$17had5910e81652ace6E", [16 x i8] c"\18\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN65_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17h20b53a0ba786862aE" }>, align 8
@vtable.N = private unnamed_addr constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr65drop_in_place$LT$alloc..vec..Vec$LT$alloc..string..String$GT$$GT$17h22ec367109d17d31E", [16 x i8] c"\18\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN65_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17h8a708350fdd38a34E" }>, align 8
@vtable.O = private unnamed_addr constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr148drop_in_place$LT$alloc..sync..Arc$LT$std..sync..mutex..Mutex$LT$std..collections..hash..map..HashMap$LT$alloc..string..String$C$bool$GT$$GT$$GT$$GT$17h99c6b4e7837eda97E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN66_$LT$alloc..sync..Arc$LT$T$C$A$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17hee49546b20bd069dE" }>, align 8
@vtable.P = private unnamed_addr constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr98drop_in_place$LT$core..option..Option$LT$core..option..Option$LT$alloc..string..String$GT$$GT$$GT$17hbbfafa913ce30b90E", [16 x i8] c" \00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN66_$LT$core..option..Option$LT$T$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17h4eecbb79db4fffb2E" }>, align 8
@vtable.Q = private unnamed_addr constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr70drop_in_place$LT$core..option..Option$LT$alloc..string..String$GT$$GT$17h916a0b4ae23c5cdeE", [16 x i8] c"\18\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN66_$LT$core..option..Option$LT$T$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17h884f4ab55f536fddE" }>, align 8
@vtable.R = private unnamed_addr constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr67drop_in_place$LT$core..option..Option$LT$std..path..PathBuf$GT$$GT$17h9a95261384633586E", [16 x i8] c"\18\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN66_$LT$core..option..Option$LT$T$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17h4da3433758b8aa80E" }>, align 8
@vtable.S = private unnamed_addr constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr53drop_in_place$LT$core..option..Option$LT$bool$GT$$GT$17h2f9ee5c587431055E", [16 x i8] c"\01\00\00\00\00\00\00\00\01\00\00\00\00\00\00\00", ptr @"_ZN66_$LT$core..option..Option$LT$T$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17hd49222c2d48666c3E" }>, align 8
@vtable.T = private unnamed_addr constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr107drop_in_place$LT$alloc..vec..Vec$LT$$LP$std..ffi..os_str..OsString$C$std..ffi..os_str..OsString$RP$$GT$$GT$17hd3f2a8cc51eb178aE", [16 x i8] c"\18\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN65_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17hae60a0e9d28b2ffaE" }>, align 8
@vtable.U = private unnamed_addr constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr193drop_in_place$LT$alloc..sync..Arc$LT$std..sync..mutex..Mutex$LT$std..collections..hash..map..HashMap$LT$alloc..string..String$C$core..option..Option$LT$alloc..string..String$GT$$GT$$GT$$GT$$GT$17h586d486f6c392a25E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN66_$LT$alloc..sync..Arc$LT$T$C$A$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17h009a03e919aca4eeE" }>, align 8
@vtable.V = private unnamed_addr constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr174drop_in_place$LT$$RF$alloc..sync..Arc$LT$std..sync..mutex..Mutex$LT$std..collections..hash..map..HashMap$LT$alloc..string..String$C$std..ffi..os_str..OsString$GT$$GT$$GT$$GT$17he7cf7eea0fdce521E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17h6051e7c627f6596aE" }>, align 8
@alloc_5b86be2eb52c41f55acf38842f04d94d = private unnamed_addr constant <{ [5 x i8] }> <{ [5 x i8] c"Build" }>, align 1
@alloc_f72959ac8890ed8eb0d1a6666bf90f83 = private unnamed_addr constant <{ [7 x i8] }> <{ [7 x i8] c"IOError" }>, align 1
@alloc_3531f07f51a404b121a62e9e89d87b79 = private unnamed_addr constant <{ [19 x i8] }> <{ [19 x i8] c"ArchitectureInvalid" }>, align 1
@alloc_a0c13f596a839c417294b14fbc865460 = private unnamed_addr constant <{ [14 x i8] }> <{ [14 x i8] c"EnvVarNotFound" }>, align 1
@alloc_ead0978f6a224c433d2dc66693effb6e = private unnamed_addr constant <{ [13 x i8] }> <{ [13 x i8] c"ToolExecError" }>, align 1
@alloc_4c52fe02a942f83d87dad594ccf08dfe = private unnamed_addr constant <{ [12 x i8] }> <{ [12 x i8] c"ToolNotFound" }>, align 1
@alloc_99ac8a81a24cac863217ce4a5cbfabea = private unnamed_addr constant <{ [5 x i8] }> <{ [5 x i8] c"Error" }>, align 1
@alloc_a5d866b1768ad3f826bccdb004a1a8ae = private unnamed_addr constant <{ [4 x i8] }> <{ [4 x i8] c"kind" }>, align 1
@vtable.W = private unnamed_addr constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr34drop_in_place$LT$cc..ErrorKind$GT$17h5487877008ec8adaE", [16 x i8] c"\01\00\00\00\00\00\00\00\01\00\00\00\00\00\00\00", ptr @"_ZN50_$LT$cc..ErrorKind$u20$as$u20$core..fmt..Debug$GT$3fmt17h196fc7dc9ff929cdE" }>, align 8
@alloc_96af468510ea8f5f9cb1c5ccd138c101 = private unnamed_addr constant <{ [7 x i8] }> <{ [7 x i8] c"message" }>, align 1
@alloc_1713fdbdd59e3f6dd78509f861b8bb36 = private unnamed_addr constant <{ [4 x i8] }> <{ [4 x i8] c"path" }>, align 1
@alloc_efa8d072d54e6d648beea66579a02601 = private unnamed_addr constant <{ [15 x i8] }> <{ [15 x i8] c"cc_wrapper_path" }>, align 1
@alloc_49ff9022219e2a4937d951c2692d2407 = private unnamed_addr constant <{ [15 x i8] }> <{ [15 x i8] c"cc_wrapper_args" }>, align 1
@alloc_1bde06d8706d04a9dfdfa90eb9834fa1 = private unnamed_addr constant <{ [4 x i8] }> <{ [4 x i8] c"args" }>, align 1
@alloc_2c8b293c2abfe02fce4586df7eca2d52 = private unnamed_addr constant <{ [6 x i8] }> <{ [6 x i8] c"family" }>, align 1
@alloc_330a61c1f6b5615a4ddc5cc6c8868c70 = private unnamed_addr constant <{ [12 x i8] }> <{ [12 x i8] c"removed_args" }>, align 1
@alloc_d71bcccf890630829e84c8af7d07e84e = private unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_1713fdbdd59e3f6dd78509f861b8bb36, [8 x i8] c"\04\00\00\00\00\00\00\00", ptr @alloc_efa8d072d54e6d648beea66579a02601, [8 x i8] c"\0F\00\00\00\00\00\00\00", ptr @alloc_49ff9022219e2a4937d951c2692d2407, [8 x i8] c"\0F\00\00\00\00\00\00\00", ptr @alloc_1bde06d8706d04a9dfdfa90eb9834fa1, [8 x i8] c"\04\00\00\00\00\00\00\00", ptr @alloc_f611bd8c179fbb7c2a65a08db1fa1a1c, [8 x i8] c"\03\00\00\00\00\00\00\00", ptr @alloc_2c8b293c2abfe02fce4586df7eca2d52, [8 x i8] c"\06\00\00\00\00\00\00\00", ptr @alloc_65974c40ec833c89a1aa862f51a233eb, [8 x i8] c"\04\00\00\00\00\00\00\00", ptr @alloc_330a61c1f6b5615a4ddc5cc6c8868c70, [8 x i8] c"\0C\00\00\00\00\00\00\00" }>, align 8
@vtable.X = private unnamed_addr constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr39drop_in_place$LT$std..path..PathBuf$GT$17h1a85e686d84d1345E", [16 x i8] c"\18\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN55_$LT$std..path..PathBuf$u20$as$u20$core..fmt..Debug$GT$3fmt17hf2a34cadd3801255E" }>, align 8
@vtable.Y = private unnamed_addr constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr70drop_in_place$LT$alloc..vec..Vec$LT$std..ffi..os_str..OsString$GT$$GT$17h00635f865ff31d76E", [16 x i8] c"\18\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN65_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17h66301f1f0e212f75E" }>, align 8
@vtable.Z = private unnamed_addr constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr35drop_in_place$LT$cc..ToolFamily$GT$17h1e2c4d4a32d9b938E", [16 x i8] c"\01\00\00\00\00\00\00\00\01\00\00\00\00\00\00\00", ptr @"_ZN51_$LT$cc..ToolFamily$u20$as$u20$core..fmt..Debug$GT$3fmt17h27f8bddf30693d21E" }>, align 8
@vtable.10 = private unnamed_addr constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr74drop_in_place$LT$$RF$alloc..vec..Vec$LT$std..ffi..os_str..OsString$GT$$GT$17h7f5a1a55ab30ccadE", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17h458185bd3c02bf34E" }>, align 8
@alloc_3e452772db42688663418a39936221df = private unnamed_addr constant <{ [4 x i8] }> <{ [4 x i8] c"Tool" }>, align 1
@alloc_270643de79aa85778901737be3bfcc05 = private unnamed_addr constant <{ [3 x i8] }> <{ [3 x i8] c"Gnu" }>, align 1
@alloc_824c09e30143c950b15d1b6e6c294261 = private unnamed_addr constant <{ [5 x i8] }> <{ [5 x i8] c"Clang" }>, align 1
@alloc_94b98062f51ee548fd37bb664be66d21 = private unnamed_addr constant <{ [4 x i8] }> <{ [4 x i8] c"Msvc" }>, align 1
@alloc_9f318ce5e785373d3bc83036ccdaa97a = private unnamed_addr constant <{ [8 x i8] }> <{ [8 x i8] c"clang_cl" }>, align 1
@alloc_1a3b627145dc0fe65f658cb38c278359 = private unnamed_addr constant <{ [6 x i8] }> <{ [6 x i8] c"Object" }>, align 1
@alloc_ec4612a7974a19b5164a1467c0223b7b = private unnamed_addr constant <{ [3 x i8] }> <{ [3 x i8] c"src" }>, align 1
@alloc_d7b304125732be7472b8f37cdcec850e = private unnamed_addr constant <{ [3 x i8] }> <{ [3 x i8] c"dst" }>, align 1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hb68f54d4f870eaccE"(ptr align 8) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h6e9e2f7a70f57debE"(ptr) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17ha2cdc11dbbc9f48cE"(ptr align 8) unnamed_addr #0

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #2

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3mem4drop17ha79e0e6d7f264492E(ptr align 4 %0) unnamed_addr #0 !dbg !110 {
start:
  %_x = alloca ptr, align 8
  store ptr %0, ptr %_x, align 8
  call void @llvm.dbg.declare(metadata ptr %_x, metadata !118, metadata !DIExpression()), !dbg !121
  call void @"_ZN4core3ptr49drop_in_place$LT$alloc..boxed..Box$LT$i32$GT$$GT$17h772a14cafd60759fE"(ptr align 8 %_x), !dbg !122
  ret void, !dbg !123
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr49drop_in_place$LT$alloc..boxed..Box$LT$i32$GT$$GT$17h772a14cafd60759fE"(ptr align 8 %_1) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !124 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !130, metadata !DIExpression()), !dbg !131
  %_6 = load ptr, ptr %_1, align 8, !dbg !131, !noundef !23
  br label %bb3, !dbg !131

bb3:                                              ; preds = %start
  call void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h0b82efa5aff64059E"(ptr align 8 %_1), !dbg !131
  ret void, !dbg !131

bb4:                                              ; No predecessors!
  invoke void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h0b82efa5aff64059E"(ptr align 8 %_1) #7
          to label %bb1 unwind label %terminate, !dbg !131

terminate:                                        ; preds = %bb4
  %1 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %2 = extractvalue { ptr, i32 } %1, 0
  %3 = extractvalue { ptr, i32 } %1, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #8, !dbg !131
  unreachable, !dbg !131

bb1:                                              ; preds = %bb4
  %4 = load ptr, ptr %0, align 8, !dbg !131, !noundef !23
  %5 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !131
  %6 = load i32, ptr %5, align 8, !dbg !131, !noundef !23
  %7 = insertvalue { ptr, i32 } poison, ptr %4, 0, !dbg !131
  %8 = insertvalue { ptr, i32 } %7, i32 %6, 1, !dbg !131
  resume { ptr, i32 } %8, !dbg !131
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h0b82efa5aff64059E"(ptr align 8 %self) unnamed_addr #0 !dbg !132 {
start:
  %ptr.dbg.spill6 = alloca ptr, align 8
  %ptr.dbg.spill5 = alloca ptr, align 8
  %ptr.dbg.spill4 = alloca ptr, align 8
  %align.dbg.spill = alloca i64, align 8
  %size.dbg.spill = alloca i64, align 8
  %0 = alloca i64, align 8
  %1 = alloca i64, align 8
  %t.dbg.spill = alloca ptr, align 8
  %ptr.dbg.spill3 = alloca ptr, align 8
  %ptr.dbg.spill = alloca %"core::marker::PhantomData<i32>", align 1
  %unique.dbg.spill = alloca %"core::marker::PhantomData<i32>", align 1
  %self.dbg.spill2 = alloca %"core::marker::PhantomData<i32>", align 1
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  %unique = alloca ptr, align 8
  %self1 = alloca ptr, align 8
  %_8 = alloca ptr, align 8
  %layout = alloca { i64, i64 }, align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !141, metadata !DIExpression()), !dbg !173
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !158, metadata !DIExpression()), !dbg !174
  store ptr %layout, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !175, metadata !DIExpression()), !dbg !184
  call void @llvm.dbg.declare(metadata ptr %self1, metadata !186, metadata !DIExpression()), !dbg !201
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !218, metadata !DIExpression()), !dbg !224
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !226, metadata !DIExpression()), !dbg !232
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !234, metadata !DIExpression()), !dbg !237
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !226, metadata !DIExpression()), !dbg !232
  call void @llvm.dbg.declare(metadata ptr %unique.dbg.spill, metadata !218, metadata !DIExpression()), !dbg !224
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !142, metadata !DIExpression()), !dbg !239
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !240, metadata !DIExpression()), !dbg !247
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !216, metadata !DIExpression()), !dbg !249
  %ptr = load ptr, ptr %self, align 8, !dbg !250, !nonnull !23, !noundef !23
  store ptr %ptr, ptr %ptr.dbg.spill3, align 8, !dbg !250
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !142, metadata !DIExpression()), !dbg !239
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !240, metadata !DIExpression()), !dbg !247
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !251, metadata !DIExpression()), !dbg !257
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !216, metadata !DIExpression()), !dbg !249
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !259, metadata !DIExpression()), !dbg !265
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !267, metadata !DIExpression()), !dbg !270
  store ptr %ptr, ptr %t.dbg.spill, align 8, !dbg !272
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !273, metadata !DIExpression()), !dbg !282
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !284, metadata !DIExpression()), !dbg !289
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !291, metadata !DIExpression()), !dbg !294
  store i64 4, ptr %1, align 8, !dbg !296
  %_10 = load i64, ptr %1, align 8, !dbg !296, !noundef !23
  store i64 4, ptr %0, align 8, !dbg !297
  %_11 = load i64, ptr %0, align 8, !dbg !297, !noundef !23
  store i64 %_10, ptr %size.dbg.spill, align 8, !dbg !298
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !279, metadata !DIExpression()), !dbg !299
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !300, metadata !DIExpression()), !dbg !307
  store i64 %_11, ptr %align.dbg.spill, align 8, !dbg !298
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !281, metadata !DIExpression()), !dbg !309
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !306, metadata !DIExpression()), !dbg !310
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !311, metadata !DIExpression()), !dbg !318
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !320, metadata !DIExpression()), !dbg !329
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !332, metadata !DIExpression()), !dbg !343
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !345, metadata !DIExpression()), !dbg !352
  %2 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !354
  store i64 %_10, ptr %2, align 8, !dbg !354
  store i64 %_11, ptr %layout, align 8, !dbg !354
  %3 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !355
  %_5 = load i64, ptr %3, align 8, !dbg !355, !noundef !23
  %4 = icmp eq i64 %_5, 0, !dbg !356
  br i1 %4, label %bb3, label %bb1, !dbg !356

bb3:                                              ; preds = %start
  br label %bb4, !dbg !357

bb1:                                              ; preds = %start
  store ptr %ptr, ptr %ptr.dbg.spill4, align 8, !dbg !358
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !359, metadata !DIExpression()), !dbg !365
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !367, metadata !DIExpression()), !dbg !375
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !378, metadata !DIExpression()), !dbg !386
  store ptr %ptr, ptr %self1, align 8, !dbg !388
  %_22 = load ptr, ptr %self1, align 8, !dbg !389, !noundef !23
  store ptr %_22, ptr %ptr.dbg.spill5, align 8, !dbg !389
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !390, metadata !DIExpression()), !dbg !396
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !398, metadata !DIExpression()), !dbg !401
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !403, metadata !DIExpression()), !dbg !407
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !410, metadata !DIExpression()), !dbg !413
  store ptr %_22, ptr %unique, align 8, !dbg !415
  %_27 = load ptr, ptr %unique, align 8, !dbg !416, !noundef !23
  store ptr %_27, ptr %ptr.dbg.spill6, align 8, !dbg !416
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !417, metadata !DIExpression()), !dbg !420
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !422, metadata !DIExpression()), !dbg !426
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !429, metadata !DIExpression()), !dbg !432
  store ptr %_27, ptr %_8, align 8, !dbg !434
  %5 = load ptr, ptr %_8, align 8, !dbg !435, !nonnull !23, !noundef !23
  %6 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !435
  %7 = load i64, ptr %6, align 8, !dbg !435, !range !436, !noundef !23
  %8 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !435
  %9 = load i64, ptr %8, align 8, !dbg !435, !noundef !23
  call void @__global__dealloc_rusty(ptr align 1 %self, ptr %5, i64 %7, i64 %9), !dbg !435
  br label %bb4, !dbg !357

bb4:                                              ; preds = %bb1, %bb3
  ret void, !dbg !437
}

; Function Attrs: cold noinline noreturn nounwind nonlazybind uwtable
declare void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() unnamed_addr #3

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @__global__dealloc_rusty(ptr align 1, ptr, i64, i64) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
define internal align 4 ptr @"_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17h60f4cf3bdd879242E"(ptr %raw) unnamed_addr #0 !dbg !438 {
start:
  %raw.dbg.spill = alloca ptr, align 8
  %_3 = alloca ptr, align 8
  %_2 = alloca ptr, align 8
  %_0 = alloca ptr, align 8
  %alloc.dbg.spill = alloca %"core::marker::PhantomData<i32>", align 1
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !444, metadata !DIExpression()), !dbg !451
  store ptr %raw, ptr %raw.dbg.spill, align 8, !dbg !451
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !443, metadata !DIExpression()), !dbg !453
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !450, metadata !DIExpression()), !dbg !454
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !455, metadata !DIExpression()), !dbg !461
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !463, metadata !DIExpression()), !dbg !469
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !471, metadata !DIExpression()), !dbg !477
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !480, metadata !DIExpression()), !dbg !485
  store ptr %raw, ptr %_3, align 8, !dbg !487
  %0 = load ptr, ptr %_3, align 8, !dbg !488, !nonnull !23, !noundef !23
  store ptr %0, ptr %_2, align 8, !dbg !488
  %1 = load ptr, ptr %_2, align 8, !dbg !489, !nonnull !23, !noundef !23
  store ptr %1, ptr %_0, align 8, !dbg !489
  %2 = load ptr, ptr %_0, align 8, !dbg !490, !nonnull !23, !align !491, !noundef !23
  ret ptr %2, !dbg !490
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @"_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17ha7ffcc9da159e6fcE"(ptr align 4 %b) unnamed_addr #0 !dbg !492 {
start:
  %reference.dbg.spill = alloca ptr, align 8
  %self.dbg.spill2 = alloca ptr, align 8
  %leaked.dbg.spill = alloca %"core::marker::PhantomData<i32>", align 1
  %self.dbg.spill = alloca %"core::marker::PhantomData<i32>", align 1
  %self.ref0.dbg.spill = alloca ptr, align 8
  %alloc.dbg.spill = alloca %"core::marker::PhantomData<i32>", align 1
  %src.ref0.dbg.spill = alloca ptr, align 8
  %b.dbg.spill = alloca ptr, align 8
  %leaked = alloca ptr, align 8
  %self = alloca ptr, align 8
  %_2 = alloca ptr, align 8
  store ptr %b, ptr %b.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !496, metadata !DIExpression()), !dbg !497
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !498, metadata !DIExpression()), !dbg !510
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !512, metadata !DIExpression()), !dbg !523
  store ptr %b.dbg.spill, ptr %src.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %src.ref0.dbg.spill, metadata !525, metadata !DIExpression()), !dbg !534
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !536, metadata !DIExpression()), !dbg !542
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !544, metadata !DIExpression()), !dbg !555
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !509, metadata !DIExpression()), !dbg !557
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !521, metadata !DIExpression()), !dbg !558
  store ptr %self, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !559, metadata !DIExpression()), !dbg !568
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !569, metadata !DIExpression()), !dbg !572
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !507, metadata !DIExpression()), !dbg !574
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !575, metadata !DIExpression()), !dbg !581
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !590, metadata !DIExpression()), !dbg !593
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !595, metadata !DIExpression()), !dbg !598
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !507, metadata !DIExpression()), !dbg !574
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !590, metadata !DIExpression()), !dbg !593
  store ptr %b, ptr %self, align 8, !dbg !600
  %self1 = load ptr, ptr %self, align 8, !dbg !556, !nonnull !23, !noundef !23
  store ptr %self1, ptr %self.dbg.spill2, align 8, !dbg !556
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !569, metadata !DIExpression()), !dbg !572
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !601, metadata !DIExpression()), !dbg !604
  store ptr %self1, ptr %reference.dbg.spill, align 8, !dbg !606
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !588, metadata !DIExpression()), !dbg !607
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !608, metadata !DIExpression()), !dbg !614
  store ptr %self1, ptr %leaked, align 8, !dbg !616
  %_13 = load ptr, ptr %leaked, align 8, !dbg !617, !noundef !23
  store ptr %_13, ptr %_2, align 8, !dbg !618
  %_0 = load ptr, ptr %_2, align 8, !dbg !511, !noundef !23
  ret ptr %_0, !dbg !619
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN17uaf_df_mail_lillo4main17h4176784ef8447810E() unnamed_addr #2 personality ptr @rust_eh_personality !dbg !620 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %x.dbg.spill.i1 = alloca i32, align 4
  %1 = alloca { ptr, i32 }, align 8
  %x.dbg.spill.i = alloca i32, align 4
  %q.dbg.spill = alloca ptr, align 8, !dbg !638
  %d.dbg.spill = alloca ptr, align 8, !dbg !638
  %c.dbg.spill = alloca ptr, align 8, !dbg !638
  %v.dbg.spill = alloca i32, align 4, !dbg !638
  %b.dbg.spill = alloca ptr, align 8, !dbg !638
  %p.dbg.spill = alloca ptr, align 8, !dbg !638
  %a.dbg.spill = alloca ptr, align 8, !dbg !638
  store i32 1, ptr %x.dbg.spill.i1, align 4
  call void @llvm.dbg.declare(metadata ptr %x.dbg.spill.i1, metadata !639, metadata !DIExpression()), !dbg !645
  %_4.i2 = invoke ptr @_ZN5alloc5alloc15exchange_malloc_rusty(i64 4, i64 4)
          to label %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h5d2c84a7647011e9E.exit4" unwind label %cleanup.i3, !dbg !647

cleanup.i3:                                       ; preds = %start
  %2 = landingpad { ptr, i32 }
          cleanup
  %3 = extractvalue { ptr, i32 } %2, 0
  %4 = extractvalue { ptr, i32 } %2, 1
  store ptr %3, ptr %0, align 8
  %5 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1
  store i32 %4, ptr %5, align 8
  %6 = load ptr, ptr %0, align 8, !dbg !648, !noundef !23
  %7 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !648
  %8 = load i32, ptr %7, align 8, !dbg !648, !noundef !23
  %9 = insertvalue { ptr, i32 } poison, ptr %6, 0, !dbg !648
  %10 = insertvalue { ptr, i32 } %9, i32 %8, 1, !dbg !648
  resume { ptr, i32 } %10, !dbg !648

"_ZN5alloc5boxed12Box$LT$T$GT$3new17h5d2c84a7647011e9E.exit4": ; preds = %start
  store i32 1, ptr %_4.i2, align 4, !dbg !649
  store ptr %_4.i2, ptr %a.dbg.spill, align 8, !dbg !638
  call void @llvm.dbg.declare(metadata ptr %a.dbg.spill, metadata !624, metadata !DIExpression()), !dbg !650
  %p = call ptr @"_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17ha7ffcc9da159e6fcE"(ptr align 4 %_4.i2), !dbg !651
  store ptr %p, ptr %p.dbg.spill, align 8, !dbg !651
  call void @llvm.dbg.declare(metadata ptr %p.dbg.spill, metadata !626, metadata !DIExpression()), !dbg !652
  br i1 true, label %bb3, label %bb5, !dbg !653

bb5:                                              ; preds = %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h5d2c84a7647011e9E.exit4"
  %b = call align 4 ptr @"_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17h60f4cf3bdd879242E"(ptr %p), !dbg !654
  store ptr %b, ptr %b.dbg.spill, align 8, !dbg !654
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !630, metadata !DIExpression()), !dbg !655
  call void @_ZN4core3mem4drop17ha79e0e6d7f264492E(ptr align 4 %b), !dbg !656
  br label %bb7, !dbg !656

bb3:                                              ; preds = %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h5d2c84a7647011e9E.exit4"
  call void @c_free(ptr %p), !dbg !657
  %_20 = ptrtoint ptr %p to i64, !dbg !658
  %_23 = and i64 %_20, 3, !dbg !658
  %_24 = icmp eq i64 %_23, 0, !dbg !658
  %11 = call i1 @llvm.expect.i1(i1 %_24, i1 true), !dbg !658
  br i1 %11, label %bb12, label %panic, !dbg !658

bb7:                                              ; preds = %bb12, %bb5
  %c = call align 4 ptr @"_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17h60f4cf3bdd879242E"(ptr %p), !dbg !659
  store ptr %c, ptr %c.dbg.spill, align 8, !dbg !659
  call void @llvm.dbg.declare(metadata ptr %c.dbg.spill, metadata !632, metadata !DIExpression()), !dbg !660
  call void @_ZN4core3mem4drop17ha79e0e6d7f264492E(ptr align 4 %c), !dbg !661
  store i32 2, ptr %x.dbg.spill.i, align 4
  call void @llvm.dbg.declare(metadata ptr %x.dbg.spill.i, metadata !639, metadata !DIExpression()), !dbg !662
  %_4.i = invoke ptr @_ZN5alloc5alloc15exchange_malloc_rusty(i64 4, i64 4)
          to label %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h5d2c84a7647011e9E.exit" unwind label %cleanup.i, !dbg !664

cleanup.i:                                        ; preds = %bb7
  %12 = landingpad { ptr, i32 }
          cleanup
  %13 = extractvalue { ptr, i32 } %12, 0
  %14 = extractvalue { ptr, i32 } %12, 1
  store ptr %13, ptr %1, align 8
  %15 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1
  store i32 %14, ptr %15, align 8
  %16 = load ptr, ptr %1, align 8, !dbg !665, !noundef !23
  %17 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1, !dbg !665
  %18 = load i32, ptr %17, align 8, !dbg !665, !noundef !23
  %19 = insertvalue { ptr, i32 } poison, ptr %16, 0, !dbg !665
  %20 = insertvalue { ptr, i32 } %19, i32 %18, 1, !dbg !665
  resume { ptr, i32 } %20, !dbg !665

"_ZN5alloc5boxed12Box$LT$T$GT$3new17h5d2c84a7647011e9E.exit": ; preds = %bb7
  store i32 2, ptr %_4.i, align 4, !dbg !666
  store ptr %_4.i, ptr %d.dbg.spill, align 8, !dbg !667
  call void @llvm.dbg.declare(metadata ptr %d.dbg.spill, metadata !634, metadata !DIExpression()), !dbg !668
  %q = call ptr @"_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17ha7ffcc9da159e6fcE"(ptr align 4 %_4.i), !dbg !669
  store ptr %q, ptr %q.dbg.spill, align 8, !dbg !669
  call void @llvm.dbg.declare(metadata ptr %q.dbg.spill, metadata !636, metadata !DIExpression()), !dbg !670
  ret void, !dbg !671

bb12:                                             ; preds = %bb3
  %v = load i32, ptr %p, align 4, !dbg !658, !noundef !23
  store i32 %v, ptr %v.dbg.spill, align 4, !dbg !658
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill, metadata !628, metadata !DIExpression()), !dbg !672
  br label %bb7, !dbg !673

panic:                                            ; preds = %bb3
  call void @_ZN4core9panicking36panic_misaligned_pointer_dereference17h8add9e091ee42c03E(i64 4, i64 %_20, ptr align 8 @alloc_8187c4230d344a01a95933403000786a) #9, !dbg !658
  unreachable, !dbg !658
}

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local ptr @_ZN5alloc5alloc15exchange_malloc_rusty(i64, i64) unnamed_addr #0

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare i1 @llvm.expect.i1(i1, i1) #4

; Function Attrs: cold noinline noreturn nounwind nonlazybind uwtable
declare void @_ZN4core9panicking36panic_misaligned_pointer_dereference17h8add9e091ee42c03E(i64, i64, ptr align 8) unnamed_addr #3

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local align 8 ptr @_ZN3std11collections4hash3map11RandomState3new4KEYS7__getit17h6323cbaf41a7d759E(ptr align 8) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare void @"_ZN4core3ptr42drop_in_place$LT$std..io..error..Error$GT$17h1a1f039b2d98e036E"(ptr align 8) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare void @"_ZN4core3ptr92drop_in_place$LT$std..io..Write..write_fmt..Adapter$LT$std..sys..unix..stdio..Stderr$GT$$GT$17hb0850e010d7947d8E"(ptr align 8) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN80_$LT$std..io..Write..write_fmt..Adapter$LT$T$GT$$u20$as$u20$core..fmt..Write$GT$9write_str17h506df0c344f35d25E"(ptr align 8, ptr align 1, i64) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_ZN4core3fmt5Write10write_char17hd7da66f509080aedE(ptr align 8, i32) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_ZN4core3fmt5Write9write_fmt17hf82cb8ce7bf9f424E(ptr align 8, ptr align 8) unnamed_addr #2

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr104drop_in_place$LT$$RF$mut$u20$std..io..Write..write_fmt..Adapter$LT$std..sys..unix..stdio..Stderr$GT$$GT$17h19395f6d98074ddeE"(ptr align 8) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN50_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$9write_str17h05d8d486cd61f04bE"(ptr align 8, ptr align 1, i64) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN50_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$10write_char17hd72f415aeac933c6E"(ptr align 8, i32) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN50_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$9write_fmt17ha46185d75998022fE"(ptr align 8, ptr align 8) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare void @"_ZN4core3ptr91drop_in_place$LT$alloc..boxed..Box$LT$dyn$u20$core..any..Any$u2b$core..marker..Send$GT$$GT$17hdf5237c0e8b2b97dE"(ptr align 8) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare void @"_ZN4core3ptr76drop_in_place$LT$std..io..Write..write_fmt..Adapter$LT$std..fs..File$GT$$GT$17h564dded9033e55c5E"(ptr align 8) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN80_$LT$std..io..Write..write_fmt..Adapter$LT$T$GT$$u20$as$u20$core..fmt..Write$GT$9write_str17h8dbd2a32a32b6d8fE"(ptr align 8, ptr align 1, i64) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_ZN4core3fmt5Write10write_char17hd85289f1b501ae67E(ptr align 8, i32) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_ZN4core3fmt5Write9write_fmt17hd1487a5e970220d6E(ptr align 8, ptr align 8) unnamed_addr #2

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr88drop_in_place$LT$$RF$mut$u20$std..io..Write..write_fmt..Adapter$LT$std..fs..File$GT$$GT$17h7dafdd1e6ac65979E"(ptr align 8) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN50_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$9write_str17hc91522923a37c801E"(ptr align 8, ptr align 1, i64) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN50_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$10write_char17h6724db407222d3a7E"(ptr align 8, i32) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN50_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$9write_fmt17h8680b3ac49cb2b1eE"(ptr align 8, ptr align 8) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare void @"_ZN4core3ptr145drop_in_place$LT$std..thread..Builder..spawn_unchecked_$LT$cc..spawn..$u7b$$u7b$closure$u7d$$u7d$$C$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hf30e72a5f9659da8E"(ptr align 8) unnamed_addr #2

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hb487727425e50bc3E"(ptr) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN58_$LT$std..io..error..Error$u20$as$u20$core..fmt..Debug$GT$3fmt17h8a8322dbd30d4b1eE"(ptr align 8, ptr align 8) unnamed_addr #2

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr77drop_in_place$LT$std..panicking..begin_panic..PanicPayload$LT$$RF$str$GT$$GT$17ha070313326088dd9E"(ptr align 8) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare { ptr, ptr } @"_ZN91_$LT$std..panicking..begin_panic..PanicPayload$LT$A$GT$$u20$as$u20$core..panic..BoxMeUp$GT$8take_box17hd0a2f67c4cbd9518E"(ptr align 8) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare { ptr, ptr } @"_ZN91_$LT$std..panicking..begin_panic..PanicPayload$LT$A$GT$$u20$as$u20$core..panic..BoxMeUp$GT$3get17h12f8b08a30ccb478E"(ptr align 8) unnamed_addr #2

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr28drop_in_place$LT$$RF$str$GT$17h865a468ec7e7c029E"(ptr align 8) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare i128 @"_ZN36_$LT$T$u20$as$u20$core..any..Any$GT$7type_id17h459d73b077f0b560E"(ptr align 8) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare void @"_ZN4core3ptr42drop_in_place$LT$alloc..string..String$GT$17h3e59e13fcf99300fE"(ptr align 8) unnamed_addr #2

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local zeroext i1 @"_ZN58_$LT$alloc..string..String$u20$as$u20$core..fmt..Write$GT$9write_str17h232658c58ed90a4bE"(ptr align 8, ptr align 1, i64) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local zeroext i1 @"_ZN58_$LT$alloc..string..String$u20$as$u20$core..fmt..Write$GT$10write_char17hd24dfc5abef2dcedE"(ptr align 8, i32) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_ZN4core3fmt5Write9write_fmt17hc4c5ca194b227cf0E(ptr align 8, ptr align 8) unnamed_addr #2

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr54drop_in_place$LT$$RF$mut$u20$alloc..string..String$GT$17h0b60401374ac7bd4E"(ptr align 8) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN50_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$9write_str17h5b5bd2b56428bf67E"(ptr align 8, ptr align 1, i64) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN50_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$10write_char17he04f5d557cdab85bE"(ptr align 8, i32) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN50_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$9write_fmt17h5fac5e6d970ed8eaE"(ptr align 8, ptr align 8) unnamed_addr #2

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr46drop_in_place$LT$$RF$alloc..string..String$GT$17h88a74b788d537230E"(ptr align 8) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17he0ac0a6d4a0642ceE"(ptr align 8, ptr align 8) unnamed_addr #2

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr51drop_in_place$LT$$RF$std..ffi..os_str..OsString$GT$17h9b4a72eb225c317bE"(ptr align 8) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17h34543778541cf204E"(ptr align 8, ptr align 8) unnamed_addr #2

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr29drop_in_place$LT$$RF$bool$GT$17hf357cb2ac6ec3438E"(ptr align 8) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17h1aaecbed244b3e2cE"(ptr align 8, ptr align 8) unnamed_addr #2

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local zeroext i1 @"_ZN41_$LT$bool$u20$as$u20$core..fmt..Debug$GT$3fmt17h7d772c402b120b87E"(ptr align 1, ptr align 8) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr74drop_in_place$LT$$RF$core..option..Option$LT$alloc..string..String$GT$$GT$17hb9dfc21d71001c14E"(ptr align 8) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17h855ef391caed6adcE"(ptr align 8, ptr align 8) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN66_$LT$core..option..Option$LT$T$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17h884f4ab55f536fddE"(ptr align 8, ptr align 8) unnamed_addr #2

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr106drop_in_place$LT$$RF$$LP$alloc..string..String$C$core..option..Option$LT$alloc..string..String$GT$$RP$$GT$17h702f65487fff2d03E"(ptr align 8) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17h16149e97fbb7cbb1E"(ptr align 8, ptr align 8) unnamed_addr #2

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr88drop_in_place$LT$$RF$$LP$std..ffi..os_str..OsString$C$std..ffi..os_str..OsString$RP$$GT$17h412338f4306d9faaE"(ptr align 8) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17h141b6e8b74282dd2E"(ptr align 8, ptr align 8) unnamed_addr #2

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr43drop_in_place$LT$$RF$std..path..PathBuf$GT$17h4fe890980469e901E"(ptr align 8) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17hf4521acbb770eaa3E"(ptr align 8, ptr align 8) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN55_$LT$std..path..PathBuf$u20$as$u20$core..fmt..Debug$GT$3fmt17hf2a34cadd3801255E"(ptr align 8, ptr align 8) unnamed_addr #2

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr52drop_in_place$LT$std..thread..local..AccessError$GT$17h53ae110f4b69ee8aE"(ptr align 1) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN68_$LT$std..thread..local..AccessError$u20$as$u20$core..fmt..Debug$GT$3fmt17hda943b29dd2fc323E"(ptr align 1, ptr align 8) unnamed_addr #2

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr37drop_in_place$LT$core..fmt..Error$GT$17hbf9a60b8036c9f7dE"(ptr align 1) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN53_$LT$core..fmt..Error$u20$as$u20$core..fmt..Debug$GT$3fmt17ha74bef7099f03da9E"(ptr align 1, ptr align 8) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare void @"_ZN4core3ptr48drop_in_place$LT$alloc..ffi..c_str..NulError$GT$17h33372f4b9159e14fE"(ptr align 8) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN64_$LT$alloc..ffi..c_str..NulError$u20$as$u20$core..fmt..Debug$GT$3fmt17hfa3fe58b0da03993E"(ptr align 8, ptr align 8) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare void @"_ZN4core3ptr189drop_in_place$LT$std..sync..poison..PoisonError$LT$std..sync..mutex..MutexGuard$LT$std..collections..hash..map..HashMap$LT$alloc..string..String$C$std..ffi..os_str..OsString$GT$$GT$$GT$$GT$17hf3ebbd5c16013348E"(ptr align 8) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN76_$LT$std..sync..poison..PoisonError$LT$T$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17hacf5df0751da60b0E"(ptr align 8, ptr align 8) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN67_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17h7f58b430da25e8c0E"(ptr align 8, ptr align 8) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare void @"_ZN4core3ptr39drop_in_place$LT$std..env..VarError$GT$17h433663f9e7d85113E"(ptr align 8) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN55_$LT$std..env..VarError$u20$as$u20$core..fmt..Debug$GT$3fmt17h64b75bc4596f3324E"(ptr align 8, ptr align 8) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare void @"_ZN4core3ptr167drop_in_place$LT$std..sync..poison..PoisonError$LT$std..sync..mutex..MutexGuard$LT$std..collections..hash..map..HashMap$LT$alloc..string..String$C$bool$GT$$GT$$GT$$GT$17hb667d2bf76e65c80E"(ptr align 8) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN76_$LT$std..sync..poison..PoisonError$LT$T$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17h3eaa5eb1e0b8f2c0E"(ptr align 8, ptr align 8) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare void @"_ZN4core3ptr212drop_in_place$LT$std..sync..poison..PoisonError$LT$std..sync..mutex..MutexGuard$LT$std..collections..hash..map..HashMap$LT$alloc..string..String$C$core..option..Option$LT$alloc..string..String$GT$$GT$$GT$$GT$$GT$17hbd92a206d157a20dE"(ptr align 8) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN76_$LT$std..sync..poison..PoisonError$LT$T$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17h78abaee8be0d35bbE"(ptr align 8, ptr align 8) unnamed_addr #2

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr58drop_in_place$LT$$RF$core..option..Option$LT$usize$GT$$GT$17hd89f57a613dcab0dE"(ptr align 8) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17h52d0d837bc5abc96E"(ptr align 8, ptr align 8) unnamed_addr #2

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr30drop_in_place$LT$$RF$usize$GT$17h09914d65a688549cE"(ptr align 8) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17hda322ca8d60cc87fE"(ptr align 8, ptr align 8) unnamed_addr #2

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr119drop_in_place$LT$$RF$std..collections..hash..map..HashMap$LT$alloc..string..String$C$std..ffi..os_str..OsString$GT$$GT$17h0fce56de8f9cb8a1E"(ptr align 8) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17hf813d1a7d7c9ccd1E"(ptr align 8, ptr align 8) unnamed_addr #2

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr113drop_in_place$LT$$LT$std..sync..mutex..Mutex$LT$T$GT$$u20$as$u20$core..fmt..Debug$GT$..fmt..LockedPlaceholder$GT$17he3048dde98f63725E"(ptr align 1) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN129_$LT$$LT$std..sync..mutex..Mutex$LT$T$GT$$u20$as$u20$core..fmt..Debug$GT$..fmt..LockedPlaceholder$u20$as$u20$core..fmt..Debug$GT$3fmt17hf70f4326df8a3539E"(ptr align 1, ptr align 8) unnamed_addr #2

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr25drop_in_place$LT$bool$GT$17h561e182466416a16E"(ptr align 1) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr97drop_in_place$LT$$RF$std..collections..hash..map..HashMap$LT$alloc..string..String$C$bool$GT$$GT$17h268dad37fc13935aE"(ptr align 8) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17h8affa63f587a28f7E"(ptr align 8, ptr align 8) unnamed_addr #2

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr142drop_in_place$LT$$RF$std..collections..hash..map..HashMap$LT$alloc..string..String$C$core..option..Option$LT$alloc..string..String$GT$$GT$$GT$17ha19941005e96b228E"(ptr align 8) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17h31a08cef6488de6fE"(ptr align 8, ptr align 8) unnamed_addr #2

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr321drop_in_place$LT$hashbrown..raw..RawTable$LT$$LP$alloc..string..String$C$std..ffi..os_str..OsString$RP$$GT$..reserve_rehash$LT$hashbrown..map..make_hasher$LT$alloc..string..String$C$std..ffi..os_str..OsString$C$std..collections..hash..map..RandomState$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hc146f52b300ec524E"(ptr align 8) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local i64 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h96b841ce16b0752cE"(ptr, ptr align 8, i64) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare i64 @"_ZN9hashbrown3raw21RawTable$LT$T$C$A$GT$14reserve_rehash28_$u7b$$u7b$closure$u7d$$u7d$17hae0373d6f84de5a0E"(ptr align 8, ptr align 8, i64) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr277drop_in_place$LT$hashbrown..raw..RawTable$LT$$LP$alloc..string..String$C$bool$RP$$GT$..reserve_rehash$LT$hashbrown..map..make_hasher$LT$alloc..string..String$C$bool$C$std..collections..hash..map..RandomState$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h5de46748a214a139E"(ptr align 8) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local i64 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hf59b333d95e7315bE"(ptr, ptr align 8, i64) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare i64 @"_ZN9hashbrown3raw21RawTable$LT$T$C$A$GT$14reserve_rehash28_$u7b$$u7b$closure$u7d$$u7d$17h092d55dd672a1f44E"(ptr align 8, ptr align 8, i64) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr367drop_in_place$LT$hashbrown..raw..RawTable$LT$$LP$alloc..string..String$C$core..option..Option$LT$alloc..string..String$GT$$RP$$GT$..reserve_rehash$LT$hashbrown..map..make_hasher$LT$alloc..string..String$C$core..option..Option$LT$alloc..string..String$GT$$C$std..collections..hash..map..RandomState$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h9d2f2395611a520dE"(ptr align 8) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local i64 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h4b52acb90f84b711E"(ptr, ptr align 8, i64) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare i64 @"_ZN9hashbrown3raw21RawTable$LT$T$C$A$GT$14reserve_rehash28_$u7b$$u7b$closure$u7d$$u7d$17h72ace7157289a1ebE"(ptr align 8, ptr align 8, i64) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr475drop_in_place$LT$hashbrown..raw..RawTable$LT$$LP$alloc..string..String$C$std..ffi..os_str..OsString$RP$$GT$..find_or_find_insert_slot$LT$hashbrown..map..equivalent_key$LT$alloc..string..String$C$alloc..string..String$C$std..ffi..os_str..OsString$GT$..$u7b$$u7b$closure$u7d$$u7d$$C$hashbrown..map..make_hasher$LT$alloc..string..String$C$std..ffi..os_str..OsString$C$std..collections..hash..map..RandomState$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h95d734adc57c891dE"(ptr align 8) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local zeroext i1 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hb294cc0ac13ea81eE"(ptr, i64) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare zeroext i1 @"_ZN9hashbrown3raw21RawTable$LT$T$C$A$GT$24find_or_find_insert_slot28_$u7b$$u7b$closure$u7d$$u7d$17hc0e32a4d88c10a18E"(ptr align 8, i64) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr409drop_in_place$LT$hashbrown..raw..RawTable$LT$$LP$alloc..string..String$C$bool$RP$$GT$..find_or_find_insert_slot$LT$hashbrown..map..equivalent_key$LT$alloc..string..String$C$alloc..string..String$C$bool$GT$..$u7b$$u7b$closure$u7d$$u7d$$C$hashbrown..map..make_hasher$LT$alloc..string..String$C$bool$C$std..collections..hash..map..RandomState$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hd024379b599d2272E"(ptr align 8) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local zeroext i1 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hbaaf513f4d9b719fE"(ptr, i64) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare zeroext i1 @"_ZN9hashbrown3raw21RawTable$LT$T$C$A$GT$24find_or_find_insert_slot28_$u7b$$u7b$closure$u7d$$u7d$17h997d3364b495808cE"(ptr align 8, i64) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr544drop_in_place$LT$hashbrown..raw..RawTable$LT$$LP$alloc..string..String$C$core..option..Option$LT$alloc..string..String$GT$$RP$$GT$..find_or_find_insert_slot$LT$hashbrown..map..equivalent_key$LT$alloc..string..String$C$alloc..string..String$C$core..option..Option$LT$alloc..string..String$GT$$GT$..$u7b$$u7b$closure$u7d$$u7d$$C$hashbrown..map..make_hasher$LT$alloc..string..String$C$core..option..Option$LT$alloc..string..String$GT$$C$std..collections..hash..map..RandomState$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17ha848d5782cd8cee9E"(ptr align 8) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local zeroext i1 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hf58474f7bdadc391E"(ptr, i64) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare zeroext i1 @"_ZN9hashbrown3raw21RawTable$LT$T$C$A$GT$24find_or_find_insert_slot28_$u7b$$u7b$closure$u7d$$u7d$17h174ef08058ac3310E"(ptr align 8, i64) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr233drop_in_place$LT$hashbrown..raw..RawTable$LT$$LP$alloc..string..String$C$bool$RP$$GT$..find$LT$hashbrown..map..equivalent_key$LT$str$C$alloc..string..String$C$bool$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h7fddbc24b29c0686E"(ptr align 8) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local zeroext i1 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h43708262b36a9f06E"(ptr, i64) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare zeroext i1 @"_ZN9hashbrown3raw21RawTable$LT$T$C$A$GT$4find28_$u7b$$u7b$closure$u7d$$u7d$17h6afc14b5efbc7fd7E"(ptr align 8, i64) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr277drop_in_place$LT$hashbrown..raw..RawTable$LT$$LP$alloc..string..String$C$std..ffi..os_str..OsString$RP$$GT$..find$LT$hashbrown..map..equivalent_key$LT$str$C$alloc..string..String$C$std..ffi..os_str..OsString$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h8c0dc311dbc5505dE"(ptr align 8) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local zeroext i1 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h40debaf0e7c60e80E"(ptr, i64) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare zeroext i1 @"_ZN9hashbrown3raw21RawTable$LT$T$C$A$GT$4find28_$u7b$$u7b$closure$u7d$$u7d$17h614dfd36ea602763E"(ptr align 8, i64) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr323drop_in_place$LT$hashbrown..raw..RawTable$LT$$LP$alloc..string..String$C$core..option..Option$LT$alloc..string..String$GT$$RP$$GT$..find$LT$hashbrown..map..equivalent_key$LT$str$C$alloc..string..String$C$core..option..Option$LT$alloc..string..String$GT$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h3d0fec6785522b36E"(ptr align 8) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local zeroext i1 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h7c060b5c566da8e2E"(ptr, i64) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare zeroext i1 @"_ZN9hashbrown3raw21RawTable$LT$T$C$A$GT$4find28_$u7b$$u7b$closure$u7d$$u7d$17h04e8fb416ae6f307E"(ptr align 8, i64) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare void @"_ZN4core3ptr62drop_in_place$LT$alloc..vec..Vec$LT$std..path..PathBuf$GT$$GT$17h97ab7e649091d897E"(ptr align 8) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN65_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17h13f558dc195ab03aE"(ptr align 8, ptr align 8) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare void @"_ZN4core3ptr39drop_in_place$LT$std..path..PathBuf$GT$17h1a85e686d84d1345E"(ptr align 8) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare void @"_ZN4core3ptr125drop_in_place$LT$alloc..vec..Vec$LT$$LP$alloc..string..String$C$core..option..Option$LT$alloc..string..String$GT$$RP$$GT$$GT$17had5910e81652ace6E"(ptr align 8) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN65_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17h20b53a0ba786862aE"(ptr align 8, ptr align 8) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare void @"_ZN4core3ptr70drop_in_place$LT$core..option..Option$LT$alloc..string..String$GT$$GT$17h916a0b4ae23c5cdeE"(ptr align 8) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare void @"_ZN4core3ptr65drop_in_place$LT$alloc..vec..Vec$LT$alloc..string..String$GT$$GT$17h22ec367109d17d31E"(ptr align 8) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN65_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17h8a708350fdd38a34E"(ptr align 8, ptr align 8) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare void @"_ZN4core3ptr148drop_in_place$LT$alloc..sync..Arc$LT$std..sync..mutex..Mutex$LT$std..collections..hash..map..HashMap$LT$alloc..string..String$C$bool$GT$$GT$$GT$$GT$17h99c6b4e7837eda97E"(ptr align 8) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN66_$LT$alloc..sync..Arc$LT$T$C$A$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17hee49546b20bd069dE"(ptr align 8, ptr align 8) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare void @"_ZN4core3ptr98drop_in_place$LT$core..option..Option$LT$core..option..Option$LT$alloc..string..String$GT$$GT$$GT$17hbbfafa913ce30b90E"(ptr align 8) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN66_$LT$core..option..Option$LT$T$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17h4eecbb79db4fffb2E"(ptr align 8, ptr align 8) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare void @"_ZN4core3ptr67drop_in_place$LT$core..option..Option$LT$std..path..PathBuf$GT$$GT$17h9a95261384633586E"(ptr align 8) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN66_$LT$core..option..Option$LT$T$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17h4da3433758b8aa80E"(ptr align 8, ptr align 8) unnamed_addr #2

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr53drop_in_place$LT$core..option..Option$LT$bool$GT$$GT$17h2f9ee5c587431055E"(ptr align 1) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN66_$LT$core..option..Option$LT$T$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17hd49222c2d48666c3E"(ptr align 1, ptr align 8) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare void @"_ZN4core3ptr107drop_in_place$LT$alloc..vec..Vec$LT$$LP$std..ffi..os_str..OsString$C$std..ffi..os_str..OsString$RP$$GT$$GT$17hd3f2a8cc51eb178aE"(ptr align 8) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN65_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17hae60a0e9d28b2ffaE"(ptr align 8, ptr align 8) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare void @"_ZN4core3ptr193drop_in_place$LT$alloc..sync..Arc$LT$std..sync..mutex..Mutex$LT$std..collections..hash..map..HashMap$LT$alloc..string..String$C$core..option..Option$LT$alloc..string..String$GT$$GT$$GT$$GT$$GT$17h586d486f6c392a25E"(ptr align 8) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN66_$LT$alloc..sync..Arc$LT$T$C$A$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17h009a03e919aca4eeE"(ptr align 8, ptr align 8) unnamed_addr #2

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr174drop_in_place$LT$$RF$alloc..sync..Arc$LT$std..sync..mutex..Mutex$LT$std..collections..hash..map..HashMap$LT$alloc..string..String$C$std..ffi..os_str..OsString$GT$$GT$$GT$$GT$17he7cf7eea0fdce521E"(ptr align 8) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17h6051e7c627f6596aE"(ptr align 8, ptr align 8) unnamed_addr #2

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr34drop_in_place$LT$cc..ErrorKind$GT$17h5487877008ec8adaE"(ptr align 1) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN50_$LT$cc..ErrorKind$u20$as$u20$core..fmt..Debug$GT$3fmt17h196fc7dc9ff929cdE"(ptr align 1, ptr align 8) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare void @"_ZN4core3ptr70drop_in_place$LT$alloc..vec..Vec$LT$std..ffi..os_str..OsString$GT$$GT$17h00635f865ff31d76E"(ptr align 8) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN65_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17h66301f1f0e212f75E"(ptr align 8, ptr align 8) unnamed_addr #2

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr35drop_in_place$LT$cc..ToolFamily$GT$17h1e2c4d4a32d9b938E"(ptr align 1) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN51_$LT$cc..ToolFamily$u20$as$u20$core..fmt..Debug$GT$3fmt17h27f8bddf30693d21E"(ptr align 1, ptr align 8) unnamed_addr #2

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr74drop_in_place$LT$$RF$alloc..vec..Vec$LT$std..ffi..os_str..OsString$GT$$GT$17h7f5a1a55ab30ccadE"(ptr align 8) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17h458185bd3c02bf34E"(ptr align 8, ptr align 8) unnamed_addr #2

; Function Attrs: noinline nounwind uwtable
define dso_local void @c_free(ptr noundef %0) #5 !dbg !674 {
  call void @llvm.dbg.value(metadata ptr %0, metadata !679, metadata !DIExpression()), !dbg !680
  call void @free(ptr noundef %0) #10, !dbg !681
  ret void, !dbg !682
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.value(metadata, metadata, metadata) #1

; Function Attrs: nounwind
declare void @free(ptr noundef) #6

attributes #0 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { cold noinline noreturn nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #4 = { nocallback nofree nosync nounwind willreturn memory(none) }
attributes #5 = { noinline nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { noinline }
attributes #8 = { noinline noreturn nounwind }
attributes #9 = { noreturn nounwind }
attributes #10 = { nounwind }

!llvm.ident = !{!24, !24, !25}
!llvm.dbg.cu = !{!26, !100}
!llvm.module.flags = !{!102, !103, !104, !105, !106, !107, !108, !109}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "<std::rt::lang_start::{closure_env#0}<()> as core::ops::function::Fn<()>>::{vtable}", scope: null, file: !2, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "<unknown>", directory: "")
!3 = !DICompositeType(tag: DW_TAG_structure_type, name: "<std::rt::lang_start::{closure_env#0}<()> as core::ops::function::Fn<()>>::{vtable_type}", file: !2, size: 384, align: 64, flags: DIFlagArtificial, elements: !4, vtableHolder: !14, templateParams: !23, identifier: "6c3fc9a3bc1e087568981c0d1c1a3bc")
!4 = !{!5, !8, !10, !11, !12, !13}
!5 = !DIDerivedType(tag: DW_TAG_member, name: "drop_in_place", scope: !3, file: !2, baseType: !6, size: 64, align: 64)
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const ()", baseType: !7, size: 64, align: 64, dwarfAddressSpace: 0)
!7 = !DIBasicType(name: "()", encoding: DW_ATE_unsigned)
!8 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !3, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!9 = !DIBasicType(name: "usize", size: 64, encoding: DW_ATE_unsigned)
!10 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !3, file: !2, baseType: !9, size: 64, align: 64, offset: 128)
!11 = !DIDerivedType(tag: DW_TAG_member, name: "__method3", scope: !3, file: !2, baseType: !6, size: 64, align: 64, offset: 192)
!12 = !DIDerivedType(tag: DW_TAG_member, name: "__method4", scope: !3, file: !2, baseType: !6, size: 64, align: 64, offset: 256)
!13 = !DIDerivedType(tag: DW_TAG_member, name: "__method5", scope: !3, file: !2, baseType: !6, size: 64, align: 64, offset: 320)
!14 = !DICompositeType(tag: DW_TAG_structure_type, name: "{closure_env#0}<()>", scope: !15, file: !2, size: 64, align: 64, elements: !18, templateParams: !23, identifier: "aa3e705552701cd1abb89269aa077c08")
!15 = !DINamespace(name: "lang_start", scope: !16)
!16 = !DINamespace(name: "rt", scope: !17)
!17 = !DINamespace(name: "std", scope: null)
!18 = !{!19}
!19 = !DIDerivedType(tag: DW_TAG_member, name: "main", scope: !14, file: !2, baseType: !20, size: 64, align: 64)
!20 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "fn()", baseType: !21, size: 64, align: 64, dwarfAddressSpace: 0)
!21 = !DISubroutineType(types: !22)
!22 = !{null}
!23 = !{}
!24 = !{!"rustc version 1.73.0-nightly (0d95f9132 2023-07-26)"}
!25 = !{!"Debian clang version 16.0.6 (15~deb12u1)"}
!26 = distinct !DICompileUnit(language: DW_LANG_Rust, file: !27, producer: "clang LLVM (rustc version 1.73.0-nightly (0d95f9132 2023-07-26))", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !28, globals: !99, splitDebugInlining: false)
!27 = !DIFile(filename: "src/main.rs/@/56019mx7rttygoxq", directory: "/tmp/project")
!28 = !{!29}
!29 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "AlignmentEnum64", scope: !30, file: !2, baseType: !33, size: 64, align: 64, flags: DIFlagEnumClass, elements: !34)
!30 = !DINamespace(name: "alignment", scope: !31)
!31 = !DINamespace(name: "ptr", scope: !32)
!32 = !DINamespace(name: "core", scope: null)
!33 = !DIBasicType(name: "u64", size: 64, encoding: DW_ATE_unsigned)
!34 = !{!35, !36, !37, !38, !39, !40, !41, !42, !43, !44, !45, !46, !47, !48, !49, !50, !51, !52, !53, !54, !55, !56, !57, !58, !59, !60, !61, !62, !63, !64, !65, !66, !67, !68, !69, !70, !71, !72, !73, !74, !75, !76, !77, !78, !79, !80, !81, !82, !83, !84, !85, !86, !87, !88, !89, !90, !91, !92, !93, !94, !95, !96, !97, !98}
!35 = !DIEnumerator(name: "_Align1Shl0", value: 1, isUnsigned: true)
!36 = !DIEnumerator(name: "_Align1Shl1", value: 2, isUnsigned: true)
!37 = !DIEnumerator(name: "_Align1Shl2", value: 4, isUnsigned: true)
!38 = !DIEnumerator(name: "_Align1Shl3", value: 8, isUnsigned: true)
!39 = !DIEnumerator(name: "_Align1Shl4", value: 16, isUnsigned: true)
!40 = !DIEnumerator(name: "_Align1Shl5", value: 32, isUnsigned: true)
!41 = !DIEnumerator(name: "_Align1Shl6", value: 64, isUnsigned: true)
!42 = !DIEnumerator(name: "_Align1Shl7", value: 128, isUnsigned: true)
!43 = !DIEnumerator(name: "_Align1Shl8", value: 256, isUnsigned: true)
!44 = !DIEnumerator(name: "_Align1Shl9", value: 512, isUnsigned: true)
!45 = !DIEnumerator(name: "_Align1Shl10", value: 1024, isUnsigned: true)
!46 = !DIEnumerator(name: "_Align1Shl11", value: 2048, isUnsigned: true)
!47 = !DIEnumerator(name: "_Align1Shl12", value: 4096, isUnsigned: true)
!48 = !DIEnumerator(name: "_Align1Shl13", value: 8192, isUnsigned: true)
!49 = !DIEnumerator(name: "_Align1Shl14", value: 16384, isUnsigned: true)
!50 = !DIEnumerator(name: "_Align1Shl15", value: 32768, isUnsigned: true)
!51 = !DIEnumerator(name: "_Align1Shl16", value: 65536, isUnsigned: true)
!52 = !DIEnumerator(name: "_Align1Shl17", value: 131072, isUnsigned: true)
!53 = !DIEnumerator(name: "_Align1Shl18", value: 262144, isUnsigned: true)
!54 = !DIEnumerator(name: "_Align1Shl19", value: 524288, isUnsigned: true)
!55 = !DIEnumerator(name: "_Align1Shl20", value: 1048576, isUnsigned: true)
!56 = !DIEnumerator(name: "_Align1Shl21", value: 2097152, isUnsigned: true)
!57 = !DIEnumerator(name: "_Align1Shl22", value: 4194304, isUnsigned: true)
!58 = !DIEnumerator(name: "_Align1Shl23", value: 8388608, isUnsigned: true)
!59 = !DIEnumerator(name: "_Align1Shl24", value: 16777216, isUnsigned: true)
!60 = !DIEnumerator(name: "_Align1Shl25", value: 33554432, isUnsigned: true)
!61 = !DIEnumerator(name: "_Align1Shl26", value: 67108864, isUnsigned: true)
!62 = !DIEnumerator(name: "_Align1Shl27", value: 134217728, isUnsigned: true)
!63 = !DIEnumerator(name: "_Align1Shl28", value: 268435456, isUnsigned: true)
!64 = !DIEnumerator(name: "_Align1Shl29", value: 536870912, isUnsigned: true)
!65 = !DIEnumerator(name: "_Align1Shl30", value: 1073741824, isUnsigned: true)
!66 = !DIEnumerator(name: "_Align1Shl31", value: 2147483648, isUnsigned: true)
!67 = !DIEnumerator(name: "_Align1Shl32", value: 4294967296, isUnsigned: true)
!68 = !DIEnumerator(name: "_Align1Shl33", value: 8589934592, isUnsigned: true)
!69 = !DIEnumerator(name: "_Align1Shl34", value: 17179869184, isUnsigned: true)
!70 = !DIEnumerator(name: "_Align1Shl35", value: 34359738368, isUnsigned: true)
!71 = !DIEnumerator(name: "_Align1Shl36", value: 68719476736, isUnsigned: true)
!72 = !DIEnumerator(name: "_Align1Shl37", value: 137438953472, isUnsigned: true)
!73 = !DIEnumerator(name: "_Align1Shl38", value: 274877906944, isUnsigned: true)
!74 = !DIEnumerator(name: "_Align1Shl39", value: 549755813888, isUnsigned: true)
!75 = !DIEnumerator(name: "_Align1Shl40", value: 1099511627776, isUnsigned: true)
!76 = !DIEnumerator(name: "_Align1Shl41", value: 2199023255552, isUnsigned: true)
!77 = !DIEnumerator(name: "_Align1Shl42", value: 4398046511104, isUnsigned: true)
!78 = !DIEnumerator(name: "_Align1Shl43", value: 8796093022208, isUnsigned: true)
!79 = !DIEnumerator(name: "_Align1Shl44", value: 17592186044416, isUnsigned: true)
!80 = !DIEnumerator(name: "_Align1Shl45", value: 35184372088832, isUnsigned: true)
!81 = !DIEnumerator(name: "_Align1Shl46", value: 70368744177664, isUnsigned: true)
!82 = !DIEnumerator(name: "_Align1Shl47", value: 140737488355328, isUnsigned: true)
!83 = !DIEnumerator(name: "_Align1Shl48", value: 281474976710656, isUnsigned: true)
!84 = !DIEnumerator(name: "_Align1Shl49", value: 562949953421312, isUnsigned: true)
!85 = !DIEnumerator(name: "_Align1Shl50", value: 1125899906842624, isUnsigned: true)
!86 = !DIEnumerator(name: "_Align1Shl51", value: 2251799813685248, isUnsigned: true)
!87 = !DIEnumerator(name: "_Align1Shl52", value: 4503599627370496, isUnsigned: true)
!88 = !DIEnumerator(name: "_Align1Shl53", value: 9007199254740992, isUnsigned: true)
!89 = !DIEnumerator(name: "_Align1Shl54", value: 18014398509481984, isUnsigned: true)
!90 = !DIEnumerator(name: "_Align1Shl55", value: 36028797018963968, isUnsigned: true)
!91 = !DIEnumerator(name: "_Align1Shl56", value: 72057594037927936, isUnsigned: true)
!92 = !DIEnumerator(name: "_Align1Shl57", value: 144115188075855872, isUnsigned: true)
!93 = !DIEnumerator(name: "_Align1Shl58", value: 288230376151711744, isUnsigned: true)
!94 = !DIEnumerator(name: "_Align1Shl59", value: 576460752303423488, isUnsigned: true)
!95 = !DIEnumerator(name: "_Align1Shl60", value: 1152921504606846976, isUnsigned: true)
!96 = !DIEnumerator(name: "_Align1Shl61", value: 2305843009213693952, isUnsigned: true)
!97 = !DIEnumerator(name: "_Align1Shl62", value: 4611686018427387904, isUnsigned: true)
!98 = !DIEnumerator(name: "_Align1Shl63", value: 9223372036854775808, isUnsigned: true)
!99 = !{!0}
!100 = distinct !DICompileUnit(language: DW_LANG_C11, file: !101, producer: "Debian clang version 16.0.6 (15~deb12u1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false, nameTableKind: None)
!101 = !DIFile(filename: "src/ffi.c", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "4bd7cf29f973b81c98988163c98b0845")
!102 = !{i32 8, !"PIC Level", i32 2}
!103 = !{i32 7, !"PIE Level", i32 2}
!104 = !{i32 2, !"RtLibUseGOT", i32 1}
!105 = !{i32 7, !"Dwarf Version", i32 5}
!106 = !{i32 2, !"Debug Info Version", i32 3}
!107 = !{i32 1, !"wchar_size", i32 4}
!108 = !{i32 7, !"uwtable", i32 2}
!109 = !{i32 7, !"frame-pointer", i32 2}
!110 = distinct !DISubprogram(name: "drop<alloc::boxed::Box<i32, alloc::alloc::Global>>", linkageName: "_ZN4core3mem4drop17ha79e0e6d7f264492E", scope: !112, file: !111, line: 987, type: !113, scopeLine: 987, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !119, retainedNodes: !117)
!111 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "649b5410b75659e664abe347c740dcc3")
!112 = !DINamespace(name: "mem", scope: !32)
!113 = !DISubroutineType(types: !114)
!114 = !{null, !115}
!115 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "alloc::boxed::Box<i32, alloc::alloc::Global>", baseType: !116, size: 64, align: 64, dwarfAddressSpace: 0)
!116 = !DIBasicType(name: "i32", size: 32, encoding: DW_ATE_signed)
!117 = !{!118}
!118 = !DILocalVariable(name: "_x", arg: 1, scope: !110, file: !111, line: 987, type: !115)
!119 = !{!120}
!120 = !DITemplateTypeParameter(name: "T", type: !115)
!121 = !DILocation(line: 987, column: 16, scope: !110)
!122 = !DILocation(line: 987, column: 24, scope: !110)
!123 = !DILocation(line: 987, column: 25, scope: !110)
!124 = distinct !DISubprogram(name: "drop_in_place<alloc::boxed::Box<i32, alloc::alloc::Global>>", linkageName: "_ZN4core3ptr49drop_in_place$LT$alloc..boxed..Box$LT$i32$GT$$GT$17h772a14cafd60759fE", scope: !31, file: !125, line: 497, type: !126, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !119, retainedNodes: !129)
!125 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "dfdd5a2e45dc68ca91fd8b633881a6d6")
!126 = !DISubroutineType(types: !127)
!127 = !{null, !128}
!128 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::boxed::Box<i32, alloc::alloc::Global>", baseType: !115, size: 64, align: 64, dwarfAddressSpace: 0)
!129 = !{!130}
!130 = !DILocalVariable(arg: 1, scope: !124, file: !125, line: 497, type: !128)
!131 = !DILocation(line: 497, column: 1, scope: !124)
!132 = distinct !DISubprogram(name: "drop<i32, alloc::alloc::Global>", linkageName: "_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h0b82efa5aff64059E", scope: !134, file: !133, line: 1227, type: !137, scopeLine: 1227, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !169, retainedNodes: !140)
!133 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/boxed.rs", directory: "", checksumkind: CSK_MD5, checksum: "220b829ed773aa995e7e1275cc5f1b0b")
!134 = !DINamespace(name: "{impl#8}", scope: !135)
!135 = !DINamespace(name: "boxed", scope: !136)
!136 = !DINamespace(name: "alloc", scope: null)
!137 = !DISubroutineType(types: !138)
!138 = !{null, !139}
!139 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::boxed::Box<i32, alloc::alloc::Global>", baseType: !115, size: 64, align: 64, dwarfAddressSpace: 0)
!140 = !{!141, !142, !158}
!141 = !DILocalVariable(name: "self", arg: 1, scope: !132, file: !133, line: 1227, type: !139)
!142 = !DILocalVariable(name: "ptr", scope: !143, file: !133, line: 1230, type: !144, align: 8)
!143 = distinct !DILexicalBlock(scope: !132, file: !133, line: 1230, column: 9)
!144 = !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<i32>", scope: !145, file: !2, size: 64, align: 64, elements: !146, templateParams: !153, identifier: "c222263e22048a972f7c18ab2c1d10f2")
!145 = !DINamespace(name: "unique", scope: !31)
!146 = !{!147, !155}
!147 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !144, file: !2, baseType: !148, size: 64, align: 64)
!148 = !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<i32>", scope: !149, file: !2, size: 64, align: 64, elements: !150, templateParams: !153, identifier: "8e222a0bc9027629c1cb3805649c2e9a")
!149 = !DINamespace(name: "non_null", scope: !31)
!150 = !{!151}
!151 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !148, file: !2, baseType: !152, size: 64, align: 64)
!152 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const i32", baseType: !116, size: 64, align: 64, dwarfAddressSpace: 0)
!153 = !{!154}
!154 = !DITemplateTypeParameter(name: "T", type: !116)
!155 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !144, file: !2, baseType: !156, align: 8)
!156 = !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<i32>", scope: !157, file: !2, align: 8, elements: !23, templateParams: !153, identifier: "90d0a5a9d0f1bceed755af52530aff68")
!157 = !DINamespace(name: "marker", scope: !32)
!158 = !DILocalVariable(name: "layout", scope: !159, file: !133, line: 1233, type: !160, align: 8)
!159 = distinct !DILexicalBlock(scope: !143, file: !133, line: 1233, column: 13)
!160 = !DICompositeType(tag: DW_TAG_structure_type, name: "Layout", scope: !161, file: !2, size: 128, align: 64, elements: !163, templateParams: !23, identifier: "e572e2d8e4a66b3b4c62801a14a42022")
!161 = !DINamespace(name: "layout", scope: !162)
!162 = !DINamespace(name: "alloc", scope: !32)
!163 = !{!164, !165}
!164 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !160, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!165 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !160, file: !2, baseType: !166, size: 64, align: 64)
!166 = !DICompositeType(tag: DW_TAG_structure_type, name: "Alignment", scope: !30, file: !2, size: 64, align: 64, elements: !167, templateParams: !23, identifier: "53e7465057f5059f4d4815ecaef0aed4")
!167 = !{!168}
!168 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !166, file: !2, baseType: !29, size: 64, align: 64)
!169 = !{!154, !170}
!170 = !DITemplateTypeParameter(name: "A", type: !171)
!171 = !DICompositeType(tag: DW_TAG_structure_type, name: "Global", scope: !172, file: !2, align: 8, elements: !23, identifier: "88df75db01bbb9c13c65e01a4721ecc")
!172 = !DINamespace(name: "alloc", scope: !136)
!173 = !DILocation(line: 1227, column: 13, scope: !132)
!174 = !DILocation(line: 1233, column: 17, scope: !159)
!175 = !DILocalVariable(name: "self", arg: 1, scope: !176, file: !177, line: 128, type: !183)
!176 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h2a2c8358a76f7578E", scope: !160, file: !177, line: 128, type: !178, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !23, declaration: !181, retainedNodes: !182)
!177 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/alloc/layout.rs", directory: "", checksumkind: CSK_MD5, checksum: "d613bdab018a93b8c272cd9c9695c075")
!178 = !DISubroutineType(types: !179)
!179 = !{!9, !180}
!180 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::alloc::layout::Layout", baseType: !160, size: 64, align: 64, dwarfAddressSpace: 0)
!181 = !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h2a2c8358a76f7578E", scope: !160, file: !177, line: 128, type: !178, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!182 = !{!175}
!183 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::alloc::layout::Layout", baseType: !160, size: 64, align: 64, dwarfAddressSpace: 0)
!184 = !DILocation(line: 128, column: 23, scope: !176, inlinedAt: !185)
!185 = !DILocation(line: 1234, column: 23, scope: !159)
!186 = !DILocalVariable(name: "self", arg: 1, scope: !187, file: !188, line: 325, type: !189)
!187 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h706fb62821433c20E", scope: !189, file: !188, line: 325, type: !196, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !194, declaration: !199, retainedNodes: !200)
!188 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/non_null.rs", directory: "", checksumkind: CSK_MD5, checksum: "40b742b4ed978e8adca19e7a6eff23dc")
!189 = !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<u8>", scope: !149, file: !2, size: 64, align: 64, elements: !190, templateParams: !194, identifier: "90e58bc23055dca9c3925004006e86")
!190 = !{!191}
!191 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !189, file: !2, baseType: !192, size: 64, align: 64)
!192 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const u8", baseType: !193, size: 64, align: 64, dwarfAddressSpace: 0)
!193 = !DIBasicType(name: "u8", size: 8, encoding: DW_ATE_unsigned)
!194 = !{!195}
!195 = !DITemplateTypeParameter(name: "T", type: !193)
!196 = !DISubroutineType(types: !197)
!197 = !{!198, !189}
!198 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut u8", baseType: !193, size: 64, align: 64, dwarfAddressSpace: 0)
!199 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h706fb62821433c20E", scope: !189, file: !188, line: 325, type: !196, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !194)
!200 = !{!186}
!201 = !DILocation(line: 325, column: 25, scope: !187, inlinedAt: !202)
!202 = !DILocation(line: 142, column: 60, scope: !203, inlinedAt: !217)
!203 = distinct !DISubprogram(name: "cast<i32, u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17h545eba449d75d7f7E", scope: !144, file: !204, line: 139, type: !205, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !213, declaration: !212, retainedNodes: !215)
!204 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/unique.rs", directory: "", checksumkind: CSK_MD5, checksum: "b03d94b280bcfecff8d78a47d618956e")
!205 = !DISubroutineType(types: !206)
!206 = !{!207, !144}
!207 = !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<u8>", scope: !145, file: !2, size: 64, align: 64, elements: !208, templateParams: !194, identifier: "9f4a21bc1f200edf4d7a824b1100c8dd")
!208 = !{!209, !210}
!209 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !207, file: !2, baseType: !189, size: 64, align: 64)
!210 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !207, file: !2, baseType: !211, align: 8)
!211 = !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<u8>", scope: !157, file: !2, align: 8, elements: !23, templateParams: !194, identifier: "74c925ef05305f202bb19a00dc87a715")
!212 = !DISubprogram(name: "cast<i32, u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17h545eba449d75d7f7E", scope: !144, file: !204, line: 139, type: !205, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !213)
!213 = !{!154, !214}
!214 = !DITemplateTypeParameter(name: "U", type: !193)
!215 = !{!216}
!216 = !DILocalVariable(name: "self", scope: !203, file: !204, line: 139, type: !144, align: 8)
!217 = !DILocation(line: 1235, column: 50, scope: !159)
!218 = !DILocalVariable(name: "unique", scope: !219, file: !188, line: 796, type: !207, align: 8)
!219 = distinct !DISubprogram(name: "from<u8>", linkageName: "_ZN119_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..unique..Unique$LT$T$GT$$GT$$GT$4from17h47f6197222a897c8E", scope: !220, file: !188, line: 796, type: !221, scopeLine: 796, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !194, retainedNodes: !223)
!220 = !DINamespace(name: "{impl#16}", scope: !149)
!221 = !DISubroutineType(types: !222)
!222 = !{!189, !207}
!223 = !{!218}
!224 = !DILocation(line: 796, column: 13, scope: !219, inlinedAt: !225)
!225 = !DILocation(line: 1235, column: 35, scope: !159)
!226 = !DILocalVariable(name: "self", scope: !227, file: !204, line: 106, type: !207, align: 8)
!227 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h7201d7aaa7a5ae8fE", scope: !207, file: !204, line: 106, type: !228, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !194, declaration: !230, retainedNodes: !231)
!228 = !DISubroutineType(types: !229)
!229 = !{!198, !207}
!230 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h7201d7aaa7a5ae8fE", scope: !207, file: !204, line: 106, type: !228, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !194)
!231 = !{!226}
!232 = !DILocation(line: 106, column: 25, scope: !227, inlinedAt: !233)
!233 = !DILocation(line: 799, column: 48, scope: !219, inlinedAt: !225)
!234 = !DILocalVariable(name: "self", arg: 1, scope: !235, file: !188, line: 325, type: !189)
!235 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h706fb62821433c20E", scope: !189, file: !188, line: 325, type: !196, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !194, declaration: !199, retainedNodes: !236)
!236 = !{!234}
!237 = !DILocation(line: 325, column: 25, scope: !235, inlinedAt: !238)
!238 = !DILocation(line: 107, column: 22, scope: !227, inlinedAt: !233)
!239 = !DILocation(line: 1230, column: 13, scope: !143)
!240 = !DILocalVariable(name: "self", scope: !241, file: !204, line: 106, type: !144, align: 8)
!241 = distinct !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h4108993b524788bdE", scope: !144, file: !204, line: 106, type: !242, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !153, declaration: !245, retainedNodes: !246)
!242 = !DISubroutineType(types: !243)
!243 = !{!244, !144}
!244 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut i32", baseType: !116, size: 64, align: 64, dwarfAddressSpace: 0)
!245 = !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h4108993b524788bdE", scope: !144, file: !204, line: 106, type: !242, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !153)
!246 = !{!240}
!247 = !DILocation(line: 106, column: 25, scope: !241, inlinedAt: !248)
!248 = !DILocation(line: 1233, column: 52, scope: !143)
!249 = !DILocation(line: 139, column: 26, scope: !203, inlinedAt: !217)
!250 = !DILocation(line: 1230, column: 19, scope: !132)
!251 = !DILocalVariable(name: "self", arg: 1, scope: !252, file: !188, line: 325, type: !148)
!252 = distinct !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17he0f2d88a7f2e0333E", scope: !148, file: !188, line: 325, type: !253, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !153, declaration: !255, retainedNodes: !256)
!253 = !DISubroutineType(types: !254)
!254 = !{!244, !148}
!255 = !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17he0f2d88a7f2e0333E", scope: !148, file: !188, line: 325, type: !253, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !153)
!256 = !{!251}
!257 = !DILocation(line: 325, column: 25, scope: !252, inlinedAt: !258)
!258 = !DILocation(line: 107, column: 22, scope: !241, inlinedAt: !248)
!259 = !DILocalVariable(name: "self", arg: 1, scope: !260, file: !188, line: 448, type: !148)
!260 = distinct !DISubprogram(name: "cast<i32, u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h0844521f81654fdfE", scope: !148, file: !188, line: 448, type: !261, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !213, declaration: !263, retainedNodes: !264)
!261 = !DISubroutineType(types: !262)
!262 = !{!189, !148}
!263 = !DISubprogram(name: "cast<i32, u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h0844521f81654fdfE", scope: !148, file: !188, line: 448, type: !261, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !213)
!264 = !{!259}
!265 = !DILocation(line: 448, column: 26, scope: !260, inlinedAt: !266)
!266 = !DILocation(line: 142, column: 53, scope: !203, inlinedAt: !217)
!267 = !DILocalVariable(name: "self", arg: 1, scope: !268, file: !188, line: 325, type: !148)
!268 = distinct !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17he0f2d88a7f2e0333E", scope: !148, file: !188, line: 325, type: !253, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !153, declaration: !255, retainedNodes: !269)
!269 = !{!267}
!270 = !DILocation(line: 325, column: 25, scope: !268, inlinedAt: !271)
!271 = !DILocation(line: 450, column: 46, scope: !260, inlinedAt: !266)
!272 = !DILocation(line: 1233, column: 48, scope: !143)
!273 = !DILocalVariable(name: "t", arg: 1, scope: !274, file: !177, line: 197, type: !152)
!274 = distinct !DISubprogram(name: "for_value_raw<i32>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17hb3a0d41b71457f5aE", scope: !160, file: !177, line: 197, type: !275, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !153, declaration: !277, retainedNodes: !278)
!275 = !DISubroutineType(types: !276)
!276 = !{!160, !152}
!277 = !DISubprogram(name: "for_value_raw<i32>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17hb3a0d41b71457f5aE", scope: !160, file: !177, line: 197, type: !275, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !153)
!278 = !{!273, !279, !281}
!279 = !DILocalVariable(name: "size", scope: !280, file: !177, line: 199, type: !9, align: 8)
!280 = distinct !DILexicalBlock(scope: !274, file: !177, line: 199, column: 9)
!281 = !DILocalVariable(name: "align", scope: !280, file: !177, line: 199, type: !9, align: 8)
!282 = !DILocation(line: 197, column: 50, scope: !274, inlinedAt: !283)
!283 = !DILocation(line: 1233, column: 26, scope: !143)
!284 = !DILocalVariable(name: "val", arg: 1, scope: !285, file: !111, line: 392, type: !152)
!285 = distinct !DISubprogram(name: "size_of_val_raw<i32>", linkageName: "_ZN4core3mem15size_of_val_raw17h227accbdb71e6ed6E", scope: !112, file: !111, line: 392, type: !286, scopeLine: 392, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !153, retainedNodes: !288)
!286 = !DISubroutineType(types: !287)
!287 = !{!9, !152}
!288 = !{!284}
!289 = !DILocation(line: 392, column: 48, scope: !285, inlinedAt: !290)
!290 = !DILocation(line: 199, column: 39, scope: !274, inlinedAt: !283)
!291 = !DILocalVariable(name: "val", arg: 1, scope: !292, file: !111, line: 534, type: !152)
!292 = distinct !DISubprogram(name: "align_of_val_raw<i32>", linkageName: "_ZN4core3mem16align_of_val_raw17hcf706cf0bcbdf8eeE", scope: !112, file: !111, line: 534, type: !286, scopeLine: 534, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !153, retainedNodes: !293)
!293 = !{!291}
!294 = !DILocation(line: 534, column: 49, scope: !292, inlinedAt: !295)
!295 = !DILocation(line: 199, column: 64, scope: !274, inlinedAt: !283)
!296 = !DILocation(line: 394, column: 14, scope: !285, inlinedAt: !290)
!297 = !DILocation(line: 536, column: 14, scope: !292, inlinedAt: !295)
!298 = !DILocation(line: 199, column: 38, scope: !274, inlinedAt: !283)
!299 = !DILocation(line: 199, column: 14, scope: !280, inlinedAt: !283)
!300 = !DILocalVariable(name: "size", arg: 1, scope: !301, file: !177, line: 118, type: !9)
!301 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17ha530b6d308a96593E", scope: !160, file: !177, line: 118, type: !302, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !23, declaration: !304, retainedNodes: !305)
!302 = !DISubroutineType(types: !303)
!303 = !{!160, !9, !9}
!304 = !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17ha530b6d308a96593E", scope: !160, file: !177, line: 118, type: !302, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!305 = !{!300, !306}
!306 = !DILocalVariable(name: "align", arg: 2, scope: !301, file: !177, line: 118, type: !9)
!307 = !DILocation(line: 118, column: 51, scope: !301, inlinedAt: !308)
!308 = !DILocation(line: 201, column: 18, scope: !280, inlinedAt: !283)
!309 = !DILocation(line: 199, column: 20, scope: !280, inlinedAt: !283)
!310 = !DILocation(line: 118, column: 64, scope: !301, inlinedAt: !308)
!311 = !DILocalVariable(name: "align", arg: 1, scope: !312, file: !313, line: 77, type: !9)
!312 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h9a7565b3f5732be7E", scope: !166, file: !313, line: 77, type: !314, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !23, declaration: !316, retainedNodes: !317)
!313 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/alignment.rs", directory: "", checksumkind: CSK_MD5, checksum: "09998dabf99f2d06bc79b524351f25b6")
!314 = !DISubroutineType(types: !315)
!315 = !{!166, !9}
!316 = !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h9a7565b3f5732be7E", scope: !166, file: !313, line: 77, type: !314, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!317 = !{!311}
!318 = !DILocation(line: 77, column: 39, scope: !312, inlinedAt: !319)
!319 = !DILocation(line: 120, column: 40, scope: !301, inlinedAt: !308)
!320 = !DILocalVariable(name: "align", arg: 1, scope: !321, file: !313, line: 80, type: !9)
!321 = !DILexicalBlockFile(scope: !322, file: !313, discriminator: 0)
!322 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !324, file: !323, line: 2507, type: !326, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !23, retainedNodes: !328)
!323 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/intrinsics.rs", directory: "", checksumkind: CSK_MD5, checksum: "7539ce1ad5cc4da50c7ebea7f944cff0")
!324 = !DINamespace(name: "new_unchecked", scope: !325)
!325 = !DINamespace(name: "{impl#0}", scope: !30)
!326 = !DISubroutineType(types: !327)
!327 = !{null, !9}
!328 = !{!320}
!329 = !DILocation(line: 80, column: 13, scope: !321, inlinedAt: !330)
!330 = !DILocation(line: 2519, column: 13, scope: !331, inlinedAt: !319)
!331 = !DILexicalBlockFile(scope: !312, file: !323, discriminator: 0)
!332 = !DILocalVariable(name: "self", arg: 1, scope: !333, file: !334, line: 1267, type: !9)
!333 = !DILexicalBlockFile(scope: !335, file: !334, discriminator: 0)
!334 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "485b7f1260dde1d93a4b675baf0b06e5")
!335 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !337, file: !336, line: 2169, type: !339, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !23, retainedNodes: !342)
!336 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/uint_macros.rs", directory: "", checksumkind: CSK_MD5, checksum: "9f9a8c2611080e433b531f707b01187e")
!337 = !DINamespace(name: "{impl#11}", scope: !338)
!338 = !DINamespace(name: "num", scope: !32)
!339 = !DISubroutineType(types: !340)
!340 = !{!341, !9}
!341 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!342 = !{!332}
!343 = !DILocation(line: 1267, column: 5, scope: !333, inlinedAt: !344)
!344 = !DILocation(line: 82, column: 41, scope: !321, inlinedAt: !330)
!345 = !DILocalVariable(name: "self", arg: 1, scope: !346, file: !334, line: 1267, type: !9)
!346 = !DILexicalBlockFile(scope: !347, file: !334, discriminator: 0)
!347 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !337, file: !336, line: 106, type: !348, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !23, retainedNodes: !351)
!348 = !DISubroutineType(types: !349)
!349 = !{!350, !9}
!350 = !DIBasicType(name: "u32", size: 32, encoding: DW_ATE_unsigned)
!351 = !{!345}
!352 = !DILocation(line: 1267, column: 5, scope: !346, inlinedAt: !353)
!353 = !DILocation(line: 2170, column: 18, scope: !335, inlinedAt: !344)
!354 = !DILocation(line: 120, column: 18, scope: !301, inlinedAt: !308)
!355 = !DILocation(line: 129, column: 9, scope: !176, inlinedAt: !185)
!356 = !DILocation(line: 1234, column: 16, scope: !159)
!357 = !DILocation(line: 1234, column: 13, scope: !159)
!358 = !DILocation(line: 450, column: 41, scope: !260, inlinedAt: !266)
!359 = !DILocalVariable(name: "ptr", arg: 1, scope: !360, file: !188, line: 197, type: !198)
!360 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hd2255ec2540f9369E", scope: !189, file: !188, line: 197, type: !361, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !194, declaration: !363, retainedNodes: !364)
!361 = !DISubroutineType(types: !362)
!362 = !{!189, !198}
!363 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hd2255ec2540f9369E", scope: !189, file: !188, line: 197, type: !361, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !194)
!364 = !{!359}
!365 = !DILocation(line: 197, column: 39, scope: !360, inlinedAt: !366)
!366 = !DILocation(line: 450, column: 18, scope: !260, inlinedAt: !266)
!367 = !DILocalVariable(name: "ptr", arg: 1, scope: !368, file: !188, line: 200, type: !198)
!368 = !DILexicalBlockFile(scope: !369, file: !188, discriminator: 0)
!369 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h19d16506beaf6f50E", scope: !370, file: !323, line: 2507, type: !372, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !194, retainedNodes: !374)
!370 = !DINamespace(name: "new_unchecked", scope: !371)
!371 = !DINamespace(name: "{impl#3}", scope: !149)
!372 = !DISubroutineType(types: !373)
!373 = !{null, !198}
!374 = !{!367}
!375 = !DILocation(line: 200, column: 13, scope: !368, inlinedAt: !376)
!376 = !DILocation(line: 2519, column: 13, scope: !377, inlinedAt: !366)
!377 = !DILexicalBlockFile(scope: !360, file: !323, discriminator: 0)
!378 = !DILocalVariable(name: "self", arg: 1, scope: !379, file: !380, line: 34, type: !198)
!379 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17heacc11daddd98f18E", scope: !381, file: !380, line: 34, type: !383, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !194, retainedNodes: !385)
!380 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mut_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "eda7c59918c57fd8d0dc6c8dafe7fdbe")
!381 = !DINamespace(name: "{impl#0}", scope: !382)
!382 = !DINamespace(name: "mut_ptr", scope: !31)
!383 = !DISubroutineType(types: !384)
!384 = !{!341, !198}
!385 = !{!378}
!386 = !DILocation(line: 34, column: 26, scope: !379, inlinedAt: !387)
!387 = !DILocation(line: 200, column: 138, scope: !368, inlinedAt: !376)
!388 = !DILocation(line: 201, column: 13, scope: !360, inlinedAt: !366)
!389 = !DILocation(line: 326, column: 9, scope: !187, inlinedAt: !202)
!390 = !DILocalVariable(name: "ptr", arg: 1, scope: !391, file: !204, line: 88, type: !198)
!391 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h7d1d50addb8c90f7E", scope: !207, file: !204, line: 88, type: !392, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !194, declaration: !394, retainedNodes: !395)
!392 = !DISubroutineType(types: !393)
!393 = !{!207, !198}
!394 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h7d1d50addb8c90f7E", scope: !207, file: !204, line: 88, type: !392, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !194)
!395 = !{!390}
!396 = !DILocation(line: 88, column: 39, scope: !391, inlinedAt: !397)
!397 = !DILocation(line: 142, column: 18, scope: !203, inlinedAt: !217)
!398 = !DILocalVariable(name: "ptr", arg: 1, scope: !399, file: !188, line: 197, type: !198)
!399 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hd2255ec2540f9369E", scope: !189, file: !188, line: 197, type: !361, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !194, declaration: !363, retainedNodes: !400)
!400 = !{!398}
!401 = !DILocation(line: 197, column: 39, scope: !399, inlinedAt: !402)
!402 = !DILocation(line: 90, column: 36, scope: !391, inlinedAt: !397)
!403 = !DILocalVariable(name: "ptr", arg: 1, scope: !404, file: !188, line: 200, type: !198)
!404 = !DILexicalBlockFile(scope: !405, file: !188, discriminator: 0)
!405 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h19d16506beaf6f50E", scope: !370, file: !323, line: 2507, type: !372, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !194, retainedNodes: !406)
!406 = !{!403}
!407 = !DILocation(line: 200, column: 13, scope: !404, inlinedAt: !408)
!408 = !DILocation(line: 2519, column: 13, scope: !409, inlinedAt: !402)
!409 = !DILexicalBlockFile(scope: !399, file: !323, discriminator: 0)
!410 = !DILocalVariable(name: "self", arg: 1, scope: !411, file: !380, line: 34, type: !198)
!411 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17heacc11daddd98f18E", scope: !381, file: !380, line: 34, type: !383, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !194, retainedNodes: !412)
!412 = !{!410}
!413 = !DILocation(line: 34, column: 26, scope: !411, inlinedAt: !414)
!414 = !DILocation(line: 200, column: 138, scope: !404, inlinedAt: !408)
!415 = !DILocation(line: 201, column: 13, scope: !399, inlinedAt: !402)
!416 = !DILocation(line: 326, column: 9, scope: !235, inlinedAt: !238)
!417 = !DILocalVariable(name: "ptr", arg: 1, scope: !418, file: !188, line: 197, type: !198)
!418 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hd2255ec2540f9369E", scope: !189, file: !188, line: 197, type: !361, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !194, declaration: !363, retainedNodes: !419)
!419 = !{!417}
!420 = !DILocation(line: 197, column: 39, scope: !418, inlinedAt: !421)
!421 = !DILocation(line: 799, column: 18, scope: !219, inlinedAt: !225)
!422 = !DILocalVariable(name: "ptr", arg: 1, scope: !423, file: !188, line: 200, type: !198)
!423 = !DILexicalBlockFile(scope: !424, file: !188, discriminator: 0)
!424 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h19d16506beaf6f50E", scope: !370, file: !323, line: 2507, type: !372, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !194, retainedNodes: !425)
!425 = !{!422}
!426 = !DILocation(line: 200, column: 13, scope: !423, inlinedAt: !427)
!427 = !DILocation(line: 2519, column: 13, scope: !428, inlinedAt: !421)
!428 = !DILexicalBlockFile(scope: !418, file: !323, discriminator: 0)
!429 = !DILocalVariable(name: "self", arg: 1, scope: !430, file: !380, line: 34, type: !198)
!430 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17heacc11daddd98f18E", scope: !381, file: !380, line: 34, type: !383, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !194, retainedNodes: !431)
!431 = !{!429}
!432 = !DILocation(line: 34, column: 26, scope: !430, inlinedAt: !433)
!433 = !DILocation(line: 200, column: 138, scope: !423, inlinedAt: !427)
!434 = !DILocation(line: 201, column: 13, scope: !418, inlinedAt: !421)
!435 = !DILocation(line: 1235, column: 17, scope: !159)
!436 = !{i64 1, i64 -9223372036854775807}
!437 = !DILocation(line: 1238, column: 6, scope: !132)
!438 = distinct !DISubprogram(name: "from_raw<i32>", linkageName: "_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17h60f4cf3bdd879242E", scope: !439, file: !133, line: 950, type: !440, scopeLine: 950, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !153, retainedNodes: !442)
!439 = !DINamespace(name: "{impl#6}", scope: !135)
!440 = !DISubroutineType(types: !441)
!441 = !{!115, !244}
!442 = !{!443}
!443 = !DILocalVariable(name: "raw", arg: 1, scope: !438, file: !133, line: 950, type: !244)
!444 = !DILocalVariable(name: "alloc", scope: !445, file: !133, line: 1006, type: !171, align: 1)
!445 = distinct !DISubprogram(name: "from_raw_in<i32, alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$11from_raw_in17h026065ee0b59c766E", scope: !446, file: !133, line: 1006, type: !447, scopeLine: 1006, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !169, retainedNodes: !449)
!446 = !DINamespace(name: "{impl#7}", scope: !135)
!447 = !DISubroutineType(types: !448)
!448 = !{!115, !244, !171}
!449 = !{!450, !444}
!450 = !DILocalVariable(name: "raw", arg: 1, scope: !445, file: !133, line: 1006, type: !244)
!451 = !DILocation(line: 1006, column: 50, scope: !445, inlinedAt: !452)
!452 = !DILocation(line: 951, column: 18, scope: !438)
!453 = !DILocation(line: 950, column: 28, scope: !438)
!454 = !DILocation(line: 1006, column: 37, scope: !445, inlinedAt: !452)
!455 = !DILocalVariable(name: "ptr", arg: 1, scope: !456, file: !204, line: 88, type: !244)
!456 = distinct !DISubprogram(name: "new_unchecked<i32>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17hf3e127b7ec055b2cE", scope: !144, file: !204, line: 88, type: !457, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !153, declaration: !459, retainedNodes: !460)
!457 = !DISubroutineType(types: !458)
!458 = !{!144, !244}
!459 = !DISubprogram(name: "new_unchecked<i32>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17hf3e127b7ec055b2cE", scope: !144, file: !204, line: 88, type: !457, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !153)
!460 = !{!455}
!461 = !DILocation(line: 88, column: 39, scope: !456, inlinedAt: !462)
!462 = !DILocation(line: 1007, column: 22, scope: !445, inlinedAt: !452)
!463 = !DILocalVariable(name: "ptr", arg: 1, scope: !464, file: !188, line: 197, type: !244)
!464 = distinct !DISubprogram(name: "new_unchecked<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h87e326dc6e2a9f20E", scope: !148, file: !188, line: 197, type: !465, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !153, declaration: !467, retainedNodes: !468)
!465 = !DISubroutineType(types: !466)
!466 = !{!148, !244}
!467 = !DISubprogram(name: "new_unchecked<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h87e326dc6e2a9f20E", scope: !148, file: !188, line: 197, type: !465, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !153)
!468 = !{!463}
!469 = !DILocation(line: 197, column: 39, scope: !464, inlinedAt: !470)
!470 = !DILocation(line: 90, column: 36, scope: !456, inlinedAt: !462)
!471 = !DILocalVariable(name: "ptr", arg: 1, scope: !472, file: !188, line: 200, type: !244)
!472 = !DILexicalBlockFile(scope: !473, file: !188, discriminator: 0)
!473 = distinct !DISubprogram(name: "runtime<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17hb65e327fcbcc9e79E", scope: !370, file: !323, line: 2507, type: !474, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !153, retainedNodes: !476)
!474 = !DISubroutineType(types: !475)
!475 = !{null, !244}
!476 = !{!471}
!477 = !DILocation(line: 200, column: 13, scope: !472, inlinedAt: !478)
!478 = !DILocation(line: 2519, column: 13, scope: !479, inlinedAt: !470)
!479 = !DILexicalBlockFile(scope: !464, file: !323, discriminator: 0)
!480 = !DILocalVariable(name: "self", arg: 1, scope: !481, file: !380, line: 34, type: !244)
!481 = distinct !DISubprogram(name: "is_null<i32>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17he5d8c17c1ca26560E", scope: !381, file: !380, line: 34, type: !482, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !153, retainedNodes: !484)
!482 = !DISubroutineType(types: !483)
!483 = !{!341, !244}
!484 = !{!480}
!485 = !DILocation(line: 34, column: 26, scope: !481, inlinedAt: !486)
!486 = !DILocation(line: 200, column: 138, scope: !472, inlinedAt: !478)
!487 = !DILocation(line: 201, column: 13, scope: !464, inlinedAt: !470)
!488 = !DILocation(line: 90, column: 18, scope: !456, inlinedAt: !462)
!489 = !DILocation(line: 1007, column: 9, scope: !445, inlinedAt: !452)
!490 = !DILocation(line: 952, column: 6, scope: !438)
!491 = !{i64 4}
!492 = distinct !DISubprogram(name: "into_raw<i32, alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17ha7ffcc9da159e6fcE", scope: !446, file: !133, line: 1051, type: !493, scopeLine: 1051, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !169, retainedNodes: !495)
!493 = !DISubroutineType(types: !494)
!494 = !{!244, !115}
!495 = !{!496}
!496 = !DILocalVariable(name: "b", arg: 1, scope: !492, file: !133, line: 1051, type: !115)
!497 = !DILocation(line: 1051, column: 21, scope: !492)
!498 = !DILocalVariable(name: "b", arg: 1, scope: !499, file: !133, line: 1103, type: !115)
!499 = distinct !DISubprogram(name: "into_raw_with_allocator<i32, alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$23into_raw_with_allocator17h2d0f14abf91b3b70E", scope: !446, file: !133, line: 1103, type: !500, scopeLine: 1103, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !169, retainedNodes: !506)
!500 = !DISubroutineType(types: !501)
!501 = !{!502, !115}
!502 = !DICompositeType(tag: DW_TAG_structure_type, name: "(*mut i32, alloc::alloc::Global)", file: !2, size: 64, align: 64, elements: !503, templateParams: !23, identifier: "ec4664abec96e0dff10657b0f0b55f7a")
!503 = !{!504, !505}
!504 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !502, file: !2, baseType: !244, size: 64, align: 64)
!505 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !502, file: !2, baseType: !171, align: 8, offset: 64)
!506 = !{!498, !507, !509}
!507 = !DILocalVariable(name: "leaked", scope: !508, file: !133, line: 1104, type: !144, align: 8)
!508 = distinct !DILexicalBlock(scope: !499, file: !133, line: 1104, column: 9)
!509 = !DILocalVariable(name: "alloc", scope: !508, file: !133, line: 1104, type: !171, align: 1)
!510 = !DILocation(line: 1103, column: 36, scope: !499, inlinedAt: !511)
!511 = !DILocation(line: 1052, column: 9, scope: !492)
!512 = !DILocalVariable(name: "b", arg: 1, scope: !513, file: !133, line: 1115, type: !115)
!513 = distinct !DISubprogram(name: "into_unique<i32, alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$11into_unique17hae805ad19d10bfd0E", scope: !446, file: !133, line: 1115, type: !514, scopeLine: 1115, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !169, retainedNodes: !520)
!514 = !DISubroutineType(types: !515)
!515 = !{!516, !115}
!516 = !DICompositeType(tag: DW_TAG_structure_type, name: "(core::ptr::unique::Unique<i32>, alloc::alloc::Global)", file: !2, size: 64, align: 64, elements: !517, templateParams: !23, identifier: "f8a35558a19551e51a928a2551cb91a6")
!517 = !{!518, !519}
!518 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !516, file: !2, baseType: !144, size: 64, align: 64)
!519 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !516, file: !2, baseType: !171, align: 8, offset: 64)
!520 = !{!512, !521}
!521 = !DILocalVariable(name: "alloc", scope: !522, file: !133, line: 1121, type: !171, align: 1)
!522 = distinct !DILexicalBlock(scope: !513, file: !133, line: 1121, column: 9)
!523 = !DILocation(line: 1115, column: 24, scope: !513, inlinedAt: !524)
!524 = !DILocation(line: 1104, column: 31, scope: !499, inlinedAt: !511)
!525 = !DILocalVariable(name: "src", scope: !526, file: !125, line: 1146, type: !533, align: 8)
!526 = distinct !DISubprogram(name: "read<alloc::alloc::Global>", linkageName: "_ZN4core3ptr4read17he9cf2fb44f0d8c60E", scope: !31, file: !125, line: 1146, type: !527, scopeLine: 1146, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !531, retainedNodes: !530)
!527 = !DISubroutineType(types: !528)
!528 = !{null, !529}
!529 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const alloc::alloc::Global", baseType: !171, size: 64, align: 64, dwarfAddressSpace: 0)
!530 = !{!525}
!531 = !{!532}
!532 = !DITemplateTypeParameter(name: "T", type: !171)
!533 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::alloc::Global", baseType: !171, size: 64, align: 64, dwarfAddressSpace: 0)
!534 = !DILocation(line: 1146, column: 29, scope: !526, inlinedAt: !535)
!535 = !DILocation(line: 1121, column: 30, scope: !513, inlinedAt: !524)
!536 = !DILocalVariable(name: "b", arg: 1, scope: !537, file: !133, line: 1174, type: !115)
!537 = distinct !DISubprogram(name: "leak<i32, alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$4leak17h1f02d5d478b0ca45E", scope: !446, file: !133, line: 1174, type: !538, scopeLine: 1174, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !169, retainedNodes: !541)
!538 = !DISubroutineType(types: !539)
!539 = !{!540, !115}
!540 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut i32", baseType: !116, size: 64, align: 64, dwarfAddressSpace: 0)
!541 = !{!536}
!542 = !DILocation(line: 1174, column: 21, scope: !537, inlinedAt: !543)
!543 = !DILocation(line: 1122, column: 23, scope: !522, inlinedAt: !524)
!544 = !DILocalVariable(name: "value", arg: 1, scope: !545, file: !546, line: 70, type: !115)
!545 = distinct !DISubprogram(name: "new<alloc::boxed::Box<i32, alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17h71877091d9c1537fE", scope: !547, file: !546, line: 70, type: !551, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !119, declaration: !553, retainedNodes: !554)
!546 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/manually_drop.rs", directory: "", checksumkind: CSK_MD5, checksum: "757172e61d55c773a9468e6d26f74706")
!547 = !DICompositeType(tag: DW_TAG_structure_type, name: "ManuallyDrop<alloc::boxed::Box<i32, alloc::alloc::Global>>", scope: !548, file: !2, size: 64, align: 64, elements: !549, templateParams: !119, identifier: "9661cb681c6e44777d7387ac1f3636")
!548 = !DINamespace(name: "manually_drop", scope: !112)
!549 = !{!550}
!550 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !547, file: !2, baseType: !115, size: 64, align: 64)
!551 = !DISubroutineType(types: !552)
!552 = !{!547, !115}
!553 = !DISubprogram(name: "new<alloc::boxed::Box<i32, alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17h71877091d9c1537fE", scope: !547, file: !546, line: 70, type: !551, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !119)
!554 = !{!544}
!555 = !DILocation(line: 70, column: 22, scope: !545, inlinedAt: !556)
!556 = !DILocation(line: 1178, column: 24, scope: !537, inlinedAt: !543)
!557 = !DILocation(line: 1104, column: 22, scope: !508, inlinedAt: !511)
!558 = !DILocation(line: 1121, column: 13, scope: !522, inlinedAt: !524)
!559 = !DILocalVariable(name: "self", arg: 1, scope: !560, file: !546, line: 152, type: !567)
!560 = distinct !DISubprogram(name: "deref<alloc::boxed::Box<i32, alloc::alloc::Global>>", linkageName: "_ZN91_$LT$core..mem..manually_drop..ManuallyDrop$LT$T$GT$$u20$as$u20$core..ops..deref..Deref$GT$5deref17h22b0eb43af82420bE", scope: !561, file: !546, line: 152, type: !562, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !119, retainedNodes: !566)
!561 = !DINamespace(name: "{impl#2}", scope: !548)
!562 = !DISubroutineType(types: !563)
!563 = !{!564, !565}
!564 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::boxed::Box<i32, alloc::alloc::Global>", baseType: !115, size: 64, align: 64, dwarfAddressSpace: 0)
!565 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<i32, alloc::alloc::Global>>", baseType: !547, size: 64, align: 64, dwarfAddressSpace: 0)
!566 = !{!559}
!567 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<i32, alloc::alloc::Global>>", baseType: !547, size: 64, align: 64, dwarfAddressSpace: 0)
!568 = !DILocation(line: 152, column: 14, scope: !560, inlinedAt: !556)
!569 = !DILocalVariable(name: "self", scope: !570, file: !204, line: 106, type: !144, align: 8)
!570 = distinct !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h4108993b524788bdE", scope: !144, file: !204, line: 106, type: !242, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !153, declaration: !245, retainedNodes: !571)
!571 = !{!569}
!572 = !DILocation(line: 106, column: 25, scope: !570, inlinedAt: !573)
!573 = !DILocation(line: 1178, column: 52, scope: !537, inlinedAt: !543)
!574 = !DILocation(line: 1104, column: 14, scope: !508, inlinedAt: !511)
!575 = !DILocalVariable(name: "pointer", arg: 1, scope: !576, file: !204, line: 194, type: !148)
!576 = distinct !DISubprogram(name: "from<i32>", linkageName: "_ZN119_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..non_null..NonNull$LT$T$GT$$GT$$GT$4from17hc4d0b294be708685E", scope: !577, file: !204, line: 194, type: !578, scopeLine: 194, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !153, retainedNodes: !580)
!577 = !DINamespace(name: "{impl#11}", scope: !145)
!578 = !DISubroutineType(types: !579)
!579 = !{!144, !148}
!580 = !{!575}
!581 = !DILocation(line: 194, column: 13, scope: !576, inlinedAt: !582)
!582 = !DILocation(line: 184, column: 9, scope: !583, inlinedAt: !589)
!583 = distinct !DISubprogram(name: "from<i32>", linkageName: "_ZN95_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17h625b1768071257fcE", scope: !584, file: !204, line: 183, type: !585, scopeLine: 183, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !153, retainedNodes: !587)
!584 = !DINamespace(name: "{impl#10}", scope: !145)
!585 = !DISubroutineType(types: !586)
!586 = !{!144, !540}
!587 = !{!588}
!588 = !DILocalVariable(name: "reference", arg: 1, scope: !583, file: !204, line: 183, type: !244)
!589 = !DILocation(line: 1122, column: 10, scope: !522, inlinedAt: !524)
!590 = !DILocalVariable(name: "self", scope: !591, file: !204, line: 106, type: !144, align: 8)
!591 = distinct !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h4108993b524788bdE", scope: !144, file: !204, line: 106, type: !242, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !153, declaration: !245, retainedNodes: !592)
!592 = !{!590}
!593 = !DILocation(line: 106, column: 25, scope: !591, inlinedAt: !594)
!594 = !DILocation(line: 1105, column: 17, scope: !508, inlinedAt: !511)
!595 = !DILocalVariable(name: "self", arg: 1, scope: !596, file: !188, line: 325, type: !148)
!596 = distinct !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17he0f2d88a7f2e0333E", scope: !148, file: !188, line: 325, type: !253, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !153, declaration: !255, retainedNodes: !597)
!597 = !{!595}
!598 = !DILocation(line: 325, column: 25, scope: !596, inlinedAt: !599)
!599 = !DILocation(line: 107, column: 22, scope: !591, inlinedAt: !594)
!600 = !DILocation(line: 71, column: 9, scope: !545, inlinedAt: !556)
!601 = !DILocalVariable(name: "self", arg: 1, scope: !602, file: !188, line: 325, type: !148)
!602 = distinct !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17he0f2d88a7f2e0333E", scope: !148, file: !188, line: 325, type: !253, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !153, declaration: !255, retainedNodes: !603)
!603 = !{!601}
!604 = !DILocation(line: 325, column: 25, scope: !602, inlinedAt: !605)
!605 = !DILocation(line: 107, column: 22, scope: !570, inlinedAt: !573)
!606 = !DILocation(line: 326, column: 9, scope: !602, inlinedAt: !605)
!607 = !DILocation(line: 183, column: 13, scope: !583, inlinedAt: !589)
!608 = !DILocalVariable(name: "reference", arg: 1, scope: !609, file: !188, line: 809, type: !244)
!609 = distinct !DISubprogram(name: "from<i32>", linkageName: "_ZN98_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17h70098c9dc2ee62f8E", scope: !610, file: !188, line: 809, type: !611, scopeLine: 809, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !153, retainedNodes: !613)
!610 = !DINamespace(name: "{impl#17}", scope: !149)
!611 = !DISubroutineType(types: !612)
!612 = !{!148, !540}
!613 = !{!608}
!614 = !DILocation(line: 809, column: 13, scope: !609, inlinedAt: !615)
!615 = !DILocation(line: 184, column: 20, scope: !583, inlinedAt: !589)
!616 = !DILocation(line: 811, column: 18, scope: !609, inlinedAt: !615)
!617 = !DILocation(line: 326, column: 9, scope: !596, inlinedAt: !599)
!618 = !DILocation(line: 1105, column: 9, scope: !508, inlinedAt: !511)
!619 = !DILocation(line: 1053, column: 6, scope: !492)
!620 = distinct !DISubprogram(name: "main", linkageName: "_ZN17uaf_df_mail_lillo4main17h4176784ef8447810E", scope: !622, file: !621, line: 3, type: !21, scopeLine: 3, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !26, templateParams: !23, retainedNodes: !623)
!621 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "2be001c90fe6ae8c802d427e37a8342b")
!622 = !DINamespace(name: "uaf_df_mail_lillo", scope: null)
!623 = !{!624, !626, !628, !630, !632, !634, !636}
!624 = !DILocalVariable(name: "a", scope: !625, file: !621, line: 4, type: !115, align: 8)
!625 = distinct !DILexicalBlock(scope: !620, file: !621, line: 4, column: 7)
!626 = !DILocalVariable(name: "p", scope: !627, file: !621, line: 5, type: !244, align: 8)
!627 = distinct !DILexicalBlock(scope: !625, file: !621, line: 5, column: 7)
!628 = !DILocalVariable(name: "v", scope: !629, file: !621, line: 9, type: !116, align: 4)
!629 = distinct !DILexicalBlock(scope: !627, file: !621, line: 9, column: 20)
!630 = !DILocalVariable(name: "b", scope: !631, file: !621, line: 11, type: !115, align: 8)
!631 = distinct !DILexicalBlock(scope: !627, file: !621, line: 11, column: 11)
!632 = !DILocalVariable(name: "c", scope: !633, file: !621, line: 15, type: !115, align: 8)
!633 = distinct !DILexicalBlock(scope: !627, file: !621, line: 15, column: 7)
!634 = !DILocalVariable(name: "d", scope: !635, file: !621, line: 18, type: !115, align: 8)
!635 = distinct !DILexicalBlock(scope: !633, file: !621, line: 18, column: 7)
!636 = !DILocalVariable(name: "q", scope: !637, file: !621, line: 19, type: !244, align: 8)
!637 = distinct !DILexicalBlock(scope: !635, file: !621, line: 19, column: 7)
!638 = !DILocation(line: 4, column: 15, scope: !620)
!639 = !DILocalVariable(name: "x", arg: 1, scope: !640, file: !133, line: 215, type: !116)
!640 = distinct !DISubprogram(name: "new<i32>", linkageName: "_ZN5alloc5boxed12Box$LT$T$GT$3new17h5d2c84a7647011e9E", scope: !641, file: !133, line: 215, type: !642, scopeLine: 215, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !153, retainedNodes: !644)
!641 = !DINamespace(name: "{impl#0}", scope: !135)
!642 = !DISubroutineType(types: !643)
!643 = !{!115, !116}
!644 = !{!639}
!645 = !DILocation(line: 215, column: 16, scope: !640, inlinedAt: !646)
!646 = distinct !DILocation(line: 4, column: 15, scope: !620)
!647 = !DILocation(line: 217, column: 9, scope: !640, inlinedAt: !646)
!648 = !DILocation(line: 215, column: 5, scope: !640, inlinedAt: !646)
!649 = !DILocation(line: 217, column: 18, scope: !640, inlinedAt: !646)
!650 = !DILocation(line: 4, column: 11, scope: !625)
!651 = !DILocation(line: 5, column: 15, scope: !625)
!652 = !DILocation(line: 5, column: 11, scope: !627)
!653 = !DILocation(line: 7, column: 10, scope: !627)
!654 = !DILocation(line: 11, column: 28, scope: !627)
!655 = !DILocation(line: 11, column: 15, scope: !631)
!656 = !DILocation(line: 12, column: 11, scope: !631)
!657 = !DILocation(line: 8, column: 20, scope: !627)
!658 = !DILocation(line: 9, column: 28, scope: !627)
!659 = !DILocation(line: 15, column: 24, scope: !627)
!660 = !DILocation(line: 15, column: 11, scope: !633)
!661 = !DILocation(line: 16, column: 7, scope: !633)
!662 = !DILocation(line: 215, column: 16, scope: !640, inlinedAt: !663)
!663 = distinct !DILocation(line: 18, column: 15, scope: !633)
!664 = !DILocation(line: 217, column: 9, scope: !640, inlinedAt: !663)
!665 = !DILocation(line: 215, column: 5, scope: !640, inlinedAt: !663)
!666 = !DILocation(line: 217, column: 18, scope: !640, inlinedAt: !663)
!667 = !DILocation(line: 18, column: 15, scope: !633)
!668 = !DILocation(line: 18, column: 11, scope: !635)
!669 = !DILocation(line: 19, column: 15, scope: !635)
!670 = !DILocation(line: 19, column: 11, scope: !637)
!671 = !DILocation(line: 20, column: 4, scope: !620)
!672 = !DILocation(line: 9, column: 24, scope: !629)
!673 = !DILocation(line: 7, column: 7, scope: !627)
!674 = distinct !DISubprogram(name: "c_free", scope: !101, file: !101, line: 3, type: !675, scopeLine: 3, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !23)
!675 = !DISubroutineType(types: !676)
!676 = !{null, !677}
!677 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !678, size: 64)
!678 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!679 = !DILocalVariable(name: "first", arg: 1, scope: !674, file: !101, line: 3, type: !677)
!680 = !DILocation(line: 0, scope: !674)
!681 = !DILocation(line: 4, column: 5, scope: !674)
!682 = !DILocation(line: 5, column: 1, scope: !674)
