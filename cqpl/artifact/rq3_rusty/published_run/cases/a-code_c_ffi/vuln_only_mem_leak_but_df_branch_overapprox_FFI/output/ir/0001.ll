; ModuleID = '/tmp/project/target/debug/deps/if_else_cf_cargo-330a126f893ae787.ll'
source_filename = "4jh7x4n9ad7mxije"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::fmt::Arguments<'_>" = type { { ptr, i64 }, { ptr, i64 }, { ptr, i64 } }
%"alloc::ffi::c_str::NulError" = type { %"alloc::vec::Vec<u8>", i64 }
%"alloc::vec::Vec<u8>" = type { { ptr, i64 }, i64 }
%"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>::Ok" = type { [1 x i64], { ptr, i64 } }
%"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>" = type { ptr, [3 x i64] }
%"core::marker::PhantomData<[u8]>" = type {}
%"alloc::alloc::Global" = type {}
%"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>" = type { [1 x i64], i64, [1 x i64] }
%"core::marker::PhantomData<u8>" = type {}
%"core::ptr::metadata::PtrRepr<[u8]>" = type { [2 x i64] }

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h530cf7a83dc1efa6E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h990b07af2e354a5dE", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hee47609aa331f99bE", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hee47609aa331f99bE" }>, align 8, !dbg !0
@alloc_91c7fa63c3cfeaa3c795652d5cf060e4 = private unnamed_addr constant <{ [12 x i8] }> <{ [12 x i8] c"invalid args" }>, align 1
@alloc_560206a49c61adca6f3f0639a12632eb = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_91c7fa63c3cfeaa3c795652d5cf060e4, [8 x i8] c"\0C\00\00\00\00\00\00\00" }>, align 8
@alloc_513570631223a12912d85da2bec3b15a = private unnamed_addr constant <{}> zeroinitializer, align 8
@alloc_33f8616dbd09cdbee3a04bcce5733bbd = private unnamed_addr constant <{ [75 x i8] }> <{ [75 x i8] c"/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/fmt/mod.rs" }>, align 1
@alloc_9045ad2aab67df252f84709a62d3063f = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_33f8616dbd09cdbee3a04bcce5733bbd, [16 x i8] c"K\00\00\00\00\00\00\005\01\00\00\0D\00\00\00" }>, align 8
@alloc_4b7b20d801a39226560bbb523e3d8b5f = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_33f8616dbd09cdbee3a04bcce5733bbd, [16 x i8] c"K\00\00\00\00\00\00\00+\01\00\00\0D\00\00\00" }>, align 8
@alloc_00ae4b301f7fab8ac9617c03fcbd7274 = private unnamed_addr constant <{ [43 x i8] }> <{ [43 x i8] c"called `Result::unwrap()` on an `Err` value" }>, align 1
@vtable.1 = private constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr48drop_in_place$LT$alloc..ffi..c_str..NulError$GT$17h520474a2436d1f10E", [16 x i8] c" \00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN64_$LT$alloc..ffi..c_str..NulError$u20$as$u20$core..fmt..Debug$GT$3fmt17hfa3fe58b0da03993E" }>, align 8, !dbg !24
@alloc_f1bd28b6c646ffbc18adf8c0650c1aa1 = private unnamed_addr constant <{ [4 x i8] }> <{ [4 x i8] c"TEST" }>, align 1
@alloc_3ba7eeeabd3d9c4a56f56d0cfe62277d = private unnamed_addr constant <{ [11 x i8] }> <{ [11 x i8] c"src/main.rs" }>, align 1
@alloc_705a7e78f9cc9882d5d8e7e3818e1222 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_3ba7eeeabd3d9c4a56f56d0cfe62277d, [16 x i8] c"\0B\00\00\00\00\00\00\00\0C\00\00\00)\00\00\00" }>, align 8
@alloc_cdc8dc6fe1f086ee085fe0c21e25e033 = private unnamed_addr constant <{ [31 x i8] }> <{ [31 x i8] c"Safe branch -> NO Double Free.\0A" }>, align 1
@alloc_fb3776f5b50be14baca51035ff7f57b9 = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_cdc8dc6fe1f086ee085fe0c21e25e033, [8 x i8] c"\1F\00\00\00\00\00\00\00" }>, align 8
@alloc_db293244614021de7d483b07a306ca94 = private unnamed_addr constant <{ [30 x i8] }> <{ [30 x i8] c"Unsafe branch -> Double Free.\0A" }>, align 1
@alloc_daee46c3ab4dc103793d6b90d33965a8 = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_db293244614021de7d483b07a306ca94, [8 x i8] c"\1E\00\00\00\00\00\00\00" }>, align 8
@alloc_57109b8dba10c7c1169e31ca56d02373 = private unnamed_addr constant <{ [22 x i8] }> <{ [22 x i8] c"Reconstructed string: " }>, align 1
@alloc_49a1e817e911805af64bbc7efb390101 = private unnamed_addr constant <{ [1 x i8] }> <{ [1 x i8] c"\0A" }>, align 1
@alloc_b01b7c051c67c5eebf1310a07393a8fc = private unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_57109b8dba10c7c1169e31ca56d02373, [8 x i8] c"\16\00\00\00\00\00\00\00", ptr @alloc_49a1e817e911805af64bbc7efb390101, [8 x i8] c"\01\00\00\00\00\00\00\00" }>, align 8
@alloc_05021b025b21e06d9b7c39813cc2bb38 = private unnamed_addr constant <{ [7 x i8] }> <{ [7 x i8] c"TEST ML" }>, align 1
@alloc_a4059fc513ca2f96d2f13a6201978850 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_3ba7eeeabd3d9c4a56f56d0cfe62277d, [16 x i8] c"\0B\00\00\00\00\00\00\00\1E\00\00\00)\00\00\00" }>, align 8
@alloc_ec3a93899648c56c505e17112929c0c6 = private unnamed_addr constant <{ [17 x i8] }> <{ [17 x i8] c"Original string: " }>, align 1
@alloc_eca54c0c6cefca9abaa0946176168eaf = private unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_ec3a93899648c56c505e17112929c0c6, [8 x i8] c"\11\00\00\00\00\00\00\00", ptr @alloc_49a1e817e911805af64bbc7efb390101, [8 x i8] c"\01\00\00\00\00\00\00\00" }>, align 8
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: noinline nonlazybind uwtable
define internal void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h1de195d9c69f7c40E(ptr %f) unnamed_addr #0 !dbg !157 {
start:
  %result.dbg.spill = alloca {}, align 1
  %f.dbg.spill = alloca ptr, align 8
  %dummy.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !170, metadata !DIExpression()), !dbg !178
  store ptr %f, ptr %f.dbg.spill, align 8, !dbg !178
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !164, metadata !DIExpression()), !dbg !180
  call void @llvm.dbg.declare(metadata ptr %result.dbg.spill, metadata !165, metadata !DIExpression()), !dbg !181
  call void @_ZN4core3ops8function6FnOnce9call_once17h8761494b0ede5dcaE(ptr %f), !dbg !182
  call void asm sideeffect "", "~{memory}"(), !dbg !183, !srcloc !184
  ret void, !dbg !185
}

; Function Attrs: nonlazybind uwtable
define hidden i64 @_ZN3std2rt10lang_start17hbdb00bba5a3ca891E(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !dbg !186 {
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
define internal i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hee47609aa331f99bE"(ptr align 8 %_1) unnamed_addr #2 !dbg !208 {
start:
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca i8, align 1
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !214, metadata !DIExpression(DW_OP_deref)), !dbg !215
  %_4 = load ptr, ptr %_1, align 8, !dbg !216, !nonnull !23, !noundef !23
  call void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h1de195d9c69f7c40E(ptr %_4), !dbg !217
  %self = call i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h84e62dc534065b0bE"(), !dbg !217
  store i8 %self, ptr %self.dbg.spill, align 1, !dbg !217
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !218, metadata !DIExpression()), !dbg !236
  store ptr %self.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !217
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !238, metadata !DIExpression()), !dbg !247
  %_0 = zext i8 %self to i32, !dbg !249
  ret i32 %_0, !dbg !250
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3fmt9Arguments6new_v117h3751894bb96f269bE(ptr sret(%"core::fmt::Arguments<'_>") align 8 %_0, ptr align 8 %pieces.0, i64 %pieces.1, ptr align 8 %args.0, i64 %args.1) unnamed_addr #2 !dbg !251 {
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
  call void @llvm.dbg.declare(metadata ptr %pieces.dbg.spill, metadata !380, metadata !DIExpression()), !dbg !382
  %2 = getelementptr inbounds { ptr, i64 }, ptr %args.dbg.spill, i32 0, i32 0
  store ptr %args.0, ptr %2, align 8
  %3 = getelementptr inbounds { ptr, i64 }, ptr %args.dbg.spill, i32 0, i32 1
  store i64 %args.1, ptr %3, align 8
  call void @llvm.dbg.declare(metadata ptr %args.dbg.spill, metadata !381, metadata !DIExpression()), !dbg !383
  %_4 = icmp ult i64 %pieces.1, %args.1, !dbg !384
  br i1 %_4, label %bb1, label %bb2, !dbg !384

bb2:                                              ; preds = %start
  %_9 = add i64 %args.1, 1, !dbg !385
  %_7 = icmp ugt i64 %pieces.1, %_9, !dbg !386
  %4 = zext i1 %_7 to i8, !dbg !384
  store i8 %4, ptr %_3, align 1, !dbg !384
  br label %bb3, !dbg !384

bb1:                                              ; preds = %start
  store i8 1, ptr %_3, align 1, !dbg !384
  br label %bb3, !dbg !384

bb3:                                              ; preds = %bb1, %bb2
  %5 = load i8, ptr %_3, align 1, !dbg !384, !range !387, !noundef !23
  %6 = trunc i8 %5 to i1, !dbg !384
  br i1 %6, label %bb4, label %bb5, !dbg !384

bb5:                                              ; preds = %bb3
  store ptr null, ptr %_14, align 8, !dbg !388
  %7 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !389
  store ptr %pieces.0, ptr %7, align 8, !dbg !389
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !389
  store i64 %pieces.1, ptr %8, align 8, !dbg !389
  %9 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !389
  %10 = load ptr, ptr %9, align 8, !dbg !389, !align !390, !noundef !23
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !389
  %12 = load i64, ptr %11, align 8, !dbg !389
  %13 = getelementptr inbounds %"core::fmt::Arguments<'_>", ptr %_0, i32 0, i32 2, !dbg !389
  %14 = getelementptr inbounds { ptr, i64 }, ptr %13, i32 0, i32 0, !dbg !389
  store ptr %10, ptr %14, align 8, !dbg !389
  %15 = getelementptr inbounds { ptr, i64 }, ptr %13, i32 0, i32 1, !dbg !389
  store i64 %12, ptr %15, align 8, !dbg !389
  %16 = getelementptr inbounds %"core::fmt::Arguments<'_>", ptr %_0, i32 0, i32 1, !dbg !389
  %17 = getelementptr inbounds { ptr, i64 }, ptr %16, i32 0, i32 0, !dbg !389
  store ptr %args.0, ptr %17, align 8, !dbg !389
  %18 = getelementptr inbounds { ptr, i64 }, ptr %16, i32 0, i32 1, !dbg !389
  store i64 %args.1, ptr %18, align 8, !dbg !389
  ret void, !dbg !391

bb4:                                              ; preds = %bb3
  %19 = getelementptr inbounds { ptr, i64 }, ptr %pieces.dbg.spill1, i32 0, i32 0, !dbg !392
  store ptr @alloc_560206a49c61adca6f3f0639a12632eb, ptr %19, align 8, !dbg !392
  %20 = getelementptr inbounds { ptr, i64 }, ptr %pieces.dbg.spill1, i32 0, i32 1, !dbg !392
  store i64 1, ptr %20, align 8, !dbg !392
  call void @llvm.dbg.declare(metadata ptr %pieces.dbg.spill1, metadata !393, metadata !DIExpression()), !dbg !399
  store ptr null, ptr %_16, align 8, !dbg !403
  %21 = getelementptr inbounds { ptr, i64 }, ptr %_12, i32 0, i32 0, !dbg !404
  store ptr @alloc_560206a49c61adca6f3f0639a12632eb, ptr %21, align 8, !dbg !404
  %22 = getelementptr inbounds { ptr, i64 }, ptr %_12, i32 0, i32 1, !dbg !404
  store i64 1, ptr %22, align 8, !dbg !404
  %23 = getelementptr inbounds { ptr, i64 }, ptr %_16, i32 0, i32 0, !dbg !404
  %24 = load ptr, ptr %23, align 8, !dbg !404, !align !390, !noundef !23
  %25 = getelementptr inbounds { ptr, i64 }, ptr %_16, i32 0, i32 1, !dbg !404
  %26 = load i64, ptr %25, align 8, !dbg !404
  %27 = getelementptr inbounds %"core::fmt::Arguments<'_>", ptr %_12, i32 0, i32 2, !dbg !404
  %28 = getelementptr inbounds { ptr, i64 }, ptr %27, i32 0, i32 0, !dbg !404
  store ptr %24, ptr %28, align 8, !dbg !404
  %29 = getelementptr inbounds { ptr, i64 }, ptr %27, i32 0, i32 1, !dbg !404
  store i64 %26, ptr %29, align 8, !dbg !404
  %30 = getelementptr inbounds %"core::fmt::Arguments<'_>", ptr %_12, i32 0, i32 1, !dbg !404
  %31 = getelementptr inbounds { ptr, i64 }, ptr %30, i32 0, i32 0, !dbg !404
  store ptr @alloc_513570631223a12912d85da2bec3b15a, ptr %31, align 8, !dbg !404
  %32 = getelementptr inbounds { ptr, i64 }, ptr %30, i32 0, i32 1, !dbg !404
  store i64 0, ptr %32, align 8, !dbg !404
  call void @_ZN4core9panicking9panic_fmt17he18bda85bf9a5cefE(ptr align 8 %_12, ptr align 8 @alloc_9045ad2aab67df252f84709a62d3063f) #10, !dbg !405
  unreachable, !dbg !405
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3fmt9Arguments9new_const17h07e09c9dfb2bd106E(ptr sret(%"core::fmt::Arguments<'_>") align 8 %_0, ptr align 8 %pieces.0, i64 %pieces.1) unnamed_addr #2 !dbg !406 {
start:
  %pieces.dbg.spill = alloca { ptr, i64 }, align 8
  %_7 = alloca { ptr, i64 }, align 8
  %_5 = alloca %"core::fmt::Arguments<'_>", align 8
  %0 = getelementptr inbounds { ptr, i64 }, ptr %pieces.dbg.spill, i32 0, i32 0
  store ptr %pieces.0, ptr %0, align 8
  %1 = getelementptr inbounds { ptr, i64 }, ptr %pieces.dbg.spill, i32 0, i32 1
  store i64 %pieces.1, ptr %1, align 8
  call void @llvm.dbg.declare(metadata ptr %pieces.dbg.spill, metadata !408, metadata !DIExpression()), !dbg !409
  %_2 = icmp ugt i64 %pieces.1, 1, !dbg !410
  br i1 %_2, label %bb1, label %bb3, !dbg !410

bb3:                                              ; preds = %start
  store ptr null, ptr %_7, align 8, !dbg !411
  %2 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !412
  store ptr %pieces.0, ptr %2, align 8, !dbg !412
  %3 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !412
  store i64 %pieces.1, ptr %3, align 8, !dbg !412
  %4 = getelementptr inbounds { ptr, i64 }, ptr %_7, i32 0, i32 0, !dbg !412
  %5 = load ptr, ptr %4, align 8, !dbg !412, !align !390, !noundef !23
  %6 = getelementptr inbounds { ptr, i64 }, ptr %_7, i32 0, i32 1, !dbg !412
  %7 = load i64, ptr %6, align 8, !dbg !412
  %8 = getelementptr inbounds %"core::fmt::Arguments<'_>", ptr %_0, i32 0, i32 2, !dbg !412
  %9 = getelementptr inbounds { ptr, i64 }, ptr %8, i32 0, i32 0, !dbg !412
  store ptr %5, ptr %9, align 8, !dbg !412
  %10 = getelementptr inbounds { ptr, i64 }, ptr %8, i32 0, i32 1, !dbg !412
  store i64 %7, ptr %10, align 8, !dbg !412
  %11 = getelementptr inbounds %"core::fmt::Arguments<'_>", ptr %_0, i32 0, i32 1, !dbg !412
  %12 = getelementptr inbounds { ptr, i64 }, ptr %11, i32 0, i32 0, !dbg !412
  store ptr @alloc_513570631223a12912d85da2bec3b15a, ptr %12, align 8, !dbg !412
  %13 = getelementptr inbounds { ptr, i64 }, ptr %11, i32 0, i32 1, !dbg !412
  store i64 0, ptr %13, align 8, !dbg !412
  ret void, !dbg !413

bb1:                                              ; preds = %start
  call void @_ZN4core3fmt9Arguments9new_const17h07e09c9dfb2bd106E(ptr sret(%"core::fmt::Arguments<'_>") align 8 %_5, ptr align 8 @alloc_560206a49c61adca6f3f0639a12632eb, i64 1), !dbg !414
  call void @_ZN4core9panicking9panic_fmt17he18bda85bf9a5cefE(ptr align 8 %_5, ptr align 8 @alloc_4b7b20d801a39226560bbb523e3d8b5f) #10, !dbg !414
  unreachable, !dbg !414
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h990b07af2e354a5dE"(ptr %_1) unnamed_addr #2 !dbg !415 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !424, metadata !DIExpression()), !dbg !429
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !425, metadata !DIExpression()), !dbg !429
  %0 = load ptr, ptr %_1, align 8, !dbg !429, !nonnull !23, !noundef !23
  %_0 = call i32 @_ZN4core3ops8function6FnOnce9call_once17h586ae8345f13c735E(ptr %0), !dbg !429
  ret i32 %_0, !dbg !429
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_ZN4core3ops8function6FnOnce9call_once17h586ae8345f13c735E(ptr %0) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !430 {
start:
  %1 = alloca { ptr, i32 }, align 8
  %_2 = alloca {}, align 1
  %_1 = alloca ptr, align 8
  store ptr %0, ptr %_1, align 8
  call void @llvm.dbg.declare(metadata ptr %_1, metadata !434, metadata !DIExpression()), !dbg !436
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !435, metadata !DIExpression()), !dbg !436
  %_0 = invoke i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hee47609aa331f99bE"(ptr align 8 %_1)
          to label %bb1 unwind label %cleanup, !dbg !436

bb3:                                              ; preds = %cleanup
  %2 = load ptr, ptr %1, align 8, !dbg !436, !noundef !23
  %3 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1, !dbg !436
  %4 = load i32, ptr %3, align 8, !dbg !436, !noundef !23
  %5 = insertvalue { ptr, i32 } poison, ptr %2, 0, !dbg !436
  %6 = insertvalue { ptr, i32 } %5, i32 %4, 1, !dbg !436
  resume { ptr, i32 } %6, !dbg !436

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
  ret i32 %_0, !dbg !436
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3ops8function6FnOnce9call_once17h8761494b0ede5dcaE(ptr %_1) unnamed_addr #2 !dbg !437 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !439, metadata !DIExpression()), !dbg !443
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !440, metadata !DIExpression()), !dbg !443
  call void %_1(), !dbg !443
  ret void, !dbg !443
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr46drop_in_place$LT$alloc..vec..Vec$LT$u8$GT$$GT$17hc07c25b17b6eeeeeE"(ptr align 8 %_1) unnamed_addr #1 personality ptr @rust_eh_personality !dbg !444 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !450, metadata !DIExpression()), !dbg !453
  invoke void @"_ZN70_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h968748e7f4e0c3f1E"(ptr align 8 %_1)
          to label %bb4 unwind label %cleanup, !dbg !453

bb3:                                              ; preds = %cleanup
  invoke void @"_ZN4core3ptr53drop_in_place$LT$alloc..raw_vec..RawVec$LT$u8$GT$$GT$17h531cec0d4e74bbe4E"(ptr align 8 %_1) #11
          to label %bb1 unwind label %terminate, !dbg !453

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
  call void @"_ZN4core3ptr53drop_in_place$LT$alloc..raw_vec..RawVec$LT$u8$GT$$GT$17h531cec0d4e74bbe4E"(ptr align 8 %_1), !dbg !453
  ret void, !dbg !453

terminate:                                        ; preds = %bb3
  %6 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %7 = extractvalue { ptr, i32 } %6, 0
  %8 = extractvalue { ptr, i32 } %6, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #12, !dbg !453
  unreachable, !dbg !453

bb1:                                              ; preds = %bb3
  %9 = load ptr, ptr %0, align 8, !dbg !453, !noundef !23
  %10 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !453
  %11 = load i32, ptr %10, align 8, !dbg !453, !noundef !23
  %12 = insertvalue { ptr, i32 } poison, ptr %9, 0, !dbg !453
  %13 = insertvalue { ptr, i32 } %12, i32 %11, 1, !dbg !453
  resume { ptr, i32 } %13, !dbg !453
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr47drop_in_place$LT$alloc..ffi..c_str..CString$GT$17h037bd4a0c3dbdc0eE"(ptr align 8 %_1) unnamed_addr #1 personality ptr @rust_eh_personality !dbg !454 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !466, metadata !DIExpression()), !dbg !469
  invoke void @"_ZN68_$LT$alloc..ffi..c_str..CString$u20$as$u20$core..ops..drop..Drop$GT$4drop17h7bb80f0c31a9dc58E"(ptr align 8 %_1)
          to label %bb4 unwind label %cleanup, !dbg !469

bb3:                                              ; preds = %cleanup
  invoke void @"_ZN4core3ptr58drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u5d$$GT$$GT$17h3b9ce23d4f91d2ebE"(ptr align 8 %_1) #11
          to label %bb1 unwind label %terminate, !dbg !469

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
  call void @"_ZN4core3ptr58drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u5d$$GT$$GT$17h3b9ce23d4f91d2ebE"(ptr align 8 %_1), !dbg !469
  ret void, !dbg !469

terminate:                                        ; preds = %bb3
  %6 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %7 = extractvalue { ptr, i32 } %6, 0
  %8 = extractvalue { ptr, i32 } %6, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #12, !dbg !469
  unreachable, !dbg !469

bb1:                                              ; preds = %bb3
  %9 = load ptr, ptr %0, align 8, !dbg !469, !noundef !23
  %10 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !469
  %11 = load i32, ptr %10, align 8, !dbg !469, !noundef !23
  %12 = insertvalue { ptr, i32 } poison, ptr %9, 0, !dbg !469
  %13 = insertvalue { ptr, i32 } %12, i32 %11, 1, !dbg !469
  resume { ptr, i32 } %13, !dbg !469
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr48drop_in_place$LT$alloc..ffi..c_str..NulError$GT$17h520474a2436d1f10E"(ptr align 8 %_1) unnamed_addr #1 !dbg !470 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !475, metadata !DIExpression()), !dbg !478
  call void @"_ZN4core3ptr46drop_in_place$LT$alloc..vec..Vec$LT$u8$GT$$GT$17hc07c25b17b6eeeeeE"(ptr align 8 %_1), !dbg !478
  ret void, !dbg !478
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr53drop_in_place$LT$alloc..raw_vec..RawVec$LT$u8$GT$$GT$17h531cec0d4e74bbe4E"(ptr align 8 %_1) unnamed_addr #1 !dbg !479 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !484, metadata !DIExpression()), !dbg !487
  call void @"_ZN77_$LT$alloc..raw_vec..RawVec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hc86e45256738b0a2E"(ptr align 8 %_1), !dbg !487
  ret void, !dbg !487
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr58drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u5d$$GT$$GT$17h3b9ce23d4f91d2ebE"(ptr align 8 %_1) unnamed_addr #1 personality ptr @rust_eh_personality !dbg !488 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !493, metadata !DIExpression()), !dbg !496
  %1 = getelementptr inbounds { ptr, i64 }, ptr %_1, i32 0, i32 0, !dbg !496
  %_6.0 = load ptr, ptr %1, align 8, !dbg !496, !noundef !23
  %2 = getelementptr inbounds { ptr, i64 }, ptr %_1, i32 0, i32 1, !dbg !496
  %_6.1 = load i64, ptr %2, align 8, !dbg !496, !noundef !23
  br label %bb3, !dbg !496

bb3:                                              ; preds = %start
  call void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hbfb7fbef7908cc7fE"(ptr align 8 %_1), !dbg !496
  ret void, !dbg !496

bb4:                                              ; No predecessors!
  invoke void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hbfb7fbef7908cc7fE"(ptr align 8 %_1) #11
          to label %bb1 unwind label %terminate, !dbg !496

terminate:                                        ; preds = %bb4
  %3 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %4 = extractvalue { ptr, i32 } %3, 0
  %5 = extractvalue { ptr, i32 } %3, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #12, !dbg !496
  unreachable, !dbg !496

