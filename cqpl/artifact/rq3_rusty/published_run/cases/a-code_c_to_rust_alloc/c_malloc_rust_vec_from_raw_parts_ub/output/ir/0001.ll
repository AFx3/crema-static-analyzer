; ModuleID = '/tmp/project/target/debug/deps/c_malloc_rust_vec_from_raw_parts_ub-b215ceb4e658037c.ll'
source_filename = "cqkciyxd5ipf2f2"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::fmt::builders::DebugList<'_, '_>" = type { %"core::fmt::builders::DebugInner<'_, '_>" }
%"core::fmt::builders::DebugInner<'_, '_>" = type { ptr, i8, i8, [6 x i8] }
%"core::fmt::Arguments<'_>" = type { { ptr, i64 }, { ptr, i64 }, { ptr, i64 } }
%"alloc::vec::Vec<i32>" = type { { ptr, i64 }, i64 }
%"alloc::alloc::Global" = type {}
%"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>" = type { [1 x i64], i64, [1 x i64] }
%"core::marker::PhantomData<i32>" = type {}
%"core::marker::PhantomData<u8>" = type {}
%"core::ptr::metadata::PtrRepr<[i32]>" = type { [2 x i64] }

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hd9322f8964fe4f0aE", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17heca530c21045d596E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h047de0dd854ff48bE", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h047de0dd854ff48bE" }>, align 8, !dbg !0
@vtable.1 = private constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr28drop_in_place$LT$$RF$i32$GT$17h3172983f4e3f974dE", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17hffd40903ef6ca936E" }>, align 8, !dbg !24
@alloc_91c7fa63c3cfeaa3c795652d5cf060e4 = private unnamed_addr constant <{ [12 x i8] }> <{ [12 x i8] c"invalid args" }>, align 1
@alloc_560206a49c61adca6f3f0639a12632eb = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_91c7fa63c3cfeaa3c795652d5cf060e4, [8 x i8] c"\0C\00\00\00\00\00\00\00" }>, align 8
@alloc_513570631223a12912d85da2bec3b15a = private unnamed_addr constant <{}> zeroinitializer, align 8
@alloc_33f8616dbd09cdbee3a04bcce5733bbd = private unnamed_addr constant <{ [75 x i8] }> <{ [75 x i8] c"/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/fmt/mod.rs" }>, align 1
@alloc_9045ad2aab67df252f84709a62d3063f = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_33f8616dbd09cdbee3a04bcce5733bbd, [16 x i8] c"K\00\00\00\00\00\00\005\01\00\00\0D\00\00\00" }>, align 8
@alloc_49a1e817e911805af64bbc7efb390101 = private unnamed_addr constant <{ [1 x i8] }> <{ [1 x i8] c"\0A" }>, align 1
@alloc_4ed11f17954caf7854f80f02ae34907e = private unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_513570631223a12912d85da2bec3b15a, [8 x i8] zeroinitializer, ptr @alloc_49a1e817e911805af64bbc7efb390101, [8 x i8] c"\01\00\00\00\00\00\00\00" }>, align 8
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: noinline nonlazybind uwtable
define internal void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h082b619f307f5021E(ptr %f) unnamed_addr #0 !dbg !123 {
start:
  %result.dbg.spill = alloca {}, align 1
  %f.dbg.spill = alloca ptr, align 8
  %dummy.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !136, metadata !DIExpression()), !dbg !144
  store ptr %f, ptr %f.dbg.spill, align 8, !dbg !144
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !130, metadata !DIExpression()), !dbg !146
  call void @llvm.dbg.declare(metadata ptr %result.dbg.spill, metadata !131, metadata !DIExpression()), !dbg !147
  call void @_ZN4core3ops8function6FnOnce9call_once17ha97014f70a8a2b7fE(ptr %f), !dbg !148
  call void asm sideeffect "", "~{memory}"(), !dbg !149, !srcloc !150
  ret void, !dbg !151
}

; Function Attrs: nonlazybind uwtable
define hidden i64 @_ZN3std2rt10lang_start17hc6ee7ad578bee0b7E(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !dbg !152 {
start:
  %v.dbg.spill = alloca i64, align 8
  %sigpipe.dbg.spill = alloca i8, align 1
  %argv.dbg.spill = alloca ptr, align 8
  %argc.dbg.spill = alloca i64, align 8
  %main.dbg.spill = alloca ptr, align 8
  %_8 = alloca ptr, align 8
  %_5 = alloca i64, align 8
  store ptr %main, ptr %main.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %main.dbg.spill, metadata !160, metadata !DIExpression()), !dbg !166
  store i64 %argc, ptr %argc.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %argc.dbg.spill, metadata !161, metadata !DIExpression()), !dbg !167
  store ptr %argv, ptr %argv.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %argv.dbg.spill, metadata !162, metadata !DIExpression()), !dbg !168
  store i8 %sigpipe, ptr %sigpipe.dbg.spill, align 1
  call void @llvm.dbg.declare(metadata ptr %sigpipe.dbg.spill, metadata !163, metadata !DIExpression()), !dbg !169
  store ptr %main, ptr %_8, align 8, !dbg !170
  %0 = call i64 @_ZN3std2rt19lang_start_internal17h7a7eedd630d50e0eE(ptr align 1 %_8, ptr align 8 @vtable.0, i64 %argc, ptr %argv, i8 %sigpipe), !dbg !171
  store i64 %0, ptr %_5, align 8, !dbg !171
  %v = load i64, ptr %_5, align 8, !dbg !172, !noundef !23
  store i64 %v, ptr %v.dbg.spill, align 8, !dbg !172
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill, metadata !164, metadata !DIExpression()), !dbg !173
  ret i64 %v, !dbg !174
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h047de0dd854ff48bE"(ptr align 8 %_1) unnamed_addr #2 !dbg !175 {
start:
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca i8, align 1
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !180, metadata !DIExpression(DW_OP_deref)), !dbg !181
  %_4 = load ptr, ptr %_1, align 8, !dbg !182, !nonnull !23, !noundef !23
  call void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h082b619f307f5021E(ptr %_4), !dbg !183
  %self = call i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17hf130b44b85a59d50E"(), !dbg !183
  store i8 %self, ptr %self.dbg.spill, align 1, !dbg !183
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !184, metadata !DIExpression()), !dbg !202
  store ptr %self.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !183
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !204, metadata !DIExpression()), !dbg !213
  %_0 = zext i8 %self to i32, !dbg !215
  ret i32 %_0, !dbg !216
}

; Function Attrs: nonlazybind uwtable
define internal zeroext i1 @"_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17hffd40903ef6ca936E"(ptr align 8 %self, ptr align 8 %f) unnamed_addr #1 !dbg !217 {
start:
  %f.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !276, metadata !DIExpression()), !dbg !280
  store ptr %f, ptr %f.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !277, metadata !DIExpression()), !dbg !281
  %_3 = load ptr, ptr %self, align 8, !dbg !282, !nonnull !23, !align !283, !noundef !23
  %_0 = call zeroext i1 @"_ZN4core3fmt3num50_$LT$impl$u20$core..fmt..Debug$u20$for$u20$i32$GT$3fmt17hecc948ec90392a0dE"(ptr align 4 %_3, ptr align 8 %f), !dbg !284
  ret i1 %_0, !dbg !285
}

; Function Attrs: nonlazybind uwtable
define internal zeroext i1 @"_ZN48_$LT$$u5b$T$u5d$$u20$as$u20$core..fmt..Debug$GT$3fmt17he4633d3260b4ae45E"(ptr align 4 %self.0, i64 %self.1, ptr align 8 %f) unnamed_addr #1 !dbg !286 {
start:
  %ptr.dbg.spill1 = alloca ptr, align 8
  %addr.dbg.spill = alloca i64, align 8
  %count.dbg.spill = alloca i64, align 8
  %ptr.dbg.spill = alloca ptr, align 8
  %f.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca { ptr, i64 }, align 8
  %_13 = alloca ptr, align 8
  %end_or_len = alloca ptr, align 8
  %_7 = alloca { ptr, ptr }, align 8
  %_6 = alloca %"core::fmt::builders::DebugList<'_, '_>", align 8
  %0 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill, i32 0, i32 0
  store ptr %self.0, ptr %0, align 8
  %1 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill, i32 0, i32 1
  store i64 %self.1, ptr %1, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !296, metadata !DIExpression()), !dbg !298
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !299, metadata !DIExpression()), !dbg !322
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !324, metadata !DIExpression()), !dbg !333
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !335, metadata !DIExpression()), !dbg !340
  store ptr %f, ptr %f.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !297, metadata !DIExpression()), !dbg !342
  call void @llvm.dbg.declare(metadata ptr %end_or_len, metadata !331, metadata !DIExpression()), !dbg !343
  call void @_ZN4core3fmt9Formatter10debug_list17h320dd408ad479ff3E(ptr sret(%"core::fmt::builders::DebugList<'_, '_>") align 8 %_6, ptr align 8 %f), !dbg !344
  store ptr %self.0, ptr %ptr.dbg.spill, align 8, !dbg !345
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !329, metadata !DIExpression()), !dbg !346
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !347, metadata !DIExpression()), !dbg !356
  br i1 false, label %bb4, label %bb5, !dbg !358

bb5:                                              ; preds = %start
  store i64 %self.1, ptr %count.dbg.spill, align 8, !dbg !359
  call void @llvm.dbg.declare(metadata ptr %count.dbg.spill, metadata !355, metadata !DIExpression()), !dbg !360
  %2 = getelementptr inbounds i32, ptr %self.0, i64 %self.1, !dbg !361
  store ptr %2, ptr %end_or_len, align 8, !dbg !361
  br label %bb6, !dbg !362

bb4:                                              ; preds = %start
  store i64 %self.1, ptr %addr.dbg.spill, align 8, !dbg !363
  call void @llvm.dbg.declare(metadata ptr %addr.dbg.spill, metadata !364, metadata !DIExpression()), !dbg !370
  %3 = inttoptr i64 %self.1 to ptr, !dbg !372
  store ptr %3, ptr %end_or_len, align 8, !dbg !372
  br label %bb6, !dbg !362

bb6:                                              ; preds = %bb4, %bb5
  store ptr %self.0, ptr %ptr.dbg.spill1, align 8, !dbg !373
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill1, metadata !374, metadata !DIExpression()), !dbg !382
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill1, metadata !384, metadata !DIExpression()), !dbg !393
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill1, metadata !396, metadata !DIExpression()), !dbg !405
  store ptr %self.0, ptr %_13, align 8, !dbg !407
  %_15 = load ptr, ptr %end_or_len, align 8, !dbg !408, !noundef !23
  %4 = load ptr, ptr %_13, align 8, !dbg !409, !nonnull !23, !noundef !23
  store ptr %4, ptr %_7, align 8, !dbg !409
  %5 = getelementptr inbounds { ptr, ptr }, ptr %_7, i32 0, i32 1, !dbg !409
  store ptr %_15, ptr %5, align 8, !dbg !409
  %6 = getelementptr inbounds { ptr, ptr }, ptr %_7, i32 0, i32 0, !dbg !344
  %7 = load ptr, ptr %6, align 8, !dbg !344, !nonnull !23, !noundef !23
  %8 = getelementptr inbounds { ptr, ptr }, ptr %_7, i32 0, i32 1, !dbg !344
  %9 = load ptr, ptr %8, align 8, !dbg !344, !noundef !23
  %_4 = call align 8 ptr @_ZN4core3fmt8builders9DebugList7entries17h8e63f52b6d088e2aE(ptr align 8 %_6, ptr %7, ptr %9), !dbg !344
  %_0 = call zeroext i1 @_ZN4core3fmt8builders9DebugList6finish17hb0568fb676d68e69E(ptr align 8 %_4), !dbg !344
  ret i1 %_0, !dbg !410
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @"_ZN4core3fmt3num50_$LT$impl$u20$core..fmt..Debug$u20$for$u20$i32$GT$3fmt17hecc948ec90392a0dE"(ptr align 4 %self, ptr align 8 %f) unnamed_addr #2 !dbg !411 {
start:
  %f.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  %_0 = alloca i8, align 1
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !418, metadata !DIExpression()), !dbg !420
  store ptr %f, ptr %f.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !419, metadata !DIExpression()), !dbg !421
  %_3 = call zeroext i1 @_ZN4core3fmt9Formatter15debug_lower_hex17h7b58afc401ec664fE(ptr align 8 %f), !dbg !422
  br i1 %_3, label %bb2, label %bb3, !dbg !422

bb3:                                              ; preds = %start
  %_5 = call zeroext i1 @_ZN4core3fmt9Formatter15debug_upper_hex17h494e77b9bdfac909E(ptr align 8 %f), !dbg !423
  br i1 %_5, label %bb5, label %bb6, !dbg !423

bb2:                                              ; preds = %start
  %0 = call zeroext i1 @"_ZN4core3fmt3num53_$LT$impl$u20$core..fmt..LowerHex$u20$for$u20$i32$GT$3fmt17hf3c2cf1f15aad861E"(ptr align 4 %self, ptr align 8 %f), !dbg !424
  %1 = zext i1 %0 to i8, !dbg !424
  store i8 %1, ptr %_0, align 1, !dbg !424
  br label %bb8, !dbg !424

bb6:                                              ; preds = %bb3
  %2 = call zeroext i1 @"_ZN4core3fmt3num3imp52_$LT$impl$u20$core..fmt..Display$u20$for$u20$i32$GT$3fmt17h0f19bf440c123f6dE"(ptr align 4 %self, ptr align 8 %f), !dbg !425
  %3 = zext i1 %2 to i8, !dbg !425
  store i8 %3, ptr %_0, align 1, !dbg !425
  br label %bb7, !dbg !425

bb5:                                              ; preds = %bb3
  %4 = call zeroext i1 @"_ZN4core3fmt3num53_$LT$impl$u20$core..fmt..UpperHex$u20$for$u20$i32$GT$3fmt17h3cc888faaa8273f6E"(ptr align 4 %self, ptr align 8 %f), !dbg !426
  %5 = zext i1 %4 to i8, !dbg !426
  store i8 %5, ptr %_0, align 1, !dbg !426
  br label %bb7, !dbg !426

bb7:                                              ; preds = %bb5, %bb6
  br label %bb8, !dbg !427

bb8:                                              ; preds = %bb7, %bb2
  %6 = load i8, ptr %_0, align 1, !dbg !428, !range !429, !noundef !23
  %7 = trunc i8 %6 to i1, !dbg !428
  ret i1 %7, !dbg !428
}

; Function Attrs: nonlazybind uwtable
define internal align 8 ptr @_ZN4core3fmt8builders9DebugList7entries17h8e63f52b6d088e2aE(ptr align 8 %self, ptr %entries.0, ptr %entries.1) unnamed_addr #1 personality ptr @rust_eh_personality !dbg !430 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %entries.dbg.spill = alloca { ptr, ptr }, align 8
  %self.dbg.spill = alloca ptr, align 8
  %entry = alloca ptr, align 8
  %_5 = alloca ptr, align 8
  %iter = alloca { ptr, ptr }, align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !449, metadata !DIExpression()), !dbg !455
  %1 = getelementptr inbounds { ptr, ptr }, ptr %entries.dbg.spill, i32 0, i32 0
  store ptr %entries.0, ptr %1, align 8
  %2 = getelementptr inbounds { ptr, ptr }, ptr %entries.dbg.spill, i32 0, i32 1
  store ptr %entries.1, ptr %2, align 8
  call void @llvm.dbg.declare(metadata ptr %entries.dbg.spill, metadata !450, metadata !DIExpression()), !dbg !456
  call void @llvm.dbg.declare(metadata ptr %iter, metadata !451, metadata !DIExpression()), !dbg !457
  call void @llvm.dbg.declare(metadata ptr %entry, metadata !453, metadata !DIExpression()), !dbg !458
  %3 = call { ptr, ptr } @"_ZN63_$LT$I$u20$as$u20$core..iter..traits..collect..IntoIterator$GT$9into_iter17h58321d032ebd1d8aE"(ptr %entries.0, ptr %entries.1), !dbg !459
  %_3.0 = extractvalue { ptr, ptr } %3, 0, !dbg !459
  %_3.1 = extractvalue { ptr, ptr } %3, 1, !dbg !459
  %4 = getelementptr inbounds { ptr, ptr }, ptr %iter, i32 0, i32 0, !dbg !459
  store ptr %_3.0, ptr %4, align 8, !dbg !459
  %5 = getelementptr inbounds { ptr, ptr }, ptr %iter, i32 0, i32 1, !dbg !459
  store ptr %_3.1, ptr %5, align 8, !dbg !459
  br label %bb2, !dbg !460

bb2:                                              ; preds = %bb8, %start
  %6 = invoke align 4 ptr @"_ZN91_$LT$core..slice..iter..Iter$LT$T$GT$$u20$as$u20$core..iter..traits..iterator..Iterator$GT$4next17h127e18eb3a194651E"(ptr align 8 %iter)
          to label %bb3 unwind label %cleanup, !dbg !457

bb11:                                             ; preds = %bb10, %cleanup
  %7 = load ptr, ptr %0, align 8, !dbg !461, !noundef !23
  %8 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !461
  %9 = load i32, ptr %8, align 8, !dbg !461, !noundef !23
  %10 = insertvalue { ptr, i32 } poison, ptr %7, 0, !dbg !461
  %11 = insertvalue { ptr, i32 } %10, i32 %9, 1, !dbg !461
  resume { ptr, i32 } %11, !dbg !461

cleanup:                                          ; preds = %bb2
  %12 = landingpad { ptr, i32 }
          cleanup
  %13 = extractvalue { ptr, i32 } %12, 0
  %14 = extractvalue { ptr, i32 } %12, 1
  %15 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 0
  store ptr %13, ptr %15, align 8
  %16 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1
  store i32 %14, ptr %16, align 8
  br label %bb11

bb3:                                              ; preds = %bb2
  store ptr %6, ptr %_5, align 8, !dbg !457
  %17 = load ptr, ptr %_5, align 8, !dbg !457, !noundef !23
  %18 = ptrtoint ptr %17 to i64, !dbg !457
  %19 = icmp eq i64 %18, 0, !dbg !457
  %_7 = select i1 %19, i64 0, i64 1, !dbg !457
  %20 = icmp eq i64 %_7, 0, !dbg !457
  br i1 %20, label %bb6, label %bb4, !dbg !457

bb6:                                              ; preds = %bb3
  ret ptr %self, !dbg !462

bb4:                                              ; preds = %bb3
  %21 = load ptr, ptr %_5, align 8, !dbg !463, !nonnull !23, !align !283, !noundef !23
  store ptr %21, ptr %entry, align 8, !dbg !463
  %_9 = invoke align 8 ptr @_ZN4core3fmt8builders9DebugList5entry17hc388790f90cc1ebcE(ptr align 8 %self, ptr align 1 %entry, ptr align 8 @vtable.1)
          to label %bb7 unwind label %cleanup1, !dbg !464

bb10:                                             ; preds = %cleanup1
  br label %bb11, !dbg !465

cleanup1:                                         ; preds = %bb4
  %22 = landingpad { ptr, i32 }
          cleanup
  %23 = extractvalue { ptr, i32 } %22, 0
  %24 = extractvalue { ptr, i32 } %22, 1
  %25 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 0
  store ptr %23, ptr %25, align 8
  %26 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1
  store i32 %24, ptr %26, align 8
  br label %bb10

bb7:                                              ; preds = %bb4
  br label %bb8, !dbg !465

bb8:                                              ; preds = %bb7
  br label %bb2, !dbg !460

bb5:                                              ; No predecessors!
  unreachable, !dbg !457
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3fmt9Arguments6new_v117haba8379addf07b51E(ptr sret(%"core::fmt::Arguments<'_>") align 8 %_0, ptr align 8 %pieces.0, i64 %pieces.1, ptr align 8 %args.0, i64 %args.1) unnamed_addr #2 !dbg !466 {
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
  call void @llvm.dbg.declare(metadata ptr %pieces.dbg.spill, metadata !542, metadata !DIExpression()), !dbg !544
  %2 = getelementptr inbounds { ptr, i64 }, ptr %args.dbg.spill, i32 0, i32 0
  store ptr %args.0, ptr %2, align 8
  %3 = getelementptr inbounds { ptr, i64 }, ptr %args.dbg.spill, i32 0, i32 1
  store i64 %args.1, ptr %3, align 8
  call void @llvm.dbg.declare(metadata ptr %args.dbg.spill, metadata !543, metadata !DIExpression()), !dbg !545
  %_4 = icmp ult i64 %pieces.1, %args.1, !dbg !546
  br i1 %_4, label %bb1, label %bb2, !dbg !546

bb2:                                              ; preds = %start
  %_9 = add i64 %args.1, 1, !dbg !547
  %_7 = icmp ugt i64 %pieces.1, %_9, !dbg !548
  %4 = zext i1 %_7 to i8, !dbg !546
  store i8 %4, ptr %_3, align 1, !dbg !546
  br label %bb3, !dbg !546

bb1:                                              ; preds = %start
  store i8 1, ptr %_3, align 1, !dbg !546
  br label %bb3, !dbg !546

bb3:                                              ; preds = %bb1, %bb2
  %5 = load i8, ptr %_3, align 1, !dbg !546, !range !429, !noundef !23
  %6 = trunc i8 %5 to i1, !dbg !546
  br i1 %6, label %bb4, label %bb5, !dbg !546

bb5:                                              ; preds = %bb3
  store ptr null, ptr %_14, align 8, !dbg !549
  %7 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !550
  store ptr %pieces.0, ptr %7, align 8, !dbg !550
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !550
  store i64 %pieces.1, ptr %8, align 8, !dbg !550
  %9 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !550
  %10 = load ptr, ptr %9, align 8, !dbg !550, !align !551, !noundef !23
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !550
  %12 = load i64, ptr %11, align 8, !dbg !550
  %13 = getelementptr inbounds %"core::fmt::Arguments<'_>", ptr %_0, i32 0, i32 2, !dbg !550
  %14 = getelementptr inbounds { ptr, i64 }, ptr %13, i32 0, i32 0, !dbg !550
  store ptr %10, ptr %14, align 8, !dbg !550
  %15 = getelementptr inbounds { ptr, i64 }, ptr %13, i32 0, i32 1, !dbg !550
  store i64 %12, ptr %15, align 8, !dbg !550
  %16 = getelementptr inbounds %"core::fmt::Arguments<'_>", ptr %_0, i32 0, i32 1, !dbg !550
  %17 = getelementptr inbounds { ptr, i64 }, ptr %16, i32 0, i32 0, !dbg !550
  store ptr %args.0, ptr %17, align 8, !dbg !550
  %18 = getelementptr inbounds { ptr, i64 }, ptr %16, i32 0, i32 1, !dbg !550
  store i64 %args.1, ptr %18, align 8, !dbg !550
  ret void, !dbg !552

bb4:                                              ; preds = %bb3
  %19 = getelementptr inbounds { ptr, i64 }, ptr %pieces.dbg.spill1, i32 0, i32 0, !dbg !553
  store ptr @alloc_560206a49c61adca6f3f0639a12632eb, ptr %19, align 8, !dbg !553
  %20 = getelementptr inbounds { ptr, i64 }, ptr %pieces.dbg.spill1, i32 0, i32 1, !dbg !553
  store i64 1, ptr %20, align 8, !dbg !553
  call void @llvm.dbg.declare(metadata ptr %pieces.dbg.spill1, metadata !554, metadata !DIExpression()), !dbg !560
  store ptr null, ptr %_16, align 8, !dbg !564
  %21 = getelementptr inbounds { ptr, i64 }, ptr %_12, i32 0, i32 0, !dbg !565
  store ptr @alloc_560206a49c61adca6f3f0639a12632eb, ptr %21, align 8, !dbg !565
  %22 = getelementptr inbounds { ptr, i64 }, ptr %_12, i32 0, i32 1, !dbg !565
  store i64 1, ptr %22, align 8, !dbg !565
  %23 = getelementptr inbounds { ptr, i64 }, ptr %_16, i32 0, i32 0, !dbg !565
  %24 = load ptr, ptr %23, align 8, !dbg !565, !align !551, !noundef !23
  %25 = getelementptr inbounds { ptr, i64 }, ptr %_16, i32 0, i32 1, !dbg !565
  %26 = load i64, ptr %25, align 8, !dbg !565
  %27 = getelementptr inbounds %"core::fmt::Arguments<'_>", ptr %_12, i32 0, i32 2, !dbg !565
  %28 = getelementptr inbounds { ptr, i64 }, ptr %27, i32 0, i32 0, !dbg !565
  store ptr %24, ptr %28, align 8, !dbg !565
  %29 = getelementptr inbounds { ptr, i64 }, ptr %27, i32 0, i32 1, !dbg !565
  store i64 %26, ptr %29, align 8, !dbg !565
  %30 = getelementptr inbounds %"core::fmt::Arguments<'_>", ptr %_12, i32 0, i32 1, !dbg !565
  %31 = getelementptr inbounds { ptr, i64 }, ptr %30, i32 0, i32 0, !dbg !565
  store ptr @alloc_513570631223a12912d85da2bec3b15a, ptr %31, align 8, !dbg !565
  %32 = getelementptr inbounds { ptr, i64 }, ptr %30, i32 0, i32 1, !dbg !565
  store i64 0, ptr %32, align 8, !dbg !565
  call void @_ZN4core9panicking9panic_fmt17he18bda85bf9a5cefE(ptr align 8 %_12, ptr align 8 @alloc_9045ad2aab67df252f84709a62d3063f) #10, !dbg !566
  unreachable, !dbg !566
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17heca530c21045d596E"(ptr %_1) unnamed_addr #2 !dbg !567 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !576, metadata !DIExpression()), !dbg !581
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !577, metadata !DIExpression()), !dbg !581
  %0 = load ptr, ptr %_1, align 8, !dbg !581, !nonnull !23, !noundef !23
  %_0 = call i32 @_ZN4core3ops8function6FnOnce9call_once17h5a66f5e03d4bd1b6E(ptr %0), !dbg !581
  ret i32 %_0, !dbg !581
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_ZN4core3ops8function6FnOnce9call_once17h5a66f5e03d4bd1b6E(ptr %0) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !582 {
start:
  %1 = alloca { ptr, i32 }, align 8
  %_2 = alloca {}, align 1
  %_1 = alloca ptr, align 8
  store ptr %0, ptr %_1, align 8
  call void @llvm.dbg.declare(metadata ptr %_1, metadata !586, metadata !DIExpression()), !dbg !588
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !587, metadata !DIExpression()), !dbg !588
  %_0 = invoke i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h047de0dd854ff48bE"(ptr align 8 %_1)
          to label %bb1 unwind label %cleanup, !dbg !588

