; ModuleID = 'rusty-main-module'
source_filename = "rusty-main-module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::marker::PhantomData<u8>" = type {}

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h4325717f3f04f651E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h866bdab848c065f2E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h4158f646993735feE", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h4158f646993735feE" }>, align 8, !dbg !0
@alloc_38a9d1c1fccd92e612dd2762da060982 = private unnamed_addr constant <{}> zeroinitializer, align 1
@__rust_no_alloc_shim_is_unstable = external global i8
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h4325717f3f04f651E"(ptr align 8) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h866bdab848c065f2E"(ptr) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h4158f646993735feE"(ptr align 8) unnamed_addr #0

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr48drop_in_place$LT$alloc..boxed..Box$LT$u8$GT$$GT$17h8fb58a9a43128244E"(ptr align 8 %_1) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !110 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !118, metadata !DIExpression()), !dbg !121
  %_6 = load ptr, ptr %_1, align 8, !dbg !121, !noundef !23
  br label %bb3, !dbg !121

bb3:                                              ; preds = %start
  call void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h0c855d30e749f175E"(ptr align 8 %_1), !dbg !121
  ret void, !dbg !121

bb4:                                              ; No predecessors!
  invoke void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h0c855d30e749f175E"(ptr align 8 %_1) #5
          to label %bb1 unwind label %terminate, !dbg !121

terminate:                                        ; preds = %bb4
  %1 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %2 = extractvalue { ptr, i32 } %1, 0
  %3 = extractvalue { ptr, i32 } %1, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #6, !dbg !121
  unreachable, !dbg !121

bb1:                                              ; preds = %bb4
  %4 = load ptr, ptr %0, align 8, !dbg !121, !noundef !23
  %5 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !121
  %6 = load i32, ptr %5, align 8, !dbg !121, !noundef !23
  %7 = insertvalue { ptr, i32 } poison, ptr %4, 0, !dbg !121
  %8 = insertvalue { ptr, i32 } %7, i32 %6, 1, !dbg !121
  resume { ptr, i32 } %8, !dbg !121
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h0c855d30e749f175E"(ptr align 8 %self) unnamed_addr #0 !dbg !122 {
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
  %ptr.dbg.spill = alloca %"core::marker::PhantomData<u8>", align 1
  %unique.dbg.spill = alloca %"core::marker::PhantomData<u8>", align 1
  %self.dbg.spill2 = alloca %"core::marker::PhantomData<u8>", align 1
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  %unique = alloca ptr, align 8
  %self1 = alloca ptr, align 8
  %_8 = alloca ptr, align 8
  %layout = alloca { i64, i64 }, align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !131, metadata !DIExpression()), !dbg !163
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !148, metadata !DIExpression()), !dbg !164
  store ptr %layout, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !165, metadata !DIExpression()), !dbg !174
  call void @llvm.dbg.declare(metadata ptr %self1, metadata !176, metadata !DIExpression()), !dbg !184
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !196, metadata !DIExpression()), !dbg !202
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !204, metadata !DIExpression()), !dbg !210
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !212, metadata !DIExpression()), !dbg !215
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !204, metadata !DIExpression()), !dbg !210
  call void @llvm.dbg.declare(metadata ptr %unique.dbg.spill, metadata !196, metadata !DIExpression()), !dbg !202
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !132, metadata !DIExpression()), !dbg !217
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !218, metadata !DIExpression()), !dbg !221
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !194, metadata !DIExpression()), !dbg !223
  %ptr = load ptr, ptr %self, align 8, !dbg !224, !nonnull !23, !noundef !23
  store ptr %ptr, ptr %ptr.dbg.spill3, align 8, !dbg !224
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !132, metadata !DIExpression()), !dbg !217
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !218, metadata !DIExpression()), !dbg !221
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !225, metadata !DIExpression()), !dbg !228
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !194, metadata !DIExpression()), !dbg !223
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !230, metadata !DIExpression()), !dbg !236
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !238, metadata !DIExpression()), !dbg !241
  store ptr %ptr, ptr %t.dbg.spill, align 8, !dbg !243
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !244, metadata !DIExpression()), !dbg !253
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !255, metadata !DIExpression()), !dbg !262
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !264, metadata !DIExpression()), !dbg !267
  store i64 1, ptr %1, align 8, !dbg !269
  %_10 = load i64, ptr %1, align 8, !dbg !269, !noundef !23
  store i64 1, ptr %0, align 8, !dbg !270
  %_11 = load i64, ptr %0, align 8, !dbg !270, !noundef !23
  store i64 %_10, ptr %size.dbg.spill, align 8, !dbg !271
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !250, metadata !DIExpression()), !dbg !272
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !273, metadata !DIExpression()), !dbg !280
  store i64 %_11, ptr %align.dbg.spill, align 8, !dbg !271
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !252, metadata !DIExpression()), !dbg !282
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !279, metadata !DIExpression()), !dbg !283
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !284, metadata !DIExpression()), !dbg !291
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !293, metadata !DIExpression()), !dbg !302
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !305, metadata !DIExpression()), !dbg !316
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !318, metadata !DIExpression()), !dbg !325
  %2 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !327
  store i64 %_10, ptr %2, align 8, !dbg !327
  store i64 %_11, ptr %layout, align 8, !dbg !327
  %3 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !328
  %_5 = load i64, ptr %3, align 8, !dbg !328, !noundef !23
  %4 = icmp eq i64 %_5, 0, !dbg !329
  br i1 %4, label %bb3, label %bb1, !dbg !329

bb3:                                              ; preds = %start
  br label %bb4, !dbg !330

