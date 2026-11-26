; ModuleID = 'rusty-main-module'
source_filename = "rusty-main-module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"std::sys::common::thread_local::fast_local::Key<core::cell::Cell<(u64, u64)>>" = type { %"std::sys::common::thread_local::lazy::LazyKeyInner<core::cell::Cell<(u64, u64)>>", i8, [7 x i8] }
%"std::sys::common::thread_local::lazy::LazyKeyInner<core::cell::Cell<(u64, u64)>>" = type { %"core::cell::UnsafeCell<core::option::Option<core::cell::Cell<(u64, u64)>>>" }
%"core::cell::UnsafeCell<core::option::Option<core::cell::Cell<(u64, u64)>>>" = type { %"core::option::Option<core::cell::Cell<(u64, u64)>>" }
%"core::option::Option<core::cell::Cell<(u64, u64)>>" = type { i64, [2 x i64] }
%"core::sync::atomic::AtomicUsize" = type { i64 }
%"core::fmt::Arguments<'_>" = type { { ptr, i64 }, { ptr, i64 }, { ptr, i64 } }
%"core::marker::PhantomData<core::option::Option<&std::thread::scoped::ScopeData>>" = type {}
%"core::ptr::metadata::PtrRepr<[u8]>" = type { [2 x i64] }
%"alloc::vec::Vec<u8>" = type { { ptr, i64 }, i64 }
%"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>" = type { [1 x i64], i64, [1 x i64] }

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
@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hd9322f8964fe4f0aE", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17heca530c21045d596E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h047de0dd854ff48bE", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h047de0dd854ff48bE" }>, align 8, !dbg !0
@vtable.1 = private constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr28drop_in_place$LT$$RF$i32$GT$17h3172983f4e3f974dE", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17hffd40903ef6ca936E" }>, align 8, !dbg !24
@alloc_91c7fa63c3cfeaa3c795652d5cf060e4.1 = private unnamed_addr constant <{ [12 x i8] }> <{ [12 x i8] c"invalid args" }>, align 1
@alloc_560206a49c61adca6f3f0639a12632eb.2 = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_91c7fa63c3cfeaa3c795652d5cf060e4.1, [8 x i8] c"\0C\00\00\00\00\00\00\00" }>, align 8
@alloc_513570631223a12912d85da2bec3b15a.3 = private unnamed_addr constant <{}> zeroinitializer, align 8
@alloc_33f8616dbd09cdbee3a04bcce5733bbd.4 = private unnamed_addr constant <{ [75 x i8] }> <{ [75 x i8] c"/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/fmt/mod.rs" }>, align 1
@alloc_9045ad2aab67df252f84709a62d3063f.5 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_33f8616dbd09cdbee3a04bcce5733bbd.4, [16 x i8] c"K\00\00\00\00\00\00\005\01\00\00\0D\00\00\00" }>, align 8
@alloc_49a1e817e911805af64bbc7efb390101.6 = private unnamed_addr constant <{ [1 x i8] }> <{ [1 x i8] c"\0A" }>, align 1
@alloc_4ed11f17954caf7854f80f02ae34907e.7 = private unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_513570631223a12912d85da2bec3b15a.3, [8 x i8] zeroinitializer, ptr @alloc_49a1e817e911805af64bbc7efb390101.6, [8 x i8] c"\01\00\00\00\00\00\00\00" }>, align 8
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local align 8 ptr @_ZN3std11collections4hash3map11RandomState3new4KEYS7__getit17h6323cbaf41a7d759E(ptr align 8) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #1

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #2

; Function Attrs: cold noinline noreturn nounwind nonlazybind uwtable
declare void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() unnamed_addr #3