bb1:                                              ; preds = %bb4
  %6 = load ptr, ptr %0, align 8, !dbg !496, !noundef !23
  %7 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !496
  %8 = load i32, ptr %7, align 8, !dbg !496, !noundef !23
  %9 = insertvalue { ptr, i32 } poison, ptr %6, 0, !dbg !496
  %10 = insertvalue { ptr, i32 } %9, i32 %8, 1, !dbg !496
  resume { ptr, i32 } %10, !dbg !496
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h530cf7a83dc1efa6E"(ptr align 8 %_1) unnamed_addr #2 !dbg !497 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !501, metadata !DIExpression()), !dbg !504
  ret void, !dbg !504
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, i64 } @"_ZN4core6result19Result$LT$T$C$E$GT$6unwrap17hf36475788c27d391E"(ptr align 8 %self, ptr align 8 %0) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !505 {
start:
  %1 = alloca { ptr, i32 }, align 8
  %t.dbg.spill = alloca { ptr, i64 }, align 8
  %e = alloca %"alloc::ffi::c_str::NulError", align 8
  call void @llvm.dbg.declare(metadata ptr %self, metadata !534, metadata !DIExpression()), !dbg !539
  call void @llvm.dbg.declare(metadata ptr %e, metadata !537, metadata !DIExpression()), !dbg !540
  %2 = load ptr, ptr %self, align 8, !dbg !541, !noundef !23
  %3 = ptrtoint ptr %2 to i64, !dbg !541
  %4 = icmp eq i64 %3, 0, !dbg !541
  %_2 = select i1 %4, i64 0, i64 1, !dbg !541
  %5 = icmp eq i64 %_2, 0, !dbg !542
  br i1 %5, label %bb3, label %bb1, !dbg !542

bb3:                                              ; preds = %start
  %6 = getelementptr inbounds %"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>::Ok", ptr %self, i32 0, i32 1, !dbg !543
  %7 = getelementptr inbounds { ptr, i64 }, ptr %6, i32 0, i32 0, !dbg !543
  %t.0 = load ptr, ptr %7, align 8, !dbg !543, !nonnull !23, !align !544, !noundef !23
  %8 = getelementptr inbounds { ptr, i64 }, ptr %6, i32 0, i32 1, !dbg !543
  %t.1 = load i64, ptr %8, align 8, !dbg !543, !noundef !23
  %9 = getelementptr inbounds { ptr, i64 }, ptr %t.dbg.spill, i32 0, i32 0, !dbg !543
  store ptr %t.0, ptr %9, align 8, !dbg !543
  %10 = getelementptr inbounds { ptr, i64 }, ptr %t.dbg.spill, i32 0, i32 1, !dbg !543
  store i64 %t.1, ptr %10, align 8, !dbg !543
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !535, metadata !DIExpression()), !dbg !545
  %11 = insertvalue { ptr, i64 } poison, ptr %t.0, 0, !dbg !546
  %12 = insertvalue { ptr, i64 } %11, i64 %t.1, 1, !dbg !546
  ret { ptr, i64 } %12, !dbg !546

bb1:                                              ; preds = %start
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %e, ptr align 8 %self, i64 32, i1 false), !dbg !547
  invoke void @_ZN4core6result13unwrap_failed17h33339fab97dc5db7E(ptr align 1 @alloc_00ae4b301f7fab8ac9617c03fcbd7274, i64 43, ptr align 1 %e, ptr align 8 @vtable.1, ptr align 8 %0) #10
          to label %unreachable unwind label %cleanup, !dbg !548

bb4:                                              ; preds = %cleanup
  invoke void @"_ZN4core3ptr48drop_in_place$LT$alloc..ffi..c_str..NulError$GT$17h520474a2436d1f10E"(ptr align 8 %e) #11
          to label %bb5 unwind label %terminate, !dbg !549

cleanup:                                          ; preds = %bb1
  %13 = landingpad { ptr, i32 }
          cleanup
  %14 = extractvalue { ptr, i32 } %13, 0
  %15 = extractvalue { ptr, i32 } %13, 1
  %16 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 0
  store ptr %14, ptr %16, align 8
  %17 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1
  store i32 %15, ptr %17, align 8
  br label %bb4

unreachable:                                      ; preds = %bb1
  unreachable

terminate:                                        ; preds = %bb4
  %18 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %19 = extractvalue { ptr, i32 } %18, 0
  %20 = extractvalue { ptr, i32 } %18, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #12, !dbg !550
  unreachable, !dbg !550

bb5:                                              ; preds = %bb4
  %21 = load ptr, ptr %1, align 8, !dbg !550, !noundef !23
  %22 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1, !dbg !550
  %23 = load i32, ptr %22, align 8, !dbg !550, !noundef !23
  %24 = insertvalue { ptr, i32 } poison, ptr %21, 0, !dbg !550
  %25 = insertvalue { ptr, i32 } %24, i32 %23, 1, !dbg !550
  resume { ptr, i32 } %25, !dbg !550

bb2:                                              ; No predecessors!
  unreachable, !dbg !541
}

; Function Attrs: nonlazybind uwtable
define internal zeroext i1 @"_ZN50_$LT$$BP$mut$u20$T$u20$as$u20$core..fmt..Debug$GT$3fmt17h4f763b99589743a5E"(ptr align 8 %self, ptr align 8 %f) unnamed_addr #1 !dbg !551 {
start:
  %self.dbg.spill2 = alloca ptr, align 8
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill1 = alloca ptr, align 8
  %f.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !559, metadata !DIExpression()), !dbg !563
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !564, metadata !DIExpression()), !dbg !569
  store ptr %f, ptr %f.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !560, metadata !DIExpression()), !dbg !571
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !568, metadata !DIExpression()), !dbg !572
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !573, metadata !DIExpression()), !dbg !583
  %_4 = load ptr, ptr %self, align 8, !dbg !585, !noundef !23
  store ptr %_4, ptr %self.dbg.spill1, align 8, !dbg !585
  store ptr %self.dbg.spill1, ptr %self.ref0.dbg.spill, align 8, !dbg !585
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !581, metadata !DIExpression()), !dbg !586
  store ptr %_4, ptr %self.dbg.spill2, align 8, !dbg !587
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !588, metadata !DIExpression()), !dbg !596
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !598, metadata !DIExpression()), !dbg !605
  %_5 = ptrtoint ptr %_4 to i64, !dbg !607
  %_0 = call zeroext i1 @_ZN4core3fmt17pointer_fmt_inner17h7d9d7eca40014dcfE(i64 %_5, ptr align 8 %f), !dbg !608
  ret i1 %_0, !dbg !609
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h84e62dc534065b0bE"() unnamed_addr #2 !dbg !610 {
start:
  %_1.dbg.spill = alloca {}, align 1
  %self.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !615, metadata !DIExpression()), !dbg !617
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !616, metadata !DIExpression()), !dbg !617
  ret i8 0, !dbg !618
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN5alloc3ffi5c_str7CString3new17h8ebd917ae9f9f2a3E(ptr sret(%"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>") align 8 %_0, ptr align 1 %t.0, i64 %t.1) unnamed_addr #1 !dbg !619 {
start:
  %t.dbg.spill = alloca { ptr, i64 }, align 8
  %0 = getelementptr inbounds { ptr, i64 }, ptr %t.dbg.spill, i32 0, i32 0
  store ptr %t.0, ptr %0, align 8
  %1 = getelementptr inbounds { ptr, i64 }, ptr %t.dbg.spill, i32 0, i32 1
  store i64 %t.1, ptr %1, align 8
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !627, metadata !DIExpression()), !dbg !628
  call void @"_ZN72_$LT$$RF$str$u20$as$u20$alloc..ffi..c_str..CString..new..SpecNewImpl$GT$13spec_new_impl17h881cfc9fee206543E"(ptr sret(%"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>") align 8 %_0, ptr align 1 %t.0, i64 %t.1), !dbg !629
  ret void, !dbg !630
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @_ZN5alloc3ffi5c_str7CString8into_raw17h47559ce716c82b94E(ptr align 1 %self.0, i64 %self.1) unnamed_addr #2 !dbg !631 {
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
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !637, metadata !DIExpression()), !dbg !668
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill1, metadata !676, metadata !DIExpression()), !dbg !687
  call void @llvm.dbg.declare(metadata ptr %src.dbg.spill, metadata !689, metadata !DIExpression()), !dbg !698
  %0 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill, i32 0, i32 0, !dbg !698
  store ptr %self.0, ptr %0, align 8, !dbg !698
  %1 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill, i32 0, i32 1, !dbg !698
  store i64 %self.1, ptr %1, align 8, !dbg !698
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !636, metadata !DIExpression()), !dbg !700
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !701, metadata !DIExpression()), !dbg !714
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !716, metadata !DIExpression()), !dbg !723
  call void @llvm.dbg.declare(metadata ptr %this, metadata !707, metadata !DIExpression()), !dbg !725
  store ptr %this, ptr %self.ref0.dbg.spill, align 8, !dbg !698
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !726, metadata !DIExpression()), !dbg !735
  store ptr %this, ptr %src.ref0.dbg.spill, align 8, !dbg !698
  call void @llvm.dbg.declare(metadata ptr %src.ref0.dbg.spill, metadata !737, metadata !DIExpression()), !dbg !743
  store ptr %self, ptr %self.ref0.dbg.spill2, align 8, !dbg !698
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill2, metadata !745, metadata !DIExpression()), !dbg !756
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !768, metadata !DIExpression()), !dbg !775
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !655, metadata !DIExpression()), !dbg !777
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !778, metadata !DIExpression()), !dbg !784
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !793, metadata !DIExpression()), !dbg !796
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !798, metadata !DIExpression()), !dbg !805
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !655, metadata !DIExpression()), !dbg !777
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !793, metadata !DIExpression()), !dbg !796
  %2 = getelementptr inbounds { ptr, i64 }, ptr %this, i32 0, i32 0, !dbg !807
  store ptr %self.0, ptr %2, align 8, !dbg !807
  %3 = getelementptr inbounds { ptr, i64 }, ptr %this, i32 0, i32 1, !dbg !807
  store i64 %self.1, ptr %3, align 8, !dbg !807
  %4 = getelementptr inbounds { ptr, i64 }, ptr %this, i32 0, i32 0, !dbg !808
  %b.0 = load ptr, ptr %4, align 8, !dbg !808, !nonnull !23, !align !544, !noundef !23
  %5 = getelementptr inbounds { ptr, i64 }, ptr %this, i32 0, i32 1, !dbg !808
  %b.1 = load i64, ptr %5, align 8, !dbg !808, !noundef !23
  %6 = getelementptr inbounds { ptr, i64 }, ptr %b.dbg.spill, i32 0, i32 0, !dbg !808
  store ptr %b.0, ptr %6, align 8, !dbg !808
  %7 = getelementptr inbounds { ptr, i64 }, ptr %b.dbg.spill, i32 0, i32 1, !dbg !808
  store i64 %b.1, ptr %7, align 8, !dbg !808
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !674, metadata !DIExpression()), !dbg !809
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !654, metadata !DIExpression()), !dbg !810
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !686, metadata !DIExpression()), !dbg !811
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !766, metadata !DIExpression()), !dbg !812
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !813, metadata !DIExpression()), !dbg !819
  %8 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 0, !dbg !820
  store ptr %b.0, ptr %8, align 8, !dbg !820
  %9 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !820
  store i64 %b.1, ptr %9, align 8, !dbg !820
  %10 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 0, !dbg !757
  %self.04 = load ptr, ptr %10, align 8, !dbg !757, !nonnull !23, !noundef !23
  %11 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !757
  %self.15 = load i64, ptr %11, align 8, !dbg !757, !noundef !23
  %12 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill6, i32 0, i32 0, !dbg !757
  store ptr %self.04, ptr %12, align 8, !dbg !757
  %13 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill6, i32 0, i32 1, !dbg !757
  store i64 %self.15, ptr %13, align 8, !dbg !757
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill6, metadata !768, metadata !DIExpression()), !dbg !775
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill6, metadata !821, metadata !DIExpression()), !dbg !824
  %14 = getelementptr inbounds { ptr, i64 }, ptr %reference.dbg.spill, i32 0, i32 0, !dbg !826
  store ptr %self.04, ptr %14, align 8, !dbg !826
  %15 = getelementptr inbounds { ptr, i64 }, ptr %reference.dbg.spill, i32 0, i32 1, !dbg !826
  store i64 %self.15, ptr %15, align 8, !dbg !826
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !791, metadata !DIExpression()), !dbg !827
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !828, metadata !DIExpression()), !dbg !834
  %16 = getelementptr inbounds { ptr, i64 }, ptr %leaked, i32 0, i32 0, !dbg !836
  store ptr %self.04, ptr %16, align 8, !dbg !836
  %17 = getelementptr inbounds { ptr, i64 }, ptr %leaked, i32 0, i32 1, !dbg !836
  store i64 %self.15, ptr %17, align 8, !dbg !836
  %18 = getelementptr inbounds { ptr, i64 }, ptr %leaked, i32 0, i32 0, !dbg !837
  %_13.0 = load ptr, ptr %18, align 8, !dbg !837, !noundef !23
  %19 = getelementptr inbounds { ptr, i64 }, ptr %leaked, i32 0, i32 1, !dbg !837
  %_13.1 = load i64, ptr %19, align 8, !dbg !837, !noundef !23
  ret ptr %_13.0, !dbg !838
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17h91a4d744d98f4470E"(ptr sret(%"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>") align 8 %_0, ptr align 8 %self) unnamed_addr #1 !dbg !839 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !872, metadata !DIExpression()), !dbg !879
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !877, metadata !DIExpression()), !dbg !880
  call void @llvm.dbg.declare(metadata ptr %self1, metadata !881, metadata !DIExpression()), !dbg !888
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !899, metadata !DIExpression()), !dbg !910
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !912, metadata !DIExpression()), !dbg !916
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !918, metadata !DIExpression()), !dbg !924
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !926, metadata !DIExpression()), !dbg !929
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !918, metadata !DIExpression()), !dbg !924
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill4, metadata !899, metadata !DIExpression()), !dbg !910
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill4, metadata !912, metadata !DIExpression()), !dbg !916
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill5, metadata !897, metadata !DIExpression()), !dbg !931
  br i1 false, label %bb1, label %bb2, !dbg !932

bb2:                                              ; preds = %start
  %0 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !933
  %_4 = load i64, ptr %0, align 8, !dbg !933, !noundef !23
  %_3 = icmp eq i64 %_4, 0, !dbg !933
  %1 = zext i1 %_3 to i8, !dbg !932
  store i8 %1, ptr %_2, align 1, !dbg !932
  br label %bb3, !dbg !932

bb1:                                              ; preds = %start
  store i8 1, ptr %_2, align 1, !dbg !932
  br label %bb3, !dbg !932

bb3:                                              ; preds = %bb1, %bb2
  %2 = load i8, ptr %_2, align 1, !dbg !932, !range !387, !noundef !23
  %3 = trunc i8 %2 to i1, !dbg !932
  br i1 %3, label %bb4, label %bb5, !dbg !932

bb5:                                              ; preds = %bb3
  store i64 1, ptr %align.dbg.spill, align 8, !dbg !934
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !873, metadata !DIExpression()), !dbg !940
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !941, metadata !DIExpression()), !dbg !949
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !951, metadata !DIExpression()), !dbg !958
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !960, metadata !DIExpression()), !dbg !969
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !972, metadata !DIExpression()), !dbg !983
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !985, metadata !DIExpression()), !dbg !991
  store i64 1, ptr %self.dbg.spill6, align 8, !dbg !993
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill6, metadata !996, metadata !DIExpression()), !dbg !1003
  %4 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !1005
  %rhs = load i64, ptr %4, align 8, !dbg !1005, !noundef !23
  store i64 %rhs, ptr %rhs.dbg.spill, align 8, !dbg !1005
  call void @llvm.dbg.declare(metadata ptr %rhs.dbg.spill, metadata !1002, metadata !DIExpression()), !dbg !1003
  %size = mul nuw i64 1, %rhs, !dbg !1003
  store i64 %size, ptr %size.dbg.spill, align 8, !dbg !1003
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !875, metadata !DIExpression()), !dbg !1006
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !948, metadata !DIExpression()), !dbg !1007
  %5 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1008
  store i64 %size, ptr %5, align 8, !dbg !1008
  store i64 1, ptr %layout, align 8, !dbg !1008
  %self7 = load ptr, ptr %self, align 8, !dbg !1009, !nonnull !23, !noundef !23
  store ptr %self7, ptr %self.dbg.spill8, align 8, !dbg !1009
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !897, metadata !DIExpression()), !dbg !931
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !1010, metadata !DIExpression()), !dbg !1016
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !1018, metadata !DIExpression()), !dbg !1021
  store ptr %self7, ptr %ptr.dbg.spill, align 8, !dbg !1023
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1024, metadata !DIExpression()), !dbg !1030
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1032, metadata !DIExpression()), !dbg !1040
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1043, metadata !DIExpression()), !dbg !1051
  store ptr %self7, ptr %self1, align 8, !dbg !1053
  %_20 = load ptr, ptr %self1, align 8, !dbg !1054, !noundef !23
  store ptr %_20, ptr %ptr.dbg.spill9, align 8, !dbg !1054
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !1055, metadata !DIExpression()), !dbg !1061
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !1063, metadata !DIExpression()), !dbg !1066
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !1068, metadata !DIExpression()), !dbg !1072
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !1075, metadata !DIExpression()), !dbg !1078
  store ptr %_20, ptr %self2, align 8, !dbg !1080
  %_25 = load ptr, ptr %self2, align 8, !dbg !1081, !noundef !23
  store ptr %_25, ptr %ptr.dbg.spill10, align 8, !dbg !1081
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill10, metadata !1082, metadata !DIExpression()), !dbg !1085
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill10, metadata !1087, metadata !DIExpression()), !dbg !1091
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill10, metadata !1094, metadata !DIExpression()), !dbg !1097
  store ptr %_25, ptr %_11, align 8, !dbg !1099
  %6 = load ptr, ptr %_11, align 8, !dbg !1100, !nonnull !23, !noundef !23
  store ptr %6, ptr %_10, align 8, !dbg !1100
  %7 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !1100
  %8 = load i64, ptr %7, align 8, !dbg !1100, !range !1101, !noundef !23
  %9 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1100
  %10 = load i64, ptr %9, align 8, !dbg !1100, !noundef !23
  %11 = getelementptr inbounds { ptr, { i64, i64 } }, ptr %_10, i32 0, i32 1, !dbg !1100
  %12 = getelementptr inbounds { i64, i64 }, ptr %11, i32 0, i32 0, !dbg !1100
  store i64 %8, ptr %12, align 8, !dbg !1100
  %13 = getelementptr inbounds { i64, i64 }, ptr %11, i32 0, i32 1, !dbg !1100
  store i64 %10, ptr %13, align 8, !dbg !1100
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_10, i64 24, i1 false), !dbg !1102
  br label %bb6, !dbg !1103

bb4:                                              ; preds = %bb3
  %14 = getelementptr inbounds %"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", ptr %_0, i32 0, i32 1, !dbg !1104
  store i64 0, ptr %14, align 8, !dbg !1104
  br label %bb6, !dbg !1103

bb6:                                              ; preds = %bb4, %bb5
  ret void, !dbg !1105
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17hf384dc7f509f30feE"(ptr align 1 %self, ptr %ptr, i64 %layout.0, i64 %layout.1) unnamed_addr #2 !dbg !1106 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1113, metadata !DIExpression()), !dbg !1116
  store ptr %ptr, ptr %ptr.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1114, metadata !DIExpression()), !dbg !1117
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1118, metadata !DIExpression()), !dbg !1121
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0
  store i64 %layout.0, ptr %0, align 8
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1
  store i64 %layout.1, ptr %1, align 8
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !1115, metadata !DIExpression()), !dbg !1123
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1124, metadata !DIExpression()), !dbg !1132
  %2 = icmp eq i64 %layout.1, 0, !dbg !1134
  br i1 %2, label %bb2, label %bb1, !dbg !1134

bb2:                                              ; preds = %start
  br label %bb3, !dbg !1135

bb1:                                              ; preds = %start
  store ptr %ptr, ptr %ptr.dbg.spill1, align 8, !dbg !1136
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill1, metadata !1137, metadata !DIExpression()), !dbg !1143
  store i64 %layout.1, ptr %layout.dbg.spill2, align 8, !dbg !1145
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill2, metadata !1142, metadata !DIExpression()), !dbg !1146
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill3, align 8, !dbg !1145
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill3, metadata !1147, metadata !DIExpression()), !dbg !1150
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill4, align 8, !dbg !1145
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill4, metadata !1152, metadata !DIExpression()), !dbg !1156
  store i64 %layout.0, ptr %layout.dbg.spill5, align 8, !dbg !1145
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !1142, metadata !DIExpression()), !dbg !1146
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill6, align 8, !dbg !1145
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill6, metadata !1147, metadata !DIExpression()), !dbg !1150
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill7, align 8, !dbg !1145
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill7, metadata !1152, metadata !DIExpression()), !dbg !1156
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !1158, metadata !DIExpression()), !dbg !1164
  store i64 %layout.0, ptr %_8, align 8, !dbg !1166
  %_9 = load i64, ptr %_8, align 8, !dbg !1166, !range !1101, !noundef !23
  %_10 = icmp uge i64 %_9, 1, !dbg !1166
  %_11 = icmp ule i64 %_9, -9223372036854775808, !dbg !1166
  %_12 = and i1 %_10, %_11, !dbg !1166
  call void @llvm.assume(i1 %_12), !dbg !1166
  call void @__rust_dealloc(ptr %ptr, i64 %layout.1, i64 %_9) #13, !dbg !1167
  br label %bb3, !dbg !1135

bb3:                                              ; preds = %bb1, %bb2
  ret void, !dbg !1168
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN68_$LT$alloc..ffi..c_str..CString$u20$as$u20$core..ops..drop..Drop$GT$4drop17h7bb80f0c31a9dc58E"(ptr align 8 %self) unnamed_addr #2 !dbg !1169 {
start:
  %self.dbg.spill4 = alloca ptr, align 8
  %slice.dbg.spill = alloca { ptr, i64 }, align 8
  %self.dbg.spill3 = alloca { ptr, i64 }, align 8
  %self.dbg.spill2 = alloca ptr, align 8
  %count.dbg.spill = alloca i64, align 8
  %this.dbg.spill1 = alloca i64, align 8
  %this.dbg.spill = alloca i64, align 8
  %self.dbg.spill = alloca i64, align 8
  %index.dbg.spill = alloca i64, align 8
  store i64 0, ptr %index.dbg.spill, align 8, !dbg !1176
  call void @llvm.dbg.declare(metadata ptr %index.dbg.spill, metadata !1186, metadata !DIExpression()), !dbg !1176
  store i64 0, ptr %self.dbg.spill, align 8, !dbg !1190
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1198, metadata !DIExpression()), !dbg !1190
  store i64 0, ptr %this.dbg.spill, align 8, !dbg !1203
  call void @llvm.dbg.declare(metadata ptr %this.dbg.spill, metadata !1200, metadata !DIExpression()), !dbg !1203
  store i64 0, ptr %this.dbg.spill1, align 8, !dbg !1204
  call void @llvm.dbg.declare(metadata ptr %this.dbg.spill1, metadata !1211, metadata !DIExpression()), !dbg !1204
  store i64 0, ptr %count.dbg.spill, align 8, !dbg !1215
  call void @llvm.dbg.declare(metadata ptr %count.dbg.spill, metadata !1221, metadata !DIExpression()), !dbg !1215
  store ptr %self, ptr %self.dbg.spill2, align 8, !dbg !1215
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1175, metadata !DIExpression()), !dbg !1223
  %0 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 0, !dbg !1224
  %_2.0 = load ptr, ptr %0, align 8, !dbg !1224, !nonnull !23, !align !544, !noundef !23
  %1 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !1224
  %_2.1 = load i64, ptr %1, align 8, !dbg !1224, !noundef !23
  %2 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill3, i32 0, i32 0, !dbg !1224
  store ptr %_2.0, ptr %2, align 8, !dbg !1224
  %3 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill3, i32 0, i32 1, !dbg !1224
  store i64 %_2.1, ptr %3, align 8, !dbg !1224
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !1185, metadata !DIExpression()), !dbg !1225
  %4 = getelementptr inbounds { ptr, i64 }, ptr %slice.dbg.spill, i32 0, i32 0, !dbg !1226
  store ptr %_2.0, ptr %4, align 8, !dbg !1226
  %5 = getelementptr inbounds { ptr, i64 }, ptr %slice.dbg.spill, i32 0, i32 1, !dbg !1226
  store i64 %_2.1, ptr %5, align 8, !dbg !1226
  call void @llvm.dbg.declare(metadata ptr %slice.dbg.spill, metadata !1199, metadata !DIExpression()), !dbg !1227
  call void @llvm.dbg.declare(metadata ptr %slice.dbg.spill, metadata !1212, metadata !DIExpression()), !dbg !1204
  call void @llvm.dbg.declare(metadata ptr %slice.dbg.spill, metadata !1228, metadata !DIExpression()), !dbg !1234
  call void @llvm.dbg.declare(metadata ptr %slice.dbg.spill, metadata !1236, metadata !DIExpression()), !dbg !1241
  store ptr %_2.0, ptr %self.dbg.spill4, align 8, !dbg !1243
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill4, metadata !1220, metadata !DIExpression()), !dbg !1244
  %_4 = getelementptr inbounds i8, ptr %_2.0, i64 0, !dbg !1245
  store i8 0, ptr %_4, align 1, !dbg !1246
  ret void, !dbg !1247
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN70_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h968748e7f4e0c3f1E"(ptr align 8 %self) unnamed_addr #1 !dbg !1248 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1255, metadata !DIExpression()), !dbg !1256
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1257, metadata !DIExpression()), !dbg !1263
  %0 = load ptr, ptr %self.dbg.spill, align 8, !nonnull !23, !align !390, !noundef !23
  store ptr %0, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1265, metadata !DIExpression()), !dbg !1271
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill1, metadata !1273, metadata !DIExpression()), !dbg !1276
  %self2 = load ptr, ptr %self, align 8, !dbg !1278, !nonnull !23, !noundef !23
  store ptr %self2, ptr %self.dbg.spill3, align 8, !dbg !1278
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !1273, metadata !DIExpression()), !dbg !1276
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !1279, metadata !DIExpression()), !dbg !1282
  store ptr %self2, ptr %data.dbg.spill, align 8, !dbg !1284
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !1285, metadata !DIExpression()), !dbg !1291
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !1293, metadata !DIExpression()), !dbg !1300
  %1 = getelementptr inbounds %"alloc::vec::Vec<u8>", ptr %self, i32 0, i32 1, !dbg !1302
  %len = load i64, ptr %1, align 8, !dbg !1302, !noundef !23
  store i64 %len, ptr %len.dbg.spill, align 8, !dbg !1302
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !1290, metadata !DIExpression()), !dbg !1303
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !1304, metadata !DIExpression()), !dbg !1312
  store ptr %self2, ptr %data_address.dbg.spill, align 8, !dbg !1314
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill, metadata !1311, metadata !DIExpression()), !dbg !1315
  store ptr %self2, ptr %_10, align 8, !dbg !1316
  %2 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 1, !dbg !1316
  store i64 %len, ptr %2, align 8, !dbg !1316
  %3 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 0, !dbg !1317
  %4 = load ptr, ptr %3, align 8, !dbg !1317, !noundef !23
  %5 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 1, !dbg !1317
  %6 = load i64, ptr %5, align 8, !dbg !1317, !noundef !23
  %7 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 0, !dbg !1317
  store ptr %4, ptr %7, align 8, !dbg !1317
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 1, !dbg !1317
  store i64 %6, ptr %8, align 8, !dbg !1317
  %9 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 0, !dbg !1317
  %_2.0 = load ptr, ptr %9, align 8, !dbg !1317, !noundef !23
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 1, !dbg !1317
  %_2.1 = load i64, ptr %10, align 8, !dbg !1317, !noundef !23
  ret void, !dbg !1318
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hbfb7fbef7908cc7fE"(ptr align 8 %self) unnamed_addr #2 !dbg !1319 {
start:
  %ptr.dbg.spill6 = alloca ptr, align 8
  %ptr.dbg.spill5 = alloca ptr, align 8
  %ptr.dbg.spill4 = alloca ptr, align 8
  %align.dbg.spill = alloca i64, align 8
  %size.dbg.spill = alloca i64, align 8
  %0 = alloca i64, align 8
  %1 = alloca i64, align 8
  %t.dbg.spill = alloca { ptr, i64 }, align 8
  %ptr.dbg.spill3 = alloca { ptr, i64 }, align 8
  %ptr.dbg.spill = alloca %"core::marker::PhantomData<[u8]>", align 1
  %unique.dbg.spill = alloca %"core::marker::PhantomData<u8>", align 1
  %self.dbg.spill2 = alloca %"core::marker::PhantomData<u8>", align 1
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  %unique = alloca ptr, align 8
  %self1 = alloca ptr, align 8
  %_8 = alloca ptr, align 8
  %layout = alloca { i64, i64 }, align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1325, metadata !DIExpression()), !dbg !1330
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !1328, metadata !DIExpression()), !dbg !1331
  store ptr %layout, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1332, metadata !DIExpression()), !dbg !1335
  call void @llvm.dbg.declare(metadata ptr %self1, metadata !1337, metadata !DIExpression()), !dbg !1340
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1349, metadata !DIExpression()), !dbg !1352
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1354, metadata !DIExpression()), !dbg !1357
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1359, metadata !DIExpression()), !dbg !1362
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1354, metadata !DIExpression()), !dbg !1357
  call void @llvm.dbg.declare(metadata ptr %unique.dbg.spill, metadata !1349, metadata !DIExpression()), !dbg !1352
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1326, metadata !DIExpression()), !dbg !1364
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1365, metadata !DIExpression()), !dbg !1368
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1347, metadata !DIExpression()), !dbg !1370
  %2 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 0, !dbg !1371
  %ptr.0 = load ptr, ptr %2, align 8, !dbg !1371, !nonnull !23, !noundef !23
  %3 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !1371
  %ptr.1 = load i64, ptr %3, align 8, !dbg !1371, !noundef !23
  %4 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill3, i32 0, i32 0, !dbg !1371
  store ptr %ptr.0, ptr %4, align 8, !dbg !1371
  %5 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill3, i32 0, i32 1, !dbg !1371
  store i64 %ptr.1, ptr %5, align 8, !dbg !1371
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1326, metadata !DIExpression()), !dbg !1364
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1365, metadata !DIExpression()), !dbg !1368
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1372, metadata !DIExpression()), !dbg !1375
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1347, metadata !DIExpression()), !dbg !1370
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1377, metadata !DIExpression()), !dbg !1383
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1385, metadata !DIExpression()), !dbg !1388
  %6 = getelementptr inbounds { ptr, i64 }, ptr %t.dbg.spill, i32 0, i32 0, !dbg !1390
  store ptr %ptr.0, ptr %6, align 8, !dbg !1390
  %7 = getelementptr inbounds { ptr, i64 }, ptr %t.dbg.spill, i32 0, i32 1, !dbg !1390
  store i64 %ptr.1, ptr %7, align 8, !dbg !1390
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1391, metadata !DIExpression()), !dbg !1400
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1402, metadata !DIExpression()), !dbg !1407
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1409, metadata !DIExpression()), !dbg !1412
  %8 = mul nsw i64 %ptr.1, 1, !dbg !1414
  store i64 %8, ptr %1, align 8, !dbg !1414
  %_10 = load i64, ptr %1, align 8, !dbg !1414, !noundef !23
  %9 = mul nsw i64 %ptr.1, 1, !dbg !1415
  store i64 1, ptr %0, align 8, !dbg !1415
  %_11 = load i64, ptr %0, align 8, !dbg !1415, !noundef !23
  store i64 %_10, ptr %size.dbg.spill, align 8, !dbg !1416
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1397, metadata !DIExpression()), !dbg !1417
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1418, metadata !DIExpression()), !dbg !1422
  store i64 %_11, ptr %align.dbg.spill, align 8, !dbg !1416
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1399, metadata !DIExpression()), !dbg !1424
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1421, metadata !DIExpression()), !dbg !1425
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1426, metadata !DIExpression()), !dbg !1429
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1431, metadata !DIExpression()), !dbg !1435
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1438, metadata !DIExpression()), !dbg !1442
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1444, metadata !DIExpression()), !dbg !1448
  %10 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1450
  store i64 %_10, ptr %10, align 8, !dbg !1450
  store i64 %_11, ptr %layout, align 8, !dbg !1450
  %11 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1451
  %_5 = load i64, ptr %11, align 8, !dbg !1451, !noundef !23
  %12 = icmp eq i64 %_5, 0, !dbg !1452
  br i1 %12, label %bb3, label %bb1, !dbg !1452