bb1:                                              ; preds = %start
  store ptr %ptr, ptr %ptr.dbg.spill4, align 8, !dbg !331
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !332, metadata !DIExpression()), !dbg !338
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !340, metadata !DIExpression()), !dbg !348
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !351, metadata !DIExpression()), !dbg !359
  store ptr %ptr, ptr %self1, align 8, !dbg !361
  %_22 = load ptr, ptr %self1, align 8, !dbg !362, !noundef !23
  store ptr %_22, ptr %ptr.dbg.spill5, align 8, !dbg !362
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !363, metadata !DIExpression()), !dbg !369
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !371, metadata !DIExpression()), !dbg !374
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !376, metadata !DIExpression()), !dbg !380
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !383, metadata !DIExpression()), !dbg !386
  store ptr %_22, ptr %unique, align 8, !dbg !388
  %_27 = load ptr, ptr %unique, align 8, !dbg !389, !noundef !23
  store ptr %_27, ptr %ptr.dbg.spill6, align 8, !dbg !389
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !390, metadata !DIExpression()), !dbg !393
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !395, metadata !DIExpression()), !dbg !399
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !402, metadata !DIExpression()), !dbg !405
  store ptr %_27, ptr %_8, align 8, !dbg !407
  %5 = load ptr, ptr %_8, align 8, !dbg !408, !nonnull !23, !noundef !23
  %6 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !408
  %7 = load i64, ptr %6, align 8, !dbg !408, !range !409, !noundef !23
  %8 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !408
  %9 = load i64, ptr %8, align 8, !dbg !408, !noundef !23
  call void @__global__dealloc_rusty(ptr align 1 %self, ptr %5, i64 %7, i64 %9), !dbg !408
  br label %bb4, !dbg !330

bb4:                                              ; preds = %bb1, %bb3
  ret void, !dbg !410
}

; Function Attrs: cold noinline noreturn nounwind nonlazybind uwtable
declare void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() unnamed_addr #3

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @__global__dealloc_rusty(ptr align 1, ptr, i64, i64) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
define internal align 1 ptr @_ZN4core4hint9black_box17hc721cc2e45c6bae7E(ptr align 1 %dummy) unnamed_addr #0 !dbg !411 {
start:
  %0 = alloca ptr, align 8
  %dummy.dbg.spill = alloca ptr, align 8
  store ptr %dummy, ptr %dummy.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !417, metadata !DIExpression()), !dbg !418
  store ptr %dummy, ptr %0, align 8, !dbg !419
  call void asm sideeffect "", "r,~{memory}"(ptr %0), !dbg !419, !srcloc !420
  %_0 = load ptr, ptr %0, align 8, !dbg !419, !nonnull !23, !align !421, !noundef !23
  ret ptr %_0, !dbg !422
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN32b67_represented_body_suppression4main17h450e0ef39b3d50a1E() unnamed_addr #2 personality ptr @rust_eh_personality !dbg !423 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %x.dbg.spill.i = alloca i8, align 1
  %1 = alloca { ptr, i32 }, align 8
  %p.dbg.spill = alloca ptr, align 8
  %_7 = alloca i8, align 1
  %_5 = alloca ptr, align 8
  %x = alloca ptr, align 8
  call void @llvm.dbg.declare(metadata ptr %x, metadata !427, metadata !DIExpression()), !dbg !431
  store i8 0, ptr %_7, align 1, !dbg !432
  store i8 1, ptr %_7, align 1, !dbg !433
  store i8 7, ptr %x.dbg.spill.i, align 1
  call void @llvm.dbg.declare(metadata ptr %x.dbg.spill.i, metadata !434, metadata !DIExpression()), !dbg !440
  %_4.i = invoke ptr @_ZN5alloc5alloc15exchange_malloc_rusty(i64 1, i64 1)
          to label %"_ZN5alloc5boxed12Box$LT$T$GT$3new17hffa041f56fb268f5E.exit" unwind label %cleanup.i, !dbg !442

cleanup.i:                                        ; preds = %start
  %2 = landingpad { ptr, i32 }
          cleanup
  %3 = extractvalue { ptr, i32 } %2, 0
  %4 = extractvalue { ptr, i32 } %2, 1
  store ptr %3, ptr %0, align 8
  %5 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1
  store i32 %4, ptr %5, align 8
  %6 = load ptr, ptr %0, align 8, !dbg !443, !noundef !23
  %7 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !443
  %8 = load i32, ptr %7, align 8, !dbg !443, !noundef !23
  %9 = insertvalue { ptr, i32 } poison, ptr %6, 0, !dbg !443
  %10 = insertvalue { ptr, i32 } %9, i32 %8, 1, !dbg !443
  resume { ptr, i32 } %10, !dbg !443

"_ZN5alloc5boxed12Box$LT$T$GT$3new17hffa041f56fb268f5E.exit": ; preds = %start
  store i8 7, ptr %_4.i, align 1, !dbg !444
  store ptr %_4.i, ptr %x, align 8, !dbg !433
  %_8 = load ptr, ptr %x, align 8, !dbg !445, !noundef !23
  store ptr %_8, ptr %p.dbg.spill, align 8, !dbg !445
  call void @llvm.dbg.declare(metadata ptr %p.dbg.spill, metadata !429, metadata !DIExpression()), !dbg !446
  invoke void @d3_observe(ptr %_8, ptr %_8)
          to label %bb2 unwind label %cleanup, !dbg !447

bb7:                                              ; preds = %cleanup
  %11 = load i8, ptr %_7, align 1, !dbg !448, !range !449, !noundef !23
  %12 = trunc i8 %11 to i1, !dbg !448
  br i1 %12, label %bb6, label %bb5, !dbg !448

cleanup:                                          ; preds = %bb3, %bb2, %"_ZN5alloc5boxed12Box$LT$T$GT$3new17hffa041f56fb268f5E.exit"
  %13 = landingpad { ptr, i32 }
          cleanup
  %14 = extractvalue { ptr, i32 } %13, 0
  %15 = extractvalue { ptr, i32 } %13, 1
  %16 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 0
  store ptr %14, ptr %16, align 8
  %17 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1
  store i32 %15, ptr %17, align 8
  br label %bb7