; Function Attrs: nonlazybind uwtable
declare void @"_ZN4core3ptr42drop_in_place$LT$std..io..error..Error$GT$17h1a1f039b2d98e036E"(ptr align 8) unnamed_addr #1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @__global__dealloc_rusty(ptr align 1, ptr, i64, i64) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare void @"_ZN4core3ptr92drop_in_place$LT$std..io..Write..write_fmt..Adapter$LT$std..sys..unix..stdio..Stderr$GT$$GT$17hb0850e010d7947d8E"(ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN80_$LT$std..io..Write..write_fmt..Adapter$LT$T$GT$$u20$as$u20$core..fmt..Write$GT$9write_str17h506df0c344f35d25E"(ptr align 8, ptr align 1, i64) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_ZN4core3fmt5Write10write_char17hd7da66f509080aedE(ptr align 8, i32) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_ZN4core3fmt5Write9write_fmt17hf82cb8ce7bf9f424E(ptr align 8, ptr align 8) unnamed_addr #1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr104drop_in_place$LT$$RF$mut$u20$std..io..Write..write_fmt..Adapter$LT$std..sys..unix..stdio..Stderr$GT$$GT$17h19395f6d98074ddeE"(ptr align 8) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN50_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$9write_str17h05d8d486cd61f04bE"(ptr align 8, ptr align 1, i64) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN50_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$10write_char17hd72f415aeac933c6E"(ptr align 8, i32) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN50_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$9write_fmt17ha46185d75998022fE"(ptr align 8, ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare void @"_ZN4core3ptr91drop_in_place$LT$alloc..boxed..Box$LT$dyn$u20$core..any..Any$u2b$core..marker..Send$GT$$GT$17hdf5237c0e8b2b97dE"(ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare void @"_ZN4core3ptr76drop_in_place$LT$std..io..Write..write_fmt..Adapter$LT$std..fs..File$GT$$GT$17h564dded9033e55c5E"(ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN80_$LT$std..io..Write..write_fmt..Adapter$LT$T$GT$$u20$as$u20$core..fmt..Write$GT$9write_str17h8dbd2a32a32b6d8fE"(ptr align 8, ptr align 1, i64) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_ZN4core3fmt5Write10write_char17hd85289f1b501ae67E(ptr align 8, i32) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_ZN4core3fmt5Write9write_fmt17hd1487a5e970220d6E(ptr align 8, ptr align 8) unnamed_addr #1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr88drop_in_place$LT$$RF$mut$u20$std..io..Write..write_fmt..Adapter$LT$std..fs..File$GT$$GT$17h7dafdd1e6ac65979E"(ptr align 8) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN50_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$9write_str17hc91522923a37c801E"(ptr align 8, ptr align 1, i64) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN50_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$10write_char17h6724db407222d3a7E"(ptr align 8, i32) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN50_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$9write_fmt17h8680b3ac49cb2b1eE"(ptr align 8, ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare void @"_ZN4core3ptr145drop_in_place$LT$std..thread..Builder..spawn_unchecked_$LT$cc..spawn..$u7b$$u7b$closure$u7d$$u7d$$C$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hf30e72a5f9659da8E"(ptr align 8) unnamed_addr #1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hb487727425e50bc3E"(ptr) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare void @_ZN3std2io5stdio6_print17hf964adb1e4cac88cE(ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN58_$LT$std..io..error..Error$u20$as$u20$core..fmt..Debug$GT$3fmt17h8a8322dbd30d4b1eE"(ptr align 8, ptr align 8) unnamed_addr #1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr77drop_in_place$LT$std..panicking..begin_panic..PanicPayload$LT$$RF$str$GT$$GT$17ha070313326088dd9E"(ptr align 8) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare { ptr, ptr } @"_ZN91_$LT$std..panicking..begin_panic..PanicPayload$LT$A$GT$$u20$as$u20$core..panic..BoxMeUp$GT$8take_box17hd0a2f67c4cbd9518E"(ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare { ptr, ptr } @"_ZN91_$LT$std..panicking..begin_panic..PanicPayload$LT$A$GT$$u20$as$u20$core..panic..BoxMeUp$GT$3get17h12f8b08a30ccb478E"(ptr align 8) unnamed_addr #1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr28drop_in_place$LT$$RF$str$GT$17h865a468ec7e7c029E"(ptr align 8) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare i128 @"_ZN36_$LT$T$u20$as$u20$core..any..Any$GT$7type_id17h459d73b077f0b560E"(ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare void @"_ZN4core3ptr42drop_in_place$LT$alloc..string..String$GT$17h3e59e13fcf99300fE"(ptr align 8) unnamed_addr #1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local zeroext i1 @"_ZN58_$LT$alloc..string..String$u20$as$u20$core..fmt..Write$GT$9write_str17h232658c58ed90a4bE"(ptr align 8, ptr align 1, i64) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local zeroext i1 @"_ZN58_$LT$alloc..string..String$u20$as$u20$core..fmt..Write$GT$10write_char17hd24dfc5abef2dcedE"(ptr align 8, i32) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_ZN4core3fmt5Write9write_fmt17hc4c5ca194b227cf0E(ptr align 8, ptr align 8) unnamed_addr #1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr54drop_in_place$LT$$RF$mut$u20$alloc..string..String$GT$17h0b60401374ac7bd4E"(ptr align 8) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN50_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$9write_str17h5b5bd2b56428bf67E"(ptr align 8, ptr align 1, i64) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN50_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$10write_char17he04f5d557cdab85bE"(ptr align 8, i32) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN50_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write$GT$9write_fmt17h5fac5e6d970ed8eaE"(ptr align 8, ptr align 8) unnamed_addr #1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr46drop_in_place$LT$$RF$alloc..string..String$GT$17h88a74b788d537230E"(ptr align 8) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17he0ac0a6d4a0642ceE"(ptr align 8, ptr align 8) unnamed_addr #1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr51drop_in_place$LT$$RF$std..ffi..os_str..OsString$GT$17h9b4a72eb225c317bE"(ptr align 8) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17h34543778541cf204E"(ptr align 8, ptr align 8) unnamed_addr #1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr29drop_in_place$LT$$RF$bool$GT$17hf357cb2ac6ec3438E"(ptr align 8) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17h1aaecbed244b3e2cE"(ptr align 8, ptr align 8) unnamed_addr #1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local zeroext i1 @"_ZN41_$LT$bool$u20$as$u20$core..fmt..Debug$GT$3fmt17h7d772c402b120b87E"(ptr align 1, ptr align 8) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr74drop_in_place$LT$$RF$core..option..Option$LT$alloc..string..String$GT$$GT$17hb9dfc21d71001c14E"(ptr align 8) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17h855ef391caed6adcE"(ptr align 8, ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN66_$LT$core..option..Option$LT$T$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17h884f4ab55f536fddE"(ptr align 8, ptr align 8) unnamed_addr #1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr106drop_in_place$LT$$RF$$LP$alloc..string..String$C$core..option..Option$LT$alloc..string..String$GT$$RP$$GT$17h702f65487fff2d03E"(ptr align 8) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17h16149e97fbb7cbb1E"(ptr align 8, ptr align 8) unnamed_addr #1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr88drop_in_place$LT$$RF$$LP$std..ffi..os_str..OsString$C$std..ffi..os_str..OsString$RP$$GT$17h412338f4306d9faaE"(ptr align 8) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17h141b6e8b74282dd2E"(ptr align 8, ptr align 8) unnamed_addr #1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr43drop_in_place$LT$$RF$std..path..PathBuf$GT$17h4fe890980469e901E"(ptr align 8) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17hf4521acbb770eaa3E"(ptr align 8, ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN55_$LT$std..path..PathBuf$u20$as$u20$core..fmt..Debug$GT$3fmt17hf2a34cadd3801255E"(ptr align 8, ptr align 8) unnamed_addr #1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr52drop_in_place$LT$std..thread..local..AccessError$GT$17h53ae110f4b69ee8aE"(ptr align 1) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN68_$LT$std..thread..local..AccessError$u20$as$u20$core..fmt..Debug$GT$3fmt17hda943b29dd2fc323E"(ptr align 1, ptr align 8) unnamed_addr #1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr37drop_in_place$LT$core..fmt..Error$GT$17hbf9a60b8036c9f7dE"(ptr align 1) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN53_$LT$core..fmt..Error$u20$as$u20$core..fmt..Debug$GT$3fmt17ha74bef7099f03da9E"(ptr align 1, ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare void @"_ZN4core3ptr48drop_in_place$LT$alloc..ffi..c_str..NulError$GT$17h33372f4b9159e14fE"(ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN64_$LT$alloc..ffi..c_str..NulError$u20$as$u20$core..fmt..Debug$GT$3fmt17hfa3fe58b0da03993E"(ptr align 8, ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare void @"_ZN4core3ptr189drop_in_place$LT$std..sync..poison..PoisonError$LT$std..sync..mutex..MutexGuard$LT$std..collections..hash..map..HashMap$LT$alloc..string..String$C$std..ffi..os_str..OsString$GT$$GT$$GT$$GT$17hf3ebbd5c16013348E"(ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN76_$LT$std..sync..poison..PoisonError$LT$T$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17hacf5df0751da60b0E"(ptr align 8, ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN67_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17h7f58b430da25e8c0E"(ptr align 8, ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare void @"_ZN4core3ptr39drop_in_place$LT$std..env..VarError$GT$17h433663f9e7d85113E"(ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN55_$LT$std..env..VarError$u20$as$u20$core..fmt..Debug$GT$3fmt17h64b75bc4596f3324E"(ptr align 8, ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare void @"_ZN4core3ptr167drop_in_place$LT$std..sync..poison..PoisonError$LT$std..sync..mutex..MutexGuard$LT$std..collections..hash..map..HashMap$LT$alloc..string..String$C$bool$GT$$GT$$GT$$GT$17hb667d2bf76e65c80E"(ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN76_$LT$std..sync..poison..PoisonError$LT$T$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17h3eaa5eb1e0b8f2c0E"(ptr align 8, ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare void @"_ZN4core3ptr212drop_in_place$LT$std..sync..poison..PoisonError$LT$std..sync..mutex..MutexGuard$LT$std..collections..hash..map..HashMap$LT$alloc..string..String$C$core..option..Option$LT$alloc..string..String$GT$$GT$$GT$$GT$$GT$17hbd92a206d157a20dE"(ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN76_$LT$std..sync..poison..PoisonError$LT$T$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17h78abaee8be0d35bbE"(ptr align 8, ptr align 8) unnamed_addr #1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr58drop_in_place$LT$$RF$core..option..Option$LT$usize$GT$$GT$17hd89f57a613dcab0dE"(ptr align 8) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17h52d0d837bc5abc96E"(ptr align 8, ptr align 8) unnamed_addr #1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr30drop_in_place$LT$$RF$usize$GT$17h09914d65a688549cE"(ptr align 8) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17hda322ca8d60cc87fE"(ptr align 8, ptr align 8) unnamed_addr #1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr119drop_in_place$LT$$RF$std..collections..hash..map..HashMap$LT$alloc..string..String$C$std..ffi..os_str..OsString$GT$$GT$17h0fce56de8f9cb8a1E"(ptr align 8) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17hf813d1a7d7c9ccd1E"(ptr align 8, ptr align 8) unnamed_addr #1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr113drop_in_place$LT$$LT$std..sync..mutex..Mutex$LT$T$GT$$u20$as$u20$core..fmt..Debug$GT$..fmt..LockedPlaceholder$GT$17he3048dde98f63725E"(ptr align 1) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN129_$LT$$LT$std..sync..mutex..Mutex$LT$T$GT$$u20$as$u20$core..fmt..Debug$GT$..fmt..LockedPlaceholder$u20$as$u20$core..fmt..Debug$GT$3fmt17hf70f4326df8a3539E"(ptr align 1, ptr align 8) unnamed_addr #1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr25drop_in_place$LT$bool$GT$17h561e182466416a16E"(ptr align 1) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr97drop_in_place$LT$$RF$std..collections..hash..map..HashMap$LT$alloc..string..String$C$bool$GT$$GT$17h268dad37fc13935aE"(ptr align 8) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17h8affa63f587a28f7E"(ptr align 8, ptr align 8) unnamed_addr #1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr142drop_in_place$LT$$RF$std..collections..hash..map..HashMap$LT$alloc..string..String$C$core..option..Option$LT$alloc..string..String$GT$$GT$$GT$17ha19941005e96b228E"(ptr align 8) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17h31a08cef6488de6fE"(ptr align 8, ptr align 8) unnamed_addr #1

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
declare void @"_ZN4core3ptr62drop_in_place$LT$alloc..vec..Vec$LT$std..path..PathBuf$GT$$GT$17h97ab7e649091d897E"(ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN65_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17h13f558dc195ab03aE"(ptr align 8, ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare void @"_ZN4core3ptr39drop_in_place$LT$std..path..PathBuf$GT$17h1a85e686d84d1345E"(ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare void @"_ZN4core3ptr125drop_in_place$LT$alloc..vec..Vec$LT$$LP$alloc..string..String$C$core..option..Option$LT$alloc..string..String$GT$$RP$$GT$$GT$17had5910e81652ace6E"(ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN65_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17h20b53a0ba786862aE"(ptr align 8, ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare void @"_ZN4core3ptr70drop_in_place$LT$core..option..Option$LT$alloc..string..String$GT$$GT$17h916a0b4ae23c5cdeE"(ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare void @"_ZN4core3ptr65drop_in_place$LT$alloc..vec..Vec$LT$alloc..string..String$GT$$GT$17h22ec367109d17d31E"(ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN65_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17h8a708350fdd38a34E"(ptr align 8, ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare void @"_ZN4core3ptr148drop_in_place$LT$alloc..sync..Arc$LT$std..sync..mutex..Mutex$LT$std..collections..hash..map..HashMap$LT$alloc..string..String$C$bool$GT$$GT$$GT$$GT$17h99c6b4e7837eda97E"(ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN66_$LT$alloc..sync..Arc$LT$T$C$A$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17hee49546b20bd069dE"(ptr align 8, ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare void @"_ZN4core3ptr98drop_in_place$LT$core..option..Option$LT$core..option..Option$LT$alloc..string..String$GT$$GT$$GT$17hbbfafa913ce30b90E"(ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN66_$LT$core..option..Option$LT$T$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17h4eecbb79db4fffb2E"(ptr align 8, ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare void @"_ZN4core3ptr67drop_in_place$LT$core..option..Option$LT$std..path..PathBuf$GT$$GT$17h9a95261384633586E"(ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN66_$LT$core..option..Option$LT$T$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17h4da3433758b8aa80E"(ptr align 8, ptr align 8) unnamed_addr #1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr53drop_in_place$LT$core..option..Option$LT$bool$GT$$GT$17h2f9ee5c587431055E"(ptr align 1) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN66_$LT$core..option..Option$LT$T$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17hd49222c2d48666c3E"(ptr align 1, ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare void @"_ZN4core3ptr107drop_in_place$LT$alloc..vec..Vec$LT$$LP$std..ffi..os_str..OsString$C$std..ffi..os_str..OsString$RP$$GT$$GT$17hd3f2a8cc51eb178aE"(ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN65_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17hae60a0e9d28b2ffaE"(ptr align 8, ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare void @"_ZN4core3ptr193drop_in_place$LT$alloc..sync..Arc$LT$std..sync..mutex..Mutex$LT$std..collections..hash..map..HashMap$LT$alloc..string..String$C$core..option..Option$LT$alloc..string..String$GT$$GT$$GT$$GT$$GT$17h586d486f6c392a25E"(ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN66_$LT$alloc..sync..Arc$LT$T$C$A$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17h009a03e919aca4eeE"(ptr align 8, ptr align 8) unnamed_addr #1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr174drop_in_place$LT$$RF$alloc..sync..Arc$LT$std..sync..mutex..Mutex$LT$std..collections..hash..map..HashMap$LT$alloc..string..String$C$std..ffi..os_str..OsString$GT$$GT$$GT$$GT$17he7cf7eea0fdce521E"(ptr align 8) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17h6051e7c627f6596aE"(ptr align 8, ptr align 8) unnamed_addr #1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr34drop_in_place$LT$cc..ErrorKind$GT$17h5487877008ec8adaE"(ptr align 1) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN50_$LT$cc..ErrorKind$u20$as$u20$core..fmt..Debug$GT$3fmt17h196fc7dc9ff929cdE"(ptr align 1, ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare void @"_ZN4core3ptr70drop_in_place$LT$alloc..vec..Vec$LT$std..ffi..os_str..OsString$GT$$GT$17h00635f865ff31d76E"(ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN65_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17h66301f1f0e212f75E"(ptr align 8, ptr align 8) unnamed_addr #1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr35drop_in_place$LT$cc..ToolFamily$GT$17h1e2c4d4a32d9b938E"(ptr align 1) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN51_$LT$cc..ToolFamily$u20$as$u20$core..fmt..Debug$GT$3fmt17h27f8bddf30693d21E"(ptr align 1, ptr align 8) unnamed_addr #1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr74drop_in_place$LT$$RF$alloc..vec..Vec$LT$std..ffi..os_str..OsString$GT$$GT$17h7f5a1a55ab30ccadE"(ptr align 8) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17h458185bd3c02bf34E"(ptr align 8, ptr align 8) unnamed_addr #1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hd9322f8964fe4f0aE"(ptr align 8) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17heca530c21045d596E"(ptr) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h047de0dd854ff48bE"(ptr align 8) unnamed_addr #0

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #4

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr28drop_in_place$LT$$RF$i32$GT$17h3172983f4e3f974dE"(ptr align 8) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare dso_local zeroext i1 @"_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17hffd40903ef6ca936E"(ptr align 8, ptr align 8) unnamed_addr #1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @_ZN4core3fmt9Arguments6new_v117haba8379addf07b51E(ptr sret(%"core::fmt::Arguments<'_>") align 8, ptr align 8, i64, ptr align 8, i64) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr47drop_in_place$LT$alloc..vec..Vec$LT$i32$GT$$GT$17h62826df5e650e34fE"(ptr align 8 %_1) unnamed_addr #1 personality ptr @rust_eh_personality !dbg !137 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !173, metadata !DIExpression()), !dbg !176
  invoke void @"_ZN70_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h4da24070d15ed6aaE"(ptr align 8 %_1)
          to label %bb4 unwind label %cleanup, !dbg !176

bb3:                                              ; preds = %cleanup
  invoke void @"_ZN4core3ptr54drop_in_place$LT$alloc..raw_vec..RawVec$LT$i32$GT$$GT$17h56a085711fb3952eE"(ptr align 8 %_1) #7
          to label %bb1 unwind label %terminate, !dbg !176

cleanup:                                          ; preds = %start
  %1 = landingpad { ptr, i32 }
          cleanup
  %2 = extractvalue { ptr, i32 } %1, 0
  %3 = extractvalue { ptr, i32 } %1, 1
  %4 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 0
  store ptr %2, ptr %4, align 8
  %5 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1
  store i32 %3, ptr %5, align 8
  br label %bb3

bb4:                                              ; preds = %start
  call void @"_ZN4core3ptr54drop_in_place$LT$alloc..raw_vec..RawVec$LT$i32$GT$$GT$17h56a085711fb3952eE"(ptr align 8 %_1), !dbg !176
  ret void, !dbg !176

terminate:                                        ; preds = %bb3
  %6 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %7 = extractvalue { ptr, i32 } %6, 0
  %8 = extractvalue { ptr, i32 } %6, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #8, !dbg !176
  unreachable, !dbg !176

bb1:                                              ; preds = %bb3
  %9 = load ptr, ptr %0, align 8, !dbg !176, !noundef !23
  %10 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !176
  %11 = load i32, ptr %10, align 8, !dbg !176, !noundef !23
  %12 = insertvalue { ptr, i32 } poison, ptr %9, 0, !dbg !176
  %13 = insertvalue { ptr, i32 } %12, i32 %11, 1, !dbg !176
  resume { ptr, i32 } %13, !dbg !176
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN70_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h4da24070d15ed6aaE"(ptr align 8 %self) unnamed_addr #1 !dbg !177 {
start:
  %data_address.dbg.spill = alloca ptr, align 8
  %len.dbg.spill = alloca i64, align 8
  %data.dbg.spill = alloca ptr, align 8
  %self.dbg.spill3 = alloca ptr, align 8
  %self.dbg.spill1 = alloca %"core::marker::PhantomData<core::option::Option<&std::thread::scoped::ScopeData>>", align 1
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  %_10 = alloca { ptr, i64 }, align 8
  %_9 = alloca %"core::ptr::metadata::PtrRepr<[u8]>", align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !184, metadata !DIExpression()), !dbg !185
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !186, metadata !DIExpression()), !dbg !193
  %0 = load ptr, ptr %self.dbg.spill, align 8, !nonnull !23, !align !195, !noundef !23
  store ptr %0, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !196, metadata !DIExpression()), !dbg !205
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill1, metadata !207, metadata !DIExpression()), !dbg !214
  %self2 = load ptr, ptr %self, align 8, !dbg !216, !nonnull !23, !noundef !23
  store ptr %self2, ptr %self.dbg.spill3, align 8, !dbg !216
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !207, metadata !DIExpression()), !dbg !214
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !217, metadata !DIExpression()), !dbg !224
  store ptr %self2, ptr %data.dbg.spill, align 8, !dbg !226
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !227, metadata !DIExpression()), !dbg !238
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !240, metadata !DIExpression()), !dbg !251
  %1 = getelementptr inbounds %"alloc::vec::Vec<u8>", ptr %self, i32 0, i32 1, !dbg !253
  %len = load i64, ptr %1, align 8, !dbg !253, !noundef !23
  store i64 %len, ptr %len.dbg.spill, align 8, !dbg !253
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !237, metadata !DIExpression()), !dbg !254
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !255, metadata !DIExpression()), !dbg !263
  store ptr %self2, ptr %data_address.dbg.spill, align 8, !dbg !265
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill, metadata !262, metadata !DIExpression()), !dbg !266
  store ptr %self2, ptr %_10, align 8, !dbg !267
  %2 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 1, !dbg !267
  store i64 %len, ptr %2, align 8, !dbg !267
  %3 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 0, !dbg !268
  %4 = load ptr, ptr %3, align 8, !dbg !268, !noundef !23
  %5 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 1, !dbg !268
  %6 = load i64, ptr %5, align 8, !dbg !268, !noundef !23
  %7 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 0, !dbg !268
  store ptr %4, ptr %7, align 8, !dbg !268
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 1, !dbg !268
  store i64 %6, ptr %8, align 8, !dbg !268
  %9 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 0, !dbg !268
  %_2.0 = load ptr, ptr %9, align 8, !dbg !268, !noundef !23
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 1, !dbg !268
  %_2.1 = load i64, ptr %10, align 8, !dbg !268, !noundef !23
  ret void, !dbg !269
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr54drop_in_place$LT$alloc..raw_vec..RawVec$LT$i32$GT$$GT$17h56a085711fb3952eE"(ptr align 8 %_1) unnamed_addr #1 !dbg !270 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !274, metadata !DIExpression()), !dbg !277
  call void @"_ZN77_$LT$alloc..raw_vec..RawVec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hf4585a41b936d0c0E"(ptr align 8 %_1), !dbg !277
  ret void, !dbg !277
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN77_$LT$alloc..raw_vec..RawVec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hf4585a41b936d0c0E"(ptr align 8 %self) unnamed_addr #1 !dbg !278 {
start:
  %layout.dbg.spill = alloca { i64, i64 }, align 8
  %ptr.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  %_2 = alloca %"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !284, metadata !DIExpression()), !dbg !303
  call void @"_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17hd99dce8d4917dd11E"(ptr sret(%"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>") align 8 %_2, ptr align 8 %self), !dbg !304
  %0 = getelementptr inbounds %"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", ptr %_2, i32 0, i32 1, !dbg !305
  %1 = load i64, ptr %0, align 8, !dbg !305, !range !306, !noundef !23
  %2 = icmp eq i64 %1, 0, !dbg !305
  %_4 = select i1 %2, i64 0, i64 1, !dbg !305
  %3 = icmp eq i64 %_4, 1, !dbg !305
  br i1 %3, label %bb2, label %bb4, !dbg !305

bb2:                                              ; preds = %start
  %ptr = load ptr, ptr %_2, align 8, !dbg !307, !nonnull !23, !noundef !23
  store ptr %ptr, ptr %ptr.dbg.spill, align 8, !dbg !307
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !285, metadata !DIExpression()), !dbg !307
  %4 = getelementptr inbounds { ptr, { i64, i64 } }, ptr %_2, i32 0, i32 1, !dbg !308
  %5 = getelementptr inbounds { i64, i64 }, ptr %4, i32 0, i32 0, !dbg !308
  %layout.0 = load i64, ptr %5, align 8, !dbg !308, !range !309, !noundef !23
  %6 = getelementptr inbounds { i64, i64 }, ptr %4, i32 0, i32 1, !dbg !308
  %layout.1 = load i64, ptr %6, align 8, !dbg !308, !noundef !23
  %7 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0, !dbg !308
  store i64 %layout.0, ptr %7, align 8, !dbg !308
  %8 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1, !dbg !308
  store i64 %layout.1, ptr %8, align 8, !dbg !308
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !293, metadata !DIExpression()), !dbg !308
  call void @__global__dealloc_rusty(ptr align 1 %self, ptr %ptr, i64 %layout.0, i64 %layout.1), !dbg !310
  br label %bb4, !dbg !311

bb4:                                              ; preds = %bb2, %start
  ret void, !dbg !312
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17hd99dce8d4917dd11E"(ptr sret(%"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>") align 8 %_0, ptr align 8 %self) unnamed_addr #1 !dbg !313 {
start:
  %ptr.dbg.spill10 = alloca ptr, align 8
  %ptr.dbg.spill9 = alloca ptr, align 8
  %ptr.dbg.spill = alloca ptr, align 8
  %self.dbg.spill8 = alloca ptr, align 8
  %size.dbg.spill = alloca i64, align 8
  %rhs.dbg.spill = alloca i64, align 8
  %self.dbg.spill6 = alloca i64, align 8
  %align.dbg.spill = alloca i64, align 8
  %self.dbg.spill5 = alloca %"core::marker::PhantomData<core::option::Option<&std::thread::scoped::ScopeData>>", align 1
  %self.dbg.spill4 = alloca %"core::marker::PhantomData<core::option::Option<&std::thread::scoped::ScopeData>>", align 1
  %self.dbg.spill3 = alloca %"core::marker::PhantomData<core::option::Option<&std::thread::scoped::ScopeData>>", align 1
  %self.dbg.spill = alloca ptr, align 8
  %self2 = alloca ptr, align 8
  %self1 = alloca ptr, align 8
  %_11 = alloca ptr, align 8
  %_10 = alloca { ptr, { i64, i64 } }, align 8
  %layout = alloca { i64, i64 }, align 8
  %_2 = alloca i8, align 1
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !336, metadata !DIExpression()), !dbg !343
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !341, metadata !DIExpression()), !dbg !344
  call void @llvm.dbg.declare(metadata ptr %self1, metadata !345, metadata !DIExpression()), !dbg !352
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !368, metadata !DIExpression()), !dbg !379
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !381, metadata !DIExpression()), !dbg !385
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !387, metadata !DIExpression()), !dbg !393
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !395, metadata !DIExpression()), !dbg !398
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !387, metadata !DIExpression()), !dbg !393
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill4, metadata !368, metadata !DIExpression()), !dbg !379
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill4, metadata !381, metadata !DIExpression()), !dbg !385
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill5, metadata !366, metadata !DIExpression()), !dbg !400
  br i1 false, label %bb1, label %bb2, !dbg !401

