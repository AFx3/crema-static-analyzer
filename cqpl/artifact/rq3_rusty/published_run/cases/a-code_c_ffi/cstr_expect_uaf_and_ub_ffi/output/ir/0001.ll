; ModuleID = '/tmp/project/target/debug/deps/cstr_cargo-6d397e4115a152c0.ll'
source_filename = "4nasa9z5ambfh9hq"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::ptr::metadata::PtrRepr<[u8]>" = type { [2 x i64] }
%"core::fmt::Arguments<'_>" = type { { ptr, i64 }, { ptr, i64 }, { ptr, i64 } }
%"alloc::ffi::c_str::NulError" = type { %"alloc::vec::Vec<u8>", i64 }
%"alloc::vec::Vec<u8>" = type { { ptr, i64 }, i64 }
%"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>::Ok" = type { [1 x i64], { ptr, i64 } }
%"core::marker::PhantomData<u8>" = type {}
%"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>" = type { ptr, [3 x i64] }
%"core::marker::PhantomData<[u8]>" = type {}
%"alloc::alloc::Global" = type {}
%"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>" = type { [1 x i64], i64, [1 x i64] }
%"alloc::borrow::Cow<'_, str>::Borrowed" = type { [1 x i64], { ptr, i64 } }
%"alloc::borrow::Cow<'_, str>" = type { ptr, [2 x i64] }

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h8625306d68929b05E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hcb9b25a828559e9cE", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h48d71e00121ea182E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h48d71e00121ea182E" }>, align 8, !dbg !0
@alloc_91c7fa63c3cfeaa3c795652d5cf060e4 = private unnamed_addr constant <{ [12 x i8] }> <{ [12 x i8] c"invalid args" }>, align 1
@alloc_560206a49c61adca6f3f0639a12632eb = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_91c7fa63c3cfeaa3c795652d5cf060e4, [8 x i8] c"\0C\00\00\00\00\00\00\00" }>, align 8
@alloc_513570631223a12912d85da2bec3b15a = private unnamed_addr constant <{}> zeroinitializer, align 8
@alloc_33f8616dbd09cdbee3a04bcce5733bbd = private unnamed_addr constant <{ [75 x i8] }> <{ [75 x i8] c"/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/fmt/mod.rs" }>, align 1
@alloc_9045ad2aab67df252f84709a62d3063f = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_33f8616dbd09cdbee3a04bcce5733bbd, [16 x i8] c"K\00\00\00\00\00\00\005\01\00\00\0D\00\00\00" }>, align 8
@vtable.1 = private constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr48drop_in_place$LT$alloc..ffi..c_str..NulError$GT$17h35d07e3e3aa4a43cE", [16 x i8] c" \00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN64_$LT$alloc..ffi..c_str..NulError$u20$as$u20$core..fmt..Debug$GT$3fmt17hfa3fe58b0da03993E" }>, align 8, !dbg !24
@alloc_d65ebdf8306dd67fb4f343077c936b28 = private unnamed_addr constant <{ [4 x i8] }> <{ [4 x i8] c"ciao" }>, align 1
@alloc_91116b45b7d4227e843436099aefbd88 = private unnamed_addr constant <{ [5 x i8] }> <{ [5 x i8] c"nisba" }>, align 1
@alloc_3ba7eeeabd3d9c4a56f56d0cfe62277d = private unnamed_addr constant <{ [11 x i8] }> <{ [11 x i8] c"src/main.rs" }>, align 1
@alloc_5e225cc7687bc5648dd70710e29bec5a = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_3ba7eeeabd3d9c4a56f56d0cfe62277d, [16 x i8] c"\0B\00\00\00\00\00\00\00\0E\00\00\00)\00\00\00" }>, align 8
@alloc_0bbb496b83fb485b04d63c894cb7d8f9 = private unnamed_addr constant <{ [23 x i8] }> <{ [23 x i8] c"Stringa vista in Rust: " }>, align 1
@alloc_49a1e817e911805af64bbc7efb390101 = private unnamed_addr constant <{ [1 x i8] }> <{ [1 x i8] c"\0A" }>, align 1
@alloc_25ed1d066fcda7cdd93015c7f5e486d1 = private unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_0bbb496b83fb485b04d63c894cb7d8f9, [8 x i8] c"\17\00\00\00\00\00\00\00", ptr @alloc_49a1e817e911805af64bbc7efb390101, [8 x i8] c"\01\00\00\00\00\00\00\00" }>, align 8
@alloc_4ed11f17954caf7854f80f02ae34907e = private unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_513570631223a12912d85da2bec3b15a, [8 x i8] zeroinitializer, ptr @alloc_49a1e817e911805af64bbc7efb390101, [8 x i8] c"\01\00\00\00\00\00\00\00" }>, align 8
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: noinline nonlazybind uwtable
define internal void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h2eb73c7137444960E(ptr %f) unnamed_addr #0 !dbg !157 {
start:
  %result.dbg.spill = alloca {}, align 1
  %f.dbg.spill = alloca ptr, align 8
  %dummy.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !170, metadata !DIExpression()), !dbg !178
  store ptr %f, ptr %f.dbg.spill, align 8, !dbg !178
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !164, metadata !DIExpression()), !dbg !180
  call void @llvm.dbg.declare(metadata ptr %result.dbg.spill, metadata !165, metadata !DIExpression()), !dbg !181
  call void @_ZN4core3ops8function6FnOnce9call_once17hd2820b987ad298deE(ptr %f), !dbg !182
  call void asm sideeffect "", "~{memory}"(), !dbg !183, !srcloc !184
  ret void, !dbg !185
}

; Function Attrs: nonlazybind uwtable
define hidden i64 @_ZN3std2rt10lang_start17h8cf98d67d3a98975E(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !dbg !186 {
start:
  %v.dbg.spill = alloca i64, align 8
  %sigpipe.dbg.spill = alloca i8, align 1
  %argv.dbg.spill = alloca ptr, align 8
  %argc.dbg.spill = alloca i64, align 8
  %main.dbg.spill = alloca ptr, align 8
  %_8 = alloca ptr, align 8
  %_5 = alloca i64, align 8
  store ptr %main, ptr %main.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %main.dbg.spill, metadata !193, metadata !DIExpression()), !dbg !199
  store i64 %argc, ptr %argc.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %argc.dbg.spill, metadata !194, metadata !DIExpression()), !dbg !200
  store ptr %argv, ptr %argv.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %argv.dbg.spill, metadata !195, metadata !DIExpression()), !dbg !201
  store i8 %sigpipe, ptr %sigpipe.dbg.spill, align 1
  call void @llvm.dbg.declare(metadata ptr %sigpipe.dbg.spill, metadata !196, metadata !DIExpression()), !dbg !202
  store ptr %main, ptr %_8, align 8, !dbg !203
  %0 = call i64 @_ZN3std2rt19lang_start_internal17h7a7eedd630d50e0eE(ptr align 1 %_8, ptr align 8 @vtable.0, i64 %argc, ptr %argv, i8 %sigpipe), !dbg !204
  store i64 %0, ptr %_5, align 8, !dbg !204
  %v = load i64, ptr %_5, align 8, !dbg !205, !noundef !23
  store i64 %v, ptr %v.dbg.spill, align 8, !dbg !205
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill, metadata !197, metadata !DIExpression()), !dbg !206
  ret i64 %v, !dbg !207
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h48d71e00121ea182E"(ptr align 8 %_1) unnamed_addr #2 !dbg !208 {
start:
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca i8, align 1
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !214, metadata !DIExpression(DW_OP_deref)), !dbg !215
  %_4 = load ptr, ptr %_1, align 8, !dbg !216, !nonnull !23, !noundef !23
  call void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h2eb73c7137444960E(ptr %_4), !dbg !217
  %self = call i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h32ccef046a02d066E"(), !dbg !217
  store i8 %self, ptr %self.dbg.spill, align 1, !dbg !217
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !218, metadata !DIExpression()), !dbg !236
  store ptr %self.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !217
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !238, metadata !DIExpression()), !dbg !247
  %_0 = zext i8 %self to i32, !dbg !249
  ret i32 %_0, !dbg !250
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, i64 } @_ZN4core3ffi5c_str4CStr8from_ptr17h52fd7b38a1fef809E(ptr %ptr) unnamed_addr #2 !dbg !251 {
start:
  %bytes.dbg.spill = alloca { ptr, i64 }, align 8
  %data_address.dbg.spill = alloca ptr, align 8
  %len.dbg.spill2 = alloca i64, align 8
  %data.dbg.spill = alloca ptr, align 8
  %len.dbg.spill = alloca i64, align 8
  %ptr.dbg.spill = alloca ptr, align 8
  %_9 = alloca { ptr, i64 }, align 8
  %_8 = alloca %"core::ptr::metadata::PtrRepr<[u8]>", align 8
  store ptr %ptr, ptr %ptr.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !269, metadata !DIExpression()), !dbg !272
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !273, metadata !DIExpression()), !dbg !284
  %len = call i64 @_ZN4core3ffi5c_str4CStr8from_ptr9strlen_rt17h370cae52b10f9b5dE(ptr %ptr), !dbg !286
  store i64 %len, ptr %len.dbg.spill, align 8, !dbg !286
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !270, metadata !DIExpression()), !dbg !287
  store ptr %ptr, ptr %data.dbg.spill, align 8, !dbg !288
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !289, metadata !DIExpression()), !dbg !303
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !305, metadata !DIExpression()), !dbg !316
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !318, metadata !DIExpression()), !dbg !325
  %len1 = add i64 %len, 1, !dbg !327
  store i64 %len1, ptr %len.dbg.spill2, align 8, !dbg !327
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill2, metadata !302, metadata !DIExpression()), !dbg !328
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill2, metadata !315, metadata !DIExpression()), !dbg !329
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill2, metadata !330, metadata !DIExpression()), !dbg !338
  store ptr %ptr, ptr %data_address.dbg.spill, align 8, !dbg !340
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill, metadata !337, metadata !DIExpression()), !dbg !341
  store ptr %ptr, ptr %_9, align 8, !dbg !342
  %0 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 1, !dbg !342
  store i64 %len1, ptr %0, align 8, !dbg !342
  %1 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 0, !dbg !343
  %2 = load ptr, ptr %1, align 8, !dbg !343, !noundef !23
  %3 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 1, !dbg !343
  %4 = load i64, ptr %3, align 8, !dbg !343, !noundef !23
  %5 = getelementptr inbounds { ptr, i64 }, ptr %_8, i32 0, i32 0, !dbg !343
  store ptr %2, ptr %5, align 8, !dbg !343
  %6 = getelementptr inbounds { ptr, i64 }, ptr %_8, i32 0, i32 1, !dbg !343
  store i64 %4, ptr %6, align 8, !dbg !343
  %7 = getelementptr inbounds { ptr, i64 }, ptr %_8, i32 0, i32 0, !dbg !343
  %bytes.0 = load ptr, ptr %7, align 8, !dbg !343, !noundef !23
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_8, i32 0, i32 1, !dbg !343
  %bytes.1 = load i64, ptr %8, align 8, !dbg !343, !noundef !23
  %9 = getelementptr inbounds { ptr, i64 }, ptr %bytes.dbg.spill, i32 0, i32 0, !dbg !343
  store ptr %bytes.0, ptr %9, align 8, !dbg !343
  %10 = getelementptr inbounds { ptr, i64 }, ptr %bytes.dbg.spill, i32 0, i32 1, !dbg !343
  store i64 %bytes.1, ptr %10, align 8, !dbg !343
  call void @llvm.dbg.declare(metadata ptr %bytes.dbg.spill, metadata !344, metadata !DIExpression()), !dbg !350
  call void @llvm.dbg.declare(metadata ptr %bytes.dbg.spill, metadata !352, metadata !DIExpression()), !dbg !357
  call void @llvm.dbg.declare(metadata ptr %bytes.dbg.spill, metadata !359, metadata !DIExpression()), !dbg !367
  %11 = insertvalue { ptr, i64 } poison, ptr %bytes.0, 0, !dbg !369
  %12 = insertvalue { ptr, i64 } %11, i64 %bytes.1, 1, !dbg !369
  ret { ptr, i64 } %12, !dbg !369
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3fmt9Arguments6new_v117haf05f047cf203e40E(ptr sret(%"core::fmt::Arguments<'_>") align 8 %_0, ptr align 8 %pieces.0, i64 %pieces.1, ptr align 8 %args.0, i64 %args.1) unnamed_addr #2 !dbg !370 {
start:
  %pieces.dbg.spill1 = alloca { ptr, i64 }, align 8
  %args.dbg.spill = alloca { ptr, i64 }, align 8
  %pieces.dbg.spill = alloca { ptr, i64 }, align 8
  %_16 = alloca { ptr, i64 }, align 8
  %_14 = alloca { ptr, i64 }, align 8
  %_12 = alloca %"core::fmt::Arguments<'_>", align 8
  %_3 = alloca i8, align 1
  %0 = getelementptr inbounds { ptr, i64 }, ptr %pieces.dbg.spill, i32 0, i32 0
  store ptr %pieces.0, ptr %0, align 8
  %1 = getelementptr inbounds { ptr, i64 }, ptr %pieces.dbg.spill, i32 0, i32 1
  store i64 %pieces.1, ptr %1, align 8
  call void @llvm.dbg.declare(metadata ptr %pieces.dbg.spill, metadata !498, metadata !DIExpression()), !dbg !500
  %2 = getelementptr inbounds { ptr, i64 }, ptr %args.dbg.spill, i32 0, i32 0
  store ptr %args.0, ptr %2, align 8
  %3 = getelementptr inbounds { ptr, i64 }, ptr %args.dbg.spill, i32 0, i32 1
  store i64 %args.1, ptr %3, align 8
  call void @llvm.dbg.declare(metadata ptr %args.dbg.spill, metadata !499, metadata !DIExpression()), !dbg !501
  %_4 = icmp ult i64 %pieces.1, %args.1, !dbg !502
  br i1 %_4, label %bb1, label %bb2, !dbg !502

bb2:                                              ; preds = %start
  %_9 = add i64 %args.1, 1, !dbg !503
  %_7 = icmp ugt i64 %pieces.1, %_9, !dbg !504
  %4 = zext i1 %_7 to i8, !dbg !502
  store i8 %4, ptr %_3, align 1, !dbg !502
  br label %bb3, !dbg !502

bb1:                                              ; preds = %start
  store i8 1, ptr %_3, align 1, !dbg !502
  br label %bb3, !dbg !502

bb3:                                              ; preds = %bb1, %bb2
  %5 = load i8, ptr %_3, align 1, !dbg !502, !range !505, !noundef !23
  %6 = trunc i8 %5 to i1, !dbg !502
  br i1 %6, label %bb4, label %bb5, !dbg !502

bb5:                                              ; preds = %bb3
  store ptr null, ptr %_14, align 8, !dbg !506
  %7 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !507
  store ptr %pieces.0, ptr %7, align 8, !dbg !507
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !507
  store i64 %pieces.1, ptr %8, align 8, !dbg !507
  %9 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !507
  %10 = load ptr, ptr %9, align 8, !dbg !507, !align !508, !noundef !23
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !507
  %12 = load i64, ptr %11, align 8, !dbg !507
  %13 = getelementptr inbounds %"core::fmt::Arguments<'_>", ptr %_0, i32 0, i32 2, !dbg !507
  %14 = getelementptr inbounds { ptr, i64 }, ptr %13, i32 0, i32 0, !dbg !507
  store ptr %10, ptr %14, align 8, !dbg !507
  %15 = getelementptr inbounds { ptr, i64 }, ptr %13, i32 0, i32 1, !dbg !507
  store i64 %12, ptr %15, align 8, !dbg !507
  %16 = getelementptr inbounds %"core::fmt::Arguments<'_>", ptr %_0, i32 0, i32 1, !dbg !507
  %17 = getelementptr inbounds { ptr, i64 }, ptr %16, i32 0, i32 0, !dbg !507
  store ptr %args.0, ptr %17, align 8, !dbg !507
  %18 = getelementptr inbounds { ptr, i64 }, ptr %16, i32 0, i32 1, !dbg !507
  store i64 %args.1, ptr %18, align 8, !dbg !507
  ret void, !dbg !509

bb4:                                              ; preds = %bb3
  %19 = getelementptr inbounds { ptr, i64 }, ptr %pieces.dbg.spill1, i32 0, i32 0, !dbg !510
  store ptr @alloc_560206a49c61adca6f3f0639a12632eb, ptr %19, align 8, !dbg !510
  %20 = getelementptr inbounds { ptr, i64 }, ptr %pieces.dbg.spill1, i32 0, i32 1, !dbg !510
  store i64 1, ptr %20, align 8, !dbg !510
  call void @llvm.dbg.declare(metadata ptr %pieces.dbg.spill1, metadata !511, metadata !DIExpression()), !dbg !517
  store ptr null, ptr %_16, align 8, !dbg !521
  %21 = getelementptr inbounds { ptr, i64 }, ptr %_12, i32 0, i32 0, !dbg !522
  store ptr @alloc_560206a49c61adca6f3f0639a12632eb, ptr %21, align 8, !dbg !522
  %22 = getelementptr inbounds { ptr, i64 }, ptr %_12, i32 0, i32 1, !dbg !522
  store i64 1, ptr %22, align 8, !dbg !522
  %23 = getelementptr inbounds { ptr, i64 }, ptr %_16, i32 0, i32 0, !dbg !522
  %24 = load ptr, ptr %23, align 8, !dbg !522, !align !508, !noundef !23
  %25 = getelementptr inbounds { ptr, i64 }, ptr %_16, i32 0, i32 1, !dbg !522
  %26 = load i64, ptr %25, align 8, !dbg !522
  %27 = getelementptr inbounds %"core::fmt::Arguments<'_>", ptr %_12, i32 0, i32 2, !dbg !522
  %28 = getelementptr inbounds { ptr, i64 }, ptr %27, i32 0, i32 0, !dbg !522
  store ptr %24, ptr %28, align 8, !dbg !522
  %29 = getelementptr inbounds { ptr, i64 }, ptr %27, i32 0, i32 1, !dbg !522
  store i64 %26, ptr %29, align 8, !dbg !522
  %30 = getelementptr inbounds %"core::fmt::Arguments<'_>", ptr %_12, i32 0, i32 1, !dbg !522
  %31 = getelementptr inbounds { ptr, i64 }, ptr %30, i32 0, i32 0, !dbg !522
  store ptr @alloc_513570631223a12912d85da2bec3b15a, ptr %31, align 8, !dbg !522
  %32 = getelementptr inbounds { ptr, i64 }, ptr %30, i32 0, i32 1, !dbg !522
  store i64 0, ptr %32, align 8, !dbg !522
  call void @_ZN4core9panicking9panic_fmt17he18bda85bf9a5cefE(ptr align 8 %_12, ptr align 8 @alloc_9045ad2aab67df252f84709a62d3063f) #10, !dbg !523
  unreachable, !dbg !523
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hcb9b25a828559e9cE"(ptr %_1) unnamed_addr #2 !dbg !524 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !533, metadata !DIExpression()), !dbg !538
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !534, metadata !DIExpression()), !dbg !538
  %0 = load ptr, ptr %_1, align 8, !dbg !538, !nonnull !23, !noundef !23
  %_0 = call i32 @_ZN4core3ops8function6FnOnce9call_once17hdbf60757cdc264edE(ptr %0), !dbg !538
  ret i32 %_0, !dbg !538
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3ops8function6FnOnce9call_once17hd2820b987ad298deE(ptr %_1) unnamed_addr #2 !dbg !539 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !541, metadata !DIExpression()), !dbg !545
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !542, metadata !DIExpression()), !dbg !545
  call void %_1(), !dbg !545
  ret void, !dbg !545
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_ZN4core3ops8function6FnOnce9call_once17hdbf60757cdc264edE(ptr %0) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !546 {
start:
  %1 = alloca { ptr, i32 }, align 8
  %_2 = alloca {}, align 1
  %_1 = alloca ptr, align 8
  store ptr %0, ptr %_1, align 8
  call void @llvm.dbg.declare(metadata ptr %_1, metadata !550, metadata !DIExpression()), !dbg !552
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !551, metadata !DIExpression()), !dbg !552
  %_0 = invoke i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h48d71e00121ea182E"(ptr align 8 %_1)
          to label %bb1 unwind label %cleanup, !dbg !552

bb3:                                              ; preds = %cleanup
  %2 = load ptr, ptr %1, align 8, !dbg !552, !noundef !23
  %3 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1, !dbg !552
  %4 = load i32, ptr %3, align 8, !dbg !552, !noundef !23
  %5 = insertvalue { ptr, i32 } poison, ptr %2, 0, !dbg !552
  %6 = insertvalue { ptr, i32 } %5, i32 %4, 1, !dbg !552
  resume { ptr, i32 } %6, !dbg !552

cleanup:                                          ; preds = %start
  %7 = landingpad { ptr, i32 }
          cleanup
  %8 = extractvalue { ptr, i32 } %7, 0
  %9 = extractvalue { ptr, i32 } %7, 1
  %10 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 0
  store ptr %8, ptr %10, align 8
  %11 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1
  store i32 %9, ptr %11, align 8
  br label %bb3

bb1:                                              ; preds = %start
  ret i32 %_0, !dbg !552
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr42drop_in_place$LT$alloc..string..String$GT$17h25a6b3f1c28a514cE"(ptr align 8 %_1) unnamed_addr #1 !dbg !553 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !562, metadata !DIExpression()), !dbg !565
  call void @"_ZN4core3ptr46drop_in_place$LT$alloc..vec..Vec$LT$u8$GT$$GT$17h0625a18e324ff20bE"(ptr align 8 %_1), !dbg !565
  ret void, !dbg !565
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr46drop_in_place$LT$alloc..vec..Vec$LT$u8$GT$$GT$17h0625a18e324ff20bE"(ptr align 8 %_1) unnamed_addr #1 personality ptr @rust_eh_personality !dbg !566 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !571, metadata !DIExpression()), !dbg !574
  invoke void @"_ZN70_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h44514aca75d5881aE"(ptr align 8 %_1)
          to label %bb4 unwind label %cleanup, !dbg !574

bb3:                                              ; preds = %cleanup
  invoke void @"_ZN4core3ptr53drop_in_place$LT$alloc..raw_vec..RawVec$LT$u8$GT$$GT$17h8b86d39701a91979E"(ptr align 8 %_1) #11
          to label %bb1 unwind label %terminate, !dbg !574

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
  call void @"_ZN4core3ptr53drop_in_place$LT$alloc..raw_vec..RawVec$LT$u8$GT$$GT$17h8b86d39701a91979E"(ptr align 8 %_1), !dbg !574
  ret void, !dbg !574

terminate:                                        ; preds = %bb3
  %6 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %7 = extractvalue { ptr, i32 } %6, 0
  %8 = extractvalue { ptr, i32 } %6, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #12, !dbg !574
  unreachable, !dbg !574

bb1:                                              ; preds = %bb3
  %9 = load ptr, ptr %0, align 8, !dbg !574, !noundef !23
  %10 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !574
  %11 = load i32, ptr %10, align 8, !dbg !574, !noundef !23
  %12 = insertvalue { ptr, i32 } poison, ptr %9, 0, !dbg !574
  %13 = insertvalue { ptr, i32 } %12, i32 %11, 1, !dbg !574
  resume { ptr, i32 } %13, !dbg !574
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr48drop_in_place$LT$alloc..ffi..c_str..NulError$GT$17h35d07e3e3aa4a43cE"(ptr align 8 %_1) unnamed_addr #1 !dbg !575 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !580, metadata !DIExpression()), !dbg !583
  call void @"_ZN4core3ptr46drop_in_place$LT$alloc..vec..Vec$LT$u8$GT$$GT$17h0625a18e324ff20bE"(ptr align 8 %_1), !dbg !583
  ret void, !dbg !583
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr50drop_in_place$LT$alloc..borrow..Cow$LT$str$GT$$GT$17hf53a940025115e5eE"(ptr align 8 %_1) unnamed_addr #1 !dbg !584 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !605, metadata !DIExpression()), !dbg !608
  %0 = load ptr, ptr %_1, align 8, !dbg !608, !noundef !23
  %1 = ptrtoint ptr %0 to i64, !dbg !608
  %2 = icmp eq i64 %1, 0, !dbg !608
  %_2 = select i1 %2, i64 0, i64 1, !dbg !608
  %3 = icmp eq i64 %_2, 0, !dbg !608
  br i1 %3, label %bb1, label %bb2, !dbg !608

bb1:                                              ; preds = %bb2, %start
  ret void, !dbg !608

bb2:                                              ; preds = %start
  call void @"_ZN4core3ptr42drop_in_place$LT$alloc..string..String$GT$17h25a6b3f1c28a514cE"(ptr align 8 %_1), !dbg !608
  br label %bb1, !dbg !608
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr53drop_in_place$LT$alloc..raw_vec..RawVec$LT$u8$GT$$GT$17h8b86d39701a91979E"(ptr align 8 %_1) unnamed_addr #1 !dbg !609 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !614, metadata !DIExpression()), !dbg !617
  call void @"_ZN77_$LT$alloc..raw_vec..RawVec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h59b29fe10420b00fE"(ptr align 8 %_1), !dbg !617
  ret void, !dbg !617
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h8625306d68929b05E"(ptr align 8 %_1) unnamed_addr #2 !dbg !618 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !622, metadata !DIExpression()), !dbg !625
  ret void, !dbg !625
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, i64 } @"_ZN4core6result19Result$LT$T$C$E$GT$6expect17h466ee2b34e01a9fcE"(ptr align 8 %self, ptr align 1 %msg.0, i64 %msg.1, ptr align 8 %0) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !626 {
start:
  %1 = alloca { ptr, i32 }, align 8
  %t.dbg.spill = alloca { ptr, i64 }, align 8
  %msg.dbg.spill = alloca { ptr, i64 }, align 8
  %e = alloca %"alloc::ffi::c_str::NulError", align 8
  call void @llvm.dbg.declare(metadata ptr %self, metadata !663, metadata !DIExpression()), !dbg !669
  %2 = getelementptr inbounds { ptr, i64 }, ptr %msg.dbg.spill, i32 0, i32 0
  store ptr %msg.0, ptr %2, align 8
  %3 = getelementptr inbounds { ptr, i64 }, ptr %msg.dbg.spill, i32 0, i32 1
  store i64 %msg.1, ptr %3, align 8
  call void @llvm.dbg.declare(metadata ptr %msg.dbg.spill, metadata !664, metadata !DIExpression()), !dbg !670
  call void @llvm.dbg.declare(metadata ptr %e, metadata !667, metadata !DIExpression()), !dbg !671
  %4 = load ptr, ptr %self, align 8, !dbg !672, !noundef !23
  %5 = ptrtoint ptr %4 to i64, !dbg !672
  %6 = icmp eq i64 %5, 0, !dbg !672
  %_3 = select i1 %6, i64 0, i64 1, !dbg !672
  %7 = icmp eq i64 %_3, 0, !dbg !673
  br i1 %7, label %bb3, label %bb1, !dbg !673

bb3:                                              ; preds = %start
  %8 = getelementptr inbounds %"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>::Ok", ptr %self, i32 0, i32 1, !dbg !674
  %9 = getelementptr inbounds { ptr, i64 }, ptr %8, i32 0, i32 0, !dbg !674
  %t.0 = load ptr, ptr %9, align 8, !dbg !674, !nonnull !23, !align !675, !noundef !23
  %10 = getelementptr inbounds { ptr, i64 }, ptr %8, i32 0, i32 1, !dbg !674
  %t.1 = load i64, ptr %10, align 8, !dbg !674, !noundef !23
  %11 = getelementptr inbounds { ptr, i64 }, ptr %t.dbg.spill, i32 0, i32 0, !dbg !674
  store ptr %t.0, ptr %11, align 8, !dbg !674
  %12 = getelementptr inbounds { ptr, i64 }, ptr %t.dbg.spill, i32 0, i32 1, !dbg !674
  store i64 %t.1, ptr %12, align 8, !dbg !674
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !665, metadata !DIExpression()), !dbg !676
  %13 = insertvalue { ptr, i64 } poison, ptr %t.0, 0, !dbg !677
  %14 = insertvalue { ptr, i64 } %13, i64 %t.1, 1, !dbg !677
  ret { ptr, i64 } %14, !dbg !677