bb3:                                              ; preds = %cleanup
  %2 = load ptr, ptr %1, align 8, !dbg !588, !noundef !23
  %3 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1, !dbg !588
  %4 = load i32, ptr %3, align 8, !dbg !588, !noundef !23
  %5 = insertvalue { ptr, i32 } poison, ptr %2, 0, !dbg !588
  %6 = insertvalue { ptr, i32 } %5, i32 %4, 1, !dbg !588
  resume { ptr, i32 } %6, !dbg !588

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
  ret i32 %_0, !dbg !588
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3ops8function6FnOnce9call_once17ha97014f70a8a2b7fE(ptr %_1) unnamed_addr #2 !dbg !589 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !591, metadata !DIExpression()), !dbg !595
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !592, metadata !DIExpression()), !dbg !595
  call void %_1(), !dbg !595
  ret void, !dbg !595
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN4core3ptr28drop_in_place$LT$$RF$i32$GT$17h3172983f4e3f974dE"(ptr align 8 %_1) unnamed_addr #2 !dbg !596 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !601, metadata !DIExpression()), !dbg !602
  ret void, !dbg !602
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr47drop_in_place$LT$alloc..vec..Vec$LT$i32$GT$$GT$17h62826df5e650e34fE"(ptr align 8 %_1) unnamed_addr #1 personality ptr @rust_eh_personality !dbg !603 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !630, metadata !DIExpression()), !dbg !633
  invoke void @"_ZN70_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h4da24070d15ed6aaE"(ptr align 8 %_1)
          to label %bb4 unwind label %cleanup, !dbg !633

bb3:                                              ; preds = %cleanup
  invoke void @"_ZN4core3ptr54drop_in_place$LT$alloc..raw_vec..RawVec$LT$i32$GT$$GT$17h56a085711fb3952eE"(ptr align 8 %_1) #11
          to label %bb1 unwind label %terminate, !dbg !633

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
  call void @"_ZN4core3ptr54drop_in_place$LT$alloc..raw_vec..RawVec$LT$i32$GT$$GT$17h56a085711fb3952eE"(ptr align 8 %_1), !dbg !633
  ret void, !dbg !633

terminate:                                        ; preds = %bb3
  %6 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %7 = extractvalue { ptr, i32 } %6, 0
  %8 = extractvalue { ptr, i32 } %6, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #12, !dbg !633
  unreachable, !dbg !633

bb1:                                              ; preds = %bb3
  %9 = load ptr, ptr %0, align 8, !dbg !633, !noundef !23
  %10 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !633
  %11 = load i32, ptr %10, align 8, !dbg !633, !noundef !23
  %12 = insertvalue { ptr, i32 } poison, ptr %9, 0, !dbg !633
  %13 = insertvalue { ptr, i32 } %12, i32 %11, 1, !dbg !633
  resume { ptr, i32 } %13, !dbg !633
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr54drop_in_place$LT$alloc..raw_vec..RawVec$LT$i32$GT$$GT$17h56a085711fb3952eE"(ptr align 8 %_1) unnamed_addr #1 !dbg !634 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !639, metadata !DIExpression()), !dbg !642
  call void @"_ZN77_$LT$alloc..raw_vec..RawVec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hf4585a41b936d0c0E"(ptr align 8 %_1), !dbg !642
  ret void, !dbg !642
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @"_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h20e51ee65feb3282E"(ptr %self) unnamed_addr #2 !dbg !643 {
start:
  %ptr.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !645, metadata !DIExpression()), !dbg !646
  store ptr %self, ptr %ptr.dbg.spill, align 8, !dbg !647
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !648, metadata !DIExpression()), !dbg !655
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !657, metadata !DIExpression()), !dbg !664
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !666, metadata !DIExpression()), !dbg !674
  %_3 = ptrtoint ptr %self to i64, !dbg !676
  %_0 = icmp eq i64 %_3, 0, !dbg !677
  ret i1 %_0, !dbg !678
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hd9322f8964fe4f0aE"(ptr align 8 %_1) unnamed_addr #2 !dbg !679 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !683, metadata !DIExpression()), !dbg !686
  ret void, !dbg !686
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17hf130b44b85a59d50E"() unnamed_addr #2 !dbg !687 {
start:
  %_1.dbg.spill = alloca {}, align 1
  %self.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !692, metadata !DIExpression()), !dbg !694
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !693, metadata !DIExpression()), !dbg !694
  ret i8 0, !dbg !695
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN5alloc3vec12Vec$LT$T$GT$14from_raw_parts17ha7ad16d55daf198aE"(ptr sret(%"alloc::vec::Vec<i32>") align 8 %_0, ptr %ptr, i64 %length, i64 %capacity) unnamed_addr #2 !dbg !696 {
start:
  %capacity.dbg.spill = alloca i64, align 8
  %length.dbg.spill = alloca i64, align 8
  %ptr.dbg.spill = alloca ptr, align 8
  %_6 = alloca ptr, align 8
  %_5 = alloca ptr, align 8
  %_4 = alloca { ptr, i64 }, align 8
  %alloc.dbg.spill1 = alloca %"alloc::alloc::Global", align 1
  %alloc.dbg.spill = alloca %"alloc::alloc::Global", align 1
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !705, metadata !DIExpression()), !dbg !714
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill1, metadata !716, metadata !DIExpression()), !dbg !725
  store ptr %ptr, ptr %ptr.dbg.spill, align 8, !dbg !725
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !702, metadata !DIExpression()), !dbg !727
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !711, metadata !DIExpression()), !dbg !728
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !723, metadata !DIExpression()), !dbg !729
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !730, metadata !DIExpression()), !dbg !737
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !739, metadata !DIExpression()), !dbg !742
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !744, metadata !DIExpression()), !dbg !748
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !751, metadata !DIExpression()), !dbg !754
  store i64 %length, ptr %length.dbg.spill, align 8, !dbg !725
  call void @llvm.dbg.declare(metadata ptr %length.dbg.spill, metadata !703, metadata !DIExpression()), !dbg !756
  call void @llvm.dbg.declare(metadata ptr %length.dbg.spill, metadata !712, metadata !DIExpression()), !dbg !757
  store i64 %capacity, ptr %capacity.dbg.spill, align 8, !dbg !725
  call void @llvm.dbg.declare(metadata ptr %capacity.dbg.spill, metadata !704, metadata !DIExpression()), !dbg !758
  call void @llvm.dbg.declare(metadata ptr %capacity.dbg.spill, metadata !713, metadata !DIExpression()), !dbg !759
  call void @llvm.dbg.declare(metadata ptr %capacity.dbg.spill, metadata !724, metadata !DIExpression()), !dbg !760
  store ptr %ptr, ptr %_6, align 8, !dbg !761
  %0 = load ptr, ptr %_6, align 8, !dbg !762, !nonnull !23, !noundef !23
  store ptr %0, ptr %_5, align 8, !dbg !762
  %1 = load ptr, ptr %_5, align 8, !dbg !763, !nonnull !23, !noundef !23
  store ptr %1, ptr %_4, align 8, !dbg !763
  %2 = getelementptr inbounds { ptr, i64 }, ptr %_4, i32 0, i32 1, !dbg !763
  store i64 %capacity, ptr %2, align 8, !dbg !763
  %3 = getelementptr inbounds { ptr, i64 }, ptr %_4, i32 0, i32 0, !dbg !764
  %4 = load ptr, ptr %3, align 8, !dbg !764, !nonnull !23, !noundef !23
  %5 = getelementptr inbounds { ptr, i64 }, ptr %_4, i32 0, i32 1, !dbg !764
  %6 = load i64, ptr %5, align 8, !dbg !764, !noundef !23
  %7 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !764
  store ptr %4, ptr %7, align 8, !dbg !764
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !764
  store i64 %6, ptr %8, align 8, !dbg !764
  %9 = getelementptr inbounds %"alloc::vec::Vec<i32>", ptr %_0, i32 0, i32 1, !dbg !764
  store i64 %length, ptr %9, align 8, !dbg !764
  ret void, !dbg !765
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17hd99dce8d4917dd11E"(ptr sret(%"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>") align 8 %_0, ptr align 8 %self) unnamed_addr #1 !dbg !766 {
start:
  %ptr.dbg.spill10 = alloca ptr, align 8
  %ptr.dbg.spill9 = alloca ptr, align 8
  %ptr.dbg.spill = alloca ptr, align 8
  %self.dbg.spill8 = alloca ptr, align 8
  %size.dbg.spill = alloca i64, align 8
  %rhs.dbg.spill = alloca i64, align 8
  %self.dbg.spill6 = alloca i64, align 8
  %align.dbg.spill = alloca i64, align 8
  %self.dbg.spill5 = alloca %"core::marker::PhantomData<i32>", align 1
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !801, metadata !DIExpression()), !dbg !808
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !806, metadata !DIExpression()), !dbg !809
  call void @llvm.dbg.declare(metadata ptr %self1, metadata !810, metadata !DIExpression()), !dbg !816
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !832, metadata !DIExpression()), !dbg !843
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !845, metadata !DIExpression()), !dbg !849
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !851, metadata !DIExpression()), !dbg !857
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !859, metadata !DIExpression()), !dbg !862
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !851, metadata !DIExpression()), !dbg !857
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill4, metadata !832, metadata !DIExpression()), !dbg !843
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill4, metadata !845, metadata !DIExpression()), !dbg !849
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill5, metadata !830, metadata !DIExpression()), !dbg !864
  br i1 false, label %bb1, label %bb2, !dbg !865

bb2:                                              ; preds = %start
  %0 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !866
  %_4 = load i64, ptr %0, align 8, !dbg !866, !noundef !23
  %_3 = icmp eq i64 %_4, 0, !dbg !866
  %1 = zext i1 %_3 to i8, !dbg !865
  store i8 %1, ptr %_2, align 1, !dbg !865
  br label %bb3, !dbg !865

bb1:                                              ; preds = %start
  store i8 1, ptr %_2, align 1, !dbg !865
  br label %bb3, !dbg !865

bb3:                                              ; preds = %bb1, %bb2
  %2 = load i8, ptr %_2, align 1, !dbg !865, !range !429, !noundef !23
  %3 = trunc i8 %2 to i1, !dbg !865
  br i1 %3, label %bb4, label %bb5, !dbg !865

bb5:                                              ; preds = %bb3
  store i64 4, ptr %align.dbg.spill, align 8, !dbg !867
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !802, metadata !DIExpression()), !dbg !874
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !875, metadata !DIExpression()), !dbg !883
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !885, metadata !DIExpression()), !dbg !892
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !894, metadata !DIExpression()), !dbg !902
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !905, metadata !DIExpression()), !dbg !915
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !917, metadata !DIExpression()), !dbg !923
  store i64 4, ptr %self.dbg.spill6, align 8, !dbg !925
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill6, metadata !928, metadata !DIExpression()), !dbg !935
  %4 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !937
  %rhs = load i64, ptr %4, align 8, !dbg !937, !noundef !23
  store i64 %rhs, ptr %rhs.dbg.spill, align 8, !dbg !937
  call void @llvm.dbg.declare(metadata ptr %rhs.dbg.spill, metadata !934, metadata !DIExpression()), !dbg !935
  %size = mul nuw i64 4, %rhs, !dbg !935
  store i64 %size, ptr %size.dbg.spill, align 8, !dbg !935
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !804, metadata !DIExpression()), !dbg !938
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !882, metadata !DIExpression()), !dbg !939
  %5 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !940
  store i64 %size, ptr %5, align 8, !dbg !940
  store i64 4, ptr %layout, align 8, !dbg !940
  %self7 = load ptr, ptr %self, align 8, !dbg !941, !nonnull !23, !noundef !23
  store ptr %self7, ptr %self.dbg.spill8, align 8, !dbg !941
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !830, metadata !DIExpression()), !dbg !864
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !942, metadata !DIExpression()), !dbg !948
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !950, metadata !DIExpression()), !dbg !956
  store ptr %self7, ptr %ptr.dbg.spill, align 8, !dbg !958
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !959, metadata !DIExpression()), !dbg !965
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !967, metadata !DIExpression()), !dbg !973
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !976, metadata !DIExpression()), !dbg !979
  store ptr %self7, ptr %self1, align 8, !dbg !981
  %_20 = load ptr, ptr %self1, align 8, !dbg !982, !noundef !23
  store ptr %_20, ptr %ptr.dbg.spill9, align 8, !dbg !982
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !983, metadata !DIExpression()), !dbg !989
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !991, metadata !DIExpression()), !dbg !994
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !996, metadata !DIExpression()), !dbg !1000
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !1003, metadata !DIExpression()), !dbg !1006
  store ptr %_20, ptr %self2, align 8, !dbg !1008
  %_25 = load ptr, ptr %self2, align 8, !dbg !1009, !noundef !23
  store ptr %_25, ptr %ptr.dbg.spill10, align 8, !dbg !1009
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill10, metadata !1010, metadata !DIExpression()), !dbg !1013
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill10, metadata !1015, metadata !DIExpression()), !dbg !1019
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill10, metadata !1022, metadata !DIExpression()), !dbg !1025
  store ptr %_25, ptr %_11, align 8, !dbg !1027
  %6 = load ptr, ptr %_11, align 8, !dbg !1028, !nonnull !23, !noundef !23
  store ptr %6, ptr %_10, align 8, !dbg !1028
  %7 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !1028
  %8 = load i64, ptr %7, align 8, !dbg !1028, !range !1029, !noundef !23
  %9 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1028
  %10 = load i64, ptr %9, align 8, !dbg !1028, !noundef !23
  %11 = getelementptr inbounds { ptr, { i64, i64 } }, ptr %_10, i32 0, i32 1, !dbg !1028
  %12 = getelementptr inbounds { i64, i64 }, ptr %11, i32 0, i32 0, !dbg !1028
  store i64 %8, ptr %12, align 8, !dbg !1028
  %13 = getelementptr inbounds { i64, i64 }, ptr %11, i32 0, i32 1, !dbg !1028
  store i64 %10, ptr %13, align 8, !dbg !1028
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_10, i64 24, i1 false), !dbg !1030
  br label %bb6, !dbg !1031

bb4:                                              ; preds = %bb3
  %14 = getelementptr inbounds %"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", ptr %_0, i32 0, i32 1, !dbg !1032
  store i64 0, ptr %14, align 8, !dbg !1032
  br label %bb6, !dbg !1031

bb6:                                              ; preds = %bb4, %bb5
  ret void, !dbg !1033
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, ptr } @"_ZN63_$LT$I$u20$as$u20$core..iter..traits..collect..IntoIterator$GT$9into_iter17h58321d032ebd1d8aE"(ptr %self.0, ptr %self.1) unnamed_addr #2 !dbg !1034 {
start:
  %self.dbg.spill = alloca { ptr, ptr }, align 8
  %0 = getelementptr inbounds { ptr, ptr }, ptr %self.dbg.spill, i32 0, i32 0
  store ptr %self.0, ptr %0, align 8
  %1 = getelementptr inbounds { ptr, ptr }, ptr %self.dbg.spill, i32 0, i32 1
  store ptr %self.1, ptr %1, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1043, metadata !DIExpression()), !dbg !1045
  %2 = insertvalue { ptr, ptr } poison, ptr %self.0, 0, !dbg !1046
  %3 = insertvalue { ptr, ptr } %2, ptr %self.1, 1, !dbg !1046
  ret { ptr, ptr } %3, !dbg !1046
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h9ff7dac9e19880c7E"(ptr align 1 %self, ptr %ptr, i64 %layout.0, i64 %layout.1) unnamed_addr #2 !dbg !1047 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1054, metadata !DIExpression()), !dbg !1057
  store ptr %ptr, ptr %ptr.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1055, metadata !DIExpression()), !dbg !1058
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1059, metadata !DIExpression()), !dbg !1062
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0
  store i64 %layout.0, ptr %0, align 8
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1
  store i64 %layout.1, ptr %1, align 8
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !1056, metadata !DIExpression()), !dbg !1064
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1065, metadata !DIExpression()), !dbg !1073
  %2 = icmp eq i64 %layout.1, 0, !dbg !1075
  br i1 %2, label %bb2, label %bb1, !dbg !1075

bb2:                                              ; preds = %start
  br label %bb3, !dbg !1076

bb1:                                              ; preds = %start
  store ptr %ptr, ptr %ptr.dbg.spill1, align 8, !dbg !1077
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill1, metadata !1078, metadata !DIExpression()), !dbg !1084
  store i64 %layout.1, ptr %layout.dbg.spill2, align 8, !dbg !1086
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill2, metadata !1083, metadata !DIExpression()), !dbg !1087
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill3, align 8, !dbg !1086
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill3, metadata !1088, metadata !DIExpression()), !dbg !1091
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill4, align 8, !dbg !1086
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill4, metadata !1093, metadata !DIExpression()), !dbg !1097
  store i64 %layout.0, ptr %layout.dbg.spill5, align 8, !dbg !1086
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !1083, metadata !DIExpression()), !dbg !1087
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill6, align 8, !dbg !1086
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill6, metadata !1088, metadata !DIExpression()), !dbg !1091
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill7, align 8, !dbg !1086
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill7, metadata !1093, metadata !DIExpression()), !dbg !1097
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !1099, metadata !DIExpression()), !dbg !1105
  store i64 %layout.0, ptr %_8, align 8, !dbg !1107
  %_9 = load i64, ptr %_8, align 8, !dbg !1107, !range !1029, !noundef !23
  %_10 = icmp uge i64 %_9, 1, !dbg !1107
  %_11 = icmp ule i64 %_9, -9223372036854775808, !dbg !1107
  %_12 = and i1 %_10, %_11, !dbg !1107
  call void @llvm.assume(i1 %_12), !dbg !1107
  call void @__rust_dealloc(ptr %ptr, i64 %layout.1, i64 %_9) #13, !dbg !1108
  br label %bb3, !dbg !1076

bb3:                                              ; preds = %bb1, %bb2
  ret void, !dbg !1109
}

; Function Attrs: nonlazybind uwtable
define internal zeroext i1 @"_ZN65_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17h92832e18201ba0d4E"(ptr align 8 %self, ptr align 8 %f) unnamed_addr #1 !dbg !1110 {
start:
  %data_address.dbg.spill = alloca ptr, align 8
  %len.dbg.spill = alloca i64, align 8
  %data.dbg.spill = alloca ptr, align 8
  %self.dbg.spill3 = alloca ptr, align 8
  %self.dbg.spill1 = alloca %"core::marker::PhantomData<i32>", align 1
  %f.dbg.spill = alloca ptr, align 8
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  %_13 = alloca { ptr, i64 }, align 8
  %_12 = alloca %"core::ptr::metadata::PtrRepr<[i32]>", align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1116, metadata !DIExpression()), !dbg !1118
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1119, metadata !DIExpression()), !dbg !1125
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1127, metadata !DIExpression()), !dbg !1133
  %0 = load ptr, ptr %self.dbg.spill, align 8, !nonnull !23, !align !551, !noundef !23
  store ptr %0, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1135, metadata !DIExpression()), !dbg !1141
  store ptr %f, ptr %f.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !1117, metadata !DIExpression()), !dbg !1143
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill1, metadata !1144, metadata !DIExpression()), !dbg !1150
  %self2 = load ptr, ptr %self, align 8, !dbg !1152, !nonnull !23, !noundef !23
  store ptr %self2, ptr %self.dbg.spill3, align 8, !dbg !1152
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !1144, metadata !DIExpression()), !dbg !1150
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !1153, metadata !DIExpression()), !dbg !1156
  store ptr %self2, ptr %data.dbg.spill, align 8, !dbg !1158
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !1159, metadata !DIExpression()), !dbg !1167
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !1169, metadata !DIExpression()), !dbg !1179
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !1181, metadata !DIExpression()), !dbg !1187
  %1 = getelementptr inbounds %"alloc::vec::Vec<i32>", ptr %self, i32 0, i32 1, !dbg !1189
  %len = load i64, ptr %1, align 8, !dbg !1189, !noundef !23
  store i64 %len, ptr %len.dbg.spill, align 8, !dbg !1189
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !1166, metadata !DIExpression()), !dbg !1190
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !1178, metadata !DIExpression()), !dbg !1191
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !1192, metadata !DIExpression()), !dbg !1200
  store ptr %self2, ptr %data_address.dbg.spill, align 8, !dbg !1202
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill, metadata !1199, metadata !DIExpression()), !dbg !1203
  store ptr %self2, ptr %_13, align 8, !dbg !1204
  %2 = getelementptr inbounds { ptr, i64 }, ptr %_13, i32 0, i32 1, !dbg !1204
  store i64 %len, ptr %2, align 8, !dbg !1204
  %3 = getelementptr inbounds { ptr, i64 }, ptr %_13, i32 0, i32 0, !dbg !1205
  %4 = load ptr, ptr %3, align 8, !dbg !1205, !noundef !23
  %5 = getelementptr inbounds { ptr, i64 }, ptr %_13, i32 0, i32 1, !dbg !1205
  %6 = load i64, ptr %5, align 8, !dbg !1205, !noundef !23
  %7 = getelementptr inbounds { ptr, i64 }, ptr %_12, i32 0, i32 0, !dbg !1205
  store ptr %4, ptr %7, align 8, !dbg !1205
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_12, i32 0, i32 1, !dbg !1205
  store i64 %6, ptr %8, align 8, !dbg !1205
  %9 = getelementptr inbounds { ptr, i64 }, ptr %_12, i32 0, i32 0, !dbg !1205
  %_10.0 = load ptr, ptr %9, align 8, !dbg !1205, !noundef !23
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_12, i32 0, i32 1, !dbg !1205
  %_10.1 = load i64, ptr %10, align 8, !dbg !1205, !noundef !23
  %_0 = call zeroext i1 @"_ZN48_$LT$$u5b$T$u5d$$u20$as$u20$core..fmt..Debug$GT$3fmt17he4633d3260b4ae45E"(ptr align 4 %_10.0, i64 %_10.1, ptr align 8 %f), !dbg !1206
  ret i1 %_0, !dbg !1207
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN70_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h4da24070d15ed6aaE"(ptr align 8 %self) unnamed_addr #1 !dbg !1208 {
start:
  %data_address.dbg.spill = alloca ptr, align 8
  %len.dbg.spill = alloca i64, align 8
  %data.dbg.spill = alloca ptr, align 8
  %self.dbg.spill3 = alloca ptr, align 8
  %self.dbg.spill1 = alloca %"core::marker::PhantomData<i32>", align 1
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  %_10 = alloca { ptr, i64 }, align 8
  %_9 = alloca %"core::ptr::metadata::PtrRepr<[i32]>", align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1214, metadata !DIExpression()), !dbg !1215
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1216, metadata !DIExpression()), !dbg !1222
  %0 = load ptr, ptr %self.dbg.spill, align 8, !nonnull !23, !align !551, !noundef !23
  store ptr %0, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1224, metadata !DIExpression()), !dbg !1227
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill1, metadata !1229, metadata !DIExpression()), !dbg !1232
  %self2 = load ptr, ptr %self, align 8, !dbg !1234, !nonnull !23, !noundef !23
  store ptr %self2, ptr %self.dbg.spill3, align 8, !dbg !1234
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !1229, metadata !DIExpression()), !dbg !1232
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !1235, metadata !DIExpression()), !dbg !1238
  store ptr %self2, ptr %data.dbg.spill, align 8, !dbg !1240
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !1241, metadata !DIExpression()), !dbg !1251
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !1253, metadata !DIExpression()), !dbg !1258
  %1 = getelementptr inbounds %"alloc::vec::Vec<i32>", ptr %self, i32 0, i32 1, !dbg !1260
  %len = load i64, ptr %1, align 8, !dbg !1260, !noundef !23
  store i64 %len, ptr %len.dbg.spill, align 8, !dbg !1260
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !1250, metadata !DIExpression()), !dbg !1261
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !1262, metadata !DIExpression()), !dbg !1268
  store ptr %self2, ptr %data_address.dbg.spill, align 8, !dbg !1270
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill, metadata !1267, metadata !DIExpression()), !dbg !1271
  store ptr %self2, ptr %_10, align 8, !dbg !1272
  %2 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 1, !dbg !1272
  store i64 %len, ptr %2, align 8, !dbg !1272
  %3 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 0, !dbg !1273
  %4 = load ptr, ptr %3, align 8, !dbg !1273, !noundef !23
  %5 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 1, !dbg !1273
  %6 = load i64, ptr %5, align 8, !dbg !1273, !noundef !23
  %7 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 0, !dbg !1273
  store ptr %4, ptr %7, align 8, !dbg !1273
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 1, !dbg !1273
  store i64 %6, ptr %8, align 8, !dbg !1273
  %9 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 0, !dbg !1273
  %_2.0 = load ptr, ptr %9, align 8, !dbg !1273, !noundef !23
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 1, !dbg !1273
  %_2.1 = load i64, ptr %10, align 8, !dbg !1273, !noundef !23
  ret void, !dbg !1274
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN77_$LT$alloc..raw_vec..RawVec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hf4585a41b936d0c0E"(ptr align 8 %self) unnamed_addr #1 !dbg !1275 {
start:
  %layout.dbg.spill = alloca { i64, i64 }, align 8
  %ptr.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  %_2 = alloca %"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1281, metadata !DIExpression()), !dbg !1285
  call void @"_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17hd99dce8d4917dd11E"(ptr sret(%"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>") align 8 %_2, ptr align 8 %self), !dbg !1286
  %0 = getelementptr inbounds %"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", ptr %_2, i32 0, i32 1, !dbg !1287
  %1 = load i64, ptr %0, align 8, !dbg !1287, !range !1288, !noundef !23
  %2 = icmp eq i64 %1, 0, !dbg !1287
  %_4 = select i1 %2, i64 0, i64 1, !dbg !1287
  %3 = icmp eq i64 %_4, 1, !dbg !1287
  br i1 %3, label %bb2, label %bb4, !dbg !1287