bb2:                                              ; preds = %start
  %0 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !402
  %_4 = load i64, ptr %0, align 8, !dbg !402, !noundef !23
  %_3 = icmp eq i64 %_4, 0, !dbg !402
  %1 = zext i1 %_3 to i8, !dbg !401
  store i8 %1, ptr %_2, align 1, !dbg !401
  br label %bb3, !dbg !401

bb1:                                              ; preds = %start
  store i8 1, ptr %_2, align 1, !dbg !401
  br label %bb3, !dbg !401

bb3:                                              ; preds = %bb1, %bb2
  %2 = load i8, ptr %_2, align 1, !dbg !401, !range !403, !noundef !23
  %3 = trunc i8 %2 to i1, !dbg !401
  br i1 %3, label %bb4, label %bb5, !dbg !401

bb5:                                              ; preds = %bb3
  store i64 4, ptr %align.dbg.spill, align 8, !dbg !404
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !337, metadata !DIExpression()), !dbg !411
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !412, metadata !DIExpression()), !dbg !420
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !422, metadata !DIExpression()), !dbg !429
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !431, metadata !DIExpression()), !dbg !440
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !443, metadata !DIExpression()), !dbg !454
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !456, metadata !DIExpression()), !dbg !463
  store i64 4, ptr %self.dbg.spill6, align 8, !dbg !465
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill6, metadata !468, metadata !DIExpression()), !dbg !475
  %4 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !477
  %rhs = load i64, ptr %4, align 8, !dbg !477, !noundef !23
  store i64 %rhs, ptr %rhs.dbg.spill, align 8, !dbg !477
  call void @llvm.dbg.declare(metadata ptr %rhs.dbg.spill, metadata !474, metadata !DIExpression()), !dbg !475
  %size = mul nuw i64 4, %rhs, !dbg !475
  store i64 %size, ptr %size.dbg.spill, align 8, !dbg !475
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !339, metadata !DIExpression()), !dbg !478
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !419, metadata !DIExpression()), !dbg !479
  %5 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !480
  store i64 %size, ptr %5, align 8, !dbg !480
  store i64 4, ptr %layout, align 8, !dbg !480
  %self7 = load ptr, ptr %self, align 8, !dbg !481, !nonnull !23, !noundef !23
  store ptr %self7, ptr %self.dbg.spill8, align 8, !dbg !481
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !366, metadata !DIExpression()), !dbg !400
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !482, metadata !DIExpression()), !dbg !488
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !490, metadata !DIExpression()), !dbg !493
  store ptr %self7, ptr %ptr.dbg.spill, align 8, !dbg !495
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !496, metadata !DIExpression()), !dbg !502
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !504, metadata !DIExpression()), !dbg !512
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !515, metadata !DIExpression()), !dbg !520
  store ptr %self7, ptr %self1, align 8, !dbg !522
  %_20 = load ptr, ptr %self1, align 8, !dbg !523, !noundef !23
  store ptr %_20, ptr %ptr.dbg.spill9, align 8, !dbg !523
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !524, metadata !DIExpression()), !dbg !530
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !532, metadata !DIExpression()), !dbg !535
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !537, metadata !DIExpression()), !dbg !541
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !544, metadata !DIExpression()), !dbg !547
  store ptr %_20, ptr %self2, align 8, !dbg !549
  %_25 = load ptr, ptr %self2, align 8, !dbg !550, !noundef !23
  store ptr %_25, ptr %ptr.dbg.spill10, align 8, !dbg !550
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill10, metadata !551, metadata !DIExpression()), !dbg !554
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill10, metadata !556, metadata !DIExpression()), !dbg !560
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill10, metadata !563, metadata !DIExpression()), !dbg !566
  store ptr %_25, ptr %_11, align 8, !dbg !568
  %6 = load ptr, ptr %_11, align 8, !dbg !569, !nonnull !23, !noundef !23
  store ptr %6, ptr %_10, align 8, !dbg !569
  %7 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !569
  %8 = load i64, ptr %7, align 8, !dbg !569, !range !309, !noundef !23
  %9 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !569
  %10 = load i64, ptr %9, align 8, !dbg !569, !noundef !23
  %11 = getelementptr inbounds { ptr, { i64, i64 } }, ptr %_10, i32 0, i32 1, !dbg !569
  %12 = getelementptr inbounds { i64, i64 }, ptr %11, i32 0, i32 0, !dbg !569
  store i64 %8, ptr %12, align 8, !dbg !569
  %13 = getelementptr inbounds { i64, i64 }, ptr %11, i32 0, i32 1, !dbg !569
  store i64 %10, ptr %13, align 8, !dbg !569
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_10, i64 24, i1 false), !dbg !570
  br label %bb6, !dbg !571

bb4:                                              ; preds = %bb3
  %14 = getelementptr inbounds %"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", ptr %_0, i32 0, i32 1, !dbg !572
  store i64 0, ptr %14, align 8, !dbg !572
  br label %bb6, !dbg !571

bb6:                                              ; preds = %bb4, %bb5
  ret void, !dbg !573
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @"_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h20e51ee65feb3282E"(ptr %self) unnamed_addr #0 !dbg !574 {
start:
  %ptr.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !578, metadata !DIExpression()), !dbg !579
  store ptr %self, ptr %ptr.dbg.spill, align 8, !dbg !580
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !581, metadata !DIExpression()), !dbg !585
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !587, metadata !DIExpression()), !dbg !592
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !594, metadata !DIExpression()), !dbg !600
  %_3 = ptrtoint ptr %self to i64, !dbg !602
  %_0 = icmp eq i64 %_3, 0, !dbg !603
  ret i1 %_0, !dbg !604
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN5alloc3vec12Vec$LT$T$GT$14from_raw_parts17ha7ad16d55daf198aE"(ptr sret(%"alloc::vec::Vec<u8>") align 8 %_0, ptr %ptr, i64 %length, i64 %capacity) unnamed_addr #0 !dbg !605 {
start:
  %capacity.dbg.spill = alloca i64, align 8
  %length.dbg.spill = alloca i64, align 8
  %ptr.dbg.spill = alloca ptr, align 8
  %_6 = alloca ptr, align 8
  %_5 = alloca ptr, align 8
  %_4 = alloca { ptr, i64 }, align 8
  %alloc.dbg.spill1 = alloca %"core::marker::PhantomData<core::option::Option<&std::thread::scoped::ScopeData>>", align 1
  %alloc.dbg.spill = alloca %"core::marker::PhantomData<core::option::Option<&std::thread::scoped::ScopeData>>", align 1
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !613, metadata !DIExpression()), !dbg !622
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill1, metadata !624, metadata !DIExpression()), !dbg !632
  store ptr %ptr, ptr %ptr.dbg.spill, align 8, !dbg !632
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !610, metadata !DIExpression()), !dbg !634
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !619, metadata !DIExpression()), !dbg !635
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !630, metadata !DIExpression()), !dbg !636
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !637, metadata !DIExpression()), !dbg !643
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !645, metadata !DIExpression()), !dbg !651
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !653, metadata !DIExpression()), !dbg !659
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !662, metadata !DIExpression()), !dbg !665
  store i64 %length, ptr %length.dbg.spill, align 8, !dbg !632
  call void @llvm.dbg.declare(metadata ptr %length.dbg.spill, metadata !611, metadata !DIExpression()), !dbg !667
  call void @llvm.dbg.declare(metadata ptr %length.dbg.spill, metadata !620, metadata !DIExpression()), !dbg !668
  store i64 %capacity, ptr %capacity.dbg.spill, align 8, !dbg !632
  call void @llvm.dbg.declare(metadata ptr %capacity.dbg.spill, metadata !612, metadata !DIExpression()), !dbg !669
  call void @llvm.dbg.declare(metadata ptr %capacity.dbg.spill, metadata !621, metadata !DIExpression()), !dbg !670
  call void @llvm.dbg.declare(metadata ptr %capacity.dbg.spill, metadata !631, metadata !DIExpression()), !dbg !671
  store ptr %ptr, ptr %_6, align 8, !dbg !672
  %0 = load ptr, ptr %_6, align 8, !dbg !673, !nonnull !23, !noundef !23
  store ptr %0, ptr %_5, align 8, !dbg !673
  %1 = load ptr, ptr %_5, align 8, !dbg !674, !nonnull !23, !noundef !23
  store ptr %1, ptr %_4, align 8, !dbg !674
  %2 = getelementptr inbounds { ptr, i64 }, ptr %_4, i32 0, i32 1, !dbg !674
  store i64 %capacity, ptr %2, align 8, !dbg !674
  %3 = getelementptr inbounds { ptr, i64 }, ptr %_4, i32 0, i32 0, !dbg !675
  %4 = load ptr, ptr %3, align 8, !dbg !675, !nonnull !23, !noundef !23
  %5 = getelementptr inbounds { ptr, i64 }, ptr %_4, i32 0, i32 1, !dbg !675
  %6 = load i64, ptr %5, align 8, !dbg !675, !noundef !23
  %7 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !675
  store ptr %4, ptr %7, align 8, !dbg !675
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !675
  store i64 %6, ptr %8, align 8, !dbg !675
  %9 = getelementptr inbounds %"alloc::vec::Vec<u8>", ptr %_0, i32 0, i32 1, !dbg !675
  store i64 %length, ptr %9, align 8, !dbg !675
  ret void, !dbg !676
}

; Function Attrs: nonlazybind uwtable
declare dso_local zeroext i1 @"_ZN65_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17h92832e18201ba0d4E"(ptr align 8, ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
define internal void @_ZN35c_malloc_rust_vec_from_raw_parts_ub4main17hbe618e4440515d5eE() unnamed_addr #1 personality ptr @rust_eh_personality !dbg !677 {
start:
  %f.dbg.spill.i = alloca ptr, align 8
  %x.dbg.spill.i = alloca ptr, align 8
  %_0.i = alloca { ptr, ptr }, align 8
  %0 = alloca { ptr, i32 }, align 8
  %p.dbg.spill = alloca ptr, align 8
  %_11 = alloca [1 x { ptr, ptr }], align 8
  %_7 = alloca %"core::fmt::Arguments<'_>", align 8
  %v = alloca %"alloc::vec::Vec<u8>", align 8
  call void @llvm.dbg.declare(metadata ptr %v, metadata !683, metadata !DIExpression()), !dbg !685
  %p = call ptr @c_alloc_four_i32(), !dbg !686
  store ptr %p, ptr %p.dbg.spill, align 8, !dbg !686
  call void @llvm.dbg.declare(metadata ptr %p.dbg.spill, metadata !681, metadata !DIExpression()), !dbg !687
  %_2 = call zeroext i1 @"_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h20e51ee65feb3282E"(ptr %p), !dbg !688
  br i1 %_2, label %bb8, label %bb3, !dbg !688

bb3:                                              ; preds = %start
  call void @"_ZN5alloc3vec12Vec$LT$T$GT$14from_raw_parts17ha7ad16d55daf198aE"(ptr sret(%"alloc::vec::Vec<u8>") align 8 %v, ptr %p, i64 4, i64 4), !dbg !689
  store ptr %v, ptr %x.dbg.spill.i, align 8
  call void @llvm.dbg.declare(metadata ptr %x.dbg.spill.i, metadata !690, metadata !DIExpression()), !dbg !759
  call void @llvm.dbg.declare(metadata ptr %x.dbg.spill.i, metadata !761, metadata !DIExpression()), !dbg !771
  store ptr @"_ZN65_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17h92832e18201ba0d4E", ptr %f.dbg.spill.i, align 8, !dbg !773
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill.i, metadata !770, metadata !DIExpression()), !dbg !774
  store ptr %v, ptr %_0.i, align 8, !dbg !775
  %1 = getelementptr inbounds { ptr, ptr }, ptr %_0.i, i32 0, i32 1, !dbg !775
  store ptr @"_ZN65_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17h92832e18201ba0d4E", ptr %1, align 8, !dbg !775
  %2 = load ptr, ptr %_0.i, align 8, !dbg !776, !nonnull !23, !align !777, !noundef !23
  %3 = getelementptr inbounds { ptr, ptr }, ptr %_0.i, i32 0, i32 1, !dbg !776
  %4 = load ptr, ptr %3, align 8, !dbg !776, !nonnull !23, !noundef !23
  %5 = insertvalue { ptr, ptr } poison, ptr %2, 0, !dbg !776
  %6 = insertvalue { ptr, ptr } %5, ptr %4, 1, !dbg !776
  br label %bb5, !dbg !776

bb8:                                              ; preds = %bb7, %start
  ret void, !dbg !778

bb9:                                              ; preds = %cleanup
  invoke void @"_ZN4core3ptr47drop_in_place$LT$alloc..vec..Vec$LT$i32$GT$$GT$17h62826df5e650e34fE"(ptr align 8 %v) #7
          to label %bb10 unwind label %terminate, !dbg !779

cleanup:                                          ; preds = %bb6, %bb5
  %7 = landingpad { ptr, i32 }
          cleanup
  %8 = extractvalue { ptr, i32 } %7, 0
  %9 = extractvalue { ptr, i32 } %7, 1
  %10 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 0
  store ptr %8, ptr %10, align 8
  %11 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1
  store i32 %9, ptr %11, align 8
  br label %bb9

bb5:                                              ; preds = %bb3
  %_12.0 = extractvalue { ptr, ptr } %6, 0, !dbg !780
  %_12.1 = extractvalue { ptr, ptr } %6, 1, !dbg !780
  %12 = getelementptr inbounds [1 x { ptr, ptr }], ptr %_11, i64 0, i64 0, !dbg !780
  %13 = getelementptr inbounds { ptr, ptr }, ptr %12, i32 0, i32 0, !dbg !780
  store ptr %_12.0, ptr %13, align 8, !dbg !780
  %14 = getelementptr inbounds { ptr, ptr }, ptr %12, i32 0, i32 1, !dbg !780
  store ptr %_12.1, ptr %14, align 8, !dbg !780
  invoke void @_ZN4core3fmt9Arguments6new_v117haba8379addf07b51E(ptr sret(%"core::fmt::Arguments<'_>") align 8 %_7, ptr align 8 @alloc_4ed11f17954caf7854f80f02ae34907e.7, i64 2, ptr align 8 %_11, i64 1)
          to label %bb6 unwind label %cleanup, !dbg !780

bb6:                                              ; preds = %bb5
  invoke void @_ZN3std2io5stdio6_print17hf964adb1e4cac88cE(ptr align 8 %_7)
          to label %bb7 unwind label %cleanup, !dbg !780

bb7:                                              ; preds = %bb6
  call void @"_ZN4core3ptr47drop_in_place$LT$alloc..vec..Vec$LT$i32$GT$$GT$17h62826df5e650e34fE"(ptr align 8 %v), !dbg !779
  br label %bb8, !dbg !779