bb3:                                              ; preds = %start
  br label %bb4, !dbg !1453

bb1:                                              ; preds = %start
  store ptr %ptr.0, ptr %ptr.dbg.spill4, align 8, !dbg !1454
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1455, metadata !DIExpression()), !dbg !1458
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1460, metadata !DIExpression()), !dbg !1464
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1467, metadata !DIExpression()), !dbg !1470
  store ptr %ptr.0, ptr %self1, align 8, !dbg !1472
  %_22 = load ptr, ptr %self1, align 8, !dbg !1473, !noundef !23
  store ptr %_22, ptr %ptr.dbg.spill5, align 8, !dbg !1473
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1474, metadata !DIExpression()), !dbg !1477
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1479, metadata !DIExpression()), !dbg !1482
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1484, metadata !DIExpression()), !dbg !1488
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1491, metadata !DIExpression()), !dbg !1494
  store ptr %_22, ptr %unique, align 8, !dbg !1496
  %_27 = load ptr, ptr %unique, align 8, !dbg !1497, !noundef !23
  store ptr %_27, ptr %ptr.dbg.spill6, align 8, !dbg !1497
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1498, metadata !DIExpression()), !dbg !1501
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1503, metadata !DIExpression()), !dbg !1507
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1510, metadata !DIExpression()), !dbg !1513
  store ptr %_27, ptr %_8, align 8, !dbg !1515
  %13 = load ptr, ptr %_8, align 8, !dbg !1516, !nonnull !23, !noundef !23
  %14 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !1516
  %15 = load i64, ptr %14, align 8, !dbg !1516, !range !1101, !noundef !23
  %16 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1516
  %17 = load i64, ptr %16, align 8, !dbg !1516, !noundef !23
  call void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17hf384dc7f509f30feE"(ptr align 1 %self, ptr %13, i64 %15, i64 %17), !dbg !1516
  br label %bb4, !dbg !1453

bb4:                                              ; preds = %bb1, %bb3
  ret void, !dbg !1517
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN77_$LT$alloc..raw_vec..RawVec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hc86e45256738b0a2E"(ptr align 8 %self) unnamed_addr #1 !dbg !1518 {
start:
  %layout.dbg.spill = alloca { i64, i64 }, align 8
  %ptr.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  %_2 = alloca %"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1524, metadata !DIExpression()), !dbg !1528
  call void @"_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17h91a4d744d98f4470E"(ptr sret(%"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>") align 8 %_2, ptr align 8 %self), !dbg !1529
  %0 = getelementptr inbounds %"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", ptr %_2, i32 0, i32 1, !dbg !1530
  %1 = load i64, ptr %0, align 8, !dbg !1530, !range !1531, !noundef !23
  %2 = icmp eq i64 %1, 0, !dbg !1530
  %_4 = select i1 %2, i64 0, i64 1, !dbg !1530
  %3 = icmp eq i64 %_4, 1, !dbg !1530
  br i1 %3, label %bb2, label %bb4, !dbg !1530

bb2:                                              ; preds = %start
  %ptr = load ptr, ptr %_2, align 8, !dbg !1532, !nonnull !23, !noundef !23
  store ptr %ptr, ptr %ptr.dbg.spill, align 8, !dbg !1532
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1525, metadata !DIExpression()), !dbg !1532
  %4 = getelementptr inbounds { ptr, { i64, i64 } }, ptr %_2, i32 0, i32 1, !dbg !1533
  %5 = getelementptr inbounds { i64, i64 }, ptr %4, i32 0, i32 0, !dbg !1533
  %layout.0 = load i64, ptr %5, align 8, !dbg !1533, !range !1101, !noundef !23
  %6 = getelementptr inbounds { i64, i64 }, ptr %4, i32 0, i32 1, !dbg !1533
  %layout.1 = load i64, ptr %6, align 8, !dbg !1533, !noundef !23
  %7 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0, !dbg !1533
  store i64 %layout.0, ptr %7, align 8, !dbg !1533
  %8 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1, !dbg !1533
  store i64 %layout.1, ptr %8, align 8, !dbg !1533
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !1527, metadata !DIExpression()), !dbg !1533
  call void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17hf384dc7f509f30feE"(ptr align 1 %self, ptr %ptr, i64 %layout.0, i64 %layout.1), !dbg !1534
  br label %bb4, !dbg !1535

bb4:                                              ; preds = %bb2, %start
  ret void, !dbg !1536
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN16if_else_cf_cargo4main17h6cf670f1176ccb64E() unnamed_addr #1 personality ptr @rust_eh_personality !dbg !1537 {
start:
  %f.dbg.spill.i2 = alloca ptr, align 8
  %x.dbg.spill.i3 = alloca ptr, align 8
  %_0.i4 = alloca { ptr, ptr }, align 8
  %f.dbg.spill.i = alloca ptr, align 8
  %x.dbg.spill.i = alloca ptr, align 8
  %_0.i = alloca { ptr, ptr }, align 8
  %ptr.dbg.spill = alloca ptr, align 8
  %0 = alloca { ptr, i32 }, align 8
  %c_string.dbg.spill = alloca { ptr, i64 }, align 8
  %_44 = alloca i8, align 1
  %_33 = alloca [1 x { ptr, ptr }], align 8
  %_29 = alloca %"core::fmt::Arguments<'_>", align 8
  %_27 = alloca %"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>", align 8
  %c_str = alloca { ptr, i64 }, align 8
  %_24 = alloca %"core::fmt::Arguments<'_>", align 8
  %_20 = alloca [1 x { ptr, ptr }], align 8
  %_16 = alloca %"core::fmt::Arguments<'_>", align 8
  %_13 = alloca { ptr, i64 }, align 8
  %_11 = alloca %"core::fmt::Arguments<'_>", align 8
  %ptr = alloca ptr, align 8
  %_4 = alloca %"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>", align 8
  %b.dbg.spill = alloca i32, align 4
  %a.dbg.spill = alloca i32, align 4
  store i32 4, ptr %a.dbg.spill, align 4, !dbg !1553
  call void @llvm.dbg.declare(metadata ptr %a.dbg.spill, metadata !1541, metadata !DIExpression()), !dbg !1553
  store i32 10, ptr %b.dbg.spill, align 4, !dbg !1554
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1543, metadata !DIExpression()), !dbg !1554
  call void @llvm.dbg.declare(metadata ptr %ptr, metadata !1547, metadata !DIExpression()), !dbg !1555
  call void @llvm.dbg.declare(metadata ptr %c_str, metadata !1549, metadata !DIExpression()), !dbg !1556
  store i8 0, ptr %_44, align 1, !dbg !1557
  call void @_ZN5alloc3ffi5c_str7CString3new17h8ebd917ae9f9f2a3E(ptr sret(%"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>") align 8 %_4, ptr align 1 @alloc_f1bd28b6c646ffbc18adf8c0650c1aa1, i64 4), !dbg !1558
  %1 = call { ptr, i64 } @"_ZN4core6result19Result$LT$T$C$E$GT$6unwrap17hf36475788c27d391E"(ptr align 8 %_4, ptr align 8 @alloc_705a7e78f9cc9882d5d8e7e3818e1222), !dbg !1558
  %c_string.0 = extractvalue { ptr, i64 } %1, 0, !dbg !1558
  %c_string.1 = extractvalue { ptr, i64 } %1, 1, !dbg !1558
  %2 = getelementptr inbounds { ptr, i64 }, ptr %c_string.dbg.spill, i32 0, i32 0, !dbg !1558
  store ptr %c_string.0, ptr %2, align 8, !dbg !1558
  %3 = getelementptr inbounds { ptr, i64 }, ptr %c_string.dbg.spill, i32 0, i32 1, !dbg !1558
  store i64 %c_string.1, ptr %3, align 8, !dbg !1558
  call void @llvm.dbg.declare(metadata ptr %c_string.dbg.spill, metadata !1545, metadata !DIExpression()), !dbg !1559
  %4 = call ptr @_ZN5alloc3ffi5c_str7CString8into_raw17h47559ce716c82b94E(ptr align 1 %c_string.0, i64 %c_string.1), !dbg !1560
  store ptr %4, ptr %ptr, align 8, !dbg !1560
  %_8 = load ptr, ptr %ptr, align 8, !dbg !1561, !noundef !23
  call void @print_and(ptr %_8), !dbg !1562
  br i1 false, label %bb5, label %bb12, !dbg !1563

bb12:                                             ; preds = %start
  call void @_ZN4core3fmt9Arguments9new_const17h07e09c9dfb2bd106E(ptr sret(%"core::fmt::Arguments<'_>") align 8 %_24, ptr align 8 @alloc_fb3776f5b50be14baca51035ff7f57b9, i64 1), !dbg !1564
  call void @_ZN3std2io5stdio6_print17hf964adb1e4cac88cE(ptr align 8 %_24), !dbg !1564
  br label %bb14, !dbg !1564

bb5:                                              ; preds = %start
  call void @_ZN4core3fmt9Arguments9new_const17h07e09c9dfb2bd106E(ptr sret(%"core::fmt::Arguments<'_>") align 8 %_11, ptr align 8 @alloc_daee46c3ab4dc103793d6b90d33965a8, i64 1), !dbg !1565
  call void @_ZN3std2io5stdio6_print17hf964adb1e4cac88cE(ptr align 8 %_11), !dbg !1565
  %_14 = load ptr, ptr %ptr, align 8, !dbg !1566, !noundef !23
  %5 = call { ptr, i64 } @_ZN5alloc3ffi5c_str7CString8from_raw17h4ea09e1ddaab47f4E(ptr %_14), !dbg !1567
  store { ptr, i64 } %5, ptr %_13, align 8, !dbg !1567
  call void @"_ZN4core3ptr47drop_in_place$LT$alloc..ffi..c_str..CString$GT$17h037bd4a0c3dbdc0eE"(ptr align 8 %_13), !dbg !1568
  store ptr %ptr, ptr %x.dbg.spill.i3, align 8
  call void @llvm.dbg.declare(metadata ptr %x.dbg.spill.i3, metadata !1569, metadata !DIExpression()), !dbg !1578
  call void @llvm.dbg.declare(metadata ptr %x.dbg.spill.i3, metadata !1580, metadata !DIExpression()), !dbg !1588
  store ptr @"_ZN50_$LT$$BP$mut$u20$T$u20$as$u20$core..fmt..Debug$GT$3fmt17h4f763b99589743a5E", ptr %f.dbg.spill.i2, align 8, !dbg !1590
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill.i2, metadata !1587, metadata !DIExpression()), !dbg !1591
  store ptr %ptr, ptr %_0.i4, align 8, !dbg !1592
  %6 = getelementptr inbounds { ptr, ptr }, ptr %_0.i4, i32 0, i32 1, !dbg !1592
  store ptr @"_ZN50_$LT$$BP$mut$u20$T$u20$as$u20$core..fmt..Debug$GT$3fmt17h4f763b99589743a5E", ptr %6, align 8, !dbg !1592
  %7 = load ptr, ptr %_0.i4, align 8, !dbg !1593, !nonnull !23, !align !544, !noundef !23
  %8 = getelementptr inbounds { ptr, ptr }, ptr %_0.i4, i32 0, i32 1, !dbg !1593
  %9 = load ptr, ptr %8, align 8, !dbg !1593, !nonnull !23, !noundef !23
  %10 = insertvalue { ptr, ptr } poison, ptr %7, 0, !dbg !1593
  %11 = insertvalue { ptr, ptr } %10, ptr %9, 1, !dbg !1593
  %_21.0 = extractvalue { ptr, ptr } %11, 0, !dbg !1594
  %_21.1 = extractvalue { ptr, ptr } %11, 1, !dbg !1594
  %12 = getelementptr inbounds [1 x { ptr, ptr }], ptr %_20, i64 0, i64 0, !dbg !1594
  %13 = getelementptr inbounds { ptr, ptr }, ptr %12, i32 0, i32 0, !dbg !1594
  store ptr %_21.0, ptr %13, align 8, !dbg !1594
  %14 = getelementptr inbounds { ptr, ptr }, ptr %12, i32 0, i32 1, !dbg !1594
  store ptr %_21.1, ptr %14, align 8, !dbg !1594
  call void @_ZN4core3fmt9Arguments6new_v117h3751894bb96f269bE(ptr sret(%"core::fmt::Arguments<'_>") align 8 %_16, ptr align 8 @alloc_b01b7c051c67c5eebf1310a07393a8fc, i64 2, ptr align 8 %_20, i64 1), !dbg !1594
  call void @_ZN3std2io5stdio6_print17hf964adb1e4cac88cE(ptr align 8 %_16), !dbg !1594
  br label %bb14, !dbg !1594

bb14:                                             ; preds = %bb5, %bb12
  call void @_ZN5alloc3ffi5c_str7CString3new17h8ebd917ae9f9f2a3E(ptr sret(%"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>") align 8 %_27, ptr align 1 @alloc_05021b025b21e06d9b7c39813cc2bb38, i64 7), !dbg !1595
  %15 = call { ptr, i64 } @"_ZN4core6result19Result$LT$T$C$E$GT$6unwrap17hf36475788c27d391E"(ptr align 8 %_27, ptr align 8 @alloc_a4059fc513ca2f96d2f13a6201978850), !dbg !1595
  store { ptr, i64 } %15, ptr %c_str, align 8, !dbg !1595
  store i8 1, ptr %_44, align 1, !dbg !1596
  store ptr %c_str, ptr %x.dbg.spill.i, align 8
  call void @llvm.dbg.declare(metadata ptr %x.dbg.spill.i, metadata !1597, metadata !DIExpression()), !dbg !1603
  call void @llvm.dbg.declare(metadata ptr %x.dbg.spill.i, metadata !1605, metadata !DIExpression()), !dbg !1615
  store ptr @"_ZN63_$LT$alloc..ffi..c_str..CString$u20$as$u20$core..fmt..Debug$GT$3fmt17h2c84f250b8948ae6E", ptr %f.dbg.spill.i, align 8, !dbg !1617
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill.i, metadata !1614, metadata !DIExpression()), !dbg !1618
  store ptr %c_str, ptr %_0.i, align 8, !dbg !1619
  %16 = getelementptr inbounds { ptr, ptr }, ptr %_0.i, i32 0, i32 1, !dbg !1619
  store ptr @"_ZN63_$LT$alloc..ffi..c_str..CString$u20$as$u20$core..fmt..Debug$GT$3fmt17h2c84f250b8948ae6E", ptr %16, align 8, !dbg !1619
  %17 = load ptr, ptr %_0.i, align 8, !dbg !1620, !nonnull !23, !align !544, !noundef !23
  %18 = getelementptr inbounds { ptr, ptr }, ptr %_0.i, i32 0, i32 1, !dbg !1620
  %19 = load ptr, ptr %18, align 8, !dbg !1620, !nonnull !23, !noundef !23
  %20 = insertvalue { ptr, ptr } poison, ptr %17, 0, !dbg !1620
  %21 = insertvalue { ptr, ptr } %20, ptr %19, 1, !dbg !1620
  br label %bb17, !dbg !1620

bb24:                                             ; preds = %cleanup
  %22 = load i8, ptr %_44, align 1, !dbg !1621, !range !387, !noundef !23
  %23 = trunc i8 %22 to i1, !dbg !1621
  br i1 %23, label %bb23, label %bb22, !dbg !1621

cleanup:                                          ; preds = %bb20, %bb19, %bb18, %bb17
  %24 = landingpad { ptr, i32 }
          cleanup
  %25 = extractvalue { ptr, i32 } %24, 0
  %26 = extractvalue { ptr, i32 } %24, 1
  %27 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 0
  store ptr %25, ptr %27, align 8
  %28 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1
  store i32 %26, ptr %28, align 8
  br label %bb24

bb17:                                             ; preds = %bb14
  %_34.0 = extractvalue { ptr, ptr } %21, 0, !dbg !1622
  %_34.1 = extractvalue { ptr, ptr } %21, 1, !dbg !1622
  %29 = getelementptr inbounds [1 x { ptr, ptr }], ptr %_33, i64 0, i64 0, !dbg !1622
  %30 = getelementptr inbounds { ptr, ptr }, ptr %29, i32 0, i32 0, !dbg !1622
  store ptr %_34.0, ptr %30, align 8, !dbg !1622
  %31 = getelementptr inbounds { ptr, ptr }, ptr %29, i32 0, i32 1, !dbg !1622
  store ptr %_34.1, ptr %31, align 8, !dbg !1622
  invoke void @_ZN4core3fmt9Arguments6new_v117h3751894bb96f269bE(ptr sret(%"core::fmt::Arguments<'_>") align 8 %_29, ptr align 8 @alloc_eca54c0c6cefca9abaa0946176168eaf, i64 2, ptr align 8 %_33, i64 1)
          to label %bb18 unwind label %cleanup, !dbg !1622

bb18:                                             ; preds = %bb17
  invoke void @_ZN3std2io5stdio6_print17hf964adb1e4cac88cE(ptr align 8 %_29)
          to label %bb19 unwind label %cleanup, !dbg !1622

bb19:                                             ; preds = %bb18
  store i8 0, ptr %_44, align 1, !dbg !1623
  %32 = getelementptr inbounds { ptr, i64 }, ptr %c_str, i32 0, i32 0, !dbg !1623
  %_37.0 = load ptr, ptr %32, align 8, !dbg !1623, !nonnull !23, !align !544, !noundef !23
  %33 = getelementptr inbounds { ptr, i64 }, ptr %c_str, i32 0, i32 1, !dbg !1623
  %_37.1 = load i64, ptr %33, align 8, !dbg !1623, !noundef !23
  %ptr1 = invoke ptr @_ZN5alloc3ffi5c_str7CString8into_raw17h47559ce716c82b94E(ptr align 1 %_37.0, i64 %_37.1)
          to label %bb20 unwind label %cleanup, !dbg !1623

bb20:                                             ; preds = %bb19
  store ptr %ptr1, ptr %ptr.dbg.spill, align 8, !dbg !1623
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1551, metadata !DIExpression()), !dbg !1624
  invoke void @print(ptr %ptr1)
          to label %bb21 unwind label %cleanup, !dbg !1625

bb21:                                             ; preds = %bb20
  store i8 0, ptr %_44, align 1, !dbg !1621
  ret void, !dbg !1626

bb22:                                             ; preds = %bb23, %bb24
  %34 = load ptr, ptr %0, align 8, !dbg !1627, !noundef !23
  %35 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !1627
  %36 = load i32, ptr %35, align 8, !dbg !1627, !noundef !23
  %37 = insertvalue { ptr, i32 } poison, ptr %34, 0, !dbg !1627
  %38 = insertvalue { ptr, i32 } %37, i32 %36, 1, !dbg !1627
  resume { ptr, i32 } %38, !dbg !1627

bb23:                                             ; preds = %bb24
  invoke void @"_ZN4core3ptr47drop_in_place$LT$alloc..ffi..c_str..CString$GT$17h037bd4a0c3dbdc0eE"(ptr align 8 %c_str) #11
          to label %bb22 unwind label %terminate, !dbg !1621

terminate:                                        ; preds = %bb23
  %39 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %40 = extractvalue { ptr, i32 } %39, 0
  %41 = extractvalue { ptr, i32 } %39, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #12, !dbg !1627
  unreachable, !dbg !1627
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #3