bb1:                                              ; preds = %start
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %e, ptr align 8 %self, i64 32, i1 false), !dbg !678
  invoke void @_ZN4core6result13unwrap_failed17h33339fab97dc5db7E(ptr align 1 %msg.0, i64 %msg.1, ptr align 1 %e, ptr align 8 @vtable.1, ptr align 8 %0) #10
          to label %unreachable unwind label %cleanup, !dbg !679

bb4:                                              ; preds = %cleanup
  invoke void @"_ZN4core3ptr48drop_in_place$LT$alloc..ffi..c_str..NulError$GT$17h35d07e3e3aa4a43cE"(ptr align 8 %e) #11
          to label %bb5 unwind label %terminate, !dbg !680

cleanup:                                          ; preds = %bb1
  %15 = landingpad { ptr, i32 }
          cleanup
  %16 = extractvalue { ptr, i32 } %15, 0
  %17 = extractvalue { ptr, i32 } %15, 1
  %18 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 0
  store ptr %16, ptr %18, align 8
  %19 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1
  store i32 %17, ptr %19, align 8
  br label %bb4

unreachable:                                      ; preds = %bb1
  unreachable

terminate:                                        ; preds = %bb4
  %20 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %21 = extractvalue { ptr, i32 } %20, 0
  %22 = extractvalue { ptr, i32 } %20, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #12, !dbg !681
  unreachable, !dbg !681

bb5:                                              ; preds = %bb4
  %23 = load ptr, ptr %1, align 8, !dbg !681, !noundef !23
  %24 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1, !dbg !681
  %25 = load i32, ptr %24, align 8, !dbg !681, !noundef !23
  %26 = insertvalue { ptr, i32 } poison, ptr %23, 0, !dbg !681
  %27 = insertvalue { ptr, i32 } %26, i32 %25, 1, !dbg !681
  resume { ptr, i32 } %27, !dbg !681

bb2:                                              ; No predecessors!
  unreachable, !dbg !672
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h32ccef046a02d066E"() unnamed_addr #2 !dbg !682 {
start:
  %_1.dbg.spill = alloca {}, align 1
  %self.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !687, metadata !DIExpression()), !dbg !689
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !688, metadata !DIExpression()), !dbg !689
  ret i8 0, !dbg !690
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @"_ZN58_$LT$alloc..string..String$u20$as$u20$core..fmt..Debug$GT$3fmt17hf80a9b0967fff266E"(ptr align 8 %self, ptr align 8 %f) unnamed_addr #2 !dbg !691 {
start:
  %v.dbg.spill = alloca { ptr, i64 }, align 8
  %data_address.dbg.spill = alloca ptr, align 8
  %len.dbg.spill = alloca i64, align 8
  %data.dbg.spill = alloca ptr, align 8
  %self.dbg.spill5 = alloca ptr, align 8
  %self.dbg.spill3 = alloca %"core::marker::PhantomData<u8>", align 1
  %f.dbg.spill = alloca ptr, align 8
  %self.ref0.dbg.spill2 = alloca ptr, align 8
  %self.ref0.dbg.spill1 = alloca ptr, align 8
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  %_14 = alloca { ptr, i64 }, align 8
  %_13 = alloca %"core::ptr::metadata::PtrRepr<[u8]>", align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !698, metadata !DIExpression()), !dbg !700
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !701, metadata !DIExpression()), !dbg !707
  %0 = load ptr, ptr %self.dbg.spill, align 8, !nonnull !23, !align !508, !noundef !23
  store ptr %0, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !709, metadata !DIExpression()), !dbg !717
  %1 = load ptr, ptr %self.dbg.spill, align 8, !nonnull !23, !align !508, !noundef !23
  store ptr %1, ptr %self.ref0.dbg.spill1, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill1, metadata !719, metadata !DIExpression()), !dbg !725
  %2 = load ptr, ptr %self.dbg.spill, align 8, !nonnull !23, !align !508, !noundef !23
  store ptr %2, ptr %self.ref0.dbg.spill2, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill2, metadata !727, metadata !DIExpression()), !dbg !736
  store ptr %f, ptr %f.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !699, metadata !DIExpression()), !dbg !738
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !739, metadata !DIExpression()), !dbg !746
  %self4 = load ptr, ptr %self, align 8, !dbg !748, !nonnull !23, !noundef !23
  store ptr %self4, ptr %self.dbg.spill5, align 8, !dbg !748
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill5, metadata !739, metadata !DIExpression()), !dbg !746
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill5, metadata !749, metadata !DIExpression()), !dbg !756
  store ptr %self4, ptr %data.dbg.spill, align 8, !dbg !758
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !759, metadata !DIExpression()), !dbg !763
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !765, metadata !DIExpression()), !dbg !769
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !771, metadata !DIExpression()), !dbg !774
  %3 = getelementptr inbounds %"alloc::vec::Vec<u8>", ptr %self, i32 0, i32 1, !dbg !776
  %len = load i64, ptr %3, align 8, !dbg !776, !noundef !23
  store i64 %len, ptr %len.dbg.spill, align 8, !dbg !776
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !762, metadata !DIExpression()), !dbg !777
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !768, metadata !DIExpression()), !dbg !778
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !779, metadata !DIExpression()), !dbg !783
  store ptr %self4, ptr %data_address.dbg.spill, align 8, !dbg !785
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill, metadata !782, metadata !DIExpression()), !dbg !786
  store ptr %self4, ptr %_14, align 8, !dbg !787
  %4 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !787
  store i64 %len, ptr %4, align 8, !dbg !787
  %5 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !788
  %6 = load ptr, ptr %5, align 8, !dbg !788, !noundef !23
  %7 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !788
  %8 = load i64, ptr %7, align 8, !dbg !788, !noundef !23
  %9 = getelementptr inbounds { ptr, i64 }, ptr %_13, i32 0, i32 0, !dbg !788
  store ptr %6, ptr %9, align 8, !dbg !788
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_13, i32 0, i32 1, !dbg !788
  store i64 %8, ptr %10, align 8, !dbg !788
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_13, i32 0, i32 0, !dbg !788
  %v.0 = load ptr, ptr %11, align 8, !dbg !788, !noundef !23
  %12 = getelementptr inbounds { ptr, i64 }, ptr %_13, i32 0, i32 1, !dbg !788
  %v.1 = load i64, ptr %12, align 8, !dbg !788, !noundef !23
  %13 = getelementptr inbounds { ptr, i64 }, ptr %v.dbg.spill, i32 0, i32 0, !dbg !788
  store ptr %v.0, ptr %13, align 8, !dbg !788
  %14 = getelementptr inbounds { ptr, i64 }, ptr %v.dbg.spill, i32 0, i32 1, !dbg !788
  store i64 %v.1, ptr %14, align 8, !dbg !788
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill, metadata !789, metadata !DIExpression()), !dbg !797
  %_0 = call zeroext i1 @"_ZN40_$LT$str$u20$as$u20$core..fmt..Debug$GT$3fmt17h3b5ee477b7c6e0c7E"(ptr align 1 %v.0, i64 %v.1, ptr align 8 %f), !dbg !799
  ret i1 %_0, !dbg !800
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN5alloc3ffi5c_str7CString3new17h9c9aab13dd29e27dE(ptr sret(%"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>") align 8 %_0, ptr align 1 %t.0, i64 %t.1) unnamed_addr #1 !dbg !801 {
start:
  %t.dbg.spill = alloca { ptr, i64 }, align 8
  %0 = getelementptr inbounds { ptr, i64 }, ptr %t.dbg.spill, i32 0, i32 0
  store ptr %t.0, ptr %0, align 8
  %1 = getelementptr inbounds { ptr, i64 }, ptr %t.dbg.spill, i32 0, i32 1
  store i64 %t.1, ptr %1, align 8
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !809, metadata !DIExpression()), !dbg !810
  call void @"_ZN72_$LT$$RF$str$u20$as$u20$alloc..ffi..c_str..CString..new..SpecNewImpl$GT$13spec_new_impl17h881cfc9fee206543E"(ptr sret(%"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>") align 8 %_0, ptr align 1 %t.0, i64 %t.1), !dbg !811
  ret void, !dbg !812
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @_ZN5alloc3ffi5c_str7CString8into_raw17h057da91845677656E(ptr align 1 %self.0, i64 %self.1) unnamed_addr #2 !dbg !813 {
start:
  %reference.dbg.spill = alloca { ptr, i64 }, align 8
  %self.dbg.spill6 = alloca { ptr, i64 }, align 8
  %b.dbg.spill = alloca { ptr, i64 }, align 8
  %leaked.dbg.spill = alloca %"core::marker::PhantomData<[u8]>", align 1
  %self.dbg.spill3 = alloca %"core::marker::PhantomData<[u8]>", align 1
  %self.ref0.dbg.spill2 = alloca ptr, align 8
  %src.ref0.dbg.spill = alloca ptr, align 8
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca { ptr, i64 }, align 8
  %leaked = alloca { ptr, i64 }, align 8
  %self = alloca { ptr, i64 }, align 8
  %this = alloca { ptr, i64 }, align 8
  %src.dbg.spill = alloca %"alloc::alloc::Global", align 1
  %alloc.dbg.spill1 = alloca %"alloc::alloc::Global", align 1
  %alloc.dbg.spill = alloca %"alloc::alloc::Global", align 1
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !820, metadata !DIExpression()), !dbg !847
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill1, metadata !855, metadata !DIExpression()), !dbg !866
  call void @llvm.dbg.declare(metadata ptr %src.dbg.spill, metadata !868, metadata !DIExpression()), !dbg !877
  %0 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill, i32 0, i32 0, !dbg !877
  store ptr %self.0, ptr %0, align 8, !dbg !877
  %1 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill, i32 0, i32 1, !dbg !877
  store i64 %self.1, ptr %1, align 8, !dbg !877
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !819, metadata !DIExpression()), !dbg !879
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !880, metadata !DIExpression()), !dbg !894
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !896, metadata !DIExpression()), !dbg !903
  call void @llvm.dbg.declare(metadata ptr %this, metadata !886, metadata !DIExpression()), !dbg !905
  store ptr %this, ptr %self.ref0.dbg.spill, align 8, !dbg !877
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !906, metadata !DIExpression()), !dbg !915
  store ptr %this, ptr %src.ref0.dbg.spill, align 8, !dbg !877
  call void @llvm.dbg.declare(metadata ptr %src.ref0.dbg.spill, metadata !917, metadata !DIExpression()), !dbg !926
  store ptr %self, ptr %self.ref0.dbg.spill2, align 8, !dbg !877
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill2, metadata !928, metadata !DIExpression()), !dbg !939
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !951, metadata !DIExpression()), !dbg !957
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !838, metadata !DIExpression()), !dbg !959
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !960, metadata !DIExpression()), !dbg !966
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !975, metadata !DIExpression()), !dbg !978
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !980, metadata !DIExpression()), !dbg !986
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !838, metadata !DIExpression()), !dbg !959
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !975, metadata !DIExpression()), !dbg !978
  %2 = getelementptr inbounds { ptr, i64 }, ptr %this, i32 0, i32 0, !dbg !988
  store ptr %self.0, ptr %2, align 8, !dbg !988
  %3 = getelementptr inbounds { ptr, i64 }, ptr %this, i32 0, i32 1, !dbg !988
  store i64 %self.1, ptr %3, align 8, !dbg !988
  %4 = getelementptr inbounds { ptr, i64 }, ptr %this, i32 0, i32 0, !dbg !989
  %b.0 = load ptr, ptr %4, align 8, !dbg !989, !nonnull !23, !align !675, !noundef !23
  %5 = getelementptr inbounds { ptr, i64 }, ptr %this, i32 0, i32 1, !dbg !989
  %b.1 = load i64, ptr %5, align 8, !dbg !989, !noundef !23
  %6 = getelementptr inbounds { ptr, i64 }, ptr %b.dbg.spill, i32 0, i32 0, !dbg !989
  store ptr %b.0, ptr %6, align 8, !dbg !989
  %7 = getelementptr inbounds { ptr, i64 }, ptr %b.dbg.spill, i32 0, i32 1, !dbg !989
  store i64 %b.1, ptr %7, align 8, !dbg !989
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !853, metadata !DIExpression()), !dbg !990
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !837, metadata !DIExpression()), !dbg !991
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !865, metadata !DIExpression()), !dbg !992
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !949, metadata !DIExpression()), !dbg !993
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !994, metadata !DIExpression()), !dbg !1000
  %8 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 0, !dbg !1001
  store ptr %b.0, ptr %8, align 8, !dbg !1001
  %9 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !1001
  store i64 %b.1, ptr %9, align 8, !dbg !1001
  %10 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 0, !dbg !940
  %self.04 = load ptr, ptr %10, align 8, !dbg !940, !nonnull !23, !noundef !23
  %11 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !940
  %self.15 = load i64, ptr %11, align 8, !dbg !940, !noundef !23
  %12 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill6, i32 0, i32 0, !dbg !940
  store ptr %self.04, ptr %12, align 8, !dbg !940
  %13 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill6, i32 0, i32 1, !dbg !940
  store i64 %self.15, ptr %13, align 8, !dbg !940
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill6, metadata !951, metadata !DIExpression()), !dbg !957
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill6, metadata !1002, metadata !DIExpression()), !dbg !1005
  %14 = getelementptr inbounds { ptr, i64 }, ptr %reference.dbg.spill, i32 0, i32 0, !dbg !1007
  store ptr %self.04, ptr %14, align 8, !dbg !1007
  %15 = getelementptr inbounds { ptr, i64 }, ptr %reference.dbg.spill, i32 0, i32 1, !dbg !1007
  store i64 %self.15, ptr %15, align 8, !dbg !1007
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !973, metadata !DIExpression()), !dbg !1008
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !1009, metadata !DIExpression()), !dbg !1015
  %16 = getelementptr inbounds { ptr, i64 }, ptr %leaked, i32 0, i32 0, !dbg !1017
  store ptr %self.04, ptr %16, align 8, !dbg !1017
  %17 = getelementptr inbounds { ptr, i64 }, ptr %leaked, i32 0, i32 1, !dbg !1017
  store i64 %self.15, ptr %17, align 8, !dbg !1017
  %18 = getelementptr inbounds { ptr, i64 }, ptr %leaked, i32 0, i32 0, !dbg !1018
  %_13.0 = load ptr, ptr %18, align 8, !dbg !1018, !noundef !23
  %19 = getelementptr inbounds { ptr, i64 }, ptr %leaked, i32 0, i32 1, !dbg !1018
  %_13.1 = load i64, ptr %19, align 8, !dbg !1018, !noundef !23
  ret ptr %_13.0, !dbg !1019
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17h5f659868775e12b7E"(ptr sret(%"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>") align 8 %_0, ptr align 8 %self) unnamed_addr #1 !dbg !1020 {
start:
  %ptr.dbg.spill10 = alloca ptr, align 8
  %ptr.dbg.spill9 = alloca ptr, align 8
  %ptr.dbg.spill = alloca ptr, align 8
  %self.dbg.spill8 = alloca ptr, align 8
  %size.dbg.spill = alloca i64, align 8
  %rhs.dbg.spill = alloca i64, align 8
  %self.dbg.spill6 = alloca i64, align 8
  %align.dbg.spill = alloca i64, align 8
  %self.dbg.spill5 = alloca %"core::marker::PhantomData<u8>", align 1
  %self.dbg.spill4 = alloca %"core::marker::PhantomData<u8>", align 1
  %self.dbg.spill3 = alloca %"core::marker::PhantomData<u8>", align 1
  %self.dbg.spill = alloca ptr, align 8
  %self2 = alloca ptr, align 8
  %self1 = alloca ptr, align 8
  %_11 = alloca ptr, align 8
  %_10 = alloca { ptr, { i64, i64 } }, align 8
  %layout = alloca { i64, i64 }, align 8
  %_2 = alloca i8, align 1
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1051, metadata !DIExpression()), !dbg !1058
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !1056, metadata !DIExpression()), !dbg !1059
  call void @llvm.dbg.declare(metadata ptr %self1, metadata !1060, metadata !DIExpression()), !dbg !1063
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !1073, metadata !DIExpression()), !dbg !1084
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !1086, metadata !DIExpression()), !dbg !1090
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !1092, metadata !DIExpression()), !dbg !1095
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !1097, metadata !DIExpression()), !dbg !1100
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !1092, metadata !DIExpression()), !dbg !1095
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill4, metadata !1073, metadata !DIExpression()), !dbg !1084
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill4, metadata !1086, metadata !DIExpression()), !dbg !1090
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill5, metadata !1071, metadata !DIExpression()), !dbg !1102
  br i1 false, label %bb1, label %bb2, !dbg !1103

bb2:                                              ; preds = %start
  %0 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !1104
  %_4 = load i64, ptr %0, align 8, !dbg !1104, !noundef !23
  %_3 = icmp eq i64 %_4, 0, !dbg !1104
  %1 = zext i1 %_3 to i8, !dbg !1103
  store i8 %1, ptr %_2, align 1, !dbg !1103
  br label %bb3, !dbg !1103

bb1:                                              ; preds = %start
  store i8 1, ptr %_2, align 1, !dbg !1103
  br label %bb3, !dbg !1103

bb3:                                              ; preds = %bb1, %bb2
  %2 = load i8, ptr %_2, align 1, !dbg !1103, !range !505, !noundef !23
  %3 = trunc i8 %2 to i1, !dbg !1103
  br i1 %3, label %bb4, label %bb5, !dbg !1103

bb5:                                              ; preds = %bb3
  store i64 1, ptr %align.dbg.spill, align 8, !dbg !1105
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1052, metadata !DIExpression()), !dbg !1111
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1112, metadata !DIExpression()), !dbg !1120
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1122, metadata !DIExpression()), !dbg !1129
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1131, metadata !DIExpression()), !dbg !1140
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1143, metadata !DIExpression()), !dbg !1153
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1155, metadata !DIExpression()), !dbg !1161
  store i64 1, ptr %self.dbg.spill6, align 8, !dbg !1163
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill6, metadata !1166, metadata !DIExpression()), !dbg !1173
  %4 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !1175
  %rhs = load i64, ptr %4, align 8, !dbg !1175, !noundef !23
  store i64 %rhs, ptr %rhs.dbg.spill, align 8, !dbg !1175
  call void @llvm.dbg.declare(metadata ptr %rhs.dbg.spill, metadata !1172, metadata !DIExpression()), !dbg !1173
  %size = mul nuw i64 1, %rhs, !dbg !1173
  store i64 %size, ptr %size.dbg.spill, align 8, !dbg !1173
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1054, metadata !DIExpression()), !dbg !1176
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1119, metadata !DIExpression()), !dbg !1177
  %5 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1178
  store i64 %size, ptr %5, align 8, !dbg !1178
  store i64 1, ptr %layout, align 8, !dbg !1178
  %self7 = load ptr, ptr %self, align 8, !dbg !1179, !nonnull !23, !noundef !23
  store ptr %self7, ptr %self.dbg.spill8, align 8, !dbg !1179
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !1071, metadata !DIExpression()), !dbg !1102
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !1180, metadata !DIExpression()), !dbg !1186
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !1188, metadata !DIExpression()), !dbg !1191
  store ptr %self7, ptr %ptr.dbg.spill, align 8, !dbg !1193
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1194, metadata !DIExpression()), !dbg !1200
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1202, metadata !DIExpression()), !dbg !1210
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1213, metadata !DIExpression()), !dbg !1221
  store ptr %self7, ptr %self1, align 8, !dbg !1223
  %_20 = load ptr, ptr %self1, align 8, !dbg !1224, !noundef !23
  store ptr %_20, ptr %ptr.dbg.spill9, align 8, !dbg !1224
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !1225, metadata !DIExpression()), !dbg !1231
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !1233, metadata !DIExpression()), !dbg !1236
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !1238, metadata !DIExpression()), !dbg !1242
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !1245, metadata !DIExpression()), !dbg !1248
  store ptr %_20, ptr %self2, align 8, !dbg !1250
  %_25 = load ptr, ptr %self2, align 8, !dbg !1251, !noundef !23
  store ptr %_25, ptr %ptr.dbg.spill10, align 8, !dbg !1251
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill10, metadata !1252, metadata !DIExpression()), !dbg !1255
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill10, metadata !1257, metadata !DIExpression()), !dbg !1261
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill10, metadata !1264, metadata !DIExpression()), !dbg !1267
  store ptr %_25, ptr %_11, align 8, !dbg !1269
  %6 = load ptr, ptr %_11, align 8, !dbg !1270, !nonnull !23, !noundef !23
  store ptr %6, ptr %_10, align 8, !dbg !1270
  %7 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !1270
  %8 = load i64, ptr %7, align 8, !dbg !1270, !range !1271, !noundef !23
  %9 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1270
  %10 = load i64, ptr %9, align 8, !dbg !1270, !noundef !23
  %11 = getelementptr inbounds { ptr, { i64, i64 } }, ptr %_10, i32 0, i32 1, !dbg !1270
  %12 = getelementptr inbounds { i64, i64 }, ptr %11, i32 0, i32 0, !dbg !1270
  store i64 %8, ptr %12, align 8, !dbg !1270
  %13 = getelementptr inbounds { i64, i64 }, ptr %11, i32 0, i32 1, !dbg !1270
  store i64 %10, ptr %13, align 8, !dbg !1270
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_10, i64 24, i1 false), !dbg !1272
  br label %bb6, !dbg !1273

bb4:                                              ; preds = %bb3
  %14 = getelementptr inbounds %"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", ptr %_0, i32 0, i32 1, !dbg !1274
  store i64 0, ptr %14, align 8, !dbg !1274
  br label %bb6, !dbg !1273

bb6:                                              ; preds = %bb4, %bb5
  ret void, !dbg !1275
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17he9ab2dba697873f4E"(ptr align 1 %self, ptr %ptr, i64 %layout.0, i64 %layout.1) unnamed_addr #2 !dbg !1276 {
start:
  %self.ref0.dbg.spill7 = alloca ptr, align 8
  %self.ref0.dbg.spill6 = alloca ptr, align 8
  %layout.dbg.spill5 = alloca i64, align 8
  %self.ref0.dbg.spill4 = alloca ptr, align 8
  %self.ref0.dbg.spill3 = alloca ptr, align 8
  %layout.dbg.spill2 = alloca i64, align 8
  %ptr.dbg.spill1 = alloca ptr, align 8
  %self.ref0.dbg.spill = alloca ptr, align 8
  %layout.dbg.spill = alloca { i64, i64 }, align 8
  %ptr.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  %_8 = alloca i64, align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1283, metadata !DIExpression()), !dbg !1286
  store ptr %ptr, ptr %ptr.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1284, metadata !DIExpression()), !dbg !1287
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1288, metadata !DIExpression()), !dbg !1291
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0
  store i64 %layout.0, ptr %0, align 8
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1
  store i64 %layout.1, ptr %1, align 8
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !1285, metadata !DIExpression()), !dbg !1293
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1294, metadata !DIExpression()), !dbg !1302
  %2 = icmp eq i64 %layout.1, 0, !dbg !1304
  br i1 %2, label %bb2, label %bb1, !dbg !1304

bb2:                                              ; preds = %start
  br label %bb3, !dbg !1305

bb1:                                              ; preds = %start
  store ptr %ptr, ptr %ptr.dbg.spill1, align 8, !dbg !1306
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill1, metadata !1307, metadata !DIExpression()), !dbg !1313
  store i64 %layout.1, ptr %layout.dbg.spill2, align 8, !dbg !1315
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill2, metadata !1312, metadata !DIExpression()), !dbg !1316
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill3, align 8, !dbg !1315
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill3, metadata !1317, metadata !DIExpression()), !dbg !1320
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill4, align 8, !dbg !1315
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill4, metadata !1322, metadata !DIExpression()), !dbg !1326
  store i64 %layout.0, ptr %layout.dbg.spill5, align 8, !dbg !1315
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !1312, metadata !DIExpression()), !dbg !1316
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill6, align 8, !dbg !1315
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill6, metadata !1317, metadata !DIExpression()), !dbg !1320
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill7, align 8, !dbg !1315
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill7, metadata !1322, metadata !DIExpression()), !dbg !1326
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !1328, metadata !DIExpression()), !dbg !1334
  store i64 %layout.0, ptr %_8, align 8, !dbg !1336
  %_9 = load i64, ptr %_8, align 8, !dbg !1336, !range !1271, !noundef !23
  %_10 = icmp uge i64 %_9, 1, !dbg !1336
  %_11 = icmp ule i64 %_9, -9223372036854775808, !dbg !1336
  %_12 = and i1 %_10, %_11, !dbg !1336
  call void @llvm.assume(i1 %_12), !dbg !1336
  call void @__rust_dealloc(ptr %ptr, i64 %layout.1, i64 %_9) #13, !dbg !1337
  br label %bb3, !dbg !1305

bb3:                                              ; preds = %bb1, %bb2
  ret void, !dbg !1338
}

; Function Attrs: nonlazybind uwtable
define internal zeroext i1 @"_ZN64_$LT$alloc..borrow..Cow$LT$B$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17h2c04623c428c369aE"(ptr align 8 %self, ptr align 8 %f) unnamed_addr #1 !dbg !1339 {
start:
  %f.dbg.spill = alloca ptr, align 8
  %self.ref0.dbg.spill = alloca ptr, align 8
  %o.ref0.dbg.spill = alloca ptr, align 8
  %b.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  %_0 = alloca i8, align 1
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1346, metadata !DIExpression()), !dbg !1353
  %0 = load ptr, ptr %self.dbg.spill, align 8, !nonnull !23, !align !508, !noundef !23
  %1 = getelementptr inbounds %"alloc::borrow::Cow<'_, str>::Borrowed", ptr %0, i32 0, i32 1
  store ptr %1, ptr %b.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %b.ref0.dbg.spill, metadata !1348, metadata !DIExpression()), !dbg !1354
  %2 = load ptr, ptr %self.dbg.spill, align 8, !nonnull !23, !align !508, !noundef !23
  store ptr %2, ptr %o.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %o.ref0.dbg.spill, metadata !1351, metadata !DIExpression()), !dbg !1355
  %3 = load ptr, ptr %self.dbg.spill, align 8, !nonnull !23, !align !508, !noundef !23
  %4 = getelementptr inbounds %"alloc::borrow::Cow<'_, str>::Borrowed", ptr %3, i32 0, i32 1
  store ptr %4, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1356, metadata !DIExpression()), !dbg !1364
  store ptr %f, ptr %f.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !1347, metadata !DIExpression()), !dbg !1366
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !1363, metadata !DIExpression()), !dbg !1364
  %5 = load ptr, ptr %self, align 8, !dbg !1367, !noundef !23
  %6 = ptrtoint ptr %5 to i64, !dbg !1367
  %7 = icmp eq i64 %6, 0, !dbg !1367
  %_3 = select i1 %7, i64 0, i64 1, !dbg !1367
  %8 = icmp eq i64 %_3, 0, !dbg !1368
  br i1 %8, label %bb3, label %bb1, !dbg !1368