bb2:                                              ; preds = %"_ZN5alloc5boxed12Box$LT$T$GT$3new17hffa041f56fb268f5E.exit"
  store i8 0, ptr %_7, align 1, !dbg !450
  %_6 = load ptr, ptr %x, align 8, !dbg !450, !nonnull !23, !align !421, !noundef !23
  %18 = invoke align 1 ptr @_ZN4core4hint9black_box17hc721cc2e45c6bae7E(ptr align 1 %_6)
          to label %bb3 unwind label %cleanup, !dbg !451

bb3:                                              ; preds = %bb2
  store ptr %18, ptr %_5, align 8, !dbg !451
  invoke void @"_ZN4core3ptr48drop_in_place$LT$alloc..boxed..Box$LT$u8$GT$$GT$17h8fb58a9a43128244E"(ptr align 8 %_5)
          to label %bb4 unwind label %cleanup, !dbg !452

bb4:                                              ; preds = %bb3
  store i8 0, ptr %_7, align 1, !dbg !448
  ret void, !dbg !453

bb5:                                              ; preds = %bb6, %bb7
  %19 = load ptr, ptr %1, align 8, !dbg !454, !noundef !23
  %20 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1, !dbg !454
  %21 = load i32, ptr %20, align 8, !dbg !454, !noundef !23
  %22 = insertvalue { ptr, i32 } poison, ptr %19, 0, !dbg !454
  %23 = insertvalue { ptr, i32 } %22, i32 %21, 1, !dbg !454
  resume { ptr, i32 } %23, !dbg !454

bb6:                                              ; preds = %bb7
  invoke void @"_ZN4core3ptr48drop_in_place$LT$alloc..boxed..Box$LT$u8$GT$$GT$17h8fb58a9a43128244E"(ptr align 8 %x) #5
          to label %bb5 unwind label %terminate, !dbg !448

terminate:                                        ; preds = %bb6
  %24 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %25 = extractvalue { ptr, i32 } %24, 0
  %26 = extractvalue { ptr, i32 } %24, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #6, !dbg !454
  unreachable, !dbg !454
}

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local ptr @_ZN5alloc5alloc15exchange_malloc_rusty(i64, i64) unnamed_addr #0

; Function Attrs: noinline nounwind uwtable
define dso_local void @d3_observe(ptr nocapture noundef %0, ptr noundef %1) #4 !dbg !455 {
  call void @llvm.dbg.value(metadata ptr %0, metadata !460, metadata !DIExpression()), !dbg !461
  call void @llvm.dbg.value(metadata ptr %1, metadata !462, metadata !DIExpression()), !dbg !461
  ret void, !dbg !463
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.value(metadata, metadata, metadata) #1

attributes #0 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { cold noinline noreturn nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #4 = { noinline nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { noinline }
attributes #6 = { noinline noreturn nounwind }