terminate:                                        ; preds = %bb9
  %15 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %16 = extractvalue { ptr, i32 } %15, 0
  %17 = extractvalue { ptr, i32 } %15, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #8, !dbg !781
  unreachable, !dbg !781

bb10:                                             ; preds = %bb9
  %18 = load ptr, ptr %0, align 8, !dbg !781, !noundef !23
  %19 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !781
  %20 = load i32, ptr %19, align 8, !dbg !781, !noundef !23
  %21 = insertvalue { ptr, i32 } poison, ptr %18, 0, !dbg !781
  %22 = insertvalue { ptr, i32 } %21, i32 %20, 1, !dbg !781
  resume { ptr, i32 } %22, !dbg !781
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @c_alloc_four_i32() #5 !dbg !782 {
  %1 = call noalias ptr @malloc(i64 noundef 16) #9, !dbg !785
  call void @llvm.dbg.value(metadata ptr %1, metadata !786, metadata !DIExpression()), !dbg !787
  %2 = icmp ne ptr %1, null, !dbg !788
  br i1 %2, label %3, label %8, !dbg !790

3:                                                ; preds = %0
  %4 = getelementptr inbounds i32, ptr %1, i64 0, !dbg !791
  store i32 1, ptr %4, align 4, !dbg !793
  %5 = getelementptr inbounds i32, ptr %1, i64 1, !dbg !794
  store i32 2, ptr %5, align 4, !dbg !795
  %6 = getelementptr inbounds i32, ptr %1, i64 2, !dbg !796
  store i32 3, ptr %6, align 4, !dbg !797
  %7 = getelementptr inbounds i32, ptr %1, i64 3, !dbg !798
  store i32 4, ptr %7, align 4, !dbg !799
  br label %8, !dbg !800

8:                                                ; preds = %3, %0
  ret ptr %1, !dbg !801
}

; Function Attrs: nounwind allocsize(0)
declare noalias ptr @malloc(i64 noundef) #6

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.value(metadata, metadata, metadata) #4

attributes #0 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { cold noinline noreturn nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #4 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #5 = { noinline nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { nounwind allocsize(0) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { noinline }
attributes #8 = { noinline noreturn nounwind }
attributes #9 = { nounwind allocsize(0) }