bb3:                                              ; preds = %start
  %9 = getelementptr inbounds %"alloc::borrow::Cow<'_, str>::Borrowed", ptr %self, i32 0, i32 1, !dbg !1364
  %10 = getelementptr inbounds { ptr, i64 }, ptr %9, i32 0, i32 0, !dbg !1364
  %_5.0 = load ptr, ptr %10, align 8, !dbg !1364, !nonnull !23, !align !675, !noundef !23
  %11 = getelementptr inbounds { ptr, i64 }, ptr %9, i32 0, i32 1, !dbg !1364
  %_5.1 = load i64, ptr %11, align 8, !dbg !1364, !noundef !23
  %12 = call zeroext i1 @"_ZN40_$LT$str$u20$as$u20$core..fmt..Debug$GT$3fmt17h3b5ee477b7c6e0c7E"(ptr align 1 %_5.0, i64 %_5.1, ptr align 8 %f), !dbg !1364
  %13 = zext i1 %12 to i8, !dbg !1364
  store i8 %13, ptr %_0, align 1, !dbg !1364
  br label %bb5, !dbg !1364

bb1:                                              ; preds = %start
  %14 = call zeroext i1 @"_ZN58_$LT$alloc..string..String$u20$as$u20$core..fmt..Debug$GT$3fmt17hf80a9b0967fff266E"(ptr align 8 %self, ptr align 8 %f), !dbg !1369
  %15 = zext i1 %14 to i8, !dbg !1369
  store i8 %15, ptr %_0, align 1, !dbg !1369
  br label %bb5, !dbg !1370

bb5:                                              ; preds = %bb1, %bb3
  %16 = load i8, ptr %_0, align 1, !dbg !1371, !range !505, !noundef !23
  %17 = trunc i8 %16 to i1, !dbg !1371
  ret i1 %17, !dbg !1371

bb2:                                              ; No predecessors!
  unreachable, !dbg !1367
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN70_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h44514aca75d5881aE"(ptr align 8 %self) unnamed_addr #1 !dbg !1372 {
start:
  %data_address.dbg.spill = alloca ptr, align 8
  %len.dbg.spill = alloca i64, align 8
  %data.dbg.spill = alloca ptr, align 8
  %self.dbg.spill3 = alloca ptr, align 8
  %self.dbg.spill1 = alloca %"core::marker::PhantomData<u8>", align 1
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  %_10 = alloca { ptr, i64 }, align 8
  %_9 = alloca %"core::ptr::metadata::PtrRepr<[u8]>", align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1378, metadata !DIExpression()), !dbg !1379
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1380, metadata !DIExpression()), !dbg !1386
  %0 = load ptr, ptr %self.dbg.spill, align 8, !nonnull !23, !align !508, !noundef !23
  store ptr %0, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1388, metadata !DIExpression()), !dbg !1391
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill1, metadata !1393, metadata !DIExpression()), !dbg !1396
  %self2 = load ptr, ptr %self, align 8, !dbg !1398, !nonnull !23, !noundef !23
  store ptr %self2, ptr %self.dbg.spill3, align 8, !dbg !1398
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !1393, metadata !DIExpression()), !dbg !1396
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !1399, metadata !DIExpression()), !dbg !1402
  store ptr %self2, ptr %data.dbg.spill, align 8, !dbg !1404
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !1405, metadata !DIExpression()), !dbg !1411
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !1413, metadata !DIExpression()), !dbg !1419
  %1 = getelementptr inbounds %"alloc::vec::Vec<u8>", ptr %self, i32 0, i32 1, !dbg !1421
  %len = load i64, ptr %1, align 8, !dbg !1421, !noundef !23
  store i64 %len, ptr %len.dbg.spill, align 8, !dbg !1421
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !1410, metadata !DIExpression()), !dbg !1422
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !1423, metadata !DIExpression()), !dbg !1429
  store ptr %self2, ptr %data_address.dbg.spill, align 8, !dbg !1431
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill, metadata !1428, metadata !DIExpression()), !dbg !1432
  store ptr %self2, ptr %_10, align 8, !dbg !1433
  %2 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 1, !dbg !1433
  store i64 %len, ptr %2, align 8, !dbg !1433
  %3 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 0, !dbg !1434
  %4 = load ptr, ptr %3, align 8, !dbg !1434, !noundef !23
  %5 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 1, !dbg !1434
  %6 = load i64, ptr %5, align 8, !dbg !1434, !noundef !23
  %7 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 0, !dbg !1434
  store ptr %4, ptr %7, align 8, !dbg !1434
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 1, !dbg !1434
  store i64 %6, ptr %8, align 8, !dbg !1434
  %9 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 0, !dbg !1434
  %_2.0 = load ptr, ptr %9, align 8, !dbg !1434, !noundef !23
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 1, !dbg !1434
  %_2.1 = load i64, ptr %10, align 8, !dbg !1434, !noundef !23
  ret void, !dbg !1435
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN77_$LT$alloc..raw_vec..RawVec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h59b29fe10420b00fE"(ptr align 8 %self) unnamed_addr #1 !dbg !1436 {
start:
  %layout.dbg.spill = alloca { i64, i64 }, align 8
  %ptr.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  %_2 = alloca %"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1442, metadata !DIExpression()), !dbg !1446
  call void @"_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17h5f659868775e12b7E"(ptr sret(%"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>") align 8 %_2, ptr align 8 %self), !dbg !1447
  %0 = getelementptr inbounds %"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", ptr %_2, i32 0, i32 1, !dbg !1448
  %1 = load i64, ptr %0, align 8, !dbg !1448, !range !1449, !noundef !23
  %2 = icmp eq i64 %1, 0, !dbg !1448
  %_4 = select i1 %2, i64 0, i64 1, !dbg !1448
  %3 = icmp eq i64 %_4, 1, !dbg !1448
  br i1 %3, label %bb2, label %bb4, !dbg !1448

bb2:                                              ; preds = %start
  %ptr = load ptr, ptr %_2, align 8, !dbg !1450, !nonnull !23, !noundef !23
  store ptr %ptr, ptr %ptr.dbg.spill, align 8, !dbg !1450
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1443, metadata !DIExpression()), !dbg !1450
  %4 = getelementptr inbounds { ptr, { i64, i64 } }, ptr %_2, i32 0, i32 1, !dbg !1451
  %5 = getelementptr inbounds { i64, i64 }, ptr %4, i32 0, i32 0, !dbg !1451
  %layout.0 = load i64, ptr %5, align 8, !dbg !1451, !range !1271, !noundef !23
  %6 = getelementptr inbounds { i64, i64 }, ptr %4, i32 0, i32 1, !dbg !1451
  %layout.1 = load i64, ptr %6, align 8, !dbg !1451, !noundef !23
  %7 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0, !dbg !1451
  store i64 %layout.0, ptr %7, align 8, !dbg !1451
  %8 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1, !dbg !1451
  store i64 %layout.1, ptr %8, align 8, !dbg !1451
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !1445, metadata !DIExpression()), !dbg !1451
  call void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17he9ab2dba697873f4E"(ptr align 1 %self, ptr %ptr, i64 %layout.0, i64 %layout.1), !dbg !1452
  br label %bb4, !dbg !1453

bb4:                                              ; preds = %bb2, %start
  ret void, !dbg !1454
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN10cstr_cargo4main17hef59152ad8270c22E() unnamed_addr #1 personality ptr @rust_eh_personality !dbg !1455 {
start:
  %f.dbg.spill.i1 = alloca ptr, align 8
  %x.dbg.spill.i2 = alloca ptr, align 8
  %_0.i3 = alloca { ptr, ptr }, align 8
  %f.dbg.spill.i = alloca ptr, align 8
  %x.dbg.spill.i = alloca ptr, align 8
  %_0.i = alloca { ptr, ptr }, align 8
  %0 = alloca { ptr, i32 }, align 8
  %ptr.dbg.spill = alloca ptr, align 8
  %original.dbg.spill = alloca { ptr, i64 }, align 8
  %_26 = alloca [1 x { ptr, ptr }], align 8
  %_22 = alloca %"core::fmt::Arguments<'_>", align 8
  %_16 = alloca [1 x { ptr, ptr }], align 8
  %_12 = alloca %"core::fmt::Arguments<'_>", align 8
  %rust_str = alloca %"alloc::borrow::Cow<'_, str>", align 8
  %_2 = alloca %"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>", align 8
  call void @llvm.dbg.declare(metadata ptr %rust_str, metadata !1463, metadata !DIExpression()), !dbg !1465
  call void @_ZN5alloc3ffi5c_str7CString3new17h9c9aab13dd29e27dE(ptr sret(%"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>") align 8 %_2, ptr align 1 @alloc_d65ebdf8306dd67fb4f343077c936b28, i64 4), !dbg !1466
  %1 = call { ptr, i64 } @"_ZN4core6result19Result$LT$T$C$E$GT$6expect17h466ee2b34e01a9fcE"(ptr align 8 %_2, ptr align 1 @alloc_91116b45b7d4227e843436099aefbd88, i64 5, ptr align 8 @alloc_5e225cc7687bc5648dd70710e29bec5a), !dbg !1466
  %original.0 = extractvalue { ptr, i64 } %1, 0, !dbg !1466
  %original.1 = extractvalue { ptr, i64 } %1, 1, !dbg !1466
  %2 = getelementptr inbounds { ptr, i64 }, ptr %original.dbg.spill, i32 0, i32 0, !dbg !1466
  store ptr %original.0, ptr %2, align 8, !dbg !1466
  %3 = getelementptr inbounds { ptr, i64 }, ptr %original.dbg.spill, i32 0, i32 1, !dbg !1466
  store i64 %original.1, ptr %3, align 8, !dbg !1466
  call void @llvm.dbg.declare(metadata ptr %original.dbg.spill, metadata !1459, metadata !DIExpression()), !dbg !1467
  %ptr = call ptr @_ZN5alloc3ffi5c_str7CString8into_raw17h057da91845677656E(ptr align 1 %original.0, i64 %original.1), !dbg !1468
  store ptr %ptr, ptr %ptr.dbg.spill, align 8, !dbg !1468
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1461, metadata !DIExpression()), !dbg !1469
  %4 = call { ptr, i64 } @_ZN4core3ffi5c_str4CStr8from_ptr17h52fd7b38a1fef809E(ptr %ptr), !dbg !1470
  %_8.0 = extractvalue { ptr, i64 } %4, 0, !dbg !1470
  %_8.1 = extractvalue { ptr, i64 } %4, 1, !dbg !1470
  call void @"_ZN5alloc3ffi5c_str40_$LT$impl$u20$core..ffi..c_str..CStr$GT$15to_string_lossy17hf1f7811123a1ee53E"(ptr sret(%"alloc::borrow::Cow<'_, str>") align 8 %rust_str, ptr align 1 %_8.0, i64 %_8.1), !dbg !1470
  store ptr %rust_str, ptr %x.dbg.spill.i2, align 8
  call void @llvm.dbg.declare(metadata ptr %x.dbg.spill.i2, metadata !1471, metadata !DIExpression()), !dbg !1478
  call void @llvm.dbg.declare(metadata ptr %x.dbg.spill.i2, metadata !1480, metadata !DIExpression()), !dbg !1488
  store ptr @"_ZN64_$LT$alloc..borrow..Cow$LT$B$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17h2c04623c428c369aE", ptr %f.dbg.spill.i1, align 8, !dbg !1490
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill.i1, metadata !1487, metadata !DIExpression()), !dbg !1491
  store ptr %rust_str, ptr %_0.i3, align 8, !dbg !1492
  %5 = getelementptr inbounds { ptr, ptr }, ptr %_0.i3, i32 0, i32 1, !dbg !1492
  store ptr @"_ZN64_$LT$alloc..borrow..Cow$LT$B$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17h2c04623c428c369aE", ptr %5, align 8, !dbg !1492
  %6 = load ptr, ptr %_0.i3, align 8, !dbg !1493, !nonnull !23, !align !675, !noundef !23
  %7 = getelementptr inbounds { ptr, ptr }, ptr %_0.i3, i32 0, i32 1, !dbg !1493
  %8 = load ptr, ptr %7, align 8, !dbg !1493, !nonnull !23, !noundef !23
  %9 = insertvalue { ptr, ptr } poison, ptr %6, 0, !dbg !1493
  %10 = insertvalue { ptr, ptr } %9, ptr %8, 1, !dbg !1493
  br label %bb6, !dbg !1493

bb14:                                             ; preds = %cleanup
  invoke void @"_ZN4core3ptr50drop_in_place$LT$alloc..borrow..Cow$LT$str$GT$$GT$17hf53a940025115e5eE"(ptr align 8 %rust_str) #11
          to label %bb15 unwind label %terminate, !dbg !1494

cleanup:                                          ; preds = %bb7, %bb6
  %11 = landingpad { ptr, i32 }
          cleanup
  %12 = extractvalue { ptr, i32 } %11, 0
  %13 = extractvalue { ptr, i32 } %11, 1
  %14 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 0
  store ptr %12, ptr %14, align 8
  %15 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1
  store i32 %13, ptr %15, align 8
  br label %bb14

bb6:                                              ; preds = %start
  %_17.0 = extractvalue { ptr, ptr } %10, 0, !dbg !1495
  %_17.1 = extractvalue { ptr, ptr } %10, 1, !dbg !1495
  %16 = getelementptr inbounds [1 x { ptr, ptr }], ptr %_16, i64 0, i64 0, !dbg !1495
  %17 = getelementptr inbounds { ptr, ptr }, ptr %16, i32 0, i32 0, !dbg !1495
  store ptr %_17.0, ptr %17, align 8, !dbg !1495
  %18 = getelementptr inbounds { ptr, ptr }, ptr %16, i32 0, i32 1, !dbg !1495
  store ptr %_17.1, ptr %18, align 8, !dbg !1495
  invoke void @_ZN4core3fmt9Arguments6new_v117haf05f047cf203e40E(ptr sret(%"core::fmt::Arguments<'_>") align 8 %_12, ptr align 8 @alloc_25ed1d066fcda7cdd93015c7f5e486d1, i64 2, ptr align 8 %_16, i64 1)
          to label %bb7 unwind label %cleanup, !dbg !1495

bb7:                                              ; preds = %bb6
  invoke void @_ZN3std2io5stdio6_print17hf964adb1e4cac88cE(ptr align 8 %_12)
          to label %bb8 unwind label %cleanup, !dbg !1495

bb8:                                              ; preds = %bb7
  call void @"_ZN4core3ptr50drop_in_place$LT$alloc..borrow..Cow$LT$str$GT$$GT$17hf53a940025115e5eE"(ptr align 8 %rust_str), !dbg !1494
  call void @print_e_free(ptr %ptr), !dbg !1496
  store ptr %ptr, ptr %x.dbg.spill.i, align 8
  call void @llvm.dbg.declare(metadata ptr %x.dbg.spill.i, metadata !1497, metadata !DIExpression()), !dbg !1505
  call void @llvm.dbg.declare(metadata ptr %x.dbg.spill.i, metadata !1507, metadata !DIExpression()), !dbg !1517
  store ptr @"_ZN4core3fmt3num3imp51_$LT$impl$u20$core..fmt..Display$u20$for$u20$i8$GT$3fmt17h6e5336c7acb444feE", ptr %f.dbg.spill.i, align 8, !dbg !1519
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill.i, metadata !1516, metadata !DIExpression()), !dbg !1520
  store ptr %ptr, ptr %_0.i, align 8, !dbg !1521
  %19 = getelementptr inbounds { ptr, ptr }, ptr %_0.i, i32 0, i32 1, !dbg !1521
  store ptr @"_ZN4core3fmt3num3imp51_$LT$impl$u20$core..fmt..Display$u20$for$u20$i8$GT$3fmt17h6e5336c7acb444feE", ptr %19, align 8, !dbg !1521
  %20 = load ptr, ptr %_0.i, align 8, !dbg !1522, !nonnull !23, !align !675, !noundef !23
  %21 = getelementptr inbounds { ptr, ptr }, ptr %_0.i, i32 0, i32 1, !dbg !1522
  %22 = load ptr, ptr %21, align 8, !dbg !1522, !nonnull !23, !noundef !23
  %23 = insertvalue { ptr, ptr } poison, ptr %20, 0, !dbg !1522
  %24 = insertvalue { ptr, ptr } %23, ptr %22, 1, !dbg !1522
  %_27.0 = extractvalue { ptr, ptr } %24, 0, !dbg !1523
  %_27.1 = extractvalue { ptr, ptr } %24, 1, !dbg !1523
  %25 = getelementptr inbounds [1 x { ptr, ptr }], ptr %_26, i64 0, i64 0, !dbg !1523
  %26 = getelementptr inbounds { ptr, ptr }, ptr %25, i32 0, i32 0, !dbg !1523
  store ptr %_27.0, ptr %26, align 8, !dbg !1523
  %27 = getelementptr inbounds { ptr, ptr }, ptr %25, i32 0, i32 1, !dbg !1523
  store ptr %_27.1, ptr %27, align 8, !dbg !1523
  call void @_ZN4core3fmt9Arguments6new_v117haf05f047cf203e40E(ptr sret(%"core::fmt::Arguments<'_>") align 8 %_22, ptr align 8 @alloc_4ed11f17954caf7854f80f02ae34907e, i64 2, ptr align 8 %_26, i64 1), !dbg !1523
  call void @_ZN3std2io5stdio6_print17hf964adb1e4cac88cE(ptr align 8 %_22), !dbg !1523
  ret void, !dbg !1524

terminate:                                        ; preds = %bb14
  %28 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %29 = extractvalue { ptr, i32 } %28, 0
  %30 = extractvalue { ptr, i32 } %28, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #12, !dbg !1525
  unreachable, !dbg !1525

bb15:                                             ; preds = %bb14
  %31 = load ptr, ptr %0, align 8, !dbg !1525, !noundef !23
  %32 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !1525
  %33 = load i32, ptr %32, align 8, !dbg !1525, !noundef !23
  %34 = insertvalue { ptr, i32 } poison, ptr %31, 0, !dbg !1525
  %35 = insertvalue { ptr, i32 } %34, i32 %33, 1, !dbg !1525
  resume { ptr, i32 } %35, !dbg !1525
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #3