!llvm.ident = !{!24, !25}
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
!27 = !DIFile(filename: "src/main.rs/@/2etpc5yfxn8w7frg", directory: "/tmp/project")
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
!101 = !DIFile(filename: "/tmp/project/src/evidence.c", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "f44a8b3bf7e28e8f9ef9309ba44c288b")
!102 = !{i32 8, !"PIC Level", i32 2}
!103 = !{i32 7, !"PIE Level", i32 2}
!104 = !{i32 2, !"RtLibUseGOT", i32 1}
!105 = !{i32 7, !"Dwarf Version", i32 5}
!106 = !{i32 2, !"Debug Info Version", i32 3}
!107 = !{i32 1, !"wchar_size", i32 4}
!108 = !{i32 7, !"uwtable", i32 2}
!109 = !{i32 7, !"frame-pointer", i32 2}
!110 = distinct !DISubprogram(name: "drop_in_place<alloc::boxed::Box<u8, alloc::alloc::Global>>", linkageName: "_ZN4core3ptr48drop_in_place$LT$alloc..boxed..Box$LT$u8$GT$$GT$17h8fb58a9a43128244E", scope: !31, file: !111, line: 497, type: !112, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !119, retainedNodes: !117)
!111 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "dfdd5a2e45dc68ca91fd8b633881a6d6")
!112 = !DISubroutineType(types: !113)
!113 = !{null, !114}
!114 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::boxed::Box<u8, alloc::alloc::Global>", baseType: !115, size: 64, align: 64, dwarfAddressSpace: 0)
!115 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "alloc::boxed::Box<u8, alloc::alloc::Global>", baseType: !116, size: 64, align: 64, dwarfAddressSpace: 0)
!116 = !DIBasicType(name: "u8", size: 8, encoding: DW_ATE_unsigned)
!117 = !{!118}
!118 = !DILocalVariable(arg: 1, scope: !110, file: !111, line: 497, type: !114)
!119 = !{!120}
!120 = !DITemplateTypeParameter(name: "T", type: !115)
!121 = !DILocation(line: 497, column: 1, scope: !110)
!122 = distinct !DISubprogram(name: "drop<u8, alloc::alloc::Global>", linkageName: "_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h0c855d30e749f175E", scope: !124, file: !123, line: 1227, type: !127, scopeLine: 1227, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !159, retainedNodes: !130)
!123 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/boxed.rs", directory: "", checksumkind: CSK_MD5, checksum: "220b829ed773aa995e7e1275cc5f1b0b")
!124 = !DINamespace(name: "{impl#8}", scope: !125)
!125 = !DINamespace(name: "boxed", scope: !126)
!126 = !DINamespace(name: "alloc", scope: null)
!127 = !DISubroutineType(types: !128)
!128 = !{null, !129}
!129 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::boxed::Box<u8, alloc::alloc::Global>", baseType: !115, size: 64, align: 64, dwarfAddressSpace: 0)
!130 = !{!131, !132, !148}
!131 = !DILocalVariable(name: "self", arg: 1, scope: !122, file: !123, line: 1227, type: !129)
!132 = !DILocalVariable(name: "ptr", scope: !133, file: !123, line: 1230, type: !134, align: 8)
!133 = distinct !DILexicalBlock(scope: !122, file: !123, line: 1230, column: 9)
!134 = !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<u8>", scope: !135, file: !2, size: 64, align: 64, elements: !136, templateParams: !143, identifier: "9f4a21bc1f200edf4d7a824b1100c8dd")
!135 = !DINamespace(name: "unique", scope: !31)
!136 = !{!137, !145}
!137 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !134, file: !2, baseType: !138, size: 64, align: 64)
!138 = !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<u8>", scope: !139, file: !2, size: 64, align: 64, elements: !140, templateParams: !143, identifier: "90e58bc23055dca9c3925004006e86")
!139 = !DINamespace(name: "non_null", scope: !31)
!140 = !{!141}
!141 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !138, file: !2, baseType: !142, size: 64, align: 64)
!142 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const u8", baseType: !116, size: 64, align: 64, dwarfAddressSpace: 0)
!143 = !{!144}
!144 = !DITemplateTypeParameter(name: "T", type: !116)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !134, file: !2, baseType: !146, align: 8)
!146 = !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<u8>", scope: !147, file: !2, align: 8, elements: !23, templateParams: !143, identifier: "74c925ef05305f202bb19a00dc87a715")
!147 = !DINamespace(name: "marker", scope: !32)
!148 = !DILocalVariable(name: "layout", scope: !149, file: !123, line: 1233, type: !150, align: 8)
!149 = distinct !DILexicalBlock(scope: !133, file: !123, line: 1233, column: 13)
!150 = !DICompositeType(tag: DW_TAG_structure_type, name: "Layout", scope: !151, file: !2, size: 128, align: 64, elements: !153, templateParams: !23, identifier: "e572e2d8e4a66b3b4c62801a14a42022")
!151 = !DINamespace(name: "layout", scope: !152)
!152 = !DINamespace(name: "alloc", scope: !32)
!153 = !{!154, !155}
!154 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !150, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!155 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !150, file: !2, baseType: !156, size: 64, align: 64)
!156 = !DICompositeType(tag: DW_TAG_structure_type, name: "Alignment", scope: !30, file: !2, size: 64, align: 64, elements: !157, templateParams: !23, identifier: "53e7465057f5059f4d4815ecaef0aed4")
!157 = !{!158}
!158 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !156, file: !2, baseType: !29, size: 64, align: 64)
!159 = !{!144, !160}
!160 = !DITemplateTypeParameter(name: "A", type: !161)
!161 = !DICompositeType(tag: DW_TAG_structure_type, name: "Global", scope: !162, file: !2, align: 8, elements: !23, identifier: "88df75db01bbb9c13c65e01a4721ecc")
!162 = !DINamespace(name: "alloc", scope: !126)
!163 = !DILocation(line: 1227, column: 13, scope: !122)
!164 = !DILocation(line: 1233, column: 17, scope: !149)
!165 = !DILocalVariable(name: "self", arg: 1, scope: !166, file: !167, line: 128, type: !173)
!166 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hf5511521293224f4E", scope: !150, file: !167, line: 128, type: !168, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !23, declaration: !171, retainedNodes: !172)
!167 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/alloc/layout.rs", directory: "", checksumkind: CSK_MD5, checksum: "d613bdab018a93b8c272cd9c9695c075")
!168 = !DISubroutineType(types: !169)
!169 = !{!9, !170}
!170 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::alloc::layout::Layout", baseType: !150, size: 64, align: 64, dwarfAddressSpace: 0)
!171 = !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hf5511521293224f4E", scope: !150, file: !167, line: 128, type: !168, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!172 = !{!165}
!173 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::alloc::layout::Layout", baseType: !150, size: 64, align: 64, dwarfAddressSpace: 0)
!174 = !DILocation(line: 128, column: 23, scope: !166, inlinedAt: !175)
!175 = !DILocation(line: 1234, column: 23, scope: !149)
!176 = !DILocalVariable(name: "self", arg: 1, scope: !177, file: !178, line: 325, type: !138)
!177 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h4a7b2f4c58ee0105E", scope: !138, file: !178, line: 325, type: !179, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !143, declaration: !182, retainedNodes: !183)
!178 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/non_null.rs", directory: "", checksumkind: CSK_MD5, checksum: "40b742b4ed978e8adca19e7a6eff23dc")
!179 = !DISubroutineType(types: !180)
!180 = !{!181, !138}
!181 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut u8", baseType: !116, size: 64, align: 64, dwarfAddressSpace: 0)
!182 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h4a7b2f4c58ee0105E", scope: !138, file: !178, line: 325, type: !179, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !143)
!183 = !{!176}
!184 = !DILocation(line: 325, column: 25, scope: !177, inlinedAt: !185)
!185 = !DILocation(line: 142, column: 60, scope: !186, inlinedAt: !195)
!186 = distinct !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17hcc61a6444e9d51c6E", scope: !134, file: !187, line: 139, type: !188, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !191, declaration: !190, retainedNodes: !193)
!187 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/unique.rs", directory: "", checksumkind: CSK_MD5, checksum: "b03d94b280bcfecff8d78a47d618956e")
!188 = !DISubroutineType(types: !189)
!189 = !{!134, !134}
!190 = !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17hcc61a6444e9d51c6E", scope: !134, file: !187, line: 139, type: !188, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !191)
!191 = !{!144, !192}
!192 = !DITemplateTypeParameter(name: "U", type: !116)
!193 = !{!194}
!194 = !DILocalVariable(name: "self", scope: !186, file: !187, line: 139, type: !134, align: 8)
!195 = !DILocation(line: 1235, column: 50, scope: !149)
!196 = !DILocalVariable(name: "unique", scope: !197, file: !178, line: 796, type: !134, align: 8)
!197 = distinct !DISubprogram(name: "from<u8>", linkageName: "_ZN119_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..unique..Unique$LT$T$GT$$GT$$GT$4from17haf734f7b1233e7d6E", scope: !198, file: !178, line: 796, type: !199, scopeLine: 796, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !143, retainedNodes: !201)
!198 = !DINamespace(name: "{impl#16}", scope: !139)
!199 = !DISubroutineType(types: !200)
!200 = !{!138, !134}
!201 = !{!196}
!202 = !DILocation(line: 796, column: 13, scope: !197, inlinedAt: !203)
!203 = !DILocation(line: 1235, column: 35, scope: !149)
!204 = !DILocalVariable(name: "self", scope: !205, file: !187, line: 106, type: !134, align: 8)
!205 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h310c7ce514cb52d4E", scope: !134, file: !187, line: 106, type: !206, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !143, declaration: !208, retainedNodes: !209)
!206 = !DISubroutineType(types: !207)
!207 = !{!181, !134}
!208 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h310c7ce514cb52d4E", scope: !134, file: !187, line: 106, type: !206, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !143)
!209 = !{!204}
!210 = !DILocation(line: 106, column: 25, scope: !205, inlinedAt: !211)
!211 = !DILocation(line: 799, column: 48, scope: !197, inlinedAt: !203)
!212 = !DILocalVariable(name: "self", arg: 1, scope: !213, file: !178, line: 325, type: !138)
!213 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h4a7b2f4c58ee0105E", scope: !138, file: !178, line: 325, type: !179, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !143, declaration: !182, retainedNodes: !214)
!214 = !{!212}
!215 = !DILocation(line: 325, column: 25, scope: !213, inlinedAt: !216)
!216 = !DILocation(line: 107, column: 22, scope: !205, inlinedAt: !211)
!217 = !DILocation(line: 1230, column: 13, scope: !133)
!218 = !DILocalVariable(name: "self", scope: !219, file: !187, line: 106, type: !134, align: 8)
!219 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h310c7ce514cb52d4E", scope: !134, file: !187, line: 106, type: !206, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !143, declaration: !208, retainedNodes: !220)
!220 = !{!218}
!221 = !DILocation(line: 106, column: 25, scope: !219, inlinedAt: !222)
!222 = !DILocation(line: 1233, column: 52, scope: !133)
!223 = !DILocation(line: 139, column: 26, scope: !186, inlinedAt: !195)
!224 = !DILocation(line: 1230, column: 19, scope: !122)
!225 = !DILocalVariable(name: "self", arg: 1, scope: !226, file: !178, line: 325, type: !138)
!226 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h4a7b2f4c58ee0105E", scope: !138, file: !178, line: 325, type: !179, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !143, declaration: !182, retainedNodes: !227)
!227 = !{!225}
!228 = !DILocation(line: 325, column: 25, scope: !226, inlinedAt: !229)
!229 = !DILocation(line: 107, column: 22, scope: !219, inlinedAt: !222)
!230 = !DILocalVariable(name: "self", arg: 1, scope: !231, file: !178, line: 448, type: !138)
!231 = distinct !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17hb732ff8878c2bf72E", scope: !138, file: !178, line: 448, type: !232, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !191, declaration: !234, retainedNodes: !235)
!232 = !DISubroutineType(types: !233)
!233 = !{!138, !138}
!234 = !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17hb732ff8878c2bf72E", scope: !138, file: !178, line: 448, type: !232, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !191)
!235 = !{!230}
!236 = !DILocation(line: 448, column: 26, scope: !231, inlinedAt: !237)
!237 = !DILocation(line: 142, column: 53, scope: !186, inlinedAt: !195)
!238 = !DILocalVariable(name: "self", arg: 1, scope: !239, file: !178, line: 325, type: !138)
!239 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h4a7b2f4c58ee0105E", scope: !138, file: !178, line: 325, type: !179, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !143, declaration: !182, retainedNodes: !240)
!240 = !{!238}
!241 = !DILocation(line: 325, column: 25, scope: !239, inlinedAt: !242)
!242 = !DILocation(line: 450, column: 46, scope: !231, inlinedAt: !237)
!243 = !DILocation(line: 1233, column: 48, scope: !133)
!244 = !DILocalVariable(name: "t", arg: 1, scope: !245, file: !167, line: 197, type: !142)
!245 = distinct !DISubprogram(name: "for_value_raw<u8>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17hc4f28bdfb8f7d93cE", scope: !150, file: !167, line: 197, type: !246, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !143, declaration: !248, retainedNodes: !249)
!246 = !DISubroutineType(types: !247)
!247 = !{!150, !142}
!248 = !DISubprogram(name: "for_value_raw<u8>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17hc4f28bdfb8f7d93cE", scope: !150, file: !167, line: 197, type: !246, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !143)
!249 = !{!244, !250, !252}
!250 = !DILocalVariable(name: "size", scope: !251, file: !167, line: 199, type: !9, align: 8)
!251 = distinct !DILexicalBlock(scope: !245, file: !167, line: 199, column: 9)
!252 = !DILocalVariable(name: "align", scope: !251, file: !167, line: 199, type: !9, align: 8)
!253 = !DILocation(line: 197, column: 50, scope: !245, inlinedAt: !254)
!254 = !DILocation(line: 1233, column: 26, scope: !133)
!255 = !DILocalVariable(name: "val", arg: 1, scope: !256, file: !257, line: 392, type: !142)
!256 = distinct !DISubprogram(name: "size_of_val_raw<u8>", linkageName: "_ZN4core3mem15size_of_val_raw17h8ee20b874def8fe3E", scope: !258, file: !257, line: 392, type: !259, scopeLine: 392, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !143, retainedNodes: !261)
!257 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "649b5410b75659e664abe347c740dcc3")
!258 = !DINamespace(name: "mem", scope: !32)
!259 = !DISubroutineType(types: !260)
!260 = !{!9, !142}
!261 = !{!255}
!262 = !DILocation(line: 392, column: 48, scope: !256, inlinedAt: !263)
!263 = !DILocation(line: 199, column: 39, scope: !245, inlinedAt: !254)
!264 = !DILocalVariable(name: "val", arg: 1, scope: !265, file: !257, line: 534, type: !142)
!265 = distinct !DISubprogram(name: "align_of_val_raw<u8>", linkageName: "_ZN4core3mem16align_of_val_raw17h697bbfe059241272E", scope: !258, file: !257, line: 534, type: !259, scopeLine: 534, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !143, retainedNodes: !266)
!266 = !{!264}
!267 = !DILocation(line: 534, column: 49, scope: !265, inlinedAt: !268)
!268 = !DILocation(line: 199, column: 64, scope: !245, inlinedAt: !254)
!269 = !DILocation(line: 394, column: 14, scope: !256, inlinedAt: !263)
!270 = !DILocation(line: 536, column: 14, scope: !265, inlinedAt: !268)
!271 = !DILocation(line: 199, column: 38, scope: !245, inlinedAt: !254)
!272 = !DILocation(line: 199, column: 14, scope: !251, inlinedAt: !254)
!273 = !DILocalVariable(name: "size", arg: 1, scope: !274, file: !167, line: 118, type: !9)
!274 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h7643cd089fc56bc6E", scope: !150, file: !167, line: 118, type: !275, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !23, declaration: !277, retainedNodes: !278)
!275 = !DISubroutineType(types: !276)
!276 = !{!150, !9, !9}
!277 = !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h7643cd089fc56bc6E", scope: !150, file: !167, line: 118, type: !275, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!278 = !{!273, !279}
!279 = !DILocalVariable(name: "align", arg: 2, scope: !274, file: !167, line: 118, type: !9)
!280 = !DILocation(line: 118, column: 51, scope: !274, inlinedAt: !281)
!281 = !DILocation(line: 201, column: 18, scope: !251, inlinedAt: !254)
!282 = !DILocation(line: 199, column: 20, scope: !251, inlinedAt: !254)
!283 = !DILocation(line: 118, column: 64, scope: !274, inlinedAt: !281)
!284 = !DILocalVariable(name: "align", arg: 1, scope: !285, file: !286, line: 77, type: !9)
!285 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h6b04e64314b760edE", scope: !156, file: !286, line: 77, type: !287, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !23, declaration: !289, retainedNodes: !290)
!286 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/alignment.rs", directory: "", checksumkind: CSK_MD5, checksum: "09998dabf99f2d06bc79b524351f25b6")
!287 = !DISubroutineType(types: !288)
!288 = !{!156, !9}
!289 = !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h6b04e64314b760edE", scope: !156, file: !286, line: 77, type: !287, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!290 = !{!284}
!291 = !DILocation(line: 77, column: 39, scope: !285, inlinedAt: !292)
!292 = !DILocation(line: 120, column: 40, scope: !274, inlinedAt: !281)
!293 = !DILocalVariable(name: "align", arg: 1, scope: !294, file: !286, line: 80, type: !9)
!294 = !DILexicalBlockFile(scope: !295, file: !286, discriminator: 0)
!295 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !297, file: !296, line: 2507, type: !299, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !23, retainedNodes: !301)
!296 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/intrinsics.rs", directory: "", checksumkind: CSK_MD5, checksum: "7539ce1ad5cc4da50c7ebea7f944cff0")
!297 = !DINamespace(name: "new_unchecked", scope: !298)
!298 = !DINamespace(name: "{impl#0}", scope: !30)
!299 = !DISubroutineType(types: !300)
!300 = !{null, !9}
!301 = !{!293}
!302 = !DILocation(line: 80, column: 13, scope: !294, inlinedAt: !303)
!303 = !DILocation(line: 2519, column: 13, scope: !304, inlinedAt: !292)
!304 = !DILexicalBlockFile(scope: !285, file: !296, discriminator: 0)
!305 = !DILocalVariable(name: "self", arg: 1, scope: !306, file: !307, line: 1267, type: !9)
!306 = !DILexicalBlockFile(scope: !308, file: !307, discriminator: 0)
!307 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "485b7f1260dde1d93a4b675baf0b06e5")
!308 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !310, file: !309, line: 2169, type: !312, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !23, retainedNodes: !315)
!309 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/uint_macros.rs", directory: "", checksumkind: CSK_MD5, checksum: "9f9a8c2611080e433b531f707b01187e")
!310 = !DINamespace(name: "{impl#11}", scope: !311)
!311 = !DINamespace(name: "num", scope: !32)
!312 = !DISubroutineType(types: !313)
!313 = !{!314, !9}
!314 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!315 = !{!305}
!316 = !DILocation(line: 1267, column: 5, scope: !306, inlinedAt: !317)
!317 = !DILocation(line: 82, column: 41, scope: !294, inlinedAt: !303)
!318 = !DILocalVariable(name: "self", arg: 1, scope: !319, file: !307, line: 1267, type: !9)
!319 = !DILexicalBlockFile(scope: !320, file: !307, discriminator: 0)
!320 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !310, file: !309, line: 106, type: !321, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !23, retainedNodes: !324)
!321 = !DISubroutineType(types: !322)
!322 = !{!323, !9}
!323 = !DIBasicType(name: "u32", size: 32, encoding: DW_ATE_unsigned)
!324 = !{!318}
!325 = !DILocation(line: 1267, column: 5, scope: !319, inlinedAt: !326)
!326 = !DILocation(line: 2170, column: 18, scope: !308, inlinedAt: !317)
!327 = !DILocation(line: 120, column: 18, scope: !274, inlinedAt: !281)
!328 = !DILocation(line: 129, column: 9, scope: !166, inlinedAt: !175)
!329 = !DILocation(line: 1234, column: 16, scope: !149)
!330 = !DILocation(line: 1234, column: 13, scope: !149)
!331 = !DILocation(line: 450, column: 41, scope: !231, inlinedAt: !237)
!332 = !DILocalVariable(name: "ptr", arg: 1, scope: !333, file: !178, line: 197, type: !181)
!333 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h0722ac6f5ff74f3aE", scope: !138, file: !178, line: 197, type: !334, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !143, declaration: !336, retainedNodes: !337)
!334 = !DISubroutineType(types: !335)
!335 = !{!138, !181}
!336 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h0722ac6f5ff74f3aE", scope: !138, file: !178, line: 197, type: !334, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !143)
!337 = !{!332}
!338 = !DILocation(line: 197, column: 39, scope: !333, inlinedAt: !339)
!339 = !DILocation(line: 450, column: 18, scope: !231, inlinedAt: !237)
!340 = !DILocalVariable(name: "ptr", arg: 1, scope: !341, file: !178, line: 200, type: !181)
!341 = !DILexicalBlockFile(scope: !342, file: !178, discriminator: 0)
!342 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h1ee8725edfb75d87E", scope: !343, file: !296, line: 2507, type: !345, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !143, retainedNodes: !347)
!343 = !DINamespace(name: "new_unchecked", scope: !344)
!344 = !DINamespace(name: "{impl#3}", scope: !139)
!345 = !DISubroutineType(types: !346)
!346 = !{null, !181}
!347 = !{!340}
!348 = !DILocation(line: 200, column: 13, scope: !341, inlinedAt: !349)
!349 = !DILocation(line: 2519, column: 13, scope: !350, inlinedAt: !339)
!350 = !DILexicalBlockFile(scope: !333, file: !296, discriminator: 0)
!351 = !DILocalVariable(name: "self", arg: 1, scope: !352, file: !353, line: 34, type: !181)
!352 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h8bc72900b101b290E", scope: !354, file: !353, line: 34, type: !356, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !143, retainedNodes: !358)
!353 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mut_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "eda7c59918c57fd8d0dc6c8dafe7fdbe")
!354 = !DINamespace(name: "{impl#0}", scope: !355)
!355 = !DINamespace(name: "mut_ptr", scope: !31)
!356 = !DISubroutineType(types: !357)
!357 = !{!314, !181}
!358 = !{!351}
!359 = !DILocation(line: 34, column: 26, scope: !352, inlinedAt: !360)
!360 = !DILocation(line: 200, column: 138, scope: !341, inlinedAt: !349)
!361 = !DILocation(line: 201, column: 13, scope: !333, inlinedAt: !339)
!362 = !DILocation(line: 326, column: 9, scope: !177, inlinedAt: !185)
!363 = !DILocalVariable(name: "ptr", arg: 1, scope: !364, file: !187, line: 88, type: !181)
!364 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h33ac084ee5649b8dE", scope: !134, file: !187, line: 88, type: !365, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !143, declaration: !367, retainedNodes: !368)
!365 = !DISubroutineType(types: !366)
!366 = !{!134, !181}
!367 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h33ac084ee5649b8dE", scope: !134, file: !187, line: 88, type: !365, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !143)
!368 = !{!363}
!369 = !DILocation(line: 88, column: 39, scope: !364, inlinedAt: !370)
!370 = !DILocation(line: 142, column: 18, scope: !186, inlinedAt: !195)
!371 = !DILocalVariable(name: "ptr", arg: 1, scope: !372, file: !178, line: 197, type: !181)
!372 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h0722ac6f5ff74f3aE", scope: !138, file: !178, line: 197, type: !334, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !143, declaration: !336, retainedNodes: !373)
!373 = !{!371}
!374 = !DILocation(line: 197, column: 39, scope: !372, inlinedAt: !375)
!375 = !DILocation(line: 90, column: 36, scope: !364, inlinedAt: !370)
!376 = !DILocalVariable(name: "ptr", arg: 1, scope: !377, file: !178, line: 200, type: !181)
!377 = !DILexicalBlockFile(scope: !378, file: !178, discriminator: 0)
!378 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h1ee8725edfb75d87E", scope: !343, file: !296, line: 2507, type: !345, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !143, retainedNodes: !379)
!379 = !{!376}
!380 = !DILocation(line: 200, column: 13, scope: !377, inlinedAt: !381)
!381 = !DILocation(line: 2519, column: 13, scope: !382, inlinedAt: !375)
!382 = !DILexicalBlockFile(scope: !372, file: !296, discriminator: 0)
!383 = !DILocalVariable(name: "self", arg: 1, scope: !384, file: !353, line: 34, type: !181)
!384 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h8bc72900b101b290E", scope: !354, file: !353, line: 34, type: !356, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !143, retainedNodes: !385)
!385 = !{!383}
!386 = !DILocation(line: 34, column: 26, scope: !384, inlinedAt: !387)
!387 = !DILocation(line: 200, column: 138, scope: !377, inlinedAt: !381)
!388 = !DILocation(line: 201, column: 13, scope: !372, inlinedAt: !375)
!389 = !DILocation(line: 326, column: 9, scope: !213, inlinedAt: !216)
!390 = !DILocalVariable(name: "ptr", arg: 1, scope: !391, file: !178, line: 197, type: !181)
!391 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h0722ac6f5ff74f3aE", scope: !138, file: !178, line: 197, type: !334, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !143, declaration: !336, retainedNodes: !392)
!392 = !{!390}
!393 = !DILocation(line: 197, column: 39, scope: !391, inlinedAt: !394)
!394 = !DILocation(line: 799, column: 18, scope: !197, inlinedAt: !203)
!395 = !DILocalVariable(name: "ptr", arg: 1, scope: !396, file: !178, line: 200, type: !181)
!396 = !DILexicalBlockFile(scope: !397, file: !178, discriminator: 0)
!397 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h1ee8725edfb75d87E", scope: !343, file: !296, line: 2507, type: !345, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !143, retainedNodes: !398)
!398 = !{!395}
!399 = !DILocation(line: 200, column: 13, scope: !396, inlinedAt: !400)
!400 = !DILocation(line: 2519, column: 13, scope: !401, inlinedAt: !394)
!401 = !DILexicalBlockFile(scope: !391, file: !296, discriminator: 0)
!402 = !DILocalVariable(name: "self", arg: 1, scope: !403, file: !353, line: 34, type: !181)
!403 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h8bc72900b101b290E", scope: !354, file: !353, line: 34, type: !356, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !143, retainedNodes: !404)
!404 = !{!402}
!405 = !DILocation(line: 34, column: 26, scope: !403, inlinedAt: !406)
!406 = !DILocation(line: 200, column: 138, scope: !396, inlinedAt: !400)
!407 = !DILocation(line: 201, column: 13, scope: !391, inlinedAt: !394)
!408 = !DILocation(line: 1235, column: 17, scope: !149)
!409 = !{i64 1, i64 -9223372036854775807}
!410 = !DILocation(line: 1238, column: 6, scope: !122)
!411 = distinct !DISubprogram(name: "black_box<alloc::boxed::Box<u8, alloc::alloc::Global>>", linkageName: "_ZN4core4hint9black_box17hc721cc2e45c6bae7E", scope: !413, file: !412, line: 292, type: !414, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !119, retainedNodes: !416)
!412 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/hint.rs", directory: "", checksumkind: CSK_MD5, checksum: "abfb30215b829e2044a72c49db9551bc")
!413 = !DINamespace(name: "hint", scope: !32)
!414 = !DISubroutineType(types: !415)
!415 = !{!115, !115}
!416 = !{!417}
!417 = !DILocalVariable(name: "dummy", arg: 1, scope: !411, file: !412, line: 292, type: !115)
!418 = !DILocation(line: 292, column: 27, scope: !411)
!419 = !DILocation(line: 293, column: 5, scope: !411)
!420 = !{i32 903942}
!421 = !{i64 1}
!422 = !DILocation(line: 294, column: 2, scope: !411)
!423 = distinct !DISubprogram(name: "main", linkageName: "_ZN32b67_represented_body_suppression4main17h450e0ef39b3d50a1E", scope: !425, file: !424, line: 3, type: !21, scopeLine: 3, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !26, templateParams: !23, retainedNodes: !426)
!424 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "d77e5cfc808467cc981a9dfece85a5f4")
!425 = !DINamespace(name: "b67_represented_body_suppression", scope: null)
!426 = !{!427, !429}
!427 = !DILocalVariable(name: "x", scope: !428, file: !424, line: 3, type: !115, align: 8)
!428 = distinct !DILexicalBlock(scope: !423, file: !424, line: 3, column: 13)
!429 = !DILocalVariable(name: "p", scope: !430, file: !424, line: 3, type: !181, align: 8)
!430 = distinct !DILexicalBlock(scope: !428, file: !424, line: 3, column: 41)
!431 = !DILocation(line: 3, column: 17, scope: !428)
!432 = !DILocation(line: 3, column: 17, scope: !423)
!433 = !DILocation(line: 3, column: 25, scope: !423)
!434 = !DILocalVariable(name: "x", arg: 1, scope: !435, file: !123, line: 215, type: !116)
!435 = distinct !DISubprogram(name: "new<u8>", linkageName: "_ZN5alloc5boxed12Box$LT$T$GT$3new17hffa041f56fb268f5E", scope: !436, file: !123, line: 215, type: !437, scopeLine: 215, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !143, retainedNodes: !439)
!436 = !DINamespace(name: "{impl#0}", scope: !125)
!437 = !DISubroutineType(types: !438)
!438 = !{!115, !116}
!439 = !{!434}
!440 = !DILocation(line: 215, column: 16, scope: !435, inlinedAt: !441)
!441 = distinct !DILocation(line: 3, column: 25, scope: !423)
!442 = !DILocation(line: 217, column: 9, scope: !435, inlinedAt: !441)
!443 = !DILocation(line: 215, column: 5, scope: !435, inlinedAt: !441)
!444 = !DILocation(line: 217, column: 18, scope: !435, inlinedAt: !441)
!445 = !DILocation(line: 3, column: 49, scope: !428)
!446 = !DILocation(line: 3, column: 45, scope: !430)
!447 = !DILocation(line: 4, column: 10, scope: !430)
!448 = !DILocation(line: 4, column: 55, scope: !423)
!449 = !{i8 0, i8 2}
!450 = !DILocation(line: 4, column: 51, scope: !430)
!451 = !DILocation(line: 4, column: 30, scope: !430)
!452 = !DILocation(line: 4, column: 53, scope: !430)
!453 = !DILocation(line: 4, column: 56, scope: !423)
!454 = !DILocation(line: 3, column: 1, scope: !423)
!455 = distinct !DISubprogram(name: "d3_observe", scope: !456, file: !456, line: 1, type: !457, scopeLine: 1, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !23)
!456 = !DIFile(filename: "src/evidence.c", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "f44a8b3bf7e28e8f9ef9309ba44c288b")
!457 = !DISubroutineType(types: !458)
!458 = !{null, !459, !459}
!459 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!460 = !DILocalVariable(name: "first", arg: 1, scope: !455, file: !456, line: 1, type: !459)
!461 = !DILocation(line: 0, scope: !455)
!462 = !DILocalVariable(name: "second", arg: 2, scope: !455, file: !456, line: 1, type: !459)
!463 = !DILocation(line: 1, column: 99, scope: !455)