bb2:                                              ; preds = %start
  %ptr = load ptr, ptr %_2, align 8, !dbg !1289, !nonnull !23, !noundef !23
  store ptr %ptr, ptr %ptr.dbg.spill, align 8, !dbg !1289
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1282, metadata !DIExpression()), !dbg !1289
  %4 = getelementptr inbounds { ptr, { i64, i64 } }, ptr %_2, i32 0, i32 1, !dbg !1290
  %5 = getelementptr inbounds { i64, i64 }, ptr %4, i32 0, i32 0, !dbg !1290
  %layout.0 = load i64, ptr %5, align 8, !dbg !1290, !range !1029, !noundef !23
  %6 = getelementptr inbounds { i64, i64 }, ptr %4, i32 0, i32 1, !dbg !1290
  %layout.1 = load i64, ptr %6, align 8, !dbg !1290, !noundef !23
  %7 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0, !dbg !1290
  store i64 %layout.0, ptr %7, align 8, !dbg !1290
  %8 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1, !dbg !1290
  store i64 %layout.1, ptr %8, align 8, !dbg !1290
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !1284, metadata !DIExpression()), !dbg !1290
  call void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h9ff7dac9e19880c7E"(ptr align 1 %self, ptr %ptr, i64 %layout.0, i64 %layout.1), !dbg !1291
  br label %bb4, !dbg !1292

bb4:                                              ; preds = %bb2, %start
  ret void, !dbg !1293
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal align 4 ptr @"_ZN91_$LT$core..slice..iter..Iter$LT$T$GT$$u20$as$u20$core..iter..traits..iterator..Iterator$GT$4next17h127e18eb3a194651E"(ptr align 8 %self) unnamed_addr #2 !dbg !1294 {
start:
  %self.dbg.spill15 = alloca i64, align 8
  %len.dbg.spill13 = alloca ptr, align 8
  %self.dbg.spill12 = alloca ptr, align 8
  %self.dbg.spill10 = alloca ptr, align 8
  %self.dbg.spill9 = alloca ptr, align 8
  %self.ref0.dbg.spill7 = alloca ptr, align 8
  %old.dbg.spill = alloca ptr, align 8
  %len.dbg.spill = alloca i64, align 8
  %self.dbg.spill6 = alloca ptr, align 8
  %self.dbg.spill4 = alloca ptr, align 8
  %other.ref0.dbg.spill = alloca ptr, align 8
  %end.dbg.spill = alloca ptr, align 8
  %self.dbg.spill2 = alloca ptr, align 8
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  %_24 = alloca ptr, align 8
  %_2 = alloca i8, align 1
  %_0 = alloca ptr, align 8
  %count.dbg.spill = alloca i64, align 8
  %delta.dbg.spill = alloca i64, align 8
  %rhs.dbg.spill = alloca i64, align 8
  %offset.dbg.spill = alloca i64, align 8
  store i64 1, ptr %offset.dbg.spill, align 8, !dbg !1317
  call void @llvm.dbg.declare(metadata ptr %offset.dbg.spill, metadata !1324, metadata !DIExpression()), !dbg !1317
  store i64 1, ptr %rhs.dbg.spill, align 8, !dbg !1334
  call void @llvm.dbg.declare(metadata ptr %rhs.dbg.spill, metadata !1339, metadata !DIExpression()), !dbg !1334
  store i64 1, ptr %delta.dbg.spill, align 8, !dbg !1341
  call void @llvm.dbg.declare(metadata ptr %delta.dbg.spill, metadata !1348, metadata !DIExpression()), !dbg !1341
  store i64 1, ptr %count.dbg.spill, align 8, !dbg !1350
  call void @llvm.dbg.declare(metadata ptr %count.dbg.spill, metadata !1354, metadata !DIExpression()), !dbg !1350
  store ptr %self, ptr %self.dbg.spill, align 8, !dbg !1350
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1312, metadata !DIExpression()), !dbg !1356
  %0 = load ptr, ptr %self.dbg.spill, align 8, !dbg !1350, !nonnull !23, !align !551, !noundef !23
  store ptr %0, ptr %self.ref0.dbg.spill, align 8, !dbg !1350
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1357, metadata !DIExpression()), !dbg !1365
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1323, metadata !DIExpression()), !dbg !1367
  br i1 false, label %bb1, label %bb2, !dbg !1368

bb2:                                              ; preds = %start
  %self1 = getelementptr inbounds { ptr, ptr }, ptr %self, i32 0, i32 1, !dbg !1368
  store ptr %self1, ptr %self.dbg.spill2, align 8, !dbg !1368
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1369, metadata !DIExpression()), !dbg !1379
  %end = load ptr, ptr %self1, align 8, !dbg !1368, !nonnull !23, !noundef !23
  store ptr %end, ptr %end.dbg.spill, align 8, !dbg !1368
  call void @llvm.dbg.declare(metadata ptr %end.dbg.spill, metadata !1315, metadata !DIExpression()), !dbg !1381
  store ptr %end.dbg.spill, ptr %other.ref0.dbg.spill, align 8, !dbg !1368
  call void @llvm.dbg.declare(metadata ptr %other.ref0.dbg.spill, metadata !1364, metadata !DIExpression()), !dbg !1382
  call void @llvm.dbg.declare(metadata ptr %end.dbg.spill, metadata !1383, metadata !DIExpression()), !dbg !1386
  %self3 = load ptr, ptr %self, align 8, !dbg !1388, !nonnull !23, !noundef !23
  store ptr %self3, ptr %self.dbg.spill4, align 8, !dbg !1388
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill4, metadata !1389, metadata !DIExpression()), !dbg !1392
  %1 = icmp eq ptr %self3, %end, !dbg !1388
  %2 = zext i1 %1 to i8, !dbg !1388
  store i8 %2, ptr %_2, align 1, !dbg !1388
  br label %bb3, !dbg !1368

bb1:                                              ; preds = %start
  %3 = getelementptr inbounds { ptr, ptr }, ptr %self, i32 0, i32 1, !dbg !1368
  %self5 = load ptr, ptr %3, align 8, !dbg !1368, !noundef !23
  store ptr %self5, ptr %self.dbg.spill6, align 8, !dbg !1368
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill6, metadata !1394, metadata !DIExpression()), !dbg !1399
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill6, metadata !1401, metadata !DIExpression()), !dbg !1404
  %len = ptrtoint ptr %self5 to i64, !dbg !1406
  store i64 %len, ptr %len.dbg.spill, align 8, !dbg !1406
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !1313, metadata !DIExpression()), !dbg !1407
  %4 = icmp eq i64 %len, 0, !dbg !1407
  %5 = zext i1 %4 to i8, !dbg !1407
  store i8 %5, ptr %_2, align 1, !dbg !1407
  br label %bb3, !dbg !1368

bb3:                                              ; preds = %bb1, %bb2
  %6 = load i8, ptr %_2, align 1, !dbg !1368, !range !429, !noundef !23
  %7 = trunc i8 %6 to i1, !dbg !1368
  br i1 %7, label %bb4, label %bb5, !dbg !1368

bb5:                                              ; preds = %bb3
  %old = load ptr, ptr %self, align 8, !dbg !1408, !nonnull !23, !noundef !23
  store ptr %old, ptr %old.dbg.spill, align 8, !dbg !1408
  call void @llvm.dbg.declare(metadata ptr %old.dbg.spill, metadata !1325, metadata !DIExpression()), !dbg !1409
  store ptr %old.dbg.spill, ptr %self.ref0.dbg.spill7, align 8, !dbg !1408
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill7, metadata !1410, metadata !DIExpression()), !dbg !1416
  call void @llvm.dbg.declare(metadata ptr %old.dbg.spill, metadata !1418, metadata !DIExpression()), !dbg !1421
  br i1 false, label %bb7, label %bb8, !dbg !1423

bb4:                                              ; preds = %bb3
  store ptr null, ptr %_0, align 8, !dbg !1424
  br label %bb6, !dbg !1425

bb8:                                              ; preds = %bb5
  %self8 = load ptr, ptr %self, align 8, !dbg !1426, !nonnull !23, !noundef !23
  store ptr %self8, ptr %self.dbg.spill9, align 8, !dbg !1426
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill9, metadata !1347, metadata !DIExpression()), !dbg !1427
  store ptr %self8, ptr %self.dbg.spill10, align 8, !dbg !1428
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill10, metadata !1353, metadata !DIExpression()), !dbg !1429
  %_26 = getelementptr inbounds i32, ptr %self8, i64 1, !dbg !1430
  store ptr %_26, ptr %_24, align 8, !dbg !1431
  %8 = load ptr, ptr %_24, align 8, !dbg !1432, !nonnull !23, !noundef !23
  store ptr %8, ptr %self, align 8, !dbg !1432
  br label %bb9, !dbg !1423

bb7:                                              ; preds = %bb5
  %self11 = getelementptr inbounds { ptr, ptr }, ptr %self, i32 0, i32 1, !dbg !1423
  store ptr %self11, ptr %self.dbg.spill12, align 8, !dbg !1423
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill12, metadata !1433, metadata !DIExpression()), !dbg !1441
  store ptr %self11, ptr %len.dbg.spill13, align 8, !dbg !1443
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill13, metadata !1327, metadata !DIExpression()), !dbg !1444
  %self14 = load i64, ptr %self11, align 8, !dbg !1445, !noundef !23
  store i64 %self14, ptr %self.dbg.spill15, align 8, !dbg !1445
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill15, metadata !1338, metadata !DIExpression()), !dbg !1334
  %_20 = sub nuw i64 %self14, 1, !dbg !1334
  store i64 %_20, ptr %self11, align 8, !dbg !1446
  br label %bb9, !dbg !1423

bb9:                                              ; preds = %bb7, %bb8
  store ptr %old, ptr %_0, align 8, !dbg !1447
  br label %bb6, !dbg !1425

bb6:                                              ; preds = %bb9, %bb4
  %9 = load ptr, ptr %_0, align 8, !dbg !1448, !align !283, !noundef !23
  ret ptr %9, !dbg !1448
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN35c_malloc_rust_vec_from_raw_parts_ub4main17hbe618e4440515d5eE() unnamed_addr #1 personality ptr @rust_eh_personality !dbg !1449 {
start:
  %f.dbg.spill.i = alloca ptr, align 8
  %x.dbg.spill.i = alloca ptr, align 8
  %_0.i = alloca { ptr, ptr }, align 8
  %0 = alloca { ptr, i32 }, align 8
  %p.dbg.spill = alloca ptr, align 8
  %_11 = alloca [1 x { ptr, ptr }], align 8
  %_7 = alloca %"core::fmt::Arguments<'_>", align 8
  %v = alloca %"alloc::vec::Vec<i32>", align 8
  call void @llvm.dbg.declare(metadata ptr %v, metadata !1455, metadata !DIExpression()), !dbg !1457
  %p = call ptr @c_alloc_four_i32(), !dbg !1458
  store ptr %p, ptr %p.dbg.spill, align 8, !dbg !1458
  call void @llvm.dbg.declare(metadata ptr %p.dbg.spill, metadata !1453, metadata !DIExpression()), !dbg !1459
  %_2 = call zeroext i1 @"_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h20e51ee65feb3282E"(ptr %p), !dbg !1460
  br i1 %_2, label %bb8, label %bb3, !dbg !1460

bb3:                                              ; preds = %start
  call void @"_ZN5alloc3vec12Vec$LT$T$GT$14from_raw_parts17ha7ad16d55daf198aE"(ptr sret(%"alloc::vec::Vec<i32>") align 8 %v, ptr %p, i64 4, i64 4), !dbg !1461
  store ptr %v, ptr %x.dbg.spill.i, align 8
  call void @llvm.dbg.declare(metadata ptr %x.dbg.spill.i, metadata !1462, metadata !DIExpression()), !dbg !1469
  call void @llvm.dbg.declare(metadata ptr %x.dbg.spill.i, metadata !1471, metadata !DIExpression()), !dbg !1479
  store ptr @"_ZN65_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17h92832e18201ba0d4E", ptr %f.dbg.spill.i, align 8, !dbg !1481
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill.i, metadata !1478, metadata !DIExpression()), !dbg !1482
  store ptr %v, ptr %_0.i, align 8, !dbg !1483
  %1 = getelementptr inbounds { ptr, ptr }, ptr %_0.i, i32 0, i32 1, !dbg !1483
  store ptr @"_ZN65_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17h92832e18201ba0d4E", ptr %1, align 8, !dbg !1483
  %2 = load ptr, ptr %_0.i, align 8, !dbg !1484, !nonnull !23, !align !1485, !noundef !23
  %3 = getelementptr inbounds { ptr, ptr }, ptr %_0.i, i32 0, i32 1, !dbg !1484
  %4 = load ptr, ptr %3, align 8, !dbg !1484, !nonnull !23, !noundef !23
  %5 = insertvalue { ptr, ptr } poison, ptr %2, 0, !dbg !1484
  %6 = insertvalue { ptr, ptr } %5, ptr %4, 1, !dbg !1484
  br label %bb5, !dbg !1484

bb8:                                              ; preds = %bb7, %start
  ret void, !dbg !1486

bb9:                                              ; preds = %cleanup
  invoke void @"_ZN4core3ptr47drop_in_place$LT$alloc..vec..Vec$LT$i32$GT$$GT$17h62826df5e650e34fE"(ptr align 8 %v) #11
          to label %bb10 unwind label %terminate, !dbg !1487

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
  %_12.0 = extractvalue { ptr, ptr } %6, 0, !dbg !1488
  %_12.1 = extractvalue { ptr, ptr } %6, 1, !dbg !1488
  %12 = getelementptr inbounds [1 x { ptr, ptr }], ptr %_11, i64 0, i64 0, !dbg !1488
  %13 = getelementptr inbounds { ptr, ptr }, ptr %12, i32 0, i32 0, !dbg !1488
  store ptr %_12.0, ptr %13, align 8, !dbg !1488
  %14 = getelementptr inbounds { ptr, ptr }, ptr %12, i32 0, i32 1, !dbg !1488
  store ptr %_12.1, ptr %14, align 8, !dbg !1488
  invoke void @_ZN4core3fmt9Arguments6new_v117haba8379addf07b51E(ptr sret(%"core::fmt::Arguments<'_>") align 8 %_7, ptr align 8 @alloc_4ed11f17954caf7854f80f02ae34907e, i64 2, ptr align 8 %_11, i64 1)
          to label %bb6 unwind label %cleanup, !dbg !1488

bb6:                                              ; preds = %bb5
  invoke void @_ZN3std2io5stdio6_print17hf964adb1e4cac88cE(ptr align 8 %_7)
          to label %bb7 unwind label %cleanup, !dbg !1488

bb7:                                              ; preds = %bb6
  call void @"_ZN4core3ptr47drop_in_place$LT$alloc..vec..Vec$LT$i32$GT$$GT$17h62826df5e650e34fE"(ptr align 8 %v), !dbg !1487
  br label %bb8, !dbg !1487

terminate:                                        ; preds = %bb9
  %15 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %16 = extractvalue { ptr, i32 } %15, 0
  %17 = extractvalue { ptr, i32 } %15, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #12, !dbg !1489
  unreachable, !dbg !1489

bb10:                                             ; preds = %bb9
  %18 = load ptr, ptr %0, align 8, !dbg !1489, !noundef !23
  %19 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !1489
  %20 = load i32, ptr %19, align 8, !dbg !1489, !noundef !23
  %21 = insertvalue { ptr, i32 } poison, ptr %18, 0, !dbg !1489
  %22 = insertvalue { ptr, i32 } %21, i32 %20, 1, !dbg !1489
  resume { ptr, i32 } %22, !dbg !1489
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #3