; Function Attrs: nonlazybind uwtable
declare i64 @_ZN3std2rt19lang_start_internal17h7a7eedd630d50e0eE(ptr align 1, ptr align 8, i64, ptr, i8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN63_$LT$alloc..ffi..c_str..CString$u20$as$u20$core..fmt..Debug$GT$3fmt17h2c84f250b8948ae6E"(ptr align 8, ptr align 8) unnamed_addr #1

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
declare zeroext i1 @_ZN4core3fmt17pointer_fmt_inner17h7d9d7eca40014dcfE(i64, ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare void @"_ZN72_$LT$$RF$str$u20$as$u20$alloc..ffi..c_str..CString..new..SpecNewImpl$GT$13spec_new_impl17h881cfc9fee206543E"(ptr sret(%"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>") align 8, ptr align 1, i64) unnamed_addr #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite)
declare void @llvm.assume(i1 noundef) #7

; Function Attrs: nounwind nonlazybind allockind("free") uwtable
declare void @__rust_dealloc(ptr allocptr, i64, i64) unnamed_addr #8

; Function Attrs: nonlazybind uwtable
declare void @print_and(ptr) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare void @_ZN3std2io5stdio6_print17hf964adb1e4cac88cE(ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare { ptr, i64 } @_ZN5alloc3ffi5c_str7CString8from_raw17h4ea09e1ddaab47f4E(ptr) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare void @print(ptr) unnamed_addr #1

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #9 {
top:
  %2 = load volatile i8, ptr @__rustc_debug_gdb_scripts_section__, align 1
  %3 = sext i32 %0 to i64
  %4 = call i64 @_ZN3std2rt10lang_start17hbdb00bba5a3ca891E(ptr @_ZN16if_else_cf_cargo4main17h6cf670f1176ccb64E, i64 %3, ptr %1, i8 0)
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
!78 = !DIFile(filename: "src/main.rs/@/4jh7x4n9ad7mxije", directory: "/tmp/project")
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
!157 = distinct !DISubprogram(name: "__rust_begin_short_backtrace<fn(), ()>", linkageName: "_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h1de195d9c69f7c40E", scope: !159, file: !158, line: 131, type: !161, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !167, retainedNodes: !163)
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
!171 = distinct !DISubprogram(name: "black_box<()>", linkageName: "_ZN4core4hint9black_box17he7e569455d8698d5E", scope: !173, file: !172, line: 292, type: !174, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !177, retainedNodes: !176)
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
!184 = !{i32 2501156}
!185 = !DILocation(line: 141, column: 2, scope: !157)
!186 = distinct !DISubprogram(name: "lang_start<()>", linkageName: "_ZN3std2rt10lang_start17hbdb00bba5a3ca891E", scope: !16, file: !187, line: 159, type: !188, scopeLine: 159, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !177, retainedNodes: !192)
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
!208 = distinct !DISubprogram(name: "{closure#0}<()>", linkageName: "_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hee47609aa331f99bE", scope: !15, file: !187, line: 166, type: !209, scopeLine: 166, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !177, retainedNodes: !213)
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
!219 = distinct !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217hf8c9ec8be2ac9a03E", scope: !221, file: !220, line: 1888, type: !232, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !234, retainedNodes: !235)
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
!234 = !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217hf8c9ec8be2ac9a03E", scope: !221, file: !220, line: 1888, type: !232, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!235 = !{!218}
!236 = !DILocation(line: 1888, column: 19, scope: !219, inlinedAt: !237)
!237 = !DILocation(line: 166, column: 92, scope: !208)
!238 = !DILocalVariable(name: "self", scope: !239, file: !240, line: 593, type: !246, align: 8)
!239 = distinct !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217h63e47e4f1ce8d276E", scope: !225, file: !240, line: 593, type: !241, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !244, retainedNodes: !245)
!240 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys/unix/process/process_common.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc99ea2d03ef7296b61bb7763bd7a561")
!241 = !DISubroutineType(types: !242)
!242 = !{!211, !243}
!243 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::sys::unix::process::process_common::ExitCode", baseType: !225, size: 64, align: 64, dwarfAddressSpace: 0)
!244 = !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217h63e47e4f1ce8d276E", scope: !225, file: !240, line: 593, type: !241, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!245 = !{!238}
!246 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::sys::unix::process::process_common::ExitCode", baseType: !225, size: 64, align: 64, dwarfAddressSpace: 0)
!247 = !DILocation(line: 593, column: 19, scope: !239, inlinedAt: !248)
!248 = !DILocation(line: 1889, column: 16, scope: !219, inlinedAt: !237)
!249 = !DILocation(line: 594, column: 9, scope: !239, inlinedAt: !248)
!250 = !DILocation(line: 166, column: 100, scope: !208)
!251 = distinct !DISubprogram(name: "new_v1", linkageName: "_ZN4core3fmt9Arguments6new_v117h3751894bb96f269bE", scope: !253, file: !252, line: 307, type: !376, scopeLine: 307, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !378, retainedNodes: !379)
!252 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/fmt/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "1a732c99c57cb2d76a548fb6f43c5e00")
!253 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Arguments", scope: !82, file: !2, size: 384, align: 64, elements: !254, templateParams: !23, identifier: "97b9a7f61519717934f2a78eac135a00")
!254 = !{!255, !266, !311}
!255 = !DIDerivedType(tag: DW_TAG_member, name: "pieces", scope: !253, file: !2, baseType: !256, size: 128, align: 64)
!256 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[&str]", file: !2, size: 128, align: 64, elements: !257, templateParams: !23, identifier: "d76b83877ddcb5cca61caf6bdca727ac")
!257 = !{!258, !265}
!258 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !256, file: !2, baseType: !259, size: 64, align: 64)
!259 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !260, size: 64, align: 64, dwarfAddressSpace: 0)
!260 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&str", file: !2, size: 128, align: 64, elements: !261, templateParams: !23, identifier: "857c99401054bcaa39f98e6e0c6d74b")
!261 = !{!262, !264}
!262 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !260, file: !2, baseType: !263, size: 64, align: 64)
!263 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !58, size: 64, align: 64, dwarfAddressSpace: 0)
!264 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !260, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!265 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !256, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!266 = !DIDerivedType(tag: DW_TAG_member, name: "fmt", scope: !253, file: !2, baseType: !267, size: 128, align: 64, offset: 256)
!267 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<&[core::fmt::rt::Placeholder]>", scope: !268, file: !2, size: 128, align: 64, elements: !269, templateParams: !23, identifier: "e8e6609f47c1871a21c322ffde95a37")
!268 = !DINamespace(name: "option", scope: !50)
!269 = !{!270}
!270 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !267, file: !2, size: 128, align: 64, elements: !271, templateParams: !23, identifier: "37b3b7146198c84b29d3a1b4abdd20a2", discriminator: !310)
!271 = !{!272, !306}
!272 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !270, file: !2, baseType: !273, size: 128, align: 64, extraData: i128 0)
!273 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !267, file: !2, size: 128, align: 64, elements: !23, templateParams: !274, identifier: "af362d272fbf41cd531991b2065d863d")
!274 = !{!275}
!275 = !DITemplateTypeParameter(name: "T", type: !276)
!276 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[core::fmt::rt::Placeholder]", file: !2, size: 128, align: 64, elements: !277, templateParams: !23, identifier: "47fdf0c9a6c2dc8fccd0ffdf39b17f7f")
!277 = !{!278, !305}
!278 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !276, file: !2, baseType: !279, size: 64, align: 64)
!279 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !280, size: 64, align: 64, dwarfAddressSpace: 0)
!280 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Placeholder", scope: !81, file: !2, size: 448, align: 64, elements: !281, templateParams: !23, identifier: "f9e912545d29dfae6e1488e45c7f9b5f")
!281 = !{!282, !283, !285, !286, !288, !304}
!282 = !DIDerivedType(tag: DW_TAG_member, name: "position", scope: !280, file: !2, baseType: !9, size: 64, align: 64, offset: 256)
!283 = !DIDerivedType(tag: DW_TAG_member, name: "fill", scope: !280, file: !2, baseType: !284, size: 32, align: 32, offset: 320)
!284 = !DIBasicType(name: "char", size: 32, encoding: DW_ATE_UTF)
!285 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !280, file: !2, baseType: !80, size: 8, align: 8, offset: 384)
!286 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !280, file: !2, baseType: !287, size: 32, align: 32, offset: 352)
!287 = !DIBasicType(name: "u32", size: 32, encoding: DW_ATE_unsigned)
!288 = !DIDerivedType(tag: DW_TAG_member, name: "precision", scope: !280, file: !2, baseType: !289, size: 128, align: 64)
!289 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Count", scope: !81, file: !2, size: 128, align: 64, elements: !290, templateParams: !23, identifier: "3a9fb453b56e3f0161eaa2682fd5358")
!290 = !{!291}
!291 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !289, file: !2, size: 128, align: 64, elements: !292, templateParams: !23, identifier: "e94ed686e8e2b4d13253476cf17f01cf", discriminator: !303)
!292 = !{!293, !297, !301}
!293 = !DIDerivedType(tag: DW_TAG_member, name: "Is", scope: !291, file: !2, baseType: !294, size: 128, align: 64, extraData: i128 0)
!294 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Is", scope: !289, file: !2, size: 128, align: 64, elements: !295, templateParams: !23, identifier: "b7b8f5e9950d62d71f6841c76dc5d207")
!295 = !{!296}
!296 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !294, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!297 = !DIDerivedType(tag: DW_TAG_member, name: "Param", scope: !291, file: !2, baseType: !298, size: 128, align: 64, extraData: i128 1)
!298 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Param", scope: !289, file: !2, size: 128, align: 64, elements: !299, templateParams: !23, identifier: "72f32259ed65964d4422c58c671182e6")
!299 = !{!300}
!300 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !298, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!301 = !DIDerivedType(tag: DW_TAG_member, name: "Implied", scope: !291, file: !2, baseType: !302, size: 128, align: 64, extraData: i128 2)
!302 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Implied", scope: !289, file: !2, size: 128, align: 64, elements: !23, identifier: "9a8531e399a9185924d7ae905de3eaa5")
!303 = !DIDerivedType(tag: DW_TAG_member, scope: !289, file: !2, baseType: !90, size: 64, align: 64, flags: DIFlagArtificial)
!304 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !280, file: !2, baseType: !289, size: 128, align: 64, offset: 128)
!305 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !276, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!306 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !270, file: !2, baseType: !307, size: 128, align: 64)
!307 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !267, file: !2, size: 128, align: 64, elements: !308, templateParams: !274, identifier: "f7261d75e4e26656401509bb19c411a")
!308 = !{!309}
!309 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !307, file: !2, baseType: !276, size: 128, align: 64)
!310 = !DIDerivedType(tag: DW_TAG_member, scope: !267, file: !2, baseType: !90, size: 64, align: 64, flags: DIFlagArtificial)
!311 = !DIDerivedType(tag: DW_TAG_member, name: "args", scope: !253, file: !2, baseType: !312, size: 128, align: 64, offset: 128)
!312 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[core::fmt::rt::Argument]", file: !2, size: 128, align: 64, elements: !313, templateParams: !23, identifier: "bda6d359ceffb286718417715532258f")
!313 = !{!314, !375}
!314 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !312, file: !2, baseType: !315, size: 64, align: 64)
!315 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !316, size: 64, align: 64, dwarfAddressSpace: 0)
!316 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Argument", scope: !81, file: !2, size: 128, align: 64, elements: !317, templateParams: !23, identifier: "8d158269e4a7bd386dd968e9159c9787")
!317 = !{!318, !322}
!318 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !316, file: !2, baseType: !319, size: 64, align: 64)
!319 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::fmt::rt::{extern#0}::Opaque", baseType: !320, size: 64, align: 64, dwarfAddressSpace: 0)
!320 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Opaque", scope: !321, file: !2, align: 8, elements: !23, identifier: "8a9c2db0a12a902ebdcb0dbeb6c24f71")
!321 = !DINamespace(name: "{extern#0}", scope: !81)
!322 = !DIDerivedType(tag: DW_TAG_member, name: "formatter", scope: !316, file: !2, baseType: !323, size: 64, align: 64, offset: 64)
!323 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "fn(&core::fmt::rt::{extern#0}::Opaque, &mut core::fmt::Formatter) -> core::result::Result<(), core::fmt::Error>", baseType: !324, size: 64, align: 64, dwarfAddressSpace: 0)
!324 = !DISubroutineType(types: !325)
!325 = !{!326, !319, !343}
!326 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<(), core::fmt::Error>", scope: !327, file: !2, size: 8, align: 8, elements: !328, templateParams: !23, identifier: "c16cd1ddb2cfd6554219dea51577a2e8")
!327 = !DINamespace(name: "result", scope: !50)
!328 = !{!329}
!329 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !326, file: !2, size: 8, align: 8, elements: !330, templateParams: !23, identifier: "a4ecf398778c2e848e3c1220a4a76b61", discriminator: !342)
!330 = !{!331, !338}
!331 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !329, file: !2, baseType: !332, size: 8, align: 8, extraData: i128 0)
!332 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !326, file: !2, size: 8, align: 8, elements: !333, templateParams: !335, identifier: "3ffb1052c90972388064fd146e2f8322")
!333 = !{!334}
!334 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !332, file: !2, baseType: !7, align: 8, offset: 8)
!335 = !{!169, !336}
!336 = !DITemplateTypeParameter(name: "E", type: !337)
!337 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Error", scope: !82, file: !2, align: 8, elements: !23, identifier: "fabf462d593cb7323bab87c5ccae99e5")
!338 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !329, file: !2, baseType: !339, size: 8, align: 8, extraData: i128 1)
!339 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !326, file: !2, size: 8, align: 8, elements: !340, templateParams: !335, identifier: "31eded78ee8f6405b3f6b25230fcb7f2")
!340 = !{!341}
!341 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !339, file: !2, baseType: !337, align: 8, offset: 8)
!342 = !DIDerivedType(tag: DW_TAG_member, scope: !326, file: !2, baseType: !58, size: 8, align: 8, flags: DIFlagArtificial)
!343 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut core::fmt::Formatter", baseType: !344, size: 64, align: 64, dwarfAddressSpace: 0)
!344 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Formatter", scope: !82, file: !2, size: 512, align: 64, elements: !345, templateParams: !23, identifier: "24db6a957babfa7ad21e87b629d084b9")
!345 = !{!346, !347, !348, !349, !363, !364}
!346 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !344, file: !2, baseType: !287, size: 32, align: 32, offset: 416)
!347 = !DIDerivedType(tag: DW_TAG_member, name: "fill", scope: !344, file: !2, baseType: !284, size: 32, align: 32, offset: 384)
!348 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !344, file: !2, baseType: !80, size: 8, align: 8, offset: 448)
!349 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !344, file: !2, baseType: !350, size: 128, align: 64)
!350 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<usize>", scope: !268, file: !2, size: 128, align: 64, elements: !351, templateParams: !23, identifier: "373286e49741ea7212c919f559823729")
!351 = !{!352}
!352 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !350, file: !2, size: 128, align: 64, elements: !353, templateParams: !23, identifier: "27282f56e5ac35eac4208dca9d3e9750", discriminator: !362)
!353 = !{!354, !358}
!354 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !352, file: !2, baseType: !355, size: 128, align: 64, extraData: i128 0)
!355 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !350, file: !2, size: 128, align: 64, elements: !23, templateParams: !356, identifier: "940c2d1a2bf03f4fa2ded9c6cfa4dfdb")
!356 = !{!357}
!357 = !DITemplateTypeParameter(name: "T", type: !9)
!358 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !352, file: !2, baseType: !359, size: 128, align: 64, extraData: i128 1)
!359 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !350, file: !2, size: 128, align: 64, elements: !360, templateParams: !356, identifier: "2d2e55d78e19b5a1a3da181652619641")
!360 = !{!361}
!361 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !359, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!362 = !DIDerivedType(tag: DW_TAG_member, scope: !350, file: !2, baseType: !90, size: 64, align: 64, flags: DIFlagArtificial)
!363 = !DIDerivedType(tag: DW_TAG_member, name: "precision", scope: !344, file: !2, baseType: !350, size: 128, align: 64, offset: 128)
!364 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !344, file: !2, baseType: !365, size: 128, align: 64, offset: 256)
!365 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&mut dyn core::fmt::Write", file: !2, size: 128, align: 64, elements: !366, templateParams: !23, identifier: "2bb765ae47838f245a33dd12f32f1c80")
!366 = !{!367, !370}
!367 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !365, file: !2, baseType: !368, size: 64, align: 64)
!368 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !369, size: 64, align: 64, dwarfAddressSpace: 0)
!369 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "dyn core::fmt::Write", file: !2, align: 8, elements: !23, identifier: "14b68421bcc4d310326cdecd9e8b251b")
!370 = !DIDerivedType(tag: DW_TAG_member, name: "vtable", scope: !365, file: !2, baseType: !371, size: 64, align: 64, offset: 64)
!371 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&[usize; 3]", baseType: !372, size: 64, align: 64, dwarfAddressSpace: 0)
!372 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 192, align: 64, elements: !373)
!373 = !{!374}
!374 = !DISubrange(count: 3, lowerBound: 0)
!375 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !312, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!376 = !DISubroutineType(types: !377)
!377 = !{!253, !256, !312}
!378 = !DISubprogram(name: "new_v1", linkageName: "_ZN4core3fmt9Arguments6new_v117h3751894bb96f269bE", scope: !253, file: !252, line: 307, type: !376, scopeLine: 307, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!379 = !{!380, !381}
!380 = !DILocalVariable(name: "pieces", arg: 1, scope: !251, file: !252, line: 307, type: !256)
!381 = !DILocalVariable(name: "args", arg: 2, scope: !251, file: !252, line: 307, type: !312)
!382 = !DILocation(line: 307, column: 19, scope: !251)
!383 = !DILocation(line: 307, column: 47, scope: !251)
!384 = !DILocation(line: 308, column: 12, scope: !251)
!385 = !DILocation(line: 308, column: 56, scope: !251)
!386 = !DILocation(line: 308, column: 41, scope: !251)
!387 = !{i8 0, i8 2}
!388 = !DILocation(line: 311, column: 34, scope: !251)
!389 = !DILocation(line: 311, column: 9, scope: !251)
!390 = !{i64 8}
!391 = !DILocation(line: 312, column: 6, scope: !251)
!392 = !DILocation(line: 309, column: 20, scope: !251)
!393 = !DILocalVariable(name: "pieces", arg: 1, scope: !394, file: !252, line: 297, type: !256)
!394 = distinct !DISubprogram(name: "new_const", linkageName: "_ZN4core3fmt9Arguments9new_const17h07e09c9dfb2bd106E", scope: !253, file: !252, line: 297, type: !395, scopeLine: 297, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !397, retainedNodes: !398)
!395 = !DISubroutineType(types: !396)
!396 = !{!253, !256}
!397 = !DISubprogram(name: "new_const", linkageName: "_ZN4core3fmt9Arguments9new_const17h07e09c9dfb2bd106E", scope: !253, file: !252, line: 297, type: !395, scopeLine: 297, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!398 = !{!393}
!399 = !DILocation(line: 297, column: 28, scope: !394, inlinedAt: !400)
!400 = !DILocation(line: 61, column: 38, scope: !401)
!401 = !DILexicalBlockFile(scope: !251, file: !402, discriminator: 0)
!402 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/panic.rs", directory: "", checksumkind: CSK_MD5, checksum: "0e4b0a839cf76d301cd91e0b8d8296bd")
!403 = !DILocation(line: 301, column: 34, scope: !394, inlinedAt: !400)
!404 = !DILocation(line: 301, column: 9, scope: !394, inlinedAt: !400)
!405 = !DILocation(line: 309, column: 13, scope: !251)
!406 = distinct !DISubprogram(name: "new_const", linkageName: "_ZN4core3fmt9Arguments9new_const17h07e09c9dfb2bd106E", scope: !253, file: !252, line: 297, type: !395, scopeLine: 297, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !397, retainedNodes: !407)
!407 = !{!408}
!408 = !DILocalVariable(name: "pieces", arg: 1, scope: !406, file: !252, line: 297, type: !256)
!409 = !DILocation(line: 297, column: 28, scope: !406)
!410 = !DILocation(line: 298, column: 12, scope: !406)
!411 = !DILocation(line: 301, column: 34, scope: !406)
!412 = !DILocation(line: 301, column: 9, scope: !406)
!413 = !DILocation(line: 302, column: 6, scope: !406)
!414 = !DILocation(line: 299, column: 13, scope: !406)
!415 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h990b07af2e354a5dE", scope: !417, file: !416, line: 250, type: !420, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !426, retainedNodes: !423)
!416 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ops/function.rs", directory: "", checksumkind: CSK_MD5, checksum: "cfb73adf0f4bb6df3856d6eaf613e707")
!417 = !DINamespace(name: "FnOnce", scope: !418)
!418 = !DINamespace(name: "function", scope: !419)
!419 = !DINamespace(name: "ops", scope: !50)
!420 = !DISubroutineType(types: !421)
!421 = !{!211, !422}
!422 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::rt::lang_start::{closure_env#0}<()>", baseType: !14, size: 64, align: 64, dwarfAddressSpace: 0)
!423 = !{!424, !425}
!424 = !DILocalVariable(arg: 1, scope: !415, file: !416, line: 250, type: !422)
!425 = !DILocalVariable(arg: 2, scope: !415, file: !416, line: 250, type: !7)
!426 = !{!427, !428}
!427 = !DITemplateTypeParameter(name: "Self", type: !14)
!428 = !DITemplateTypeParameter(name: "Args", type: !7)
!429 = !DILocation(line: 250, column: 5, scope: !415)
!430 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17h586ae8345f13c735E", scope: !417, file: !416, line: 250, type: !431, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !426, retainedNodes: !433)
!431 = !DISubroutineType(types: !432)
!432 = !{!211, !14}
!433 = !{!434, !435}
!434 = !DILocalVariable(arg: 1, scope: !430, file: !416, line: 250, type: !14)
!435 = !DILocalVariable(arg: 2, scope: !430, file: !416, line: 250, type: !7)
!436 = !DILocation(line: 250, column: 5, scope: !430)
!437 = distinct !DISubprogram(name: "call_once<fn(), ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17h8761494b0ede5dcaE", scope: !417, file: !416, line: 250, type: !161, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !441, retainedNodes: !438)
!438 = !{!439, !440}
!439 = !DILocalVariable(arg: 1, scope: !437, file: !416, line: 250, type: !20)
!440 = !DILocalVariable(arg: 2, scope: !437, file: !416, line: 250, type: !7)
!441 = !{!442, !428}
!442 = !DITemplateTypeParameter(name: "Self", type: !20)
!443 = !DILocation(line: 250, column: 5, scope: !437)
!444 = distinct !DISubprogram(name: "drop_in_place<alloc::vec::Vec<u8, alloc::alloc::Global>>", linkageName: "_ZN4core3ptr46drop_in_place$LT$alloc..vec..Vec$LT$u8$GT$$GT$17hc07c25b17b6eeeeeE", scope: !49, file: !445, line: 497, type: !446, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !451, retainedNodes: !449)
!445 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "dfdd5a2e45dc68ca91fd8b633881a6d6")
!446 = !DISubroutineType(types: !447)
!447 = !{null, !448}
!448 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::vec::Vec<u8, alloc::alloc::Global>", baseType: !39, size: 64, align: 64, dwarfAddressSpace: 0)
!449 = !{!450}
!450 = !DILocalVariable(arg: 1, scope: !444, file: !445, line: 497, type: !448)
!451 = !{!452}
!452 = !DITemplateTypeParameter(name: "T", type: !39)
!453 = !DILocation(line: 497, column: 1, scope: !444)
!454 = distinct !DISubprogram(name: "drop_in_place<alloc::ffi::c_str::CString>", linkageName: "_ZN4core3ptr47drop_in_place$LT$alloc..ffi..c_str..CString$GT$17h037bd4a0c3dbdc0eE", scope: !49, file: !445, line: 497, type: !455, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !467, retainedNodes: !465)
!455 = !DISubroutineType(types: !456)
!456 = !{null, !457}
!457 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::ffi::c_str::CString", baseType: !458, size: 64, align: 64, dwarfAddressSpace: 0)
!458 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "CString", scope: !33, file: !2, size: 128, align: 64, elements: !459, templateParams: !23, identifier: "cdd80e7eb770fcff1808e197e04751a5")
!459 = !{!460}
!460 = !DIDerivedType(tag: DW_TAG_member, name: "inner", scope: !458, file: !2, baseType: !461, size: 128, align: 64)
!461 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "alloc::boxed::Box<[u8], alloc::alloc::Global>", file: !2, size: 128, align: 64, elements: !462, templateParams: !23, identifier: "2ca82ea3b1346c39e151701fe478544c")
!462 = !{!463, !464}
!463 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !461, file: !2, baseType: !263, size: 64, align: 64)
!464 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !461, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!465 = !{!466}
!466 = !DILocalVariable(arg: 1, scope: !454, file: !445, line: 497, type: !457)
!467 = !{!468}
!468 = !DITemplateTypeParameter(name: "T", type: !458)
!469 = !DILocation(line: 497, column: 1, scope: !454)
!470 = distinct !DISubprogram(name: "drop_in_place<alloc::ffi::c_str::NulError>", linkageName: "_ZN4core3ptr48drop_in_place$LT$alloc..ffi..c_str..NulError$GT$17h520474a2436d1f10E", scope: !49, file: !445, line: 497, type: !471, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !476, retainedNodes: !474)
!471 = !DISubroutineType(types: !472)
!472 = !{null, !473}
!473 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::ffi::c_str::NulError", baseType: !32, size: 64, align: 64, dwarfAddressSpace: 0)
!474 = !{!475}
!475 = !DILocalVariable(arg: 1, scope: !470, file: !445, line: 497, type: !473)
!476 = !{!477}
!477 = !DITemplateTypeParameter(name: "T", type: !32)
!478 = !DILocation(line: 497, column: 1, scope: !470)
!479 = distinct !DISubprogram(name: "drop_in_place<alloc::raw_vec::RawVec<u8, alloc::alloc::Global>>", linkageName: "_ZN4core3ptr53drop_in_place$LT$alloc..raw_vec..RawVec$LT$u8$GT$$GT$17h531cec0d4e74bbe4E", scope: !49, file: !445, line: 497, type: !480, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !485, retainedNodes: !483)
!480 = !DISubroutineType(types: !481)
!481 = !{null, !482}
!482 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::raw_vec::RawVec<u8, alloc::alloc::Global>", baseType: !43, size: 64, align: 64, dwarfAddressSpace: 0)
!483 = !{!484}
!484 = !DILocalVariable(arg: 1, scope: !479, file: !445, line: 497, type: !482)
!485 = !{!486}
!486 = !DITemplateTypeParameter(name: "T", type: !43)
!487 = !DILocation(line: 497, column: 1, scope: !479)
!488 = distinct !DISubprogram(name: "drop_in_place<alloc::boxed::Box<[u8], alloc::alloc::Global>>", linkageName: "_ZN4core3ptr58drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u5d$$GT$$GT$17h3b9ce23d4f91d2ebE", scope: !49, file: !445, line: 497, type: !489, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !494, retainedNodes: !492)
!489 = !DISubroutineType(types: !490)
!490 = !{null, !491}
!491 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::boxed::Box<[u8], alloc::alloc::Global>", baseType: !461, size: 64, align: 64, dwarfAddressSpace: 0)
!492 = !{!493}
!493 = !DILocalVariable(arg: 1, scope: !488, file: !445, line: 497, type: !491)
!494 = !{!495}
!495 = !DITemplateTypeParameter(name: "T", type: !461)
!496 = !DILocation(line: 497, column: 1, scope: !488)
!497 = distinct !DISubprogram(name: "drop_in_place<std::rt::lang_start::{closure_env#0}<()>>", linkageName: "_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h530cf7a83dc1efa6E", scope: !49, file: !445, line: 497, type: !498, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !502, retainedNodes: !500)
!498 = !DISubroutineType(types: !499)
!499 = !{null, !422}
!500 = !{!501}
!501 = !DILocalVariable(arg: 1, scope: !497, file: !445, line: 497, type: !422)
!502 = !{!503}
!503 = !DITemplateTypeParameter(name: "T", type: !14)
!504 = !DILocation(line: 497, column: 1, scope: !497)
!505 = distinct !DISubprogram(name: "unwrap<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>", linkageName: "_ZN4core6result19Result$LT$T$C$E$GT$6unwrap17hf36475788c27d391E", scope: !507, file: !506, line: 1070, type: !522, scopeLine: 1070, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !515, declaration: !532, retainedNodes: !533)
!506 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/result.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc5a60bd854808f064598d4193434956")
!507 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>", scope: !327, file: !2, size: 256, align: 64, elements: !508, templateParams: !23, identifier: "279c08265fe148cabcc7b3e64f0d8abd")
!508 = !{!509}
!509 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !507, file: !2, size: 256, align: 64, elements: !510, templateParams: !23, identifier: "f8f4a73ade9970f868299f66e8be0762", discriminator: !521)
!510 = !{!511, !517}
!511 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !509, file: !2, baseType: !512, size: 256, align: 64, extraData: i128 0)
!512 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !507, file: !2, size: 256, align: 64, elements: !513, templateParams: !515, identifier: "2a877efd991d226819b8faa0f7fe0501")
!513 = !{!514}
!514 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !512, file: !2, baseType: !458, size: 128, align: 64, offset: 64)
!515 = !{!468, !516}
!516 = !DITemplateTypeParameter(name: "E", type: !32)
!517 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !509, file: !2, baseType: !518, size: 256, align: 64)
!518 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !507, file: !2, size: 256, align: 64, elements: !519, templateParams: !515, identifier: "654d313ff24ca66f5f31aa631da7ede2")
!519 = !{!520}
!520 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !518, file: !2, baseType: !32, size: 256, align: 64)
!521 = !DIDerivedType(tag: DW_TAG_member, scope: !507, file: !2, baseType: !90, size: 64, align: 64, flags: DIFlagArtificial)
!522 = !DISubroutineType(types: !523)
!523 = !{!458, !507, !524}
!524 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::panic::location::Location", baseType: !525, size: 64, align: 64, dwarfAddressSpace: 0)
!525 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Location", scope: !526, file: !2, size: 192, align: 64, elements: !528, templateParams: !23, identifier: "f862a06a515bcb95b0a2474a4028877b")
!526 = !DINamespace(name: "location", scope: !527)
!527 = !DINamespace(name: "panic", scope: !50)
!528 = !{!529, !530, !531}
!529 = !DIDerivedType(tag: DW_TAG_member, name: "file", scope: !525, file: !2, baseType: !260, size: 128, align: 64)
!530 = !DIDerivedType(tag: DW_TAG_member, name: "line", scope: !525, file: !2, baseType: !287, size: 32, align: 32, offset: 128)
!531 = !DIDerivedType(tag: DW_TAG_member, name: "col", scope: !525, file: !2, baseType: !287, size: 32, align: 32, offset: 160)
!532 = !DISubprogram(name: "unwrap<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>", linkageName: "_ZN4core6result19Result$LT$T$C$E$GT$6unwrap17hf36475788c27d391E", scope: !507, file: !506, line: 1070, type: !522, scopeLine: 1070, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !515)
!533 = !{!534, !535, !537}
!534 = !DILocalVariable(name: "self", arg: 1, scope: !505, file: !506, line: 1070, type: !507)
!535 = !DILocalVariable(name: "t", scope: !536, file: !506, line: 1075, type: !458, align: 8)
!536 = distinct !DILexicalBlock(scope: !505, file: !506, line: 1075, column: 13)
!537 = !DILocalVariable(name: "e", scope: !538, file: !506, line: 1076, type: !32, align: 8)
!538 = distinct !DILexicalBlock(scope: !505, file: !506, line: 1076, column: 13)
!539 = !DILocation(line: 1070, column: 19, scope: !505)
!540 = !DILocation(line: 1076, column: 17, scope: !538)
!541 = !DILocation(line: 1074, column: 15, scope: !505)
!542 = !DILocation(line: 1074, column: 9, scope: !505)
!543 = !DILocation(line: 1075, column: 16, scope: !505)
!544 = !{i64 1}
!545 = !DILocation(line: 1075, column: 16, scope: !536)
!546 = !DILocation(line: 1078, column: 6, scope: !505)
!547 = !DILocation(line: 1076, column: 17, scope: !505)
!548 = !DILocation(line: 1076, column: 23, scope: !538)
!549 = !DILocation(line: 1076, column: 86, scope: !505)
!550 = !DILocation(line: 1070, column: 5, scope: !505)
!551 = distinct !DISubprogram(name: "fmt<i8>", linkageName: "_ZN50_$LT$$BP$mut$u20$T$u20$as$u20$core..fmt..Debug$GT$3fmt17h4f763b99589743a5E", scope: !552, file: !252, line: 2440, type: !553, scopeLine: 2440, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !561, retainedNodes: !558)
!552 = !DINamespace(name: "{impl#23}", scope: !82)
!553 = !DISubroutineType(types: !554)
!554 = !{!326, !555, !343}
!555 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&*mut i8", baseType: !556, size: 64, align: 64, dwarfAddressSpace: 0)
!556 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut i8", baseType: !557, size: 64, align: 64, dwarfAddressSpace: 0)
!557 = !DIBasicType(name: "i8", size: 8, encoding: DW_ATE_signed)
!558 = !{!559, !560}
!559 = !DILocalVariable(name: "self", arg: 1, scope: !551, file: !252, line: 2440, type: !555)
!560 = !DILocalVariable(name: "f", arg: 2, scope: !551, file: !252, line: 2440, type: !343)
!561 = !{!562}
!562 = !DITemplateTypeParameter(name: "T", type: !557)
!563 = !DILocation(line: 2440, column: 12, scope: !551)
!564 = !DILocalVariable(name: "self", arg: 1, scope: !565, file: !252, line: 2411, type: !555)
!565 = distinct !DISubprogram(name: "fmt<i8>", linkageName: "_ZN52_$LT$$BP$mut$u20$T$u20$as$u20$core..fmt..Pointer$GT$3fmt17hbe69f8dd33dcebf0E", scope: !566, file: !252, line: 2411, type: !553, scopeLine: 2411, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !561, retainedNodes: !567)
!566 = !DINamespace(name: "{impl#19}", scope: !82)
!567 = !{!564, !568}
!568 = !DILocalVariable(name: "f", arg: 2, scope: !565, file: !252, line: 2411, type: !343)
!569 = !DILocation(line: 2411, column: 12, scope: !565, inlinedAt: !570)
!570 = !DILocation(line: 2441, column: 9, scope: !551)
!571 = !DILocation(line: 2440, column: 19, scope: !551)
!572 = !DILocation(line: 2411, column: 19, scope: !565, inlinedAt: !570)
!573 = !DILocalVariable(name: "f", arg: 2, scope: !574, file: !252, line: 2371, type: !343)
!574 = distinct !DISubprogram(name: "fmt<i8>", linkageName: "_ZN54_$LT$$BP$const$u20$T$u20$as$u20$core..fmt..Pointer$GT$3fmt17hfad63f5584bddac2E", scope: !575, file: !252, line: 2371, type: !576, scopeLine: 2371, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !561, retainedNodes: !580)
!575 = !DINamespace(name: "{impl#18}", scope: !82)
!576 = !DISubroutineType(types: !577)
!577 = !{!326, !578, !343}
!578 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&*const i8", baseType: !579, size: 64, align: 64, dwarfAddressSpace: 0)
!579 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const i8", baseType: !557, size: 64, align: 64, dwarfAddressSpace: 0)
!580 = !{!581, !573}
!581 = !DILocalVariable(name: "self", arg: 1, scope: !574, file: !252, line: 2371, type: !582)
!582 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut *const i8", baseType: !579, size: 64, align: 64, dwarfAddressSpace: 0)
!583 = !DILocation(line: 2371, column: 19, scope: !574, inlinedAt: !584)
!584 = !DILocation(line: 2412, column: 9, scope: !565, inlinedAt: !570)
!585 = !DILocation(line: 2412, column: 24, scope: !565, inlinedAt: !570)
!586 = !DILocation(line: 2371, column: 12, scope: !574, inlinedAt: !584)
!587 = !DILocation(line: 2373, column: 27, scope: !574, inlinedAt: !584)
!588 = !DILocalVariable(name: "self", arg: 1, scope: !589, file: !590, line: 239, type: !6)
!589 = distinct !DISubprogram(name: "expose_addr<()>", linkageName: "_ZN4core3ptr9const_ptr33_$LT$impl$u20$$BP$const$u20$T$GT$11expose_addr17h0f8110531608b39fE", scope: !591, file: !590, line: 239, type: !593, scopeLine: 239, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !177, retainedNodes: !595)
!590 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/const_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "e1bff70015183f22ab04002807588cb8")
!591 = !DINamespace(name: "{impl#0}", scope: !592)
!592 = !DINamespace(name: "const_ptr", scope: !49)
!593 = !DISubroutineType(types: !594)
!594 = !{!9, !6}
!595 = !{!588}
!596 = !DILocation(line: 239, column: 24, scope: !589, inlinedAt: !597)
!597 = !DILocation(line: 2373, column: 48, scope: !574, inlinedAt: !584)
!598 = !DILocalVariable(name: "self", arg: 1, scope: !599, file: !590, line: 59, type: !6)
!599 = distinct !DISubprogram(name: "cast<(), ()>", linkageName: "_ZN4core3ptr9const_ptr33_$LT$impl$u20$$BP$const$u20$T$GT$4cast17h8f7cc76901888258E", scope: !591, file: !590, line: 59, type: !600, scopeLine: 59, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !603, retainedNodes: !602)
!600 = !DISubroutineType(types: !601)
!601 = !{!6, !6}
!602 = !{!598}
!603 = !{!169, !604}
!604 = !DITemplateTypeParameter(name: "U", type: !7)
!605 = !DILocation(line: 59, column: 26, scope: !599, inlinedAt: !606)
!606 = !DILocation(line: 241, column: 14, scope: !589, inlinedAt: !597)
!607 = !DILocation(line: 241, column: 9, scope: !589, inlinedAt: !597)
!608 = !DILocation(line: 2373, column: 9, scope: !574, inlinedAt: !584)
!609 = !DILocation(line: 2442, column: 6, scope: !551)
!610 = distinct !DISubprogram(name: "report", linkageName: "_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h84e62dc534065b0bE", scope: !611, file: !220, line: 2252, type: !612, scopeLine: 2252, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !614)
!611 = !DINamespace(name: "{impl#53}", scope: !222)
!612 = !DISubroutineType(types: !613)
!613 = !{!221, !7}
!614 = !{!615, !616}
!615 = !DILocalVariable(name: "self", scope: !610, file: !220, line: 2252, type: !7, align: 1)
!616 = !DILocalVariable(arg: 1, scope: !610, file: !220, line: 2252, type: !7)
!617 = !DILocation(line: 2252, column: 15, scope: !610)
!618 = !DILocation(line: 2254, column: 6, scope: !610)
!619 = distinct !DISubprogram(name: "new<&str>", linkageName: "_ZN5alloc3ffi5c_str7CString3new17h8ebd917ae9f9f2a3E", scope: !458, file: !620, line: 261, type: !621, scopeLine: 261, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !624, declaration: !623, retainedNodes: !626)
!620 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/ffi/c_str.rs", directory: "", checksumkind: CSK_MD5, checksum: "6077afbc47f42db6dd4d4ab1ce5fcb00")
!621 = !DISubroutineType(types: !622)
!622 = !{!507, !260}
!623 = !DISubprogram(name: "new<&str>", linkageName: "_ZN5alloc3ffi5c_str7CString3new17h8ebd917ae9f9f2a3E", scope: !458, file: !620, line: 261, type: !621, scopeLine: 261, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !624)
!624 = !{!625}
!625 = !DITemplateTypeParameter(name: "T", type: !260)
!626 = !{!627}
!627 = !DILocalVariable(name: "t", arg: 1, scope: !619, file: !620, line: 261, type: !260)
!628 = !DILocation(line: 261, column: 34, scope: !619)
!629 = !DILocation(line: 316, column: 9, scope: !619)
!630 = !DILocation(line: 317, column: 6, scope: !619)
!631 = distinct !DISubprogram(name: "into_raw", linkageName: "_ZN5alloc3ffi5c_str7CString8into_raw17h47559ce716c82b94E", scope: !458, file: !620, line: 450, type: !632, scopeLine: 450, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !634, retainedNodes: !635)
!632 = !DISubroutineType(types: !633)
!633 = !{!556, !458}
!634 = !DISubprogram(name: "into_raw", linkageName: "_ZN5alloc3ffi5c_str7CString8into_raw17h47559ce716c82b94E", scope: !458, file: !620, line: 450, type: !632, scopeLine: 450, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!635 = !{!636}
!636 = !DILocalVariable(name: "self", arg: 1, scope: !631, file: !620, line: 450, type: !458)
!637 = !DILocalVariable(name: "alloc", scope: !638, file: !639, line: 1104, type: !66, align: 1)
!638 = distinct !DILexicalBlock(scope: !640, file: !639, line: 1104, column: 9)
!639 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/boxed.rs", directory: "", checksumkind: CSK_MD5, checksum: "220b829ed773aa995e7e1275cc5f1b0b")
!640 = distinct !DISubprogram(name: "into_raw_with_allocator<[u8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$23into_raw_with_allocator17h91fc20b113d43b4aE", scope: !641, file: !639, line: 1103, type: !643, scopeLine: 1103, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, retainedNodes: !653)
!641 = !DINamespace(name: "{impl#7}", scope: !642)
!642 = !DINamespace(name: "boxed", scope: !35)
!643 = !DISubroutineType(types: !644)
!644 = !{!645, !461}
!645 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(*mut [u8], alloc::alloc::Global)", file: !2, size: 128, align: 64, elements: !646, templateParams: !23, identifier: "cc8ffaf098c71a7acbea01616406d416")
!646 = !{!647, !652}
!647 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !645, file: !2, baseType: !648, size: 128, align: 64)
!648 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*mut [u8]", file: !2, size: 128, align: 64, elements: !649, templateParams: !23, identifier: "bd558e033735f213c244d7572860f8f0")
!649 = !{!650, !651}
!650 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !648, file: !2, baseType: !263, size: 64, align: 64)
!651 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !648, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!652 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !645, file: !2, baseType: !66, align: 8, offset: 128)
!653 = !{!654, !655, !637}
!654 = !DILocalVariable(name: "b", arg: 1, scope: !640, file: !639, line: 1103, type: !461)
!655 = !DILocalVariable(name: "leaked", scope: !638, file: !639, line: 1104, type: !656, align: 8)
!656 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<[u8]>", scope: !48, file: !2, size: 128, align: 64, elements: !657, templateParams: !59, identifier: "988068c9b30508d1abe994f98ad2c9d2")
!657 = !{!658, !666}
!658 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !656, file: !2, baseType: !659, size: 128, align: 64)
!659 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<[u8]>", scope: !54, file: !2, size: 128, align: 64, elements: !660, templateParams: !59, identifier: "ea95251820f559e0bdd42ec243da4f79")
!660 = !{!661}
!661 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !659, file: !2, baseType: !662, size: 128, align: 64)
!662 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*const [u8]", file: !2, size: 128, align: 64, elements: !663, templateParams: !23, identifier: "a329dffc2f36de2e98a77091932cf429")
!663 = !{!664, !665}
!664 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !662, file: !2, baseType: !263, size: 64, align: 64)
!665 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !662, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!666 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !656, file: !2, baseType: !667, align: 8)
!667 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<[u8]>", scope: !63, file: !2, align: 8, elements: !23, templateParams: !59, identifier: "15efd8fb975c51a9da858377d68720a6")
!668 = !DILocation(line: 1104, column: 22, scope: !638, inlinedAt: !669)
!669 = !DILocation(line: 1052, column: 9, scope: !670, inlinedAt: !675)
!670 = distinct !DISubprogram(name: "into_raw<[u8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17ha19369b90e2058f8E", scope: !641, file: !639, line: 1051, type: !671, scopeLine: 1051, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, retainedNodes: !673)
!671 = !DISubroutineType(types: !672)
!672 = !{!648, !461}
!673 = !{!674}
!674 = !DILocalVariable(name: "b", arg: 1, scope: !670, file: !639, line: 1051, type: !461)
!675 = !DILocation(line: 451, column: 9, scope: !631)
!676 = !DILocalVariable(name: "alloc", scope: !677, file: !639, line: 1121, type: !66, align: 1)
!677 = distinct !DILexicalBlock(scope: !678, file: !639, line: 1121, column: 9)
!678 = distinct !DISubprogram(name: "into_unique<[u8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$11into_unique17hb9c0c072a2de2e3bE", scope: !641, file: !639, line: 1115, type: !679, scopeLine: 1115, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, retainedNodes: !685)
!679 = !DISubroutineType(types: !680)
!680 = !{!681, !461}
!681 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(core::ptr::unique::Unique<[u8]>, alloc::alloc::Global)", file: !2, size: 128, align: 64, elements: !682, templateParams: !23, identifier: "5c6a52449c877252da3b8bca76988aee")
!682 = !{!683, !684}
!683 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !681, file: !2, baseType: !656, size: 128, align: 64)
!684 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !681, file: !2, baseType: !66, align: 8, offset: 128)
!685 = !{!686, !676}
!686 = !DILocalVariable(name: "b", arg: 1, scope: !678, file: !639, line: 1115, type: !461)
!687 = !DILocation(line: 1121, column: 13, scope: !677, inlinedAt: !688)
!688 = !DILocation(line: 1104, column: 31, scope: !640, inlinedAt: !669)
!689 = !DILocalVariable(name: "src", scope: !690, file: !445, line: 1146, type: !697, align: 8)
!690 = distinct !DISubprogram(name: "read<alloc::alloc::Global>", linkageName: "_ZN4core3ptr4read17hbce87e27430afdabE", scope: !49, file: !445, line: 1146, type: !691, scopeLine: 1146, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !695, retainedNodes: !694)
!691 = !DISubroutineType(types: !692)
!692 = !{null, !693}
!693 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const alloc::alloc::Global", baseType: !66, size: 64, align: 64, dwarfAddressSpace: 0)
!694 = !{!689}
!695 = !{!696}
!696 = !DITemplateTypeParameter(name: "T", type: !66)
!697 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::alloc::Global", baseType: !66, size: 64, align: 64, dwarfAddressSpace: 0)
!698 = !DILocation(line: 1146, column: 29, scope: !690, inlinedAt: !699)
!699 = !DILocation(line: 1121, column: 30, scope: !678, inlinedAt: !688)
!700 = !DILocation(line: 450, column: 21, scope: !631)
!701 = !DILocalVariable(name: "self", arg: 1, scope: !702, file: !620, line: 604, type: !458)
!702 = distinct !DISubprogram(name: "into_inner", linkageName: "_ZN5alloc3ffi5c_str7CString10into_inner17h9b9330d2e26bcc63E", scope: !458, file: !620, line: 604, type: !703, scopeLine: 604, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !705, retainedNodes: !706)
!703 = !DISubroutineType(types: !704)
!704 = !{!461, !458}
!705 = !DISubprogram(name: "into_inner", linkageName: "_ZN5alloc3ffi5c_str7CString10into_inner17h9b9330d2e26bcc63E", scope: !458, file: !620, line: 604, type: !703, scopeLine: 604, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!706 = !{!701, !707}
!707 = !DILocalVariable(name: "this", scope: !708, file: !620, line: 609, type: !709, align: 8)
!708 = distinct !DILexicalBlock(scope: !702, file: !620, line: 609, column: 9)
!709 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ManuallyDrop<alloc::ffi::c_str::CString>", scope: !710, file: !2, size: 128, align: 64, elements: !712, templateParams: !467, identifier: "3ede710c11c23e03d3d6bc37900ec2c5")
!710 = !DINamespace(name: "manually_drop", scope: !711)
!711 = !DINamespace(name: "mem", scope: !50)
!712 = !{!713}
!713 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !709, file: !2, baseType: !458, size: 128, align: 64)
!714 = !DILocation(line: 604, column: 19, scope: !702, inlinedAt: !715)
!715 = !DILocation(line: 451, column: 28, scope: !631)
!716 = !DILocalVariable(name: "value", arg: 1, scope: !717, file: !718, line: 70, type: !458)
!717 = distinct !DISubprogram(name: "new<alloc::ffi::c_str::CString>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17h6186b0ffa8305566E", scope: !709, file: !718, line: 70, type: !719, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !467, declaration: !721, retainedNodes: !722)
!718 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/manually_drop.rs", directory: "", checksumkind: CSK_MD5, checksum: "757172e61d55c773a9468e6d26f74706")
!719 = !DISubroutineType(types: !720)
!720 = !{!709, !458}
!721 = !DISubprogram(name: "new<alloc::ffi::c_str::CString>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17h6186b0ffa8305566E", scope: !709, file: !718, line: 70, type: !719, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !467)
!722 = !{!716}
!723 = !DILocation(line: 70, column: 22, scope: !717, inlinedAt: !724)
!724 = !DILocation(line: 609, column: 20, scope: !702, inlinedAt: !715)
!725 = !DILocation(line: 609, column: 13, scope: !708, inlinedAt: !715)
!726 = !DILocalVariable(name: "self", arg: 1, scope: !727, file: !718, line: 152, type: !734)
!727 = distinct !DISubprogram(name: "deref<alloc::ffi::c_str::CString>", linkageName: "_ZN91_$LT$core..mem..manually_drop..ManuallyDrop$LT$T$GT$$u20$as$u20$core..ops..deref..Deref$GT$5deref17hc77bf86efe49968bE", scope: !728, file: !718, line: 152, type: !729, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !467, retainedNodes: !733)
!728 = !DINamespace(name: "{impl#2}", scope: !710)
!729 = !DISubroutineType(types: !730)
!730 = !{!731, !732}
!731 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::ffi::c_str::CString", baseType: !458, size: 64, align: 64, dwarfAddressSpace: 0)
!732 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::mem::manually_drop::ManuallyDrop<alloc::ffi::c_str::CString>", baseType: !709, size: 64, align: 64, dwarfAddressSpace: 0)
!733 = !{!726}
!734 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::mem::manually_drop::ManuallyDrop<alloc::ffi::c_str::CString>", baseType: !709, size: 64, align: 64, dwarfAddressSpace: 0)
!735 = !DILocation(line: 152, column: 14, scope: !727, inlinedAt: !736)
!736 = !DILocation(line: 610, column: 29, scope: !708, inlinedAt: !715)
!737 = !DILocalVariable(name: "src", scope: !738, file: !445, line: 1146, type: !491, align: 8)
!738 = distinct !DISubprogram(name: "read<alloc::boxed::Box<[u8], alloc::alloc::Global>>", linkageName: "_ZN4core3ptr4read17h366353a1a2a9e32dE", scope: !49, file: !445, line: 1146, type: !739, scopeLine: 1146, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !494, retainedNodes: !742)
!739 = !DISubroutineType(types: !740)
!740 = !{!461, !741}
!741 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const alloc::boxed::Box<[u8], alloc::alloc::Global>", baseType: !461, size: 64, align: 64, dwarfAddressSpace: 0)
!742 = !{!737}
!743 = !DILocation(line: 1146, column: 29, scope: !738, inlinedAt: !744)
!744 = !DILocation(line: 610, column: 18, scope: !708, inlinedAt: !715)
!745 = !DILocalVariable(name: "self", arg: 1, scope: !746, file: !718, line: 152, type: !755)
!746 = distinct !DISubprogram(name: "deref<alloc::boxed::Box<[u8], alloc::alloc::Global>>", linkageName: "_ZN91_$LT$core..mem..manually_drop..ManuallyDrop$LT$T$GT$$u20$as$u20$core..ops..deref..Deref$GT$5deref17h3d79bac0f3795012E", scope: !728, file: !718, line: 152, type: !747, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !494, retainedNodes: !754)
!747 = !DISubroutineType(types: !748)
!748 = !{!749, !750}
!749 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::boxed::Box<[u8], alloc::alloc::Global>", baseType: !461, size: 64, align: 64, dwarfAddressSpace: 0)
!750 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<[u8], alloc::alloc::Global>>", baseType: !751, size: 64, align: 64, dwarfAddressSpace: 0)
!751 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ManuallyDrop<alloc::boxed::Box<[u8], alloc::alloc::Global>>", scope: !710, file: !2, size: 128, align: 64, elements: !752, templateParams: !494, identifier: "83d5423577e9bf6753c8ca84fb69a39")
!752 = !{!753}
!753 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !751, file: !2, baseType: !461, size: 128, align: 64)
!754 = !{!745}
!755 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<[u8], alloc::alloc::Global>>", baseType: !751, size: 64, align: 64, dwarfAddressSpace: 0)
!756 = !DILocation(line: 152, column: 14, scope: !746, inlinedAt: !757)
!757 = !DILocation(line: 1178, column: 24, scope: !758, inlinedAt: !767)
!758 = distinct !DISubprogram(name: "leak<[u8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$4leak17h6dc4bcd90146af17E", scope: !641, file: !639, line: 1174, type: !759, scopeLine: 1174, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, retainedNodes: !765)
!759 = !DISubroutineType(types: !760)
!760 = !{!761, !461}
!761 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&mut [u8]", file: !2, size: 128, align: 64, elements: !762, templateParams: !23, identifier: "5acbf15c847666982b641ea58cf98317")
!762 = !{!763, !764}
!763 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !761, file: !2, baseType: !263, size: 64, align: 64)
!764 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !761, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!765 = !{!766}
!766 = !DILocalVariable(name: "b", arg: 1, scope: !758, file: !639, line: 1174, type: !461)
!767 = !DILocation(line: 1122, column: 23, scope: !677, inlinedAt: !688)
!768 = !DILocalVariable(name: "self", scope: !769, file: !770, line: 106, type: !656, align: 8)
!769 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h0991078fb6f1d367E", scope: !656, file: !770, line: 106, type: !771, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !773, retainedNodes: !774)
!770 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/unique.rs", directory: "", checksumkind: CSK_MD5, checksum: "b03d94b280bcfecff8d78a47d618956e")
!771 = !DISubroutineType(types: !772)
!772 = !{!648, !656}
!773 = !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h0991078fb6f1d367E", scope: !656, file: !770, line: 106, type: !771, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!774 = !{!768}
!775 = !DILocation(line: 106, column: 25, scope: !769, inlinedAt: !776)
!776 = !DILocation(line: 1178, column: 52, scope: !758, inlinedAt: !767)
!777 = !DILocation(line: 1104, column: 14, scope: !638, inlinedAt: !669)
!778 = !DILocalVariable(name: "pointer", arg: 1, scope: !779, file: !770, line: 194, type: !659)
!779 = distinct !DISubprogram(name: "from<[u8]>", linkageName: "_ZN119_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..non_null..NonNull$LT$T$GT$$GT$$GT$4from17hf552a2bf20095336E", scope: !780, file: !770, line: 194, type: !781, scopeLine: 194, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !783)
!780 = !DINamespace(name: "{impl#11}", scope: !48)
!781 = !DISubroutineType(types: !782)
!782 = !{!656, !659}
!783 = !{!778}
!784 = !DILocation(line: 194, column: 13, scope: !779, inlinedAt: !785)
!785 = !DILocation(line: 184, column: 9, scope: !786, inlinedAt: !792)
!786 = distinct !DISubprogram(name: "from<[u8]>", linkageName: "_ZN95_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17hbf1f85271530e593E", scope: !787, file: !770, line: 183, type: !788, scopeLine: 183, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !790)
!787 = !DINamespace(name: "{impl#10}", scope: !48)
!788 = !DISubroutineType(types: !789)
!789 = !{!656, !761}
!790 = !{!791}
!791 = !DILocalVariable(name: "reference", arg: 1, scope: !786, file: !770, line: 183, type: !648)
!792 = !DILocation(line: 1122, column: 10, scope: !677, inlinedAt: !688)
!793 = !DILocalVariable(name: "self", scope: !794, file: !770, line: 106, type: !656, align: 8)
!794 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h0991078fb6f1d367E", scope: !656, file: !770, line: 106, type: !771, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !773, retainedNodes: !795)
!795 = !{!793}
!796 = !DILocation(line: 106, column: 25, scope: !794, inlinedAt: !797)
!797 = !DILocation(line: 1105, column: 17, scope: !638, inlinedAt: !669)
!798 = !DILocalVariable(name: "self", arg: 1, scope: !799, file: !800, line: 325, type: !659)
!799 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h8248403153ab7cdbE", scope: !659, file: !800, line: 325, type: !801, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !803, retainedNodes: !804)
!800 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/non_null.rs", directory: "", checksumkind: CSK_MD5, checksum: "40b742b4ed978e8adca19e7a6eff23dc")
!801 = !DISubroutineType(types: !802)
!802 = !{!648, !659}
!803 = !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h8248403153ab7cdbE", scope: !659, file: !800, line: 325, type: !801, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!804 = !{!798}
!805 = !DILocation(line: 325, column: 25, scope: !799, inlinedAt: !806)
!806 = !DILocation(line: 107, column: 22, scope: !794, inlinedAt: !797)
!807 = !DILocation(line: 71, column: 9, scope: !717, inlinedAt: !724)
!808 = !DILocation(line: 1179, column: 9, scope: !738, inlinedAt: !744)
!809 = !DILocation(line: 1051, column: 21, scope: !670, inlinedAt: !675)
!810 = !DILocation(line: 1103, column: 36, scope: !640, inlinedAt: !669)
!811 = !DILocation(line: 1115, column: 24, scope: !678, inlinedAt: !688)
!812 = !DILocation(line: 1174, column: 21, scope: !758, inlinedAt: !767)
!813 = !DILocalVariable(name: "value", arg: 1, scope: !814, file: !718, line: 70, type: !461)
!814 = distinct !DISubprogram(name: "new<alloc::boxed::Box<[u8], alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17he75fd46045ad108bE", scope: !751, file: !718, line: 70, type: !815, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !494, declaration: !817, retainedNodes: !818)
!815 = !DISubroutineType(types: !816)
!816 = !{!751, !461}
!817 = !DISubprogram(name: "new<alloc::boxed::Box<[u8], alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17he75fd46045ad108bE", scope: !751, file: !718, line: 70, type: !815, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !494)
!818 = !{!813}
!819 = !DILocation(line: 70, column: 22, scope: !814, inlinedAt: !757)
!820 = !DILocation(line: 71, column: 9, scope: !814, inlinedAt: !757)
!821 = !DILocalVariable(name: "self", arg: 1, scope: !822, file: !800, line: 325, type: !659)
!822 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h8248403153ab7cdbE", scope: !659, file: !800, line: 325, type: !801, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !803, retainedNodes: !823)
!823 = !{!821}
!824 = !DILocation(line: 325, column: 25, scope: !822, inlinedAt: !825)
!825 = !DILocation(line: 107, column: 22, scope: !769, inlinedAt: !776)
!826 = !DILocation(line: 326, column: 9, scope: !822, inlinedAt: !825)
!827 = !DILocation(line: 183, column: 13, scope: !786, inlinedAt: !792)
!828 = !DILocalVariable(name: "reference", arg: 1, scope: !829, file: !800, line: 809, type: !648)
!829 = distinct !DISubprogram(name: "from<[u8]>", linkageName: "_ZN98_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17hb2fb27b320524886E", scope: !830, file: !800, line: 809, type: !831, scopeLine: 809, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !833)
!830 = !DINamespace(name: "{impl#17}", scope: !54)
!831 = !DISubroutineType(types: !832)
!832 = !{!659, !761}
!833 = !{!828}
!834 = !DILocation(line: 809, column: 13, scope: !829, inlinedAt: !835)
!835 = !DILocation(line: 184, column: 20, scope: !786, inlinedAt: !792)
!836 = !DILocation(line: 811, column: 18, scope: !829, inlinedAt: !835)
!837 = !DILocation(line: 326, column: 9, scope: !799, inlinedAt: !806)
!838 = !DILocation(line: 452, column: 6, scope: !631)
!839 = distinct !DISubprogram(name: "current_memory<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17h91a4d744d98f4470E", scope: !43, file: !840, line: 239, type: !841, scopeLine: 239, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, declaration: !870, retainedNodes: !871)
!840 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/raw_vec.rs", directory: "", checksumkind: CSK_MD5, checksum: "dce40d2691c2431814283227df63f19c")
!841 = !DISubroutineType(types: !842)
!842 = !{!843, !869}
!843 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", scope: !268, file: !2, size: 192, align: 64, elements: !844, templateParams: !23, identifier: "bf4a5aa4536ac0a161271718af690679")
!844 = !{!845}
!845 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !843, file: !2, size: 192, align: 64, elements: !846, templateParams: !23, identifier: "dbdf213819c4f5819a52e25bf2e09802", discriminator: !868)
!846 = !{!847, !864}
!847 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !845, file: !2, baseType: !848, size: 192, align: 64, extraData: i128 0)
!848 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !843, file: !2, size: 192, align: 64, elements: !23, templateParams: !849, identifier: "76aff1edd37a2e7399295db92cd86fc5")
!849 = !{!850}
!850 = !DITemplateTypeParameter(name: "T", type: !851)
!851 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)", file: !2, size: 192, align: 64, elements: !852, templateParams: !23, identifier: "d2ce24c413d4a9348ee350c8b9bcb678")
!852 = !{!853, !854}
!853 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !851, file: !2, baseType: !53, size: 64, align: 64)
!854 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !851, file: !2, baseType: !855, size: 128, align: 64, offset: 64)
!855 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Layout", scope: !856, file: !2, size: 128, align: 64, elements: !858, templateParams: !23, identifier: "e572e2d8e4a66b3b4c62801a14a42022")
!856 = !DINamespace(name: "layout", scope: !857)
!857 = !DINamespace(name: "alloc", scope: !50)
!858 = !{!859, !860}
!859 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !855, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!860 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !855, file: !2, baseType: !861, size: 64, align: 64)
!861 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Alignment", scope: !89, file: !2, size: 64, align: 64, elements: !862, templateParams: !23, identifier: "53e7465057f5059f4d4815ecaef0aed4")
!862 = !{!863}
!863 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !861, file: !2, baseType: !88, size: 64, align: 64)
!864 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !845, file: !2, baseType: !865, size: 192, align: 64)
!865 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !843, file: !2, size: 192, align: 64, elements: !866, templateParams: !849, identifier: "f170977a7efbc917ea4f74f876590a03")
!866 = !{!867}
!867 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !865, file: !2, baseType: !851, size: 192, align: 64)
!868 = !DIDerivedType(tag: DW_TAG_member, scope: !843, file: !2, baseType: !90, size: 64, align: 64, offset: 64, flags: DIFlagArtificial)
!869 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::raw_vec::RawVec<u8, alloc::alloc::Global>", baseType: !43, size: 64, align: 64, dwarfAddressSpace: 0)
!870 = !DISubprogram(name: "current_memory<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17h91a4d744d98f4470E", scope: !43, file: !840, line: 239, type: !841, scopeLine: 239, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !68)
!871 = !{!872, !873, !875, !877}
!872 = !DILocalVariable(name: "self", arg: 1, scope: !839, file: !840, line: 239, type: !869)
!873 = !DILocalVariable(name: "align", scope: !874, file: !840, line: 249, type: !9, align: 8)
!874 = distinct !DILexicalBlock(scope: !839, file: !840, line: 249, column: 17)
!875 = !DILocalVariable(name: "size", scope: !876, file: !840, line: 250, type: !9, align: 8)
!876 = distinct !DILexicalBlock(scope: !874, file: !840, line: 250, column: 17)
!877 = !DILocalVariable(name: "layout", scope: !878, file: !840, line: 251, type: !855, align: 8)
!878 = distinct !DILexicalBlock(scope: !876, file: !840, line: 251, column: 17)
!879 = !DILocation(line: 239, column: 23, scope: !839)
!880 = !DILocation(line: 251, column: 21, scope: !878)
!881 = !DILocalVariable(name: "self", arg: 1, scope: !882, file: !800, line: 325, type: !53)
!882 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h300b3341253498e1E", scope: !53, file: !800, line: 325, type: !883, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !886, retainedNodes: !887)
!883 = !DISubroutineType(types: !884)
!884 = !{!885, !53}
!885 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut u8", baseType: !58, size: 64, align: 64, dwarfAddressSpace: 0)
!886 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h300b3341253498e1E", scope: !53, file: !800, line: 325, type: !883, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!887 = !{!881}
!888 = !DILocation(line: 325, column: 25, scope: !882, inlinedAt: !889)
!889 = !DILocation(line: 142, column: 60, scope: !890, inlinedAt: !898)
!890 = distinct !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17hb667cbd49dca79f1E", scope: !47, file: !770, line: 139, type: !891, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !894, declaration: !893, retainedNodes: !896)
!891 = !DISubroutineType(types: !892)
!892 = !{!47, !47}
!893 = !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17hb667cbd49dca79f1E", scope: !47, file: !770, line: 139, type: !891, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !894)
!894 = !{!60, !895}
!895 = !DITemplateTypeParameter(name: "U", type: !58)
!896 = !{!897}
!897 = !DILocalVariable(name: "self", scope: !890, file: !770, line: 139, type: !47, align: 8)
!898 = !DILocation(line: 252, column: 32, scope: !878)
!899 = !DILocalVariable(name: "self", scope: !900, file: !901, line: 715, type: !47, align: 8)
!900 = distinct !DISubprogram(name: "into<core::ptr::unique::Unique<u8>, core::ptr::non_null::NonNull<u8>>", linkageName: "_ZN50_$LT$T$u20$as$u20$core..convert..Into$LT$U$GT$$GT$4into17h342001946f15f5c5E", scope: !902, file: !901, line: 715, type: !904, scopeLine: 715, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !907, retainedNodes: !906)
!901 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/convert/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "531608a51cd1b9b3916a83566b62987f")
!902 = !DINamespace(name: "{impl#3}", scope: !903)
!903 = !DINamespace(name: "convert", scope: !50)
!904 = !DISubroutineType(types: !905)
!905 = !{!53, !47}
!906 = !{!899}
!907 = !{!908, !909}
!908 = !DITemplateTypeParameter(name: "T", type: !47)
!909 = !DITemplateTypeParameter(name: "U", type: !53)
!910 = !DILocation(line: 715, column: 13, scope: !900, inlinedAt: !911)
!911 = !DILocation(line: 252, column: 39, scope: !878)
!912 = !DILocalVariable(name: "unique", scope: !913, file: !800, line: 796, type: !47, align: 8)
!913 = distinct !DISubprogram(name: "from<u8>", linkageName: "_ZN119_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..unique..Unique$LT$T$GT$$GT$$GT$4from17h08760757f035a95fE", scope: !914, file: !800, line: 796, type: !904, scopeLine: 796, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !915)
!914 = !DINamespace(name: "{impl#16}", scope: !54)
!915 = !{!912}
!916 = !DILocation(line: 796, column: 13, scope: !913, inlinedAt: !917)
!917 = !DILocation(line: 716, column: 9, scope: !900, inlinedAt: !911)
!918 = !DILocalVariable(name: "self", scope: !919, file: !770, line: 106, type: !47, align: 8)
!919 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hd09619d79e1f7780E", scope: !47, file: !770, line: 106, type: !920, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !922, retainedNodes: !923)
!920 = !DISubroutineType(types: !921)
!921 = !{!885, !47}
!922 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hd09619d79e1f7780E", scope: !47, file: !770, line: 106, type: !920, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!923 = !{!918}
!924 = !DILocation(line: 106, column: 25, scope: !919, inlinedAt: !925)
!925 = !DILocation(line: 799, column: 48, scope: !913, inlinedAt: !917)
!926 = !DILocalVariable(name: "self", arg: 1, scope: !927, file: !800, line: 325, type: !53)
!927 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h300b3341253498e1E", scope: !53, file: !800, line: 325, type: !883, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !886, retainedNodes: !928)
!928 = !{!926}
!929 = !DILocation(line: 325, column: 25, scope: !927, inlinedAt: !930)
!930 = !DILocation(line: 107, column: 22, scope: !919, inlinedAt: !925)
!931 = !DILocation(line: 139, column: 26, scope: !890, inlinedAt: !898)
!932 = !DILocation(line: 240, column: 12, scope: !839)
!933 = !DILocation(line: 240, column: 25, scope: !839)
!934 = !DILocation(line: 466, column: 5, scope: !935, inlinedAt: !939)
!935 = distinct !DISubprogram(name: "align_of<u8>", linkageName: "_ZN4core3mem8align_of17h21d7b26c22c385f4E", scope: !711, file: !936, line: 465, type: !937, scopeLine: 465, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !23)
!936 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "649b5410b75659e664abe347c740dcc3")
!937 = !DISubroutineType(types: !938)
!938 = !{!9}
!939 = !DILocation(line: 249, column: 29, scope: !839)
!940 = !DILocation(line: 249, column: 21, scope: !874)
!941 = !DILocalVariable(name: "align", arg: 2, scope: !942, file: !943, line: 118, type: !9)
!942 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h0de54cc61ee0af8fE", scope: !855, file: !943, line: 118, type: !944, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !946, retainedNodes: !947)
!943 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/alloc/layout.rs", directory: "", checksumkind: CSK_MD5, checksum: "d613bdab018a93b8c272cd9c9695c075")
!944 = !DISubroutineType(types: !945)
!945 = !{!855, !9, !9}
!946 = !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h0de54cc61ee0af8fE", scope: !855, file: !943, line: 118, type: !944, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!947 = !{!948, !941}
!948 = !DILocalVariable(name: "size", arg: 1, scope: !942, file: !943, line: 118, type: !9)
!949 = !DILocation(line: 118, column: 64, scope: !942, inlinedAt: !950)
!950 = !DILocation(line: 251, column: 30, scope: !876)
!951 = !DILocalVariable(name: "align", arg: 1, scope: !952, file: !953, line: 77, type: !9)
!952 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h1d3baefb531e3ff4E", scope: !861, file: !953, line: 77, type: !954, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !956, retainedNodes: !957)
!953 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/alignment.rs", directory: "", checksumkind: CSK_MD5, checksum: "09998dabf99f2d06bc79b524351f25b6")
!954 = !DISubroutineType(types: !955)
!955 = !{!861, !9}
!956 = !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h1d3baefb531e3ff4E", scope: !861, file: !953, line: 77, type: !954, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!957 = !{!951}
!958 = !DILocation(line: 77, column: 39, scope: !952, inlinedAt: !959)
!959 = !DILocation(line: 120, column: 40, scope: !942, inlinedAt: !950)
!960 = !DILocalVariable(name: "align", arg: 1, scope: !961, file: !953, line: 80, type: !9)
!961 = !DILexicalBlockFile(scope: !962, file: !953, discriminator: 0)
!962 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !964, file: !963, line: 2507, type: !966, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !968)
!963 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/intrinsics.rs", directory: "", checksumkind: CSK_MD5, checksum: "7539ce1ad5cc4da50c7ebea7f944cff0")
!964 = !DINamespace(name: "new_unchecked", scope: !965)
!965 = !DINamespace(name: "{impl#0}", scope: !89)
!966 = !DISubroutineType(types: !967)
!967 = !{null, !9}
!968 = !{!960}
!969 = !DILocation(line: 80, column: 13, scope: !961, inlinedAt: !970)
!970 = !DILocation(line: 2519, column: 13, scope: !971, inlinedAt: !959)
!971 = !DILexicalBlockFile(scope: !952, file: !963, discriminator: 0)
!972 = !DILocalVariable(name: "self", arg: 1, scope: !973, file: !974, line: 1267, type: !9)
!973 = !DILexicalBlockFile(scope: !975, file: !974, discriminator: 0)
!974 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "485b7f1260dde1d93a4b675baf0b06e5")
!975 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !977, file: !976, line: 2169, type: !979, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !982)
!976 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/uint_macros.rs", directory: "", checksumkind: CSK_MD5, checksum: "9f9a8c2611080e433b531f707b01187e")
!977 = !DINamespace(name: "{impl#11}", scope: !978)
!978 = !DINamespace(name: "num", scope: !50)
!979 = !DISubroutineType(types: !980)
!980 = !{!981, !9}
!981 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!982 = !{!972}
!983 = !DILocation(line: 1267, column: 5, scope: !973, inlinedAt: !984)
!984 = !DILocation(line: 82, column: 41, scope: !961, inlinedAt: !970)
!985 = !DILocalVariable(name: "self", arg: 1, scope: !986, file: !974, line: 1267, type: !9)
!986 = !DILexicalBlockFile(scope: !987, file: !974, discriminator: 0)
!987 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !977, file: !976, line: 106, type: !988, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !990)
!988 = !DISubroutineType(types: !989)
!989 = !{!287, !9}
!990 = !{!985}
!991 = !DILocation(line: 1267, column: 5, scope: !986, inlinedAt: !992)
!992 = !DILocation(line: 2170, column: 18, scope: !975, inlinedAt: !984)
!993 = !DILocation(line: 313, column: 5, scope: !994, inlinedAt: !995)
!994 = distinct !DISubprogram(name: "size_of<u8>", linkageName: "_ZN4core3mem7size_of17hfe6dd0a2e5147ffeE", scope: !711, file: !936, line: 312, type: !937, scopeLine: 312, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !23)
!995 = !DILocation(line: 250, column: 28, scope: !874)
!996 = !DILocalVariable(name: "self", arg: 1, scope: !997, file: !974, line: 1267, type: !9)
!997 = !DILexicalBlockFile(scope: !998, file: !974, discriminator: 0)
!998 = distinct !DISubprogram(name: "unchecked_mul", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$13unchecked_mul17haf38dc3cfb20641aE", scope: !977, file: !976, line: 601, type: !999, scopeLine: 601, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1001)
!999 = !DISubroutineType(types: !1000)
!1000 = !{!9, !9, !9}
!1001 = !{!996, !1002}
!1002 = !DILocalVariable(name: "rhs", arg: 2, scope: !997, file: !974, line: 1267, type: !9)
!1003 = !DILocation(line: 1267, column: 5, scope: !997, inlinedAt: !1004)
!1004 = !DILocation(line: 250, column: 48, scope: !874)
!1005 = !DILocation(line: 250, column: 62, scope: !874)
!1006 = !DILocation(line: 250, column: 21, scope: !876)
!1007 = !DILocation(line: 118, column: 51, scope: !942, inlinedAt: !950)
!1008 = !DILocation(line: 120, column: 18, scope: !942, inlinedAt: !950)
!1009 = !DILocation(line: 252, column: 23, scope: !878)
!1010 = !DILocalVariable(name: "self", arg: 1, scope: !1011, file: !800, line: 448, type: !53)
!1011 = distinct !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17hc4ba38dddd5e780dE", scope: !53, file: !800, line: 448, type: !1012, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !894, declaration: !1014, retainedNodes: !1015)
!1012 = !DISubroutineType(types: !1013)
!1013 = !{!53, !53}
!1014 = !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17hc4ba38dddd5e780dE", scope: !53, file: !800, line: 448, type: !1012, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !894)
!1015 = !{!1010}
!1016 = !DILocation(line: 448, column: 26, scope: !1011, inlinedAt: !1017)
!1017 = !DILocation(line: 142, column: 53, scope: !890, inlinedAt: !898)
!1018 = !DILocalVariable(name: "self", arg: 1, scope: !1019, file: !800, line: 325, type: !53)
!1019 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h300b3341253498e1E", scope: !53, file: !800, line: 325, type: !883, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !886, retainedNodes: !1020)
!1020 = !{!1018}
!1021 = !DILocation(line: 325, column: 25, scope: !1019, inlinedAt: !1022)
!1022 = !DILocation(line: 450, column: 46, scope: !1011, inlinedAt: !1017)
!1023 = !DILocation(line: 450, column: 41, scope: !1011, inlinedAt: !1017)
!1024 = !DILocalVariable(name: "ptr", arg: 1, scope: !1025, file: !800, line: 197, type: !885)
!1025 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h91417a733ad299cdE", scope: !53, file: !800, line: 197, type: !1026, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !1028, retainedNodes: !1029)
!1026 = !DISubroutineType(types: !1027)
!1027 = !{!53, !885}
!1028 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h91417a733ad299cdE", scope: !53, file: !800, line: 197, type: !1026, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!1029 = !{!1024}
!1030 = !DILocation(line: 197, column: 39, scope: !1025, inlinedAt: !1031)
!1031 = !DILocation(line: 450, column: 18, scope: !1011, inlinedAt: !1017)
!1032 = !DILocalVariable(name: "ptr", arg: 1, scope: !1033, file: !800, line: 200, type: !885)
!1033 = !DILexicalBlockFile(scope: !1034, file: !800, discriminator: 0)
!1034 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17he8e4cf09b27ebb96E", scope: !1035, file: !963, line: 2507, type: !1037, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1039)
!1035 = !DINamespace(name: "new_unchecked", scope: !1036)
!1036 = !DINamespace(name: "{impl#3}", scope: !54)
!1037 = !DISubroutineType(types: !1038)
!1038 = !{null, !885}
!1039 = !{!1032}
!1040 = !DILocation(line: 200, column: 13, scope: !1033, inlinedAt: !1041)
!1041 = !DILocation(line: 2519, column: 13, scope: !1042, inlinedAt: !1031)
!1042 = !DILexicalBlockFile(scope: !1025, file: !963, discriminator: 0)
!1043 = !DILocalVariable(name: "self", arg: 1, scope: !1044, file: !1045, line: 34, type: !885)
!1044 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h80cb56f77561bbb0E", scope: !1046, file: !1045, line: 34, type: !1048, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1050)
!1045 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mut_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "eda7c59918c57fd8d0dc6c8dafe7fdbe")
!1046 = !DINamespace(name: "{impl#0}", scope: !1047)
!1047 = !DINamespace(name: "mut_ptr", scope: !49)
!1048 = !DISubroutineType(types: !1049)
!1049 = !{!981, !885}
!1050 = !{!1043}
!1051 = !DILocation(line: 34, column: 26, scope: !1044, inlinedAt: !1052)
!1052 = !DILocation(line: 200, column: 138, scope: !1033, inlinedAt: !1041)
!1053 = !DILocation(line: 201, column: 13, scope: !1025, inlinedAt: !1031)
!1054 = !DILocation(line: 326, column: 9, scope: !882, inlinedAt: !889)
!1055 = !DILocalVariable(name: "ptr", arg: 1, scope: !1056, file: !770, line: 88, type: !885)
!1056 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h24bf0ded90461dfeE", scope: !47, file: !770, line: 88, type: !1057, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !1059, retainedNodes: !1060)
!1057 = !DISubroutineType(types: !1058)
!1058 = !{!47, !885}
!1059 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h24bf0ded90461dfeE", scope: !47, file: !770, line: 88, type: !1057, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!1060 = !{!1055}
!1061 = !DILocation(line: 88, column: 39, scope: !1056, inlinedAt: !1062)
!1062 = !DILocation(line: 142, column: 18, scope: !890, inlinedAt: !898)
!1063 = !DILocalVariable(name: "ptr", arg: 1, scope: !1064, file: !800, line: 197, type: !885)
!1064 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h91417a733ad299cdE", scope: !53, file: !800, line: 197, type: !1026, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !1028, retainedNodes: !1065)
!1065 = !{!1063}
!1066 = !DILocation(line: 197, column: 39, scope: !1064, inlinedAt: !1067)
!1067 = !DILocation(line: 90, column: 36, scope: !1056, inlinedAt: !1062)
!1068 = !DILocalVariable(name: "ptr", arg: 1, scope: !1069, file: !800, line: 200, type: !885)
!1069 = !DILexicalBlockFile(scope: !1070, file: !800, discriminator: 0)
!1070 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17he8e4cf09b27ebb96E", scope: !1035, file: !963, line: 2507, type: !1037, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1071)
!1071 = !{!1068}
!1072 = !DILocation(line: 200, column: 13, scope: !1069, inlinedAt: !1073)
!1073 = !DILocation(line: 2519, column: 13, scope: !1074, inlinedAt: !1067)
!1074 = !DILexicalBlockFile(scope: !1064, file: !963, discriminator: 0)
!1075 = !DILocalVariable(name: "self", arg: 1, scope: !1076, file: !1045, line: 34, type: !885)
!1076 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h80cb56f77561bbb0E", scope: !1046, file: !1045, line: 34, type: !1048, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1077)
!1077 = !{!1075}
!1078 = !DILocation(line: 34, column: 26, scope: !1076, inlinedAt: !1079)
!1079 = !DILocation(line: 200, column: 138, scope: !1069, inlinedAt: !1073)
!1080 = !DILocation(line: 201, column: 13, scope: !1064, inlinedAt: !1067)
!1081 = !DILocation(line: 326, column: 9, scope: !927, inlinedAt: !930)
!1082 = !DILocalVariable(name: "ptr", arg: 1, scope: !1083, file: !800, line: 197, type: !885)
!1083 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h91417a733ad299cdE", scope: !53, file: !800, line: 197, type: !1026, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !1028, retainedNodes: !1084)
!1084 = !{!1082}
!1085 = !DILocation(line: 197, column: 39, scope: !1083, inlinedAt: !1086)
!1086 = !DILocation(line: 799, column: 18, scope: !913, inlinedAt: !917)
!1087 = !DILocalVariable(name: "ptr", arg: 1, scope: !1088, file: !800, line: 200, type: !885)
!1088 = !DILexicalBlockFile(scope: !1089, file: !800, discriminator: 0)
!1089 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17he8e4cf09b27ebb96E", scope: !1035, file: !963, line: 2507, type: !1037, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1090)
!1090 = !{!1087}
!1091 = !DILocation(line: 200, column: 13, scope: !1088, inlinedAt: !1092)
!1092 = !DILocation(line: 2519, column: 13, scope: !1093, inlinedAt: !1086)
!1093 = !DILexicalBlockFile(scope: !1083, file: !963, discriminator: 0)
!1094 = !DILocalVariable(name: "self", arg: 1, scope: !1095, file: !1045, line: 34, type: !885)
!1095 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h80cb56f77561bbb0E", scope: !1046, file: !1045, line: 34, type: !1048, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1096)
!1096 = !{!1094}
!1097 = !DILocation(line: 34, column: 26, scope: !1095, inlinedAt: !1098)
!1098 = !DILocation(line: 200, column: 138, scope: !1088, inlinedAt: !1092)
!1099 = !DILocation(line: 201, column: 13, scope: !1083, inlinedAt: !1086)
!1100 = !DILocation(line: 252, column: 22, scope: !878)
!1101 = !{i64 1, i64 -9223372036854775807}
!1102 = !DILocation(line: 252, column: 17, scope: !878)
!1103 = !DILocation(line: 240, column: 9, scope: !839)
!1104 = !DILocation(line: 241, column: 13, scope: !839)
!1105 = !DILocation(line: 255, column: 6, scope: !839)
!1106 = distinct !DISubprogram(name: "deallocate", linkageName: "_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17hf384dc7f509f30feE", scope: !1108, file: !1107, line: 250, type: !1109, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1112)
!1107 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/alloc.rs", directory: "", checksumkind: CSK_MD5, checksum: "32e6a138584dd961a3642ece9b031484")
!1108 = !DINamespace(name: "{impl#1}", scope: !67)
!1109 = !DISubroutineType(types: !1110)
!1110 = !{null, !1111, !53, !855}
!1111 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::alloc::Global", baseType: !66, size: 64, align: 64, dwarfAddressSpace: 0)
!1112 = !{!1113, !1114, !1115}
!1113 = !DILocalVariable(name: "self", arg: 1, scope: !1106, file: !1107, line: 250, type: !1111)
!1114 = !DILocalVariable(name: "ptr", arg: 2, scope: !1106, file: !1107, line: 250, type: !53)
!1115 = !DILocalVariable(name: "layout", arg: 3, scope: !1106, file: !1107, line: 250, type: !855)
!1116 = !DILocation(line: 250, column: 26, scope: !1106)
!1117 = !DILocation(line: 250, column: 33, scope: !1106)
!1118 = !DILocalVariable(name: "self", arg: 1, scope: !1119, file: !800, line: 325, type: !53)
!1119 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h300b3341253498e1E", scope: !53, file: !800, line: 325, type: !883, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !886, retainedNodes: !1120)
!1120 = !{!1118}
!1121 = !DILocation(line: 325, column: 25, scope: !1119, inlinedAt: !1122)
!1122 = !DILocation(line: 254, column: 34, scope: !1106)
!1123 = !DILocation(line: 250, column: 51, scope: !1106)
!1124 = !DILocalVariable(name: "self", arg: 1, scope: !1125, file: !943, line: 128, type: !1131)
!1125 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hd7bb44fa9a6c7518E", scope: !855, file: !943, line: 128, type: !1126, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1129, retainedNodes: !1130)
!1126 = !DISubroutineType(types: !1127)
!1127 = !{!9, !1128}
!1128 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::alloc::layout::Layout", baseType: !855, size: 64, align: 64, dwarfAddressSpace: 0)
!1129 = !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hd7bb44fa9a6c7518E", scope: !855, file: !943, line: 128, type: !1126, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!1130 = !{!1124}
!1131 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::alloc::layout::Layout", baseType: !855, size: 64, align: 64, dwarfAddressSpace: 0)
!1132 = !DILocation(line: 128, column: 23, scope: !1125, inlinedAt: !1133)
!1133 = !DILocation(line: 251, column: 19, scope: !1106)
!1134 = !DILocation(line: 251, column: 12, scope: !1106)
!1135 = !DILocation(line: 251, column: 9, scope: !1106)
!1136 = !DILocation(line: 326, column: 9, scope: !1119, inlinedAt: !1122)
!1137 = !DILocalVariable(name: "ptr", arg: 1, scope: !1138, file: !1107, line: 116, type: !885)
!1138 = distinct !DISubprogram(name: "dealloc", linkageName: "_ZN5alloc5alloc7dealloc17h191b22cbf0c54946E", scope: !67, file: !1107, line: 116, type: !1139, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1141)
!1139 = !DISubroutineType(types: !1140)
!1140 = !{null, !885, !855}
!1141 = !{!1137, !1142}
!1142 = !DILocalVariable(name: "layout", scope: !1138, file: !1107, line: 116, type: !855, align: 8)
!1143 = !DILocation(line: 116, column: 23, scope: !1138, inlinedAt: !1144)
!1144 = !DILocation(line: 254, column: 22, scope: !1106)
!1145 = !DILocation(line: 254, column: 44, scope: !1106)
!1146 = !DILocation(line: 116, column: 37, scope: !1138, inlinedAt: !1144)
!1147 = !DILocalVariable(name: "self", scope: !1148, file: !943, line: 128, type: !1131, align: 8)
!1148 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hd7bb44fa9a6c7518E", scope: !855, file: !943, line: 128, type: !1126, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1129, retainedNodes: !1149)
!1149 = !{!1147}
!1150 = !DILocation(line: 128, column: 23, scope: !1148, inlinedAt: !1151)
!1151 = !DILocation(line: 117, column: 41, scope: !1138, inlinedAt: !1144)
!1152 = !DILocalVariable(name: "self", scope: !1153, file: !943, line: 139, type: !1131, align: 8)
!1153 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h3501ef08a6d4167eE", scope: !855, file: !943, line: 139, type: !1126, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1154, retainedNodes: !1155)
!1154 = !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h3501ef08a6d4167eE", scope: !855, file: !943, line: 139, type: !1126, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!1155 = !{!1152}
!1156 = !DILocation(line: 139, column: 24, scope: !1153, inlinedAt: !1157)
!1157 = !DILocation(line: 117, column: 56, scope: !1138, inlinedAt: !1144)
!1158 = !DILocalVariable(name: "self", arg: 1, scope: !1159, file: !953, line: 95, type: !861)
!1159 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h1f95a4173f2422afE", scope: !861, file: !953, line: 95, type: !1160, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1162, retainedNodes: !1163)
!1160 = !DISubroutineType(types: !1161)
!1161 = !{!9, !861}
!1162 = !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h1f95a4173f2422afE", scope: !861, file: !953, line: 95, type: !1160, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!1163 = !{!1158}
!1164 = !DILocation(line: 95, column: 27, scope: !1159, inlinedAt: !1165)
!1165 = !DILocation(line: 140, column: 20, scope: !1153, inlinedAt: !1157)
!1166 = !DILocation(line: 96, column: 9, scope: !1159, inlinedAt: !1165)
!1167 = !DILocation(line: 117, column: 14, scope: !1138, inlinedAt: !1144)
!1168 = !DILocation(line: 256, column: 6, scope: !1106)
!1169 = distinct !DISubprogram(name: "drop", linkageName: "_ZN68_$LT$alloc..ffi..c_str..CString$u20$as$u20$core..ops..drop..Drop$GT$4drop17h7bb80f0c31a9dc58E", scope: !1170, file: !620, line: 701, type: !1171, scopeLine: 701, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1174)
!1170 = !DINamespace(name: "{impl#2}", scope: !33)
!1171 = !DISubroutineType(types: !1172)
!1172 = !{null, !1173}
!1173 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::ffi::c_str::CString", baseType: !458, size: 64, align: 64, dwarfAddressSpace: 0)
!1174 = !{!1175}
!1175 = !DILocalVariable(name: "self", arg: 1, scope: !1169, file: !620, line: 701, type: !1173)
!1176 = !DILocation(line: 695, column: 51, scope: !1177, inlinedAt: !1189)
!1177 = distinct !DISubprogram(name: "get_unchecked_mut<u8, usize>", linkageName: "_ZN4core5slice29_$LT$impl$u20$$u5b$T$u5d$$GT$17get_unchecked_mut17h022ad8fce81e6bb0E", scope: !1179, file: !1178, line: 695, type: !1181, scopeLine: 695, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !1187, retainedNodes: !1184)
!1178 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/slice/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "0e4d4565deba429279dd63f12c3964fc")
!1179 = !DINamespace(name: "{impl#0}", scope: !1180)
!1180 = !DINamespace(name: "slice", scope: !50)
!1181 = !DISubroutineType(types: !1182)
!1182 = !{!1183, !761, !9}
!1183 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut u8", baseType: !58, size: 64, align: 64, dwarfAddressSpace: 0)
!1184 = !{!1185, !1186}
!1185 = !DILocalVariable(name: "self", arg: 1, scope: !1177, file: !1178, line: 695, type: !662)
!1186 = !DILocalVariable(name: "index", scope: !1177, file: !1178, line: 695, type: !9, align: 8)
!1187 = !{!60, !1188}
!1188 = !DITemplateTypeParameter(name: "I", type: !9)
!1189 = !DILocation(line: 703, column: 25, scope: !1169)
!1190 = !DILocation(line: 246, column: 33, scope: !1191, inlinedAt: !1202)
!1191 = distinct !DISubprogram(name: "get_unchecked_mut<u8>", linkageName: "_ZN75_$LT$usize$u20$as$u20$core..slice..index..SliceIndex$LT$$u5b$T$u5d$$GT$$GT$17get_unchecked_mut17ha8d46d04535733e9E", scope: !1193, file: !1192, line: 246, type: !1195, scopeLine: 246, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1197)
!1192 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/slice/index.rs", directory: "", checksumkind: CSK_MD5, checksum: "2d8902f47e6e51d421a0aa3542006c3f")
!1193 = !DINamespace(name: "{impl#2}", scope: !1194)
!1194 = !DINamespace(name: "index", scope: !1180)
!1195 = !DISubroutineType(types: !1196)
!1196 = !{!885, !9, !648}
!1197 = !{!1198, !1199, !1200}
!1198 = !DILocalVariable(name: "self", scope: !1191, file: !1192, line: 246, type: !9, align: 8)
!1199 = !DILocalVariable(name: "slice", arg: 2, scope: !1191, file: !1192, line: 246, type: !648)
!1200 = !DILocalVariable(name: "this", scope: !1201, file: !1192, line: 247, type: !9, align: 8)
!1201 = distinct !DILexicalBlock(scope: !1191, file: !1192, line: 247, column: 9)
!1202 = !DILocation(line: 702, column: 30, scope: !1177, inlinedAt: !1189)
!1203 = !DILocation(line: 247, column: 13, scope: !1201, inlinedAt: !1202)
!1204 = !DILocation(line: 250, column: 13, scope: !1205, inlinedAt: !1213)
!1205 = !DILexicalBlockFile(scope: !1206, file: !1192, discriminator: 0)
!1206 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN75_$LT$usize$u20$as$u20$core..slice..index..SliceIndex$LT$$u5b$T$u5d$$GT$$GT$17get_unchecked_mut7runtime17h71153b34a1336d3aE", scope: !1207, file: !963, line: 2507, type: !1208, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1210)
!1207 = !DINamespace(name: "get_unchecked_mut", scope: !1193)
!1208 = !DISubroutineType(types: !1209)
!1209 = !{null, !9, !648}
!1210 = !{!1211, !1212}
!1211 = !DILocalVariable(name: "this", scope: !1205, file: !1192, line: 250, type: !9, align: 8)
!1212 = !DILocalVariable(name: "slice", arg: 2, scope: !1205, file: !1192, line: 250, type: !648)
!1213 = !DILocation(line: 2519, column: 13, scope: !1214, inlinedAt: !1202)
!1214 = !DILexicalBlockFile(scope: !1201, file: !963, discriminator: 0)
!1215 = !DILocation(line: 1016, column: 35, scope: !1216, inlinedAt: !1222)
!1216 = distinct !DISubprogram(name: "add<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$3add17h25f06e55c12fbee1E", scope: !1046, file: !1045, line: 1016, type: !1217, scopeLine: 1016, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1219)
!1217 = !DISubroutineType(types: !1218)
!1218 = !{!885, !885, !9}
!1219 = !{!1220, !1221}
!1220 = !DILocalVariable(name: "self", arg: 1, scope: !1216, file: !1045, line: 1016, type: !885)
!1221 = !DILocalVariable(name: "count", scope: !1216, file: !1045, line: 1016, type: !9, align: 8)
!1222 = !DILocation(line: 254, column: 32, scope: !1201, inlinedAt: !1202)
!1223 = !DILocation(line: 701, column: 13, scope: !1169)
!1224 = !DILocation(line: 703, column: 14, scope: !1169)
!1225 = !DILocation(line: 695, column: 40, scope: !1177, inlinedAt: !1189)
!1226 = !DILocation(line: 702, column: 48, scope: !1177, inlinedAt: !1189)
!1227 = !DILocation(line: 246, column: 39, scope: !1191, inlinedAt: !1202)
!1228 = !DILocalVariable(name: "self", arg: 1, scope: !1229, file: !1045, line: 1879, type: !648)
!1229 = distinct !DISubprogram(name: "len<u8>", linkageName: "_ZN4core3ptr7mut_ptr41_$LT$impl$u20$$BP$mut$u20$$u5b$T$u5d$$GT$3len17h3eb2bb91bd99358dE", scope: !1230, file: !1045, line: 1879, type: !1231, scopeLine: 1879, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1233)
!1230 = !DINamespace(name: "{impl#1}", scope: !1047)
!1231 = !DISubroutineType(types: !1232)
!1232 = !{!9, !648}
!1233 = !{!1228}
!1234 = !DILocation(line: 1879, column: 22, scope: !1229, inlinedAt: !1235)
!1235 = !DILocation(line: 252, column: 67, scope: !1205, inlinedAt: !1213)
!1236 = !DILocalVariable(name: "self", arg: 1, scope: !1237, file: !1045, line: 2015, type: !648)
!1237 = distinct !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr7mut_ptr41_$LT$impl$u20$$BP$mut$u20$$u5b$T$u5d$$GT$10as_mut_ptr17hf51e1a7ad3a998fbE", scope: !1230, file: !1045, line: 2015, type: !1238, scopeLine: 2015, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1240)
!1238 = !DISubroutineType(types: !1239)
!1239 = !{!885, !648}
!1240 = !{!1236}
!1241 = !DILocation(line: 2015, column: 29, scope: !1237, inlinedAt: !1242)
!1242 = !DILocation(line: 254, column: 19, scope: !1201, inlinedAt: !1202)
!1243 = !DILocation(line: 2016, column: 9, scope: !1237, inlinedAt: !1242)
!1244 = !DILocation(line: 1016, column: 29, scope: !1216, inlinedAt: !1222)
!1245 = !DILocation(line: 1021, column: 18, scope: !1216, inlinedAt: !1222)
!1246 = !DILocation(line: 703, column: 13, scope: !1169)
!1247 = !DILocation(line: 705, column: 6, scope: !1169)
!1248 = distinct !DISubprogram(name: "drop<u8, alloc::alloc::Global>", linkageName: "_ZN70_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h968748e7f4e0c3f1E", scope: !1250, file: !1249, line: 3008, type: !1251, scopeLine: 3008, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, retainedNodes: !1254)
!1249 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/vec/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "a88074f743962c5fca8d265b1ebd71bf")
!1250 = !DINamespace(name: "{impl#24}", scope: !40)
!1251 = !DISubroutineType(types: !1252)
!1252 = !{null, !1253}
!1253 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::vec::Vec<u8, alloc::alloc::Global>", baseType: !39, size: 64, align: 64, dwarfAddressSpace: 0)
!1254 = !{!1255}
!1255 = !DILocalVariable(name: "self", arg: 1, scope: !1248, file: !1249, line: 3008, type: !1253)
!1256 = !DILocation(line: 3008, column: 13, scope: !1248)
!1257 = !DILocalVariable(name: "self", arg: 1, scope: !1258, file: !1249, line: 1270, type: !1253)
!1258 = distinct !DISubprogram(name: "as_mut_ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$10as_mut_ptr17hd4c87c30e4d4f0d8E", scope: !39, file: !1249, line: 1270, type: !1259, scopeLine: 1270, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, declaration: !1261, retainedNodes: !1262)
!1259 = !DISubroutineType(types: !1260)
!1260 = !{!885, !1253}
!1261 = !DISubprogram(name: "as_mut_ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$10as_mut_ptr17hd4c87c30e4d4f0d8E", scope: !39, file: !1249, line: 1270, type: !1259, scopeLine: 1270, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !68)
!1262 = !{!1257}
!1263 = !DILocation(line: 1270, column: 23, scope: !1258, inlinedAt: !1264)
!1264 = !DILocation(line: 3013, column: 67, scope: !1248)
!1265 = !DILocalVariable(name: "self", scope: !1266, file: !840, line: 222, type: !482, align: 8)
!1266 = distinct !DISubprogram(name: "ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$3ptr17h7140c69c1e7546b9E", scope: !43, file: !840, line: 222, type: !1267, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, declaration: !1269, retainedNodes: !1270)
!1267 = !DISubroutineType(types: !1268)
!1268 = !{!885, !869}
!1269 = !DISubprogram(name: "ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$3ptr17h7140c69c1e7546b9E", scope: !43, file: !840, line: 222, type: !1267, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !68)
!1270 = !{!1265}
!1271 = !DILocation(line: 222, column: 16, scope: !1266, inlinedAt: !1272)
!1272 = !DILocation(line: 1273, column: 18, scope: !1258, inlinedAt: !1264)
!1273 = !DILocalVariable(name: "self", scope: !1274, file: !770, line: 106, type: !47, align: 8)
!1274 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hd09619d79e1f7780E", scope: !47, file: !770, line: 106, type: !920, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !922, retainedNodes: !1275)
!1275 = !{!1273}
!1276 = !DILocation(line: 106, column: 25, scope: !1274, inlinedAt: !1277)
!1277 = !DILocation(line: 223, column: 18, scope: !1266, inlinedAt: !1272)
!1278 = !DILocation(line: 223, column: 9, scope: !1266, inlinedAt: !1272)
!1279 = !DILocalVariable(name: "self", arg: 1, scope: !1280, file: !800, line: 325, type: !53)
!1280 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h300b3341253498e1E", scope: !53, file: !800, line: 325, type: !883, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !886, retainedNodes: !1281)
!1281 = !{!1279}
!1282 = !DILocation(line: 325, column: 25, scope: !1280, inlinedAt: !1283)
!1283 = !DILocation(line: 107, column: 22, scope: !1274, inlinedAt: !1277)
!1284 = !DILocation(line: 326, column: 9, scope: !1280, inlinedAt: !1283)
!1285 = !DILocalVariable(name: "data", arg: 1, scope: !1286, file: !445, line: 773, type: !885)
!1286 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17h8c7ec2ef7cc9478fE", scope: !49, file: !445, line: 773, type: !1287, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1289)
!1287 = !DISubroutineType(types: !1288)
!1288 = !{!648, !885, !9}
!1289 = !{!1285, !1290}
!1290 = !DILocalVariable(name: "len", arg: 2, scope: !1286, file: !445, line: 773, type: !9)
!1291 = !DILocation(line: 773, column: 42, scope: !1286, inlinedAt: !1292)
!1292 = !DILocation(line: 3013, column: 32, scope: !1248)
!1293 = !DILocalVariable(name: "self", arg: 1, scope: !1294, file: !1045, line: 58, type: !885)
!1294 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h172d2c43da20a2a6E", scope: !1046, file: !1045, line: 58, type: !1295, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !1299, retainedNodes: !1298)
!1295 = !DISubroutineType(types: !1296)
!1296 = !{!1297, !885}
!1297 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut ()", baseType: !7, size: 64, align: 64, dwarfAddressSpace: 0)
!1298 = !{!1293}
!1299 = !{!60, !604}
!1300 = !DILocation(line: 58, column: 26, scope: !1294, inlinedAt: !1301)
!1301 = !DILocation(line: 774, column: 29, scope: !1286, inlinedAt: !1292)
!1302 = !DILocation(line: 3013, column: 81, scope: !1248)
!1303 = !DILocation(line: 773, column: 56, scope: !1286, inlinedAt: !1292)
!1304 = !DILocalVariable(name: "metadata", arg: 2, scope: !1305, file: !1306, line: 130, type: !9)
!1305 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17h0bbc6e36720cdde8E", scope: !1307, file: !1306, line: 128, type: !1308, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1310)
!1306 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/metadata.rs", directory: "", checksumkind: CSK_MD5, checksum: "02a0aa93591cf45ea40bc18b5bf8fc0d")
!1307 = !DINamespace(name: "metadata", scope: !49)
!1308 = !DISubroutineType(types: !1309)
!1309 = !{!648, !1297, !9}
!1310 = !{!1311, !1304}
!1311 = !DILocalVariable(name: "data_address", arg: 1, scope: !1305, file: !1306, line: 129, type: !1297)
!1312 = !DILocation(line: 130, column: 5, scope: !1305, inlinedAt: !1313)
!1313 = !DILocation(line: 774, column: 5, scope: !1286, inlinedAt: !1292)
!1314 = !DILocation(line: 59, column: 9, scope: !1294, inlinedAt: !1301)
!1315 = !DILocation(line: 129, column: 5, scope: !1305, inlinedAt: !1313)
!1316 = !DILocation(line: 135, column: 36, scope: !1305, inlinedAt: !1313)
!1317 = !DILocation(line: 135, column: 14, scope: !1305, inlinedAt: !1313)
!1318 = !DILocation(line: 3016, column: 6, scope: !1248)
!1319 = distinct !DISubprogram(name: "drop<[u8], alloc::alloc::Global>", linkageName: "_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hbfb7fbef7908cc7fE", scope: !1320, file: !639, line: 1227, type: !1321, scopeLine: 1227, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, retainedNodes: !1324)
!1320 = !DINamespace(name: "{impl#8}", scope: !642)
!1321 = !DISubroutineType(types: !1322)
!1322 = !{null, !1323}
!1323 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::boxed::Box<[u8], alloc::alloc::Global>", baseType: !461, size: 64, align: 64, dwarfAddressSpace: 0)
!1324 = !{!1325, !1326, !1328}
!1325 = !DILocalVariable(name: "self", arg: 1, scope: !1319, file: !639, line: 1227, type: !1323)
!1326 = !DILocalVariable(name: "ptr", scope: !1327, file: !639, line: 1230, type: !656, align: 8)
!1327 = distinct !DILexicalBlock(scope: !1319, file: !639, line: 1230, column: 9)
!1328 = !DILocalVariable(name: "layout", scope: !1329, file: !639, line: 1233, type: !855, align: 8)
!1329 = distinct !DILexicalBlock(scope: !1327, file: !639, line: 1233, column: 13)
!1330 = !DILocation(line: 1227, column: 13, scope: !1319)
!1331 = !DILocation(line: 1233, column: 17, scope: !1329)
!1332 = !DILocalVariable(name: "self", arg: 1, scope: !1333, file: !943, line: 128, type: !1131)
!1333 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hd7bb44fa9a6c7518E", scope: !855, file: !943, line: 128, type: !1126, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1129, retainedNodes: !1334)
!1334 = !{!1332}
!1335 = !DILocation(line: 128, column: 23, scope: !1333, inlinedAt: !1336)
!1336 = !DILocation(line: 1234, column: 23, scope: !1329)
!1337 = !DILocalVariable(name: "self", arg: 1, scope: !1338, file: !800, line: 325, type: !53)
!1338 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h300b3341253498e1E", scope: !53, file: !800, line: 325, type: !883, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !886, retainedNodes: !1339)
!1339 = !{!1337}
!1340 = !DILocation(line: 325, column: 25, scope: !1338, inlinedAt: !1341)
!1341 = !DILocation(line: 142, column: 60, scope: !1342, inlinedAt: !1348)
!1342 = distinct !DISubprogram(name: "cast<[u8], u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17h7ee7c584d66d8acbE", scope: !656, file: !770, line: 139, type: !1343, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !894, declaration: !1345, retainedNodes: !1346)
!1343 = !DISubroutineType(types: !1344)
!1344 = !{!47, !656}
!1345 = !DISubprogram(name: "cast<[u8], u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17h7ee7c584d66d8acbE", scope: !656, file: !770, line: 139, type: !1343, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !894)
!1346 = !{!1347}
!1347 = !DILocalVariable(name: "self", scope: !1342, file: !770, line: 139, type: !656, align: 8)
!1348 = !DILocation(line: 1235, column: 50, scope: !1329)
!1349 = !DILocalVariable(name: "unique", scope: !1350, file: !800, line: 796, type: !47, align: 8)
!1350 = distinct !DISubprogram(name: "from<u8>", linkageName: "_ZN119_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..unique..Unique$LT$T$GT$$GT$$GT$4from17h08760757f035a95fE", scope: !914, file: !800, line: 796, type: !904, scopeLine: 796, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1351)
!1351 = !{!1349}
!1352 = !DILocation(line: 796, column: 13, scope: !1350, inlinedAt: !1353)
!1353 = !DILocation(line: 1235, column: 35, scope: !1329)
!1354 = !DILocalVariable(name: "self", scope: !1355, file: !770, line: 106, type: !47, align: 8)
!1355 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hd09619d79e1f7780E", scope: !47, file: !770, line: 106, type: !920, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !922, retainedNodes: !1356)
!1356 = !{!1354}
!1357 = !DILocation(line: 106, column: 25, scope: !1355, inlinedAt: !1358)
!1358 = !DILocation(line: 799, column: 48, scope: !1350, inlinedAt: !1353)
!1359 = !DILocalVariable(name: "self", arg: 1, scope: !1360, file: !800, line: 325, type: !53)
!1360 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h300b3341253498e1E", scope: !53, file: !800, line: 325, type: !883, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !886, retainedNodes: !1361)
!1361 = !{!1359}
!1362 = !DILocation(line: 325, column: 25, scope: !1360, inlinedAt: !1363)
!1363 = !DILocation(line: 107, column: 22, scope: !1355, inlinedAt: !1358)
!1364 = !DILocation(line: 1230, column: 13, scope: !1327)
!1365 = !DILocalVariable(name: "self", scope: !1366, file: !770, line: 106, type: !656, align: 8)
!1366 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h0991078fb6f1d367E", scope: !656, file: !770, line: 106, type: !771, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !773, retainedNodes: !1367)
!1367 = !{!1365}
!1368 = !DILocation(line: 106, column: 25, scope: !1366, inlinedAt: !1369)
!1369 = !DILocation(line: 1233, column: 52, scope: !1327)
!1370 = !DILocation(line: 139, column: 26, scope: !1342, inlinedAt: !1348)
!1371 = !DILocation(line: 1230, column: 19, scope: !1319)
!1372 = !DILocalVariable(name: "self", arg: 1, scope: !1373, file: !800, line: 325, type: !659)
!1373 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h8248403153ab7cdbE", scope: !659, file: !800, line: 325, type: !801, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !803, retainedNodes: !1374)
!1374 = !{!1372}
!1375 = !DILocation(line: 325, column: 25, scope: !1373, inlinedAt: !1376)
!1376 = !DILocation(line: 107, column: 22, scope: !1366, inlinedAt: !1369)
!1377 = !DILocalVariable(name: "self", arg: 1, scope: !1378, file: !800, line: 448, type: !659)
!1378 = distinct !DISubprogram(name: "cast<[u8], u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h8148460049f11e00E", scope: !659, file: !800, line: 448, type: !1379, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !894, declaration: !1381, retainedNodes: !1382)
!1379 = !DISubroutineType(types: !1380)
!1380 = !{!53, !659}
!1381 = !DISubprogram(name: "cast<[u8], u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h8148460049f11e00E", scope: !659, file: !800, line: 448, type: !1379, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !894)
!1382 = !{!1377}
!1383 = !DILocation(line: 448, column: 26, scope: !1378, inlinedAt: !1384)
!1384 = !DILocation(line: 142, column: 53, scope: !1342, inlinedAt: !1348)
!1385 = !DILocalVariable(name: "self", arg: 1, scope: !1386, file: !800, line: 325, type: !659)
!1386 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h8248403153ab7cdbE", scope: !659, file: !800, line: 325, type: !801, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !803, retainedNodes: !1387)
!1387 = !{!1385}
!1388 = !DILocation(line: 325, column: 25, scope: !1386, inlinedAt: !1389)
!1389 = !DILocation(line: 450, column: 46, scope: !1378, inlinedAt: !1384)
!1390 = !DILocation(line: 1233, column: 48, scope: !1327)
!1391 = !DILocalVariable(name: "t", arg: 1, scope: !1392, file: !943, line: 197, type: !662)
!1392 = distinct !DISubprogram(name: "for_value_raw<[u8]>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17h925ab632aa6aadb0E", scope: !855, file: !943, line: 197, type: !1393, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !1395, retainedNodes: !1396)
!1393 = !DISubroutineType(types: !1394)
!1394 = !{!855, !662}
!1395 = !DISubprogram(name: "for_value_raw<[u8]>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17h925ab632aa6aadb0E", scope: !855, file: !943, line: 197, type: !1393, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!1396 = !{!1391, !1397, !1399}
!1397 = !DILocalVariable(name: "size", scope: !1398, file: !943, line: 199, type: !9, align: 8)
!1398 = distinct !DILexicalBlock(scope: !1392, file: !943, line: 199, column: 9)
!1399 = !DILocalVariable(name: "align", scope: !1398, file: !943, line: 199, type: !9, align: 8)
!1400 = !DILocation(line: 197, column: 50, scope: !1392, inlinedAt: !1401)
!1401 = !DILocation(line: 1233, column: 26, scope: !1327)
!1402 = !DILocalVariable(name: "val", arg: 1, scope: !1403, file: !936, line: 392, type: !662)
!1403 = distinct !DISubprogram(name: "size_of_val_raw<[u8]>", linkageName: "_ZN4core3mem15size_of_val_raw17h21cfcbce03fbc2ccE", scope: !711, file: !936, line: 392, type: !1404, scopeLine: 392, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1406)
!1404 = !DISubroutineType(types: !1405)
!1405 = !{!9, !662}
!1406 = !{!1402}
!1407 = !DILocation(line: 392, column: 48, scope: !1403, inlinedAt: !1408)
!1408 = !DILocation(line: 199, column: 39, scope: !1392, inlinedAt: !1401)
!1409 = !DILocalVariable(name: "val", arg: 1, scope: !1410, file: !936, line: 534, type: !662)
!1410 = distinct !DISubprogram(name: "align_of_val_raw<[u8]>", linkageName: "_ZN4core3mem16align_of_val_raw17hc8f6129286ac9a88E", scope: !711, file: !936, line: 534, type: !1404, scopeLine: 534, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1411)
!1411 = !{!1409}
!1412 = !DILocation(line: 534, column: 49, scope: !1410, inlinedAt: !1413)
!1413 = !DILocation(line: 199, column: 64, scope: !1392, inlinedAt: !1401)
!1414 = !DILocation(line: 394, column: 14, scope: !1403, inlinedAt: !1408)
!1415 = !DILocation(line: 536, column: 14, scope: !1410, inlinedAt: !1413)
!1416 = !DILocation(line: 199, column: 38, scope: !1392, inlinedAt: !1401)
!1417 = !DILocation(line: 199, column: 14, scope: !1398, inlinedAt: !1401)
!1418 = !DILocalVariable(name: "size", arg: 1, scope: !1419, file: !943, line: 118, type: !9)
!1419 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h0de54cc61ee0af8fE", scope: !855, file: !943, line: 118, type: !944, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !946, retainedNodes: !1420)
!1420 = !{!1418, !1421}
!1421 = !DILocalVariable(name: "align", arg: 2, scope: !1419, file: !943, line: 118, type: !9)
!1422 = !DILocation(line: 118, column: 51, scope: !1419, inlinedAt: !1423)
!1423 = !DILocation(line: 201, column: 18, scope: !1398, inlinedAt: !1401)
!1424 = !DILocation(line: 199, column: 20, scope: !1398, inlinedAt: !1401)
!1425 = !DILocation(line: 118, column: 64, scope: !1419, inlinedAt: !1423)
!1426 = !DILocalVariable(name: "align", arg: 1, scope: !1427, file: !953, line: 77, type: !9)
!1427 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h1d3baefb531e3ff4E", scope: !861, file: !953, line: 77, type: !954, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !956, retainedNodes: !1428)
!1428 = !{!1426}
!1429 = !DILocation(line: 77, column: 39, scope: !1427, inlinedAt: !1430)
!1430 = !DILocation(line: 120, column: 40, scope: !1419, inlinedAt: !1423)
!1431 = !DILocalVariable(name: "align", arg: 1, scope: !1432, file: !953, line: 80, type: !9)
!1432 = !DILexicalBlockFile(scope: !1433, file: !953, discriminator: 0)
!1433 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !964, file: !963, line: 2507, type: !966, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1434)
!1434 = !{!1431}
!1435 = !DILocation(line: 80, column: 13, scope: !1432, inlinedAt: !1436)
!1436 = !DILocation(line: 2519, column: 13, scope: !1437, inlinedAt: !1430)
!1437 = !DILexicalBlockFile(scope: !1427, file: !963, discriminator: 0)
!1438 = !DILocalVariable(name: "self", arg: 1, scope: !1439, file: !974, line: 1267, type: !9)
!1439 = !DILexicalBlockFile(scope: !1440, file: !974, discriminator: 0)
!1440 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !977, file: !976, line: 2169, type: !979, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1441)
!1441 = !{!1438}
!1442 = !DILocation(line: 1267, column: 5, scope: !1439, inlinedAt: !1443)
!1443 = !DILocation(line: 82, column: 41, scope: !1432, inlinedAt: !1436)
!1444 = !DILocalVariable(name: "self", arg: 1, scope: !1445, file: !974, line: 1267, type: !9)
!1445 = !DILexicalBlockFile(scope: !1446, file: !974, discriminator: 0)
!1446 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !977, file: !976, line: 106, type: !988, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1447)
!1447 = !{!1444}
!1448 = !DILocation(line: 1267, column: 5, scope: !1445, inlinedAt: !1449)
!1449 = !DILocation(line: 2170, column: 18, scope: !1440, inlinedAt: !1443)
!1450 = !DILocation(line: 120, column: 18, scope: !1419, inlinedAt: !1423)
!1451 = !DILocation(line: 129, column: 9, scope: !1333, inlinedAt: !1336)
!1452 = !DILocation(line: 1234, column: 16, scope: !1329)
!1453 = !DILocation(line: 1234, column: 13, scope: !1329)
!1454 = !DILocation(line: 450, column: 41, scope: !1378, inlinedAt: !1384)
!1455 = !DILocalVariable(name: "ptr", arg: 1, scope: !1456, file: !800, line: 197, type: !885)
!1456 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h91417a733ad299cdE", scope: !53, file: !800, line: 197, type: !1026, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !1028, retainedNodes: !1457)
!1457 = !{!1455}
!1458 = !DILocation(line: 197, column: 39, scope: !1456, inlinedAt: !1459)
!1459 = !DILocation(line: 450, column: 18, scope: !1378, inlinedAt: !1384)
!1460 = !DILocalVariable(name: "ptr", arg: 1, scope: !1461, file: !800, line: 200, type: !885)
!1461 = !DILexicalBlockFile(scope: !1462, file: !800, discriminator: 0)
!1462 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17he8e4cf09b27ebb96E", scope: !1035, file: !963, line: 2507, type: !1037, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1463)
!1463 = !{!1460}
!1464 = !DILocation(line: 200, column: 13, scope: !1461, inlinedAt: !1465)
!1465 = !DILocation(line: 2519, column: 13, scope: !1466, inlinedAt: !1459)
!1466 = !DILexicalBlockFile(scope: !1456, file: !963, discriminator: 0)
!1467 = !DILocalVariable(name: "self", arg: 1, scope: !1468, file: !1045, line: 34, type: !885)
!1468 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h80cb56f77561bbb0E", scope: !1046, file: !1045, line: 34, type: !1048, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1469)
!1469 = !{!1467}
!1470 = !DILocation(line: 34, column: 26, scope: !1468, inlinedAt: !1471)
!1471 = !DILocation(line: 200, column: 138, scope: !1461, inlinedAt: !1465)
!1472 = !DILocation(line: 201, column: 13, scope: !1456, inlinedAt: !1459)
!1473 = !DILocation(line: 326, column: 9, scope: !1338, inlinedAt: !1341)
!1474 = !DILocalVariable(name: "ptr", arg: 1, scope: !1475, file: !770, line: 88, type: !885)
!1475 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h24bf0ded90461dfeE", scope: !47, file: !770, line: 88, type: !1057, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !1059, retainedNodes: !1476)
!1476 = !{!1474}
!1477 = !DILocation(line: 88, column: 39, scope: !1475, inlinedAt: !1478)
!1478 = !DILocation(line: 142, column: 18, scope: !1342, inlinedAt: !1348)
!1479 = !DILocalVariable(name: "ptr", arg: 1, scope: !1480, file: !800, line: 197, type: !885)
!1480 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h91417a733ad299cdE", scope: !53, file: !800, line: 197, type: !1026, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !1028, retainedNodes: !1481)
!1481 = !{!1479}
!1482 = !DILocation(line: 197, column: 39, scope: !1480, inlinedAt: !1483)
!1483 = !DILocation(line: 90, column: 36, scope: !1475, inlinedAt: !1478)
!1484 = !DILocalVariable(name: "ptr", arg: 1, scope: !1485, file: !800, line: 200, type: !885)
!1485 = !DILexicalBlockFile(scope: !1486, file: !800, discriminator: 0)
!1486 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17he8e4cf09b27ebb96E", scope: !1035, file: !963, line: 2507, type: !1037, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1487)
!1487 = !{!1484}
!1488 = !DILocation(line: 200, column: 13, scope: !1485, inlinedAt: !1489)
!1489 = !DILocation(line: 2519, column: 13, scope: !1490, inlinedAt: !1483)
!1490 = !DILexicalBlockFile(scope: !1480, file: !963, discriminator: 0)
!1491 = !DILocalVariable(name: "self", arg: 1, scope: !1492, file: !1045, line: 34, type: !885)
!1492 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h80cb56f77561bbb0E", scope: !1046, file: !1045, line: 34, type: !1048, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1493)
!1493 = !{!1491}
!1494 = !DILocation(line: 34, column: 26, scope: !1492, inlinedAt: !1495)
!1495 = !DILocation(line: 200, column: 138, scope: !1485, inlinedAt: !1489)
!1496 = !DILocation(line: 201, column: 13, scope: !1480, inlinedAt: !1483)
!1497 = !DILocation(line: 326, column: 9, scope: !1360, inlinedAt: !1363)
!1498 = !DILocalVariable(name: "ptr", arg: 1, scope: !1499, file: !800, line: 197, type: !885)
!1499 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h91417a733ad299cdE", scope: !53, file: !800, line: 197, type: !1026, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !1028, retainedNodes: !1500)
!1500 = !{!1498}
!1501 = !DILocation(line: 197, column: 39, scope: !1499, inlinedAt: !1502)
!1502 = !DILocation(line: 799, column: 18, scope: !1350, inlinedAt: !1353)
!1503 = !DILocalVariable(name: "ptr", arg: 1, scope: !1504, file: !800, line: 200, type: !885)
!1504 = !DILexicalBlockFile(scope: !1505, file: !800, discriminator: 0)
!1505 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17he8e4cf09b27ebb96E", scope: !1035, file: !963, line: 2507, type: !1037, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1506)
!1506 = !{!1503}
!1507 = !DILocation(line: 200, column: 13, scope: !1504, inlinedAt: !1508)
!1508 = !DILocation(line: 2519, column: 13, scope: !1509, inlinedAt: !1502)
!1509 = !DILexicalBlockFile(scope: !1499, file: !963, discriminator: 0)
!1510 = !DILocalVariable(name: "self", arg: 1, scope: !1511, file: !1045, line: 34, type: !885)
!1511 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h80cb56f77561bbb0E", scope: !1046, file: !1045, line: 34, type: !1048, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1512)
!1512 = !{!1510}
!1513 = !DILocation(line: 34, column: 26, scope: !1511, inlinedAt: !1514)
!1514 = !DILocation(line: 200, column: 138, scope: !1504, inlinedAt: !1508)
!1515 = !DILocation(line: 201, column: 13, scope: !1499, inlinedAt: !1502)
!1516 = !DILocation(line: 1235, column: 17, scope: !1329)
!1517 = !DILocation(line: 1238, column: 6, scope: !1319)
!1518 = distinct !DISubprogram(name: "drop<u8, alloc::alloc::Global>", linkageName: "_ZN77_$LT$alloc..raw_vec..RawVec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hc86e45256738b0a2E", scope: !1519, file: !840, line: 493, type: !1520, scopeLine: 493, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, retainedNodes: !1523)
!1519 = !DINamespace(name: "{impl#3}", scope: !44)
!1520 = !DISubroutineType(types: !1521)
!1521 = !{null, !1522}
!1522 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::raw_vec::RawVec<u8, alloc::alloc::Global>", baseType: !43, size: 64, align: 64, dwarfAddressSpace: 0)
!1523 = !{!1524, !1525, !1527}
!1524 = !DILocalVariable(name: "self", arg: 1, scope: !1518, file: !840, line: 493, type: !1522)
!1525 = !DILocalVariable(name: "ptr", scope: !1526, file: !840, line: 494, type: !53, align: 8)
!1526 = distinct !DILexicalBlock(scope: !1518, file: !840, line: 494, column: 60)
!1527 = !DILocalVariable(name: "layout", scope: !1526, file: !840, line: 494, type: !855, align: 8)
!1528 = !DILocation(line: 493, column: 13, scope: !1518)
!1529 = !DILocation(line: 494, column: 38, scope: !1526)
!1530 = !DILocation(line: 494, column: 16, scope: !1526)
!1531 = !{i64 0, i64 -9223372036854775807}
!1532 = !DILocation(line: 494, column: 22, scope: !1526)
!1533 = !DILocation(line: 494, column: 27, scope: !1526)
!1534 = !DILocation(line: 495, column: 22, scope: !1526)
!1535 = !DILocation(line: 494, column: 9, scope: !1518)
!1536 = !DILocation(line: 497, column: 6, scope: !1518)
!1537 = distinct !DISubprogram(name: "main", linkageName: "_ZN16if_else_cf_cargo4main17h6cf670f1176ccb64E", scope: !1539, file: !1538, line: 7, type: !21, scopeLine: 7, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !77, templateParams: !23, retainedNodes: !1540)
!1538 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "85dd820ae8eb3fef279fd4b92322c538")
!1539 = !DINamespace(name: "if_else_cf_cargo", scope: null)
!1540 = !{!1541, !1543, !1545, !1547, !1549, !1551}
!1541 = !DILocalVariable(name: "a", scope: !1542, file: !1538, line: 9, type: !211, align: 4)
!1542 = distinct !DILexicalBlock(scope: !1537, file: !1538, line: 9, column: 5)
!1543 = !DILocalVariable(name: "b", scope: !1544, file: !1538, line: 10, type: !211, align: 4)
!1544 = distinct !DILexicalBlock(scope: !1542, file: !1538, line: 10, column: 5)
!1545 = !DILocalVariable(name: "c_string", scope: !1546, file: !1538, line: 12, type: !458, align: 8)
!1546 = distinct !DILexicalBlock(scope: !1544, file: !1538, line: 12, column: 5)
!1547 = !DILocalVariable(name: "ptr", scope: !1548, file: !1538, line: 14, type: !556, align: 8)
!1548 = distinct !DILexicalBlock(scope: !1546, file: !1538, line: 14, column: 5)
!1549 = !DILocalVariable(name: "c_str", scope: !1550, file: !1538, line: 30, type: !458, align: 8)
!1550 = distinct !DILexicalBlock(scope: !1548, file: !1538, line: 30, column: 5)
!1551 = !DILocalVariable(name: "ptr", scope: !1552, file: !1538, line: 32, type: !556, align: 8)
!1552 = distinct !DILexicalBlock(scope: !1550, file: !1538, line: 32, column: 5)
!1553 = !DILocation(line: 9, column: 9, scope: !1542)
!1554 = !DILocation(line: 10, column: 9, scope: !1544)
!1555 = !DILocation(line: 14, column: 9, scope: !1548)
!1556 = !DILocation(line: 30, column: 9, scope: !1550)
!1557 = !DILocation(line: 9, column: 9, scope: !1537)
!1558 = !DILocation(line: 12, column: 20, scope: !1544)
!1559 = !DILocation(line: 12, column: 9, scope: !1546)
!1560 = !DILocation(line: 14, column: 15, scope: !1546)
!1561 = !DILocation(line: 15, column: 22, scope: !1548)
!1562 = !DILocation(line: 15, column: 12, scope: !1548)
!1563 = !DILocation(line: 18, column: 8, scope: !1548)
!1564 = !DILocation(line: 24, column: 9, scope: !1548)
!1565 = !DILocation(line: 19, column: 9, scope: !1548)
!1566 = !DILocation(line: 21, column: 42, scope: !1548)
!1567 = !DILocation(line: 21, column: 24, scope: !1548)
!1568 = !DILocation(line: 21, column: 46, scope: !1548)
!1569 = !DILocalVariable(name: "x", arg: 1, scope: !1570, file: !1571, line: 100, type: !555)
!1570 = distinct !DISubprogram(name: "new_debug<*mut i8>", linkageName: "_ZN4core3fmt2rt8Argument9new_debug17h6b43d5df8ffa12f9E", scope: !316, file: !1571, line: 100, type: !1572, scopeLine: 100, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !1575, declaration: !1574, retainedNodes: !1577)
!1571 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/fmt/rt.rs", directory: "", checksumkind: CSK_MD5, checksum: "31eddffc1303c18bd294e608e49a0de2")
!1572 = !DISubroutineType(types: !1573)
!1573 = !{!316, !555}
!1574 = !DISubprogram(name: "new_debug<*mut i8>", linkageName: "_ZN4core3fmt2rt8Argument9new_debug17h6b43d5df8ffa12f9E", scope: !316, file: !1571, line: 100, type: !1572, scopeLine: 100, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1575)
!1575 = !{!1576}
!1576 = !DITemplateTypeParameter(name: "T", type: !556)
!1577 = !{!1569}
!1578 = !DILocation(line: 100, column: 36, scope: !1570, inlinedAt: !1579)
!1579 = distinct !DILocation(line: 22, column: 9, scope: !1548)
!1580 = !DILocalVariable(name: "x", arg: 1, scope: !1581, file: !1571, line: 83, type: !555)
!1581 = distinct !DISubprogram(name: "new<*mut i8>", linkageName: "_ZN4core3fmt2rt8Argument3new17hf66a0fd59b543db4E", scope: !316, file: !1571, line: 83, type: !1582, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !1575, declaration: !1585, retainedNodes: !1586)
!1582 = !DISubroutineType(types: !1583)
!1583 = !{!316, !555, !1584}
!1584 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "fn(&*mut i8, &mut core::fmt::Formatter) -> core::result::Result<(), core::fmt::Error>", baseType: !553, size: 64, align: 64, dwarfAddressSpace: 0)
!1585 = !DISubprogram(name: "new<*mut i8>", linkageName: "_ZN4core3fmt2rt8Argument3new17hf66a0fd59b543db4E", scope: !316, file: !1571, line: 83, type: !1582, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1575)
!1586 = !{!1580, !1587}
!1587 = !DILocalVariable(name: "f", arg: 2, scope: !1581, file: !1571, line: 83, type: !1584)
!1588 = !DILocation(line: 83, column: 19, scope: !1581, inlinedAt: !1589)
!1589 = distinct !DILocation(line: 101, column: 9, scope: !1570, inlinedAt: !1579)
!1590 = !DILocation(line: 101, column: 22, scope: !1570, inlinedAt: !1579)
!1591 = !DILocation(line: 83, column: 29, scope: !1581, inlinedAt: !1589)
!1592 = !DILocation(line: 92, column: 18, scope: !1581, inlinedAt: !1589)
!1593 = !DILocation(line: 102, column: 6, scope: !1570, inlinedAt: !1579)
!1594 = !DILocation(line: 22, column: 9, scope: !1548)
!1595 = !DILocation(line: 30, column: 17, scope: !1548)
!1596 = !DILocation(line: 30, column: 48, scope: !1548)
!1597 = !DILocalVariable(name: "x", arg: 1, scope: !1598, file: !1571, line: 100, type: !731)
!1598 = distinct !DISubprogram(name: "new_debug<alloc::ffi::c_str::CString>", linkageName: "_ZN4core3fmt2rt8Argument9new_debug17h5bdd8db80da37503E", scope: !316, file: !1571, line: 100, type: !1599, scopeLine: 100, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !467, declaration: !1601, retainedNodes: !1602)
!1599 = !DISubroutineType(types: !1600)
!1600 = !{!316, !731}
!1601 = !DISubprogram(name: "new_debug<alloc::ffi::c_str::CString>", linkageName: "_ZN4core3fmt2rt8Argument9new_debug17h5bdd8db80da37503E", scope: !316, file: !1571, line: 100, type: !1599, scopeLine: 100, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !467)
!1602 = !{!1597}
!1603 = !DILocation(line: 100, column: 36, scope: !1598, inlinedAt: !1604)
!1604 = distinct !DILocation(line: 31, column: 5, scope: !1550)
!1605 = !DILocalVariable(name: "x", arg: 1, scope: !1606, file: !1571, line: 83, type: !731)
!1606 = distinct !DISubprogram(name: "new<alloc::ffi::c_str::CString>", linkageName: "_ZN4core3fmt2rt8Argument3new17heb67646d8ea0df16E", scope: !316, file: !1571, line: 83, type: !1607, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !467, declaration: !1612, retainedNodes: !1613)
!1607 = !DISubroutineType(types: !1608)
!1608 = !{!316, !731, !1609}
!1609 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "fn(&alloc::ffi::c_str::CString, &mut core::fmt::Formatter) -> core::result::Result<(), core::fmt::Error>", baseType: !1610, size: 64, align: 64, dwarfAddressSpace: 0)
!1610 = !DISubroutineType(types: !1611)
!1611 = !{!326, !731, !343}
!1612 = !DISubprogram(name: "new<alloc::ffi::c_str::CString>", linkageName: "_ZN4core3fmt2rt8Argument3new17heb67646d8ea0df16E", scope: !316, file: !1571, line: 83, type: !1607, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !467)
!1613 = !{!1605, !1614}
!1614 = !DILocalVariable(name: "f", arg: 2, scope: !1606, file: !1571, line: 83, type: !1609)
!1615 = !DILocation(line: 83, column: 19, scope: !1606, inlinedAt: !1616)
!1616 = distinct !DILocation(line: 101, column: 9, scope: !1598, inlinedAt: !1604)
!1617 = !DILocation(line: 101, column: 22, scope: !1598, inlinedAt: !1604)
!1618 = !DILocation(line: 83, column: 29, scope: !1606, inlinedAt: !1616)
!1619 = !DILocation(line: 92, column: 18, scope: !1606, inlinedAt: !1616)
!1620 = !DILocation(line: 102, column: 6, scope: !1598, inlinedAt: !1604)
!1621 = !DILocation(line: 50, column: 1, scope: !1548)
!1622 = !DILocation(line: 31, column: 5, scope: !1550)
!1623 = !DILocation(line: 32, column: 15, scope: !1550)
!1624 = !DILocation(line: 32, column: 9, scope: !1552)
!1625 = !DILocation(line: 34, column: 9, scope: !1552)
!1626 = !DILocation(line: 50, column: 2, scope: !1537)
!1627 = !DILocation(line: 7, column: 1, scope: !1537)