!llvm.ident = !{!34, !34, !35}
!llvm.module.flags = !{!36, !37, !38, !39, !40, !41, !42, !43}
!llvm.dbg.cu = !{!44, !127}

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
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(name: "<&i32 as core::fmt::Debug>::{vtable}", scope: null, file: !2, type: !26, isLocal: true, isDefinition: true)
!26 = !DICompositeType(tag: DW_TAG_structure_type, name: "<&i32 as core::fmt::Debug>::{vtable_type}", file: !2, size: 256, align: 64, flags: DIFlagArtificial, elements: !27, vtableHolder: !32, templateParams: !23, identifier: "7cdcfc6e278883cc8b59bc3ab57dc71f")
!27 = !{!28, !29, !30, !31}
!28 = !DIDerivedType(tag: DW_TAG_member, name: "drop_in_place", scope: !26, file: !2, baseType: !6, size: 64, align: 64)
!29 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !26, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!30 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !26, file: !2, baseType: !9, size: 64, align: 64, offset: 128)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "__method3", scope: !26, file: !2, baseType: !6, size: 64, align: 64, offset: 192)
!32 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&i32", baseType: !33, size: 64, align: 64, dwarfAddressSpace: 0)
!33 = !DIBasicType(name: "i32", size: 32, encoding: DW_ATE_signed)
!34 = !{!"rustc version 1.73.0-nightly (0d95f9132 2023-07-26)"}
!35 = !{!"Debian clang version 16.0.6 (15~deb12u1)"}
!36 = !{i32 8, !"PIC Level", i32 2}
!37 = !{i32 2, !"RtLibUseGOT", i32 1}
!38 = !{i32 7, !"PIE Level", i32 2}
!39 = !{i32 7, !"Dwarf Version", i32 5}
!40 = !{i32 2, !"Debug Info Version", i32 3}
!41 = !{i32 1, !"wchar_size", i32 4}
!42 = !{i32 7, !"uwtable", i32 2}
!43 = !{i32 7, !"frame-pointer", i32 2}
!44 = distinct !DICompileUnit(language: DW_LANG_Rust, file: !45, producer: "clang LLVM (rustc version 1.73.0-nightly (0d95f9132 2023-07-26))", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !46, globals: !126, splitDebugInlining: false)
!45 = !DIFile(filename: "src/main.rs/@/cqkciyxd5ipf2f2", directory: "/tmp/project")
!46 = !{!47, !57}
!47 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "Alignment", scope: !48, file: !2, baseType: !51, size: 8, align: 8, flags: DIFlagEnumClass, elements: !52)
!48 = !DINamespace(name: "rt", scope: !49)
!49 = !DINamespace(name: "fmt", scope: !50)
!50 = !DINamespace(name: "core", scope: null)
!51 = !DIBasicType(name: "u8", size: 8, encoding: DW_ATE_unsigned)
!52 = !{!53, !54, !55, !56}
!53 = !DIEnumerator(name: "Left", value: 0, isUnsigned: true)
!54 = !DIEnumerator(name: "Right", value: 1, isUnsigned: true)
!55 = !DIEnumerator(name: "Center", value: 2, isUnsigned: true)
!56 = !DIEnumerator(name: "Unknown", value: 3, isUnsigned: true)
!57 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "AlignmentEnum64", scope: !58, file: !2, baseType: !60, size: 64, align: 64, flags: DIFlagEnumClass, elements: !61)
!58 = !DINamespace(name: "alignment", scope: !59)
!59 = !DINamespace(name: "ptr", scope: !50)
!60 = !DIBasicType(name: "u64", size: 64, encoding: DW_ATE_unsigned)
!61 = !{!62, !63, !64, !65, !66, !67, !68, !69, !70, !71, !72, !73, !74, !75, !76, !77, !78, !79, !80, !81, !82, !83, !84, !85, !86, !87, !88, !89, !90, !91, !92, !93, !94, !95, !96, !97, !98, !99, !100, !101, !102, !103, !104, !105, !106, !107, !108, !109, !110, !111, !112, !113, !114, !115, !116, !117, !118, !119, !120, !121, !122, !123, !124, !125}
!62 = !DIEnumerator(name: "_Align1Shl0", value: 1, isUnsigned: true)
!63 = !DIEnumerator(name: "_Align1Shl1", value: 2, isUnsigned: true)
!64 = !DIEnumerator(name: "_Align1Shl2", value: 4, isUnsigned: true)
!65 = !DIEnumerator(name: "_Align1Shl3", value: 8, isUnsigned: true)
!66 = !DIEnumerator(name: "_Align1Shl4", value: 16, isUnsigned: true)
!67 = !DIEnumerator(name: "_Align1Shl5", value: 32, isUnsigned: true)
!68 = !DIEnumerator(name: "_Align1Shl6", value: 64, isUnsigned: true)
!69 = !DIEnumerator(name: "_Align1Shl7", value: 128, isUnsigned: true)
!70 = !DIEnumerator(name: "_Align1Shl8", value: 256, isUnsigned: true)
!71 = !DIEnumerator(name: "_Align1Shl9", value: 512, isUnsigned: true)
!72 = !DIEnumerator(name: "_Align1Shl10", value: 1024, isUnsigned: true)
!73 = !DIEnumerator(name: "_Align1Shl11", value: 2048, isUnsigned: true)
!74 = !DIEnumerator(name: "_Align1Shl12", value: 4096, isUnsigned: true)
!75 = !DIEnumerator(name: "_Align1Shl13", value: 8192, isUnsigned: true)
!76 = !DIEnumerator(name: "_Align1Shl14", value: 16384, isUnsigned: true)
!77 = !DIEnumerator(name: "_Align1Shl15", value: 32768, isUnsigned: true)
!78 = !DIEnumerator(name: "_Align1Shl16", value: 65536, isUnsigned: true)
!79 = !DIEnumerator(name: "_Align1Shl17", value: 131072, isUnsigned: true)
!80 = !DIEnumerator(name: "_Align1Shl18", value: 262144, isUnsigned: true)
!81 = !DIEnumerator(name: "_Align1Shl19", value: 524288, isUnsigned: true)
!82 = !DIEnumerator(name: "_Align1Shl20", value: 1048576, isUnsigned: true)
!83 = !DIEnumerator(name: "_Align1Shl21", value: 2097152, isUnsigned: true)
!84 = !DIEnumerator(name: "_Align1Shl22", value: 4194304, isUnsigned: true)
!85 = !DIEnumerator(name: "_Align1Shl23", value: 8388608, isUnsigned: true)
!86 = !DIEnumerator(name: "_Align1Shl24", value: 16777216, isUnsigned: true)
!87 = !DIEnumerator(name: "_Align1Shl25", value: 33554432, isUnsigned: true)
!88 = !DIEnumerator(name: "_Align1Shl26", value: 67108864, isUnsigned: true)
!89 = !DIEnumerator(name: "_Align1Shl27", value: 134217728, isUnsigned: true)
!90 = !DIEnumerator(name: "_Align1Shl28", value: 268435456, isUnsigned: true)
!91 = !DIEnumerator(name: "_Align1Shl29", value: 536870912, isUnsigned: true)
!92 = !DIEnumerator(name: "_Align1Shl30", value: 1073741824, isUnsigned: true)
!93 = !DIEnumerator(name: "_Align1Shl31", value: 2147483648, isUnsigned: true)
!94 = !DIEnumerator(name: "_Align1Shl32", value: 4294967296, isUnsigned: true)
!95 = !DIEnumerator(name: "_Align1Shl33", value: 8589934592, isUnsigned: true)
!96 = !DIEnumerator(name: "_Align1Shl34", value: 17179869184, isUnsigned: true)
!97 = !DIEnumerator(name: "_Align1Shl35", value: 34359738368, isUnsigned: true)
!98 = !DIEnumerator(name: "_Align1Shl36", value: 68719476736, isUnsigned: true)
!99 = !DIEnumerator(name: "_Align1Shl37", value: 137438953472, isUnsigned: true)
!100 = !DIEnumerator(name: "_Align1Shl38", value: 274877906944, isUnsigned: true)
!101 = !DIEnumerator(name: "_Align1Shl39", value: 549755813888, isUnsigned: true)
!102 = !DIEnumerator(name: "_Align1Shl40", value: 1099511627776, isUnsigned: true)
!103 = !DIEnumerator(name: "_Align1Shl41", value: 2199023255552, isUnsigned: true)
!104 = !DIEnumerator(name: "_Align1Shl42", value: 4398046511104, isUnsigned: true)
!105 = !DIEnumerator(name: "_Align1Shl43", value: 8796093022208, isUnsigned: true)
!106 = !DIEnumerator(name: "_Align1Shl44", value: 17592186044416, isUnsigned: true)
!107 = !DIEnumerator(name: "_Align1Shl45", value: 35184372088832, isUnsigned: true)
!108 = !DIEnumerator(name: "_Align1Shl46", value: 70368744177664, isUnsigned: true)
!109 = !DIEnumerator(name: "_Align1Shl47", value: 140737488355328, isUnsigned: true)
!110 = !DIEnumerator(name: "_Align1Shl48", value: 281474976710656, isUnsigned: true)
!111 = !DIEnumerator(name: "_Align1Shl49", value: 562949953421312, isUnsigned: true)
!112 = !DIEnumerator(name: "_Align1Shl50", value: 1125899906842624, isUnsigned: true)
!113 = !DIEnumerator(name: "_Align1Shl51", value: 2251799813685248, isUnsigned: true)
!114 = !DIEnumerator(name: "_Align1Shl52", value: 4503599627370496, isUnsigned: true)
!115 = !DIEnumerator(name: "_Align1Shl53", value: 9007199254740992, isUnsigned: true)
!116 = !DIEnumerator(name: "_Align1Shl54", value: 18014398509481984, isUnsigned: true)
!117 = !DIEnumerator(name: "_Align1Shl55", value: 36028797018963968, isUnsigned: true)
!118 = !DIEnumerator(name: "_Align1Shl56", value: 72057594037927936, isUnsigned: true)
!119 = !DIEnumerator(name: "_Align1Shl57", value: 144115188075855872, isUnsigned: true)
!120 = !DIEnumerator(name: "_Align1Shl58", value: 288230376151711744, isUnsigned: true)
!121 = !DIEnumerator(name: "_Align1Shl59", value: 576460752303423488, isUnsigned: true)
!122 = !DIEnumerator(name: "_Align1Shl60", value: 1152921504606846976, isUnsigned: true)
!123 = !DIEnumerator(name: "_Align1Shl61", value: 2305843009213693952, isUnsigned: true)
!124 = !DIEnumerator(name: "_Align1Shl62", value: 4611686018427387904, isUnsigned: true)
!125 = !DIEnumerator(name: "_Align1Shl63", value: 9223372036854775808, isUnsigned: true)
!126 = !{!0, !24}
!127 = distinct !DICompileUnit(language: DW_LANG_C11, file: !128, producer: "Debian clang version 16.0.6 (15~deb12u1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !129, splitDebugInlining: false, nameTableKind: None)
!128 = !DIFile(filename: "src/ffi.c", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "83fe0c05206c70236d8d93d8692659bd")
!129 = !{!130, !136}
!130 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !131, size: 64)
!131 = !DIDerivedType(tag: DW_TAG_typedef, name: "int32_t", file: !132, line: 26, baseType: !133)
!132 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/stdint-intn.h", directory: "", checksumkind: CSK_MD5, checksum: "55bcbdc3159515ebd91d351a70d505f4")
!133 = !DIDerivedType(tag: DW_TAG_typedef, name: "__int32_t", file: !134, line: 41, baseType: !135)
!134 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "d108b5f93a74c50510d7d9bc0ab36df9")
!135 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!136 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!137 = distinct !DISubprogram(name: "drop_in_place<alloc::vec::Vec<i32, alloc::alloc::Global>>", linkageName: "_ZN4core3ptr47drop_in_place$LT$alloc..vec..Vec$LT$i32$GT$$GT$17h62826df5e650e34fE", scope: !59, file: !138, line: 497, type: !139, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !44, templateParams: !174, retainedNodes: !172)
!138 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "dfdd5a2e45dc68ca91fd8b633881a6d6")
!139 = !DISubroutineType(types: !140)
!140 = !{null, !141}
!141 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::vec::Vec<i32, alloc::alloc::Global>", baseType: !142, size: 64, align: 64, dwarfAddressSpace: 0)
!142 = !DICompositeType(tag: DW_TAG_structure_type, name: "Vec<i32, alloc::alloc::Global>", scope: !143, file: !2, size: 192, align: 64, elements: !145, templateParams: !169, identifier: "3c87da381a0bad4e73f07bff5fc55123")
!143 = !DINamespace(name: "vec", scope: !144)
!144 = !DINamespace(name: "alloc", scope: null)
!145 = !{!146, !171}
!146 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !142, file: !2, baseType: !147, size: 128, align: 64)
!147 = !DICompositeType(tag: DW_TAG_structure_type, name: "RawVec<i32, alloc::alloc::Global>", scope: !148, file: !2, size: 128, align: 64, elements: !149, templateParams: !169, identifier: "36e35fe2afda1e46e770d6f67095e215")
!148 = !DINamespace(name: "raw_vec", scope: !144)
!149 = !{!150, !165, !166}
!150 = !DIDerivedType(tag: DW_TAG_member, name: "ptr", scope: !147, file: !2, baseType: !151, size: 64, align: 64)
!151 = !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<i32>", scope: !152, file: !2, size: 64, align: 64, elements: !153, templateParams: !160, identifier: "c222263e22048a972f7c18ab2c1d10f2")
!152 = !DINamespace(name: "unique", scope: !59)
!153 = !{!154, !162}
!154 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !151, file: !2, baseType: !155, size: 64, align: 64)
!155 = !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<i32>", scope: !156, file: !2, size: 64, align: 64, elements: !157, templateParams: !160, identifier: "8e222a0bc9027629c1cb3805649c2e9a")
!156 = !DINamespace(name: "non_null", scope: !59)
!157 = !{!158}
!158 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !155, file: !2, baseType: !159, size: 64, align: 64)
!159 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const i32", baseType: !33, size: 64, align: 64, dwarfAddressSpace: 0)
!160 = !{!161}
!161 = !DITemplateTypeParameter(name: "T", type: !33)
!162 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !151, file: !2, baseType: !163, align: 8)
!163 = !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<i32>", scope: !164, file: !2, align: 8, elements: !23, templateParams: !160, identifier: "90d0a5a9d0f1bceed755af52530aff68")
!164 = !DINamespace(name: "marker", scope: !50)
!165 = !DIDerivedType(tag: DW_TAG_member, name: "cap", scope: !147, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!166 = !DIDerivedType(tag: DW_TAG_member, name: "alloc", scope: !147, file: !2, baseType: !167, align: 8)
!167 = !DICompositeType(tag: DW_TAG_structure_type, name: "Global", scope: !168, file: !2, align: 8, elements: !23, identifier: "88df75db01bbb9c13c65e01a4721ecc")
!168 = !DINamespace(name: "alloc", scope: !144)
!169 = !{!161, !170}
!170 = !DITemplateTypeParameter(name: "A", type: !167)
!171 = !DIDerivedType(tag: DW_TAG_member, name: "len", scope: !142, file: !2, baseType: !9, size: 64, align: 64, offset: 128)
!172 = !{!173}
!173 = !DILocalVariable(arg: 1, scope: !137, file: !138, line: 497, type: !141)
!174 = !{!175}
!175 = !DITemplateTypeParameter(name: "T", type: !142)
!176 = !DILocation(line: 497, column: 1, scope: !137)
!177 = distinct !DISubprogram(name: "drop<i32, alloc::alloc::Global>", linkageName: "_ZN70_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h4da24070d15ed6aaE", scope: !179, file: !178, line: 3008, type: !180, scopeLine: 3008, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !44, templateParams: !169, retainedNodes: !183)
!178 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/vec/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "a88074f743962c5fca8d265b1ebd71bf")
!179 = !DINamespace(name: "{impl#24}", scope: !143)
!180 = !DISubroutineType(types: !181)
!181 = !{null, !182}
!182 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::vec::Vec<i32, alloc::alloc::Global>", baseType: !142, size: 64, align: 64, dwarfAddressSpace: 0)
!183 = !{!184}
!184 = !DILocalVariable(name: "self", arg: 1, scope: !177, file: !178, line: 3008, type: !182)
!185 = !DILocation(line: 3008, column: 13, scope: !177)
!186 = !DILocalVariable(name: "self", arg: 1, scope: !187, file: !178, line: 1270, type: !182)
!187 = distinct !DISubprogram(name: "as_mut_ptr<i32, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$10as_mut_ptr17h66226f2be81a24f7E", scope: !142, file: !178, line: 1270, type: !188, scopeLine: 1270, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !44, templateParams: !169, declaration: !191, retainedNodes: !192)
!188 = !DISubroutineType(types: !189)
!189 = !{!190, !182}
!190 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut i32", baseType: !33, size: 64, align: 64, dwarfAddressSpace: 0)
!191 = !DISubprogram(name: "as_mut_ptr<i32, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$10as_mut_ptr17h66226f2be81a24f7E", scope: !142, file: !178, line: 1270, type: !188, scopeLine: 1270, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !169)
!192 = !{!186}
!193 = !DILocation(line: 1270, column: 23, scope: !187, inlinedAt: !194)
!194 = !DILocation(line: 3013, column: 67, scope: !177)
!195 = !{i64 8}
!196 = !DILocalVariable(name: "self", scope: !197, file: !198, line: 222, type: !204, align: 8)
!197 = distinct !DISubprogram(name: "ptr<i32, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$3ptr17hdbac2ea90fc21690E", scope: !147, file: !198, line: 222, type: !199, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !44, templateParams: !169, declaration: !202, retainedNodes: !203)
!198 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/raw_vec.rs", directory: "", checksumkind: CSK_MD5, checksum: "dce40d2691c2431814283227df63f19c")
!199 = !DISubroutineType(types: !200)
!200 = !{!190, !201}
!201 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::raw_vec::RawVec<i32, alloc::alloc::Global>", baseType: !147, size: 64, align: 64, dwarfAddressSpace: 0)
!202 = !DISubprogram(name: "ptr<i32, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$3ptr17hdbac2ea90fc21690E", scope: !147, file: !198, line: 222, type: !199, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !169)
!203 = !{!196}
!204 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::raw_vec::RawVec<i32, alloc::alloc::Global>", baseType: !147, size: 64, align: 64, dwarfAddressSpace: 0)
!205 = !DILocation(line: 222, column: 16, scope: !197, inlinedAt: !206)
!206 = !DILocation(line: 1273, column: 18, scope: !187, inlinedAt: !194)
!207 = !DILocalVariable(name: "self", scope: !208, file: !209, line: 106, type: !151, align: 8)
!208 = distinct !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h5f88fe1121c404b7E", scope: !151, file: !209, line: 106, type: !210, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !44, templateParams: !160, declaration: !212, retainedNodes: !213)
!209 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/unique.rs", directory: "", checksumkind: CSK_MD5, checksum: "b03d94b280bcfecff8d78a47d618956e")
!210 = !DISubroutineType(types: !211)
!211 = !{!190, !151}
!212 = !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h5f88fe1121c404b7E", scope: !151, file: !209, line: 106, type: !210, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !160)
!213 = !{!207}
!214 = !DILocation(line: 106, column: 25, scope: !208, inlinedAt: !215)
!215 = !DILocation(line: 223, column: 18, scope: !197, inlinedAt: !206)
!216 = !DILocation(line: 223, column: 9, scope: !197, inlinedAt: !206)
!217 = !DILocalVariable(name: "self", arg: 1, scope: !218, file: !219, line: 325, type: !155)
!218 = distinct !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h1964906bfa2e0d99E", scope: !155, file: !219, line: 325, type: !220, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !44, templateParams: !160, declaration: !222, retainedNodes: !223)
!219 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/non_null.rs", directory: "", checksumkind: CSK_MD5, checksum: "40b742b4ed978e8adca19e7a6eff23dc")
!220 = !DISubroutineType(types: !221)
!221 = !{!190, !155}
!222 = !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h1964906bfa2e0d99E", scope: !155, file: !219, line: 325, type: !220, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !160)
!223 = !{!217}
!224 = !DILocation(line: 325, column: 25, scope: !218, inlinedAt: !225)
!225 = !DILocation(line: 107, column: 22, scope: !208, inlinedAt: !215)
!226 = !DILocation(line: 326, column: 9, scope: !218, inlinedAt: !225)
!227 = !DILocalVariable(name: "data", arg: 1, scope: !228, file: !138, line: 773, type: !190)
!228 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<i32>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17h3cc2450d0f07b5feE", scope: !59, file: !138, line: 773, type: !229, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !44, templateParams: !160, retainedNodes: !236)
!229 = !DISubroutineType(types: !230)
!230 = !{!231, !190, !9}
!231 = !DICompositeType(tag: DW_TAG_structure_type, name: "*mut [i32]", file: !2, size: 128, align: 64, elements: !232, templateParams: !23, identifier: "ee25ff1e360cdfebf68141ef3cf0c994")
!232 = !{!233, !235}
!233 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !231, file: !2, baseType: !234, size: 64, align: 64)
!234 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !33, size: 64, align: 64, dwarfAddressSpace: 0)
!235 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !231, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!236 = !{!227, !237}
!237 = !DILocalVariable(name: "len", arg: 2, scope: !228, file: !138, line: 773, type: !9)
!238 = !DILocation(line: 773, column: 42, scope: !228, inlinedAt: !239)
!239 = !DILocation(line: 3013, column: 32, scope: !177)
!240 = !DILocalVariable(name: "self", arg: 1, scope: !241, file: !242, line: 58, type: !190)
!241 = distinct !DISubprogram(name: "cast<i32, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17he352380250556d19E", scope: !243, file: !242, line: 58, type: !245, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !44, templateParams: !249, retainedNodes: !248)
!242 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mut_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "eda7c59918c57fd8d0dc6c8dafe7fdbe")
!243 = !DINamespace(name: "{impl#0}", scope: !244)
!244 = !DINamespace(name: "mut_ptr", scope: !59)
!245 = !DISubroutineType(types: !246)
!246 = !{!247, !190}
!247 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut ()", baseType: !7, size: 64, align: 64, dwarfAddressSpace: 0)
!248 = !{!240}
!249 = !{!161, !250}
!250 = !DITemplateTypeParameter(name: "U", type: !7)
!251 = !DILocation(line: 58, column: 26, scope: !241, inlinedAt: !252)
!252 = !DILocation(line: 774, column: 29, scope: !228, inlinedAt: !239)
!253 = !DILocation(line: 3013, column: 81, scope: !177)
!254 = !DILocation(line: 773, column: 56, scope: !228, inlinedAt: !239)
!255 = !DILocalVariable(name: "metadata", arg: 2, scope: !256, file: !257, line: 130, type: !9)
!256 = distinct !DISubprogram(name: "from_raw_parts_mut<[i32]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17h2fd58773c54daf2cE", scope: !258, file: !257, line: 128, type: !259, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !44, templateParams: !160, retainedNodes: !261)
!257 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/metadata.rs", directory: "", checksumkind: CSK_MD5, checksum: "02a0aa93591cf45ea40bc18b5bf8fc0d")
!258 = !DINamespace(name: "metadata", scope: !59)
!259 = !DISubroutineType(types: !260)
!260 = !{!231, !247, !9}
!261 = !{!262, !255}
!262 = !DILocalVariable(name: "data_address", arg: 1, scope: !256, file: !257, line: 129, type: !247)
!263 = !DILocation(line: 130, column: 5, scope: !256, inlinedAt: !264)
!264 = !DILocation(line: 774, column: 5, scope: !228, inlinedAt: !239)
!265 = !DILocation(line: 59, column: 9, scope: !241, inlinedAt: !252)
!266 = !DILocation(line: 129, column: 5, scope: !256, inlinedAt: !264)
!267 = !DILocation(line: 135, column: 36, scope: !256, inlinedAt: !264)
!268 = !DILocation(line: 135, column: 14, scope: !256, inlinedAt: !264)
!269 = !DILocation(line: 3016, column: 6, scope: !177)
!270 = distinct !DISubprogram(name: "drop_in_place<alloc::raw_vec::RawVec<i32, alloc::alloc::Global>>", linkageName: "_ZN4core3ptr54drop_in_place$LT$alloc..raw_vec..RawVec$LT$i32$GT$$GT$17h56a085711fb3952eE", scope: !59, file: !138, line: 497, type: !271, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !44, templateParams: !275, retainedNodes: !273)
!271 = !DISubroutineType(types: !272)
!272 = !{null, !204}
!273 = !{!274}
!274 = !DILocalVariable(arg: 1, scope: !270, file: !138, line: 497, type: !204)
!275 = !{!276}
!276 = !DITemplateTypeParameter(name: "T", type: !147)
!277 = !DILocation(line: 497, column: 1, scope: !270)
!278 = distinct !DISubprogram(name: "drop<i32, alloc::alloc::Global>", linkageName: "_ZN77_$LT$alloc..raw_vec..RawVec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hf4585a41b936d0c0E", scope: !279, file: !198, line: 493, type: !280, scopeLine: 493, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !44, templateParams: !169, retainedNodes: !283)
!279 = !DINamespace(name: "{impl#3}", scope: !148)
!280 = !DISubroutineType(types: !281)
!281 = !{null, !282}
!282 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::raw_vec::RawVec<i32, alloc::alloc::Global>", baseType: !147, size: 64, align: 64, dwarfAddressSpace: 0)
!283 = !{!284, !285, !293}
!284 = !DILocalVariable(name: "self", arg: 1, scope: !278, file: !198, line: 493, type: !282)
!285 = !DILocalVariable(name: "ptr", scope: !286, file: !198, line: 494, type: !287, align: 8)
!286 = distinct !DILexicalBlock(scope: !278, file: !198, line: 494, column: 60)
!287 = !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<u8>", scope: !156, file: !2, size: 64, align: 64, elements: !288, templateParams: !291, identifier: "90e58bc23055dca9c3925004006e86")
!288 = !{!289}
!289 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !287, file: !2, baseType: !290, size: 64, align: 64)
!290 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const u8", baseType: !51, size: 64, align: 64, dwarfAddressSpace: 0)
!291 = !{!292}
!292 = !DITemplateTypeParameter(name: "T", type: !51)
!293 = !DILocalVariable(name: "layout", scope: !286, file: !198, line: 494, type: !294, align: 8)
!294 = !DICompositeType(tag: DW_TAG_structure_type, name: "Layout", scope: !295, file: !2, size: 128, align: 64, elements: !297, templateParams: !23, identifier: "e572e2d8e4a66b3b4c62801a14a42022")
!295 = !DINamespace(name: "layout", scope: !296)
!296 = !DINamespace(name: "alloc", scope: !50)
!297 = !{!298, !299}
!298 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !294, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!299 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !294, file: !2, baseType: !300, size: 64, align: 64)
!300 = !DICompositeType(tag: DW_TAG_structure_type, name: "Alignment", scope: !58, file: !2, size: 64, align: 64, elements: !301, templateParams: !23, identifier: "53e7465057f5059f4d4815ecaef0aed4")
!301 = !{!302}
!302 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !300, file: !2, baseType: !57, size: 64, align: 64)
!303 = !DILocation(line: 493, column: 13, scope: !278)
!304 = !DILocation(line: 494, column: 38, scope: !286)
!305 = !DILocation(line: 494, column: 16, scope: !286)
!306 = !{i64 0, i64 -9223372036854775807}
!307 = !DILocation(line: 494, column: 22, scope: !286)
!308 = !DILocation(line: 494, column: 27, scope: !286)
!309 = !{i64 1, i64 -9223372036854775807}
!310 = !DILocation(line: 495, column: 22, scope: !286)
!311 = !DILocation(line: 494, column: 9, scope: !278)
!312 = !DILocation(line: 497, column: 6, scope: !278)
!313 = distinct !DISubprogram(name: "current_memory<i32, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17hd99dce8d4917dd11E", scope: !147, file: !198, line: 239, type: !314, scopeLine: 239, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !44, templateParams: !169, declaration: !334, retainedNodes: !335)
!314 = !DISubroutineType(types: !315)
!315 = !{!316, !201}
!316 = !DICompositeType(tag: DW_TAG_structure_type, name: "Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", scope: !317, file: !2, size: 192, align: 64, elements: !318, templateParams: !23, identifier: "bf4a5aa4536ac0a161271718af690679")
!317 = !DINamespace(name: "option", scope: !50)
!318 = !{!319}
!319 = !DICompositeType(tag: DW_TAG_variant_part, scope: !316, file: !2, size: 192, align: 64, elements: !320, templateParams: !23, identifier: "dbdf213819c4f5819a52e25bf2e09802", discriminator: !333)
!320 = !{!321, !329}
!321 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !319, file: !2, baseType: !322, size: 192, align: 64, extraData: i128 0)
!322 = !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !316, file: !2, size: 192, align: 64, elements: !23, templateParams: !323, identifier: "76aff1edd37a2e7399295db92cd86fc5")
!323 = !{!324}
!324 = !DITemplateTypeParameter(name: "T", type: !325)
!325 = !DICompositeType(tag: DW_TAG_structure_type, name: "(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)", file: !2, size: 192, align: 64, elements: !326, templateParams: !23, identifier: "d2ce24c413d4a9348ee350c8b9bcb678")
!326 = !{!327, !328}
!327 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !325, file: !2, baseType: !287, size: 64, align: 64)
!328 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !325, file: !2, baseType: !294, size: 128, align: 64, offset: 64)
!329 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !319, file: !2, baseType: !330, size: 192, align: 64)
!330 = !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !316, file: !2, size: 192, align: 64, elements: !331, templateParams: !323, identifier: "f170977a7efbc917ea4f74f876590a03")
!331 = !{!332}
!332 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !330, file: !2, baseType: !325, size: 192, align: 64)
!333 = !DIDerivedType(tag: DW_TAG_member, scope: !316, file: !2, baseType: !60, size: 64, align: 64, offset: 64, flags: DIFlagArtificial)
!334 = !DISubprogram(name: "current_memory<i32, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17hd99dce8d4917dd11E", scope: !147, file: !198, line: 239, type: !314, scopeLine: 239, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !169)
!335 = !{!336, !337, !339, !341}
!336 = !DILocalVariable(name: "self", arg: 1, scope: !313, file: !198, line: 239, type: !201)
!337 = !DILocalVariable(name: "align", scope: !338, file: !198, line: 249, type: !9, align: 8)
!338 = distinct !DILexicalBlock(scope: !313, file: !198, line: 249, column: 17)
!339 = !DILocalVariable(name: "size", scope: !340, file: !198, line: 250, type: !9, align: 8)
!340 = distinct !DILexicalBlock(scope: !338, file: !198, line: 250, column: 17)
!341 = !DILocalVariable(name: "layout", scope: !342, file: !198, line: 251, type: !294, align: 8)
!342 = distinct !DILexicalBlock(scope: !340, file: !198, line: 251, column: 17)
!343 = !DILocation(line: 239, column: 23, scope: !313)
!344 = !DILocation(line: 251, column: 21, scope: !342)
!345 = !DILocalVariable(name: "self", arg: 1, scope: !346, file: !219, line: 325, type: !287)
!346 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17he216ccbf60461797E", scope: !287, file: !219, line: 325, type: !347, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !44, templateParams: !291, declaration: !350, retainedNodes: !351)
!347 = !DISubroutineType(types: !348)
!348 = !{!349, !287}
!349 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut u8", baseType: !51, size: 64, align: 64, dwarfAddressSpace: 0)
!350 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17he216ccbf60461797E", scope: !287, file: !219, line: 325, type: !347, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !291)
!351 = !{!345}
!352 = !DILocation(line: 325, column: 25, scope: !346, inlinedAt: !353)
!353 = !DILocation(line: 142, column: 60, scope: !354, inlinedAt: !367)
!354 = distinct !DISubprogram(name: "cast<i32, u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17ha3ee602228e490c1E", scope: !151, file: !209, line: 139, type: !355, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !44, templateParams: !363, declaration: !362, retainedNodes: !365)
!355 = !DISubroutineType(types: !356)
!356 = !{!357, !151}
!357 = !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<u8>", scope: !152, file: !2, size: 64, align: 64, elements: !358, templateParams: !291, identifier: "9f4a21bc1f200edf4d7a824b1100c8dd")
!358 = !{!359, !360}
!359 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !357, file: !2, baseType: !287, size: 64, align: 64)
!360 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !357, file: !2, baseType: !361, align: 8)
!361 = !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<u8>", scope: !164, file: !2, align: 8, elements: !23, templateParams: !291, identifier: "74c925ef05305f202bb19a00dc87a715")
!362 = !DISubprogram(name: "cast<i32, u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17ha3ee602228e490c1E", scope: !151, file: !209, line: 139, type: !355, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !363)
!363 = !{!161, !364}
!364 = !DITemplateTypeParameter(name: "U", type: !51)
!365 = !{!366}
!366 = !DILocalVariable(name: "self", scope: !354, file: !209, line: 139, type: !151, align: 8)
!367 = !DILocation(line: 252, column: 32, scope: !342)
!368 = !DILocalVariable(name: "self", scope: !369, file: !370, line: 715, type: !357, align: 8)
!369 = distinct !DISubprogram(name: "into<core::ptr::unique::Unique<u8>, core::ptr::non_null::NonNull<u8>>", linkageName: "_ZN50_$LT$T$u20$as$u20$core..convert..Into$LT$U$GT$$GT$4into17h57196e6a953d415dE", scope: !371, file: !370, line: 715, type: !373, scopeLine: 715, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !44, templateParams: !376, retainedNodes: !375)
!370 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/convert/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "531608a51cd1b9b3916a83566b62987f")
!371 = !DINamespace(name: "{impl#3}", scope: !372)
!372 = !DINamespace(name: "convert", scope: !50)
!373 = !DISubroutineType(types: !374)
!374 = !{!287, !357}
!375 = !{!368}
!376 = !{!377, !378}
!377 = !DITemplateTypeParameter(name: "T", type: !357)
!378 = !DITemplateTypeParameter(name: "U", type: !287)
!379 = !DILocation(line: 715, column: 13, scope: !369, inlinedAt: !380)
!380 = !DILocation(line: 252, column: 39, scope: !342)
!381 = !DILocalVariable(name: "unique", scope: !382, file: !219, line: 796, type: !357, align: 8)
!382 = distinct !DISubprogram(name: "from<u8>", linkageName: "_ZN119_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..unique..Unique$LT$T$GT$$GT$$GT$4from17h0d3a766f91997272E", scope: !383, file: !219, line: 796, type: !373, scopeLine: 796, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !44, templateParams: !291, retainedNodes: !384)
!383 = !DINamespace(name: "{impl#16}", scope: !156)
!384 = !{!381}
!385 = !DILocation(line: 796, column: 13, scope: !382, inlinedAt: !386)
!386 = !DILocation(line: 716, column: 9, scope: !369, inlinedAt: !380)
!387 = !DILocalVariable(name: "self", scope: !388, file: !209, line: 106, type: !357, align: 8)
!388 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h499556415078e6acE", scope: !357, file: !209, line: 106, type: !389, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !44, templateParams: !291, declaration: !391, retainedNodes: !392)
!389 = !DISubroutineType(types: !390)
!390 = !{!349, !357}
!391 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h499556415078e6acE", scope: !357, file: !209, line: 106, type: !389, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !291)
!392 = !{!387}
!393 = !DILocation(line: 106, column: 25, scope: !388, inlinedAt: !394)
!394 = !DILocation(line: 799, column: 48, scope: !382, inlinedAt: !386)
!395 = !DILocalVariable(name: "self", arg: 1, scope: !396, file: !219, line: 325, type: !287)
!396 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17he216ccbf60461797E", scope: !287, file: !219, line: 325, type: !347, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !44, templateParams: !291, declaration: !350, retainedNodes: !397)
!397 = !{!395}
!398 = !DILocation(line: 325, column: 25, scope: !396, inlinedAt: !399)
!399 = !DILocation(line: 107, column: 22, scope: !388, inlinedAt: !394)
!400 = !DILocation(line: 139, column: 26, scope: !354, inlinedAt: !367)
!401 = !DILocation(line: 240, column: 12, scope: !313)
!402 = !DILocation(line: 240, column: 25, scope: !313)
!403 = !{i8 0, i8 2}
!404 = !DILocation(line: 466, column: 5, scope: !405, inlinedAt: !410)
!405 = distinct !DISubprogram(name: "align_of<i32>", linkageName: "_ZN4core3mem8align_of17h8fdedf345f954bbfE", scope: !407, file: !406, line: 465, type: !408, scopeLine: 465, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !44, templateParams: !160, retainedNodes: !23)
!406 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "649b5410b75659e664abe347c740dcc3")
!407 = !DINamespace(name: "mem", scope: !50)
!408 = !DISubroutineType(types: !409)
!409 = !{!9}
!410 = !DILocation(line: 249, column: 29, scope: !313)
!411 = !DILocation(line: 249, column: 21, scope: !338)
!412 = !DILocalVariable(name: "align", arg: 2, scope: !413, file: !414, line: 118, type: !9)
!413 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h5be3d12c0aab44eeE", scope: !294, file: !414, line: 118, type: !415, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !44, templateParams: !23, declaration: !417, retainedNodes: !418)
!414 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/alloc/layout.rs", directory: "", checksumkind: CSK_MD5, checksum: "d613bdab018a93b8c272cd9c9695c075")
!415 = !DISubroutineType(types: !416)
!416 = !{!294, !9, !9}
!417 = !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h5be3d12c0aab44eeE", scope: !294, file: !414, line: 118, type: !415, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!418 = !{!419, !412}
!419 = !DILocalVariable(name: "size", arg: 1, scope: !413, file: !414, line: 118, type: !9)
!420 = !DILocation(line: 118, column: 64, scope: !413, inlinedAt: !421)
!421 = !DILocation(line: 251, column: 30, scope: !340)
!422 = !DILocalVariable(name: "align", arg: 1, scope: !423, file: !424, line: 77, type: !9)
!423 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h9374538b2d784872E", scope: !300, file: !424, line: 77, type: !425, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !44, templateParams: !23, declaration: !427, retainedNodes: !428)
!424 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/alignment.rs", directory: "", checksumkind: CSK_MD5, checksum: "09998dabf99f2d06bc79b524351f25b6")
!425 = !DISubroutineType(types: !426)
!426 = !{!300, !9}
!427 = !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h9374538b2d784872E", scope: !300, file: !424, line: 77, type: !425, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!428 = !{!422}
!429 = !DILocation(line: 77, column: 39, scope: !423, inlinedAt: !430)
!430 = !DILocation(line: 120, column: 40, scope: !413, inlinedAt: !421)
!431 = !DILocalVariable(name: "align", arg: 1, scope: !432, file: !424, line: 80, type: !9)
!432 = !DILexicalBlockFile(scope: !433, file: !424, discriminator: 0)
!433 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !435, file: !434, line: 2507, type: !437, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !44, templateParams: !23, retainedNodes: !439)
!434 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/intrinsics.rs", directory: "", checksumkind: CSK_MD5, checksum: "7539ce1ad5cc4da50c7ebea7f944cff0")
!435 = !DINamespace(name: "new_unchecked", scope: !436)
!436 = !DINamespace(name: "{impl#0}", scope: !58)
!437 = !DISubroutineType(types: !438)
!438 = !{null, !9}
!439 = !{!431}
!440 = !DILocation(line: 80, column: 13, scope: !432, inlinedAt: !441)
!441 = !DILocation(line: 2519, column: 13, scope: !442, inlinedAt: !430)
!442 = !DILexicalBlockFile(scope: !423, file: !434, discriminator: 0)
!443 = !DILocalVariable(name: "self", arg: 1, scope: !444, file: !445, line: 1267, type: !9)
!444 = !DILexicalBlockFile(scope: !446, file: !445, discriminator: 0)
!445 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "485b7f1260dde1d93a4b675baf0b06e5")
!446 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !448, file: !447, line: 2169, type: !450, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !44, templateParams: !23, retainedNodes: !453)
!447 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/uint_macros.rs", directory: "", checksumkind: CSK_MD5, checksum: "9f9a8c2611080e433b531f707b01187e")
!448 = !DINamespace(name: "{impl#11}", scope: !449)
!449 = !DINamespace(name: "num", scope: !50)
!450 = !DISubroutineType(types: !451)
!451 = !{!452, !9}
!452 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!453 = !{!443}
!454 = !DILocation(line: 1267, column: 5, scope: !444, inlinedAt: !455)
!455 = !DILocation(line: 82, column: 41, scope: !432, inlinedAt: !441)
!456 = !DILocalVariable(name: "self", arg: 1, scope: !457, file: !445, line: 1267, type: !9)
!457 = !DILexicalBlockFile(scope: !458, file: !445, discriminator: 0)
!458 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !448, file: !447, line: 106, type: !459, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !44, templateParams: !23, retainedNodes: !462)
!459 = !DISubroutineType(types: !460)
!460 = !{!461, !9}
!461 = !DIBasicType(name: "u32", size: 32, encoding: DW_ATE_unsigned)
!462 = !{!456}
!463 = !DILocation(line: 1267, column: 5, scope: !457, inlinedAt: !464)
!464 = !DILocation(line: 2170, column: 18, scope: !446, inlinedAt: !455)
!465 = !DILocation(line: 313, column: 5, scope: !466, inlinedAt: !467)
!466 = distinct !DISubprogram(name: "size_of<i32>", linkageName: "_ZN4core3mem7size_of17h4f3a1f5d3ff6da90E", scope: !407, file: !406, line: 312, type: !408, scopeLine: 312, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !44, templateParams: !160, retainedNodes: !23)
!467 = !DILocation(line: 250, column: 28, scope: !338)
!468 = !DILocalVariable(name: "self", arg: 1, scope: !469, file: !445, line: 1267, type: !9)
!469 = !DILexicalBlockFile(scope: !470, file: !445, discriminator: 0)
!470 = distinct !DISubprogram(name: "unchecked_mul", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$13unchecked_mul17haf38dc3cfb20641aE", scope: !448, file: !447, line: 601, type: !471, scopeLine: 601, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !44, templateParams: !23, retainedNodes: !473)
!471 = !DISubroutineType(types: !472)
!472 = !{!9, !9, !9}
!473 = !{!468, !474}
!474 = !DILocalVariable(name: "rhs", arg: 2, scope: !469, file: !445, line: 1267, type: !9)
!475 = !DILocation(line: 1267, column: 5, scope: !469, inlinedAt: !476)
!476 = !DILocation(line: 250, column: 48, scope: !338)
!477 = !DILocation(line: 250, column: 62, scope: !338)
!478 = !DILocation(line: 250, column: 21, scope: !340)
!479 = !DILocation(line: 118, column: 51, scope: !413, inlinedAt: !421)
!480 = !DILocation(line: 120, column: 18, scope: !413, inlinedAt: !421)
!481 = !DILocation(line: 252, column: 23, scope: !342)
!482 = !DILocalVariable(name: "self", arg: 1, scope: !483, file: !219, line: 448, type: !155)
!483 = distinct !DISubprogram(name: "cast<i32, u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17he87c8608430912deE", scope: !155, file: !219, line: 448, type: !484, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !44, templateParams: !363, declaration: !486, retainedNodes: !487)
!484 = !DISubroutineType(types: !485)
!485 = !{!287, !155}
!486 = !DISubprogram(name: "cast<i32, u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17he87c8608430912deE", scope: !155, file: !219, line: 448, type: !484, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !363)
!487 = !{!482}
!488 = !DILocation(line: 448, column: 26, scope: !483, inlinedAt: !489)
!489 = !DILocation(line: 142, column: 53, scope: !354, inlinedAt: !367)
!490 = !DILocalVariable(name: "self", arg: 1, scope: !491, file: !219, line: 325, type: !155)
!491 = distinct !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h1964906bfa2e0d99E", scope: !155, file: !219, line: 325, type: !220, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !44, templateParams: !160, declaration: !222, retainedNodes: !492)
!492 = !{!490}
!493 = !DILocation(line: 325, column: 25, scope: !491, inlinedAt: !494)
!494 = !DILocation(line: 450, column: 46, scope: !483, inlinedAt: !489)
!495 = !DILocation(line: 450, column: 41, scope: !483, inlinedAt: !489)
!496 = !DILocalVariable(name: "ptr", arg: 1, scope: !497, file: !219, line: 197, type: !349)
!497 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hac5f12f379acd976E", scope: !287, file: !219, line: 197, type: !498, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !44, templateParams: !291, declaration: !500, retainedNodes: !501)
!498 = !DISubroutineType(types: !499)
!499 = !{!287, !349}
!500 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hac5f12f379acd976E", scope: !287, file: !219, line: 197, type: !498, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !291)
!501 = !{!496}
!502 = !DILocation(line: 197, column: 39, scope: !497, inlinedAt: !503)
!503 = !DILocation(line: 450, column: 18, scope: !483, inlinedAt: !489)
!504 = !DILocalVariable(name: "ptr", arg: 1, scope: !505, file: !219, line: 200, type: !349)
!505 = !DILexicalBlockFile(scope: !506, file: !219, discriminator: 0)
!506 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h0d00328e32a01af1E", scope: !507, file: !434, line: 2507, type: !509, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !44, templateParams: !291, retainedNodes: !511)
!507 = !DINamespace(name: "new_unchecked", scope: !508)
!508 = !DINamespace(name: "{impl#3}", scope: !156)
!509 = !DISubroutineType(types: !510)
!510 = !{null, !349}
!511 = !{!504}
!512 = !DILocation(line: 200, column: 13, scope: !505, inlinedAt: !513)
!513 = !DILocation(line: 2519, column: 13, scope: !514, inlinedAt: !503)
!514 = !DILexicalBlockFile(scope: !497, file: !434, discriminator: 0)
!515 = !DILocalVariable(name: "self", arg: 1, scope: !516, file: !242, line: 34, type: !349)
!516 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hd3bbf726421b8f0dE", scope: !243, file: !242, line: 34, type: !517, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !44, templateParams: !291, retainedNodes: !519)
!517 = !DISubroutineType(types: !518)
!518 = !{!452, !349}
!519 = !{!515}
!520 = !DILocation(line: 34, column: 26, scope: !516, inlinedAt: !521)
!521 = !DILocation(line: 200, column: 138, scope: !505, inlinedAt: !513)
!522 = !DILocation(line: 201, column: 13, scope: !497, inlinedAt: !503)
!523 = !DILocation(line: 326, column: 9, scope: !346, inlinedAt: !353)
!524 = !DILocalVariable(name: "ptr", arg: 1, scope: !525, file: !209, line: 88, type: !349)
!525 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h6731105ee57fb0dbE", scope: !357, file: !209, line: 88, type: !526, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !44, templateParams: !291, declaration: !528, retainedNodes: !529)
!526 = !DISubroutineType(types: !527)
!527 = !{!357, !349}
!528 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h6731105ee57fb0dbE", scope: !357, file: !209, line: 88, type: !526, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !291)
!529 = !{!524}
!530 = !DILocation(line: 88, column: 39, scope: !525, inlinedAt: !531)
!531 = !DILocation(line: 142, column: 18, scope: !354, inlinedAt: !367)
!532 = !DILocalVariable(name: "ptr", arg: 1, scope: !533, file: !219, line: 197, type: !349)
!533 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hac5f12f379acd976E", scope: !287, file: !219, line: 197, type: !498, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !44, templateParams: !291, declaration: !500, retainedNodes: !534)
!534 = !{!532}
!535 = !DILocation(line: 197, column: 39, scope: !533, inlinedAt: !536)
!536 = !DILocation(line: 90, column: 36, scope: !525, inlinedAt: !531)
!537 = !DILocalVariable(name: "ptr", arg: 1, scope: !538, file: !219, line: 200, type: !349)
!538 = !DILexicalBlockFile(scope: !539, file: !219, discriminator: 0)
!539 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h0d00328e32a01af1E", scope: !507, file: !434, line: 2507, type: !509, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !44, templateParams: !291, retainedNodes: !540)
!540 = !{!537}
!541 = !DILocation(line: 200, column: 13, scope: !538, inlinedAt: !542)
!542 = !DILocation(line: 2519, column: 13, scope: !543, inlinedAt: !536)
!543 = !DILexicalBlockFile(scope: !533, file: !434, discriminator: 0)
!544 = !DILocalVariable(name: "self", arg: 1, scope: !545, file: !242, line: 34, type: !349)
!545 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hd3bbf726421b8f0dE", scope: !243, file: !242, line: 34, type: !517, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !44, templateParams: !291, retainedNodes: !546)
!546 = !{!544}
!547 = !DILocation(line: 34, column: 26, scope: !545, inlinedAt: !548)
!548 = !DILocation(line: 200, column: 138, scope: !538, inlinedAt: !542)
!549 = !DILocation(line: 201, column: 13, scope: !533, inlinedAt: !536)
!550 = !DILocation(line: 326, column: 9, scope: !396, inlinedAt: !399)
!551 = !DILocalVariable(name: "ptr", arg: 1, scope: !552, file: !219, line: 197, type: !349)
!552 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hac5f12f379acd976E", scope: !287, file: !219, line: 197, type: !498, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !44, templateParams: !291, declaration: !500, retainedNodes: !553)
!553 = !{!551}
!554 = !DILocation(line: 197, column: 39, scope: !552, inlinedAt: !555)
!555 = !DILocation(line: 799, column: 18, scope: !382, inlinedAt: !386)
!556 = !DILocalVariable(name: "ptr", arg: 1, scope: !557, file: !219, line: 200, type: !349)
!557 = !DILexicalBlockFile(scope: !558, file: !219, discriminator: 0)
!558 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h0d00328e32a01af1E", scope: !507, file: !434, line: 2507, type: !509, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !44, templateParams: !291, retainedNodes: !559)
!559 = !{!556}
!560 = !DILocation(line: 200, column: 13, scope: !557, inlinedAt: !561)
!561 = !DILocation(line: 2519, column: 13, scope: !562, inlinedAt: !555)
!562 = !DILexicalBlockFile(scope: !552, file: !434, discriminator: 0)
!563 = !DILocalVariable(name: "self", arg: 1, scope: !564, file: !242, line: 34, type: !349)
!564 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hd3bbf726421b8f0dE", scope: !243, file: !242, line: 34, type: !517, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !44, templateParams: !291, retainedNodes: !565)
!565 = !{!563}
!566 = !DILocation(line: 34, column: 26, scope: !564, inlinedAt: !567)
!567 = !DILocation(line: 200, column: 138, scope: !557, inlinedAt: !561)
!568 = !DILocation(line: 201, column: 13, scope: !552, inlinedAt: !555)
!569 = !DILocation(line: 252, column: 22, scope: !342)
!570 = !DILocation(line: 252, column: 17, scope: !342)
!571 = !DILocation(line: 240, column: 9, scope: !313)
!572 = !DILocation(line: 241, column: 13, scope: !313)
!573 = !DILocation(line: 255, column: 6, scope: !313)
!574 = distinct !DISubprogram(name: "is_null<i32>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h20e51ee65feb3282E", scope: !243, file: !242, line: 34, type: !575, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !44, templateParams: !160, retainedNodes: !577)
!575 = !DISubroutineType(types: !576)
!576 = !{!452, !190}
!577 = !{!578}
!578 = !DILocalVariable(name: "self", arg: 1, scope: !574, file: !242, line: 34, type: !190)
!579 = !DILocation(line: 34, column: 26, scope: !574)
!580 = !DILocation(line: 51, column: 37, scope: !574)
!581 = !DILocalVariable(name: "ptr", arg: 1, scope: !582, file: !242, line: 36, type: !349)
!582 = distinct !DISubprogram(name: "runtime_impl", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null12runtime_impl17haac9d0a2f6ae84e9E", scope: !583, file: !242, line: 36, type: !517, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !44, templateParams: !23, retainedNodes: !584)
!583 = !DINamespace(name: "is_null", scope: !243)
!584 = !{!581}
!585 = !DILocation(line: 36, column: 25, scope: !582, inlinedAt: !586)
!586 = !DILocation(line: 51, column: 18, scope: !574)
!587 = !DILocalVariable(name: "self", arg: 1, scope: !588, file: !242, line: 210, type: !349)
!588 = distinct !DISubprogram(name: "addr<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4addr17hf3f4e2d1d703436eE", scope: !243, file: !242, line: 210, type: !589, scopeLine: 210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !44, templateParams: !291, retainedNodes: !591)
!589 = !DISubroutineType(types: !590)
!590 = !{!9, !349}
!591 = !{!587}
!592 = !DILocation(line: 210, column: 17, scope: !588, inlinedAt: !593)
!593 = !DILocation(line: 37, column: 17, scope: !582, inlinedAt: !586)
!594 = !DILocalVariable(name: "self", arg: 1, scope: !595, file: !242, line: 58, type: !349)
!595 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h9e0eab31f32d6fedE", scope: !243, file: !242, line: 58, type: !596, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !44, templateParams: !599, retainedNodes: !598)
!596 = !DISubroutineType(types: !597)
!597 = !{!247, !349}
!598 = !{!594}
!599 = !{!292, !250}
!600 = !DILocation(line: 58, column: 26, scope: !595, inlinedAt: !601)
!601 = !DILocation(line: 214, column: 38, scope: !588, inlinedAt: !593)
!602 = !DILocation(line: 214, column: 18, scope: !588, inlinedAt: !593)
!603 = !DILocation(line: 37, column: 13, scope: !582, inlinedAt: !586)
!604 = !DILocation(line: 52, column: 6, scope: !574)
!605 = distinct !DISubprogram(name: "from_raw_parts<i32>", linkageName: "_ZN5alloc3vec12Vec$LT$T$GT$14from_raw_parts17ha7ad16d55daf198aE", scope: !142, file: !178, line: 585, type: !606, scopeLine: 585, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !44, templateParams: !160, declaration: !608, retainedNodes: !609)
!606 = !DISubroutineType(types: !607)
!607 = !{!142, !190, !9, !9}
!608 = !DISubprogram(name: "from_raw_parts<i32>", linkageName: "_ZN5alloc3vec12Vec$LT$T$GT$14from_raw_parts17ha7ad16d55daf198aE", scope: !142, file: !178, line: 585, type: !606, scopeLine: 585, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !160)
!609 = !{!610, !611, !612}
!610 = !DILocalVariable(name: "ptr", arg: 1, scope: !605, file: !178, line: 585, type: !190)
!611 = !DILocalVariable(name: "length", arg: 2, scope: !605, file: !178, line: 585, type: !9)
!612 = !DILocalVariable(name: "capacity", arg: 3, scope: !605, file: !178, line: 585, type: !9)
!613 = !DILocalVariable(name: "alloc", scope: !614, file: !178, line: 783, type: !167, align: 1)
!614 = distinct !DISubprogram(name: "from_raw_parts_in<i32, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$17from_raw_parts_in17hf39bdb0b7a829d0dE", scope: !142, file: !178, line: 783, type: !615, scopeLine: 783, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !44, templateParams: !169, declaration: !617, retainedNodes: !618)
!615 = !DISubroutineType(types: !616)
!616 = !{!142, !190, !9, !9, !167}
!617 = !DISubprogram(name: "from_raw_parts_in<i32, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$17from_raw_parts_in17hf39bdb0b7a829d0dE", scope: !142, file: !178, line: 783, type: !615, scopeLine: 783, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !169)
!618 = !{!619, !620, !621, !613}
!619 = !DILocalVariable(name: "ptr", arg: 1, scope: !614, file: !178, line: 783, type: !190)
!620 = !DILocalVariable(name: "length", arg: 2, scope: !614, file: !178, line: 783, type: !9)
!621 = !DILocalVariable(name: "capacity", arg: 3, scope: !614, file: !178, line: 783, type: !9)
!622 = !DILocation(line: 783, column: 82, scope: !614, inlinedAt: !623)
!623 = !DILocation(line: 586, column: 18, scope: !605)
!624 = !DILocalVariable(name: "alloc", scope: !625, file: !198, line: 214, type: !167, align: 1)
!625 = distinct !DISubprogram(name: "from_raw_parts_in<i32, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$17from_raw_parts_in17h75f8306c22ef906dE", scope: !147, file: !198, line: 214, type: !626, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !44, templateParams: !169, declaration: !628, retainedNodes: !629)
!626 = !DISubroutineType(types: !627)
!627 = !{!147, !190, !9, !167}
!628 = !DISubprogram(name: "from_raw_parts_in<i32, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$17from_raw_parts_in17h75f8306c22ef906dE", scope: !147, file: !198, line: 214, type: !626, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !169)
!629 = !{!630, !631, !624}
!630 = !DILocalVariable(name: "ptr", arg: 1, scope: !625, file: !198, line: 214, type: !190)
!631 = !DILocalVariable(name: "capacity", arg: 2, scope: !625, file: !198, line: 214, type: !9)
!632 = !DILocation(line: 214, column: 67, scope: !625, inlinedAt: !633)
!633 = !DILocation(line: 784, column: 29, scope: !614, inlinedAt: !623)
!634 = !DILocation(line: 585, column: 34, scope: !605)
!635 = !DILocation(line: 783, column: 37, scope: !614, inlinedAt: !623)
!636 = !DILocation(line: 214, column: 37, scope: !625, inlinedAt: !633)
!637 = !DILocalVariable(name: "ptr", arg: 1, scope: !638, file: !209, line: 88, type: !190)
!638 = distinct !DISubprogram(name: "new_unchecked<i32>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17hc7f39688dec6e124E", scope: !151, file: !209, line: 88, type: !639, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !44, templateParams: !160, declaration: !641, retainedNodes: !642)
!639 = !DISubroutineType(types: !640)
!640 = !{!151, !190}
!641 = !DISubprogram(name: "new_unchecked<i32>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17hc7f39688dec6e124E", scope: !151, file: !209, line: 88, type: !639, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !160)
!642 = !{!637}
!643 = !DILocation(line: 88, column: 39, scope: !638, inlinedAt: !644)
!644 = !DILocation(line: 215, column: 30, scope: !625, inlinedAt: !633)
!645 = !DILocalVariable(name: "ptr", arg: 1, scope: !646, file: !219, line: 197, type: !190)
!646 = distinct !DISubprogram(name: "new_unchecked<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hb7b7334af7c527b2E", scope: !155, file: !219, line: 197, type: !647, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !44, templateParams: !160, declaration: !649, retainedNodes: !650)
!647 = !DISubroutineType(types: !648)
!648 = !{!155, !190}
!649 = !DISubprogram(name: "new_unchecked<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hb7b7334af7c527b2E", scope: !155, file: !219, line: 197, type: !647, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !160)
!650 = !{!645}
!651 = !DILocation(line: 197, column: 39, scope: !646, inlinedAt: !652)
!652 = !DILocation(line: 90, column: 36, scope: !638, inlinedAt: !644)
!653 = !DILocalVariable(name: "ptr", arg: 1, scope: !654, file: !219, line: 200, type: !190)
!654 = !DILexicalBlockFile(scope: !655, file: !219, discriminator: 0)
!655 = distinct !DISubprogram(name: "runtime<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h80fe4463f063fc9dE", scope: !507, file: !434, line: 2507, type: !656, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !44, templateParams: !160, retainedNodes: !658)
!656 = !DISubroutineType(types: !657)
!657 = !{null, !190}
!658 = !{!653}
!659 = !DILocation(line: 200, column: 13, scope: !654, inlinedAt: !660)
!660 = !DILocation(line: 2519, column: 13, scope: !661, inlinedAt: !652)
!661 = !DILexicalBlockFile(scope: !646, file: !434, discriminator: 0)
!662 = !DILocalVariable(name: "self", arg: 1, scope: !663, file: !242, line: 34, type: !190)
!663 = distinct !DISubprogram(name: "is_null<i32>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h20e51ee65feb3282E", scope: !243, file: !242, line: 34, type: !575, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !44, templateParams: !160, retainedNodes: !664)
!664 = !{!662}
!665 = !DILocation(line: 34, column: 26, scope: !663, inlinedAt: !666)
!666 = !DILocation(line: 200, column: 138, scope: !654, inlinedAt: !660)
!667 = !DILocation(line: 585, column: 47, scope: !605)
!668 = !DILocation(line: 783, column: 50, scope: !614, inlinedAt: !623)
!669 = !DILocation(line: 585, column: 62, scope: !605)
!670 = !DILocation(line: 783, column: 65, scope: !614, inlinedAt: !623)
!671 = !DILocation(line: 214, column: 50, scope: !625, inlinedAt: !633)
!672 = !DILocation(line: 201, column: 13, scope: !646, inlinedAt: !652)
!673 = !DILocation(line: 90, column: 18, scope: !638, inlinedAt: !644)
!674 = !DILocation(line: 215, column: 9, scope: !625, inlinedAt: !633)
!675 = !DILocation(line: 784, column: 18, scope: !614, inlinedAt: !623)
!676 = !DILocation(line: 587, column: 6, scope: !605)
!677 = distinct !DISubprogram(name: "main", linkageName: "_ZN35c_malloc_rust_vec_from_raw_parts_ub4main17hbe618e4440515d5eE", scope: !679, file: !678, line: 7, type: !21, scopeLine: 7, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !44, templateParams: !23, retainedNodes: !680)
!678 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "0220915f28d711f49f7c7deb8186145e")
!679 = !DINamespace(name: "c_malloc_rust_vec_from_raw_parts_ub", scope: null)
!680 = !{!681, !683}
!681 = !DILocalVariable(name: "p", scope: !682, file: !678, line: 9, type: !190, align: 8)
!682 = distinct !DILexicalBlock(scope: !677, file: !678, line: 9, column: 9)
!683 = !DILocalVariable(name: "v", scope: !684, file: !678, line: 11, type: !142, align: 8)
!684 = distinct !DILexicalBlock(scope: !682, file: !678, line: 11, column: 9)
!685 = !DILocation(line: 11, column: 13, scope: !684)
!686 = !DILocation(line: 9, column: 17, scope: !677)
!687 = !DILocation(line: 9, column: 13, scope: !682)
!688 = !DILocation(line: 10, column: 12, scope: !682)
!689 = !DILocation(line: 11, column: 17, scope: !682)
!690 = !DILocalVariable(name: "x", arg: 1, scope: !691, file: !692, line: 100, type: !756)
!691 = distinct !DISubprogram(name: "new_debug<alloc::vec::Vec<i32, alloc::alloc::Global>>", linkageName: "_ZN4core3fmt2rt8Argument9new_debug17h476fe146367f376aE", scope: !693, file: !692, line: 100, type: !754, scopeLine: 100, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !44, templateParams: !174, declaration: !757, retainedNodes: !758)
!692 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/fmt/rt.rs", directory: "", checksumkind: CSK_MD5, checksum: "31eddffc1303c18bd294e608e49a0de2")
!693 = !DICompositeType(tag: DW_TAG_structure_type, name: "Argument", scope: !48, file: !2, size: 128, align: 64, elements: !694, templateParams: !23, identifier: "8d158269e4a7bd386dd968e9159c9787")
!694 = !{!695, !699}
!695 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !693, file: !2, baseType: !696, size: 64, align: 64)
!696 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::fmt::rt::{extern#0}::Opaque", baseType: !697, size: 64, align: 64, dwarfAddressSpace: 0)
!697 = !DICompositeType(tag: DW_TAG_structure_type, name: "Opaque", scope: !698, file: !2, align: 8, elements: !23, identifier: "8a9c2db0a12a902ebdcb0dbeb6c24f71")
!698 = !DINamespace(name: "{extern#0}", scope: !48)
!699 = !DIDerivedType(tag: DW_TAG_member, name: "formatter", scope: !693, file: !2, baseType: !700, size: 64, align: 64, offset: 64)
!700 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "fn(&core::fmt::rt::{extern#0}::Opaque, &mut core::fmt::Formatter) -> core::result::Result<(), core::fmt::Error>", baseType: !701, size: 64, align: 64, dwarfAddressSpace: 0)
!701 = !DISubroutineType(types: !702)
!702 = !{!703, !696, !721}
!703 = !DICompositeType(tag: DW_TAG_structure_type, name: "Result<(), core::fmt::Error>", scope: !704, file: !2, size: 8, align: 8, elements: !705, templateParams: !23, identifier: "c16cd1ddb2cfd6554219dea51577a2e8")
!704 = !DINamespace(name: "result", scope: !50)
!705 = !{!706}
!706 = !DICompositeType(tag: DW_TAG_variant_part, scope: !703, file: !2, size: 8, align: 8, elements: !707, templateParams: !23, identifier: "a4ecf398778c2e848e3c1220a4a76b61", discriminator: !720)
!707 = !{!708, !716}
!708 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !706, file: !2, baseType: !709, size: 8, align: 8, extraData: i128 0)
!709 = !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !703, file: !2, size: 8, align: 8, elements: !710, templateParams: !712, identifier: "3ffb1052c90972388064fd146e2f8322")
!710 = !{!711}
!711 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !709, file: !2, baseType: !7, align: 8, offset: 8)
!712 = !{!713, !714}
!713 = !DITemplateTypeParameter(name: "T", type: !7)
!714 = !DITemplateTypeParameter(name: "E", type: !715)
!715 = !DICompositeType(tag: DW_TAG_structure_type, name: "Error", scope: !49, file: !2, align: 8, elements: !23, identifier: "fabf462d593cb7323bab87c5ccae99e5")
!716 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !706, file: !2, baseType: !717, size: 8, align: 8, extraData: i128 1)
!717 = !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !703, file: !2, size: 8, align: 8, elements: !718, templateParams: !712, identifier: "31eded78ee8f6405b3f6b25230fcb7f2")
!718 = !{!719}
!719 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !717, file: !2, baseType: !715, align: 8, offset: 8)
!720 = !DIDerivedType(tag: DW_TAG_member, scope: !703, file: !2, baseType: !51, size: 8, align: 8, flags: DIFlagArtificial)
!721 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut core::fmt::Formatter", baseType: !722, size: 64, align: 64, dwarfAddressSpace: 0)
!722 = !DICompositeType(tag: DW_TAG_structure_type, name: "Formatter", scope: !49, file: !2, size: 512, align: 64, elements: !723, templateParams: !23, identifier: "24db6a957babfa7ad21e87b629d084b9")
!723 = !{!724, !725, !727, !728, !742, !743}
!724 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !722, file: !2, baseType: !461, size: 32, align: 32, offset: 416)
!725 = !DIDerivedType(tag: DW_TAG_member, name: "fill", scope: !722, file: !2, baseType: !726, size: 32, align: 32, offset: 384)
!726 = !DIBasicType(name: "char", size: 32, encoding: DW_ATE_UTF)
!727 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !722, file: !2, baseType: !47, size: 8, align: 8, offset: 448)
!728 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !722, file: !2, baseType: !729, size: 128, align: 64)
!729 = !DICompositeType(tag: DW_TAG_structure_type, name: "Option<usize>", scope: !317, file: !2, size: 128, align: 64, elements: !730, templateParams: !23, identifier: "373286e49741ea7212c919f559823729")
!730 = !{!731}
!731 = !DICompositeType(tag: DW_TAG_variant_part, scope: !729, file: !2, size: 128, align: 64, elements: !732, templateParams: !23, identifier: "27282f56e5ac35eac4208dca9d3e9750", discriminator: !741)
!732 = !{!733, !737}
!733 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !731, file: !2, baseType: !734, size: 128, align: 64, extraData: i128 0)
!734 = !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !729, file: !2, size: 128, align: 64, elements: !23, templateParams: !735, identifier: "940c2d1a2bf03f4fa2ded9c6cfa4dfdb")
!735 = !{!736}
!736 = !DITemplateTypeParameter(name: "T", type: !9)
!737 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !731, file: !2, baseType: !738, size: 128, align: 64, extraData: i128 1)
!738 = !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !729, file: !2, size: 128, align: 64, elements: !739, templateParams: !735, identifier: "2d2e55d78e19b5a1a3da181652619641")
!739 = !{!740}
!740 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !738, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!741 = !DIDerivedType(tag: DW_TAG_member, scope: !729, file: !2, baseType: !60, size: 64, align: 64, flags: DIFlagArtificial)
!742 = !DIDerivedType(tag: DW_TAG_member, name: "precision", scope: !722, file: !2, baseType: !729, size: 128, align: 64, offset: 128)
!743 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !722, file: !2, baseType: !744, size: 128, align: 64, offset: 256)
!744 = !DICompositeType(tag: DW_TAG_structure_type, name: "&mut dyn core::fmt::Write", file: !2, size: 128, align: 64, elements: !745, templateParams: !23, identifier: "2bb765ae47838f245a33dd12f32f1c80")
!745 = !{!746, !749}
!746 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !744, file: !2, baseType: !747, size: 64, align: 64)
!747 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !748, size: 64, align: 64, dwarfAddressSpace: 0)
!748 = !DICompositeType(tag: DW_TAG_structure_type, name: "dyn core::fmt::Write", file: !2, align: 8, elements: !23, identifier: "14b68421bcc4d310326cdecd9e8b251b")
!749 = !DIDerivedType(tag: DW_TAG_member, name: "vtable", scope: !744, file: !2, baseType: !750, size: 64, align: 64, offset: 64)
!750 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&[usize; 3]", baseType: !751, size: 64, align: 64, dwarfAddressSpace: 0)
!751 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 192, align: 64, elements: !752)
!752 = !{!753}
!753 = !DISubrange(count: 3, lowerBound: 0)
!754 = !DISubroutineType(types: !755)
!755 = !{!693, !756}
!756 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::vec::Vec<i32, alloc::alloc::Global>", baseType: !142, size: 64, align: 64, dwarfAddressSpace: 0)
!757 = !DISubprogram(name: "new_debug<alloc::vec::Vec<i32, alloc::alloc::Global>>", linkageName: "_ZN4core3fmt2rt8Argument9new_debug17h476fe146367f376aE", scope: !693, file: !692, line: 100, type: !754, scopeLine: 100, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !174)
!758 = !{!690}
!759 = !DILocation(line: 100, column: 36, scope: !691, inlinedAt: !760)
!760 = distinct !DILocation(line: 12, column: 9, scope: !684)
!761 = !DILocalVariable(name: "x", arg: 1, scope: !762, file: !692, line: 83, type: !756)
!762 = distinct !DISubprogram(name: "new<alloc::vec::Vec<i32, alloc::alloc::Global>>", linkageName: "_ZN4core3fmt2rt8Argument3new17h55ac843f4e2d94ebE", scope: !693, file: !692, line: 83, type: !763, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !44, templateParams: !174, declaration: !768, retainedNodes: !769)
!763 = !DISubroutineType(types: !764)
!764 = !{!693, !756, !765}
!765 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "fn(&alloc::vec::Vec<i32, alloc::alloc::Global>, &mut core::fmt::Formatter) -> core::result::Result<(), core::fmt::Error>", baseType: !766, size: 64, align: 64, dwarfAddressSpace: 0)
!766 = !DISubroutineType(types: !767)
!767 = !{!703, !756, !721}
!768 = !DISubprogram(name: "new<alloc::vec::Vec<i32, alloc::alloc::Global>>", linkageName: "_ZN4core3fmt2rt8Argument3new17h55ac843f4e2d94ebE", scope: !693, file: !692, line: 83, type: !763, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !174)
!769 = !{!761, !770}
!770 = !DILocalVariable(name: "f", arg: 2, scope: !762, file: !692, line: 83, type: !765)
!771 = !DILocation(line: 83, column: 19, scope: !762, inlinedAt: !772)
!772 = distinct !DILocation(line: 101, column: 9, scope: !691, inlinedAt: !760)
!773 = !DILocation(line: 101, column: 22, scope: !691, inlinedAt: !760)
!774 = !DILocation(line: 83, column: 29, scope: !762, inlinedAt: !772)
!775 = !DILocation(line: 92, column: 18, scope: !762, inlinedAt: !772)
!776 = !DILocation(line: 102, column: 6, scope: !691, inlinedAt: !760)
!777 = !{i64 1}
!778 = !DILocation(line: 14, column: 2, scope: !677)
!779 = !DILocation(line: 13, column: 5, scope: !682)
!780 = !DILocation(line: 12, column: 9, scope: !684)
!781 = !DILocation(line: 7, column: 1, scope: !677)
!782 = distinct !DISubprogram(name: "c_alloc_four_i32", scope: !128, file: !128, line: 4, type: !783, scopeLine: 4, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !127, retainedNodes: !23)
!783 = !DISubroutineType(types: !784)
!784 = !{!130}
!785 = !DILocation(line: 5, column: 29, scope: !782)
!786 = !DILocalVariable(name: "p", scope: !782, file: !128, line: 5, type: !130)
!787 = !DILocation(line: 0, scope: !782)
!788 = !DILocation(line: 6, column: 11, scope: !789)
!789 = distinct !DILexicalBlock(scope: !782, file: !128, line: 6, column: 9)
!790 = !DILocation(line: 6, column: 9, scope: !782)
!791 = !DILocation(line: 7, column: 9, scope: !792)
!792 = distinct !DILexicalBlock(scope: !789, file: !128, line: 6, column: 20)
!793 = !DILocation(line: 7, column: 13, scope: !792)
!794 = !DILocation(line: 7, column: 17, scope: !792)
!795 = !DILocation(line: 7, column: 21, scope: !792)
!796 = !DILocation(line: 7, column: 25, scope: !792)
!797 = !DILocation(line: 7, column: 29, scope: !792)
!798 = !DILocation(line: 7, column: 33, scope: !792)
!799 = !DILocation(line: 7, column: 37, scope: !792)
!800 = !DILocation(line: 8, column: 5, scope: !792)
!801 = !DILocation(line: 9, column: 5, scope: !782)