; Function Attrs: nonlazybind uwtable
declare i64 @_ZN3std2rt19lang_start_internal17h7a7eedd630d50e0eE(ptr align 1, ptr align 8, i64, ptr, i8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare i64 @_ZN4core3ffi5c_str4CStr8from_ptr9strlen_rt17h370cae52b10f9b5dE(ptr) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN4core3fmt3num3imp51_$LT$impl$u20$core..fmt..Display$u20$for$u20$i8$GT$3fmt17h6e5336c7acb444feE"(ptr align 1, ptr align 8) unnamed_addr #1

; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_ZN4core9panicking9panic_fmt17he18bda85bf9a5cefE(ptr align 8, ptr align 8) unnamed_addr #4

; Function Attrs: nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #1

; Function Attrs: cold noinline noreturn nounwind nonlazybind uwtable
declare void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() unnamed_addr #5

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #6

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN64_$LT$alloc..ffi..c_str..NulError$u20$as$u20$core..fmt..Debug$GT$3fmt17hfa3fe58b0da03993E"(ptr align 8, ptr align 8) unnamed_addr #1

; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_ZN4core6result13unwrap_failed17h33339fab97dc5db7E(ptr align 1, i64, ptr align 1, ptr align 8, ptr align 8) unnamed_addr #4

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN40_$LT$str$u20$as$u20$core..fmt..Debug$GT$3fmt17h3b5ee477b7c6e0c7E"(ptr align 1, i64, ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare void @"_ZN72_$LT$$RF$str$u20$as$u20$alloc..ffi..c_str..CString..new..SpecNewImpl$GT$13spec_new_impl17h881cfc9fee206543E"(ptr sret(%"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>") align 8, ptr align 1, i64) unnamed_addr #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite)
declare void @llvm.assume(i1 noundef) #7

; Function Attrs: nounwind nonlazybind allockind("free") uwtable
declare void @__rust_dealloc(ptr allocptr, i64, i64) unnamed_addr #8

; Function Attrs: nonlazybind uwtable
declare void @"_ZN5alloc3ffi5c_str40_$LT$impl$u20$core..ffi..c_str..CStr$GT$15to_string_lossy17hf1f7811123a1ee53E"(ptr sret(%"alloc::borrow::Cow<'_, str>") align 8, ptr align 1, i64) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare void @_ZN3std2io5stdio6_print17hf964adb1e4cac88cE(ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare void @print_e_free(ptr) unnamed_addr #1

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #9 {
top:
  %2 = load volatile i8, ptr @__rustc_debug_gdb_scripts_section__, align 1
  %3 = sext i32 %0 to i64
  %4 = call i64 @_ZN3std2rt10lang_start17h8cf98d67d3a98975E(ptr @_ZN10cstr_cargo4main17hef59152ad8270c22E, i64 %3, ptr %1, i8 0)
  %5 = trunc i64 %4 to i32
  ret i32 %5
}

attributes #0 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { cold noinline noreturn nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #5 = { cold noinline noreturn nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #6 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #7 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite) }
attributes #8 = { nounwind nonlazybind allockind("free") uwtable "alloc-family"="__rust_alloc" "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #9 = { nonlazybind "target-cpu"="x86-64" }
attributes #10 = { noreturn }
attributes #11 = { noinline }
attributes #12 = { noinline noreturn nounwind }
attributes #13 = { nounwind }

!llvm.module.flags = !{!71, !72, !73, !74, !75}
!llvm.ident = !{!76}
!llvm.dbg.cu = !{!77}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "<std::rt::lang_start::{closure_env#0}<()> as core::ops::function::Fn<()>>::{vtable}", scope: null, file: !2, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "<unknown>", directory: "")
!3 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "<std::rt::lang_start::{closure_env#0}<()> as core::ops::function::Fn<()>>::{vtable_type}", file: !2, size: 384, align: 64, flags: DIFlagArtificial, elements: !4, vtableHolder: !14, templateParams: !23, identifier: "6c3fc9a3bc1e087568981c0d1c1a3bc")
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
!14 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "{closure_env#0}<()>", scope: !15, file: !2, size: 64, align: 64, elements: !18, templateParams: !23, identifier: "aa3e705552701cd1abb89269aa077c08")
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
!25 = distinct !DIGlobalVariable(name: "<alloc::ffi::c_str::NulError as core::fmt::Debug>::{vtable}", scope: null, file: !2, type: !26, isLocal: true, isDefinition: true)
!26 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "<alloc::ffi::c_str::NulError as core::fmt::Debug>::{vtable_type}", file: !2, size: 256, align: 64, flags: DIFlagArtificial, elements: !27, vtableHolder: !32, templateParams: !23, identifier: "37458e2992b891afdfdea30919bf570c")
!27 = !{!28, !29, !30, !31}
!28 = !DIDerivedType(tag: DW_TAG_member, name: "drop_in_place", scope: !26, file: !2, baseType: !6, size: 64, align: 64)
!29 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !26, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!30 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !26, file: !2, baseType: !9, size: 64, align: 64, offset: 128)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "__method3", scope: !26, file: !2, baseType: !6, size: 64, align: 64, offset: 192)
!32 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NulError", scope: !33, file: !2, size: 256, align: 64, elements: !36, templateParams: !23, identifier: "57b79e9a6e948629e4b14dce24213cb6")
!33 = !DINamespace(name: "c_str", scope: !34)
!34 = !DINamespace(name: "ffi", scope: !35)
!35 = !DINamespace(name: "alloc", scope: null)
!36 = !{!37, !38}
!37 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !32, file: !2, baseType: !9, size: 64, align: 64, offset: 192)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !32, file: !2, baseType: !39, size: 192, align: 64)
!39 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec<u8, alloc::alloc::Global>", scope: !40, file: !2, size: 192, align: 64, elements: !41, templateParams: !68, identifier: "743f7d56f9ae89816a33cfc98125b0a9")
!40 = !DINamespace(name: "vec", scope: !35)
!41 = !{!42, !70}
!42 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !39, file: !2, baseType: !43, size: 128, align: 64)
!43 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "RawVec<u8, alloc::alloc::Global>", scope: !44, file: !2, size: 128, align: 64, elements: !45, templateParams: !68, identifier: "73c7dfeda5d19728c7779f6cb49a45e5")
!44 = !DINamespace(name: "raw_vec", scope: !35)
!45 = !{!46, !64, !65}
!46 = !DIDerivedType(tag: DW_TAG_member, name: "ptr", scope: !43, file: !2, baseType: !47, size: 64, align: 64)
!47 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<u8>", scope: !48, file: !2, size: 64, align: 64, elements: !51, templateParams: !59, identifier: "9f4a21bc1f200edf4d7a824b1100c8dd")
!48 = !DINamespace(name: "unique", scope: !49)
!49 = !DINamespace(name: "ptr", scope: !50)
!50 = !DINamespace(name: "core", scope: null)
!51 = !{!52, !61}
!52 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !47, file: !2, baseType: !53, size: 64, align: 64)
!53 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<u8>", scope: !54, file: !2, size: 64, align: 64, elements: !55, templateParams: !59, identifier: "90e58bc23055dca9c3925004006e86")
!54 = !DINamespace(name: "non_null", scope: !49)
!55 = !{!56}
!56 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !53, file: !2, baseType: !57, size: 64, align: 64)
!57 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const u8", baseType: !58, size: 64, align: 64, dwarfAddressSpace: 0)
!58 = !DIBasicType(name: "u8", size: 8, encoding: DW_ATE_unsigned)
!59 = !{!60}
!60 = !DITemplateTypeParameter(name: "T", type: !58)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !47, file: !2, baseType: !62, align: 8)
!62 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<u8>", scope: !63, file: !2, align: 8, elements: !23, templateParams: !59, identifier: "74c925ef05305f202bb19a00dc87a715")
!63 = !DINamespace(name: "marker", scope: !50)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "cap", scope: !43, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "alloc", scope: !43, file: !2, baseType: !66, align: 8)
!66 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Global", scope: !67, file: !2, align: 8, elements: !23, identifier: "88df75db01bbb9c13c65e01a4721ecc")
!67 = !DINamespace(name: "alloc", scope: !35)
!68 = !{!60, !69}
!69 = !DITemplateTypeParameter(name: "A", type: !66)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "len", scope: !39, file: !2, baseType: !9, size: 64, align: 64, offset: 128)
!71 = !{i32 8, !"PIC Level", i32 2}
!72 = !{i32 7, !"PIE Level", i32 2}
!73 = !{i32 2, !"RtLibUseGOT", i32 1}
!74 = !{i32 2, !"Dwarf Version", i32 4}
!75 = !{i32 2, !"Debug Info Version", i32 3}
!76 = !{!"rustc version 1.73.0-nightly (0d95f9132 2023-07-26)"}
!77 = distinct !DICompileUnit(language: DW_LANG_Rust, file: !78, producer: "clang LLVM (rustc version 1.73.0-nightly (0d95f9132 2023-07-26))", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !79, globals: !156, splitDebugInlining: false)
!78 = !DIFile(filename: "src/main.rs/@/4nasa9z5ambfh9hq", directory: "/tmp/project")
!79 = !{!80, !88}
!80 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "Alignment", scope: !81, file: !2, baseType: !58, size: 8, align: 8, flags: DIFlagEnumClass, elements: !83)
!81 = !DINamespace(name: "rt", scope: !82)
!82 = !DINamespace(name: "fmt", scope: !50)
!83 = !{!84, !85, !86, !87}
!84 = !DIEnumerator(name: "Left", value: 0, isUnsigned: true)
!85 = !DIEnumerator(name: "Right", value: 1, isUnsigned: true)
!86 = !DIEnumerator(name: "Center", value: 2, isUnsigned: true)
!87 = !DIEnumerator(name: "Unknown", value: 3, isUnsigned: true)
!88 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "AlignmentEnum64", scope: !89, file: !2, baseType: !90, size: 64, align: 64, flags: DIFlagEnumClass, elements: !91)
!89 = !DINamespace(name: "alignment", scope: !49)
!90 = !DIBasicType(name: "u64", size: 64, encoding: DW_ATE_unsigned)
!91 = !{!92, !93, !94, !95, !96, !97, !98, !99, !100, !101, !102, !103, !104, !105, !106, !107, !108, !109, !110, !111, !112, !113, !114, !115, !116, !117, !118, !119, !120, !121, !122, !123, !124, !125, !126, !127, !128, !129, !130, !131, !132, !133, !134, !135, !136, !137, !138, !139, !140, !141, !142, !143, !144, !145, !146, !147, !148, !149, !150, !151, !152, !153, !154, !155}
!92 = !DIEnumerator(name: "_Align1Shl0", value: 1, isUnsigned: true)
!93 = !DIEnumerator(name: "_Align1Shl1", value: 2, isUnsigned: true)
!94 = !DIEnumerator(name: "_Align1Shl2", value: 4, isUnsigned: true)
!95 = !DIEnumerator(name: "_Align1Shl3", value: 8, isUnsigned: true)
!96 = !DIEnumerator(name: "_Align1Shl4", value: 16, isUnsigned: true)
!97 = !DIEnumerator(name: "_Align1Shl5", value: 32, isUnsigned: true)
!98 = !DIEnumerator(name: "_Align1Shl6", value: 64, isUnsigned: true)
!99 = !DIEnumerator(name: "_Align1Shl7", value: 128, isUnsigned: true)
!100 = !DIEnumerator(name: "_Align1Shl8", value: 256, isUnsigned: true)
!101 = !DIEnumerator(name: "_Align1Shl9", value: 512, isUnsigned: true)
!102 = !DIEnumerator(name: "_Align1Shl10", value: 1024, isUnsigned: true)
!103 = !DIEnumerator(name: "_Align1Shl11", value: 2048, isUnsigned: true)
!104 = !DIEnumerator(name: "_Align1Shl12", value: 4096, isUnsigned: true)
!105 = !DIEnumerator(name: "_Align1Shl13", value: 8192, isUnsigned: true)
!106 = !DIEnumerator(name: "_Align1Shl14", value: 16384, isUnsigned: true)
!107 = !DIEnumerator(name: "_Align1Shl15", value: 32768, isUnsigned: true)
!108 = !DIEnumerator(name: "_Align1Shl16", value: 65536, isUnsigned: true)
!109 = !DIEnumerator(name: "_Align1Shl17", value: 131072, isUnsigned: true)
!110 = !DIEnumerator(name: "_Align1Shl18", value: 262144, isUnsigned: true)
!111 = !DIEnumerator(name: "_Align1Shl19", value: 524288, isUnsigned: true)
!112 = !DIEnumerator(name: "_Align1Shl20", value: 1048576, isUnsigned: true)
!113 = !DIEnumerator(name: "_Align1Shl21", value: 2097152, isUnsigned: true)
!114 = !DIEnumerator(name: "_Align1Shl22", value: 4194304, isUnsigned: true)
!115 = !DIEnumerator(name: "_Align1Shl23", value: 8388608, isUnsigned: true)
!116 = !DIEnumerator(name: "_Align1Shl24", value: 16777216, isUnsigned: true)
!117 = !DIEnumerator(name: "_Align1Shl25", value: 33554432, isUnsigned: true)
!118 = !DIEnumerator(name: "_Align1Shl26", value: 67108864, isUnsigned: true)
!119 = !DIEnumerator(name: "_Align1Shl27", value: 134217728, isUnsigned: true)
!120 = !DIEnumerator(name: "_Align1Shl28", value: 268435456, isUnsigned: true)
!121 = !DIEnumerator(name: "_Align1Shl29", value: 536870912, isUnsigned: true)
!122 = !DIEnumerator(name: "_Align1Shl30", value: 1073741824, isUnsigned: true)
!123 = !DIEnumerator(name: "_Align1Shl31", value: 2147483648, isUnsigned: true)
!124 = !DIEnumerator(name: "_Align1Shl32", value: 4294967296, isUnsigned: true)
!125 = !DIEnumerator(name: "_Align1Shl33", value: 8589934592, isUnsigned: true)
!126 = !DIEnumerator(name: "_Align1Shl34", value: 17179869184, isUnsigned: true)
!127 = !DIEnumerator(name: "_Align1Shl35", value: 34359738368, isUnsigned: true)
!128 = !DIEnumerator(name: "_Align1Shl36", value: 68719476736, isUnsigned: true)
!129 = !DIEnumerator(name: "_Align1Shl37", value: 137438953472, isUnsigned: true)
!130 = !DIEnumerator(name: "_Align1Shl38", value: 274877906944, isUnsigned: true)
!131 = !DIEnumerator(name: "_Align1Shl39", value: 549755813888, isUnsigned: true)
!132 = !DIEnumerator(name: "_Align1Shl40", value: 1099511627776, isUnsigned: true)
!133 = !DIEnumerator(name: "_Align1Shl41", value: 2199023255552, isUnsigned: true)
!134 = !DIEnumerator(name: "_Align1Shl42", value: 4398046511104, isUnsigned: true)
!135 = !DIEnumerator(name: "_Align1Shl43", value: 8796093022208, isUnsigned: true)
!136 = !DIEnumerator(name: "_Align1Shl44", value: 17592186044416, isUnsigned: true)
!137 = !DIEnumerator(name: "_Align1Shl45", value: 35184372088832, isUnsigned: true)
!138 = !DIEnumerator(name: "_Align1Shl46", value: 70368744177664, isUnsigned: true)
!139 = !DIEnumerator(name: "_Align1Shl47", value: 140737488355328, isUnsigned: true)
!140 = !DIEnumerator(name: "_Align1Shl48", value: 281474976710656, isUnsigned: true)
!141 = !DIEnumerator(name: "_Align1Shl49", value: 562949953421312, isUnsigned: true)
!142 = !DIEnumerator(name: "_Align1Shl50", value: 1125899906842624, isUnsigned: true)
!143 = !DIEnumerator(name: "_Align1Shl51", value: 2251799813685248, isUnsigned: true)
!144 = !DIEnumerator(name: "_Align1Shl52", value: 4503599627370496, isUnsigned: true)
!145 = !DIEnumerator(name: "_Align1Shl53", value: 9007199254740992, isUnsigned: true)
!146 = !DIEnumerator(name: "_Align1Shl54", value: 18014398509481984, isUnsigned: true)
!147 = !DIEnumerator(name: "_Align1Shl55", value: 36028797018963968, isUnsigned: true)
!148 = !DIEnumerator(name: "_Align1Shl56", value: 72057594037927936, isUnsigned: true)
!149 = !DIEnumerator(name: "_Align1Shl57", value: 144115188075855872, isUnsigned: true)
!150 = !DIEnumerator(name: "_Align1Shl58", value: 288230376151711744, isUnsigned: true)
!151 = !DIEnumerator(name: "_Align1Shl59", value: 576460752303423488, isUnsigned: true)
!152 = !DIEnumerator(name: "_Align1Shl60", value: 1152921504606846976, isUnsigned: true)
!153 = !DIEnumerator(name: "_Align1Shl61", value: 2305843009213693952, isUnsigned: true)
!154 = !DIEnumerator(name: "_Align1Shl62", value: 4611686018427387904, isUnsigned: true)
!155 = !DIEnumerator(name: "_Align1Shl63", value: 9223372036854775808, isUnsigned: true)
!156 = !{!0, !24}
!157 = distinct !DISubprogram(name: "__rust_begin_short_backtrace<fn(), ()>", linkageName: "_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h2eb73c7137444960E", scope: !159, file: !158, line: 131, type: !161, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !167, retainedNodes: !163)
!158 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys_common/backtrace.rs", directory: "", checksumkind: CSK_MD5, checksum: "0553836ccb1e2c5bcd0b50f9a33399f2")
!159 = !DINamespace(name: "backtrace", scope: !160)
!160 = !DINamespace(name: "sys_common", scope: !17)
!161 = !DISubroutineType(types: !162)
!162 = !{null, !20}
!163 = !{!164, !165}
!164 = !DILocalVariable(name: "f", arg: 1, scope: !157, file: !158, line: 131, type: !20)
!165 = !DILocalVariable(name: "result", scope: !166, file: !158, line: 135, type: !7, align: 1)
!166 = distinct !DILexicalBlock(scope: !157, file: !158, line: 135, column: 5)
!167 = !{!168, !169}
!168 = !DITemplateTypeParameter(name: "F", type: !20)
!169 = !DITemplateTypeParameter(name: "T", type: !7)
!170 = !DILocalVariable(name: "dummy", scope: !171, file: !172, line: 292, type: !7, align: 1)
!171 = distinct !DISubprogram(name: "black_box<()>", linkageName: "_ZN4core4hint9black_box17h6b14ecef39cc1190E", scope: !173, file: !172, line: 292, type: !174, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !177, retainedNodes: !176)
!172 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/hint.rs", directory: "", checksumkind: CSK_MD5, checksum: "abfb30215b829e2044a72c49db9551bc")
!173 = !DINamespace(name: "hint", scope: !50)
!174 = !DISubroutineType(types: !175)
!175 = !{null, !7}
!176 = !{!170}
!177 = !{!169}
!178 = !DILocation(line: 292, column: 27, scope: !171, inlinedAt: !179)
!179 = !DILocation(line: 138, column: 5, scope: !166)
!180 = !DILocation(line: 131, column: 43, scope: !157)
!181 = !DILocation(line: 135, column: 9, scope: !166)
!182 = !DILocation(line: 135, column: 18, scope: !157)
!183 = !DILocation(line: 293, column: 5, scope: !171, inlinedAt: !179)
!184 = !{i32 2565124}
!185 = !DILocation(line: 141, column: 2, scope: !157)
!186 = distinct !DISubprogram(name: "lang_start<()>", linkageName: "_ZN3std2rt10lang_start17h8cf98d67d3a98975E", scope: !16, file: !187, line: 159, type: !188, scopeLine: 159, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !177, retainedNodes: !192)
!187 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/rt.rs", directory: "", checksumkind: CSK_MD5, checksum: "cc84fb732e98226bd431c2a38372d049")
!188 = !DISubroutineType(types: !189)
!189 = !{!190, !20, !190, !191, !58}
!190 = !DIBasicType(name: "isize", size: 64, encoding: DW_ATE_signed)
!191 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const *const u8", baseType: !57, size: 64, align: 64, dwarfAddressSpace: 0)
!192 = !{!193, !194, !195, !196, !197}
!193 = !DILocalVariable(name: "main", arg: 1, scope: !186, file: !187, line: 160, type: !20)
!194 = !DILocalVariable(name: "argc", arg: 2, scope: !186, file: !187, line: 161, type: !190)
!195 = !DILocalVariable(name: "argv", arg: 3, scope: !186, file: !187, line: 162, type: !191)
!196 = !DILocalVariable(name: "sigpipe", arg: 4, scope: !186, file: !187, line: 163, type: !58)
!197 = !DILocalVariable(name: "v", scope: !198, file: !187, line: 165, type: !190, align: 8)
!198 = distinct !DILexicalBlock(scope: !186, file: !187, line: 165, column: 5)
!199 = !DILocation(line: 160, column: 5, scope: !186)
!200 = !DILocation(line: 161, column: 5, scope: !186)
!201 = !DILocation(line: 162, column: 5, scope: !186)
!202 = !DILocation(line: 163, column: 5, scope: !186)
!203 = !DILocation(line: 166, column: 10, scope: !186)
!204 = !DILocation(line: 165, column: 17, scope: !186)
!205 = !DILocation(line: 165, column: 12, scope: !186)
!206 = !DILocation(line: 165, column: 12, scope: !198)
!207 = !DILocation(line: 172, column: 2, scope: !186)
!208 = distinct !DISubprogram(name: "{closure#0}<()>", linkageName: "_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h48d71e00121ea182E", scope: !15, file: !187, line: 166, type: !209, scopeLine: 166, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !177, retainedNodes: !213)
!209 = !DISubroutineType(types: !210)
!210 = !{!211, !212}
!211 = !DIBasicType(name: "i32", size: 32, encoding: DW_ATE_signed)
!212 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::rt::lang_start::{closure_env#0}<()>", baseType: !14, size: 64, align: 64, dwarfAddressSpace: 0)
!213 = !{!214}
!214 = !DILocalVariable(name: "main", scope: !208, file: !187, line: 160, type: !20, align: 8)
!215 = !DILocation(line: 160, column: 5, scope: !208)
!216 = !DILocation(line: 166, column: 77, scope: !208)
!217 = !DILocation(line: 166, column: 18, scope: !208)
!218 = !DILocalVariable(name: "self", arg: 1, scope: !219, file: !220, line: 1888, type: !221)
!219 = distinct !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217h83ea73c9a2f14021E", scope: !221, file: !220, line: 1888, type: !232, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !234, retainedNodes: !235)
!220 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/process.rs", directory: "", checksumkind: CSK_MD5, checksum: "a3ab41e1c7072c6722e8fac9d4b59562")
!221 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ExitCode", scope: !222, file: !2, size: 8, align: 8, elements: !223, templateParams: !23, identifier: "8536e64df2e8277ae58e7b5ed6b0a094")
!222 = !DINamespace(name: "process", scope: !17)
!223 = !{!224}
!224 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !221, file: !2, baseType: !225, size: 8, align: 8)
!225 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ExitCode", scope: !226, file: !2, size: 8, align: 8, elements: !230, templateParams: !23, identifier: "66c6440b7a4854b9e0d43b251526d08f")
!226 = !DINamespace(name: "process_common", scope: !227)
!227 = !DINamespace(name: "process", scope: !228)
!228 = !DINamespace(name: "unix", scope: !229)
!229 = !DINamespace(name: "sys", scope: !17)
!230 = !{!231}
!231 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !225, file: !2, baseType: !58, size: 8, align: 8)
!232 = !DISubroutineType(types: !233)
!233 = !{!211, !221}
!234 = !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217h83ea73c9a2f14021E", scope: !221, file: !220, line: 1888, type: !232, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!235 = !{!218}
!236 = !DILocation(line: 1888, column: 19, scope: !219, inlinedAt: !237)
!237 = !DILocation(line: 166, column: 92, scope: !208)
!238 = !DILocalVariable(name: "self", scope: !239, file: !240, line: 593, type: !246, align: 8)
!239 = distinct !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217hfb7b858918323bb2E", scope: !225, file: !240, line: 593, type: !241, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !244, retainedNodes: !245)
!240 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys/unix/process/process_common.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc99ea2d03ef7296b61bb7763bd7a561")
!241 = !DISubroutineType(types: !242)
!242 = !{!211, !243}
!243 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::sys::unix::process::process_common::ExitCode", baseType: !225, size: 64, align: 64, dwarfAddressSpace: 0)
!244 = !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217hfb7b858918323bb2E", scope: !225, file: !240, line: 593, type: !241, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!245 = !{!238}
!246 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::sys::unix::process::process_common::ExitCode", baseType: !225, size: 64, align: 64, dwarfAddressSpace: 0)
!247 = !DILocation(line: 593, column: 19, scope: !239, inlinedAt: !248)
!248 = !DILocation(line: 1889, column: 16, scope: !219, inlinedAt: !237)
!249 = !DILocation(line: 594, column: 9, scope: !239, inlinedAt: !248)
!250 = !DILocation(line: 166, column: 100, scope: !208)
!251 = distinct !DISubprogram(name: "from_ptr", linkageName: "_ZN4core3ffi5c_str4CStr8from_ptr17h52fd7b38a1fef809E", scope: !253, file: !252, line: 260, type: !259, scopeLine: 260, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !267, retainedNodes: !268)
!252 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ffi/c_str.rs", directory: "", checksumkind: CSK_MD5, checksum: "26fc1edcac913aa54f3d2a6511959cca")
!253 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "CStr", scope: !254, file: !2, align: 8, elements: !256, templateParams: !23, identifier: "33f12900fe7fc18d5015b3c09331f7f5")
!254 = !DINamespace(name: "c_str", scope: !255)
!255 = !DINamespace(name: "ffi", scope: !50)
!256 = !{!257}
!257 = !DIDerivedType(tag: DW_TAG_member, name: "inner", scope: !253, file: !2, baseType: !258, align: 8)
!258 = !DIBasicType(name: "i8", size: 8, encoding: DW_ATE_signed)
!259 = !DISubroutineType(types: !260)
!260 = !{!261, !266}
!261 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&core::ffi::c_str::CStr", file: !2, size: 128, align: 64, elements: !262, templateParams: !23, identifier: "94d0a5aa888e6e816065f472a4bd9296")
!262 = !{!263, !265}
!263 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !261, file: !2, baseType: !264, size: 64, align: 64)
!264 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !253, size: 64, align: 64, dwarfAddressSpace: 0)
!265 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !261, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!266 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const i8", baseType: !258, size: 64, align: 64, dwarfAddressSpace: 0)
!267 = !DISubprogram(name: "from_ptr", linkageName: "_ZN4core3ffi5c_str4CStr8from_ptr17h52fd7b38a1fef809E", scope: !253, file: !252, line: 260, type: !259, scopeLine: 260, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!268 = !{!269, !270}
!269 = !DILocalVariable(name: "ptr", arg: 1, scope: !251, file: !252, line: 260, type: !266)
!270 = !DILocalVariable(name: "len", scope: !271, file: !252, line: 293, type: !9, align: 8)
!271 = distinct !DILexicalBlock(scope: !251, file: !252, line: 293, column: 13)
!272 = !DILocation(line: 260, column: 38, scope: !251)
!273 = !DILocalVariable(name: "self", arg: 1, scope: !274, file: !275, line: 59, type: !266)
!274 = distinct !DISubprogram(name: "cast<i8, u8>", linkageName: "_ZN4core3ptr9const_ptr33_$LT$impl$u20$$BP$const$u20$T$GT$4cast17hd429049da3fda6ebE", scope: !276, file: !275, line: 59, type: !278, scopeLine: 59, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !281, retainedNodes: !280)
!275 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/const_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "e1bff70015183f22ab04002807588cb8")
!276 = !DINamespace(name: "{impl#0}", scope: !277)
!277 = !DINamespace(name: "const_ptr", scope: !49)
!278 = !DISubroutineType(types: !279)
!279 = !{!57, !266}
!280 = !{!273}
!281 = !{!282, !283}
!282 = !DITemplateTypeParameter(name: "T", type: !258)
!283 = !DITemplateTypeParameter(name: "U", type: !58)
!284 = !DILocation(line: 59, column: 26, scope: !274, inlinedAt: !285)
!285 = !DILocation(line: 294, column: 75, scope: !271)
!286 = !DILocation(line: 293, column: 23, scope: !251)
!287 = !DILocation(line: 293, column: 17, scope: !271)
!288 = !DILocation(line: 60, column: 9, scope: !274, inlinedAt: !285)
!289 = !DILocalVariable(name: "data", arg: 1, scope: !290, file: !291, line: 93, type: !57)
!290 = distinct !DISubprogram(name: "from_raw_parts<u8>", linkageName: "_ZN4core5slice3raw14from_raw_parts17h93a6eeed9b268014E", scope: !292, file: !291, line: 93, type: !294, scopeLine: 93, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !301)
!291 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/slice/raw.rs", directory: "", checksumkind: CSK_MD5, checksum: "1486fdf11019c5b918a6aa0820745f45")
!292 = !DINamespace(name: "raw", scope: !293)
!293 = !DINamespace(name: "slice", scope: !50)
!294 = !DISubroutineType(types: !295)
!295 = !{!296, !57, !9}
!296 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[u8]", file: !2, size: 128, align: 64, elements: !297, templateParams: !23, identifier: "4f7d759e2003ffb713a77bd933fd0146")
!297 = !{!298, !300}
!298 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !296, file: !2, baseType: !299, size: 64, align: 64)
!299 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !58, size: 64, align: 64, dwarfAddressSpace: 0)
!300 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !296, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!301 = !{!289, !302}
!302 = !DILocalVariable(name: "len", arg: 2, scope: !290, file: !291, line: 93, type: !9)
!303 = !DILocation(line: 93, column: 43, scope: !290, inlinedAt: !304)
!304 = !DILocation(line: 294, column: 49, scope: !271)
!305 = !DILocalVariable(name: "data", arg: 1, scope: !306, file: !307, line: 741, type: !57)
!306 = distinct !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr20slice_from_raw_parts17h1b006ee8b2666b94E", scope: !49, file: !307, line: 741, type: !308, scopeLine: 741, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !314)
!307 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "dfdd5a2e45dc68ca91fd8b633881a6d6")
!308 = !DISubroutineType(types: !309)
!309 = !{!310, !57, !9}
!310 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*const [u8]", file: !2, size: 128, align: 64, elements: !311, templateParams: !23, identifier: "a329dffc2f36de2e98a77091932cf429")
!311 = !{!312, !313}
!312 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !310, file: !2, baseType: !299, size: 64, align: 64)
!313 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !310, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!314 = !{!305, !315}
!315 = !DILocalVariable(name: "len", arg: 2, scope: !306, file: !307, line: 741, type: !9)
!316 = !DILocation(line: 741, column: 38, scope: !306, inlinedAt: !317)
!317 = !DILocation(line: 101, column: 11, scope: !290, inlinedAt: !304)
!318 = !DILocalVariable(name: "self", arg: 1, scope: !319, file: !275, line: 59, type: !57)
!319 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr9const_ptr33_$LT$impl$u20$$BP$const$u20$T$GT$4cast17hee49fc165bf262fcE", scope: !276, file: !275, line: 59, type: !320, scopeLine: 59, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !323, retainedNodes: !322)
!320 = !DISubroutineType(types: !321)
!321 = !{!6, !57}
!322 = !{!318}
!323 = !{!60, !324}
!324 = !DITemplateTypeParameter(name: "U", type: !7)
!325 = !DILocation(line: 59, column: 26, scope: !319, inlinedAt: !326)
!326 = !DILocation(line: 742, column: 25, scope: !306, inlinedAt: !317)
!327 = !DILocation(line: 294, column: 83, scope: !271)
!328 = !DILocation(line: 93, column: 59, scope: !290, inlinedAt: !304)
!329 = !DILocation(line: 741, column: 54, scope: !306, inlinedAt: !317)
!330 = !DILocalVariable(name: "metadata", arg: 2, scope: !331, file: !332, line: 113, type: !9)
!331 = distinct !DISubprogram(name: "from_raw_parts<[u8]>", linkageName: "_ZN4core3ptr8metadata14from_raw_parts17h797ac34cc92e22c3E", scope: !333, file: !332, line: 111, type: !334, scopeLine: 111, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !336)
!332 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/metadata.rs", directory: "", checksumkind: CSK_MD5, checksum: "02a0aa93591cf45ea40bc18b5bf8fc0d")
!333 = !DINamespace(name: "metadata", scope: !49)
!334 = !DISubroutineType(types: !335)
!335 = !{!310, !6, !9}
!336 = !{!337, !330}
!337 = !DILocalVariable(name: "data_address", arg: 1, scope: !331, file: !332, line: 112, type: !6)
!338 = !DILocation(line: 113, column: 5, scope: !331, inlinedAt: !339)
!339 = !DILocation(line: 742, column: 5, scope: !306, inlinedAt: !317)
!340 = !DILocation(line: 60, column: 9, scope: !319, inlinedAt: !326)
!341 = !DILocation(line: 112, column: 5, scope: !331, inlinedAt: !339)
!342 = !DILocation(line: 118, column: 36, scope: !331, inlinedAt: !339)
!343 = !DILocation(line: 118, column: 14, scope: !331, inlinedAt: !339)
!344 = !DILocalVariable(name: "bytes", arg: 1, scope: !345, file: !252, line: 419, type: !310)
!345 = distinct !DISubprogram(name: "from_bytes_with_nul_unchecked", linkageName: "_ZN4core3ffi5c_str4CStr29from_bytes_with_nul_unchecked17h870c778ef74acd2dE", scope: !253, file: !252, line: 419, type: !346, scopeLine: 419, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !348, retainedNodes: !349)
!346 = !DISubroutineType(types: !347)
!347 = !{!261, !296}
!348 = !DISubprogram(name: "from_bytes_with_nul_unchecked", linkageName: "_ZN4core3ffi5c_str4CStr29from_bytes_with_nul_unchecked17h870c778ef74acd2dE", scope: !253, file: !252, line: 419, type: !346, scopeLine: 419, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!349 = !{!344}
!350 = !DILocation(line: 419, column: 55, scope: !345, inlinedAt: !351)
!351 = !DILocation(line: 294, column: 13, scope: !271)
!352 = !DILocalVariable(name: "bytes", arg: 1, scope: !353, file: !252, line: 421, type: !310)
!353 = distinct !DISubprogram(name: "rt_impl", linkageName: "_ZN4core3ffi5c_str4CStr29from_bytes_with_nul_unchecked7rt_impl17hb384345fcc873386E", scope: !354, file: !252, line: 421, type: !346, scopeLine: 421, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !356)
!354 = !DINamespace(name: "from_bytes_with_nul_unchecked", scope: !355)
!355 = !DINamespace(name: "{impl#6}", scope: !254)
!356 = !{!352}
!357 = !DILocation(line: 421, column: 20, scope: !353, inlinedAt: !358)
!358 = !DILocation(line: 453, column: 18, scope: !345, inlinedAt: !351)
!359 = !DILocalVariable(name: "self", arg: 1, scope: !360, file: !361, line: 157, type: !310)
!360 = distinct !DISubprogram(name: "is_empty<u8>", linkageName: "_ZN4core5slice29_$LT$impl$u20$$u5b$T$u5d$$GT$8is_empty17h2c0fddf33d5aca6eE", scope: !362, file: !361, line: 157, type: !363, scopeLine: 157, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !366)
!361 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/slice/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "0e4d4565deba429279dd63f12c3964fc")
!362 = !DINamespace(name: "{impl#0}", scope: !293)
!363 = !DISubroutineType(types: !364)
!364 = !{!365, !296}
!365 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!366 = !{!359}
!367 = !DILocation(line: 157, column: 27, scope: !360, inlinedAt: !368)
!368 = !DILocation(line: 423, column: 34, scope: !353, inlinedAt: !358)
!369 = !DILocation(line: 296, column: 6, scope: !251)
!370 = distinct !DISubprogram(name: "new_v1", linkageName: "_ZN4core3fmt9Arguments6new_v117haf05f047cf203e40E", scope: !372, file: !371, line: 307, type: !494, scopeLine: 307, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !496, retainedNodes: !497)
!371 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/fmt/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "1a732c99c57cb2d76a548fb6f43c5e00")
!372 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Arguments", scope: !82, file: !2, size: 384, align: 64, elements: !373, templateParams: !23, identifier: "97b9a7f61519717934f2a78eac135a00")
!373 = !{!374, !384, !429}
!374 = !DIDerivedType(tag: DW_TAG_member, name: "pieces", scope: !372, file: !2, baseType: !375, size: 128, align: 64)
!375 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[&str]", file: !2, size: 128, align: 64, elements: !376, templateParams: !23, identifier: "d76b83877ddcb5cca61caf6bdca727ac")
!376 = !{!377, !383}
!377 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !375, file: !2, baseType: !378, size: 64, align: 64)
!378 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !379, size: 64, align: 64, dwarfAddressSpace: 0)
!379 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&str", file: !2, size: 128, align: 64, elements: !380, templateParams: !23, identifier: "857c99401054bcaa39f98e6e0c6d74b")
!380 = !{!381, !382}
!381 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !379, file: !2, baseType: !299, size: 64, align: 64)
!382 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !379, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!383 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !375, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!384 = !DIDerivedType(tag: DW_TAG_member, name: "fmt", scope: !372, file: !2, baseType: !385, size: 128, align: 64, offset: 256)
!385 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<&[core::fmt::rt::Placeholder]>", scope: !386, file: !2, size: 128, align: 64, elements: !387, templateParams: !23, identifier: "e8e6609f47c1871a21c322ffde95a37")
!386 = !DINamespace(name: "option", scope: !50)
!387 = !{!388}
!388 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !385, file: !2, size: 128, align: 64, elements: !389, templateParams: !23, identifier: "37b3b7146198c84b29d3a1b4abdd20a2", discriminator: !428)
!389 = !{!390, !424}
!390 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !388, file: !2, baseType: !391, size: 128, align: 64, extraData: i128 0)
!391 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !385, file: !2, size: 128, align: 64, elements: !23, templateParams: !392, identifier: "af362d272fbf41cd531991b2065d863d")
!392 = !{!393}
!393 = !DITemplateTypeParameter(name: "T", type: !394)
!394 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[core::fmt::rt::Placeholder]", file: !2, size: 128, align: 64, elements: !395, templateParams: !23, identifier: "47fdf0c9a6c2dc8fccd0ffdf39b17f7f")
!395 = !{!396, !423}
!396 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !394, file: !2, baseType: !397, size: 64, align: 64)
!397 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !398, size: 64, align: 64, dwarfAddressSpace: 0)
!398 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Placeholder", scope: !81, file: !2, size: 448, align: 64, elements: !399, templateParams: !23, identifier: "f9e912545d29dfae6e1488e45c7f9b5f")
!399 = !{!400, !401, !403, !404, !406, !422}
!400 = !DIDerivedType(tag: DW_TAG_member, name: "position", scope: !398, file: !2, baseType: !9, size: 64, align: 64, offset: 256)
!401 = !DIDerivedType(tag: DW_TAG_member, name: "fill", scope: !398, file: !2, baseType: !402, size: 32, align: 32, offset: 320)
!402 = !DIBasicType(name: "char", size: 32, encoding: DW_ATE_UTF)
!403 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !398, file: !2, baseType: !80, size: 8, align: 8, offset: 384)
!404 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !398, file: !2, baseType: !405, size: 32, align: 32, offset: 352)
!405 = !DIBasicType(name: "u32", size: 32, encoding: DW_ATE_unsigned)
!406 = !DIDerivedType(tag: DW_TAG_member, name: "precision", scope: !398, file: !2, baseType: !407, size: 128, align: 64)
!407 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Count", scope: !81, file: !2, size: 128, align: 64, elements: !408, templateParams: !23, identifier: "3a9fb453b56e3f0161eaa2682fd5358")
!408 = !{!409}
!409 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !407, file: !2, size: 128, align: 64, elements: !410, templateParams: !23, identifier: "e94ed686e8e2b4d13253476cf17f01cf", discriminator: !421)
!410 = !{!411, !415, !419}
!411 = !DIDerivedType(tag: DW_TAG_member, name: "Is", scope: !409, file: !2, baseType: !412, size: 128, align: 64, extraData: i128 0)
!412 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Is", scope: !407, file: !2, size: 128, align: 64, elements: !413, templateParams: !23, identifier: "b7b8f5e9950d62d71f6841c76dc5d207")
!413 = !{!414}
!414 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !412, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!415 = !DIDerivedType(tag: DW_TAG_member, name: "Param", scope: !409, file: !2, baseType: !416, size: 128, align: 64, extraData: i128 1)
!416 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Param", scope: !407, file: !2, size: 128, align: 64, elements: !417, templateParams: !23, identifier: "72f32259ed65964d4422c58c671182e6")
!417 = !{!418}
!418 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !416, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!419 = !DIDerivedType(tag: DW_TAG_member, name: "Implied", scope: !409, file: !2, baseType: !420, size: 128, align: 64, extraData: i128 2)
!420 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Implied", scope: !407, file: !2, size: 128, align: 64, elements: !23, identifier: "9a8531e399a9185924d7ae905de3eaa5")
!421 = !DIDerivedType(tag: DW_TAG_member, scope: !407, file: !2, baseType: !90, size: 64, align: 64, flags: DIFlagArtificial)
!422 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !398, file: !2, baseType: !407, size: 128, align: 64, offset: 128)
!423 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !394, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!424 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !388, file: !2, baseType: !425, size: 128, align: 64)
!425 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !385, file: !2, size: 128, align: 64, elements: !426, templateParams: !392, identifier: "f7261d75e4e26656401509bb19c411a")
!426 = !{!427}
!427 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !425, file: !2, baseType: !394, size: 128, align: 64)
!428 = !DIDerivedType(tag: DW_TAG_member, scope: !385, file: !2, baseType: !90, size: 64, align: 64, flags: DIFlagArtificial)
!429 = !DIDerivedType(tag: DW_TAG_member, name: "args", scope: !372, file: !2, baseType: !430, size: 128, align: 64, offset: 128)
!430 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[core::fmt::rt::Argument]", file: !2, size: 128, align: 64, elements: !431, templateParams: !23, identifier: "bda6d359ceffb286718417715532258f")
!431 = !{!432, !493}
!432 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !430, file: !2, baseType: !433, size: 64, align: 64)
!433 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !434, size: 64, align: 64, dwarfAddressSpace: 0)
!434 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Argument", scope: !81, file: !2, size: 128, align: 64, elements: !435, templateParams: !23, identifier: "8d158269e4a7bd386dd968e9159c9787")
!435 = !{!436, !440}
!436 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !434, file: !2, baseType: !437, size: 64, align: 64)
!437 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::fmt::rt::{extern#0}::Opaque", baseType: !438, size: 64, align: 64, dwarfAddressSpace: 0)
!438 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Opaque", scope: !439, file: !2, align: 8, elements: !23, identifier: "8a9c2db0a12a902ebdcb0dbeb6c24f71")
!439 = !DINamespace(name: "{extern#0}", scope: !81)
!440 = !DIDerivedType(tag: DW_TAG_member, name: "formatter", scope: !434, file: !2, baseType: !441, size: 64, align: 64, offset: 64)
!441 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "fn(&core::fmt::rt::{extern#0}::Opaque, &mut core::fmt::Formatter) -> core::result::Result<(), core::fmt::Error>", baseType: !442, size: 64, align: 64, dwarfAddressSpace: 0)
!442 = !DISubroutineType(types: !443)
!443 = !{!444, !437, !461}
!444 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<(), core::fmt::Error>", scope: !445, file: !2, size: 8, align: 8, elements: !446, templateParams: !23, identifier: "c16cd1ddb2cfd6554219dea51577a2e8")
!445 = !DINamespace(name: "result", scope: !50)
!446 = !{!447}
!447 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !444, file: !2, size: 8, align: 8, elements: !448, templateParams: !23, identifier: "a4ecf398778c2e848e3c1220a4a76b61", discriminator: !460)
!448 = !{!449, !456}
!449 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !447, file: !2, baseType: !450, size: 8, align: 8, extraData: i128 0)
!450 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !444, file: !2, size: 8, align: 8, elements: !451, templateParams: !453, identifier: "3ffb1052c90972388064fd146e2f8322")
!451 = !{!452}
!452 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !450, file: !2, baseType: !7, align: 8, offset: 8)
!453 = !{!169, !454}
!454 = !DITemplateTypeParameter(name: "E", type: !455)
!455 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Error", scope: !82, file: !2, align: 8, elements: !23, identifier: "fabf462d593cb7323bab87c5ccae99e5")
!456 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !447, file: !2, baseType: !457, size: 8, align: 8, extraData: i128 1)
!457 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !444, file: !2, size: 8, align: 8, elements: !458, templateParams: !453, identifier: "31eded78ee8f6405b3f6b25230fcb7f2")
!458 = !{!459}
!459 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !457, file: !2, baseType: !455, align: 8, offset: 8)
!460 = !DIDerivedType(tag: DW_TAG_member, scope: !444, file: !2, baseType: !58, size: 8, align: 8, flags: DIFlagArtificial)
!461 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut core::fmt::Formatter", baseType: !462, size: 64, align: 64, dwarfAddressSpace: 0)
!462 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Formatter", scope: !82, file: !2, size: 512, align: 64, elements: !463, templateParams: !23, identifier: "24db6a957babfa7ad21e87b629d084b9")
!463 = !{!464, !465, !466, !467, !481, !482}
!464 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !462, file: !2, baseType: !405, size: 32, align: 32, offset: 416)
!465 = !DIDerivedType(tag: DW_TAG_member, name: "fill", scope: !462, file: !2, baseType: !402, size: 32, align: 32, offset: 384)
!466 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !462, file: !2, baseType: !80, size: 8, align: 8, offset: 448)
!467 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !462, file: !2, baseType: !468, size: 128, align: 64)
!468 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<usize>", scope: !386, file: !2, size: 128, align: 64, elements: !469, templateParams: !23, identifier: "373286e49741ea7212c919f559823729")
!469 = !{!470}
!470 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !468, file: !2, size: 128, align: 64, elements: !471, templateParams: !23, identifier: "27282f56e5ac35eac4208dca9d3e9750", discriminator: !480)
!471 = !{!472, !476}
!472 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !470, file: !2, baseType: !473, size: 128, align: 64, extraData: i128 0)
!473 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !468, file: !2, size: 128, align: 64, elements: !23, templateParams: !474, identifier: "940c2d1a2bf03f4fa2ded9c6cfa4dfdb")
!474 = !{!475}
!475 = !DITemplateTypeParameter(name: "T", type: !9)
!476 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !470, file: !2, baseType: !477, size: 128, align: 64, extraData: i128 1)
!477 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !468, file: !2, size: 128, align: 64, elements: !478, templateParams: !474, identifier: "2d2e55d78e19b5a1a3da181652619641")
!478 = !{!479}
!479 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !477, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!480 = !DIDerivedType(tag: DW_TAG_member, scope: !468, file: !2, baseType: !90, size: 64, align: 64, flags: DIFlagArtificial)
!481 = !DIDerivedType(tag: DW_TAG_member, name: "precision", scope: !462, file: !2, baseType: !468, size: 128, align: 64, offset: 128)
!482 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !462, file: !2, baseType: !483, size: 128, align: 64, offset: 256)
!483 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&mut dyn core::fmt::Write", file: !2, size: 128, align: 64, elements: !484, templateParams: !23, identifier: "2bb765ae47838f245a33dd12f32f1c80")
!484 = !{!485, !488}
!485 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !483, file: !2, baseType: !486, size: 64, align: 64)
!486 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !487, size: 64, align: 64, dwarfAddressSpace: 0)
!487 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "dyn core::fmt::Write", file: !2, align: 8, elements: !23, identifier: "14b68421bcc4d310326cdecd9e8b251b")
!488 = !DIDerivedType(tag: DW_TAG_member, name: "vtable", scope: !483, file: !2, baseType: !489, size: 64, align: 64, offset: 64)
!489 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&[usize; 3]", baseType: !490, size: 64, align: 64, dwarfAddressSpace: 0)
!490 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 192, align: 64, elements: !491)
!491 = !{!492}
!492 = !DISubrange(count: 3, lowerBound: 0)
!493 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !430, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!494 = !DISubroutineType(types: !495)
!495 = !{!372, !375, !430}
!496 = !DISubprogram(name: "new_v1", linkageName: "_ZN4core3fmt9Arguments6new_v117haf05f047cf203e40E", scope: !372, file: !371, line: 307, type: !494, scopeLine: 307, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!497 = !{!498, !499}
!498 = !DILocalVariable(name: "pieces", arg: 1, scope: !370, file: !371, line: 307, type: !375)
!499 = !DILocalVariable(name: "args", arg: 2, scope: !370, file: !371, line: 307, type: !430)
!500 = !DILocation(line: 307, column: 19, scope: !370)
!501 = !DILocation(line: 307, column: 47, scope: !370)
!502 = !DILocation(line: 308, column: 12, scope: !370)
!503 = !DILocation(line: 308, column: 56, scope: !370)
!504 = !DILocation(line: 308, column: 41, scope: !370)
!505 = !{i8 0, i8 2}
!506 = !DILocation(line: 311, column: 34, scope: !370)
!507 = !DILocation(line: 311, column: 9, scope: !370)
!508 = !{i64 8}
!509 = !DILocation(line: 312, column: 6, scope: !370)
!510 = !DILocation(line: 309, column: 20, scope: !370)
!511 = !DILocalVariable(name: "pieces", arg: 1, scope: !512, file: !371, line: 297, type: !375)
!512 = distinct !DISubprogram(name: "new_const", linkageName: "_ZN4core3fmt9Arguments9new_const17hdef35eaedd292500E", scope: !372, file: !371, line: 297, type: !513, scopeLine: 297, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !515, retainedNodes: !516)
!513 = !DISubroutineType(types: !514)
!514 = !{!372, !375}
!515 = !DISubprogram(name: "new_const", linkageName: "_ZN4core3fmt9Arguments9new_const17hdef35eaedd292500E", scope: !372, file: !371, line: 297, type: !513, scopeLine: 297, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!516 = !{!511}
!517 = !DILocation(line: 297, column: 28, scope: !512, inlinedAt: !518)
!518 = !DILocation(line: 61, column: 38, scope: !519)
!519 = !DILexicalBlockFile(scope: !370, file: !520, discriminator: 0)
!520 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/panic.rs", directory: "", checksumkind: CSK_MD5, checksum: "0e4b0a839cf76d301cd91e0b8d8296bd")
!521 = !DILocation(line: 301, column: 34, scope: !512, inlinedAt: !518)
!522 = !DILocation(line: 301, column: 9, scope: !512, inlinedAt: !518)
!523 = !DILocation(line: 309, column: 13, scope: !370)
!524 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hcb9b25a828559e9cE", scope: !526, file: !525, line: 250, type: !529, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !535, retainedNodes: !532)
!525 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ops/function.rs", directory: "", checksumkind: CSK_MD5, checksum: "cfb73adf0f4bb6df3856d6eaf613e707")
!526 = !DINamespace(name: "FnOnce", scope: !527)
!527 = !DINamespace(name: "function", scope: !528)
!528 = !DINamespace(name: "ops", scope: !50)
!529 = !DISubroutineType(types: !530)
!530 = !{!211, !531}
!531 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::rt::lang_start::{closure_env#0}<()>", baseType: !14, size: 64, align: 64, dwarfAddressSpace: 0)
!532 = !{!533, !534}
!533 = !DILocalVariable(arg: 1, scope: !524, file: !525, line: 250, type: !531)
!534 = !DILocalVariable(arg: 2, scope: !524, file: !525, line: 250, type: !7)
!535 = !{!536, !537}
!536 = !DITemplateTypeParameter(name: "Self", type: !14)
!537 = !DITemplateTypeParameter(name: "Args", type: !7)
!538 = !DILocation(line: 250, column: 5, scope: !524)
!539 = distinct !DISubprogram(name: "call_once<fn(), ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17hd2820b987ad298deE", scope: !526, file: !525, line: 250, type: !161, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !543, retainedNodes: !540)
!540 = !{!541, !542}
!541 = !DILocalVariable(arg: 1, scope: !539, file: !525, line: 250, type: !20)
!542 = !DILocalVariable(arg: 2, scope: !539, file: !525, line: 250, type: !7)
!543 = !{!544, !537}
!544 = !DITemplateTypeParameter(name: "Self", type: !20)
!545 = !DILocation(line: 250, column: 5, scope: !539)
!546 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17hdbf60757cdc264edE", scope: !526, file: !525, line: 250, type: !547, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !535, retainedNodes: !549)
!547 = !DISubroutineType(types: !548)
!548 = !{!211, !14}
!549 = !{!550, !551}
!550 = !DILocalVariable(arg: 1, scope: !546, file: !525, line: 250, type: !14)
!551 = !DILocalVariable(arg: 2, scope: !546, file: !525, line: 250, type: !7)
!552 = !DILocation(line: 250, column: 5, scope: !546)
!553 = distinct !DISubprogram(name: "drop_in_place<alloc::string::String>", linkageName: "_ZN4core3ptr42drop_in_place$LT$alloc..string..String$GT$17h25a6b3f1c28a514cE", scope: !49, file: !307, line: 497, type: !554, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !563, retainedNodes: !561)
!554 = !DISubroutineType(types: !555)
!555 = !{null, !556}
!556 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::string::String", baseType: !557, size: 64, align: 64, dwarfAddressSpace: 0)
!557 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "String", scope: !558, file: !2, size: 192, align: 64, elements: !559, templateParams: !23, identifier: "12aad70613dca8324061db976742e07")
!558 = !DINamespace(name: "string", scope: !35)
!559 = !{!560}
!560 = !DIDerivedType(tag: DW_TAG_member, name: "vec", scope: !557, file: !2, baseType: !39, size: 192, align: 64)
!561 = !{!562}
!562 = !DILocalVariable(arg: 1, scope: !553, file: !307, line: 497, type: !556)
!563 = !{!564}
!564 = !DITemplateTypeParameter(name: "T", type: !557)
!565 = !DILocation(line: 497, column: 1, scope: !553)
!566 = distinct !DISubprogram(name: "drop_in_place<alloc::vec::Vec<u8, alloc::alloc::Global>>", linkageName: "_ZN4core3ptr46drop_in_place$LT$alloc..vec..Vec$LT$u8$GT$$GT$17h0625a18e324ff20bE", scope: !49, file: !307, line: 497, type: !567, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !572, retainedNodes: !570)
!567 = !DISubroutineType(types: !568)
!568 = !{null, !569}
!569 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::vec::Vec<u8, alloc::alloc::Global>", baseType: !39, size: 64, align: 64, dwarfAddressSpace: 0)
!570 = !{!571}
!571 = !DILocalVariable(arg: 1, scope: !566, file: !307, line: 497, type: !569)
!572 = !{!573}
!573 = !DITemplateTypeParameter(name: "T", type: !39)
!574 = !DILocation(line: 497, column: 1, scope: !566)
!575 = distinct !DISubprogram(name: "drop_in_place<alloc::ffi::c_str::NulError>", linkageName: "_ZN4core3ptr48drop_in_place$LT$alloc..ffi..c_str..NulError$GT$17h35d07e3e3aa4a43cE", scope: !49, file: !307, line: 497, type: !576, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !581, retainedNodes: !579)
!576 = !DISubroutineType(types: !577)
!577 = !{null, !578}
!578 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::ffi::c_str::NulError", baseType: !32, size: 64, align: 64, dwarfAddressSpace: 0)
!579 = !{!580}
!580 = !DILocalVariable(arg: 1, scope: !575, file: !307, line: 497, type: !578)
!581 = !{!582}
!582 = !DITemplateTypeParameter(name: "T", type: !32)
!583 = !DILocation(line: 497, column: 1, scope: !575)
!584 = distinct !DISubprogram(name: "drop_in_place<alloc::borrow::Cow<str>>", linkageName: "_ZN4core3ptr50drop_in_place$LT$alloc..borrow..Cow$LT$str$GT$$GT$17hf53a940025115e5eE", scope: !49, file: !307, line: 497, type: !585, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !606, retainedNodes: !604)
!585 = !DISubroutineType(types: !586)
!586 = !{null, !587}
!587 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::borrow::Cow<str>", baseType: !588, size: 64, align: 64, dwarfAddressSpace: 0)
!588 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Cow<str>", scope: !589, file: !2, size: 192, align: 64, elements: !590, templateParams: !23, identifier: "c45f8a473ed0f47d1e1f3279814d7c88")
!589 = !DINamespace(name: "borrow", scope: !35)
!590 = !{!591}
!591 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !588, file: !2, size: 192, align: 64, elements: !592, templateParams: !23, identifier: "abd305d96a1874c93716353365fb7f4e", discriminator: !603)
!592 = !{!593, !599}
!593 = !DIDerivedType(tag: DW_TAG_member, name: "Borrowed", scope: !591, file: !2, baseType: !594, size: 192, align: 64, extraData: i128 0)
!594 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Borrowed", scope: !588, file: !2, size: 192, align: 64, elements: !595, templateParams: !597, identifier: "9f1a1e5f83a022e3e0791433597cc36e")
!595 = !{!596}
!596 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !594, file: !2, baseType: !379, size: 128, align: 64, offset: 64)
!597 = !{!598}
!598 = !DITemplateTypeParameter(name: "B", type: !58)
!599 = !DIDerivedType(tag: DW_TAG_member, name: "Owned", scope: !591, file: !2, baseType: !600, size: 192, align: 64)
!600 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Owned", scope: !588, file: !2, size: 192, align: 64, elements: !601, templateParams: !597, identifier: "976a40ca3fde1c4dbc0f1756cbc694ed")
!601 = !{!602}
!602 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !600, file: !2, baseType: !557, size: 192, align: 64)
!603 = !DIDerivedType(tag: DW_TAG_member, scope: !588, file: !2, baseType: !90, size: 64, align: 64, flags: DIFlagArtificial)
!604 = !{!605}
!605 = !DILocalVariable(arg: 1, scope: !584, file: !307, line: 497, type: !587)
!606 = !{!607}
!607 = !DITemplateTypeParameter(name: "T", type: !588)
!608 = !DILocation(line: 497, column: 1, scope: !584)
!609 = distinct !DISubprogram(name: "drop_in_place<alloc::raw_vec::RawVec<u8, alloc::alloc::Global>>", linkageName: "_ZN4core3ptr53drop_in_place$LT$alloc..raw_vec..RawVec$LT$u8$GT$$GT$17h8b86d39701a91979E", scope: !49, file: !307, line: 497, type: !610, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !615, retainedNodes: !613)
!610 = !DISubroutineType(types: !611)
!611 = !{null, !612}
!612 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::raw_vec::RawVec<u8, alloc::alloc::Global>", baseType: !43, size: 64, align: 64, dwarfAddressSpace: 0)
!613 = !{!614}
!614 = !DILocalVariable(arg: 1, scope: !609, file: !307, line: 497, type: !612)
!615 = !{!616}
!616 = !DITemplateTypeParameter(name: "T", type: !43)
!617 = !DILocation(line: 497, column: 1, scope: !609)
!618 = distinct !DISubprogram(name: "drop_in_place<std::rt::lang_start::{closure_env#0}<()>>", linkageName: "_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h8625306d68929b05E", scope: !49, file: !307, line: 497, type: !619, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !623, retainedNodes: !621)
!619 = !DISubroutineType(types: !620)
!620 = !{null, !531}
!621 = !{!622}
!622 = !DILocalVariable(arg: 1, scope: !618, file: !307, line: 497, type: !531)
!623 = !{!624}
!624 = !DITemplateTypeParameter(name: "T", type: !14)
!625 = !DILocation(line: 497, column: 1, scope: !618)
!626 = distinct !DISubprogram(name: "expect<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>", linkageName: "_ZN4core6result19Result$LT$T$C$E$GT$6expect17h466ee2b34e01a9fcE", scope: !628, file: !627, line: 1027, type: !651, scopeLine: 1027, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !643, declaration: !661, retainedNodes: !662)
!627 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/result.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc5a60bd854808f064598d4193434956")
!628 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>", scope: !445, file: !2, size: 256, align: 64, elements: !629, templateParams: !23, identifier: "279c08265fe148cabcc7b3e64f0d8abd")
!629 = !{!630}
!630 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !628, file: !2, size: 256, align: 64, elements: !631, templateParams: !23, identifier: "f8f4a73ade9970f868299f66e8be0762", discriminator: !650)
!631 = !{!632, !646}
!632 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !630, file: !2, baseType: !633, size: 256, align: 64, extraData: i128 0)
!633 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !628, file: !2, size: 256, align: 64, elements: !634, templateParams: !643, identifier: "2a877efd991d226819b8faa0f7fe0501")
!634 = !{!635}
!635 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !633, file: !2, baseType: !636, size: 128, align: 64, offset: 64)
!636 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "CString", scope: !33, file: !2, size: 128, align: 64, elements: !637, templateParams: !23, identifier: "cdd80e7eb770fcff1808e197e04751a5")
!637 = !{!638}
!638 = !DIDerivedType(tag: DW_TAG_member, name: "inner", scope: !636, file: !2, baseType: !639, size: 128, align: 64)
!639 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "alloc::boxed::Box<[u8], alloc::alloc::Global>", file: !2, size: 128, align: 64, elements: !640, templateParams: !23, identifier: "2ca82ea3b1346c39e151701fe478544c")
!640 = !{!641, !642}
!641 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !639, file: !2, baseType: !299, size: 64, align: 64)
!642 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !639, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!643 = !{!644, !645}
!644 = !DITemplateTypeParameter(name: "T", type: !636)
!645 = !DITemplateTypeParameter(name: "E", type: !32)
!646 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !630, file: !2, baseType: !647, size: 256, align: 64)
!647 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !628, file: !2, size: 256, align: 64, elements: !648, templateParams: !643, identifier: "654d313ff24ca66f5f31aa631da7ede2")
!648 = !{!649}
!649 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !647, file: !2, baseType: !32, size: 256, align: 64)
!650 = !DIDerivedType(tag: DW_TAG_member, scope: !628, file: !2, baseType: !90, size: 64, align: 64, flags: DIFlagArtificial)
!651 = !DISubroutineType(types: !652)
!652 = !{!636, !628, !379, !653}
!653 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::panic::location::Location", baseType: !654, size: 64, align: 64, dwarfAddressSpace: 0)
!654 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Location", scope: !655, file: !2, size: 192, align: 64, elements: !657, templateParams: !23, identifier: "f862a06a515bcb95b0a2474a4028877b")
!655 = !DINamespace(name: "location", scope: !656)
!656 = !DINamespace(name: "panic", scope: !50)
!657 = !{!658, !659, !660}
!658 = !DIDerivedType(tag: DW_TAG_member, name: "file", scope: !654, file: !2, baseType: !379, size: 128, align: 64)
!659 = !DIDerivedType(tag: DW_TAG_member, name: "line", scope: !654, file: !2, baseType: !405, size: 32, align: 32, offset: 128)
!660 = !DIDerivedType(tag: DW_TAG_member, name: "col", scope: !654, file: !2, baseType: !405, size: 32, align: 32, offset: 160)
!661 = !DISubprogram(name: "expect<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>", linkageName: "_ZN4core6result19Result$LT$T$C$E$GT$6expect17h466ee2b34e01a9fcE", scope: !628, file: !627, line: 1027, type: !651, scopeLine: 1027, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !643)
!662 = !{!663, !664, !665, !667}
!663 = !DILocalVariable(name: "self", arg: 1, scope: !626, file: !627, line: 1027, type: !628)
!664 = !DILocalVariable(name: "msg", arg: 2, scope: !626, file: !627, line: 1027, type: !379)
!665 = !DILocalVariable(name: "t", scope: !666, file: !627, line: 1032, type: !636, align: 8)
!666 = distinct !DILexicalBlock(scope: !626, file: !627, line: 1032, column: 13)
!667 = !DILocalVariable(name: "e", scope: !668, file: !627, line: 1033, type: !32, align: 8)
!668 = distinct !DILexicalBlock(scope: !626, file: !627, line: 1033, column: 13)
!669 = !DILocation(line: 1027, column: 19, scope: !626)
!670 = !DILocation(line: 1027, column: 25, scope: !626)
!671 = !DILocation(line: 1033, column: 17, scope: !668)
!672 = !DILocation(line: 1031, column: 15, scope: !626)
!673 = !DILocation(line: 1031, column: 9, scope: !626)
!674 = !DILocation(line: 1032, column: 16, scope: !626)
!675 = !{i64 1}
!676 = !DILocation(line: 1032, column: 16, scope: !666)
!677 = !DILocation(line: 1035, column: 6, scope: !626)
!678 = !DILocation(line: 1033, column: 17, scope: !626)
!679 = !DILocation(line: 1033, column: 23, scope: !668)
!680 = !DILocation(line: 1033, column: 44, scope: !626)
!681 = !DILocation(line: 1027, column: 5, scope: !626)
!682 = distinct !DISubprogram(name: "report", linkageName: "_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h32ccef046a02d066E", scope: !683, file: !220, line: 2252, type: !684, scopeLine: 2252, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !686)
!683 = !DINamespace(name: "{impl#53}", scope: !222)
!684 = !DISubroutineType(types: !685)
!685 = !{!221, !7}
!686 = !{!687, !688}
!687 = !DILocalVariable(name: "self", scope: !682, file: !220, line: 2252, type: !7, align: 1)
!688 = !DILocalVariable(arg: 1, scope: !682, file: !220, line: 2252, type: !7)
!689 = !DILocation(line: 2252, column: 15, scope: !682)
!690 = !DILocation(line: 2254, column: 6, scope: !682)
!691 = distinct !DISubprogram(name: "fmt", linkageName: "_ZN58_$LT$alloc..string..String$u20$as$u20$core..fmt..Debug$GT$3fmt17hf80a9b0967fff266E", scope: !693, file: !692, line: 2270, type: !694, scopeLine: 2270, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !697)
!692 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/string.rs", directory: "", checksumkind: CSK_MD5, checksum: "95eca73ded9509588a664aca9823561e")
!693 = !DINamespace(name: "{impl#22}", scope: !558)
!694 = !DISubroutineType(types: !695)
!695 = !{!444, !696, !461}
!696 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::string::String", baseType: !557, size: 64, align: 64, dwarfAddressSpace: 0)
!697 = !{!698, !699}
!698 = !DILocalVariable(name: "self", arg: 1, scope: !691, file: !692, line: 2270, type: !696)
!699 = !DILocalVariable(name: "f", arg: 2, scope: !691, file: !692, line: 2270, type: !461)
!700 = !DILocation(line: 2270, column: 12, scope: !691)
!701 = !DILocalVariable(name: "self", arg: 1, scope: !702, file: !692, line: 2447, type: !696)
!702 = distinct !DISubprogram(name: "deref", linkageName: "_ZN65_$LT$alloc..string..String$u20$as$u20$core..ops..deref..Deref$GT$5deref17h55a6143d9b5a61e3E", scope: !703, file: !692, line: 2447, type: !704, scopeLine: 2447, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !706)
!703 = !DINamespace(name: "{impl#38}", scope: !558)
!704 = !DISubroutineType(types: !705)
!705 = !{!379, !696}
!706 = !{!701}
!707 = !DILocation(line: 2447, column: 14, scope: !702, inlinedAt: !708)
!708 = !DILocation(line: 2271, column: 26, scope: !691)
!709 = !DILocalVariable(name: "self", scope: !710, file: !711, line: 2609, type: !569, align: 8)
!710 = distinct !DISubprogram(name: "deref<u8, alloc::alloc::Global>", linkageName: "_ZN72_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..ops..deref..Deref$GT$5deref17hab5d96fa8d9c5ab8E", scope: !712, file: !711, line: 2609, type: !713, scopeLine: 2609, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, retainedNodes: !716)
!711 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/vec/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "a88074f743962c5fca8d265b1ebd71bf")
!712 = !DINamespace(name: "{impl#8}", scope: !40)
!713 = !DISubroutineType(types: !714)
!714 = !{!296, !715}
!715 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::vec::Vec<u8, alloc::alloc::Global>", baseType: !39, size: 64, align: 64, dwarfAddressSpace: 0)
!716 = !{!709}
!717 = !DILocation(line: 2609, column: 14, scope: !710, inlinedAt: !718)
!718 = !DILocation(line: 2448, column: 43, scope: !702, inlinedAt: !708)
!719 = !DILocalVariable(name: "self", scope: !720, file: !711, line: 1237, type: !569, align: 8)
!720 = distinct !DISubprogram(name: "as_ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$6as_ptr17hdc20d7e4aa6439ccE", scope: !39, file: !711, line: 1237, type: !721, scopeLine: 1237, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, declaration: !723, retainedNodes: !724)
!721 = !DISubroutineType(types: !722)
!722 = !{!57, !715}
!723 = !DISubprogram(name: "as_ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$6as_ptr17hdc20d7e4aa6439ccE", scope: !39, file: !711, line: 1237, type: !721, scopeLine: 1237, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !68)
!724 = !{!719}
!725 = !DILocation(line: 1237, column: 19, scope: !720, inlinedAt: !726)
!726 = !DILocation(line: 2610, column: 45, scope: !710, inlinedAt: !718)
!727 = !DILocalVariable(name: "self", scope: !728, file: !729, line: 222, type: !612, align: 8)
!728 = distinct !DISubprogram(name: "ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$3ptr17he1c1f8a7a597d63aE", scope: !43, file: !729, line: 222, type: !730, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, declaration: !734, retainedNodes: !735)
!729 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/raw_vec.rs", directory: "", checksumkind: CSK_MD5, checksum: "dce40d2691c2431814283227df63f19c")
!730 = !DISubroutineType(types: !731)
!731 = !{!732, !733}
!732 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut u8", baseType: !58, size: 64, align: 64, dwarfAddressSpace: 0)
!733 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::raw_vec::RawVec<u8, alloc::alloc::Global>", baseType: !43, size: 64, align: 64, dwarfAddressSpace: 0)
!734 = !DISubprogram(name: "ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$3ptr17he1c1f8a7a597d63aE", scope: !43, file: !729, line: 222, type: !730, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !68)
!735 = !{!727}
!736 = !DILocation(line: 222, column: 16, scope: !728, inlinedAt: !737)
!737 = !DILocation(line: 1240, column: 18, scope: !720, inlinedAt: !726)
!738 = !DILocation(line: 2270, column: 19, scope: !691)
!739 = !DILocalVariable(name: "self", scope: !740, file: !741, line: 106, type: !47, align: 8)
!740 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h2c89b526eb52c62aE", scope: !47, file: !741, line: 106, type: !742, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !744, retainedNodes: !745)
!741 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/unique.rs", directory: "", checksumkind: CSK_MD5, checksum: "b03d94b280bcfecff8d78a47d618956e")
!742 = !DISubroutineType(types: !743)
!743 = !{!732, !47}
!744 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h2c89b526eb52c62aE", scope: !47, file: !741, line: 106, type: !742, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!745 = !{!739}
!746 = !DILocation(line: 106, column: 25, scope: !740, inlinedAt: !747)
!747 = !DILocation(line: 223, column: 18, scope: !728, inlinedAt: !737)
!748 = !DILocation(line: 223, column: 9, scope: !728, inlinedAt: !737)
!749 = !DILocalVariable(name: "self", arg: 1, scope: !750, file: !751, line: 325, type: !53)
!750 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hdd87f3683fb4759bE", scope: !53, file: !751, line: 325, type: !752, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !754, retainedNodes: !755)
!751 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/non_null.rs", directory: "", checksumkind: CSK_MD5, checksum: "40b742b4ed978e8adca19e7a6eff23dc")
!752 = !DISubroutineType(types: !753)
!753 = !{!732, !53}
!754 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hdd87f3683fb4759bE", scope: !53, file: !751, line: 325, type: !752, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!755 = !{!749}
!756 = !DILocation(line: 325, column: 25, scope: !750, inlinedAt: !757)
!757 = !DILocation(line: 107, column: 22, scope: !740, inlinedAt: !747)
!758 = !DILocation(line: 1240, column: 9, scope: !720, inlinedAt: !726)
!759 = !DILocalVariable(name: "data", arg: 1, scope: !760, file: !291, line: 93, type: !57)
!760 = distinct !DISubprogram(name: "from_raw_parts<u8>", linkageName: "_ZN4core5slice3raw14from_raw_parts17h93a6eeed9b268014E", scope: !292, file: !291, line: 93, type: !294, scopeLine: 93, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !761)
!761 = !{!759, !762}
!762 = !DILocalVariable(name: "len", arg: 2, scope: !760, file: !291, line: 93, type: !9)
!763 = !DILocation(line: 93, column: 43, scope: !760, inlinedAt: !764)
!764 = !DILocation(line: 2610, column: 18, scope: !710, inlinedAt: !718)
!765 = !DILocalVariable(name: "data", arg: 1, scope: !766, file: !307, line: 741, type: !57)
!766 = distinct !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr20slice_from_raw_parts17h1b006ee8b2666b94E", scope: !49, file: !307, line: 741, type: !308, scopeLine: 741, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !767)
!767 = !{!765, !768}
!768 = !DILocalVariable(name: "len", arg: 2, scope: !766, file: !307, line: 741, type: !9)
!769 = !DILocation(line: 741, column: 38, scope: !766, inlinedAt: !770)
!770 = !DILocation(line: 101, column: 11, scope: !760, inlinedAt: !764)
!771 = !DILocalVariable(name: "self", arg: 1, scope: !772, file: !275, line: 59, type: !57)
!772 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr9const_ptr33_$LT$impl$u20$$BP$const$u20$T$GT$4cast17hee49fc165bf262fcE", scope: !276, file: !275, line: 59, type: !320, scopeLine: 59, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !323, retainedNodes: !773)
!773 = !{!771}
!774 = !DILocation(line: 59, column: 26, scope: !772, inlinedAt: !775)
!775 = !DILocation(line: 742, column: 25, scope: !766, inlinedAt: !770)
!776 = !DILocation(line: 2610, column: 55, scope: !710, inlinedAt: !718)
!777 = !DILocation(line: 93, column: 59, scope: !760, inlinedAt: !764)
!778 = !DILocation(line: 741, column: 54, scope: !766, inlinedAt: !770)
!779 = !DILocalVariable(name: "metadata", arg: 2, scope: !780, file: !332, line: 113, type: !9)
!780 = distinct !DISubprogram(name: "from_raw_parts<[u8]>", linkageName: "_ZN4core3ptr8metadata14from_raw_parts17h797ac34cc92e22c3E", scope: !333, file: !332, line: 111, type: !334, scopeLine: 111, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !781)
!781 = !{!782, !779}
!782 = !DILocalVariable(name: "data_address", arg: 1, scope: !780, file: !332, line: 112, type: !6)
!783 = !DILocation(line: 113, column: 5, scope: !780, inlinedAt: !784)
!784 = !DILocation(line: 742, column: 5, scope: !766, inlinedAt: !770)
!785 = !DILocation(line: 60, column: 9, scope: !772, inlinedAt: !775)
!786 = !DILocation(line: 112, column: 5, scope: !780, inlinedAt: !784)
!787 = !DILocation(line: 118, column: 36, scope: !780, inlinedAt: !784)
!788 = !DILocation(line: 118, column: 14, scope: !780, inlinedAt: !784)
!789 = !DILocalVariable(name: "v", arg: 1, scope: !790, file: !791, line: 173, type: !310)
!790 = distinct !DISubprogram(name: "from_utf8_unchecked", linkageName: "_ZN4core3str8converts19from_utf8_unchecked17hfd3f94d3b147ff80E", scope: !792, file: !791, line: 173, type: !794, scopeLine: 173, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !796)
!791 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/str/converts.rs", directory: "", checksumkind: CSK_MD5, checksum: "da1fe9292a112b914c758915c9011305")
!792 = !DINamespace(name: "converts", scope: !793)
!793 = !DINamespace(name: "str", scope: !50)
!794 = !DISubroutineType(types: !795)
!795 = !{!379, !296}
!796 = !{!789}
!797 = !DILocation(line: 173, column: 41, scope: !790, inlinedAt: !798)
!798 = !DILocation(line: 2448, column: 18, scope: !702, inlinedAt: !708)
!799 = !DILocation(line: 2271, column: 9, scope: !691)
!800 = !DILocation(line: 2272, column: 6, scope: !691)
!801 = distinct !DISubprogram(name: "new<&str>", linkageName: "_ZN5alloc3ffi5c_str7CString3new17h9c9aab13dd29e27dE", scope: !636, file: !802, line: 261, type: !803, scopeLine: 261, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !806, declaration: !805, retainedNodes: !808)
!802 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/ffi/c_str.rs", directory: "", checksumkind: CSK_MD5, checksum: "6077afbc47f42db6dd4d4ab1ce5fcb00")
!803 = !DISubroutineType(types: !804)
!804 = !{!628, !379}
!805 = !DISubprogram(name: "new<&str>", linkageName: "_ZN5alloc3ffi5c_str7CString3new17h9c9aab13dd29e27dE", scope: !636, file: !802, line: 261, type: !803, scopeLine: 261, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !806)
!806 = !{!807}
!807 = !DITemplateTypeParameter(name: "T", type: !379)
!808 = !{!809}
!809 = !DILocalVariable(name: "t", arg: 1, scope: !801, file: !802, line: 261, type: !379)
!810 = !DILocation(line: 261, column: 34, scope: !801)
!811 = !DILocation(line: 316, column: 9, scope: !801)
!812 = !DILocation(line: 317, column: 6, scope: !801)
!813 = distinct !DISubprogram(name: "into_raw", linkageName: "_ZN5alloc3ffi5c_str7CString8into_raw17h057da91845677656E", scope: !636, file: !802, line: 450, type: !814, scopeLine: 450, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !817, retainedNodes: !818)
!814 = !DISubroutineType(types: !815)
!815 = !{!816, !636}
!816 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut i8", baseType: !258, size: 64, align: 64, dwarfAddressSpace: 0)
!817 = !DISubprogram(name: "into_raw", linkageName: "_ZN5alloc3ffi5c_str7CString8into_raw17h057da91845677656E", scope: !636, file: !802, line: 450, type: !814, scopeLine: 450, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!818 = !{!819}
!819 = !DILocalVariable(name: "self", arg: 1, scope: !813, file: !802, line: 450, type: !636)
!820 = !DILocalVariable(name: "alloc", scope: !821, file: !822, line: 1104, type: !66, align: 1)
!821 = distinct !DILexicalBlock(scope: !823, file: !822, line: 1104, column: 9)
!822 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/boxed.rs", directory: "", checksumkind: CSK_MD5, checksum: "220b829ed773aa995e7e1275cc5f1b0b")
!823 = distinct !DISubprogram(name: "into_raw_with_allocator<[u8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$23into_raw_with_allocator17hdd908a958bb8bb4bE", scope: !824, file: !822, line: 1103, type: !826, scopeLine: 1103, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, retainedNodes: !836)
!824 = !DINamespace(name: "{impl#7}", scope: !825)
!825 = !DINamespace(name: "boxed", scope: !35)
!826 = !DISubroutineType(types: !827)
!827 = !{!828, !639}
!828 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(*mut [u8], alloc::alloc::Global)", file: !2, size: 128, align: 64, elements: !829, templateParams: !23, identifier: "cc8ffaf098c71a7acbea01616406d416")
!829 = !{!830, !835}
!830 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !828, file: !2, baseType: !831, size: 128, align: 64)
!831 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*mut [u8]", file: !2, size: 128, align: 64, elements: !832, templateParams: !23, identifier: "bd558e033735f213c244d7572860f8f0")
!832 = !{!833, !834}
!833 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !831, file: !2, baseType: !299, size: 64, align: 64)
!834 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !831, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!835 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !828, file: !2, baseType: !66, align: 8, offset: 128)
!836 = !{!837, !838, !820}
!837 = !DILocalVariable(name: "b", arg: 1, scope: !823, file: !822, line: 1103, type: !639)
!838 = !DILocalVariable(name: "leaked", scope: !821, file: !822, line: 1104, type: !839, align: 8)
!839 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<[u8]>", scope: !48, file: !2, size: 128, align: 64, elements: !840, templateParams: !59, identifier: "988068c9b30508d1abe994f98ad2c9d2")
!840 = !{!841, !845}
!841 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !839, file: !2, baseType: !842, size: 128, align: 64)
!842 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<[u8]>", scope: !54, file: !2, size: 128, align: 64, elements: !843, templateParams: !59, identifier: "ea95251820f559e0bdd42ec243da4f79")
!843 = !{!844}
!844 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !842, file: !2, baseType: !310, size: 128, align: 64)
!845 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !839, file: !2, baseType: !846, align: 8)
!846 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<[u8]>", scope: !63, file: !2, align: 8, elements: !23, templateParams: !59, identifier: "15efd8fb975c51a9da858377d68720a6")
!847 = !DILocation(line: 1104, column: 22, scope: !821, inlinedAt: !848)
!848 = !DILocation(line: 1052, column: 9, scope: !849, inlinedAt: !854)
!849 = distinct !DISubprogram(name: "into_raw<[u8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17h8ea0c2bb0cec7b37E", scope: !824, file: !822, line: 1051, type: !850, scopeLine: 1051, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, retainedNodes: !852)
!850 = !DISubroutineType(types: !851)
!851 = !{!831, !639}
!852 = !{!853}
!853 = !DILocalVariable(name: "b", arg: 1, scope: !849, file: !822, line: 1051, type: !639)
!854 = !DILocation(line: 451, column: 9, scope: !813)
!855 = !DILocalVariable(name: "alloc", scope: !856, file: !822, line: 1121, type: !66, align: 1)
!856 = distinct !DILexicalBlock(scope: !857, file: !822, line: 1121, column: 9)
!857 = distinct !DISubprogram(name: "into_unique<[u8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$11into_unique17h011bd7222e0b3602E", scope: !824, file: !822, line: 1115, type: !858, scopeLine: 1115, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, retainedNodes: !864)
!858 = !DISubroutineType(types: !859)
!859 = !{!860, !639}
!860 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(core::ptr::unique::Unique<[u8]>, alloc::alloc::Global)", file: !2, size: 128, align: 64, elements: !861, templateParams: !23, identifier: "5c6a52449c877252da3b8bca76988aee")
!861 = !{!862, !863}
!862 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !860, file: !2, baseType: !839, size: 128, align: 64)
!863 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !860, file: !2, baseType: !66, align: 8, offset: 128)
!864 = !{!865, !855}
!865 = !DILocalVariable(name: "b", arg: 1, scope: !857, file: !822, line: 1115, type: !639)
!866 = !DILocation(line: 1121, column: 13, scope: !856, inlinedAt: !867)
!867 = !DILocation(line: 1104, column: 31, scope: !823, inlinedAt: !848)
!868 = !DILocalVariable(name: "src", scope: !869, file: !307, line: 1146, type: !876, align: 8)
!869 = distinct !DISubprogram(name: "read<alloc::alloc::Global>", linkageName: "_ZN4core3ptr4read17h38a3c7ec81c6d740E", scope: !49, file: !307, line: 1146, type: !870, scopeLine: 1146, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !874, retainedNodes: !873)
!870 = !DISubroutineType(types: !871)
!871 = !{null, !872}
!872 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const alloc::alloc::Global", baseType: !66, size: 64, align: 64, dwarfAddressSpace: 0)
!873 = !{!868}
!874 = !{!875}
!875 = !DITemplateTypeParameter(name: "T", type: !66)
!876 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::alloc::Global", baseType: !66, size: 64, align: 64, dwarfAddressSpace: 0)
!877 = !DILocation(line: 1146, column: 29, scope: !869, inlinedAt: !878)
!878 = !DILocation(line: 1121, column: 30, scope: !857, inlinedAt: !867)
!879 = !DILocation(line: 450, column: 21, scope: !813)
!880 = !DILocalVariable(name: "self", arg: 1, scope: !881, file: !802, line: 604, type: !636)
!881 = distinct !DISubprogram(name: "into_inner", linkageName: "_ZN5alloc3ffi5c_str7CString10into_inner17h89bc778442885099E", scope: !636, file: !802, line: 604, type: !882, scopeLine: 604, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !884, retainedNodes: !885)
!882 = !DISubroutineType(types: !883)
!883 = !{!639, !636}
!884 = !DISubprogram(name: "into_inner", linkageName: "_ZN5alloc3ffi5c_str7CString10into_inner17h89bc778442885099E", scope: !636, file: !802, line: 604, type: !882, scopeLine: 604, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!885 = !{!880, !886}
!886 = !DILocalVariable(name: "this", scope: !887, file: !802, line: 609, type: !888, align: 8)
!887 = distinct !DILexicalBlock(scope: !881, file: !802, line: 609, column: 9)
!888 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ManuallyDrop<alloc::ffi::c_str::CString>", scope: !889, file: !2, size: 128, align: 64, elements: !891, templateParams: !893, identifier: "3ede710c11c23e03d3d6bc37900ec2c5")
!889 = !DINamespace(name: "manually_drop", scope: !890)
!890 = !DINamespace(name: "mem", scope: !50)
!891 = !{!892}
!892 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !888, file: !2, baseType: !636, size: 128, align: 64)
!893 = !{!644}
!894 = !DILocation(line: 604, column: 19, scope: !881, inlinedAt: !895)
!895 = !DILocation(line: 451, column: 28, scope: !813)
!896 = !DILocalVariable(name: "value", arg: 1, scope: !897, file: !898, line: 70, type: !636)
!897 = distinct !DISubprogram(name: "new<alloc::ffi::c_str::CString>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17hb6e8e059b46b4ce6E", scope: !888, file: !898, line: 70, type: !899, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !893, declaration: !901, retainedNodes: !902)
!898 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/manually_drop.rs", directory: "", checksumkind: CSK_MD5, checksum: "757172e61d55c773a9468e6d26f74706")
!899 = !DISubroutineType(types: !900)
!900 = !{!888, !636}
!901 = !DISubprogram(name: "new<alloc::ffi::c_str::CString>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17hb6e8e059b46b4ce6E", scope: !888, file: !898, line: 70, type: !899, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !893)
!902 = !{!896}
!903 = !DILocation(line: 70, column: 22, scope: !897, inlinedAt: !904)
!904 = !DILocation(line: 609, column: 20, scope: !881, inlinedAt: !895)
!905 = !DILocation(line: 609, column: 13, scope: !887, inlinedAt: !895)
!906 = !DILocalVariable(name: "self", arg: 1, scope: !907, file: !898, line: 152, type: !914)
!907 = distinct !DISubprogram(name: "deref<alloc::ffi::c_str::CString>", linkageName: "_ZN91_$LT$core..mem..manually_drop..ManuallyDrop$LT$T$GT$$u20$as$u20$core..ops..deref..Deref$GT$5deref17he66d9bf5d8c24cb0E", scope: !908, file: !898, line: 152, type: !909, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !893, retainedNodes: !913)
!908 = !DINamespace(name: "{impl#2}", scope: !889)
!909 = !DISubroutineType(types: !910)
!910 = !{!911, !912}
!911 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::ffi::c_str::CString", baseType: !636, size: 64, align: 64, dwarfAddressSpace: 0)
!912 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::mem::manually_drop::ManuallyDrop<alloc::ffi::c_str::CString>", baseType: !888, size: 64, align: 64, dwarfAddressSpace: 0)
!913 = !{!906}
!914 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::mem::manually_drop::ManuallyDrop<alloc::ffi::c_str::CString>", baseType: !888, size: 64, align: 64, dwarfAddressSpace: 0)
!915 = !DILocation(line: 152, column: 14, scope: !907, inlinedAt: !916)
!916 = !DILocation(line: 610, column: 29, scope: !887, inlinedAt: !895)
!917 = !DILocalVariable(name: "src", scope: !918, file: !307, line: 1146, type: !925, align: 8)
!918 = distinct !DISubprogram(name: "read<alloc::boxed::Box<[u8], alloc::alloc::Global>>", linkageName: "_ZN4core3ptr4read17hd92385cd51df4bdeE", scope: !49, file: !307, line: 1146, type: !919, scopeLine: 1146, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !923, retainedNodes: !922)
!919 = !DISubroutineType(types: !920)
!920 = !{!639, !921}
!921 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const alloc::boxed::Box<[u8], alloc::alloc::Global>", baseType: !639, size: 64, align: 64, dwarfAddressSpace: 0)
!922 = !{!917}
!923 = !{!924}
!924 = !DITemplateTypeParameter(name: "T", type: !639)
!925 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::boxed::Box<[u8], alloc::alloc::Global>", baseType: !639, size: 64, align: 64, dwarfAddressSpace: 0)
!926 = !DILocation(line: 1146, column: 29, scope: !918, inlinedAt: !927)
!927 = !DILocation(line: 610, column: 18, scope: !887, inlinedAt: !895)
!928 = !DILocalVariable(name: "self", arg: 1, scope: !929, file: !898, line: 152, type: !938)
!929 = distinct !DISubprogram(name: "deref<alloc::boxed::Box<[u8], alloc::alloc::Global>>", linkageName: "_ZN91_$LT$core..mem..manually_drop..ManuallyDrop$LT$T$GT$$u20$as$u20$core..ops..deref..Deref$GT$5deref17hbfc25e6eae47f8f9E", scope: !908, file: !898, line: 152, type: !930, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !923, retainedNodes: !937)
!930 = !DISubroutineType(types: !931)
!931 = !{!932, !933}
!932 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::boxed::Box<[u8], alloc::alloc::Global>", baseType: !639, size: 64, align: 64, dwarfAddressSpace: 0)
!933 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<[u8], alloc::alloc::Global>>", baseType: !934, size: 64, align: 64, dwarfAddressSpace: 0)
!934 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ManuallyDrop<alloc::boxed::Box<[u8], alloc::alloc::Global>>", scope: !889, file: !2, size: 128, align: 64, elements: !935, templateParams: !923, identifier: "83d5423577e9bf6753c8ca84fb69a39")
!935 = !{!936}
!936 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !934, file: !2, baseType: !639, size: 128, align: 64)
!937 = !{!928}
!938 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<[u8], alloc::alloc::Global>>", baseType: !934, size: 64, align: 64, dwarfAddressSpace: 0)
!939 = !DILocation(line: 152, column: 14, scope: !929, inlinedAt: !940)
!940 = !DILocation(line: 1178, column: 24, scope: !941, inlinedAt: !950)
!941 = distinct !DISubprogram(name: "leak<[u8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$4leak17h3f44b5f590fded3aE", scope: !824, file: !822, line: 1174, type: !942, scopeLine: 1174, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, retainedNodes: !948)
!942 = !DISubroutineType(types: !943)
!943 = !{!944, !639}
!944 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&mut [u8]", file: !2, size: 128, align: 64, elements: !945, templateParams: !23, identifier: "5acbf15c847666982b641ea58cf98317")
!945 = !{!946, !947}
!946 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !944, file: !2, baseType: !299, size: 64, align: 64)
!947 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !944, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!948 = !{!949}
!949 = !DILocalVariable(name: "b", arg: 1, scope: !941, file: !822, line: 1174, type: !639)
!950 = !DILocation(line: 1122, column: 23, scope: !856, inlinedAt: !867)
!951 = !DILocalVariable(name: "self", scope: !952, file: !741, line: 106, type: !839, align: 8)
!952 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h6dbeba4c88a56a45E", scope: !839, file: !741, line: 106, type: !953, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !955, retainedNodes: !956)
!953 = !DISubroutineType(types: !954)
!954 = !{!831, !839}
!955 = !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h6dbeba4c88a56a45E", scope: !839, file: !741, line: 106, type: !953, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!956 = !{!951}
!957 = !DILocation(line: 106, column: 25, scope: !952, inlinedAt: !958)
!958 = !DILocation(line: 1178, column: 52, scope: !941, inlinedAt: !950)
!959 = !DILocation(line: 1104, column: 14, scope: !821, inlinedAt: !848)
!960 = !DILocalVariable(name: "pointer", arg: 1, scope: !961, file: !741, line: 194, type: !842)
!961 = distinct !DISubprogram(name: "from<[u8]>", linkageName: "_ZN119_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..non_null..NonNull$LT$T$GT$$GT$$GT$4from17h168ce4b6d88031bcE", scope: !962, file: !741, line: 194, type: !963, scopeLine: 194, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !965)
!962 = !DINamespace(name: "{impl#11}", scope: !48)
!963 = !DISubroutineType(types: !964)
!964 = !{!839, !842}
!965 = !{!960}
!966 = !DILocation(line: 194, column: 13, scope: !961, inlinedAt: !967)
!967 = !DILocation(line: 184, column: 9, scope: !968, inlinedAt: !974)
!968 = distinct !DISubprogram(name: "from<[u8]>", linkageName: "_ZN95_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17hd508fed38e4c820cE", scope: !969, file: !741, line: 183, type: !970, scopeLine: 183, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !972)
!969 = !DINamespace(name: "{impl#10}", scope: !48)
!970 = !DISubroutineType(types: !971)
!971 = !{!839, !944}
!972 = !{!973}
!973 = !DILocalVariable(name: "reference", arg: 1, scope: !968, file: !741, line: 183, type: !831)
!974 = !DILocation(line: 1122, column: 10, scope: !856, inlinedAt: !867)
!975 = !DILocalVariable(name: "self", scope: !976, file: !741, line: 106, type: !839, align: 8)
!976 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h6dbeba4c88a56a45E", scope: !839, file: !741, line: 106, type: !953, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !955, retainedNodes: !977)
!977 = !{!975}
!978 = !DILocation(line: 106, column: 25, scope: !976, inlinedAt: !979)
!979 = !DILocation(line: 1105, column: 17, scope: !821, inlinedAt: !848)
!980 = !DILocalVariable(name: "self", arg: 1, scope: !981, file: !751, line: 325, type: !842)
!981 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h7fad67ff33a73470E", scope: !842, file: !751, line: 325, type: !982, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !984, retainedNodes: !985)
!982 = !DISubroutineType(types: !983)
!983 = !{!831, !842}
!984 = !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h7fad67ff33a73470E", scope: !842, file: !751, line: 325, type: !982, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!985 = !{!980}
!986 = !DILocation(line: 325, column: 25, scope: !981, inlinedAt: !987)
!987 = !DILocation(line: 107, column: 22, scope: !976, inlinedAt: !979)
!988 = !DILocation(line: 71, column: 9, scope: !897, inlinedAt: !904)
!989 = !DILocation(line: 1179, column: 9, scope: !918, inlinedAt: !927)
!990 = !DILocation(line: 1051, column: 21, scope: !849, inlinedAt: !854)
!991 = !DILocation(line: 1103, column: 36, scope: !823, inlinedAt: !848)
!992 = !DILocation(line: 1115, column: 24, scope: !857, inlinedAt: !867)
!993 = !DILocation(line: 1174, column: 21, scope: !941, inlinedAt: !950)
!994 = !DILocalVariable(name: "value", arg: 1, scope: !995, file: !898, line: 70, type: !639)
!995 = distinct !DISubprogram(name: "new<alloc::boxed::Box<[u8], alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17h74f09a19760af575E", scope: !934, file: !898, line: 70, type: !996, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !923, declaration: !998, retainedNodes: !999)
!996 = !DISubroutineType(types: !997)
!997 = !{!934, !639}
!998 = !DISubprogram(name: "new<alloc::boxed::Box<[u8], alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17h74f09a19760af575E", scope: !934, file: !898, line: 70, type: !996, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !923)
!999 = !{!994}
!1000 = !DILocation(line: 70, column: 22, scope: !995, inlinedAt: !940)
!1001 = !DILocation(line: 71, column: 9, scope: !995, inlinedAt: !940)
!1002 = !DILocalVariable(name: "self", arg: 1, scope: !1003, file: !751, line: 325, type: !842)
!1003 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h7fad67ff33a73470E", scope: !842, file: !751, line: 325, type: !982, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !984, retainedNodes: !1004)
!1004 = !{!1002}
!1005 = !DILocation(line: 325, column: 25, scope: !1003, inlinedAt: !1006)
!1006 = !DILocation(line: 107, column: 22, scope: !952, inlinedAt: !958)
!1007 = !DILocation(line: 326, column: 9, scope: !1003, inlinedAt: !1006)
!1008 = !DILocation(line: 183, column: 13, scope: !968, inlinedAt: !974)
!1009 = !DILocalVariable(name: "reference", arg: 1, scope: !1010, file: !751, line: 809, type: !831)
!1010 = distinct !DISubprogram(name: "from<[u8]>", linkageName: "_ZN98_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17h6346c3a3afa532c3E", scope: !1011, file: !751, line: 809, type: !1012, scopeLine: 809, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1014)
!1011 = !DINamespace(name: "{impl#17}", scope: !54)
!1012 = !DISubroutineType(types: !1013)
!1013 = !{!842, !944}
!1014 = !{!1009}
!1015 = !DILocation(line: 809, column: 13, scope: !1010, inlinedAt: !1016)
!1016 = !DILocation(line: 184, column: 20, scope: !968, inlinedAt: !974)
!1017 = !DILocation(line: 811, column: 18, scope: !1010, inlinedAt: !1016)
!1018 = !DILocation(line: 326, column: 9, scope: !981, inlinedAt: !987)
!1019 = !DILocation(line: 452, column: 6, scope: !813)
!1020 = distinct !DISubprogram(name: "current_memory<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17h5f659868775e12b7E", scope: !43, file: !729, line: 239, type: !1021, scopeLine: 239, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, declaration: !1049, retainedNodes: !1050)
!1021 = !DISubroutineType(types: !1022)
!1022 = !{!1023, !733}
!1023 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", scope: !386, file: !2, size: 192, align: 64, elements: !1024, templateParams: !23, identifier: "bf4a5aa4536ac0a161271718af690679")
!1024 = !{!1025}
!1025 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !1023, file: !2, size: 192, align: 64, elements: !1026, templateParams: !23, identifier: "dbdf213819c4f5819a52e25bf2e09802", discriminator: !1048)
!1026 = !{!1027, !1044}
!1027 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !1025, file: !2, baseType: !1028, size: 192, align: 64, extraData: i128 0)
!1028 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !1023, file: !2, size: 192, align: 64, elements: !23, templateParams: !1029, identifier: "76aff1edd37a2e7399295db92cd86fc5")
!1029 = !{!1030}
!1030 = !DITemplateTypeParameter(name: "T", type: !1031)
!1031 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)", file: !2, size: 192, align: 64, elements: !1032, templateParams: !23, identifier: "d2ce24c413d4a9348ee350c8b9bcb678")
!1032 = !{!1033, !1034}
!1033 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !1031, file: !2, baseType: !53, size: 64, align: 64)
!1034 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !1031, file: !2, baseType: !1035, size: 128, align: 64, offset: 64)
!1035 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Layout", scope: !1036, file: !2, size: 128, align: 64, elements: !1038, templateParams: !23, identifier: "e572e2d8e4a66b3b4c62801a14a42022")
!1036 = !DINamespace(name: "layout", scope: !1037)
!1037 = !DINamespace(name: "alloc", scope: !50)
!1038 = !{!1039, !1040}
!1039 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !1035, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!1040 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !1035, file: !2, baseType: !1041, size: 64, align: 64)
!1041 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Alignment", scope: !89, file: !2, size: 64, align: 64, elements: !1042, templateParams: !23, identifier: "53e7465057f5059f4d4815ecaef0aed4")
!1042 = !{!1043}
!1043 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !1041, file: !2, baseType: !88, size: 64, align: 64)
!1044 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !1025, file: !2, baseType: !1045, size: 192, align: 64)
!1045 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !1023, file: !2, size: 192, align: 64, elements: !1046, templateParams: !1029, identifier: "f170977a7efbc917ea4f74f876590a03")
!1046 = !{!1047}
!1047 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !1045, file: !2, baseType: !1031, size: 192, align: 64)
!1048 = !DIDerivedType(tag: DW_TAG_member, scope: !1023, file: !2, baseType: !90, size: 64, align: 64, offset: 64, flags: DIFlagArtificial)
!1049 = !DISubprogram(name: "current_memory<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17h5f659868775e12b7E", scope: !43, file: !729, line: 239, type: !1021, scopeLine: 239, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !68)
!1050 = !{!1051, !1052, !1054, !1056}
!1051 = !DILocalVariable(name: "self", arg: 1, scope: !1020, file: !729, line: 239, type: !733)
!1052 = !DILocalVariable(name: "align", scope: !1053, file: !729, line: 249, type: !9, align: 8)
!1053 = distinct !DILexicalBlock(scope: !1020, file: !729, line: 249, column: 17)
!1054 = !DILocalVariable(name: "size", scope: !1055, file: !729, line: 250, type: !9, align: 8)
!1055 = distinct !DILexicalBlock(scope: !1053, file: !729, line: 250, column: 17)
!1056 = !DILocalVariable(name: "layout", scope: !1057, file: !729, line: 251, type: !1035, align: 8)
!1057 = distinct !DILexicalBlock(scope: !1055, file: !729, line: 251, column: 17)
!1058 = !DILocation(line: 239, column: 23, scope: !1020)
!1059 = !DILocation(line: 251, column: 21, scope: !1057)
!1060 = !DILocalVariable(name: "self", arg: 1, scope: !1061, file: !751, line: 325, type: !53)
!1061 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hdd87f3683fb4759bE", scope: !53, file: !751, line: 325, type: !752, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !754, retainedNodes: !1062)
!1062 = !{!1060}
!1063 = !DILocation(line: 325, column: 25, scope: !1061, inlinedAt: !1064)
!1064 = !DILocation(line: 142, column: 60, scope: !1065, inlinedAt: !1072)
!1065 = distinct !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17h41068880cdf51149E", scope: !47, file: !741, line: 139, type: !1066, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !1069, declaration: !1068, retainedNodes: !1070)
!1066 = !DISubroutineType(types: !1067)
!1067 = !{!47, !47}
!1068 = !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17h41068880cdf51149E", scope: !47, file: !741, line: 139, type: !1066, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1069)
!1069 = !{!60, !283}
!1070 = !{!1071}
!1071 = !DILocalVariable(name: "self", scope: !1065, file: !741, line: 139, type: !47, align: 8)
!1072 = !DILocation(line: 252, column: 32, scope: !1057)
!1073 = !DILocalVariable(name: "self", scope: !1074, file: !1075, line: 715, type: !47, align: 8)
!1074 = distinct !DISubprogram(name: "into<core::ptr::unique::Unique<u8>, core::ptr::non_null::NonNull<u8>>", linkageName: "_ZN50_$LT$T$u20$as$u20$core..convert..Into$LT$U$GT$$GT$4into17h70d0f53e7595c2e8E", scope: !1076, file: !1075, line: 715, type: !1078, scopeLine: 715, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !1081, retainedNodes: !1080)
!1075 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/convert/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "531608a51cd1b9b3916a83566b62987f")
!1076 = !DINamespace(name: "{impl#3}", scope: !1077)
!1077 = !DINamespace(name: "convert", scope: !50)
!1078 = !DISubroutineType(types: !1079)
!1079 = !{!53, !47}
!1080 = !{!1073}
!1081 = !{!1082, !1083}
!1082 = !DITemplateTypeParameter(name: "T", type: !47)
!1083 = !DITemplateTypeParameter(name: "U", type: !53)
!1084 = !DILocation(line: 715, column: 13, scope: !1074, inlinedAt: !1085)
!1085 = !DILocation(line: 252, column: 39, scope: !1057)
!1086 = !DILocalVariable(name: "unique", scope: !1087, file: !751, line: 796, type: !47, align: 8)
!1087 = distinct !DISubprogram(name: "from<u8>", linkageName: "_ZN119_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..unique..Unique$LT$T$GT$$GT$$GT$4from17h3dd8199ef1f5c025E", scope: !1088, file: !751, line: 796, type: !1078, scopeLine: 796, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1089)
!1088 = !DINamespace(name: "{impl#16}", scope: !54)
!1089 = !{!1086}
!1090 = !DILocation(line: 796, column: 13, scope: !1087, inlinedAt: !1091)
!1091 = !DILocation(line: 716, column: 9, scope: !1074, inlinedAt: !1085)
!1092 = !DILocalVariable(name: "self", scope: !1093, file: !741, line: 106, type: !47, align: 8)
!1093 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h2c89b526eb52c62aE", scope: !47, file: !741, line: 106, type: !742, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !744, retainedNodes: !1094)
!1094 = !{!1092}
!1095 = !DILocation(line: 106, column: 25, scope: !1093, inlinedAt: !1096)
!1096 = !DILocation(line: 799, column: 48, scope: !1087, inlinedAt: !1091)
!1097 = !DILocalVariable(name: "self", arg: 1, scope: !1098, file: !751, line: 325, type: !53)
!1098 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hdd87f3683fb4759bE", scope: !53, file: !751, line: 325, type: !752, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !754, retainedNodes: !1099)
!1099 = !{!1097}
!1100 = !DILocation(line: 325, column: 25, scope: !1098, inlinedAt: !1101)
!1101 = !DILocation(line: 107, column: 22, scope: !1093, inlinedAt: !1096)
!1102 = !DILocation(line: 139, column: 26, scope: !1065, inlinedAt: !1072)
!1103 = !DILocation(line: 240, column: 12, scope: !1020)
!1104 = !DILocation(line: 240, column: 25, scope: !1020)
!1105 = !DILocation(line: 466, column: 5, scope: !1106, inlinedAt: !1110)
!1106 = distinct !DISubprogram(name: "align_of<u8>", linkageName: "_ZN4core3mem8align_of17hf15aa9606b0823e5E", scope: !890, file: !1107, line: 465, type: !1108, scopeLine: 465, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !23)
!1107 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "649b5410b75659e664abe347c740dcc3")
!1108 = !DISubroutineType(types: !1109)
!1109 = !{!9}
!1110 = !DILocation(line: 249, column: 29, scope: !1020)
!1111 = !DILocation(line: 249, column: 21, scope: !1053)
!1112 = !DILocalVariable(name: "align", arg: 2, scope: !1113, file: !1114, line: 118, type: !9)
!1113 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h6d9706a96dda15a6E", scope: !1035, file: !1114, line: 118, type: !1115, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1117, retainedNodes: !1118)
!1114 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/alloc/layout.rs", directory: "", checksumkind: CSK_MD5, checksum: "d613bdab018a93b8c272cd9c9695c075")
!1115 = !DISubroutineType(types: !1116)
!1116 = !{!1035, !9, !9}
!1117 = !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h6d9706a96dda15a6E", scope: !1035, file: !1114, line: 118, type: !1115, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!1118 = !{!1119, !1112}
!1119 = !DILocalVariable(name: "size", arg: 1, scope: !1113, file: !1114, line: 118, type: !9)
!1120 = !DILocation(line: 118, column: 64, scope: !1113, inlinedAt: !1121)
!1121 = !DILocation(line: 251, column: 30, scope: !1055)
!1122 = !DILocalVariable(name: "align", arg: 1, scope: !1123, file: !1124, line: 77, type: !9)
!1123 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17hebcb952ac896c2d0E", scope: !1041, file: !1124, line: 77, type: !1125, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1127, retainedNodes: !1128)
!1124 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/alignment.rs", directory: "", checksumkind: CSK_MD5, checksum: "09998dabf99f2d06bc79b524351f25b6")
!1125 = !DISubroutineType(types: !1126)
!1126 = !{!1041, !9}
!1127 = !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17hebcb952ac896c2d0E", scope: !1041, file: !1124, line: 77, type: !1125, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!1128 = !{!1122}
!1129 = !DILocation(line: 77, column: 39, scope: !1123, inlinedAt: !1130)
!1130 = !DILocation(line: 120, column: 40, scope: !1113, inlinedAt: !1121)
!1131 = !DILocalVariable(name: "align", arg: 1, scope: !1132, file: !1124, line: 80, type: !9)
!1132 = !DILexicalBlockFile(scope: !1133, file: !1124, discriminator: 0)
!1133 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !1135, file: !1134, line: 2507, type: !1137, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1139)
!1134 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/intrinsics.rs", directory: "", checksumkind: CSK_MD5, checksum: "7539ce1ad5cc4da50c7ebea7f944cff0")
!1135 = !DINamespace(name: "new_unchecked", scope: !1136)
!1136 = !DINamespace(name: "{impl#0}", scope: !89)
!1137 = !DISubroutineType(types: !1138)
!1138 = !{null, !9}
!1139 = !{!1131}
!1140 = !DILocation(line: 80, column: 13, scope: !1132, inlinedAt: !1141)
!1141 = !DILocation(line: 2519, column: 13, scope: !1142, inlinedAt: !1130)
!1142 = !DILexicalBlockFile(scope: !1123, file: !1134, discriminator: 0)
!1143 = !DILocalVariable(name: "self", arg: 1, scope: !1144, file: !1145, line: 1267, type: !9)
!1144 = !DILexicalBlockFile(scope: !1146, file: !1145, discriminator: 0)
!1145 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "485b7f1260dde1d93a4b675baf0b06e5")
!1146 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !1148, file: !1147, line: 2169, type: !1150, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1152)
!1147 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/uint_macros.rs", directory: "", checksumkind: CSK_MD5, checksum: "9f9a8c2611080e433b531f707b01187e")
!1148 = !DINamespace(name: "{impl#11}", scope: !1149)
!1149 = !DINamespace(name: "num", scope: !50)
!1150 = !DISubroutineType(types: !1151)
!1151 = !{!365, !9}
!1152 = !{!1143}
!1153 = !DILocation(line: 1267, column: 5, scope: !1144, inlinedAt: !1154)
!1154 = !DILocation(line: 82, column: 41, scope: !1132, inlinedAt: !1141)
!1155 = !DILocalVariable(name: "self", arg: 1, scope: !1156, file: !1145, line: 1267, type: !9)
!1156 = !DILexicalBlockFile(scope: !1157, file: !1145, discriminator: 0)
!1157 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !1148, file: !1147, line: 106, type: !1158, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1160)
!1158 = !DISubroutineType(types: !1159)
!1159 = !{!405, !9}
!1160 = !{!1155}
!1161 = !DILocation(line: 1267, column: 5, scope: !1156, inlinedAt: !1162)
!1162 = !DILocation(line: 2170, column: 18, scope: !1146, inlinedAt: !1154)
!1163 = !DILocation(line: 313, column: 5, scope: !1164, inlinedAt: !1165)
!1164 = distinct !DISubprogram(name: "size_of<u8>", linkageName: "_ZN4core3mem7size_of17h8f1b8c073b82eec3E", scope: !890, file: !1107, line: 312, type: !1108, scopeLine: 312, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !23)
!1165 = !DILocation(line: 250, column: 28, scope: !1053)
!1166 = !DILocalVariable(name: "self", arg: 1, scope: !1167, file: !1145, line: 1267, type: !9)
!1167 = !DILexicalBlockFile(scope: !1168, file: !1145, discriminator: 0)
!1168 = distinct !DISubprogram(name: "unchecked_mul", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$13unchecked_mul17haf38dc3cfb20641aE", scope: !1148, file: !1147, line: 601, type: !1169, scopeLine: 601, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1171)
!1169 = !DISubroutineType(types: !1170)
!1170 = !{!9, !9, !9}
!1171 = !{!1166, !1172}
!1172 = !DILocalVariable(name: "rhs", arg: 2, scope: !1167, file: !1145, line: 1267, type: !9)
!1173 = !DILocation(line: 1267, column: 5, scope: !1167, inlinedAt: !1174)
!1174 = !DILocation(line: 250, column: 48, scope: !1053)
!1175 = !DILocation(line: 250, column: 62, scope: !1053)
!1176 = !DILocation(line: 250, column: 21, scope: !1055)
!1177 = !DILocation(line: 118, column: 51, scope: !1113, inlinedAt: !1121)
!1178 = !DILocation(line: 120, column: 18, scope: !1113, inlinedAt: !1121)
!1179 = !DILocation(line: 252, column: 23, scope: !1057)
!1180 = !DILocalVariable(name: "self", arg: 1, scope: !1181, file: !751, line: 448, type: !53)
!1181 = distinct !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h2c8db63c5577a0efE", scope: !53, file: !751, line: 448, type: !1182, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !1069, declaration: !1184, retainedNodes: !1185)
!1182 = !DISubroutineType(types: !1183)
!1183 = !{!53, !53}
!1184 = !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h2c8db63c5577a0efE", scope: !53, file: !751, line: 448, type: !1182, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1069)
!1185 = !{!1180}
!1186 = !DILocation(line: 448, column: 26, scope: !1181, inlinedAt: !1187)
!1187 = !DILocation(line: 142, column: 53, scope: !1065, inlinedAt: !1072)
!1188 = !DILocalVariable(name: "self", arg: 1, scope: !1189, file: !751, line: 325, type: !53)
!1189 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hdd87f3683fb4759bE", scope: !53, file: !751, line: 325, type: !752, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !754, retainedNodes: !1190)
!1190 = !{!1188}
!1191 = !DILocation(line: 325, column: 25, scope: !1189, inlinedAt: !1192)
!1192 = !DILocation(line: 450, column: 46, scope: !1181, inlinedAt: !1187)
!1193 = !DILocation(line: 450, column: 41, scope: !1181, inlinedAt: !1187)
!1194 = !DILocalVariable(name: "ptr", arg: 1, scope: !1195, file: !751, line: 197, type: !732)
!1195 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h3958cda2b49e946eE", scope: !53, file: !751, line: 197, type: !1196, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !1198, retainedNodes: !1199)
!1196 = !DISubroutineType(types: !1197)
!1197 = !{!53, !732}
!1198 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h3958cda2b49e946eE", scope: !53, file: !751, line: 197, type: !1196, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!1199 = !{!1194}
!1200 = !DILocation(line: 197, column: 39, scope: !1195, inlinedAt: !1201)
!1201 = !DILocation(line: 450, column: 18, scope: !1181, inlinedAt: !1187)
!1202 = !DILocalVariable(name: "ptr", arg: 1, scope: !1203, file: !751, line: 200, type: !732)
!1203 = !DILexicalBlockFile(scope: !1204, file: !751, discriminator: 0)
!1204 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h095ffb00448d7129E", scope: !1205, file: !1134, line: 2507, type: !1207, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1209)
!1205 = !DINamespace(name: "new_unchecked", scope: !1206)
!1206 = !DINamespace(name: "{impl#3}", scope: !54)
!1207 = !DISubroutineType(types: !1208)
!1208 = !{null, !732}
!1209 = !{!1202}
!1210 = !DILocation(line: 200, column: 13, scope: !1203, inlinedAt: !1211)
!1211 = !DILocation(line: 2519, column: 13, scope: !1212, inlinedAt: !1201)
!1212 = !DILexicalBlockFile(scope: !1195, file: !1134, discriminator: 0)
!1213 = !DILocalVariable(name: "self", arg: 1, scope: !1214, file: !1215, line: 34, type: !732)
!1214 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h5c3e5239a404d0d1E", scope: !1216, file: !1215, line: 34, type: !1218, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1220)
!1215 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mut_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "eda7c59918c57fd8d0dc6c8dafe7fdbe")
!1216 = !DINamespace(name: "{impl#0}", scope: !1217)
!1217 = !DINamespace(name: "mut_ptr", scope: !49)
!1218 = !DISubroutineType(types: !1219)
!1219 = !{!365, !732}
!1220 = !{!1213}
!1221 = !DILocation(line: 34, column: 26, scope: !1214, inlinedAt: !1222)
!1222 = !DILocation(line: 200, column: 138, scope: !1203, inlinedAt: !1211)
!1223 = !DILocation(line: 201, column: 13, scope: !1195, inlinedAt: !1201)
!1224 = !DILocation(line: 326, column: 9, scope: !1061, inlinedAt: !1064)
!1225 = !DILocalVariable(name: "ptr", arg: 1, scope: !1226, file: !741, line: 88, type: !732)
!1226 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17hc9d288229c35405aE", scope: !47, file: !741, line: 88, type: !1227, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !1229, retainedNodes: !1230)
!1227 = !DISubroutineType(types: !1228)
!1228 = !{!47, !732}
!1229 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17hc9d288229c35405aE", scope: !47, file: !741, line: 88, type: !1227, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!1230 = !{!1225}
!1231 = !DILocation(line: 88, column: 39, scope: !1226, inlinedAt: !1232)
!1232 = !DILocation(line: 142, column: 18, scope: !1065, inlinedAt: !1072)
!1233 = !DILocalVariable(name: "ptr", arg: 1, scope: !1234, file: !751, line: 197, type: !732)
!1234 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h3958cda2b49e946eE", scope: !53, file: !751, line: 197, type: !1196, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !1198, retainedNodes: !1235)
!1235 = !{!1233}
!1236 = !DILocation(line: 197, column: 39, scope: !1234, inlinedAt: !1237)
!1237 = !DILocation(line: 90, column: 36, scope: !1226, inlinedAt: !1232)
!1238 = !DILocalVariable(name: "ptr", arg: 1, scope: !1239, file: !751, line: 200, type: !732)
!1239 = !DILexicalBlockFile(scope: !1240, file: !751, discriminator: 0)
!1240 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h095ffb00448d7129E", scope: !1205, file: !1134, line: 2507, type: !1207, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1241)
!1241 = !{!1238}
!1242 = !DILocation(line: 200, column: 13, scope: !1239, inlinedAt: !1243)
!1243 = !DILocation(line: 2519, column: 13, scope: !1244, inlinedAt: !1237)
!1244 = !DILexicalBlockFile(scope: !1234, file: !1134, discriminator: 0)
!1245 = !DILocalVariable(name: "self", arg: 1, scope: !1246, file: !1215, line: 34, type: !732)
!1246 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h5c3e5239a404d0d1E", scope: !1216, file: !1215, line: 34, type: !1218, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1247)
!1247 = !{!1245}
!1248 = !DILocation(line: 34, column: 26, scope: !1246, inlinedAt: !1249)
!1249 = !DILocation(line: 200, column: 138, scope: !1239, inlinedAt: !1243)
!1250 = !DILocation(line: 201, column: 13, scope: !1234, inlinedAt: !1237)
!1251 = !DILocation(line: 326, column: 9, scope: !1098, inlinedAt: !1101)
!1252 = !DILocalVariable(name: "ptr", arg: 1, scope: !1253, file: !751, line: 197, type: !732)
!1253 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h3958cda2b49e946eE", scope: !53, file: !751, line: 197, type: !1196, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !1198, retainedNodes: !1254)
!1254 = !{!1252}
!1255 = !DILocation(line: 197, column: 39, scope: !1253, inlinedAt: !1256)
!1256 = !DILocation(line: 799, column: 18, scope: !1087, inlinedAt: !1091)
!1257 = !DILocalVariable(name: "ptr", arg: 1, scope: !1258, file: !751, line: 200, type: !732)
!1258 = !DILexicalBlockFile(scope: !1259, file: !751, discriminator: 0)
!1259 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h095ffb00448d7129E", scope: !1205, file: !1134, line: 2507, type: !1207, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1260)
!1260 = !{!1257}
!1261 = !DILocation(line: 200, column: 13, scope: !1258, inlinedAt: !1262)
!1262 = !DILocation(line: 2519, column: 13, scope: !1263, inlinedAt: !1256)
!1263 = !DILexicalBlockFile(scope: !1253, file: !1134, discriminator: 0)
!1264 = !DILocalVariable(name: "self", arg: 1, scope: !1265, file: !1215, line: 34, type: !732)
!1265 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h5c3e5239a404d0d1E", scope: !1216, file: !1215, line: 34, type: !1218, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1266)
!1266 = !{!1264}
!1267 = !DILocation(line: 34, column: 26, scope: !1265, inlinedAt: !1268)
!1268 = !DILocation(line: 200, column: 138, scope: !1258, inlinedAt: !1262)
!1269 = !DILocation(line: 201, column: 13, scope: !1253, inlinedAt: !1256)
!1270 = !DILocation(line: 252, column: 22, scope: !1057)
!1271 = !{i64 1, i64 -9223372036854775807}
!1272 = !DILocation(line: 252, column: 17, scope: !1057)
!1273 = !DILocation(line: 240, column: 9, scope: !1020)
!1274 = !DILocation(line: 241, column: 13, scope: !1020)
!1275 = !DILocation(line: 255, column: 6, scope: !1020)
!1276 = distinct !DISubprogram(name: "deallocate", linkageName: "_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17he9ab2dba697873f4E", scope: !1278, file: !1277, line: 250, type: !1279, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1282)
!1277 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/alloc.rs", directory: "", checksumkind: CSK_MD5, checksum: "32e6a138584dd961a3642ece9b031484")
!1278 = !DINamespace(name: "{impl#1}", scope: !67)
!1279 = !DISubroutineType(types: !1280)
!1280 = !{null, !1281, !53, !1035}
!1281 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::alloc::Global", baseType: !66, size: 64, align: 64, dwarfAddressSpace: 0)
!1282 = !{!1283, !1284, !1285}
!1283 = !DILocalVariable(name: "self", arg: 1, scope: !1276, file: !1277, line: 250, type: !1281)
!1284 = !DILocalVariable(name: "ptr", arg: 2, scope: !1276, file: !1277, line: 250, type: !53)
!1285 = !DILocalVariable(name: "layout", arg: 3, scope: !1276, file: !1277, line: 250, type: !1035)
!1286 = !DILocation(line: 250, column: 26, scope: !1276)
!1287 = !DILocation(line: 250, column: 33, scope: !1276)
!1288 = !DILocalVariable(name: "self", arg: 1, scope: !1289, file: !751, line: 325, type: !53)
!1289 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hdd87f3683fb4759bE", scope: !53, file: !751, line: 325, type: !752, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !754, retainedNodes: !1290)
!1290 = !{!1288}
!1291 = !DILocation(line: 325, column: 25, scope: !1289, inlinedAt: !1292)
!1292 = !DILocation(line: 254, column: 34, scope: !1276)
!1293 = !DILocation(line: 250, column: 51, scope: !1276)
!1294 = !DILocalVariable(name: "self", arg: 1, scope: !1295, file: !1114, line: 128, type: !1301)
!1295 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h793ee691df56ddadE", scope: !1035, file: !1114, line: 128, type: !1296, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1299, retainedNodes: !1300)
!1296 = !DISubroutineType(types: !1297)
!1297 = !{!9, !1298}
!1298 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::alloc::layout::Layout", baseType: !1035, size: 64, align: 64, dwarfAddressSpace: 0)
!1299 = !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h793ee691df56ddadE", scope: !1035, file: !1114, line: 128, type: !1296, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!1300 = !{!1294}
!1301 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::alloc::layout::Layout", baseType: !1035, size: 64, align: 64, dwarfAddressSpace: 0)
!1302 = !DILocation(line: 128, column: 23, scope: !1295, inlinedAt: !1303)
!1303 = !DILocation(line: 251, column: 19, scope: !1276)
!1304 = !DILocation(line: 251, column: 12, scope: !1276)
!1305 = !DILocation(line: 251, column: 9, scope: !1276)
!1306 = !DILocation(line: 326, column: 9, scope: !1289, inlinedAt: !1292)
!1307 = !DILocalVariable(name: "ptr", arg: 1, scope: !1308, file: !1277, line: 116, type: !732)
!1308 = distinct !DISubprogram(name: "dealloc", linkageName: "_ZN5alloc5alloc7dealloc17he02b59cd81e8cc84E", scope: !67, file: !1277, line: 116, type: !1309, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1311)
!1309 = !DISubroutineType(types: !1310)
!1310 = !{null, !732, !1035}
!1311 = !{!1307, !1312}
!1312 = !DILocalVariable(name: "layout", scope: !1308, file: !1277, line: 116, type: !1035, align: 8)
!1313 = !DILocation(line: 116, column: 23, scope: !1308, inlinedAt: !1314)
!1314 = !DILocation(line: 254, column: 22, scope: !1276)
!1315 = !DILocation(line: 254, column: 44, scope: !1276)
!1316 = !DILocation(line: 116, column: 37, scope: !1308, inlinedAt: !1314)
!1317 = !DILocalVariable(name: "self", scope: !1318, file: !1114, line: 128, type: !1301, align: 8)
!1318 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h793ee691df56ddadE", scope: !1035, file: !1114, line: 128, type: !1296, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1299, retainedNodes: !1319)
!1319 = !{!1317}
!1320 = !DILocation(line: 128, column: 23, scope: !1318, inlinedAt: !1321)
!1321 = !DILocation(line: 117, column: 41, scope: !1308, inlinedAt: !1314)
!1322 = !DILocalVariable(name: "self", scope: !1323, file: !1114, line: 139, type: !1301, align: 8)
!1323 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h7059263f260fa4c0E", scope: !1035, file: !1114, line: 139, type: !1296, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1324, retainedNodes: !1325)
!1324 = !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h7059263f260fa4c0E", scope: !1035, file: !1114, line: 139, type: !1296, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!1325 = !{!1322}
!1326 = !DILocation(line: 139, column: 24, scope: !1323, inlinedAt: !1327)
!1327 = !DILocation(line: 117, column: 56, scope: !1308, inlinedAt: !1314)
!1328 = !DILocalVariable(name: "self", arg: 1, scope: !1329, file: !1124, line: 95, type: !1041)
!1329 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17he82c22a5c51ee2adE", scope: !1041, file: !1124, line: 95, type: !1330, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1332, retainedNodes: !1333)
!1330 = !DISubroutineType(types: !1331)
!1331 = !{!9, !1041}
!1332 = !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17he82c22a5c51ee2adE", scope: !1041, file: !1124, line: 95, type: !1330, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!1333 = !{!1328}
!1334 = !DILocation(line: 95, column: 27, scope: !1329, inlinedAt: !1335)
!1335 = !DILocation(line: 140, column: 20, scope: !1323, inlinedAt: !1327)
!1336 = !DILocation(line: 96, column: 9, scope: !1329, inlinedAt: !1335)
!1337 = !DILocation(line: 117, column: 14, scope: !1308, inlinedAt: !1314)
!1338 = !DILocation(line: 256, column: 6, scope: !1276)
!1339 = distinct !DISubprogram(name: "fmt<str>", linkageName: "_ZN64_$LT$alloc..borrow..Cow$LT$B$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17h2c04623c428c369aE", scope: !1341, file: !1340, line: 387, type: !1342, scopeLine: 387, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !597, retainedNodes: !1345)
!1340 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/borrow.rs", directory: "", checksumkind: CSK_MD5, checksum: "a232766830a9295f6f51490c129f729a")
!1341 = !DINamespace(name: "{impl#9}", scope: !589)
!1342 = !DISubroutineType(types: !1343)
!1343 = !{!444, !1344, !461}
!1344 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::borrow::Cow<str>", baseType: !588, size: 64, align: 64, dwarfAddressSpace: 0)
!1345 = !{!1346, !1347, !1348, !1351}
!1346 = !DILocalVariable(name: "self", arg: 1, scope: !1339, file: !1340, line: 387, type: !1344)
!1347 = !DILocalVariable(name: "f", arg: 2, scope: !1339, file: !1340, line: 387, type: !461)
!1348 = !DILocalVariable(name: "b", scope: !1349, file: !1340, line: 389, type: !1350, align: 8)
!1349 = distinct !DILexicalBlock(scope: !1339, file: !1340, line: 389, column: 13)
!1350 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut &str", baseType: !379, size: 64, align: 64, dwarfAddressSpace: 0)
!1351 = !DILocalVariable(name: "o", scope: !1352, file: !1340, line: 390, type: !556, align: 8)
!1352 = distinct !DILexicalBlock(scope: !1339, file: !1340, line: 390, column: 13)
!1353 = !DILocation(line: 387, column: 12, scope: !1339)
!1354 = !DILocation(line: 389, column: 22, scope: !1349)
!1355 = !DILocation(line: 390, column: 19, scope: !1352)
!1356 = !DILocalVariable(name: "self", scope: !1357, file: !371, line: 2278, type: !1350, align: 8)
!1357 = distinct !DISubprogram(name: "fmt<str>", linkageName: "_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17h7b604f944ebb3deaE", scope: !1358, file: !371, line: 2268, type: !1359, scopeLine: 2268, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1362)
!1358 = !DINamespace(name: "{impl#53}", scope: !82)
!1359 = !DISubroutineType(types: !1360)
!1360 = !{!444, !1361, !461}
!1361 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&&str", baseType: !379, size: 64, align: 64, dwarfAddressSpace: 0)
!1362 = !{!1356, !1363}
!1363 = !DILocalVariable(name: "f", arg: 2, scope: !1357, file: !371, line: 2278, type: !461)
!1364 = !DILocation(line: 2278, column: 1, scope: !1357, inlinedAt: !1365)
!1365 = !DILocation(line: 389, column: 32, scope: !1349)
!1366 = !DILocation(line: 387, column: 19, scope: !1339)
!1367 = !DILocation(line: 388, column: 15, scope: !1339)
!1368 = !DILocation(line: 388, column: 9, scope: !1339)
!1369 = !DILocation(line: 390, column: 29, scope: !1352)
!1370 = !DILocation(line: 390, column: 49, scope: !1339)
!1371 = !DILocation(line: 392, column: 6, scope: !1339)
!1372 = distinct !DISubprogram(name: "drop<u8, alloc::alloc::Global>", linkageName: "_ZN70_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h44514aca75d5881aE", scope: !1373, file: !711, line: 3008, type: !1374, scopeLine: 3008, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, retainedNodes: !1377)
!1373 = !DINamespace(name: "{impl#24}", scope: !40)
!1374 = !DISubroutineType(types: !1375)
!1375 = !{null, !1376}
!1376 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::vec::Vec<u8, alloc::alloc::Global>", baseType: !39, size: 64, align: 64, dwarfAddressSpace: 0)
!1377 = !{!1378}
!1378 = !DILocalVariable(name: "self", arg: 1, scope: !1372, file: !711, line: 3008, type: !1376)
!1379 = !DILocation(line: 3008, column: 13, scope: !1372)
!1380 = !DILocalVariable(name: "self", arg: 1, scope: !1381, file: !711, line: 1270, type: !1376)
!1381 = distinct !DISubprogram(name: "as_mut_ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$10as_mut_ptr17hcc6a28c5024be876E", scope: !39, file: !711, line: 1270, type: !1382, scopeLine: 1270, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, declaration: !1384, retainedNodes: !1385)
!1382 = !DISubroutineType(types: !1383)
!1383 = !{!732, !1376}
!1384 = !DISubprogram(name: "as_mut_ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$10as_mut_ptr17hcc6a28c5024be876E", scope: !39, file: !711, line: 1270, type: !1382, scopeLine: 1270, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !68)
!1385 = !{!1380}
!1386 = !DILocation(line: 1270, column: 23, scope: !1381, inlinedAt: !1387)
!1387 = !DILocation(line: 3013, column: 67, scope: !1372)
!1388 = !DILocalVariable(name: "self", scope: !1389, file: !729, line: 222, type: !612, align: 8)
!1389 = distinct !DISubprogram(name: "ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$3ptr17he1c1f8a7a597d63aE", scope: !43, file: !729, line: 222, type: !730, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, declaration: !734, retainedNodes: !1390)
!1390 = !{!1388}
!1391 = !DILocation(line: 222, column: 16, scope: !1389, inlinedAt: !1392)
!1392 = !DILocation(line: 1273, column: 18, scope: !1381, inlinedAt: !1387)
!1393 = !DILocalVariable(name: "self", scope: !1394, file: !741, line: 106, type: !47, align: 8)
!1394 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h2c89b526eb52c62aE", scope: !47, file: !741, line: 106, type: !742, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !744, retainedNodes: !1395)
!1395 = !{!1393}
!1396 = !DILocation(line: 106, column: 25, scope: !1394, inlinedAt: !1397)
!1397 = !DILocation(line: 223, column: 18, scope: !1389, inlinedAt: !1392)
!1398 = !DILocation(line: 223, column: 9, scope: !1389, inlinedAt: !1392)
!1399 = !DILocalVariable(name: "self", arg: 1, scope: !1400, file: !751, line: 325, type: !53)
!1400 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hdd87f3683fb4759bE", scope: !53, file: !751, line: 325, type: !752, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !754, retainedNodes: !1401)
!1401 = !{!1399}
!1402 = !DILocation(line: 325, column: 25, scope: !1400, inlinedAt: !1403)
!1403 = !DILocation(line: 107, column: 22, scope: !1394, inlinedAt: !1397)
!1404 = !DILocation(line: 326, column: 9, scope: !1400, inlinedAt: !1403)
!1405 = !DILocalVariable(name: "data", arg: 1, scope: !1406, file: !307, line: 773, type: !732)
!1406 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17h5fe2ae17ac5dbfd8E", scope: !49, file: !307, line: 773, type: !1407, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1409)
!1407 = !DISubroutineType(types: !1408)
!1408 = !{!831, !732, !9}
!1409 = !{!1405, !1410}
!1410 = !DILocalVariable(name: "len", arg: 2, scope: !1406, file: !307, line: 773, type: !9)
!1411 = !DILocation(line: 773, column: 42, scope: !1406, inlinedAt: !1412)
!1412 = !DILocation(line: 3013, column: 32, scope: !1372)
!1413 = !DILocalVariable(name: "self", arg: 1, scope: !1414, file: !1215, line: 58, type: !732)
!1414 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h27220c455e27265fE", scope: !1216, file: !1215, line: 58, type: !1415, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !323, retainedNodes: !1418)
!1415 = !DISubroutineType(types: !1416)
!1416 = !{!1417, !732}
!1417 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut ()", baseType: !7, size: 64, align: 64, dwarfAddressSpace: 0)
!1418 = !{!1413}
!1419 = !DILocation(line: 58, column: 26, scope: !1414, inlinedAt: !1420)
!1420 = !DILocation(line: 774, column: 29, scope: !1406, inlinedAt: !1412)
!1421 = !DILocation(line: 3013, column: 81, scope: !1372)
!1422 = !DILocation(line: 773, column: 56, scope: !1406, inlinedAt: !1412)
!1423 = !DILocalVariable(name: "metadata", arg: 2, scope: !1424, file: !332, line: 130, type: !9)
!1424 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17hcf0008db4a06856fE", scope: !333, file: !332, line: 128, type: !1425, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1427)
!1425 = !DISubroutineType(types: !1426)
!1426 = !{!831, !1417, !9}
!1427 = !{!1428, !1423}
!1428 = !DILocalVariable(name: "data_address", arg: 1, scope: !1424, file: !332, line: 129, type: !1417)
!1429 = !DILocation(line: 130, column: 5, scope: !1424, inlinedAt: !1430)
!1430 = !DILocation(line: 774, column: 5, scope: !1406, inlinedAt: !1412)
!1431 = !DILocation(line: 59, column: 9, scope: !1414, inlinedAt: !1420)
!1432 = !DILocation(line: 129, column: 5, scope: !1424, inlinedAt: !1430)
!1433 = !DILocation(line: 135, column: 36, scope: !1424, inlinedAt: !1430)
!1434 = !DILocation(line: 135, column: 14, scope: !1424, inlinedAt: !1430)
!1435 = !DILocation(line: 3016, column: 6, scope: !1372)
!1436 = distinct !DISubprogram(name: "drop<u8, alloc::alloc::Global>", linkageName: "_ZN77_$LT$alloc..raw_vec..RawVec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h59b29fe10420b00fE", scope: !1437, file: !729, line: 493, type: !1438, scopeLine: 493, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, retainedNodes: !1441)
!1437 = !DINamespace(name: "{impl#3}", scope: !44)
!1438 = !DISubroutineType(types: !1439)
!1439 = !{null, !1440}
!1440 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::raw_vec::RawVec<u8, alloc::alloc::Global>", baseType: !43, size: 64, align: 64, dwarfAddressSpace: 0)
!1441 = !{!1442, !1443, !1445}
!1442 = !DILocalVariable(name: "self", arg: 1, scope: !1436, file: !729, line: 493, type: !1440)
!1443 = !DILocalVariable(name: "ptr", scope: !1444, file: !729, line: 494, type: !53, align: 8)
!1444 = distinct !DILexicalBlock(scope: !1436, file: !729, line: 494, column: 60)
!1445 = !DILocalVariable(name: "layout", scope: !1444, file: !729, line: 494, type: !1035, align: 8)
!1446 = !DILocation(line: 493, column: 13, scope: !1436)
!1447 = !DILocation(line: 494, column: 38, scope: !1444)
!1448 = !DILocation(line: 494, column: 16, scope: !1444)
!1449 = !{i64 0, i64 -9223372036854775807}
!1450 = !DILocation(line: 494, column: 22, scope: !1444)
!1451 = !DILocation(line: 494, column: 27, scope: !1444)
!1452 = !DILocation(line: 495, column: 22, scope: !1444)
!1453 = !DILocation(line: 494, column: 9, scope: !1436)
!1454 = !DILocation(line: 497, column: 6, scope: !1436)
!1455 = distinct !DISubprogram(name: "main", linkageName: "_ZN10cstr_cargo4main17hef59152ad8270c22E", scope: !1457, file: !1456, line: 12, type: !21, scopeLine: 12, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !77, templateParams: !23, retainedNodes: !1458)
!1456 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "487a365ffd740219e2fc951512baca01")
!1457 = !DINamespace(name: "cstr_cargo", scope: null)
!1458 = !{!1459, !1461, !1463}
!1459 = !DILocalVariable(name: "original", scope: !1460, file: !1456, line: 14, type: !636, align: 8)
!1460 = distinct !DILexicalBlock(scope: !1455, file: !1456, line: 14, column: 5)
!1461 = !DILocalVariable(name: "ptr", scope: !1462, file: !1456, line: 15, type: !816, align: 8)
!1462 = distinct !DILexicalBlock(scope: !1460, file: !1456, line: 15, column: 5)
!1463 = !DILocalVariable(name: "rust_str", scope: !1464, file: !1456, line: 19, type: !588, align: 8)
!1464 = distinct !DILexicalBlock(scope: !1462, file: !1456, line: 19, column: 5)
!1465 = !DILocation(line: 19, column: 9, scope: !1464)
!1466 = !DILocation(line: 14, column: 20, scope: !1455)
!1467 = !DILocation(line: 14, column: 9, scope: !1460)
!1468 = !DILocation(line: 15, column: 28, scope: !1460)
!1469 = !DILocation(line: 15, column: 9, scope: !1462)
!1470 = !DILocation(line: 19, column: 20, scope: !1462)
!1471 = !DILocalVariable(name: "x", arg: 1, scope: !1472, file: !1473, line: 100, type: !1344)
!1472 = distinct !DISubprogram(name: "new_debug<alloc::borrow::Cow<str>>", linkageName: "_ZN4core3fmt2rt8Argument9new_debug17h8e736150ea4c38ecE", scope: !434, file: !1473, line: 100, type: !1474, scopeLine: 100, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !606, declaration: !1476, retainedNodes: !1477)
!1473 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/fmt/rt.rs", directory: "", checksumkind: CSK_MD5, checksum: "31eddffc1303c18bd294e608e49a0de2")
!1474 = !DISubroutineType(types: !1475)
!1475 = !{!434, !1344}
!1476 = !DISubprogram(name: "new_debug<alloc::borrow::Cow<str>>", linkageName: "_ZN4core3fmt2rt8Argument9new_debug17h8e736150ea4c38ecE", scope: !434, file: !1473, line: 100, type: !1474, scopeLine: 100, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !606)
!1477 = !{!1471}
!1478 = !DILocation(line: 100, column: 36, scope: !1472, inlinedAt: !1479)
!1479 = distinct !DILocation(line: 21, column: 5, scope: !1464)
!1480 = !DILocalVariable(name: "x", arg: 1, scope: !1481, file: !1473, line: 83, type: !1344)
!1481 = distinct !DISubprogram(name: "new<alloc::borrow::Cow<str>>", linkageName: "_ZN4core3fmt2rt8Argument3new17hc4d9b6a52245721fE", scope: !434, file: !1473, line: 83, type: !1482, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !606, declaration: !1485, retainedNodes: !1486)
!1482 = !DISubroutineType(types: !1483)
!1483 = !{!434, !1344, !1484}
!1484 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "fn(&alloc::borrow::Cow<str>, &mut core::fmt::Formatter) -> core::result::Result<(), core::fmt::Error>", baseType: !1342, size: 64, align: 64, dwarfAddressSpace: 0)
!1485 = !DISubprogram(name: "new<alloc::borrow::Cow<str>>", linkageName: "_ZN4core3fmt2rt8Argument3new17hc4d9b6a52245721fE", scope: !434, file: !1473, line: 83, type: !1482, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !606)
!1486 = !{!1480, !1487}
!1487 = !DILocalVariable(name: "f", arg: 2, scope: !1481, file: !1473, line: 83, type: !1484)
!1488 = !DILocation(line: 83, column: 19, scope: !1481, inlinedAt: !1489)
!1489 = distinct !DILocation(line: 101, column: 9, scope: !1472, inlinedAt: !1479)
!1490 = !DILocation(line: 101, column: 22, scope: !1472, inlinedAt: !1479)
!1491 = !DILocation(line: 83, column: 29, scope: !1481, inlinedAt: !1489)
!1492 = !DILocation(line: 92, column: 18, scope: !1481, inlinedAt: !1489)
!1493 = !DILocation(line: 102, column: 6, scope: !1472, inlinedAt: !1479)
!1494 = !DILocation(line: 22, column: 3, scope: !1462)
!1495 = !DILocation(line: 21, column: 5, scope: !1464)
!1496 = !DILocation(line: 24, column: 5, scope: !1462)
!1497 = !DILocalVariable(name: "x", arg: 1, scope: !1498, file: !1473, line: 96, type: !1501)
!1498 = distinct !DISubprogram(name: "new_display<i8>", linkageName: "_ZN4core3fmt2rt8Argument11new_display17h15ab07eae5a5e8b1E", scope: !434, file: !1473, line: 96, type: !1499, scopeLine: 96, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !1503, declaration: !1502, retainedNodes: !1504)
!1499 = !DISubroutineType(types: !1500)
!1500 = !{!434, !1501}
!1501 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&i8", baseType: !258, size: 64, align: 64, dwarfAddressSpace: 0)
!1502 = !DISubprogram(name: "new_display<i8>", linkageName: "_ZN4core3fmt2rt8Argument11new_display17h15ab07eae5a5e8b1E", scope: !434, file: !1473, line: 96, type: !1499, scopeLine: 96, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1503)
!1503 = !{!282}
!1504 = !{!1497}
!1505 = !DILocation(line: 96, column: 40, scope: !1498, inlinedAt: !1506)
!1506 = distinct !DILocation(line: 25, column: 5, scope: !1462)
!1507 = !DILocalVariable(name: "x", arg: 1, scope: !1508, file: !1473, line: 83, type: !1501)
!1508 = distinct !DISubprogram(name: "new<i8>", linkageName: "_ZN4core3fmt2rt8Argument3new17heacc04dec215ac2cE", scope: !434, file: !1473, line: 83, type: !1509, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !1503, declaration: !1514, retainedNodes: !1515)
!1509 = !DISubroutineType(types: !1510)
!1510 = !{!434, !1501, !1511}
!1511 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "fn(&i8, &mut core::fmt::Formatter) -> core::result::Result<(), core::fmt::Error>", baseType: !1512, size: 64, align: 64, dwarfAddressSpace: 0)
!1512 = !DISubroutineType(types: !1513)
!1513 = !{!444, !1501, !461}
!1514 = !DISubprogram(name: "new<i8>", linkageName: "_ZN4core3fmt2rt8Argument3new17heacc04dec215ac2cE", scope: !434, file: !1473, line: 83, type: !1509, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1503)
!1515 = !{!1507, !1516}
!1516 = !DILocalVariable(name: "f", arg: 2, scope: !1508, file: !1473, line: 83, type: !1511)
!1517 = !DILocation(line: 83, column: 19, scope: !1508, inlinedAt: !1518)
!1518 = distinct !DILocation(line: 97, column: 9, scope: !1498, inlinedAt: !1506)
!1519 = !DILocation(line: 97, column: 22, scope: !1498, inlinedAt: !1506)
!1520 = !DILocation(line: 83, column: 29, scope: !1508, inlinedAt: !1518)
!1521 = !DILocation(line: 92, column: 18, scope: !1508, inlinedAt: !1518)
!1522 = !DILocation(line: 98, column: 6, scope: !1498, inlinedAt: !1506)
!1523 = !DILocation(line: 25, column: 5, scope: !1462)
!1524 = !DILocation(line: 27, column: 2, scope: !1455)
!1525 = !DILocation(line: 12, column: 1, scope: !1455)