; Function Attrs: nonlazybind uwtable
declare i64 @_ZN3std2rt19lang_start_internal17h7a7eedd630d50e0eE(ptr align 1, ptr align 8, i64, ptr, i8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare void @_ZN4core3fmt9Formatter10debug_list17h320dd408ad479ff3E(ptr sret(%"core::fmt::builders::DebugList<'_, '_>") align 8, ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_ZN4core3fmt8builders9DebugList6finish17hb0568fb676d68e69E(ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_ZN4core3fmt9Formatter15debug_lower_hex17h7b58afc401ec664fE(ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @_ZN4core3fmt9Formatter15debug_upper_hex17h494e77b9bdfac909E(ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN4core3fmt3num3imp52_$LT$impl$u20$core..fmt..Display$u20$for$u20$i32$GT$3fmt17h0f19bf440c123f6dE"(ptr align 4, ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN4core3fmt3num53_$LT$impl$u20$core..fmt..UpperHex$u20$for$u20$i32$GT$3fmt17h3cc888faaa8273f6E"(ptr align 4, ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN4core3fmt3num53_$LT$impl$u20$core..fmt..LowerHex$u20$for$u20$i32$GT$3fmt17hf3c2cf1f15aad861E"(ptr align 4, ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare align 8 ptr @_ZN4core3fmt8builders9DebugList5entry17hc388790f90cc1ebcE(ptr align 8, ptr align 1, ptr align 8) unnamed_addr #1

; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_ZN4core9panicking9panic_fmt17he18bda85bf9a5cefE(ptr align 8, ptr align 8) unnamed_addr #4

; Function Attrs: cold noinline noreturn nounwind nonlazybind uwtable
declare void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() unnamed_addr #5

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #6

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite)
declare void @llvm.assume(i1 noundef) #7

; Function Attrs: nounwind nonlazybind allockind("free") uwtable
declare void @__rust_dealloc(ptr allocptr, i64, i64) unnamed_addr #8

; Function Attrs: nonlazybind uwtable
declare ptr @c_alloc_four_i32() unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare void @_ZN3std2io5stdio6_print17hf964adb1e4cac88cE(ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #9 {
top:
  %2 = load volatile i8, ptr @__rustc_debug_gdb_scripts_section__, align 1
  %3 = sext i32 %0 to i64
  %4 = call i64 @_ZN3std2rt10lang_start17hc6ee7ad578bee0b7E(ptr @_ZN35c_malloc_rust_vec_from_raw_parts_ub4main17hbe618e4440515d5eE, i64 %3, ptr %1, i8 0)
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

!llvm.module.flags = !{!34, !35, !36, !37, !38}
!llvm.ident = !{!39}
!llvm.dbg.cu = !{!40}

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
!25 = distinct !DIGlobalVariable(name: "<&i32 as core::fmt::Debug>::{vtable}", scope: null, file: !2, type: !26, isLocal: true, isDefinition: true)
!26 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "<&i32 as core::fmt::Debug>::{vtable_type}", file: !2, size: 256, align: 64, flags: DIFlagArtificial, elements: !27, vtableHolder: !32, templateParams: !23, identifier: "7cdcfc6e278883cc8b59bc3ab57dc71f")
!27 = !{!28, !29, !30, !31}
!28 = !DIDerivedType(tag: DW_TAG_member, name: "drop_in_place", scope: !26, file: !2, baseType: !6, size: 64, align: 64)
!29 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !26, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!30 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !26, file: !2, baseType: !9, size: 64, align: 64, offset: 128)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "__method3", scope: !26, file: !2, baseType: !6, size: 64, align: 64, offset: 192)
!32 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&i32", baseType: !33, size: 64, align: 64, dwarfAddressSpace: 0)
!33 = !DIBasicType(name: "i32", size: 32, encoding: DW_ATE_signed)
!34 = !{i32 8, !"PIC Level", i32 2}
!35 = !{i32 7, !"PIE Level", i32 2}
!36 = !{i32 2, !"RtLibUseGOT", i32 1}
!37 = !{i32 2, !"Dwarf Version", i32 4}
!38 = !{i32 2, !"Debug Info Version", i32 3}
!39 = !{!"rustc version 1.73.0-nightly (0d95f9132 2023-07-26)"}
!40 = distinct !DICompileUnit(language: DW_LANG_Rust, file: !41, producer: "clang LLVM (rustc version 1.73.0-nightly (0d95f9132 2023-07-26))", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !42, globals: !122, splitDebugInlining: false)
!41 = !DIFile(filename: "src/main.rs/@/cqkciyxd5ipf2f2", directory: "/tmp/project")
!42 = !{!43, !53}
!43 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "Alignment", scope: !44, file: !2, baseType: !47, size: 8, align: 8, flags: DIFlagEnumClass, elements: !48)
!44 = !DINamespace(name: "rt", scope: !45)
!45 = !DINamespace(name: "fmt", scope: !46)
!46 = !DINamespace(name: "core", scope: null)
!47 = !DIBasicType(name: "u8", size: 8, encoding: DW_ATE_unsigned)
!48 = !{!49, !50, !51, !52}
!49 = !DIEnumerator(name: "Left", value: 0, isUnsigned: true)
!50 = !DIEnumerator(name: "Right", value: 1, isUnsigned: true)
!51 = !DIEnumerator(name: "Center", value: 2, isUnsigned: true)
!52 = !DIEnumerator(name: "Unknown", value: 3, isUnsigned: true)
!53 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "AlignmentEnum64", scope: !54, file: !2, baseType: !56, size: 64, align: 64, flags: DIFlagEnumClass, elements: !57)
!54 = !DINamespace(name: "alignment", scope: !55)
!55 = !DINamespace(name: "ptr", scope: !46)
!56 = !DIBasicType(name: "u64", size: 64, encoding: DW_ATE_unsigned)
!57 = !{!58, !59, !60, !61, !62, !63, !64, !65, !66, !67, !68, !69, !70, !71, !72, !73, !74, !75, !76, !77, !78, !79, !80, !81, !82, !83, !84, !85, !86, !87, !88, !89, !90, !91, !92, !93, !94, !95, !96, !97, !98, !99, !100, !101, !102, !103, !104, !105, !106, !107, !108, !109, !110, !111, !112, !113, !114, !115, !116, !117, !118, !119, !120, !121}
!58 = !DIEnumerator(name: "_Align1Shl0", value: 1, isUnsigned: true)
!59 = !DIEnumerator(name: "_Align1Shl1", value: 2, isUnsigned: true)
!60 = !DIEnumerator(name: "_Align1Shl2", value: 4, isUnsigned: true)
!61 = !DIEnumerator(name: "_Align1Shl3", value: 8, isUnsigned: true)
!62 = !DIEnumerator(name: "_Align1Shl4", value: 16, isUnsigned: true)
!63 = !DIEnumerator(name: "_Align1Shl5", value: 32, isUnsigned: true)
!64 = !DIEnumerator(name: "_Align1Shl6", value: 64, isUnsigned: true)
!65 = !DIEnumerator(name: "_Align1Shl7", value: 128, isUnsigned: true)
!66 = !DIEnumerator(name: "_Align1Shl8", value: 256, isUnsigned: true)
!67 = !DIEnumerator(name: "_Align1Shl9", value: 512, isUnsigned: true)
!68 = !DIEnumerator(name: "_Align1Shl10", value: 1024, isUnsigned: true)
!69 = !DIEnumerator(name: "_Align1Shl11", value: 2048, isUnsigned: true)
!70 = !DIEnumerator(name: "_Align1Shl12", value: 4096, isUnsigned: true)
!71 = !DIEnumerator(name: "_Align1Shl13", value: 8192, isUnsigned: true)
!72 = !DIEnumerator(name: "_Align1Shl14", value: 16384, isUnsigned: true)
!73 = !DIEnumerator(name: "_Align1Shl15", value: 32768, isUnsigned: true)
!74 = !DIEnumerator(name: "_Align1Shl16", value: 65536, isUnsigned: true)
!75 = !DIEnumerator(name: "_Align1Shl17", value: 131072, isUnsigned: true)
!76 = !DIEnumerator(name: "_Align1Shl18", value: 262144, isUnsigned: true)
!77 = !DIEnumerator(name: "_Align1Shl19", value: 524288, isUnsigned: true)
!78 = !DIEnumerator(name: "_Align1Shl20", value: 1048576, isUnsigned: true)
!79 = !DIEnumerator(name: "_Align1Shl21", value: 2097152, isUnsigned: true)
!80 = !DIEnumerator(name: "_Align1Shl22", value: 4194304, isUnsigned: true)
!81 = !DIEnumerator(name: "_Align1Shl23", value: 8388608, isUnsigned: true)
!82 = !DIEnumerator(name: "_Align1Shl24", value: 16777216, isUnsigned: true)
!83 = !DIEnumerator(name: "_Align1Shl25", value: 33554432, isUnsigned: true)
!84 = !DIEnumerator(name: "_Align1Shl26", value: 67108864, isUnsigned: true)
!85 = !DIEnumerator(name: "_Align1Shl27", value: 134217728, isUnsigned: true)
!86 = !DIEnumerator(name: "_Align1Shl28", value: 268435456, isUnsigned: true)
!87 = !DIEnumerator(name: "_Align1Shl29", value: 536870912, isUnsigned: true)
!88 = !DIEnumerator(name: "_Align1Shl30", value: 1073741824, isUnsigned: true)
!89 = !DIEnumerator(name: "_Align1Shl31", value: 2147483648, isUnsigned: true)
!90 = !DIEnumerator(name: "_Align1Shl32", value: 4294967296, isUnsigned: true)
!91 = !DIEnumerator(name: "_Align1Shl33", value: 8589934592, isUnsigned: true)
!92 = !DIEnumerator(name: "_Align1Shl34", value: 17179869184, isUnsigned: true)
!93 = !DIEnumerator(name: "_Align1Shl35", value: 34359738368, isUnsigned: true)
!94 = !DIEnumerator(name: "_Align1Shl36", value: 68719476736, isUnsigned: true)
!95 = !DIEnumerator(name: "_Align1Shl37", value: 137438953472, isUnsigned: true)
!96 = !DIEnumerator(name: "_Align1Shl38", value: 274877906944, isUnsigned: true)
!97 = !DIEnumerator(name: "_Align1Shl39", value: 549755813888, isUnsigned: true)
!98 = !DIEnumerator(name: "_Align1Shl40", value: 1099511627776, isUnsigned: true)
!99 = !DIEnumerator(name: "_Align1Shl41", value: 2199023255552, isUnsigned: true)
!100 = !DIEnumerator(name: "_Align1Shl42", value: 4398046511104, isUnsigned: true)
!101 = !DIEnumerator(name: "_Align1Shl43", value: 8796093022208, isUnsigned: true)
!102 = !DIEnumerator(name: "_Align1Shl44", value: 17592186044416, isUnsigned: true)
!103 = !DIEnumerator(name: "_Align1Shl45", value: 35184372088832, isUnsigned: true)
!104 = !DIEnumerator(name: "_Align1Shl46", value: 70368744177664, isUnsigned: true)
!105 = !DIEnumerator(name: "_Align1Shl47", value: 140737488355328, isUnsigned: true)
!106 = !DIEnumerator(name: "_Align1Shl48", value: 281474976710656, isUnsigned: true)
!107 = !DIEnumerator(name: "_Align1Shl49", value: 562949953421312, isUnsigned: true)
!108 = !DIEnumerator(name: "_Align1Shl50", value: 1125899906842624, isUnsigned: true)
!109 = !DIEnumerator(name: "_Align1Shl51", value: 2251799813685248, isUnsigned: true)
!110 = !DIEnumerator(name: "_Align1Shl52", value: 4503599627370496, isUnsigned: true)
!111 = !DIEnumerator(name: "_Align1Shl53", value: 9007199254740992, isUnsigned: true)
!112 = !DIEnumerator(name: "_Align1Shl54", value: 18014398509481984, isUnsigned: true)
!113 = !DIEnumerator(name: "_Align1Shl55", value: 36028797018963968, isUnsigned: true)
!114 = !DIEnumerator(name: "_Align1Shl56", value: 72057594037927936, isUnsigned: true)
!115 = !DIEnumerator(name: "_Align1Shl57", value: 144115188075855872, isUnsigned: true)
!116 = !DIEnumerator(name: "_Align1Shl58", value: 288230376151711744, isUnsigned: true)
!117 = !DIEnumerator(name: "_Align1Shl59", value: 576460752303423488, isUnsigned: true)
!118 = !DIEnumerator(name: "_Align1Shl60", value: 1152921504606846976, isUnsigned: true)
!119 = !DIEnumerator(name: "_Align1Shl61", value: 2305843009213693952, isUnsigned: true)
!120 = !DIEnumerator(name: "_Align1Shl62", value: 4611686018427387904, isUnsigned: true)
!121 = !DIEnumerator(name: "_Align1Shl63", value: 9223372036854775808, isUnsigned: true)
!122 = !{!0, !24}
!123 = distinct !DISubprogram(name: "__rust_begin_short_backtrace<fn(), ()>", linkageName: "_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h082b619f307f5021E", scope: !125, file: !124, line: 131, type: !127, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !133, retainedNodes: !129)
!124 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys_common/backtrace.rs", directory: "", checksumkind: CSK_MD5, checksum: "0553836ccb1e2c5bcd0b50f9a33399f2")
!125 = !DINamespace(name: "backtrace", scope: !126)
!126 = !DINamespace(name: "sys_common", scope: !17)
!127 = !DISubroutineType(types: !128)
!128 = !{null, !20}
!129 = !{!130, !131}
!130 = !DILocalVariable(name: "f", arg: 1, scope: !123, file: !124, line: 131, type: !20)
!131 = !DILocalVariable(name: "result", scope: !132, file: !124, line: 135, type: !7, align: 1)
!132 = distinct !DILexicalBlock(scope: !123, file: !124, line: 135, column: 5)
!133 = !{!134, !135}
!134 = !DITemplateTypeParameter(name: "F", type: !20)
!135 = !DITemplateTypeParameter(name: "T", type: !7)
!136 = !DILocalVariable(name: "dummy", scope: !137, file: !138, line: 292, type: !7, align: 1)
!137 = distinct !DISubprogram(name: "black_box<()>", linkageName: "_ZN4core4hint9black_box17h6052c7f33554a236E", scope: !139, file: !138, line: 292, type: !140, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !143, retainedNodes: !142)
!138 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/hint.rs", directory: "", checksumkind: CSK_MD5, checksum: "abfb30215b829e2044a72c49db9551bc")
!139 = !DINamespace(name: "hint", scope: !46)
!140 = !DISubroutineType(types: !141)
!141 = !{null, !7}
!142 = !{!136}
!143 = !{!135}
!144 = !DILocation(line: 292, column: 27, scope: !137, inlinedAt: !145)
!145 = !DILocation(line: 138, column: 5, scope: !132)
!146 = !DILocation(line: 131, column: 43, scope: !123)
!147 = !DILocation(line: 135, column: 9, scope: !132)
!148 = !DILocation(line: 135, column: 18, scope: !123)
!149 = !DILocation(line: 293, column: 5, scope: !137, inlinedAt: !145)
!150 = !{i32 2686368}
!151 = !DILocation(line: 141, column: 2, scope: !123)
!152 = distinct !DISubprogram(name: "lang_start<()>", linkageName: "_ZN3std2rt10lang_start17hc6ee7ad578bee0b7E", scope: !16, file: !153, line: 159, type: !154, scopeLine: 159, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !143, retainedNodes: !159)
!153 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/rt.rs", directory: "", checksumkind: CSK_MD5, checksum: "cc84fb732e98226bd431c2a38372d049")
!154 = !DISubroutineType(types: !155)
!155 = !{!156, !20, !156, !157, !47}
!156 = !DIBasicType(name: "isize", size: 64, encoding: DW_ATE_signed)
!157 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const *const u8", baseType: !158, size: 64, align: 64, dwarfAddressSpace: 0)
!158 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const u8", baseType: !47, size: 64, align: 64, dwarfAddressSpace: 0)
!159 = !{!160, !161, !162, !163, !164}
!160 = !DILocalVariable(name: "main", arg: 1, scope: !152, file: !153, line: 160, type: !20)
!161 = !DILocalVariable(name: "argc", arg: 2, scope: !152, file: !153, line: 161, type: !156)
!162 = !DILocalVariable(name: "argv", arg: 3, scope: !152, file: !153, line: 162, type: !157)
!163 = !DILocalVariable(name: "sigpipe", arg: 4, scope: !152, file: !153, line: 163, type: !47)
!164 = !DILocalVariable(name: "v", scope: !165, file: !153, line: 165, type: !156, align: 8)
!165 = distinct !DILexicalBlock(scope: !152, file: !153, line: 165, column: 5)
!166 = !DILocation(line: 160, column: 5, scope: !152)
!167 = !DILocation(line: 161, column: 5, scope: !152)
!168 = !DILocation(line: 162, column: 5, scope: !152)
!169 = !DILocation(line: 163, column: 5, scope: !152)
!170 = !DILocation(line: 166, column: 10, scope: !152)
!171 = !DILocation(line: 165, column: 17, scope: !152)
!172 = !DILocation(line: 165, column: 12, scope: !152)
!173 = !DILocation(line: 165, column: 12, scope: !165)
!174 = !DILocation(line: 172, column: 2, scope: !152)
!175 = distinct !DISubprogram(name: "{closure#0}<()>", linkageName: "_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h047de0dd854ff48bE", scope: !15, file: !153, line: 166, type: !176, scopeLine: 166, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !143, retainedNodes: !179)
!176 = !DISubroutineType(types: !177)
!177 = !{!33, !178}
!178 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::rt::lang_start::{closure_env#0}<()>", baseType: !14, size: 64, align: 64, dwarfAddressSpace: 0)
!179 = !{!180}
!180 = !DILocalVariable(name: "main", scope: !175, file: !153, line: 160, type: !20, align: 8)
!181 = !DILocation(line: 160, column: 5, scope: !175)
!182 = !DILocation(line: 166, column: 77, scope: !175)
!183 = !DILocation(line: 166, column: 18, scope: !175)
!184 = !DILocalVariable(name: "self", arg: 1, scope: !185, file: !186, line: 1888, type: !187)
!185 = distinct !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217hcd51a65f450eaf65E", scope: !187, file: !186, line: 1888, type: !198, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !23, declaration: !200, retainedNodes: !201)
!186 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/process.rs", directory: "", checksumkind: CSK_MD5, checksum: "a3ab41e1c7072c6722e8fac9d4b59562")
!187 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ExitCode", scope: !188, file: !2, size: 8, align: 8, elements: !189, templateParams: !23, identifier: "8536e64df2e8277ae58e7b5ed6b0a094")
!188 = !DINamespace(name: "process", scope: !17)
!189 = !{!190}
!190 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !187, file: !2, baseType: !191, size: 8, align: 8)
!191 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ExitCode", scope: !192, file: !2, size: 8, align: 8, elements: !196, templateParams: !23, identifier: "66c6440b7a4854b9e0d43b251526d08f")
!192 = !DINamespace(name: "process_common", scope: !193)
!193 = !DINamespace(name: "process", scope: !194)
!194 = !DINamespace(name: "unix", scope: !195)
!195 = !DINamespace(name: "sys", scope: !17)
!196 = !{!197}
!197 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !191, file: !2, baseType: !47, size: 8, align: 8)
!198 = !DISubroutineType(types: !199)
!199 = !{!33, !187}
!200 = !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217hcd51a65f450eaf65E", scope: !187, file: !186, line: 1888, type: !198, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!201 = !{!184}
!202 = !DILocation(line: 1888, column: 19, scope: !185, inlinedAt: !203)
!203 = !DILocation(line: 166, column: 92, scope: !175)
!204 = !DILocalVariable(name: "self", scope: !205, file: !206, line: 593, type: !212, align: 8)
!205 = distinct !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217h6b6d65c1aa5e0697E", scope: !191, file: !206, line: 593, type: !207, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !23, declaration: !210, retainedNodes: !211)
!206 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys/unix/process/process_common.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc99ea2d03ef7296b61bb7763bd7a561")
!207 = !DISubroutineType(types: !208)
!208 = !{!33, !209}
!209 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::sys::unix::process::process_common::ExitCode", baseType: !191, size: 64, align: 64, dwarfAddressSpace: 0)
!210 = !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217h6b6d65c1aa5e0697E", scope: !191, file: !206, line: 593, type: !207, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!211 = !{!204}
!212 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::sys::unix::process::process_common::ExitCode", baseType: !191, size: 64, align: 64, dwarfAddressSpace: 0)
!213 = !DILocation(line: 593, column: 19, scope: !205, inlinedAt: !214)
!214 = !DILocation(line: 1889, column: 16, scope: !185, inlinedAt: !203)
!215 = !DILocation(line: 594, column: 9, scope: !205, inlinedAt: !214)
!216 = !DILocation(line: 166, column: 100, scope: !175)
!217 = distinct !DISubprogram(name: "fmt<i32>", linkageName: "_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17hffd40903ef6ca936E", scope: !219, file: !218, line: 2268, type: !220, scopeLine: 2268, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !278, retainedNodes: !275)
!218 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/fmt/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "1a732c99c57cb2d76a548fb6f43c5e00")
!219 = !DINamespace(name: "{impl#53}", scope: !45)
!220 = !DISubroutineType(types: !221)
!221 = !{!222, !239, !240}
!222 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<(), core::fmt::Error>", scope: !223, file: !2, size: 8, align: 8, elements: !224, templateParams: !23, identifier: "c16cd1ddb2cfd6554219dea51577a2e8")
!223 = !DINamespace(name: "result", scope: !46)
!224 = !{!225}
!225 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !222, file: !2, size: 8, align: 8, elements: !226, templateParams: !23, identifier: "a4ecf398778c2e848e3c1220a4a76b61", discriminator: !238)
!226 = !{!227, !234}
!227 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !225, file: !2, baseType: !228, size: 8, align: 8, extraData: i128 0)
!228 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !222, file: !2, size: 8, align: 8, elements: !229, templateParams: !231, identifier: "3ffb1052c90972388064fd146e2f8322")
!229 = !{!230}
!230 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !228, file: !2, baseType: !7, align: 8, offset: 8)
!231 = !{!135, !232}
!232 = !DITemplateTypeParameter(name: "E", type: !233)
!233 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Error", scope: !45, file: !2, align: 8, elements: !23, identifier: "fabf462d593cb7323bab87c5ccae99e5")
!234 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !225, file: !2, baseType: !235, size: 8, align: 8, extraData: i128 1)
!235 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !222, file: !2, size: 8, align: 8, elements: !236, templateParams: !231, identifier: "31eded78ee8f6405b3f6b25230fcb7f2")
!236 = !{!237}
!237 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !235, file: !2, baseType: !233, align: 8, offset: 8)
!238 = !DIDerivedType(tag: DW_TAG_member, scope: !222, file: !2, baseType: !47, size: 8, align: 8, flags: DIFlagArtificial)
!239 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&&i32", baseType: !32, size: 64, align: 64, dwarfAddressSpace: 0)
!240 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut core::fmt::Formatter", baseType: !241, size: 64, align: 64, dwarfAddressSpace: 0)
!241 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Formatter", scope: !45, file: !2, size: 512, align: 64, elements: !242, templateParams: !23, identifier: "24db6a957babfa7ad21e87b629d084b9")
!242 = !{!243, !245, !247, !248, !263, !264}
!243 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !241, file: !2, baseType: !244, size: 32, align: 32, offset: 416)
!244 = !DIBasicType(name: "u32", size: 32, encoding: DW_ATE_unsigned)
!245 = !DIDerivedType(tag: DW_TAG_member, name: "fill", scope: !241, file: !2, baseType: !246, size: 32, align: 32, offset: 384)
!246 = !DIBasicType(name: "char", size: 32, encoding: DW_ATE_UTF)
!247 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !241, file: !2, baseType: !43, size: 8, align: 8, offset: 448)
!248 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !241, file: !2, baseType: !249, size: 128, align: 64)
!249 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<usize>", scope: !250, file: !2, size: 128, align: 64, elements: !251, templateParams: !23, identifier: "373286e49741ea7212c919f559823729")
!250 = !DINamespace(name: "option", scope: !46)
!251 = !{!252}
!252 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !249, file: !2, size: 128, align: 64, elements: !253, templateParams: !23, identifier: "27282f56e5ac35eac4208dca9d3e9750", discriminator: !262)
!253 = !{!254, !258}
!254 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !252, file: !2, baseType: !255, size: 128, align: 64, extraData: i128 0)
!255 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !249, file: !2, size: 128, align: 64, elements: !23, templateParams: !256, identifier: "940c2d1a2bf03f4fa2ded9c6cfa4dfdb")
!256 = !{!257}
!257 = !DITemplateTypeParameter(name: "T", type: !9)
!258 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !252, file: !2, baseType: !259, size: 128, align: 64, extraData: i128 1)
!259 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !249, file: !2, size: 128, align: 64, elements: !260, templateParams: !256, identifier: "2d2e55d78e19b5a1a3da181652619641")
!260 = !{!261}
!261 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !259, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!262 = !DIDerivedType(tag: DW_TAG_member, scope: !249, file: !2, baseType: !56, size: 64, align: 64, flags: DIFlagArtificial)
!263 = !DIDerivedType(tag: DW_TAG_member, name: "precision", scope: !241, file: !2, baseType: !249, size: 128, align: 64, offset: 128)
!264 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !241, file: !2, baseType: !265, size: 128, align: 64, offset: 256)
!265 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&mut dyn core::fmt::Write", file: !2, size: 128, align: 64, elements: !266, templateParams: !23, identifier: "2bb765ae47838f245a33dd12f32f1c80")
!266 = !{!267, !270}
!267 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !265, file: !2, baseType: !268, size: 64, align: 64)
!268 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !269, size: 64, align: 64, dwarfAddressSpace: 0)
!269 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "dyn core::fmt::Write", file: !2, align: 8, elements: !23, identifier: "14b68421bcc4d310326cdecd9e8b251b")
!270 = !DIDerivedType(tag: DW_TAG_member, name: "vtable", scope: !265, file: !2, baseType: !271, size: 64, align: 64, offset: 64)
!271 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&[usize; 3]", baseType: !272, size: 64, align: 64, dwarfAddressSpace: 0)
!272 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 192, align: 64, elements: !273)
!273 = !{!274}
!274 = !DISubrange(count: 3, lowerBound: 0)
!275 = !{!276, !277}
!276 = !DILocalVariable(name: "self", arg: 1, scope: !217, file: !218, line: 2268, type: !239)
!277 = !DILocalVariable(name: "f", arg: 2, scope: !217, file: !218, line: 2268, type: !240)
!278 = !{!279}
!279 = !DITemplateTypeParameter(name: "T", type: !33)
!280 = !DILocation(line: 2268, column: 20, scope: !217)
!281 = !DILocation(line: 2268, column: 27, scope: !217)
!282 = !DILocation(line: 2268, column: 71, scope: !217)
!283 = !{i64 4}
!284 = !DILocation(line: 2268, column: 62, scope: !217)
!285 = !DILocation(line: 2268, column: 84, scope: !217)
!286 = distinct !DISubprogram(name: "fmt<i32>", linkageName: "_ZN48_$LT$$u5b$T$u5d$$u20$as$u20$core..fmt..Debug$GT$3fmt17he4633d3260b4ae45E", scope: !287, file: !218, line: 2495, type: !288, scopeLine: 2495, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !278, retainedNodes: !295)
!287 = !DINamespace(name: "{impl#24}", scope: !45)
!288 = !DISubroutineType(types: !289)
!289 = !{!222, !290, !240}
!290 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[i32]", file: !2, size: 128, align: 64, elements: !291, templateParams: !23, identifier: "b0e837129c70aa65f63bcb392c855c76")
!291 = !{!292, !294}
!292 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !290, file: !2, baseType: !293, size: 64, align: 64)
!293 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !33, size: 64, align: 64, dwarfAddressSpace: 0)
!294 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !290, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!295 = !{!296, !297}
!296 = !DILocalVariable(name: "self", arg: 1, scope: !286, file: !218, line: 2495, type: !290)
!297 = !DILocalVariable(name: "f", arg: 2, scope: !286, file: !218, line: 2495, type: !240)
!298 = !DILocation(line: 2495, column: 12, scope: !286)
!299 = !DILocalVariable(name: "self", arg: 1, scope: !300, file: !301, line: 1001, type: !290)
!300 = distinct !DISubprogram(name: "iter<i32>", linkageName: "_ZN4core5slice29_$LT$impl$u20$$u5b$T$u5d$$GT$4iter17h092c773983f2ab42E", scope: !302, file: !301, line: 1001, type: !304, scopeLine: 1001, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !278, retainedNodes: !321)
!301 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/slice/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "0e4d4565deba429279dd63f12c3964fc")
!302 = !DINamespace(name: "{impl#0}", scope: !303)
!303 = !DINamespace(name: "slice", scope: !46)
!304 = !DISubroutineType(types: !305)
!305 = !{!306, !290}
!306 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Iter<i32>", scope: !307, file: !2, size: 128, align: 64, elements: !308, templateParams: !278, identifier: "7823c14b396b5c3dfc05a32aad2c42ec")
!307 = !DINamespace(name: "iter", scope: !303)
!308 = !{!309, !315, !316}
!309 = !DIDerivedType(tag: DW_TAG_member, name: "ptr", scope: !306, file: !2, baseType: !310, size: 64, align: 64)
!310 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<i32>", scope: !311, file: !2, size: 64, align: 64, elements: !312, templateParams: !278, identifier: "8e222a0bc9027629c1cb3805649c2e9a")
!311 = !DINamespace(name: "non_null", scope: !55)
!312 = !{!313}
!313 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !310, file: !2, baseType: !314, size: 64, align: 64)
!314 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const i32", baseType: !33, size: 64, align: 64, dwarfAddressSpace: 0)
!315 = !DIDerivedType(tag: DW_TAG_member, name: "end_or_len", scope: !306, file: !2, baseType: !314, size: 64, align: 64, offset: 64)
!316 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !306, file: !2, baseType: !317, align: 8)
!317 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<&i32>", scope: !318, file: !2, align: 8, elements: !23, templateParams: !319, identifier: "6c6ead0c55e9c48a2fabd3e5bcc8f021")
!318 = !DINamespace(name: "marker", scope: !46)
!319 = !{!320}
!320 = !DITemplateTypeParameter(name: "T", type: !32)
!321 = !{!299}
!322 = !DILocation(line: 1001, column: 17, scope: !300, inlinedAt: !323)
!323 = !DILocation(line: 2496, column: 37, scope: !286)
!324 = !DILocalVariable(name: "slice", arg: 1, scope: !325, file: !326, line: 89, type: !290)
!325 = distinct !DISubprogram(name: "new<i32>", linkageName: "_ZN4core5slice4iter13Iter$LT$T$GT$3new17hb3def0b4ec961f83E", scope: !306, file: !326, line: 89, type: !304, scopeLine: 89, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !278, declaration: !327, retainedNodes: !328)
!326 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/slice/iter.rs", directory: "", checksumkind: CSK_MD5, checksum: "3eff185949d962950e3e4af351aeac03")
!327 = !DISubprogram(name: "new<i32>", linkageName: "_ZN4core5slice4iter13Iter$LT$T$GT$3new17hb3def0b4ec961f83E", scope: !306, file: !326, line: 89, type: !304, scopeLine: 89, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !278)
!328 = !{!324, !329, !331}
!329 = !DILocalVariable(name: "ptr", scope: !330, file: !326, line: 90, type: !314, align: 8)
!330 = distinct !DILexicalBlock(scope: !325, file: !326, line: 90, column: 9)
!331 = !DILocalVariable(name: "end_or_len", scope: !332, file: !326, line: 93, type: !314, align: 8)
!332 = distinct !DILexicalBlock(scope: !330, file: !326, line: 93, column: 13)
!333 = !DILocation(line: 89, column: 23, scope: !325, inlinedAt: !334)
!334 = !DILocation(line: 1002, column: 9, scope: !300, inlinedAt: !323)
!335 = !DILocalVariable(name: "self", arg: 1, scope: !336, file: !301, line: 735, type: !290)
!336 = distinct !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core5slice29_$LT$impl$u20$$u5b$T$u5d$$GT$6as_ptr17h407f4c309f124335E", scope: !302, file: !301, line: 735, type: !337, scopeLine: 735, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !278, retainedNodes: !339)
!337 = !DISubroutineType(types: !338)
!338 = !{!314, !290}
!339 = !{!335}
!340 = !DILocation(line: 735, column: 25, scope: !336, inlinedAt: !341)
!341 = !DILocation(line: 90, column: 25, scope: !325, inlinedAt: !334)
!342 = !DILocation(line: 2495, column: 19, scope: !286)
!343 = !DILocation(line: 93, column: 17, scope: !332, inlinedAt: !334)
!344 = !DILocation(line: 2496, column: 9, scope: !286)
!345 = !DILocation(line: 736, column: 9, scope: !336, inlinedAt: !341)
!346 = !DILocation(line: 90, column: 13, scope: !330, inlinedAt: !334)
!347 = !DILocalVariable(name: "self", arg: 1, scope: !348, file: !349, line: 917, type: !314)
!348 = distinct !DISubprogram(name: "add<i32>", linkageName: "_ZN4core3ptr9const_ptr33_$LT$impl$u20$$BP$const$u20$T$GT$3add17hc9009e4cb0e4cbfeE", scope: !350, file: !349, line: 917, type: !352, scopeLine: 917, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !278, retainedNodes: !354)
!349 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/const_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "e1bff70015183f22ab04002807588cb8")
!350 = !DINamespace(name: "{impl#0}", scope: !351)
!351 = !DINamespace(name: "const_ptr", scope: !55)
!352 = !DISubroutineType(types: !353)
!353 = !{!314, !314, !9}
!354 = !{!347, !355}
!355 = !DILocalVariable(name: "count", arg: 2, scope: !348, file: !349, line: 917, type: !9)
!356 = !DILocation(line: 917, column: 29, scope: !348, inlinedAt: !357)
!357 = !DILocation(line: 93, column: 79, scope: !330, inlinedAt: !334)
!358 = !DILocation(line: 93, column: 33, scope: !330, inlinedAt: !334)
!359 = !DILocation(line: 93, column: 83, scope: !330, inlinedAt: !334)
!360 = !DILocation(line: 917, column: 35, scope: !348, inlinedAt: !357)
!361 = !DILocation(line: 922, column: 18, scope: !348, inlinedAt: !357)
!362 = !DILocation(line: 93, column: 30, scope: !330, inlinedAt: !334)
!363 = !DILocation(line: 93, column: 53, scope: !330, inlinedAt: !334)
!364 = !DILocalVariable(name: "addr", arg: 1, scope: !365, file: !366, line: 569, type: !9)
!365 = distinct !DISubprogram(name: "invalid<i32>", linkageName: "_ZN4core3ptr7invalid17h81c48a403fcd4dcaE", scope: !55, file: !366, line: 569, type: !367, scopeLine: 569, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !278, retainedNodes: !369)
!366 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "dfdd5a2e45dc68ca91fd8b633881a6d6")
!367 = !DISubroutineType(types: !368)
!368 = !{!314, !9}
!369 = !{!364}
!370 = !DILocation(line: 569, column: 25, scope: !365, inlinedAt: !371)
!371 = !DILocation(line: 93, column: 45, scope: !330, inlinedAt: !334)
!372 = !DILocation(line: 575, column: 14, scope: !365, inlinedAt: !371)
!373 = !DILocation(line: 95, column: 48, scope: !332, inlinedAt: !334)
!374 = !DILocalVariable(name: "ptr", arg: 1, scope: !375, file: !376, line: 197, type: !379)
!375 = distinct !DISubprogram(name: "new_unchecked<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hb7b7334af7c527b2E", scope: !310, file: !376, line: 197, type: !377, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !278, declaration: !380, retainedNodes: !381)
!376 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/non_null.rs", directory: "", checksumkind: CSK_MD5, checksum: "40b742b4ed978e8adca19e7a6eff23dc")
!377 = !DISubroutineType(types: !378)
!378 = !{!310, !379}
!379 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut i32", baseType: !33, size: 64, align: 64, dwarfAddressSpace: 0)
!380 = !DISubprogram(name: "new_unchecked<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hb7b7334af7c527b2E", scope: !310, file: !376, line: 197, type: !377, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !278)
!381 = !{!374}
!382 = !DILocation(line: 197, column: 39, scope: !375, inlinedAt: !383)
!383 = !DILocation(line: 95, column: 25, scope: !332, inlinedAt: !334)
!384 = !DILocalVariable(name: "ptr", arg: 1, scope: !385, file: !376, line: 200, type: !379)
!385 = !DILexicalBlockFile(scope: !386, file: !376, discriminator: 0)
!386 = distinct !DISubprogram(name: "runtime<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h80fe4463f063fc9dE", scope: !388, file: !387, line: 2507, type: !390, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !278, retainedNodes: !392)
!387 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/intrinsics.rs", directory: "", checksumkind: CSK_MD5, checksum: "7539ce1ad5cc4da50c7ebea7f944cff0")
!388 = !DINamespace(name: "new_unchecked", scope: !389)
!389 = !DINamespace(name: "{impl#3}", scope: !311)
!390 = !DISubroutineType(types: !391)
!391 = !{null, !379}
!392 = !{!384}
!393 = !DILocation(line: 200, column: 13, scope: !385, inlinedAt: !394)
!394 = !DILocation(line: 2519, column: 13, scope: !395, inlinedAt: !383)
!395 = !DILexicalBlockFile(scope: !375, file: !387, discriminator: 0)
!396 = !DILocalVariable(name: "self", arg: 1, scope: !397, file: !398, line: 34, type: !379)
!397 = distinct !DISubprogram(name: "is_null<i32>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h20e51ee65feb3282E", scope: !399, file: !398, line: 34, type: !401, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !278, retainedNodes: !404)
!398 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mut_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "eda7c59918c57fd8d0dc6c8dafe7fdbe")
!399 = !DINamespace(name: "{impl#0}", scope: !400)
!400 = !DINamespace(name: "mut_ptr", scope: !55)
!401 = !DISubroutineType(types: !402)
!402 = !{!403, !379}
!403 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!404 = !{!396}
!405 = !DILocation(line: 34, column: 26, scope: !397, inlinedAt: !406)
!406 = !DILocation(line: 200, column: 138, scope: !385, inlinedAt: !394)
!407 = !DILocation(line: 201, column: 13, scope: !375, inlinedAt: !383)
!408 = !DILocation(line: 95, column: 64, scope: !332, inlinedAt: !334)
!409 = !DILocation(line: 95, column: 13, scope: !332, inlinedAt: !334)
!410 = !DILocation(line: 2497, column: 6, scope: !286)
!411 = distinct !DISubprogram(name: "fmt", linkageName: "_ZN4core3fmt3num50_$LT$impl$u20$core..fmt..Debug$u20$for$u20$i32$GT$3fmt17hecc948ec90392a0dE", scope: !413, file: !412, line: 189, type: !415, scopeLine: 189, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !23, retainedNodes: !417)
!412 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/fmt/num.rs", directory: "", checksumkind: CSK_MD5, checksum: "3143de71d5ad70ee2e53269932cc8053")
!413 = !DINamespace(name: "{impl#80}", scope: !414)
!414 = !DINamespace(name: "num", scope: !45)
!415 = !DISubroutineType(types: !416)
!416 = !{!222, !32, !240}
!417 = !{!418, !419}
!418 = !DILocalVariable(name: "self", arg: 1, scope: !411, file: !412, line: 189, type: !32)
!419 = !DILocalVariable(name: "f", arg: 2, scope: !411, file: !412, line: 189, type: !240)
!420 = !DILocation(line: 189, column: 20, scope: !411)
!421 = !DILocation(line: 189, column: 27, scope: !411)
!422 = !DILocation(line: 190, column: 20, scope: !411)
!423 = !DILocation(line: 192, column: 27, scope: !411)
!424 = !DILocation(line: 191, column: 21, scope: !411)
!425 = !DILocation(line: 195, column: 21, scope: !411)
!426 = !DILocation(line: 193, column: 21, scope: !411)
!427 = !DILocation(line: 190, column: 17, scope: !411)
!428 = !DILocation(line: 197, column: 14, scope: !411)
!429 = !{i8 0, i8 2}
!430 = distinct !DISubprogram(name: "entries<&i32, core::slice::iter::Iter<i32>>", linkageName: "_ZN4core3fmt8builders9DebugList7entries17h8e63f52b6d088e2aE", scope: !432, file: !431, line: 627, type: !441, scopeLine: 627, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !445, declaration: !444, retainedNodes: !448)
!431 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/fmt/builders.rs", directory: "", checksumkind: CSK_MD5, checksum: "01cd6fe38fc23dc71fabb47473394cb8")
!432 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "DebugList", scope: !433, file: !2, size: 128, align: 64, elements: !434, templateParams: !23, identifier: "521ad7a2c2ba6c602de00a6790079f7f")
!433 = !DINamespace(name: "builders", scope: !45)
!434 = !{!435}
!435 = !DIDerivedType(tag: DW_TAG_member, name: "inner", scope: !432, file: !2, baseType: !436, size: 128, align: 64)
!436 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "DebugInner", scope: !433, file: !2, size: 128, align: 64, elements: !437, templateParams: !23, identifier: "5bc82134b3b91d7b244cd17e6e126057")
!437 = !{!438, !439, !440}
!438 = !DIDerivedType(tag: DW_TAG_member, name: "fmt", scope: !436, file: !2, baseType: !240, size: 64, align: 64)
!439 = !DIDerivedType(tag: DW_TAG_member, name: "result", scope: !436, file: !2, baseType: !222, size: 8, align: 8, offset: 64)
!440 = !DIDerivedType(tag: DW_TAG_member, name: "has_fields", scope: !436, file: !2, baseType: !403, size: 8, align: 8, offset: 72)
!441 = !DISubroutineType(types: !442)
!442 = !{!443, !443, !306}
!443 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut core::fmt::builders::DebugList", baseType: !432, size: 64, align: 64, dwarfAddressSpace: 0)
!444 = !DISubprogram(name: "entries<&i32, core::slice::iter::Iter<i32>>", linkageName: "_ZN4core3fmt8builders9DebugList7entries17h8e63f52b6d088e2aE", scope: !432, file: !431, line: 627, type: !441, scopeLine: 627, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !445)
!445 = !{!446, !447}
!446 = !DITemplateTypeParameter(name: "D", type: !32)
!447 = !DITemplateTypeParameter(name: "I", type: !306)
!448 = !{!449, !450, !451, !453}
!449 = !DILocalVariable(name: "self", arg: 1, scope: !430, file: !431, line: 627, type: !443)
!450 = !DILocalVariable(name: "entries", arg: 2, scope: !430, file: !431, line: 627, type: !306)
!451 = !DILocalVariable(name: "iter", scope: !452, file: !431, line: 632, type: !306, align: 8)
!452 = distinct !DILexicalBlock(scope: !430, file: !431, line: 632, column: 9)
!453 = !DILocalVariable(name: "entry", scope: !454, file: !431, line: 632, type: !32, align: 8)
!454 = distinct !DILexicalBlock(scope: !452, file: !431, line: 632, column: 30)
!455 = !DILocation(line: 627, column: 26, scope: !430)
!456 = !DILocation(line: 627, column: 37, scope: !430)
!457 = !DILocation(line: 632, column: 22, scope: !452)
!458 = !DILocation(line: 632, column: 13, scope: !454)
!459 = !DILocation(line: 632, column: 22, scope: !430)
!460 = !DILocation(line: 632, column: 9, scope: !452)
!461 = !DILocation(line: 627, column: 5, scope: !430)
!462 = !DILocation(line: 636, column: 6, scope: !430)
!463 = !DILocation(line: 632, column: 13, scope: !452)
!464 = !DILocation(line: 633, column: 13, scope: !454)
!465 = !DILocation(line: 634, column: 9, scope: !452)
!466 = distinct !DISubprogram(name: "new_v1", linkageName: "_ZN4core3fmt9Arguments6new_v117haba8379addf07b51E", scope: !467, file: !218, line: 307, type: !538, scopeLine: 307, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !23, declaration: !540, retainedNodes: !541)
!467 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Arguments", scope: !45, file: !2, size: 384, align: 64, elements: !468, templateParams: !23, identifier: "97b9a7f61519717934f2a78eac135a00")
!468 = !{!469, !480, !522}
!469 = !DIDerivedType(tag: DW_TAG_member, name: "pieces", scope: !467, file: !2, baseType: !470, size: 128, align: 64)
!470 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[&str]", file: !2, size: 128, align: 64, elements: !471, templateParams: !23, identifier: "d76b83877ddcb5cca61caf6bdca727ac")
!471 = !{!472, !479}
!472 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !470, file: !2, baseType: !473, size: 64, align: 64)
!473 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !474, size: 64, align: 64, dwarfAddressSpace: 0)
!474 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&str", file: !2, size: 128, align: 64, elements: !475, templateParams: !23, identifier: "857c99401054bcaa39f98e6e0c6d74b")
!475 = !{!476, !478}
!476 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !474, file: !2, baseType: !477, size: 64, align: 64)
!477 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !47, size: 64, align: 64, dwarfAddressSpace: 0)
!478 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !474, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!479 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !470, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!480 = !DIDerivedType(tag: DW_TAG_member, name: "fmt", scope: !467, file: !2, baseType: !481, size: 128, align: 64, offset: 256)
!481 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<&[core::fmt::rt::Placeholder]>", scope: !250, file: !2, size: 128, align: 64, elements: !482, templateParams: !23, identifier: "e8e6609f47c1871a21c322ffde95a37")
!482 = !{!483}
!483 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !481, file: !2, size: 128, align: 64, elements: !484, templateParams: !23, identifier: "37b3b7146198c84b29d3a1b4abdd20a2", discriminator: !521)
!484 = !{!485, !517}
!485 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !483, file: !2, baseType: !486, size: 128, align: 64, extraData: i128 0)
!486 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !481, file: !2, size: 128, align: 64, elements: !23, templateParams: !487, identifier: "af362d272fbf41cd531991b2065d863d")
!487 = !{!488}
!488 = !DITemplateTypeParameter(name: "T", type: !489)
!489 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[core::fmt::rt::Placeholder]", file: !2, size: 128, align: 64, elements: !490, templateParams: !23, identifier: "47fdf0c9a6c2dc8fccd0ffdf39b17f7f")
!490 = !{!491, !516}
!491 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !489, file: !2, baseType: !492, size: 64, align: 64)
!492 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !493, size: 64, align: 64, dwarfAddressSpace: 0)
!493 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Placeholder", scope: !44, file: !2, size: 448, align: 64, elements: !494, templateParams: !23, identifier: "f9e912545d29dfae6e1488e45c7f9b5f")
!494 = !{!495, !496, !497, !498, !499, !515}
!495 = !DIDerivedType(tag: DW_TAG_member, name: "position", scope: !493, file: !2, baseType: !9, size: 64, align: 64, offset: 256)
!496 = !DIDerivedType(tag: DW_TAG_member, name: "fill", scope: !493, file: !2, baseType: !246, size: 32, align: 32, offset: 320)
!497 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !493, file: !2, baseType: !43, size: 8, align: 8, offset: 384)
!498 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !493, file: !2, baseType: !244, size: 32, align: 32, offset: 352)
!499 = !DIDerivedType(tag: DW_TAG_member, name: "precision", scope: !493, file: !2, baseType: !500, size: 128, align: 64)
!500 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Count", scope: !44, file: !2, size: 128, align: 64, elements: !501, templateParams: !23, identifier: "3a9fb453b56e3f0161eaa2682fd5358")
!501 = !{!502}
!502 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !500, file: !2, size: 128, align: 64, elements: !503, templateParams: !23, identifier: "e94ed686e8e2b4d13253476cf17f01cf", discriminator: !514)
!503 = !{!504, !508, !512}
!504 = !DIDerivedType(tag: DW_TAG_member, name: "Is", scope: !502, file: !2, baseType: !505, size: 128, align: 64, extraData: i128 0)
!505 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Is", scope: !500, file: !2, size: 128, align: 64, elements: !506, templateParams: !23, identifier: "b7b8f5e9950d62d71f6841c76dc5d207")
!506 = !{!507}
!507 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !505, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!508 = !DIDerivedType(tag: DW_TAG_member, name: "Param", scope: !502, file: !2, baseType: !509, size: 128, align: 64, extraData: i128 1)
!509 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Param", scope: !500, file: !2, size: 128, align: 64, elements: !510, templateParams: !23, identifier: "72f32259ed65964d4422c58c671182e6")
!510 = !{!511}
!511 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !509, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!512 = !DIDerivedType(tag: DW_TAG_member, name: "Implied", scope: !502, file: !2, baseType: !513, size: 128, align: 64, extraData: i128 2)
!513 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Implied", scope: !500, file: !2, size: 128, align: 64, elements: !23, identifier: "9a8531e399a9185924d7ae905de3eaa5")
!514 = !DIDerivedType(tag: DW_TAG_member, scope: !500, file: !2, baseType: !56, size: 64, align: 64, flags: DIFlagArtificial)
!515 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !493, file: !2, baseType: !500, size: 128, align: 64, offset: 128)
!516 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !489, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!517 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !483, file: !2, baseType: !518, size: 128, align: 64)
!518 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !481, file: !2, size: 128, align: 64, elements: !519, templateParams: !487, identifier: "f7261d75e4e26656401509bb19c411a")
!519 = !{!520}
!520 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !518, file: !2, baseType: !489, size: 128, align: 64)
!521 = !DIDerivedType(tag: DW_TAG_member, scope: !481, file: !2, baseType: !56, size: 64, align: 64, flags: DIFlagArtificial)
!522 = !DIDerivedType(tag: DW_TAG_member, name: "args", scope: !467, file: !2, baseType: !523, size: 128, align: 64, offset: 128)
!523 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[core::fmt::rt::Argument]", file: !2, size: 128, align: 64, elements: !524, templateParams: !23, identifier: "bda6d359ceffb286718417715532258f")
!524 = !{!525, !537}
!525 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !523, file: !2, baseType: !526, size: 64, align: 64)
!526 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !527, size: 64, align: 64, dwarfAddressSpace: 0)
!527 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Argument", scope: !44, file: !2, size: 128, align: 64, elements: !528, templateParams: !23, identifier: "8d158269e4a7bd386dd968e9159c9787")
!528 = !{!529, !533}
!529 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !527, file: !2, baseType: !530, size: 64, align: 64)
!530 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::fmt::rt::{extern#0}::Opaque", baseType: !531, size: 64, align: 64, dwarfAddressSpace: 0)
!531 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Opaque", scope: !532, file: !2, align: 8, elements: !23, identifier: "8a9c2db0a12a902ebdcb0dbeb6c24f71")
!532 = !DINamespace(name: "{extern#0}", scope: !44)
!533 = !DIDerivedType(tag: DW_TAG_member, name: "formatter", scope: !527, file: !2, baseType: !534, size: 64, align: 64, offset: 64)
!534 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "fn(&core::fmt::rt::{extern#0}::Opaque, &mut core::fmt::Formatter) -> core::result::Result<(), core::fmt::Error>", baseType: !535, size: 64, align: 64, dwarfAddressSpace: 0)
!535 = !DISubroutineType(types: !536)
!536 = !{!222, !530, !240}
!537 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !523, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!538 = !DISubroutineType(types: !539)
!539 = !{!467, !470, !523}
!540 = !DISubprogram(name: "new_v1", linkageName: "_ZN4core3fmt9Arguments6new_v117haba8379addf07b51E", scope: !467, file: !218, line: 307, type: !538, scopeLine: 307, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!541 = !{!542, !543}
!542 = !DILocalVariable(name: "pieces", arg: 1, scope: !466, file: !218, line: 307, type: !470)
!543 = !DILocalVariable(name: "args", arg: 2, scope: !466, file: !218, line: 307, type: !523)
!544 = !DILocation(line: 307, column: 19, scope: !466)
!545 = !DILocation(line: 307, column: 47, scope: !466)
!546 = !DILocation(line: 308, column: 12, scope: !466)
!547 = !DILocation(line: 308, column: 56, scope: !466)
!548 = !DILocation(line: 308, column: 41, scope: !466)
!549 = !DILocation(line: 311, column: 34, scope: !466)
!550 = !DILocation(line: 311, column: 9, scope: !466)
!551 = !{i64 8}
!552 = !DILocation(line: 312, column: 6, scope: !466)
!553 = !DILocation(line: 309, column: 20, scope: !466)
!554 = !DILocalVariable(name: "pieces", arg: 1, scope: !555, file: !218, line: 297, type: !470)
!555 = distinct !DISubprogram(name: "new_const", linkageName: "_ZN4core3fmt9Arguments9new_const17ha5914e1d74d192a5E", scope: !467, file: !218, line: 297, type: !556, scopeLine: 297, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !23, declaration: !558, retainedNodes: !559)
!556 = !DISubroutineType(types: !557)
!557 = !{!467, !470}
!558 = !DISubprogram(name: "new_const", linkageName: "_ZN4core3fmt9Arguments9new_const17ha5914e1d74d192a5E", scope: !467, file: !218, line: 297, type: !556, scopeLine: 297, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!559 = !{!554}
!560 = !DILocation(line: 297, column: 28, scope: !555, inlinedAt: !561)
!561 = !DILocation(line: 61, column: 38, scope: !562)
!562 = !DILexicalBlockFile(scope: !466, file: !563, discriminator: 0)
!563 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/panic.rs", directory: "", checksumkind: CSK_MD5, checksum: "0e4b0a839cf76d301cd91e0b8d8296bd")
!564 = !DILocation(line: 301, column: 34, scope: !555, inlinedAt: !561)
!565 = !DILocation(line: 301, column: 9, scope: !555, inlinedAt: !561)
!566 = !DILocation(line: 309, column: 13, scope: !466)
!567 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17heca530c21045d596E", scope: !569, file: !568, line: 250, type: !572, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !578, retainedNodes: !575)
!568 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ops/function.rs", directory: "", checksumkind: CSK_MD5, checksum: "cfb73adf0f4bb6df3856d6eaf613e707")
!569 = !DINamespace(name: "FnOnce", scope: !570)
!570 = !DINamespace(name: "function", scope: !571)
!571 = !DINamespace(name: "ops", scope: !46)
!572 = !DISubroutineType(types: !573)
!573 = !{!33, !574}
!574 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::rt::lang_start::{closure_env#0}<()>", baseType: !14, size: 64, align: 64, dwarfAddressSpace: 0)
!575 = !{!576, !577}
!576 = !DILocalVariable(arg: 1, scope: !567, file: !568, line: 250, type: !574)
!577 = !DILocalVariable(arg: 2, scope: !567, file: !568, line: 250, type: !7)
!578 = !{!579, !580}
!579 = !DITemplateTypeParameter(name: "Self", type: !14)
!580 = !DITemplateTypeParameter(name: "Args", type: !7)
!581 = !DILocation(line: 250, column: 5, scope: !567)
!582 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17h5a66f5e03d4bd1b6E", scope: !569, file: !568, line: 250, type: !583, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !578, retainedNodes: !585)
!583 = !DISubroutineType(types: !584)
!584 = !{!33, !14}
!585 = !{!586, !587}
!586 = !DILocalVariable(arg: 1, scope: !582, file: !568, line: 250, type: !14)
!587 = !DILocalVariable(arg: 2, scope: !582, file: !568, line: 250, type: !7)
!588 = !DILocation(line: 250, column: 5, scope: !582)
!589 = distinct !DISubprogram(name: "call_once<fn(), ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17ha97014f70a8a2b7fE", scope: !569, file: !568, line: 250, type: !127, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !593, retainedNodes: !590)
!590 = !{!591, !592}
!591 = !DILocalVariable(arg: 1, scope: !589, file: !568, line: 250, type: !20)
!592 = !DILocalVariable(arg: 2, scope: !589, file: !568, line: 250, type: !7)
!593 = !{!594, !580}
!594 = !DITemplateTypeParameter(name: "Self", type: !20)
!595 = !DILocation(line: 250, column: 5, scope: !589)
!596 = distinct !DISubprogram(name: "drop_in_place<&i32>", linkageName: "_ZN4core3ptr28drop_in_place$LT$$RF$i32$GT$17h3172983f4e3f974dE", scope: !55, file: !366, line: 497, type: !597, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !319, retainedNodes: !600)
!597 = !DISubroutineType(types: !598)
!598 = !{null, !599}
!599 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut &i32", baseType: !32, size: 64, align: 64, dwarfAddressSpace: 0)
!600 = !{!601}
!601 = !DILocalVariable(arg: 1, scope: !596, file: !366, line: 497, type: !599)
!602 = !DILocation(line: 497, column: 1, scope: !596)
!603 = distinct !DISubprogram(name: "drop_in_place<alloc::vec::Vec<i32, alloc::alloc::Global>>", linkageName: "_ZN4core3ptr47drop_in_place$LT$alloc..vec..Vec$LT$i32$GT$$GT$17h62826df5e650e34fE", scope: !55, file: !366, line: 497, type: !604, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !631, retainedNodes: !629)
!604 = !DISubroutineType(types: !605)
!605 = !{null, !606}
!606 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::vec::Vec<i32, alloc::alloc::Global>", baseType: !607, size: 64, align: 64, dwarfAddressSpace: 0)
!607 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec<i32, alloc::alloc::Global>", scope: !608, file: !2, size: 192, align: 64, elements: !610, templateParams: !626, identifier: "3c87da381a0bad4e73f07bff5fc55123")
!608 = !DINamespace(name: "vec", scope: !609)
!609 = !DINamespace(name: "alloc", scope: null)
!610 = !{!611, !628}
!611 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !607, file: !2, baseType: !612, size: 128, align: 64)
!612 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "RawVec<i32, alloc::alloc::Global>", scope: !613, file: !2, size: 128, align: 64, elements: !614, templateParams: !626, identifier: "36e35fe2afda1e46e770d6f67095e215")
!613 = !DINamespace(name: "raw_vec", scope: !609)
!614 = !{!615, !622, !623}
!615 = !DIDerivedType(tag: DW_TAG_member, name: "ptr", scope: !612, file: !2, baseType: !616, size: 64, align: 64)
!616 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<i32>", scope: !617, file: !2, size: 64, align: 64, elements: !618, templateParams: !278, identifier: "c222263e22048a972f7c18ab2c1d10f2")
!617 = !DINamespace(name: "unique", scope: !55)
!618 = !{!619, !620}
!619 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !616, file: !2, baseType: !310, size: 64, align: 64)
!620 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !616, file: !2, baseType: !621, align: 8)
!621 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<i32>", scope: !318, file: !2, align: 8, elements: !23, templateParams: !278, identifier: "90d0a5a9d0f1bceed755af52530aff68")
!622 = !DIDerivedType(tag: DW_TAG_member, name: "cap", scope: !612, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!623 = !DIDerivedType(tag: DW_TAG_member, name: "alloc", scope: !612, file: !2, baseType: !624, align: 8)
!624 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Global", scope: !625, file: !2, align: 8, elements: !23, identifier: "88df75db01bbb9c13c65e01a4721ecc")
!625 = !DINamespace(name: "alloc", scope: !609)
!626 = !{!279, !627}
!627 = !DITemplateTypeParameter(name: "A", type: !624)
!628 = !DIDerivedType(tag: DW_TAG_member, name: "len", scope: !607, file: !2, baseType: !9, size: 64, align: 64, offset: 128)
!629 = !{!630}
!630 = !DILocalVariable(arg: 1, scope: !603, file: !366, line: 497, type: !606)
!631 = !{!632}
!632 = !DITemplateTypeParameter(name: "T", type: !607)
!633 = !DILocation(line: 497, column: 1, scope: !603)
!634 = distinct !DISubprogram(name: "drop_in_place<alloc::raw_vec::RawVec<i32, alloc::alloc::Global>>", linkageName: "_ZN4core3ptr54drop_in_place$LT$alloc..raw_vec..RawVec$LT$i32$GT$$GT$17h56a085711fb3952eE", scope: !55, file: !366, line: 497, type: !635, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !640, retainedNodes: !638)
!635 = !DISubroutineType(types: !636)
!636 = !{null, !637}
!637 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::raw_vec::RawVec<i32, alloc::alloc::Global>", baseType: !612, size: 64, align: 64, dwarfAddressSpace: 0)
!638 = !{!639}
!639 = !DILocalVariable(arg: 1, scope: !634, file: !366, line: 497, type: !637)
!640 = !{!641}
!641 = !DITemplateTypeParameter(name: "T", type: !612)
!642 = !DILocation(line: 497, column: 1, scope: !634)
!643 = distinct !DISubprogram(name: "is_null<i32>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h20e51ee65feb3282E", scope: !399, file: !398, line: 34, type: !401, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !278, retainedNodes: !644)
!644 = !{!645}
!645 = !DILocalVariable(name: "self", arg: 1, scope: !643, file: !398, line: 34, type: !379)
!646 = !DILocation(line: 34, column: 26, scope: !643)
!647 = !DILocation(line: 51, column: 37, scope: !643)
!648 = !DILocalVariable(name: "ptr", arg: 1, scope: !649, file: !398, line: 36, type: !653)
!649 = distinct !DISubprogram(name: "runtime_impl", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null12runtime_impl17haac9d0a2f6ae84e9E", scope: !650, file: !398, line: 36, type: !651, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !23, retainedNodes: !654)
!650 = !DINamespace(name: "is_null", scope: !399)
!651 = !DISubroutineType(types: !652)
!652 = !{!403, !653}
!653 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut u8", baseType: !47, size: 64, align: 64, dwarfAddressSpace: 0)
!654 = !{!648}
!655 = !DILocation(line: 36, column: 25, scope: !649, inlinedAt: !656)
!656 = !DILocation(line: 51, column: 18, scope: !643)
!657 = !DILocalVariable(name: "self", arg: 1, scope: !658, file: !398, line: 210, type: !653)
!658 = distinct !DISubprogram(name: "addr<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4addr17hf3f4e2d1d703436eE", scope: !399, file: !398, line: 210, type: !659, scopeLine: 210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !662, retainedNodes: !661)
!659 = !DISubroutineType(types: !660)
!660 = !{!9, !653}
!661 = !{!657}
!662 = !{!663}
!663 = !DITemplateTypeParameter(name: "T", type: !47)
!664 = !DILocation(line: 210, column: 17, scope: !658, inlinedAt: !665)
!665 = !DILocation(line: 37, column: 17, scope: !649, inlinedAt: !656)
!666 = !DILocalVariable(name: "self", arg: 1, scope: !667, file: !398, line: 58, type: !653)
!667 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h9e0eab31f32d6fedE", scope: !399, file: !398, line: 58, type: !668, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !672, retainedNodes: !671)
!668 = !DISubroutineType(types: !669)
!669 = !{!670, !653}
!670 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut ()", baseType: !7, size: 64, align: 64, dwarfAddressSpace: 0)
!671 = !{!666}
!672 = !{!663, !673}
!673 = !DITemplateTypeParameter(name: "U", type: !7)
!674 = !DILocation(line: 58, column: 26, scope: !667, inlinedAt: !675)
!675 = !DILocation(line: 214, column: 38, scope: !658, inlinedAt: !665)
!676 = !DILocation(line: 214, column: 18, scope: !658, inlinedAt: !665)
!677 = !DILocation(line: 37, column: 13, scope: !649, inlinedAt: !656)
!678 = !DILocation(line: 52, column: 6, scope: !643)
!679 = distinct !DISubprogram(name: "drop_in_place<std::rt::lang_start::{closure_env#0}<()>>", linkageName: "_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hd9322f8964fe4f0aE", scope: !55, file: !366, line: 497, type: !680, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !684, retainedNodes: !682)
!680 = !DISubroutineType(types: !681)
!681 = !{null, !574}
!682 = !{!683}
!683 = !DILocalVariable(arg: 1, scope: !679, file: !366, line: 497, type: !574)
!684 = !{!685}
!685 = !DITemplateTypeParameter(name: "T", type: !14)
!686 = !DILocation(line: 497, column: 1, scope: !679)
!687 = distinct !DISubprogram(name: "report", linkageName: "_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17hf130b44b85a59d50E", scope: !688, file: !186, line: 2252, type: !689, scopeLine: 2252, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !23, retainedNodes: !691)
!688 = !DINamespace(name: "{impl#53}", scope: !188)
!689 = !DISubroutineType(types: !690)
!690 = !{!187, !7}
!691 = !{!692, !693}
!692 = !DILocalVariable(name: "self", scope: !687, file: !186, line: 2252, type: !7, align: 1)
!693 = !DILocalVariable(arg: 1, scope: !687, file: !186, line: 2252, type: !7)
!694 = !DILocation(line: 2252, column: 15, scope: !687)
!695 = !DILocation(line: 2254, column: 6, scope: !687)
!696 = distinct !DISubprogram(name: "from_raw_parts<i32>", linkageName: "_ZN5alloc3vec12Vec$LT$T$GT$14from_raw_parts17ha7ad16d55daf198aE", scope: !607, file: !697, line: 585, type: !698, scopeLine: 585, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !278, declaration: !700, retainedNodes: !701)
!697 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/vec/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "a88074f743962c5fca8d265b1ebd71bf")
!698 = !DISubroutineType(types: !699)
!699 = !{!607, !379, !9, !9}
!700 = !DISubprogram(name: "from_raw_parts<i32>", linkageName: "_ZN5alloc3vec12Vec$LT$T$GT$14from_raw_parts17ha7ad16d55daf198aE", scope: !607, file: !697, line: 585, type: !698, scopeLine: 585, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !278)
!701 = !{!702, !703, !704}
!702 = !DILocalVariable(name: "ptr", arg: 1, scope: !696, file: !697, line: 585, type: !379)
!703 = !DILocalVariable(name: "length", arg: 2, scope: !696, file: !697, line: 585, type: !9)
!704 = !DILocalVariable(name: "capacity", arg: 3, scope: !696, file: !697, line: 585, type: !9)
!705 = !DILocalVariable(name: "alloc", scope: !706, file: !697, line: 783, type: !624, align: 1)
!706 = distinct !DISubprogram(name: "from_raw_parts_in<i32, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$17from_raw_parts_in17hf39bdb0b7a829d0dE", scope: !607, file: !697, line: 783, type: !707, scopeLine: 783, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !626, declaration: !709, retainedNodes: !710)
!707 = !DISubroutineType(types: !708)
!708 = !{!607, !379, !9, !9, !624}
!709 = !DISubprogram(name: "from_raw_parts_in<i32, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$17from_raw_parts_in17hf39bdb0b7a829d0dE", scope: !607, file: !697, line: 783, type: !707, scopeLine: 783, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !626)
!710 = !{!711, !712, !713, !705}
!711 = !DILocalVariable(name: "ptr", arg: 1, scope: !706, file: !697, line: 783, type: !379)
!712 = !DILocalVariable(name: "length", arg: 2, scope: !706, file: !697, line: 783, type: !9)
!713 = !DILocalVariable(name: "capacity", arg: 3, scope: !706, file: !697, line: 783, type: !9)
!714 = !DILocation(line: 783, column: 82, scope: !706, inlinedAt: !715)
!715 = !DILocation(line: 586, column: 18, scope: !696)
!716 = !DILocalVariable(name: "alloc", scope: !717, file: !718, line: 214, type: !624, align: 1)
!717 = distinct !DISubprogram(name: "from_raw_parts_in<i32, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$17from_raw_parts_in17h75f8306c22ef906dE", scope: !612, file: !718, line: 214, type: !719, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !626, declaration: !721, retainedNodes: !722)
!718 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/raw_vec.rs", directory: "", checksumkind: CSK_MD5, checksum: "dce40d2691c2431814283227df63f19c")
!719 = !DISubroutineType(types: !720)
!720 = !{!612, !379, !9, !624}
!721 = !DISubprogram(name: "from_raw_parts_in<i32, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$17from_raw_parts_in17h75f8306c22ef906dE", scope: !612, file: !718, line: 214, type: !719, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !626)
!722 = !{!723, !724, !716}
!723 = !DILocalVariable(name: "ptr", arg: 1, scope: !717, file: !718, line: 214, type: !379)
!724 = !DILocalVariable(name: "capacity", arg: 2, scope: !717, file: !718, line: 214, type: !9)
!725 = !DILocation(line: 214, column: 67, scope: !717, inlinedAt: !726)
!726 = !DILocation(line: 784, column: 29, scope: !706, inlinedAt: !715)
!727 = !DILocation(line: 585, column: 34, scope: !696)
!728 = !DILocation(line: 783, column: 37, scope: !706, inlinedAt: !715)
!729 = !DILocation(line: 214, column: 37, scope: !717, inlinedAt: !726)
!730 = !DILocalVariable(name: "ptr", arg: 1, scope: !731, file: !732, line: 88, type: !379)
!731 = distinct !DISubprogram(name: "new_unchecked<i32>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17hc7f39688dec6e124E", scope: !616, file: !732, line: 88, type: !733, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !278, declaration: !735, retainedNodes: !736)
!732 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/unique.rs", directory: "", checksumkind: CSK_MD5, checksum: "b03d94b280bcfecff8d78a47d618956e")
!733 = !DISubroutineType(types: !734)
!734 = !{!616, !379}
!735 = !DISubprogram(name: "new_unchecked<i32>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17hc7f39688dec6e124E", scope: !616, file: !732, line: 88, type: !733, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !278)
!736 = !{!730}
!737 = !DILocation(line: 88, column: 39, scope: !731, inlinedAt: !738)
!738 = !DILocation(line: 215, column: 30, scope: !717, inlinedAt: !726)
!739 = !DILocalVariable(name: "ptr", arg: 1, scope: !740, file: !376, line: 197, type: !379)
!740 = distinct !DISubprogram(name: "new_unchecked<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hb7b7334af7c527b2E", scope: !310, file: !376, line: 197, type: !377, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !278, declaration: !380, retainedNodes: !741)
!741 = !{!739}
!742 = !DILocation(line: 197, column: 39, scope: !740, inlinedAt: !743)
!743 = !DILocation(line: 90, column: 36, scope: !731, inlinedAt: !738)
!744 = !DILocalVariable(name: "ptr", arg: 1, scope: !745, file: !376, line: 200, type: !379)
!745 = !DILexicalBlockFile(scope: !746, file: !376, discriminator: 0)
!746 = distinct !DISubprogram(name: "runtime<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h80fe4463f063fc9dE", scope: !388, file: !387, line: 2507, type: !390, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !278, retainedNodes: !747)
!747 = !{!744}
!748 = !DILocation(line: 200, column: 13, scope: !745, inlinedAt: !749)
!749 = !DILocation(line: 2519, column: 13, scope: !750, inlinedAt: !743)
!750 = !DILexicalBlockFile(scope: !740, file: !387, discriminator: 0)
!751 = !DILocalVariable(name: "self", arg: 1, scope: !752, file: !398, line: 34, type: !379)
!752 = distinct !DISubprogram(name: "is_null<i32>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h20e51ee65feb3282E", scope: !399, file: !398, line: 34, type: !401, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !278, retainedNodes: !753)
!753 = !{!751}
!754 = !DILocation(line: 34, column: 26, scope: !752, inlinedAt: !755)
!755 = !DILocation(line: 200, column: 138, scope: !745, inlinedAt: !749)
!756 = !DILocation(line: 585, column: 47, scope: !696)
!757 = !DILocation(line: 783, column: 50, scope: !706, inlinedAt: !715)
!758 = !DILocation(line: 585, column: 62, scope: !696)
!759 = !DILocation(line: 783, column: 65, scope: !706, inlinedAt: !715)
!760 = !DILocation(line: 214, column: 50, scope: !717, inlinedAt: !726)
!761 = !DILocation(line: 201, column: 13, scope: !740, inlinedAt: !743)
!762 = !DILocation(line: 90, column: 18, scope: !731, inlinedAt: !738)
!763 = !DILocation(line: 215, column: 9, scope: !717, inlinedAt: !726)
!764 = !DILocation(line: 784, column: 18, scope: !706, inlinedAt: !715)
!765 = !DILocation(line: 587, column: 6, scope: !696)
!766 = distinct !DISubprogram(name: "current_memory<i32, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17hd99dce8d4917dd11E", scope: !612, file: !718, line: 239, type: !767, scopeLine: 239, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !626, declaration: !799, retainedNodes: !800)
!767 = !DISubroutineType(types: !768)
!768 = !{!769, !798}
!769 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", scope: !250, file: !2, size: 192, align: 64, elements: !770, templateParams: !23, identifier: "bf4a5aa4536ac0a161271718af690679")
!770 = !{!771}
!771 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !769, file: !2, size: 192, align: 64, elements: !772, templateParams: !23, identifier: "dbdf213819c4f5819a52e25bf2e09802", discriminator: !797)
!772 = !{!773, !793}
!773 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !771, file: !2, baseType: !774, size: 192, align: 64, extraData: i128 0)
!774 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !769, file: !2, size: 192, align: 64, elements: !23, templateParams: !775, identifier: "76aff1edd37a2e7399295db92cd86fc5")
!775 = !{!776}
!776 = !DITemplateTypeParameter(name: "T", type: !777)
!777 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)", file: !2, size: 192, align: 64, elements: !778, templateParams: !23, identifier: "d2ce24c413d4a9348ee350c8b9bcb678")
!778 = !{!779, !783}
!779 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !777, file: !2, baseType: !780, size: 64, align: 64)
!780 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<u8>", scope: !311, file: !2, size: 64, align: 64, elements: !781, templateParams: !662, identifier: "90e58bc23055dca9c3925004006e86")
!781 = !{!782}
!782 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !780, file: !2, baseType: !158, size: 64, align: 64)
!783 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !777, file: !2, baseType: !784, size: 128, align: 64, offset: 64)
!784 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Layout", scope: !785, file: !2, size: 128, align: 64, elements: !787, templateParams: !23, identifier: "e572e2d8e4a66b3b4c62801a14a42022")
!785 = !DINamespace(name: "layout", scope: !786)
!786 = !DINamespace(name: "alloc", scope: !46)
!787 = !{!788, !789}
!788 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !784, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!789 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !784, file: !2, baseType: !790, size: 64, align: 64)
!790 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Alignment", scope: !54, file: !2, size: 64, align: 64, elements: !791, templateParams: !23, identifier: "53e7465057f5059f4d4815ecaef0aed4")
!791 = !{!792}
!792 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !790, file: !2, baseType: !53, size: 64, align: 64)
!793 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !771, file: !2, baseType: !794, size: 192, align: 64)
!794 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !769, file: !2, size: 192, align: 64, elements: !795, templateParams: !775, identifier: "f170977a7efbc917ea4f74f876590a03")
!795 = !{!796}
!796 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !794, file: !2, baseType: !777, size: 192, align: 64)
!797 = !DIDerivedType(tag: DW_TAG_member, scope: !769, file: !2, baseType: !56, size: 64, align: 64, offset: 64, flags: DIFlagArtificial)
!798 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::raw_vec::RawVec<i32, alloc::alloc::Global>", baseType: !612, size: 64, align: 64, dwarfAddressSpace: 0)
!799 = !DISubprogram(name: "current_memory<i32, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17hd99dce8d4917dd11E", scope: !612, file: !718, line: 239, type: !767, scopeLine: 239, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !626)
!800 = !{!801, !802, !804, !806}
!801 = !DILocalVariable(name: "self", arg: 1, scope: !766, file: !718, line: 239, type: !798)
!802 = !DILocalVariable(name: "align", scope: !803, file: !718, line: 249, type: !9, align: 8)
!803 = distinct !DILexicalBlock(scope: !766, file: !718, line: 249, column: 17)
!804 = !DILocalVariable(name: "size", scope: !805, file: !718, line: 250, type: !9, align: 8)
!805 = distinct !DILexicalBlock(scope: !803, file: !718, line: 250, column: 17)
!806 = !DILocalVariable(name: "layout", scope: !807, file: !718, line: 251, type: !784, align: 8)
!807 = distinct !DILexicalBlock(scope: !805, file: !718, line: 251, column: 17)
!808 = !DILocation(line: 239, column: 23, scope: !766)
!809 = !DILocation(line: 251, column: 21, scope: !807)
!810 = !DILocalVariable(name: "self", arg: 1, scope: !811, file: !376, line: 325, type: !780)
!811 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17he216ccbf60461797E", scope: !780, file: !376, line: 325, type: !812, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !662, declaration: !814, retainedNodes: !815)
!812 = !DISubroutineType(types: !813)
!813 = !{!653, !780}
!814 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17he216ccbf60461797E", scope: !780, file: !376, line: 325, type: !812, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !662)
!815 = !{!810}
!816 = !DILocation(line: 325, column: 25, scope: !811, inlinedAt: !817)
!817 = !DILocation(line: 142, column: 60, scope: !818, inlinedAt: !831)
!818 = distinct !DISubprogram(name: "cast<i32, u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17ha3ee602228e490c1E", scope: !616, file: !732, line: 139, type: !819, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !827, declaration: !826, retainedNodes: !829)
!819 = !DISubroutineType(types: !820)
!820 = !{!821, !616}
!821 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<u8>", scope: !617, file: !2, size: 64, align: 64, elements: !822, templateParams: !662, identifier: "9f4a21bc1f200edf4d7a824b1100c8dd")
!822 = !{!823, !824}
!823 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !821, file: !2, baseType: !780, size: 64, align: 64)
!824 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !821, file: !2, baseType: !825, align: 8)
!825 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<u8>", scope: !318, file: !2, align: 8, elements: !23, templateParams: !662, identifier: "74c925ef05305f202bb19a00dc87a715")
!826 = !DISubprogram(name: "cast<i32, u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17ha3ee602228e490c1E", scope: !616, file: !732, line: 139, type: !819, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !827)
!827 = !{!279, !828}
!828 = !DITemplateTypeParameter(name: "U", type: !47)
!829 = !{!830}
!830 = !DILocalVariable(name: "self", scope: !818, file: !732, line: 139, type: !616, align: 8)
!831 = !DILocation(line: 252, column: 32, scope: !807)
!832 = !DILocalVariable(name: "self", scope: !833, file: !834, line: 715, type: !821, align: 8)
!833 = distinct !DISubprogram(name: "into<core::ptr::unique::Unique<u8>, core::ptr::non_null::NonNull<u8>>", linkageName: "_ZN50_$LT$T$u20$as$u20$core..convert..Into$LT$U$GT$$GT$4into17h57196e6a953d415dE", scope: !835, file: !834, line: 715, type: !837, scopeLine: 715, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !840, retainedNodes: !839)
!834 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/convert/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "531608a51cd1b9b3916a83566b62987f")
!835 = !DINamespace(name: "{impl#3}", scope: !836)
!836 = !DINamespace(name: "convert", scope: !46)
!837 = !DISubroutineType(types: !838)
!838 = !{!780, !821}
!839 = !{!832}
!840 = !{!841, !842}
!841 = !DITemplateTypeParameter(name: "T", type: !821)
!842 = !DITemplateTypeParameter(name: "U", type: !780)
!843 = !DILocation(line: 715, column: 13, scope: !833, inlinedAt: !844)
!844 = !DILocation(line: 252, column: 39, scope: !807)
!845 = !DILocalVariable(name: "unique", scope: !846, file: !376, line: 796, type: !821, align: 8)
!846 = distinct !DISubprogram(name: "from<u8>", linkageName: "_ZN119_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..unique..Unique$LT$T$GT$$GT$$GT$4from17h0d3a766f91997272E", scope: !847, file: !376, line: 796, type: !837, scopeLine: 796, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !662, retainedNodes: !848)
!847 = !DINamespace(name: "{impl#16}", scope: !311)
!848 = !{!845}
!849 = !DILocation(line: 796, column: 13, scope: !846, inlinedAt: !850)
!850 = !DILocation(line: 716, column: 9, scope: !833, inlinedAt: !844)
!851 = !DILocalVariable(name: "self", scope: !852, file: !732, line: 106, type: !821, align: 8)
!852 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h499556415078e6acE", scope: !821, file: !732, line: 106, type: !853, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !662, declaration: !855, retainedNodes: !856)
!853 = !DISubroutineType(types: !854)
!854 = !{!653, !821}
!855 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h499556415078e6acE", scope: !821, file: !732, line: 106, type: !853, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !662)
!856 = !{!851}
!857 = !DILocation(line: 106, column: 25, scope: !852, inlinedAt: !858)
!858 = !DILocation(line: 799, column: 48, scope: !846, inlinedAt: !850)
!859 = !DILocalVariable(name: "self", arg: 1, scope: !860, file: !376, line: 325, type: !780)
!860 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17he216ccbf60461797E", scope: !780, file: !376, line: 325, type: !812, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !662, declaration: !814, retainedNodes: !861)
!861 = !{!859}
!862 = !DILocation(line: 325, column: 25, scope: !860, inlinedAt: !863)
!863 = !DILocation(line: 107, column: 22, scope: !852, inlinedAt: !858)
!864 = !DILocation(line: 139, column: 26, scope: !818, inlinedAt: !831)
!865 = !DILocation(line: 240, column: 12, scope: !766)
!866 = !DILocation(line: 240, column: 25, scope: !766)
!867 = !DILocation(line: 466, column: 5, scope: !868, inlinedAt: !873)
!868 = distinct !DISubprogram(name: "align_of<i32>", linkageName: "_ZN4core3mem8align_of17h8fdedf345f954bbfE", scope: !870, file: !869, line: 465, type: !871, scopeLine: 465, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !278, retainedNodes: !23)
!869 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "649b5410b75659e664abe347c740dcc3")
!870 = !DINamespace(name: "mem", scope: !46)
!871 = !DISubroutineType(types: !872)
!872 = !{!9}
!873 = !DILocation(line: 249, column: 29, scope: !766)
!874 = !DILocation(line: 249, column: 21, scope: !803)
!875 = !DILocalVariable(name: "align", arg: 2, scope: !876, file: !877, line: 118, type: !9)
!876 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h5be3d12c0aab44eeE", scope: !784, file: !877, line: 118, type: !878, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !23, declaration: !880, retainedNodes: !881)
!877 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/alloc/layout.rs", directory: "", checksumkind: CSK_MD5, checksum: "d613bdab018a93b8c272cd9c9695c075")
!878 = !DISubroutineType(types: !879)
!879 = !{!784, !9, !9}
!880 = !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h5be3d12c0aab44eeE", scope: !784, file: !877, line: 118, type: !878, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!881 = !{!882, !875}
!882 = !DILocalVariable(name: "size", arg: 1, scope: !876, file: !877, line: 118, type: !9)
!883 = !DILocation(line: 118, column: 64, scope: !876, inlinedAt: !884)
!884 = !DILocation(line: 251, column: 30, scope: !805)
!885 = !DILocalVariable(name: "align", arg: 1, scope: !886, file: !887, line: 77, type: !9)
!886 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h9374538b2d784872E", scope: !790, file: !887, line: 77, type: !888, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !23, declaration: !890, retainedNodes: !891)
!887 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/alignment.rs", directory: "", checksumkind: CSK_MD5, checksum: "09998dabf99f2d06bc79b524351f25b6")
!888 = !DISubroutineType(types: !889)
!889 = !{!790, !9}
!890 = !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h9374538b2d784872E", scope: !790, file: !887, line: 77, type: !888, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!891 = !{!885}
!892 = !DILocation(line: 77, column: 39, scope: !886, inlinedAt: !893)
!893 = !DILocation(line: 120, column: 40, scope: !876, inlinedAt: !884)
!894 = !DILocalVariable(name: "align", arg: 1, scope: !895, file: !887, line: 80, type: !9)
!895 = !DILexicalBlockFile(scope: !896, file: !887, discriminator: 0)
!896 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !897, file: !387, line: 2507, type: !899, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !23, retainedNodes: !901)
!897 = !DINamespace(name: "new_unchecked", scope: !898)
!898 = !DINamespace(name: "{impl#0}", scope: !54)
!899 = !DISubroutineType(types: !900)
!900 = !{null, !9}
!901 = !{!894}
!902 = !DILocation(line: 80, column: 13, scope: !895, inlinedAt: !903)
!903 = !DILocation(line: 2519, column: 13, scope: !904, inlinedAt: !893)
!904 = !DILexicalBlockFile(scope: !886, file: !387, discriminator: 0)
!905 = !DILocalVariable(name: "self", arg: 1, scope: !906, file: !907, line: 1267, type: !9)
!906 = !DILexicalBlockFile(scope: !908, file: !907, discriminator: 0)
!907 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "485b7f1260dde1d93a4b675baf0b06e5")
!908 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !910, file: !909, line: 2169, type: !912, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !23, retainedNodes: !914)
!909 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/uint_macros.rs", directory: "", checksumkind: CSK_MD5, checksum: "9f9a8c2611080e433b531f707b01187e")
!910 = !DINamespace(name: "{impl#11}", scope: !911)
!911 = !DINamespace(name: "num", scope: !46)
!912 = !DISubroutineType(types: !913)
!913 = !{!403, !9}
!914 = !{!905}
!915 = !DILocation(line: 1267, column: 5, scope: !906, inlinedAt: !916)
!916 = !DILocation(line: 82, column: 41, scope: !895, inlinedAt: !903)
!917 = !DILocalVariable(name: "self", arg: 1, scope: !918, file: !907, line: 1267, type: !9)
!918 = !DILexicalBlockFile(scope: !919, file: !907, discriminator: 0)
!919 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !910, file: !909, line: 106, type: !920, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !23, retainedNodes: !922)
!920 = !DISubroutineType(types: !921)
!921 = !{!244, !9}
!922 = !{!917}
!923 = !DILocation(line: 1267, column: 5, scope: !918, inlinedAt: !924)
!924 = !DILocation(line: 2170, column: 18, scope: !908, inlinedAt: !916)
!925 = !DILocation(line: 313, column: 5, scope: !926, inlinedAt: !927)
!926 = distinct !DISubprogram(name: "size_of<i32>", linkageName: "_ZN4core3mem7size_of17h4f3a1f5d3ff6da90E", scope: !870, file: !869, line: 312, type: !871, scopeLine: 312, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !278, retainedNodes: !23)
!927 = !DILocation(line: 250, column: 28, scope: !803)
!928 = !DILocalVariable(name: "self", arg: 1, scope: !929, file: !907, line: 1267, type: !9)
!929 = !DILexicalBlockFile(scope: !930, file: !907, discriminator: 0)
!930 = distinct !DISubprogram(name: "unchecked_mul", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$13unchecked_mul17haf38dc3cfb20641aE", scope: !910, file: !909, line: 601, type: !931, scopeLine: 601, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !23, retainedNodes: !933)
!931 = !DISubroutineType(types: !932)
!932 = !{!9, !9, !9}
!933 = !{!928, !934}
!934 = !DILocalVariable(name: "rhs", arg: 2, scope: !929, file: !907, line: 1267, type: !9)
!935 = !DILocation(line: 1267, column: 5, scope: !929, inlinedAt: !936)
!936 = !DILocation(line: 250, column: 48, scope: !803)
!937 = !DILocation(line: 250, column: 62, scope: !803)
!938 = !DILocation(line: 250, column: 21, scope: !805)
!939 = !DILocation(line: 118, column: 51, scope: !876, inlinedAt: !884)
!940 = !DILocation(line: 120, column: 18, scope: !876, inlinedAt: !884)
!941 = !DILocation(line: 252, column: 23, scope: !807)
!942 = !DILocalVariable(name: "self", arg: 1, scope: !943, file: !376, line: 448, type: !310)
!943 = distinct !DISubprogram(name: "cast<i32, u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17he87c8608430912deE", scope: !310, file: !376, line: 448, type: !944, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !827, declaration: !946, retainedNodes: !947)
!944 = !DISubroutineType(types: !945)
!945 = !{!780, !310}
!946 = !DISubprogram(name: "cast<i32, u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17he87c8608430912deE", scope: !310, file: !376, line: 448, type: !944, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !827)
!947 = !{!942}
!948 = !DILocation(line: 448, column: 26, scope: !943, inlinedAt: !949)
!949 = !DILocation(line: 142, column: 53, scope: !818, inlinedAt: !831)
!950 = !DILocalVariable(name: "self", arg: 1, scope: !951, file: !376, line: 325, type: !310)
!951 = distinct !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h1964906bfa2e0d99E", scope: !310, file: !376, line: 325, type: !952, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !278, declaration: !954, retainedNodes: !955)
!952 = !DISubroutineType(types: !953)
!953 = !{!379, !310}
!954 = !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h1964906bfa2e0d99E", scope: !310, file: !376, line: 325, type: !952, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !278)
!955 = !{!950}
!956 = !DILocation(line: 325, column: 25, scope: !951, inlinedAt: !957)
!957 = !DILocation(line: 450, column: 46, scope: !943, inlinedAt: !949)
!958 = !DILocation(line: 450, column: 41, scope: !943, inlinedAt: !949)
!959 = !DILocalVariable(name: "ptr", arg: 1, scope: !960, file: !376, line: 197, type: !653)
!960 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hac5f12f379acd976E", scope: !780, file: !376, line: 197, type: !961, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !662, declaration: !963, retainedNodes: !964)
!961 = !DISubroutineType(types: !962)
!962 = !{!780, !653}
!963 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hac5f12f379acd976E", scope: !780, file: !376, line: 197, type: !961, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !662)
!964 = !{!959}
!965 = !DILocation(line: 197, column: 39, scope: !960, inlinedAt: !966)
!966 = !DILocation(line: 450, column: 18, scope: !943, inlinedAt: !949)
!967 = !DILocalVariable(name: "ptr", arg: 1, scope: !968, file: !376, line: 200, type: !653)
!968 = !DILexicalBlockFile(scope: !969, file: !376, discriminator: 0)
!969 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h0d00328e32a01af1E", scope: !388, file: !387, line: 2507, type: !970, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !662, retainedNodes: !972)
!970 = !DISubroutineType(types: !971)
!971 = !{null, !653}
!972 = !{!967}
!973 = !DILocation(line: 200, column: 13, scope: !968, inlinedAt: !974)
!974 = !DILocation(line: 2519, column: 13, scope: !975, inlinedAt: !966)
!975 = !DILexicalBlockFile(scope: !960, file: !387, discriminator: 0)
!976 = !DILocalVariable(name: "self", arg: 1, scope: !977, file: !398, line: 34, type: !653)
!977 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hd3bbf726421b8f0dE", scope: !399, file: !398, line: 34, type: !651, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !662, retainedNodes: !978)
!978 = !{!976}
!979 = !DILocation(line: 34, column: 26, scope: !977, inlinedAt: !980)
!980 = !DILocation(line: 200, column: 138, scope: !968, inlinedAt: !974)
!981 = !DILocation(line: 201, column: 13, scope: !960, inlinedAt: !966)
!982 = !DILocation(line: 326, column: 9, scope: !811, inlinedAt: !817)
!983 = !DILocalVariable(name: "ptr", arg: 1, scope: !984, file: !732, line: 88, type: !653)
!984 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h6731105ee57fb0dbE", scope: !821, file: !732, line: 88, type: !985, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !662, declaration: !987, retainedNodes: !988)
!985 = !DISubroutineType(types: !986)
!986 = !{!821, !653}
!987 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h6731105ee57fb0dbE", scope: !821, file: !732, line: 88, type: !985, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !662)
!988 = !{!983}
!989 = !DILocation(line: 88, column: 39, scope: !984, inlinedAt: !990)
!990 = !DILocation(line: 142, column: 18, scope: !818, inlinedAt: !831)
!991 = !DILocalVariable(name: "ptr", arg: 1, scope: !992, file: !376, line: 197, type: !653)
!992 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hac5f12f379acd976E", scope: !780, file: !376, line: 197, type: !961, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !662, declaration: !963, retainedNodes: !993)
!993 = !{!991}
!994 = !DILocation(line: 197, column: 39, scope: !992, inlinedAt: !995)
!995 = !DILocation(line: 90, column: 36, scope: !984, inlinedAt: !990)
!996 = !DILocalVariable(name: "ptr", arg: 1, scope: !997, file: !376, line: 200, type: !653)
!997 = !DILexicalBlockFile(scope: !998, file: !376, discriminator: 0)
!998 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h0d00328e32a01af1E", scope: !388, file: !387, line: 2507, type: !970, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !662, retainedNodes: !999)
!999 = !{!996}
!1000 = !DILocation(line: 200, column: 13, scope: !997, inlinedAt: !1001)
!1001 = !DILocation(line: 2519, column: 13, scope: !1002, inlinedAt: !995)
!1002 = !DILexicalBlockFile(scope: !992, file: !387, discriminator: 0)
!1003 = !DILocalVariable(name: "self", arg: 1, scope: !1004, file: !398, line: 34, type: !653)
!1004 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hd3bbf726421b8f0dE", scope: !399, file: !398, line: 34, type: !651, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !662, retainedNodes: !1005)
!1005 = !{!1003}
!1006 = !DILocation(line: 34, column: 26, scope: !1004, inlinedAt: !1007)
!1007 = !DILocation(line: 200, column: 138, scope: !997, inlinedAt: !1001)
!1008 = !DILocation(line: 201, column: 13, scope: !992, inlinedAt: !995)
!1009 = !DILocation(line: 326, column: 9, scope: !860, inlinedAt: !863)
!1010 = !DILocalVariable(name: "ptr", arg: 1, scope: !1011, file: !376, line: 197, type: !653)
!1011 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hac5f12f379acd976E", scope: !780, file: !376, line: 197, type: !961, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !662, declaration: !963, retainedNodes: !1012)
!1012 = !{!1010}
!1013 = !DILocation(line: 197, column: 39, scope: !1011, inlinedAt: !1014)
!1014 = !DILocation(line: 799, column: 18, scope: !846, inlinedAt: !850)
!1015 = !DILocalVariable(name: "ptr", arg: 1, scope: !1016, file: !376, line: 200, type: !653)
!1016 = !DILexicalBlockFile(scope: !1017, file: !376, discriminator: 0)
!1017 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h0d00328e32a01af1E", scope: !388, file: !387, line: 2507, type: !970, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !662, retainedNodes: !1018)
!1018 = !{!1015}
!1019 = !DILocation(line: 200, column: 13, scope: !1016, inlinedAt: !1020)
!1020 = !DILocation(line: 2519, column: 13, scope: !1021, inlinedAt: !1014)
!1021 = !DILexicalBlockFile(scope: !1011, file: !387, discriminator: 0)
!1022 = !DILocalVariable(name: "self", arg: 1, scope: !1023, file: !398, line: 34, type: !653)
!1023 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hd3bbf726421b8f0dE", scope: !399, file: !398, line: 34, type: !651, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !662, retainedNodes: !1024)
!1024 = !{!1022}
!1025 = !DILocation(line: 34, column: 26, scope: !1023, inlinedAt: !1026)
!1026 = !DILocation(line: 200, column: 138, scope: !1016, inlinedAt: !1020)
!1027 = !DILocation(line: 201, column: 13, scope: !1011, inlinedAt: !1014)
!1028 = !DILocation(line: 252, column: 22, scope: !807)
!1029 = !{i64 1, i64 -9223372036854775807}
!1030 = !DILocation(line: 252, column: 17, scope: !807)
!1031 = !DILocation(line: 240, column: 9, scope: !766)
!1032 = !DILocation(line: 241, column: 13, scope: !766)
!1033 = !DILocation(line: 255, column: 6, scope: !766)
!1034 = distinct !DISubprogram(name: "into_iter<core::slice::iter::Iter<i32>>", linkageName: "_ZN63_$LT$I$u20$as$u20$core..iter..traits..collect..IntoIterator$GT$9into_iter17h58321d032ebd1d8aE", scope: !1036, file: !1035, line: 277, type: !1040, scopeLine: 277, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !1044, retainedNodes: !1042)
!1035 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/iter/traits/collect.rs", directory: "", checksumkind: CSK_MD5, checksum: "5321cc69cc12a2341ec52ada9d8b2ec7")
!1036 = !DINamespace(name: "{impl#0}", scope: !1037)
!1037 = !DINamespace(name: "collect", scope: !1038)
!1038 = !DINamespace(name: "traits", scope: !1039)
!1039 = !DINamespace(name: "iter", scope: !46)
!1040 = !DISubroutineType(types: !1041)
!1041 = !{!306, !306}
!1042 = !{!1043}
!1043 = !DILocalVariable(name: "self", arg: 1, scope: !1034, file: !1035, line: 277, type: !306)
!1044 = !{!447}
!1045 = !DILocation(line: 277, column: 18, scope: !1034)
!1046 = !DILocation(line: 279, column: 6, scope: !1034)
!1047 = distinct !DISubprogram(name: "deallocate", linkageName: "_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h9ff7dac9e19880c7E", scope: !1049, file: !1048, line: 250, type: !1050, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !23, retainedNodes: !1053)
!1048 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/alloc.rs", directory: "", checksumkind: CSK_MD5, checksum: "32e6a138584dd961a3642ece9b031484")
!1049 = !DINamespace(name: "{impl#1}", scope: !625)
!1050 = !DISubroutineType(types: !1051)
!1051 = !{null, !1052, !780, !784}
!1052 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::alloc::Global", baseType: !624, size: 64, align: 64, dwarfAddressSpace: 0)
!1053 = !{!1054, !1055, !1056}
!1054 = !DILocalVariable(name: "self", arg: 1, scope: !1047, file: !1048, line: 250, type: !1052)
!1055 = !DILocalVariable(name: "ptr", arg: 2, scope: !1047, file: !1048, line: 250, type: !780)
!1056 = !DILocalVariable(name: "layout", arg: 3, scope: !1047, file: !1048, line: 250, type: !784)
!1057 = !DILocation(line: 250, column: 26, scope: !1047)
!1058 = !DILocation(line: 250, column: 33, scope: !1047)
!1059 = !DILocalVariable(name: "self", arg: 1, scope: !1060, file: !376, line: 325, type: !780)
!1060 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17he216ccbf60461797E", scope: !780, file: !376, line: 325, type: !812, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !662, declaration: !814, retainedNodes: !1061)
!1061 = !{!1059}
!1062 = !DILocation(line: 325, column: 25, scope: !1060, inlinedAt: !1063)
!1063 = !DILocation(line: 254, column: 34, scope: !1047)
!1064 = !DILocation(line: 250, column: 51, scope: !1047)
!1065 = !DILocalVariable(name: "self", arg: 1, scope: !1066, file: !877, line: 128, type: !1072)
!1066 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h8e40fbbd2e1534c9E", scope: !784, file: !877, line: 128, type: !1067, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !23, declaration: !1070, retainedNodes: !1071)
!1067 = !DISubroutineType(types: !1068)
!1068 = !{!9, !1069}
!1069 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::alloc::layout::Layout", baseType: !784, size: 64, align: 64, dwarfAddressSpace: 0)
!1070 = !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h8e40fbbd2e1534c9E", scope: !784, file: !877, line: 128, type: !1067, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!1071 = !{!1065}
!1072 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::alloc::layout::Layout", baseType: !784, size: 64, align: 64, dwarfAddressSpace: 0)
!1073 = !DILocation(line: 128, column: 23, scope: !1066, inlinedAt: !1074)
!1074 = !DILocation(line: 251, column: 19, scope: !1047)
!1075 = !DILocation(line: 251, column: 12, scope: !1047)
!1076 = !DILocation(line: 251, column: 9, scope: !1047)
!1077 = !DILocation(line: 326, column: 9, scope: !1060, inlinedAt: !1063)
!1078 = !DILocalVariable(name: "ptr", arg: 1, scope: !1079, file: !1048, line: 116, type: !653)
!1079 = distinct !DISubprogram(name: "dealloc", linkageName: "_ZN5alloc5alloc7dealloc17h4ab5a74643e8df3eE", scope: !625, file: !1048, line: 116, type: !1080, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !23, retainedNodes: !1082)
!1080 = !DISubroutineType(types: !1081)
!1081 = !{null, !653, !784}
!1082 = !{!1078, !1083}
!1083 = !DILocalVariable(name: "layout", scope: !1079, file: !1048, line: 116, type: !784, align: 8)
!1084 = !DILocation(line: 116, column: 23, scope: !1079, inlinedAt: !1085)
!1085 = !DILocation(line: 254, column: 22, scope: !1047)
!1086 = !DILocation(line: 254, column: 44, scope: !1047)
!1087 = !DILocation(line: 116, column: 37, scope: !1079, inlinedAt: !1085)
!1088 = !DILocalVariable(name: "self", scope: !1089, file: !877, line: 128, type: !1072, align: 8)
!1089 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h8e40fbbd2e1534c9E", scope: !784, file: !877, line: 128, type: !1067, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !23, declaration: !1070, retainedNodes: !1090)
!1090 = !{!1088}
!1091 = !DILocation(line: 128, column: 23, scope: !1089, inlinedAt: !1092)
!1092 = !DILocation(line: 117, column: 41, scope: !1079, inlinedAt: !1085)
!1093 = !DILocalVariable(name: "self", scope: !1094, file: !877, line: 139, type: !1072, align: 8)
!1094 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17he5b1a5e643940f3fE", scope: !784, file: !877, line: 139, type: !1067, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !23, declaration: !1095, retainedNodes: !1096)
!1095 = !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17he5b1a5e643940f3fE", scope: !784, file: !877, line: 139, type: !1067, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!1096 = !{!1093}
!1097 = !DILocation(line: 139, column: 24, scope: !1094, inlinedAt: !1098)
!1098 = !DILocation(line: 117, column: 56, scope: !1079, inlinedAt: !1085)
!1099 = !DILocalVariable(name: "self", arg: 1, scope: !1100, file: !887, line: 95, type: !790)
!1100 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h84e69cd633e6efc5E", scope: !790, file: !887, line: 95, type: !1101, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !23, declaration: !1103, retainedNodes: !1104)
!1101 = !DISubroutineType(types: !1102)
!1102 = !{!9, !790}
!1103 = !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h84e69cd633e6efc5E", scope: !790, file: !887, line: 95, type: !1101, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!1104 = !{!1099}
!1105 = !DILocation(line: 95, column: 27, scope: !1100, inlinedAt: !1106)
!1106 = !DILocation(line: 140, column: 20, scope: !1094, inlinedAt: !1098)
!1107 = !DILocation(line: 96, column: 9, scope: !1100, inlinedAt: !1106)
!1108 = !DILocation(line: 117, column: 14, scope: !1079, inlinedAt: !1085)
!1109 = !DILocation(line: 256, column: 6, scope: !1047)
!1110 = distinct !DISubprogram(name: "fmt<i32, alloc::alloc::Global>", linkageName: "_ZN65_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17h92832e18201ba0d4E", scope: !1111, file: !697, line: 3031, type: !1112, scopeLine: 3031, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !626, retainedNodes: !1115)
!1111 = !DINamespace(name: "{impl#26}", scope: !608)
!1112 = !DISubroutineType(types: !1113)
!1113 = !{!222, !1114, !240}
!1114 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::vec::Vec<i32, alloc::alloc::Global>", baseType: !607, size: 64, align: 64, dwarfAddressSpace: 0)
!1115 = !{!1116, !1117}
!1116 = !DILocalVariable(name: "self", arg: 1, scope: !1110, file: !697, line: 3031, type: !1114)
!1117 = !DILocalVariable(name: "f", arg: 2, scope: !1110, file: !697, line: 3031, type: !240)
!1118 = !DILocation(line: 3031, column: 12, scope: !1110)
!1119 = !DILocalVariable(name: "self", arg: 1, scope: !1120, file: !697, line: 2609, type: !1114)
!1120 = distinct !DISubprogram(name: "deref<i32, alloc::alloc::Global>", linkageName: "_ZN72_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..ops..deref..Deref$GT$5deref17hf2379171ab926995E", scope: !1121, file: !697, line: 2609, type: !1122, scopeLine: 2609, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !626, retainedNodes: !1124)
!1121 = !DINamespace(name: "{impl#8}", scope: !608)
!1122 = !DISubroutineType(types: !1123)
!1123 = !{!290, !1114}
!1124 = !{!1119}
!1125 = !DILocation(line: 2609, column: 14, scope: !1120, inlinedAt: !1126)
!1126 = !DILocation(line: 3032, column: 26, scope: !1110)
!1127 = !DILocalVariable(name: "self", arg: 1, scope: !1128, file: !697, line: 1237, type: !1114)
!1128 = distinct !DISubprogram(name: "as_ptr<i32, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$6as_ptr17h0ff81863537c31c9E", scope: !607, file: !697, line: 1237, type: !1129, scopeLine: 1237, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !626, declaration: !1131, retainedNodes: !1132)
!1129 = !DISubroutineType(types: !1130)
!1130 = !{!314, !1114}
!1131 = !DISubprogram(name: "as_ptr<i32, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$6as_ptr17h0ff81863537c31c9E", scope: !607, file: !697, line: 1237, type: !1129, scopeLine: 1237, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !626)
!1132 = !{!1127}
!1133 = !DILocation(line: 1237, column: 19, scope: !1128, inlinedAt: !1134)
!1134 = !DILocation(line: 2610, column: 45, scope: !1120, inlinedAt: !1126)
!1135 = !DILocalVariable(name: "self", scope: !1136, file: !718, line: 222, type: !637, align: 8)
!1136 = distinct !DISubprogram(name: "ptr<i32, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$3ptr17hdbac2ea90fc21690E", scope: !612, file: !718, line: 222, type: !1137, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !626, declaration: !1139, retainedNodes: !1140)
!1137 = !DISubroutineType(types: !1138)
!1138 = !{!379, !798}
!1139 = !DISubprogram(name: "ptr<i32, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$3ptr17hdbac2ea90fc21690E", scope: !612, file: !718, line: 222, type: !1137, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !626)
!1140 = !{!1135}
!1141 = !DILocation(line: 222, column: 16, scope: !1136, inlinedAt: !1142)
!1142 = !DILocation(line: 1240, column: 18, scope: !1128, inlinedAt: !1134)
!1143 = !DILocation(line: 3031, column: 19, scope: !1110)
!1144 = !DILocalVariable(name: "self", scope: !1145, file: !732, line: 106, type: !616, align: 8)
!1145 = distinct !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h5f88fe1121c404b7E", scope: !616, file: !732, line: 106, type: !1146, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !278, declaration: !1148, retainedNodes: !1149)
!1146 = !DISubroutineType(types: !1147)
!1147 = !{!379, !616}
!1148 = !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h5f88fe1121c404b7E", scope: !616, file: !732, line: 106, type: !1146, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !278)
!1149 = !{!1144}
!1150 = !DILocation(line: 106, column: 25, scope: !1145, inlinedAt: !1151)
!1151 = !DILocation(line: 223, column: 18, scope: !1136, inlinedAt: !1142)
!1152 = !DILocation(line: 223, column: 9, scope: !1136, inlinedAt: !1142)
!1153 = !DILocalVariable(name: "self", arg: 1, scope: !1154, file: !376, line: 325, type: !310)
!1154 = distinct !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h1964906bfa2e0d99E", scope: !310, file: !376, line: 325, type: !952, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !278, declaration: !954, retainedNodes: !1155)
!1155 = !{!1153}
!1156 = !DILocation(line: 325, column: 25, scope: !1154, inlinedAt: !1157)
!1157 = !DILocation(line: 107, column: 22, scope: !1145, inlinedAt: !1151)
!1158 = !DILocation(line: 1240, column: 9, scope: !1128, inlinedAt: !1134)
!1159 = !DILocalVariable(name: "data", arg: 1, scope: !1160, file: !1161, line: 93, type: !314)
!1160 = distinct !DISubprogram(name: "from_raw_parts<i32>", linkageName: "_ZN4core5slice3raw14from_raw_parts17hcf6d40044a4688b2E", scope: !1162, file: !1161, line: 93, type: !1163, scopeLine: 93, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !278, retainedNodes: !1165)
!1161 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/slice/raw.rs", directory: "", checksumkind: CSK_MD5, checksum: "1486fdf11019c5b918a6aa0820745f45")
!1162 = !DINamespace(name: "raw", scope: !303)
!1163 = !DISubroutineType(types: !1164)
!1164 = !{!290, !314, !9}
!1165 = !{!1159, !1166}
!1166 = !DILocalVariable(name: "len", arg: 2, scope: !1160, file: !1161, line: 93, type: !9)
!1167 = !DILocation(line: 93, column: 43, scope: !1160, inlinedAt: !1168)
!1168 = !DILocation(line: 2610, column: 18, scope: !1120, inlinedAt: !1126)
!1169 = !DILocalVariable(name: "data", arg: 1, scope: !1170, file: !366, line: 741, type: !314)
!1170 = distinct !DISubprogram(name: "slice_from_raw_parts<i32>", linkageName: "_ZN4core3ptr20slice_from_raw_parts17hde51b50ffec6c482E", scope: !55, file: !366, line: 741, type: !1171, scopeLine: 741, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !278, retainedNodes: !1177)
!1171 = !DISubroutineType(types: !1172)
!1172 = !{!1173, !314, !9}
!1173 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*const [i32]", file: !2, size: 128, align: 64, elements: !1174, templateParams: !23, identifier: "c14211284521fc974f74863c685a1789")
!1174 = !{!1175, !1176}
!1175 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !1173, file: !2, baseType: !293, size: 64, align: 64)
!1176 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !1173, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!1177 = !{!1169, !1178}
!1178 = !DILocalVariable(name: "len", arg: 2, scope: !1170, file: !366, line: 741, type: !9)
!1179 = !DILocation(line: 741, column: 38, scope: !1170, inlinedAt: !1180)
!1180 = !DILocation(line: 101, column: 11, scope: !1160, inlinedAt: !1168)
!1181 = !DILocalVariable(name: "self", arg: 1, scope: !1182, file: !349, line: 59, type: !314)
!1182 = distinct !DISubprogram(name: "cast<i32, ()>", linkageName: "_ZN4core3ptr9const_ptr33_$LT$impl$u20$$BP$const$u20$T$GT$4cast17h9587d72ea08747d8E", scope: !350, file: !349, line: 59, type: !1183, scopeLine: 59, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !1186, retainedNodes: !1185)
!1183 = !DISubroutineType(types: !1184)
!1184 = !{!6, !314}
!1185 = !{!1181}
!1186 = !{!279, !673}
!1187 = !DILocation(line: 59, column: 26, scope: !1182, inlinedAt: !1188)
!1188 = !DILocation(line: 742, column: 25, scope: !1170, inlinedAt: !1180)
!1189 = !DILocation(line: 2610, column: 55, scope: !1120, inlinedAt: !1126)
!1190 = !DILocation(line: 93, column: 59, scope: !1160, inlinedAt: !1168)
!1191 = !DILocation(line: 741, column: 54, scope: !1170, inlinedAt: !1180)
!1192 = !DILocalVariable(name: "metadata", arg: 2, scope: !1193, file: !1194, line: 113, type: !9)
!1193 = distinct !DISubprogram(name: "from_raw_parts<[i32]>", linkageName: "_ZN4core3ptr8metadata14from_raw_parts17haec07e1920de99b5E", scope: !1195, file: !1194, line: 111, type: !1196, scopeLine: 111, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !278, retainedNodes: !1198)
!1194 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/metadata.rs", directory: "", checksumkind: CSK_MD5, checksum: "02a0aa93591cf45ea40bc18b5bf8fc0d")
!1195 = !DINamespace(name: "metadata", scope: !55)
!1196 = !DISubroutineType(types: !1197)
!1197 = !{!1173, !6, !9}
!1198 = !{!1199, !1192}
!1199 = !DILocalVariable(name: "data_address", arg: 1, scope: !1193, file: !1194, line: 112, type: !6)
!1200 = !DILocation(line: 113, column: 5, scope: !1193, inlinedAt: !1201)
!1201 = !DILocation(line: 742, column: 5, scope: !1170, inlinedAt: !1180)
!1202 = !DILocation(line: 60, column: 9, scope: !1182, inlinedAt: !1188)
!1203 = !DILocation(line: 112, column: 5, scope: !1193, inlinedAt: !1201)
!1204 = !DILocation(line: 118, column: 36, scope: !1193, inlinedAt: !1201)
!1205 = !DILocation(line: 118, column: 14, scope: !1193, inlinedAt: !1201)
!1206 = !DILocation(line: 3032, column: 9, scope: !1110)
!1207 = !DILocation(line: 3033, column: 6, scope: !1110)
!1208 = distinct !DISubprogram(name: "drop<i32, alloc::alloc::Global>", linkageName: "_ZN70_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h4da24070d15ed6aaE", scope: !1209, file: !697, line: 3008, type: !1210, scopeLine: 3008, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !626, retainedNodes: !1213)
!1209 = !DINamespace(name: "{impl#24}", scope: !608)
!1210 = !DISubroutineType(types: !1211)
!1211 = !{null, !1212}
!1212 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::vec::Vec<i32, alloc::alloc::Global>", baseType: !607, size: 64, align: 64, dwarfAddressSpace: 0)
!1213 = !{!1214}
!1214 = !DILocalVariable(name: "self", arg: 1, scope: !1208, file: !697, line: 3008, type: !1212)
!1215 = !DILocation(line: 3008, column: 13, scope: !1208)
!1216 = !DILocalVariable(name: "self", arg: 1, scope: !1217, file: !697, line: 1270, type: !1212)
!1217 = distinct !DISubprogram(name: "as_mut_ptr<i32, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$10as_mut_ptr17h66226f2be81a24f7E", scope: !607, file: !697, line: 1270, type: !1218, scopeLine: 1270, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !626, declaration: !1220, retainedNodes: !1221)
!1218 = !DISubroutineType(types: !1219)
!1219 = !{!379, !1212}
!1220 = !DISubprogram(name: "as_mut_ptr<i32, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$10as_mut_ptr17h66226f2be81a24f7E", scope: !607, file: !697, line: 1270, type: !1218, scopeLine: 1270, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !626)
!1221 = !{!1216}
!1222 = !DILocation(line: 1270, column: 23, scope: !1217, inlinedAt: !1223)
!1223 = !DILocation(line: 3013, column: 67, scope: !1208)
!1224 = !DILocalVariable(name: "self", scope: !1225, file: !718, line: 222, type: !637, align: 8)
!1225 = distinct !DISubprogram(name: "ptr<i32, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$3ptr17hdbac2ea90fc21690E", scope: !612, file: !718, line: 222, type: !1137, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !626, declaration: !1139, retainedNodes: !1226)
!1226 = !{!1224}
!1227 = !DILocation(line: 222, column: 16, scope: !1225, inlinedAt: !1228)
!1228 = !DILocation(line: 1273, column: 18, scope: !1217, inlinedAt: !1223)
!1229 = !DILocalVariable(name: "self", scope: !1230, file: !732, line: 106, type: !616, align: 8)
!1230 = distinct !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h5f88fe1121c404b7E", scope: !616, file: !732, line: 106, type: !1146, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !278, declaration: !1148, retainedNodes: !1231)
!1231 = !{!1229}
!1232 = !DILocation(line: 106, column: 25, scope: !1230, inlinedAt: !1233)
!1233 = !DILocation(line: 223, column: 18, scope: !1225, inlinedAt: !1228)
!1234 = !DILocation(line: 223, column: 9, scope: !1225, inlinedAt: !1228)
!1235 = !DILocalVariable(name: "self", arg: 1, scope: !1236, file: !376, line: 325, type: !310)
!1236 = distinct !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h1964906bfa2e0d99E", scope: !310, file: !376, line: 325, type: !952, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !278, declaration: !954, retainedNodes: !1237)
!1237 = !{!1235}
!1238 = !DILocation(line: 325, column: 25, scope: !1236, inlinedAt: !1239)
!1239 = !DILocation(line: 107, column: 22, scope: !1230, inlinedAt: !1233)
!1240 = !DILocation(line: 326, column: 9, scope: !1236, inlinedAt: !1239)
!1241 = !DILocalVariable(name: "data", arg: 1, scope: !1242, file: !366, line: 773, type: !379)
!1242 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<i32>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17h3cc2450d0f07b5feE", scope: !55, file: !366, line: 773, type: !1243, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !278, retainedNodes: !1249)
!1243 = !DISubroutineType(types: !1244)
!1244 = !{!1245, !379, !9}
!1245 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*mut [i32]", file: !2, size: 128, align: 64, elements: !1246, templateParams: !23, identifier: "ee25ff1e360cdfebf68141ef3cf0c994")
!1246 = !{!1247, !1248}
!1247 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !1245, file: !2, baseType: !293, size: 64, align: 64)
!1248 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !1245, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!1249 = !{!1241, !1250}
!1250 = !DILocalVariable(name: "len", arg: 2, scope: !1242, file: !366, line: 773, type: !9)
!1251 = !DILocation(line: 773, column: 42, scope: !1242, inlinedAt: !1252)
!1252 = !DILocation(line: 3013, column: 32, scope: !1208)
!1253 = !DILocalVariable(name: "self", arg: 1, scope: !1254, file: !398, line: 58, type: !379)
!1254 = distinct !DISubprogram(name: "cast<i32, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17he352380250556d19E", scope: !399, file: !398, line: 58, type: !1255, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !1186, retainedNodes: !1257)
!1255 = !DISubroutineType(types: !1256)
!1256 = !{!670, !379}
!1257 = !{!1253}
!1258 = !DILocation(line: 58, column: 26, scope: !1254, inlinedAt: !1259)
!1259 = !DILocation(line: 774, column: 29, scope: !1242, inlinedAt: !1252)
!1260 = !DILocation(line: 3013, column: 81, scope: !1208)
!1261 = !DILocation(line: 773, column: 56, scope: !1242, inlinedAt: !1252)
!1262 = !DILocalVariable(name: "metadata", arg: 2, scope: !1263, file: !1194, line: 130, type: !9)
!1263 = distinct !DISubprogram(name: "from_raw_parts_mut<[i32]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17h2fd58773c54daf2cE", scope: !1195, file: !1194, line: 128, type: !1264, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !278, retainedNodes: !1266)
!1264 = !DISubroutineType(types: !1265)
!1265 = !{!1245, !670, !9}
!1266 = !{!1267, !1262}
!1267 = !DILocalVariable(name: "data_address", arg: 1, scope: !1263, file: !1194, line: 129, type: !670)
!1268 = !DILocation(line: 130, column: 5, scope: !1263, inlinedAt: !1269)
!1269 = !DILocation(line: 774, column: 5, scope: !1242, inlinedAt: !1252)
!1270 = !DILocation(line: 59, column: 9, scope: !1254, inlinedAt: !1259)
!1271 = !DILocation(line: 129, column: 5, scope: !1263, inlinedAt: !1269)
!1272 = !DILocation(line: 135, column: 36, scope: !1263, inlinedAt: !1269)
!1273 = !DILocation(line: 135, column: 14, scope: !1263, inlinedAt: !1269)
!1274 = !DILocation(line: 3016, column: 6, scope: !1208)
!1275 = distinct !DISubprogram(name: "drop<i32, alloc::alloc::Global>", linkageName: "_ZN77_$LT$alloc..raw_vec..RawVec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hf4585a41b936d0c0E", scope: !1276, file: !718, line: 493, type: !1277, scopeLine: 493, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !626, retainedNodes: !1280)
!1276 = !DINamespace(name: "{impl#3}", scope: !613)
!1277 = !DISubroutineType(types: !1278)
!1278 = !{null, !1279}
!1279 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::raw_vec::RawVec<i32, alloc::alloc::Global>", baseType: !612, size: 64, align: 64, dwarfAddressSpace: 0)
!1280 = !{!1281, !1282, !1284}
!1281 = !DILocalVariable(name: "self", arg: 1, scope: !1275, file: !718, line: 493, type: !1279)
!1282 = !DILocalVariable(name: "ptr", scope: !1283, file: !718, line: 494, type: !780, align: 8)
!1283 = distinct !DILexicalBlock(scope: !1275, file: !718, line: 494, column: 60)
!1284 = !DILocalVariable(name: "layout", scope: !1283, file: !718, line: 494, type: !784, align: 8)
!1285 = !DILocation(line: 493, column: 13, scope: !1275)
!1286 = !DILocation(line: 494, column: 38, scope: !1283)
!1287 = !DILocation(line: 494, column: 16, scope: !1283)
!1288 = !{i64 0, i64 -9223372036854775807}
!1289 = !DILocation(line: 494, column: 22, scope: !1283)
!1290 = !DILocation(line: 494, column: 27, scope: !1283)
!1291 = !DILocation(line: 495, column: 22, scope: !1283)
!1292 = !DILocation(line: 494, column: 9, scope: !1275)
!1293 = !DILocation(line: 497, column: 6, scope: !1275)
!1294 = distinct !DISubprogram(name: "next<i32>", linkageName: "_ZN91_$LT$core..slice..iter..Iter$LT$T$GT$$u20$as$u20$core..iter..traits..iterator..Iterator$GT$4next17h127e18eb3a194651E", scope: !1296, file: !1295, line: 156, type: !1297, scopeLine: 156, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !278, retainedNodes: !1311)
!1295 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/slice/iter/macros.rs", directory: "", checksumkind: CSK_MD5, checksum: "9bba063146171aeb521675d0b4e4e3f9")
!1296 = !DINamespace(name: "{impl#181}", scope: !307)
!1297 = !DISubroutineType(types: !1298)
!1298 = !{!1299, !1310}
!1299 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<&i32>", scope: !250, file: !2, size: 64, align: 64, elements: !1300, templateParams: !23, identifier: "25ff68d70db99f9dfa8c5c9511d55d5")
!1300 = !{!1301}
!1301 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !1299, file: !2, size: 64, align: 64, elements: !1302, templateParams: !23, identifier: "689bf4b64c7e1d196356d421abc3ffff", discriminator: !1309)
!1302 = !{!1303, !1305}
!1303 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !1301, file: !2, baseType: !1304, size: 64, align: 64, extraData: i128 0)
!1304 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !1299, file: !2, size: 64, align: 64, elements: !23, templateParams: !319, identifier: "fe5aa9cd695430e962a0cd5e9aae7b25")
!1305 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !1301, file: !2, baseType: !1306, size: 64, align: 64)
!1306 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !1299, file: !2, size: 64, align: 64, elements: !1307, templateParams: !319, identifier: "9c34cd2bc9d9b90fbf68e73196cb1da2")
!1307 = !{!1308}
!1308 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !1306, file: !2, baseType: !32, size: 64, align: 64)
!1309 = !DIDerivedType(tag: DW_TAG_member, scope: !1299, file: !2, baseType: !56, size: 64, align: 64, flags: DIFlagArtificial)
!1310 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut core::slice::iter::Iter<i32>", baseType: !306, size: 64, align: 64, dwarfAddressSpace: 0)
!1311 = !{!1312, !1313, !1315}
!1312 = !DILocalVariable(name: "self", arg: 1, scope: !1294, file: !1295, line: 156, type: !1310)
!1313 = !DILocalVariable(name: "len", scope: !1314, file: !1295, line: 162, type: !9, align: 8)
!1314 = distinct !DILexicalBlock(scope: !1294, file: !1295, line: 29, column: 13)
!1315 = !DILocalVariable(name: "end", scope: !1316, file: !1295, line: 162, type: !310, align: 8)
!1316 = distinct !DILexicalBlock(scope: !1294, file: !1295, line: 33, column: 13)
!1317 = !DILocation(line: 101, column: 49, scope: !1318, inlinedAt: !1333)
!1318 = distinct !DISubprogram(name: "post_inc_start<i32>", linkageName: "_ZN4core5slice4iter13Iter$LT$T$GT$14post_inc_start17h2c74b2fb47e94f0eE", scope: !306, file: !1295, line: 101, type: !1319, scopeLine: 101, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !278, declaration: !1321, retainedNodes: !1322)
!1319 = !DISubroutineType(types: !1320)
!1320 = !{!310, !1310, !9}
!1321 = !DISubprogram(name: "post_inc_start<i32>", linkageName: "_ZN4core5slice4iter13Iter$LT$T$GT$14post_inc_start17h2c74b2fb47e94f0eE", scope: !306, file: !1295, line: 101, type: !1319, scopeLine: 101, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !278)
!1322 = !{!1323, !1324, !1325, !1327, !1330}
!1323 = !DILocalVariable(name: "self", arg: 1, scope: !1318, file: !1295, line: 101, type: !1310)
!1324 = !DILocalVariable(name: "offset", scope: !1318, file: !1295, line: 101, type: !9, align: 8)
!1325 = !DILocalVariable(name: "old", scope: !1326, file: !1295, line: 102, type: !310, align: 8)
!1326 = distinct !DILexicalBlock(scope: !1318, file: !1295, line: 102, column: 17)
!1327 = !DILocalVariable(name: "len", scope: !1328, file: !1295, line: 107, type: !1329, align: 8)
!1328 = distinct !DILexicalBlock(scope: !1326, file: !1295, line: 17, column: 13)
!1329 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut usize", baseType: !9, size: 64, align: 64, dwarfAddressSpace: 0)
!1330 = !DILocalVariable(name: "_end", scope: !1331, file: !1295, line: 107, type: !1332, align: 8)
!1331 = distinct !DILexicalBlock(scope: !1326, file: !1295, line: 21, column: 13)
!1332 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::ptr::non_null::NonNull<i32>", baseType: !310, size: 64, align: 64, dwarfAddressSpace: 0)
!1333 = !DILocation(line: 77, column: 39, scope: !1294)
!1334 = !DILocation(line: 1267, column: 5, scope: !1335, inlinedAt: !1340)
!1335 = !DILexicalBlockFile(scope: !1336, file: !907, discriminator: 0)
!1336 = distinct !DISubprogram(name: "unchecked_sub", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$13unchecked_sub17h465bbc6b061a2bcaE", scope: !910, file: !909, line: 554, type: !931, scopeLine: 554, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !23, retainedNodes: !1337)
!1337 = !{!1338, !1339}
!1338 = !DILocalVariable(name: "self", arg: 1, scope: !1335, file: !907, line: 1267, type: !9)
!1339 = !DILocalVariable(name: "rhs", scope: !1335, file: !907, line: 1267, type: !9, align: 8)
!1340 = !DILocation(line: 108, column: 43, scope: !1328, inlinedAt: !1333)
!1341 = !DILocation(line: 455, column: 42, scope: !1342, inlinedAt: !1349)
!1342 = distinct !DISubprogram(name: "add<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$3add17hfeb1c11299ce18e7E", scope: !310, file: !376, line: 455, type: !1343, scopeLine: 455, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !278, declaration: !1345, retainedNodes: !1346)
!1343 = !DISubroutineType(types: !1344)
!1344 = !{!310, !310, !9}
!1345 = !DISubprogram(name: "add<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$3add17hfeb1c11299ce18e7E", scope: !310, file: !376, line: 455, type: !1343, scopeLine: 455, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !278)
!1346 = !{!1347, !1348}
!1347 = !DILocalVariable(name: "self", arg: 1, scope: !1342, file: !376, line: 455, type: !310)
!1348 = !DILocalVariable(name: "delta", scope: !1342, file: !376, line: 455, type: !9, align: 8)
!1349 = !DILocation(line: 109, column: 53, scope: !1331, inlinedAt: !1333)
!1350 = !DILocation(line: 917, column: 35, scope: !1351, inlinedAt: !1355)
!1351 = distinct !DISubprogram(name: "add<i32>", linkageName: "_ZN4core3ptr9const_ptr33_$LT$impl$u20$$BP$const$u20$T$GT$3add17hc9009e4cb0e4cbfeE", scope: !350, file: !349, line: 917, type: !352, scopeLine: 917, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !278, retainedNodes: !1352)
!1352 = !{!1353, !1354}
!1353 = !DILocalVariable(name: "self", arg: 1, scope: !1351, file: !349, line: 917, type: !314)
!1354 = !DILocalVariable(name: "count", scope: !1351, file: !349, line: 917, type: !9, align: 8)
!1355 = !DILocation(line: 463, column: 50, scope: !1342, inlinedAt: !1349)
!1356 = !DILocation(line: 156, column: 21, scope: !1294)
!1357 = !DILocalVariable(name: "self", scope: !1358, file: !376, line: 764, type: !1332, align: 8)
!1358 = distinct !DISubprogram(name: "eq<i32>", linkageName: "_ZN78_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..cmp..PartialEq$GT$2eq17h491ae7f39c42f658E", scope: !1359, file: !376, line: 764, type: !1360, scopeLine: 764, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !278, retainedNodes: !1363)
!1359 = !DINamespace(name: "{impl#12}", scope: !311)
!1360 = !DISubroutineType(types: !1361)
!1361 = !{!403, !1362, !1362}
!1362 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::ptr::non_null::NonNull<i32>", baseType: !310, size: 64, align: 64, dwarfAddressSpace: 0)
!1363 = !{!1357, !1364}
!1364 = !DILocalVariable(name: "other", arg: 2, scope: !1358, file: !376, line: 764, type: !1332)
!1365 = !DILocation(line: 764, column: 11, scope: !1358, inlinedAt: !1366)
!1366 = !DILocation(line: 44, column: 20, scope: !1316)
!1367 = !DILocation(line: 101, column: 38, scope: !1318, inlinedAt: !1333)
!1368 = !DILocation(line: 162, column: 24, scope: !1294)
!1369 = !DILocalVariable(name: "self", arg: 1, scope: !1370, file: !349, line: 59, type: !1374)
!1370 = distinct !DISubprogram(name: "cast<*const i32, core::ptr::non_null::NonNull<i32>>", linkageName: "_ZN4core3ptr9const_ptr33_$LT$impl$u20$$BP$const$u20$T$GT$4cast17h3f54b78d72f9e256E", scope: !350, file: !349, line: 59, type: !1371, scopeLine: 59, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !1376, retainedNodes: !1375)
!1371 = !DISubroutineType(types: !1372)
!1372 = !{!1373, !1374}
!1373 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const core::ptr::non_null::NonNull<i32>", baseType: !310, size: 64, align: 64, dwarfAddressSpace: 0)
!1374 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const *const i32", baseType: !314, size: 64, align: 64, dwarfAddressSpace: 0)
!1375 = !{!1369}
!1376 = !{!1377, !1378}
!1377 = !DITemplateTypeParameter(name: "T", type: !314)
!1378 = !DITemplateTypeParameter(name: "U", type: !310)
!1379 = !DILocation(line: 59, column: 26, scope: !1370, inlinedAt: !1380)
!1380 = !DILocation(line: 33, column: 66, scope: !1294)
!1381 = !DILocation(line: 162, column: 24, scope: !1316)
!1382 = !DILocation(line: 764, column: 18, scope: !1358, inlinedAt: !1366)
!1383 = !DILocalVariable(name: "self", arg: 1, scope: !1384, file: !376, line: 325, type: !310)
!1384 = distinct !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h1964906bfa2e0d99E", scope: !310, file: !376, line: 325, type: !952, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !278, declaration: !954, retainedNodes: !1385)
!1385 = !{!1383}
!1386 = !DILocation(line: 325, column: 25, scope: !1384, inlinedAt: !1387)
!1387 = !DILocation(line: 765, column: 32, scope: !1358, inlinedAt: !1366)
!1388 = !DILocation(line: 765, column: 9, scope: !1358, inlinedAt: !1366)
!1389 = !DILocalVariable(name: "self", arg: 1, scope: !1390, file: !376, line: 325, type: !310)
!1390 = distinct !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h1964906bfa2e0d99E", scope: !310, file: !376, line: 325, type: !952, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !278, declaration: !954, retainedNodes: !1391)
!1391 = !{!1389}
!1392 = !DILocation(line: 325, column: 25, scope: !1390, inlinedAt: !1393)
!1393 = !DILocation(line: 765, column: 14, scope: !1358, inlinedAt: !1366)
!1394 = !DILocalVariable(name: "self", arg: 1, scope: !1395, file: !349, line: 205, type: !314)
!1395 = distinct !DISubprogram(name: "addr<i32>", linkageName: "_ZN4core3ptr9const_ptr33_$LT$impl$u20$$BP$const$u20$T$GT$4addr17h242404e0194f711bE", scope: !350, file: !349, line: 205, type: !1396, scopeLine: 205, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !278, retainedNodes: !1398)
!1396 = !DISubroutineType(types: !1397)
!1397 = !{!9, !314}
!1398 = !{!1394}
!1399 = !DILocation(line: 205, column: 17, scope: !1395, inlinedAt: !1400)
!1400 = !DILocation(line: 29, column: 41, scope: !1294)
!1401 = !DILocalVariable(name: "self", arg: 1, scope: !1402, file: !349, line: 59, type: !314)
!1402 = distinct !DISubprogram(name: "cast<i32, ()>", linkageName: "_ZN4core3ptr9const_ptr33_$LT$impl$u20$$BP$const$u20$T$GT$4cast17h9587d72ea08747d8E", scope: !350, file: !349, line: 59, type: !1183, scopeLine: 59, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !1186, retainedNodes: !1403)
!1403 = !{!1401}
!1404 = !DILocation(line: 59, column: 26, scope: !1402, inlinedAt: !1405)
!1405 = !DILocation(line: 209, column: 38, scope: !1395, inlinedAt: !1400)
!1406 = !DILocation(line: 209, column: 18, scope: !1395, inlinedAt: !1400)
!1407 = !DILocation(line: 162, column: 24, scope: !1314)
!1408 = !DILocation(line: 102, column: 27, scope: !1318, inlinedAt: !1333)
!1409 = !DILocation(line: 102, column: 21, scope: !1326, inlinedAt: !1333)
!1410 = !DILocalVariable(name: "self", arg: 1, scope: !1411, file: !376, line: 373, type: !1332)
!1411 = distinct !DISubprogram(name: "as_ref<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ref17h92271ab56e3b3817E", scope: !310, file: !376, line: 373, type: !1412, scopeLine: 373, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !278, declaration: !1414, retainedNodes: !1415)
!1412 = !DISubroutineType(types: !1413)
!1413 = !{!32, !1362}
!1414 = !DISubprogram(name: "as_ref<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ref17h92271ab56e3b3817E", scope: !310, file: !376, line: 373, type: !1412, scopeLine: 373, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !278)
!1415 = !{!1410}
!1416 = !DILocation(line: 373, column: 36, scope: !1411, inlinedAt: !1417)
!1417 = !DILocation(line: 77, column: 57, scope: !1294)
!1418 = !DILocalVariable(name: "self", arg: 1, scope: !1419, file: !376, line: 325, type: !310)
!1419 = distinct !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h1964906bfa2e0d99E", scope: !310, file: !376, line: 325, type: !952, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !278, declaration: !954, retainedNodes: !1420)
!1420 = !{!1418}
!1421 = !DILocation(line: 325, column: 25, scope: !1419, inlinedAt: !1422)
!1422 = !DILocation(line: 376, column: 25, scope: !1411, inlinedAt: !1417)
!1423 = !DILocation(line: 107, column: 21, scope: !1326, inlinedAt: !1333)
!1424 = !DILocation(line: 163, column: 25, scope: !1294)
!1425 = !DILocation(line: 162, column: 21, scope: !1294)
!1426 = !DILocation(line: 109, column: 44, scope: !1331, inlinedAt: !1333)
!1427 = !DILocation(line: 455, column: 36, scope: !1342, inlinedAt: !1349)
!1428 = !DILocation(line: 463, column: 37, scope: !1342, inlinedAt: !1349)
!1429 = !DILocation(line: 917, column: 29, scope: !1351, inlinedAt: !1355)
!1430 = !DILocation(line: 922, column: 18, scope: !1351, inlinedAt: !1355)
!1431 = !DILocation(line: 463, column: 18, scope: !1342, inlinedAt: !1349)
!1432 = !DILocation(line: 109, column: 33, scope: !1331, inlinedAt: !1333)
!1433 = !DILocalVariable(name: "self", arg: 1, scope: !1434, file: !398, line: 58, type: !1437)
!1434 = distinct !DISubprogram(name: "cast<*const i32, usize>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h23652bfa2ce8af7dE", scope: !399, file: !398, line: 58, type: !1435, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !1439, retainedNodes: !1438)
!1435 = !DISubroutineType(types: !1436)
!1436 = !{!1329, !1437}
!1437 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut *const i32", baseType: !314, size: 64, align: 64, dwarfAddressSpace: 0)
!1438 = !{!1433}
!1439 = !{!1377, !1440}
!1440 = !DITemplateTypeParameter(name: "U", type: !9)
!1441 = !DILocation(line: 58, column: 26, scope: !1434, inlinedAt: !1442)
!1442 = !DILocation(line: 17, column: 75, scope: !1326, inlinedAt: !1333)
!1443 = !DILocation(line: 59, column: 9, scope: !1434, inlinedAt: !1442)
!1444 = !DILocation(line: 107, column: 21, scope: !1328, inlinedAt: !1333)
!1445 = !DILocation(line: 108, column: 39, scope: !1328, inlinedAt: !1333)
!1446 = !DILocation(line: 108, column: 32, scope: !1328, inlinedAt: !1333)
!1447 = !DILocation(line: 165, column: 25, scope: !1294)
!1448 = !DILocation(line: 168, column: 14, scope: !1294)
!1449 = distinct !DISubprogram(name: "main", linkageName: "_ZN35c_malloc_rust_vec_from_raw_parts_ub4main17hbe618e4440515d5eE", scope: !1451, file: !1450, line: 7, type: !21, scopeLine: 7, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !40, templateParams: !23, retainedNodes: !1452)
!1450 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "0220915f28d711f49f7c7deb8186145e")
!1451 = !DINamespace(name: "c_malloc_rust_vec_from_raw_parts_ub", scope: null)
!1452 = !{!1453, !1455}
!1453 = !DILocalVariable(name: "p", scope: !1454, file: !1450, line: 9, type: !379, align: 8)
!1454 = distinct !DILexicalBlock(scope: !1449, file: !1450, line: 9, column: 9)
!1455 = !DILocalVariable(name: "v", scope: !1456, file: !1450, line: 11, type: !607, align: 8)
!1456 = distinct !DILexicalBlock(scope: !1454, file: !1450, line: 11, column: 9)
!1457 = !DILocation(line: 11, column: 13, scope: !1456)
!1458 = !DILocation(line: 9, column: 17, scope: !1449)
!1459 = !DILocation(line: 9, column: 13, scope: !1454)
!1460 = !DILocation(line: 10, column: 12, scope: !1454)
!1461 = !DILocation(line: 11, column: 17, scope: !1454)
!1462 = !DILocalVariable(name: "x", arg: 1, scope: !1463, file: !1464, line: 100, type: !1114)
!1463 = distinct !DISubprogram(name: "new_debug<alloc::vec::Vec<i32, alloc::alloc::Global>>", linkageName: "_ZN4core3fmt2rt8Argument9new_debug17h476fe146367f376aE", scope: !527, file: !1464, line: 100, type: !1465, scopeLine: 100, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !631, declaration: !1467, retainedNodes: !1468)
!1464 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/fmt/rt.rs", directory: "", checksumkind: CSK_MD5, checksum: "31eddffc1303c18bd294e608e49a0de2")
!1465 = !DISubroutineType(types: !1466)
!1466 = !{!527, !1114}
!1467 = !DISubprogram(name: "new_debug<alloc::vec::Vec<i32, alloc::alloc::Global>>", linkageName: "_ZN4core3fmt2rt8Argument9new_debug17h476fe146367f376aE", scope: !527, file: !1464, line: 100, type: !1465, scopeLine: 100, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !631)
!1468 = !{!1462}
!1469 = !DILocation(line: 100, column: 36, scope: !1463, inlinedAt: !1470)
!1470 = distinct !DILocation(line: 12, column: 9, scope: !1456)
!1471 = !DILocalVariable(name: "x", arg: 1, scope: !1472, file: !1464, line: 83, type: !1114)
!1472 = distinct !DISubprogram(name: "new<alloc::vec::Vec<i32, alloc::alloc::Global>>", linkageName: "_ZN4core3fmt2rt8Argument3new17h55ac843f4e2d94ebE", scope: !527, file: !1464, line: 83, type: !1473, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !40, templateParams: !631, declaration: !1476, retainedNodes: !1477)
!1473 = !DISubroutineType(types: !1474)
!1474 = !{!527, !1114, !1475}
!1475 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "fn(&alloc::vec::Vec<i32, alloc::alloc::Global>, &mut core::fmt::Formatter) -> core::result::Result<(), core::fmt::Error>", baseType: !1112, size: 64, align: 64, dwarfAddressSpace: 0)
!1476 = !DISubprogram(name: "new<alloc::vec::Vec<i32, alloc::alloc::Global>>", linkageName: "_ZN4core3fmt2rt8Argument3new17h55ac843f4e2d94ebE", scope: !527, file: !1464, line: 83, type: !1473, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !631)
!1477 = !{!1471, !1478}
!1478 = !DILocalVariable(name: "f", arg: 2, scope: !1472, file: !1464, line: 83, type: !1475)
!1479 = !DILocation(line: 83, column: 19, scope: !1472, inlinedAt: !1480)
!1480 = distinct !DILocation(line: 101, column: 9, scope: !1463, inlinedAt: !1470)
!1481 = !DILocation(line: 101, column: 22, scope: !1463, inlinedAt: !1470)
!1482 = !DILocation(line: 83, column: 29, scope: !1472, inlinedAt: !1480)
!1483 = !DILocation(line: 92, column: 18, scope: !1472, inlinedAt: !1480)
!1484 = !DILocation(line: 102, column: 6, scope: !1463, inlinedAt: !1470)
!1485 = !{i64 1}
!1486 = !DILocation(line: 14, column: 2, scope: !1449)
!1487 = !DILocation(line: 13, column: 5, scope: !1454)
!1488 = !DILocation(line: 12, column: 9, scope: !1456)
!1489 = !DILocation(line: 7, column: 1, scope: !1449)
