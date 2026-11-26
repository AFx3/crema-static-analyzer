; ModuleID = 'rusty-main-module'
source_filename = "rusty-main-module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::marker::PhantomData<u8>" = type {}

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hea4615e2fd1c08e8E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h68a8b2c4457d3761E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h882d5dc2facc2207E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h882d5dc2facc2207E" }>, align 8, !dbg !0
@alloc_38a9d1c1fccd92e612dd2762da060982 = private unnamed_addr constant <{}> zeroinitializer, align 1
@__rust_no_alloc_shim_is_unstable = external global i8
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hea4615e2fd1c08e8E"(ptr align 8) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h68a8b2c4457d3761E"(ptr) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h882d5dc2facc2207E"(ptr align 8) unnamed_addr #0

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr48drop_in_place$LT$alloc..boxed..Box$LT$u8$GT$$GT$17h552a0150b1215bd9E"(ptr align 8 %_1) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !104 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !112, metadata !DIExpression()), !dbg !115
  %_6 = load ptr, ptr %_1, align 8, !dbg !115, !noundef !23
  br label %bb3, !dbg !115

bb3:                                              ; preds = %start
  call void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h97c084e07fd9c3d8E"(ptr align 8 %_1), !dbg !115
  ret void, !dbg !115

bb4:                                              ; No predecessors!
  invoke void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h97c084e07fd9c3d8E"(ptr align 8 %_1) #4
          to label %bb1 unwind label %terminate, !dbg !115

terminate:                                        ; preds = %bb4
  %1 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %2 = extractvalue { ptr, i32 } %1, 0
  %3 = extractvalue { ptr, i32 } %1, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #5, !dbg !115
  unreachable, !dbg !115

bb1:                                              ; preds = %bb4
  %4 = load ptr, ptr %0, align 8, !dbg !115, !noundef !23
  %5 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !115
  %6 = load i32, ptr %5, align 8, !dbg !115, !noundef !23
  %7 = insertvalue { ptr, i32 } poison, ptr %4, 0, !dbg !115
  %8 = insertvalue { ptr, i32 } %7, i32 %6, 1, !dbg !115
  resume { ptr, i32 } %8, !dbg !115
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h97c084e07fd9c3d8E"(ptr align 8 %self) unnamed_addr #0 !dbg !116 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !125, metadata !DIExpression()), !dbg !157
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !142, metadata !DIExpression()), !dbg !158
  store ptr %layout, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !159, metadata !DIExpression()), !dbg !168
  call void @llvm.dbg.declare(metadata ptr %self1, metadata !170, metadata !DIExpression()), !dbg !178
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !190, metadata !DIExpression()), !dbg !196
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !198, metadata !DIExpression()), !dbg !204
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !206, metadata !DIExpression()), !dbg !209
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !198, metadata !DIExpression()), !dbg !204
  call void @llvm.dbg.declare(metadata ptr %unique.dbg.spill, metadata !190, metadata !DIExpression()), !dbg !196
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !126, metadata !DIExpression()), !dbg !211
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !212, metadata !DIExpression()), !dbg !215
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !188, metadata !DIExpression()), !dbg !217
  %ptr = load ptr, ptr %self, align 8, !dbg !218, !nonnull !23, !noundef !23
  store ptr %ptr, ptr %ptr.dbg.spill3, align 8, !dbg !218
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !126, metadata !DIExpression()), !dbg !211
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !212, metadata !DIExpression()), !dbg !215
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !219, metadata !DIExpression()), !dbg !222
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !188, metadata !DIExpression()), !dbg !217
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !224, metadata !DIExpression()), !dbg !230
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !232, metadata !DIExpression()), !dbg !235
  store ptr %ptr, ptr %t.dbg.spill, align 8, !dbg !237
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !238, metadata !DIExpression()), !dbg !247
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !249, metadata !DIExpression()), !dbg !256
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !258, metadata !DIExpression()), !dbg !261
  store i64 1, ptr %1, align 8, !dbg !263
  %_10 = load i64, ptr %1, align 8, !dbg !263, !noundef !23
  store i64 1, ptr %0, align 8, !dbg !264
  %_11 = load i64, ptr %0, align 8, !dbg !264, !noundef !23
  store i64 %_10, ptr %size.dbg.spill, align 8, !dbg !265
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !244, metadata !DIExpression()), !dbg !266
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !267, metadata !DIExpression()), !dbg !274
  store i64 %_11, ptr %align.dbg.spill, align 8, !dbg !265
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !246, metadata !DIExpression()), !dbg !276
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !273, metadata !DIExpression()), !dbg !277
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !278, metadata !DIExpression()), !dbg !285
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !287, metadata !DIExpression()), !dbg !296
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !299, metadata !DIExpression()), !dbg !310
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !312, metadata !DIExpression()), !dbg !319
  %2 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !321
  store i64 %_10, ptr %2, align 8, !dbg !321
  store i64 %_11, ptr %layout, align 8, !dbg !321
  %3 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !322
  %_5 = load i64, ptr %3, align 8, !dbg !322, !noundef !23
  %4 = icmp eq i64 %_5, 0, !dbg !323
  br i1 %4, label %bb3, label %bb1, !dbg !323

bb3:                                              ; preds = %start
  br label %bb4, !dbg !324

bb1:                                              ; preds = %start
  store ptr %ptr, ptr %ptr.dbg.spill4, align 8, !dbg !325
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !326, metadata !DIExpression()), !dbg !332
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !334, metadata !DIExpression()), !dbg !342
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !345, metadata !DIExpression()), !dbg !353
  store ptr %ptr, ptr %self1, align 8, !dbg !355
  %_22 = load ptr, ptr %self1, align 8, !dbg !356, !noundef !23
  store ptr %_22, ptr %ptr.dbg.spill5, align 8, !dbg !356
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !357, metadata !DIExpression()), !dbg !363
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !365, metadata !DIExpression()), !dbg !368
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !370, metadata !DIExpression()), !dbg !374
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !377, metadata !DIExpression()), !dbg !380
  store ptr %_22, ptr %unique, align 8, !dbg !382
  %_27 = load ptr, ptr %unique, align 8, !dbg !383, !noundef !23
  store ptr %_27, ptr %ptr.dbg.spill6, align 8, !dbg !383
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !384, metadata !DIExpression()), !dbg !387
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !389, metadata !DIExpression()), !dbg !393
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !396, metadata !DIExpression()), !dbg !399
  store ptr %_27, ptr %_8, align 8, !dbg !401
  %5 = load ptr, ptr %_8, align 8, !dbg !402, !nonnull !23, !noundef !23
  %6 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !402
  %7 = load i64, ptr %6, align 8, !dbg !402, !range !403, !noundef !23
  %8 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !402
  %9 = load i64, ptr %8, align 8, !dbg !402, !noundef !23
  call void @__global__dealloc_rusty(ptr align 1 %self, ptr %5, i64 %7, i64 %9), !dbg !402
  br label %bb4, !dbg !324

bb4:                                              ; preds = %bb1, %bb3
  ret void, !dbg !404
}

; Function Attrs: cold noinline noreturn nounwind nonlazybind uwtable
declare void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() unnamed_addr #3

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @__global__dealloc_rusty(ptr align 1, ptr, i64, i64) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
define internal align 1 ptr @_ZN4core4hint9black_box17hd004e9e15b108151E(ptr align 1 %dummy) unnamed_addr #0 !dbg !405 {
start:
  %0 = alloca ptr, align 8
  %dummy.dbg.spill = alloca ptr, align 8
  store ptr %dummy, ptr %dummy.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !411, metadata !DIExpression()), !dbg !412
  store ptr %dummy, ptr %0, align 8, !dbg !413
  call void asm sideeffect "", "r,~{memory}"(ptr %0), !dbg !413, !srcloc !414
  %_0 = load ptr, ptr %0, align 8, !dbg !413, !nonnull !23, !align !415, !noundef !23
  ret ptr %_0, !dbg !416
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN35b69_conjunction_unavailable_control4main17h9ff73fc1cc9851feE() unnamed_addr #2 personality ptr @rust_eh_personality !dbg !417 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %x.dbg.spill.i = alloca i8, align 1
  %1 = alloca { ptr, i32 }, align 8
  %p.dbg.spill = alloca ptr, align 8
  %_7 = alloca i8, align 1
  %_5 = alloca ptr, align 8
  %x = alloca ptr, align 8
  call void @llvm.dbg.declare(metadata ptr %x, metadata !421, metadata !DIExpression()), !dbg !425
  store i8 0, ptr %_7, align 1, !dbg !426
  store i8 1, ptr %_7, align 1, !dbg !427
  store i8 7, ptr %x.dbg.spill.i, align 1
  call void @llvm.dbg.declare(metadata ptr %x.dbg.spill.i, metadata !428, metadata !DIExpression()), !dbg !434
  %_4.i = invoke ptr @_ZN5alloc5alloc15exchange_malloc_rusty(i64 1, i64 1)
          to label %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h9273dd1afc784ffeE.exit" unwind label %cleanup.i, !dbg !436

cleanup.i:                                        ; preds = %start
  %2 = landingpad { ptr, i32 }
          cleanup
  %3 = extractvalue { ptr, i32 } %2, 0
  %4 = extractvalue { ptr, i32 } %2, 1
  store ptr %3, ptr %0, align 8
  %5 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1
  store i32 %4, ptr %5, align 8
  %6 = load ptr, ptr %0, align 8, !dbg !437, !noundef !23
  %7 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !437
  %8 = load i32, ptr %7, align 8, !dbg !437, !noundef !23
  %9 = insertvalue { ptr, i32 } poison, ptr %6, 0, !dbg !437
  %10 = insertvalue { ptr, i32 } %9, i32 %8, 1, !dbg !437
  resume { ptr, i32 } %10, !dbg !437

"_ZN5alloc5boxed12Box$LT$T$GT$3new17h9273dd1afc784ffeE.exit": ; preds = %start
  store i8 7, ptr %_4.i, align 1, !dbg !438
  store ptr %_4.i, ptr %x, align 8, !dbg !427
  %_8 = load ptr, ptr %x, align 8, !dbg !439, !noundef !23
  store ptr %_8, ptr %p.dbg.spill, align 8, !dbg !439
  call void @llvm.dbg.declare(metadata ptr %p.dbg.spill, metadata !423, metadata !DIExpression()), !dbg !440
  invoke void @d3_observe(ptr %_8, ptr %_8)
          to label %bb2 unwind label %cleanup, !dbg !441

bb7:                                              ; preds = %cleanup
  %11 = load i8, ptr %_7, align 1, !dbg !442, !range !443, !noundef !23
  %12 = trunc i8 %11 to i1, !dbg !442
  br i1 %12, label %bb6, label %bb5, !dbg !442

cleanup:                                          ; preds = %bb3, %bb2, %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h9273dd1afc784ffeE.exit"
  %13 = landingpad { ptr, i32 }
          cleanup
  %14 = extractvalue { ptr, i32 } %13, 0
  %15 = extractvalue { ptr, i32 } %13, 1
  %16 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 0
  store ptr %14, ptr %16, align 8
  %17 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1
  store i32 %15, ptr %17, align 8
  br label %bb7

bb2:                                              ; preds = %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h9273dd1afc784ffeE.exit"
  store i8 0, ptr %_7, align 1, !dbg !444
  %_6 = load ptr, ptr %x, align 8, !dbg !444, !nonnull !23, !align !415, !noundef !23
  %18 = invoke align 1 ptr @_ZN4core4hint9black_box17hd004e9e15b108151E(ptr align 1 %_6)
          to label %bb3 unwind label %cleanup, !dbg !445

bb3:                                              ; preds = %bb2
  store ptr %18, ptr %_5, align 8, !dbg !445
  invoke void @"_ZN4core3ptr48drop_in_place$LT$alloc..boxed..Box$LT$u8$GT$$GT$17h552a0150b1215bd9E"(ptr align 8 %_5)
          to label %bb4 unwind label %cleanup, !dbg !446

bb4:                                              ; preds = %bb3
  store i8 0, ptr %_7, align 1, !dbg !442
  ret void, !dbg !447

bb5:                                              ; preds = %bb6, %bb7
  %19 = load ptr, ptr %1, align 8, !dbg !448, !noundef !23
  %20 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1, !dbg !448
  %21 = load i32, ptr %20, align 8, !dbg !448, !noundef !23
  %22 = insertvalue { ptr, i32 } poison, ptr %19, 0, !dbg !448
  %23 = insertvalue { ptr, i32 } %22, i32 %21, 1, !dbg !448
  resume { ptr, i32 } %23, !dbg !448

bb6:                                              ; preds = %bb7
  invoke void @"_ZN4core3ptr48drop_in_place$LT$alloc..boxed..Box$LT$u8$GT$$GT$17h552a0150b1215bd9E"(ptr align 8 %x) #4
          to label %bb5 unwind label %terminate, !dbg !442

terminate:                                        ; preds = %bb6
  %24 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %25 = extractvalue { ptr, i32 } %24, 0
  %26 = extractvalue { ptr, i32 } %24, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #5, !dbg !448
  unreachable, !dbg !448
}

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local ptr @_ZN5alloc5alloc15exchange_malloc_rusty(i64, i64) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare void @d3_observe(ptr, ptr) unnamed_addr #2

attributes #0 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { cold noinline noreturn nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #4 = { noinline }
attributes #5 = { noinline noreturn nounwind }

!llvm.ident = !{!24}
!llvm.dbg.cu = !{!25}
!llvm.module.flags = !{!99, !100, !101, !102, !103}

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
!25 = distinct !DICompileUnit(language: DW_LANG_Rust, file: !26, producer: "clang LLVM (rustc version 1.73.0-nightly (0d95f9132 2023-07-26))", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !27, globals: !98, splitDebugInlining: false)
!26 = !DIFile(filename: "src/main.rs/@/223c5sir0sev3t7j", directory: "/tmp/project")
!27 = !{!28}
!28 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "AlignmentEnum64", scope: !29, file: !2, baseType: !32, size: 64, align: 64, flags: DIFlagEnumClass, elements: !33)
!29 = !DINamespace(name: "alignment", scope: !30)
!30 = !DINamespace(name: "ptr", scope: !31)
!31 = !DINamespace(name: "core", scope: null)
!32 = !DIBasicType(name: "u64", size: 64, encoding: DW_ATE_unsigned)
!33 = !{!34, !35, !36, !37, !38, !39, !40, !41, !42, !43, !44, !45, !46, !47, !48, !49, !50, !51, !52, !53, !54, !55, !56, !57, !58, !59, !60, !61, !62, !63, !64, !65, !66, !67, !68, !69, !70, !71, !72, !73, !74, !75, !76, !77, !78, !79, !80, !81, !82, !83, !84, !85, !86, !87, !88, !89, !90, !91, !92, !93, !94, !95, !96, !97}
!34 = !DIEnumerator(name: "_Align1Shl0", value: 1, isUnsigned: true)
!35 = !DIEnumerator(name: "_Align1Shl1", value: 2, isUnsigned: true)
!36 = !DIEnumerator(name: "_Align1Shl2", value: 4, isUnsigned: true)
!37 = !DIEnumerator(name: "_Align1Shl3", value: 8, isUnsigned: true)
!38 = !DIEnumerator(name: "_Align1Shl4", value: 16, isUnsigned: true)
!39 = !DIEnumerator(name: "_Align1Shl5", value: 32, isUnsigned: true)
!40 = !DIEnumerator(name: "_Align1Shl6", value: 64, isUnsigned: true)
!41 = !DIEnumerator(name: "_Align1Shl7", value: 128, isUnsigned: true)
!42 = !DIEnumerator(name: "_Align1Shl8", value: 256, isUnsigned: true)
!43 = !DIEnumerator(name: "_Align1Shl9", value: 512, isUnsigned: true)
!44 = !DIEnumerator(name: "_Align1Shl10", value: 1024, isUnsigned: true)
!45 = !DIEnumerator(name: "_Align1Shl11", value: 2048, isUnsigned: true)
!46 = !DIEnumerator(name: "_Align1Shl12", value: 4096, isUnsigned: true)
!47 = !DIEnumerator(name: "_Align1Shl13", value: 8192, isUnsigned: true)
!48 = !DIEnumerator(name: "_Align1Shl14", value: 16384, isUnsigned: true)
!49 = !DIEnumerator(name: "_Align1Shl15", value: 32768, isUnsigned: true)
!50 = !DIEnumerator(name: "_Align1Shl16", value: 65536, isUnsigned: true)
!51 = !DIEnumerator(name: "_Align1Shl17", value: 131072, isUnsigned: true)
!52 = !DIEnumerator(name: "_Align1Shl18", value: 262144, isUnsigned: true)
!53 = !DIEnumerator(name: "_Align1Shl19", value: 524288, isUnsigned: true)
!54 = !DIEnumerator(name: "_Align1Shl20", value: 1048576, isUnsigned: true)
!55 = !DIEnumerator(name: "_Align1Shl21", value: 2097152, isUnsigned: true)
!56 = !DIEnumerator(name: "_Align1Shl22", value: 4194304, isUnsigned: true)
!57 = !DIEnumerator(name: "_Align1Shl23", value: 8388608, isUnsigned: true)
!58 = !DIEnumerator(name: "_Align1Shl24", value: 16777216, isUnsigned: true)
!59 = !DIEnumerator(name: "_Align1Shl25", value: 33554432, isUnsigned: true)
!60 = !DIEnumerator(name: "_Align1Shl26", value: 67108864, isUnsigned: true)
!61 = !DIEnumerator(name: "_Align1Shl27", value: 134217728, isUnsigned: true)
!62 = !DIEnumerator(name: "_Align1Shl28", value: 268435456, isUnsigned: true)
!63 = !DIEnumerator(name: "_Align1Shl29", value: 536870912, isUnsigned: true)
!64 = !DIEnumerator(name: "_Align1Shl30", value: 1073741824, isUnsigned: true)
!65 = !DIEnumerator(name: "_Align1Shl31", value: 2147483648, isUnsigned: true)
!66 = !DIEnumerator(name: "_Align1Shl32", value: 4294967296, isUnsigned: true)
!67 = !DIEnumerator(name: "_Align1Shl33", value: 8589934592, isUnsigned: true)
!68 = !DIEnumerator(name: "_Align1Shl34", value: 17179869184, isUnsigned: true)
!69 = !DIEnumerator(name: "_Align1Shl35", value: 34359738368, isUnsigned: true)
!70 = !DIEnumerator(name: "_Align1Shl36", value: 68719476736, isUnsigned: true)
!71 = !DIEnumerator(name: "_Align1Shl37", value: 137438953472, isUnsigned: true)
!72 = !DIEnumerator(name: "_Align1Shl38", value: 274877906944, isUnsigned: true)
!73 = !DIEnumerator(name: "_Align1Shl39", value: 549755813888, isUnsigned: true)
!74 = !DIEnumerator(name: "_Align1Shl40", value: 1099511627776, isUnsigned: true)
!75 = !DIEnumerator(name: "_Align1Shl41", value: 2199023255552, isUnsigned: true)
!76 = !DIEnumerator(name: "_Align1Shl42", value: 4398046511104, isUnsigned: true)
!77 = !DIEnumerator(name: "_Align1Shl43", value: 8796093022208, isUnsigned: true)
!78 = !DIEnumerator(name: "_Align1Shl44", value: 17592186044416, isUnsigned: true)
!79 = !DIEnumerator(name: "_Align1Shl45", value: 35184372088832, isUnsigned: true)
!80 = !DIEnumerator(name: "_Align1Shl46", value: 70368744177664, isUnsigned: true)
!81 = !DIEnumerator(name: "_Align1Shl47", value: 140737488355328, isUnsigned: true)
!82 = !DIEnumerator(name: "_Align1Shl48", value: 281474976710656, isUnsigned: true)
!83 = !DIEnumerator(name: "_Align1Shl49", value: 562949953421312, isUnsigned: true)
!84 = !DIEnumerator(name: "_Align1Shl50", value: 1125899906842624, isUnsigned: true)
!85 = !DIEnumerator(name: "_Align1Shl51", value: 2251799813685248, isUnsigned: true)
!86 = !DIEnumerator(name: "_Align1Shl52", value: 4503599627370496, isUnsigned: true)
!87 = !DIEnumerator(name: "_Align1Shl53", value: 9007199254740992, isUnsigned: true)
!88 = !DIEnumerator(name: "_Align1Shl54", value: 18014398509481984, isUnsigned: true)
!89 = !DIEnumerator(name: "_Align1Shl55", value: 36028797018963968, isUnsigned: true)
!90 = !DIEnumerator(name: "_Align1Shl56", value: 72057594037927936, isUnsigned: true)
!91 = !DIEnumerator(name: "_Align1Shl57", value: 144115188075855872, isUnsigned: true)
!92 = !DIEnumerator(name: "_Align1Shl58", value: 288230376151711744, isUnsigned: true)
!93 = !DIEnumerator(name: "_Align1Shl59", value: 576460752303423488, isUnsigned: true)
!94 = !DIEnumerator(name: "_Align1Shl60", value: 1152921504606846976, isUnsigned: true)
!95 = !DIEnumerator(name: "_Align1Shl61", value: 2305843009213693952, isUnsigned: true)
!96 = !DIEnumerator(name: "_Align1Shl62", value: 4611686018427387904, isUnsigned: true)
!97 = !DIEnumerator(name: "_Align1Shl63", value: 9223372036854775808, isUnsigned: true)
!98 = !{!0}
!99 = !{i32 8, !"PIC Level", i32 2}
!100 = !{i32 7, !"PIE Level", i32 2}
!101 = !{i32 2, !"RtLibUseGOT", i32 1}
!102 = !{i32 2, !"Dwarf Version", i32 4}
!103 = !{i32 2, !"Debug Info Version", i32 3}
!104 = distinct !DISubprogram(name: "drop_in_place<alloc::boxed::Box<u8, alloc::alloc::Global>>", linkageName: "_ZN4core3ptr48drop_in_place$LT$alloc..boxed..Box$LT$u8$GT$$GT$17h552a0150b1215bd9E", scope: !30, file: !105, line: 497, type: !106, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !113, retainedNodes: !111)
!105 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "dfdd5a2e45dc68ca91fd8b633881a6d6")
!106 = !DISubroutineType(types: !107)
!107 = !{null, !108}
!108 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::boxed::Box<u8, alloc::alloc::Global>", baseType: !109, size: 64, align: 64, dwarfAddressSpace: 0)
!109 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "alloc::boxed::Box<u8, alloc::alloc::Global>", baseType: !110, size: 64, align: 64, dwarfAddressSpace: 0)
!110 = !DIBasicType(name: "u8", size: 8, encoding: DW_ATE_unsigned)
!111 = !{!112}
!112 = !DILocalVariable(arg: 1, scope: !104, file: !105, line: 497, type: !108)
!113 = !{!114}
!114 = !DITemplateTypeParameter(name: "T", type: !109)
!115 = !DILocation(line: 497, column: 1, scope: !104)
!116 = distinct !DISubprogram(name: "drop<u8, alloc::alloc::Global>", linkageName: "_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h97c084e07fd9c3d8E", scope: !118, file: !117, line: 1227, type: !121, scopeLine: 1227, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !153, retainedNodes: !124)
!117 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/boxed.rs", directory: "", checksumkind: CSK_MD5, checksum: "220b829ed773aa995e7e1275cc5f1b0b")
!118 = !DINamespace(name: "{impl#8}", scope: !119)
!119 = !DINamespace(name: "boxed", scope: !120)
!120 = !DINamespace(name: "alloc", scope: null)
!121 = !DISubroutineType(types: !122)
!122 = !{null, !123}
!123 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::boxed::Box<u8, alloc::alloc::Global>", baseType: !109, size: 64, align: 64, dwarfAddressSpace: 0)
!124 = !{!125, !126, !142}
!125 = !DILocalVariable(name: "self", arg: 1, scope: !116, file: !117, line: 1227, type: !123)
!126 = !DILocalVariable(name: "ptr", scope: !127, file: !117, line: 1230, type: !128, align: 8)
!127 = distinct !DILexicalBlock(scope: !116, file: !117, line: 1230, column: 9)
!128 = !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<u8>", scope: !129, file: !2, size: 64, align: 64, elements: !130, templateParams: !137, identifier: "9f4a21bc1f200edf4d7a824b1100c8dd")
!129 = !DINamespace(name: "unique", scope: !30)
!130 = !{!131, !139}
!131 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !128, file: !2, baseType: !132, size: 64, align: 64)
!132 = !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<u8>", scope: !133, file: !2, size: 64, align: 64, elements: !134, templateParams: !137, identifier: "90e58bc23055dca9c3925004006e86")
!133 = !DINamespace(name: "non_null", scope: !30)
!134 = !{!135}
!135 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !132, file: !2, baseType: !136, size: 64, align: 64)
!136 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const u8", baseType: !110, size: 64, align: 64, dwarfAddressSpace: 0)
!137 = !{!138}
!138 = !DITemplateTypeParameter(name: "T", type: !110)
!139 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !128, file: !2, baseType: !140, align: 8)
!140 = !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<u8>", scope: !141, file: !2, align: 8, elements: !23, templateParams: !137, identifier: "74c925ef05305f202bb19a00dc87a715")
!141 = !DINamespace(name: "marker", scope: !31)
!142 = !DILocalVariable(name: "layout", scope: !143, file: !117, line: 1233, type: !144, align: 8)
!143 = distinct !DILexicalBlock(scope: !127, file: !117, line: 1233, column: 13)
!144 = !DICompositeType(tag: DW_TAG_structure_type, name: "Layout", scope: !145, file: !2, size: 128, align: 64, elements: !147, templateParams: !23, identifier: "e572e2d8e4a66b3b4c62801a14a42022")
!145 = !DINamespace(name: "layout", scope: !146)
!146 = !DINamespace(name: "alloc", scope: !31)
!147 = !{!148, !149}
!148 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !144, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!149 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !144, file: !2, baseType: !150, size: 64, align: 64)
!150 = !DICompositeType(tag: DW_TAG_structure_type, name: "Alignment", scope: !29, file: !2, size: 64, align: 64, elements: !151, templateParams: !23, identifier: "53e7465057f5059f4d4815ecaef0aed4")
!151 = !{!152}
!152 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !150, file: !2, baseType: !28, size: 64, align: 64)
!153 = !{!138, !154}
!154 = !DITemplateTypeParameter(name: "A", type: !155)
!155 = !DICompositeType(tag: DW_TAG_structure_type, name: "Global", scope: !156, file: !2, align: 8, elements: !23, identifier: "88df75db01bbb9c13c65e01a4721ecc")
!156 = !DINamespace(name: "alloc", scope: !120)
!157 = !DILocation(line: 1227, column: 13, scope: !116)
!158 = !DILocation(line: 1233, column: 17, scope: !143)
!159 = !DILocalVariable(name: "self", arg: 1, scope: !160, file: !161, line: 128, type: !167)
!160 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h212c517c598eed9bE", scope: !144, file: !161, line: 128, type: !162, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !23, declaration: !165, retainedNodes: !166)
!161 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/alloc/layout.rs", directory: "", checksumkind: CSK_MD5, checksum: "d613bdab018a93b8c272cd9c9695c075")
!162 = !DISubroutineType(types: !163)
!163 = !{!9, !164}
!164 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::alloc::layout::Layout", baseType: !144, size: 64, align: 64, dwarfAddressSpace: 0)
!165 = !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h212c517c598eed9bE", scope: !144, file: !161, line: 128, type: !162, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!166 = !{!159}
!167 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::alloc::layout::Layout", baseType: !144, size: 64, align: 64, dwarfAddressSpace: 0)
!168 = !DILocation(line: 128, column: 23, scope: !160, inlinedAt: !169)
!169 = !DILocation(line: 1234, column: 23, scope: !143)
!170 = !DILocalVariable(name: "self", arg: 1, scope: !171, file: !172, line: 325, type: !132)
!171 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hdf56a90d6331481dE", scope: !132, file: !172, line: 325, type: !173, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !137, declaration: !176, retainedNodes: !177)
!172 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/non_null.rs", directory: "", checksumkind: CSK_MD5, checksum: "40b742b4ed978e8adca19e7a6eff23dc")
!173 = !DISubroutineType(types: !174)
!174 = !{!175, !132}
!175 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut u8", baseType: !110, size: 64, align: 64, dwarfAddressSpace: 0)
!176 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hdf56a90d6331481dE", scope: !132, file: !172, line: 325, type: !173, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !137)
!177 = !{!170}
!178 = !DILocation(line: 325, column: 25, scope: !171, inlinedAt: !179)
!179 = !DILocation(line: 142, column: 60, scope: !180, inlinedAt: !189)
!180 = distinct !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17hb8fbcd93217e90acE", scope: !128, file: !181, line: 139, type: !182, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !185, declaration: !184, retainedNodes: !187)
!181 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/unique.rs", directory: "", checksumkind: CSK_MD5, checksum: "b03d94b280bcfecff8d78a47d618956e")
!182 = !DISubroutineType(types: !183)
!183 = !{!128, !128}
!184 = !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17hb8fbcd93217e90acE", scope: !128, file: !181, line: 139, type: !182, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !185)
!185 = !{!138, !186}
!186 = !DITemplateTypeParameter(name: "U", type: !110)
!187 = !{!188}
!188 = !DILocalVariable(name: "self", scope: !180, file: !181, line: 139, type: !128, align: 8)
!189 = !DILocation(line: 1235, column: 50, scope: !143)
!190 = !DILocalVariable(name: "unique", scope: !191, file: !172, line: 796, type: !128, align: 8)
!191 = distinct !DISubprogram(name: "from<u8>", linkageName: "_ZN119_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..unique..Unique$LT$T$GT$$GT$$GT$4from17h12c5d83dc30aa087E", scope: !192, file: !172, line: 796, type: !193, scopeLine: 796, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !137, retainedNodes: !195)
!192 = !DINamespace(name: "{impl#16}", scope: !133)
!193 = !DISubroutineType(types: !194)
!194 = !{!132, !128}
!195 = !{!190}
!196 = !DILocation(line: 796, column: 13, scope: !191, inlinedAt: !197)
!197 = !DILocation(line: 1235, column: 35, scope: !143)
!198 = !DILocalVariable(name: "self", scope: !199, file: !181, line: 106, type: !128, align: 8)
!199 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hb217b3dc5cf5cbf6E", scope: !128, file: !181, line: 106, type: !200, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !137, declaration: !202, retainedNodes: !203)
!200 = !DISubroutineType(types: !201)
!201 = !{!175, !128}
!202 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hb217b3dc5cf5cbf6E", scope: !128, file: !181, line: 106, type: !200, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !137)
!203 = !{!198}
!204 = !DILocation(line: 106, column: 25, scope: !199, inlinedAt: !205)
!205 = !DILocation(line: 799, column: 48, scope: !191, inlinedAt: !197)
!206 = !DILocalVariable(name: "self", arg: 1, scope: !207, file: !172, line: 325, type: !132)
!207 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hdf56a90d6331481dE", scope: !132, file: !172, line: 325, type: !173, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !137, declaration: !176, retainedNodes: !208)
!208 = !{!206}
!209 = !DILocation(line: 325, column: 25, scope: !207, inlinedAt: !210)
!210 = !DILocation(line: 107, column: 22, scope: !199, inlinedAt: !205)
!211 = !DILocation(line: 1230, column: 13, scope: !127)
!212 = !DILocalVariable(name: "self", scope: !213, file: !181, line: 106, type: !128, align: 8)
!213 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hb217b3dc5cf5cbf6E", scope: !128, file: !181, line: 106, type: !200, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !137, declaration: !202, retainedNodes: !214)
!214 = !{!212}
!215 = !DILocation(line: 106, column: 25, scope: !213, inlinedAt: !216)
!216 = !DILocation(line: 1233, column: 52, scope: !127)
!217 = !DILocation(line: 139, column: 26, scope: !180, inlinedAt: !189)
!218 = !DILocation(line: 1230, column: 19, scope: !116)
!219 = !DILocalVariable(name: "self", arg: 1, scope: !220, file: !172, line: 325, type: !132)
!220 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hdf56a90d6331481dE", scope: !132, file: !172, line: 325, type: !173, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !137, declaration: !176, retainedNodes: !221)
!221 = !{!219}
!222 = !DILocation(line: 325, column: 25, scope: !220, inlinedAt: !223)
!223 = !DILocation(line: 107, column: 22, scope: !213, inlinedAt: !216)
!224 = !DILocalVariable(name: "self", arg: 1, scope: !225, file: !172, line: 448, type: !132)
!225 = distinct !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17hd764dd98954f2c7eE", scope: !132, file: !172, line: 448, type: !226, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !185, declaration: !228, retainedNodes: !229)
!226 = !DISubroutineType(types: !227)
!227 = !{!132, !132}
!228 = !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17hd764dd98954f2c7eE", scope: !132, file: !172, line: 448, type: !226, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !185)
!229 = !{!224}
!230 = !DILocation(line: 448, column: 26, scope: !225, inlinedAt: !231)
!231 = !DILocation(line: 142, column: 53, scope: !180, inlinedAt: !189)
!232 = !DILocalVariable(name: "self", arg: 1, scope: !233, file: !172, line: 325, type: !132)
!233 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hdf56a90d6331481dE", scope: !132, file: !172, line: 325, type: !173, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !137, declaration: !176, retainedNodes: !234)
!234 = !{!232}
!235 = !DILocation(line: 325, column: 25, scope: !233, inlinedAt: !236)
!236 = !DILocation(line: 450, column: 46, scope: !225, inlinedAt: !231)
!237 = !DILocation(line: 1233, column: 48, scope: !127)
!238 = !DILocalVariable(name: "t", arg: 1, scope: !239, file: !161, line: 197, type: !136)
!239 = distinct !DISubprogram(name: "for_value_raw<u8>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17h0f757baab90019c9E", scope: !144, file: !161, line: 197, type: !240, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !137, declaration: !242, retainedNodes: !243)
!240 = !DISubroutineType(types: !241)
!241 = !{!144, !136}
!242 = !DISubprogram(name: "for_value_raw<u8>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17h0f757baab90019c9E", scope: !144, file: !161, line: 197, type: !240, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !137)
!243 = !{!238, !244, !246}
!244 = !DILocalVariable(name: "size", scope: !245, file: !161, line: 199, type: !9, align: 8)
!245 = distinct !DILexicalBlock(scope: !239, file: !161, line: 199, column: 9)
!246 = !DILocalVariable(name: "align", scope: !245, file: !161, line: 199, type: !9, align: 8)
!247 = !DILocation(line: 197, column: 50, scope: !239, inlinedAt: !248)
!248 = !DILocation(line: 1233, column: 26, scope: !127)
!249 = !DILocalVariable(name: "val", arg: 1, scope: !250, file: !251, line: 392, type: !136)
!250 = distinct !DISubprogram(name: "size_of_val_raw<u8>", linkageName: "_ZN4core3mem15size_of_val_raw17hb1d45dd0addb8e8aE", scope: !252, file: !251, line: 392, type: !253, scopeLine: 392, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !137, retainedNodes: !255)
!251 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "649b5410b75659e664abe347c740dcc3")
!252 = !DINamespace(name: "mem", scope: !31)
!253 = !DISubroutineType(types: !254)
!254 = !{!9, !136}
!255 = !{!249}
!256 = !DILocation(line: 392, column: 48, scope: !250, inlinedAt: !257)
!257 = !DILocation(line: 199, column: 39, scope: !239, inlinedAt: !248)
!258 = !DILocalVariable(name: "val", arg: 1, scope: !259, file: !251, line: 534, type: !136)
!259 = distinct !DISubprogram(name: "align_of_val_raw<u8>", linkageName: "_ZN4core3mem16align_of_val_raw17h362f7065c1572170E", scope: !252, file: !251, line: 534, type: !253, scopeLine: 534, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !137, retainedNodes: !260)
!260 = !{!258}
!261 = !DILocation(line: 534, column: 49, scope: !259, inlinedAt: !262)
!262 = !DILocation(line: 199, column: 64, scope: !239, inlinedAt: !248)
!263 = !DILocation(line: 394, column: 14, scope: !250, inlinedAt: !257)
!264 = !DILocation(line: 536, column: 14, scope: !259, inlinedAt: !262)
!265 = !DILocation(line: 199, column: 38, scope: !239, inlinedAt: !248)
!266 = !DILocation(line: 199, column: 14, scope: !245, inlinedAt: !248)
!267 = !DILocalVariable(name: "size", arg: 1, scope: !268, file: !161, line: 118, type: !9)
!268 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h4dcab637fc168441E", scope: !144, file: !161, line: 118, type: !269, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !23, declaration: !271, retainedNodes: !272)
!269 = !DISubroutineType(types: !270)
!270 = !{!144, !9, !9}
!271 = !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h4dcab637fc168441E", scope: !144, file: !161, line: 118, type: !269, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!272 = !{!267, !273}
!273 = !DILocalVariable(name: "align", arg: 2, scope: !268, file: !161, line: 118, type: !9)
!274 = !DILocation(line: 118, column: 51, scope: !268, inlinedAt: !275)
!275 = !DILocation(line: 201, column: 18, scope: !245, inlinedAt: !248)
!276 = !DILocation(line: 199, column: 20, scope: !245, inlinedAt: !248)
!277 = !DILocation(line: 118, column: 64, scope: !268, inlinedAt: !275)
!278 = !DILocalVariable(name: "align", arg: 1, scope: !279, file: !280, line: 77, type: !9)
!279 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17hbb5ed61c3b1fb13cE", scope: !150, file: !280, line: 77, type: !281, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !23, declaration: !283, retainedNodes: !284)
!280 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/alignment.rs", directory: "", checksumkind: CSK_MD5, checksum: "09998dabf99f2d06bc79b524351f25b6")
!281 = !DISubroutineType(types: !282)
!282 = !{!150, !9}
!283 = !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17hbb5ed61c3b1fb13cE", scope: !150, file: !280, line: 77, type: !281, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!284 = !{!278}
!285 = !DILocation(line: 77, column: 39, scope: !279, inlinedAt: !286)
!286 = !DILocation(line: 120, column: 40, scope: !268, inlinedAt: !275)
!287 = !DILocalVariable(name: "align", arg: 1, scope: !288, file: !280, line: 80, type: !9)
!288 = !DILexicalBlockFile(scope: !289, file: !280, discriminator: 0)
!289 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !291, file: !290, line: 2507, type: !293, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !23, retainedNodes: !295)
!290 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/intrinsics.rs", directory: "", checksumkind: CSK_MD5, checksum: "7539ce1ad5cc4da50c7ebea7f944cff0")
!291 = !DINamespace(name: "new_unchecked", scope: !292)
!292 = !DINamespace(name: "{impl#0}", scope: !29)
!293 = !DISubroutineType(types: !294)
!294 = !{null, !9}
!295 = !{!287}
!296 = !DILocation(line: 80, column: 13, scope: !288, inlinedAt: !297)
!297 = !DILocation(line: 2519, column: 13, scope: !298, inlinedAt: !286)
!298 = !DILexicalBlockFile(scope: !279, file: !290, discriminator: 0)
!299 = !DILocalVariable(name: "self", arg: 1, scope: !300, file: !301, line: 1267, type: !9)
!300 = !DILexicalBlockFile(scope: !302, file: !301, discriminator: 0)
!301 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "485b7f1260dde1d93a4b675baf0b06e5")
!302 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !304, file: !303, line: 2169, type: !306, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !23, retainedNodes: !309)
!303 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/uint_macros.rs", directory: "", checksumkind: CSK_MD5, checksum: "9f9a8c2611080e433b531f707b01187e")
!304 = !DINamespace(name: "{impl#11}", scope: !305)
!305 = !DINamespace(name: "num", scope: !31)
!306 = !DISubroutineType(types: !307)
!307 = !{!308, !9}
!308 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!309 = !{!299}
!310 = !DILocation(line: 1267, column: 5, scope: !300, inlinedAt: !311)
!311 = !DILocation(line: 82, column: 41, scope: !288, inlinedAt: !297)
!312 = !DILocalVariable(name: "self", arg: 1, scope: !313, file: !301, line: 1267, type: !9)
!313 = !DILexicalBlockFile(scope: !314, file: !301, discriminator: 0)
!314 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !304, file: !303, line: 106, type: !315, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !23, retainedNodes: !318)
!315 = !DISubroutineType(types: !316)
!316 = !{!317, !9}
!317 = !DIBasicType(name: "u32", size: 32, encoding: DW_ATE_unsigned)
!318 = !{!312}
!319 = !DILocation(line: 1267, column: 5, scope: !313, inlinedAt: !320)
!320 = !DILocation(line: 2170, column: 18, scope: !302, inlinedAt: !311)
!321 = !DILocation(line: 120, column: 18, scope: !268, inlinedAt: !275)
!322 = !DILocation(line: 129, column: 9, scope: !160, inlinedAt: !169)
!323 = !DILocation(line: 1234, column: 16, scope: !143)
!324 = !DILocation(line: 1234, column: 13, scope: !143)
!325 = !DILocation(line: 450, column: 41, scope: !225, inlinedAt: !231)
!326 = !DILocalVariable(name: "ptr", arg: 1, scope: !327, file: !172, line: 197, type: !175)
!327 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h881237ba777a823eE", scope: !132, file: !172, line: 197, type: !328, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !137, declaration: !330, retainedNodes: !331)
!328 = !DISubroutineType(types: !329)
!329 = !{!132, !175}
!330 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h881237ba777a823eE", scope: !132, file: !172, line: 197, type: !328, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !137)
!331 = !{!326}
!332 = !DILocation(line: 197, column: 39, scope: !327, inlinedAt: !333)
!333 = !DILocation(line: 450, column: 18, scope: !225, inlinedAt: !231)
!334 = !DILocalVariable(name: "ptr", arg: 1, scope: !335, file: !172, line: 200, type: !175)
!335 = !DILexicalBlockFile(scope: !336, file: !172, discriminator: 0)
!336 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h5315a6dcd0c5dac5E", scope: !337, file: !290, line: 2507, type: !339, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !137, retainedNodes: !341)
!337 = !DINamespace(name: "new_unchecked", scope: !338)
!338 = !DINamespace(name: "{impl#3}", scope: !133)
!339 = !DISubroutineType(types: !340)
!340 = !{null, !175}
!341 = !{!334}
!342 = !DILocation(line: 200, column: 13, scope: !335, inlinedAt: !343)
!343 = !DILocation(line: 2519, column: 13, scope: !344, inlinedAt: !333)
!344 = !DILexicalBlockFile(scope: !327, file: !290, discriminator: 0)
!345 = !DILocalVariable(name: "self", arg: 1, scope: !346, file: !347, line: 34, type: !175)
!346 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hde5923e5abdaaa75E", scope: !348, file: !347, line: 34, type: !350, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !137, retainedNodes: !352)
!347 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mut_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "eda7c59918c57fd8d0dc6c8dafe7fdbe")
!348 = !DINamespace(name: "{impl#0}", scope: !349)
!349 = !DINamespace(name: "mut_ptr", scope: !30)
!350 = !DISubroutineType(types: !351)
!351 = !{!308, !175}
!352 = !{!345}
!353 = !DILocation(line: 34, column: 26, scope: !346, inlinedAt: !354)
!354 = !DILocation(line: 200, column: 138, scope: !335, inlinedAt: !343)
!355 = !DILocation(line: 201, column: 13, scope: !327, inlinedAt: !333)
!356 = !DILocation(line: 326, column: 9, scope: !171, inlinedAt: !179)
!357 = !DILocalVariable(name: "ptr", arg: 1, scope: !358, file: !181, line: 88, type: !175)
!358 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h7740cbd1d99d98a4E", scope: !128, file: !181, line: 88, type: !359, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !137, declaration: !361, retainedNodes: !362)
!359 = !DISubroutineType(types: !360)
!360 = !{!128, !175}
!361 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h7740cbd1d99d98a4E", scope: !128, file: !181, line: 88, type: !359, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !137)
!362 = !{!357}
!363 = !DILocation(line: 88, column: 39, scope: !358, inlinedAt: !364)
!364 = !DILocation(line: 142, column: 18, scope: !180, inlinedAt: !189)
!365 = !DILocalVariable(name: "ptr", arg: 1, scope: !366, file: !172, line: 197, type: !175)
!366 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h881237ba777a823eE", scope: !132, file: !172, line: 197, type: !328, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !137, declaration: !330, retainedNodes: !367)
!367 = !{!365}
!368 = !DILocation(line: 197, column: 39, scope: !366, inlinedAt: !369)
!369 = !DILocation(line: 90, column: 36, scope: !358, inlinedAt: !364)
!370 = !DILocalVariable(name: "ptr", arg: 1, scope: !371, file: !172, line: 200, type: !175)
!371 = !DILexicalBlockFile(scope: !372, file: !172, discriminator: 0)
!372 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h5315a6dcd0c5dac5E", scope: !337, file: !290, line: 2507, type: !339, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !137, retainedNodes: !373)
!373 = !{!370}
!374 = !DILocation(line: 200, column: 13, scope: !371, inlinedAt: !375)
!375 = !DILocation(line: 2519, column: 13, scope: !376, inlinedAt: !369)
!376 = !DILexicalBlockFile(scope: !366, file: !290, discriminator: 0)
!377 = !DILocalVariable(name: "self", arg: 1, scope: !378, file: !347, line: 34, type: !175)
!378 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hde5923e5abdaaa75E", scope: !348, file: !347, line: 34, type: !350, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !137, retainedNodes: !379)
!379 = !{!377}
!380 = !DILocation(line: 34, column: 26, scope: !378, inlinedAt: !381)
!381 = !DILocation(line: 200, column: 138, scope: !371, inlinedAt: !375)
!382 = !DILocation(line: 201, column: 13, scope: !366, inlinedAt: !369)
!383 = !DILocation(line: 326, column: 9, scope: !207, inlinedAt: !210)
!384 = !DILocalVariable(name: "ptr", arg: 1, scope: !385, file: !172, line: 197, type: !175)
!385 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h881237ba777a823eE", scope: !132, file: !172, line: 197, type: !328, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !137, declaration: !330, retainedNodes: !386)
!386 = !{!384}
!387 = !DILocation(line: 197, column: 39, scope: !385, inlinedAt: !388)
!388 = !DILocation(line: 799, column: 18, scope: !191, inlinedAt: !197)
!389 = !DILocalVariable(name: "ptr", arg: 1, scope: !390, file: !172, line: 200, type: !175)
!390 = !DILexicalBlockFile(scope: !391, file: !172, discriminator: 0)
!391 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h5315a6dcd0c5dac5E", scope: !337, file: !290, line: 2507, type: !339, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !137, retainedNodes: !392)
!392 = !{!389}
!393 = !DILocation(line: 200, column: 13, scope: !390, inlinedAt: !394)
!394 = !DILocation(line: 2519, column: 13, scope: !395, inlinedAt: !388)
!395 = !DILexicalBlockFile(scope: !385, file: !290, discriminator: 0)
!396 = !DILocalVariable(name: "self", arg: 1, scope: !397, file: !347, line: 34, type: !175)
!397 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hde5923e5abdaaa75E", scope: !348, file: !347, line: 34, type: !350, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !137, retainedNodes: !398)
!398 = !{!396}
!399 = !DILocation(line: 34, column: 26, scope: !397, inlinedAt: !400)
!400 = !DILocation(line: 200, column: 138, scope: !390, inlinedAt: !394)
!401 = !DILocation(line: 201, column: 13, scope: !385, inlinedAt: !388)
!402 = !DILocation(line: 1235, column: 17, scope: !143)
!403 = !{i64 1, i64 -9223372036854775807}
!404 = !DILocation(line: 1238, column: 6, scope: !116)
!405 = distinct !DISubprogram(name: "black_box<alloc::boxed::Box<u8, alloc::alloc::Global>>", linkageName: "_ZN4core4hint9black_box17hd004e9e15b108151E", scope: !407, file: !406, line: 292, type: !408, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !113, retainedNodes: !410)
!406 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/hint.rs", directory: "", checksumkind: CSK_MD5, checksum: "abfb30215b829e2044a72c49db9551bc")
!407 = !DINamespace(name: "hint", scope: !31)
!408 = !DISubroutineType(types: !409)
!409 = !{!109, !109}
!410 = !{!411}
!411 = !DILocalVariable(name: "dummy", arg: 1, scope: !405, file: !406, line: 292, type: !109)
!412 = !DILocation(line: 292, column: 27, scope: !405)
!413 = !DILocation(line: 293, column: 5, scope: !405)
!414 = !{i32 903942}
!415 = !{i64 1}
!416 = !DILocation(line: 294, column: 2, scope: !405)
!417 = distinct !DISubprogram(name: "main", linkageName: "_ZN35b69_conjunction_unavailable_control4main17h9ff73fc1cc9851feE", scope: !419, file: !418, line: 3, type: !21, scopeLine: 3, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !25, templateParams: !23, retainedNodes: !420)
!418 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "d77e5cfc808467cc981a9dfece85a5f4")
!419 = !DINamespace(name: "b69_conjunction_unavailable_control", scope: null)
!420 = !{!421, !423}
!421 = !DILocalVariable(name: "x", scope: !422, file: !418, line: 3, type: !109, align: 8)
!422 = distinct !DILexicalBlock(scope: !417, file: !418, line: 3, column: 13)
!423 = !DILocalVariable(name: "p", scope: !424, file: !418, line: 3, type: !175, align: 8)
!424 = distinct !DILexicalBlock(scope: !422, file: !418, line: 3, column: 41)
!425 = !DILocation(line: 3, column: 17, scope: !422)
!426 = !DILocation(line: 3, column: 17, scope: !417)
!427 = !DILocation(line: 3, column: 25, scope: !417)
!428 = !DILocalVariable(name: "x", arg: 1, scope: !429, file: !117, line: 215, type: !110)
!429 = distinct !DISubprogram(name: "new<u8>", linkageName: "_ZN5alloc5boxed12Box$LT$T$GT$3new17h9273dd1afc784ffeE", scope: !430, file: !117, line: 215, type: !431, scopeLine: 215, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !137, retainedNodes: !433)
!430 = !DINamespace(name: "{impl#0}", scope: !119)
!431 = !DISubroutineType(types: !432)
!432 = !{!109, !110}
!433 = !{!428}
!434 = !DILocation(line: 215, column: 16, scope: !429, inlinedAt: !435)
!435 = distinct !DILocation(line: 3, column: 25, scope: !417)
!436 = !DILocation(line: 217, column: 9, scope: !429, inlinedAt: !435)
!437 = !DILocation(line: 215, column: 5, scope: !429, inlinedAt: !435)
!438 = !DILocation(line: 217, column: 18, scope: !429, inlinedAt: !435)
!439 = !DILocation(line: 3, column: 49, scope: !422)
!440 = !DILocation(line: 3, column: 45, scope: !424)
!441 = !DILocation(line: 4, column: 10, scope: !424)
!442 = !DILocation(line: 4, column: 55, scope: !417)
!443 = !{i8 0, i8 2}
!444 = !DILocation(line: 4, column: 51, scope: !424)
!445 = !DILocation(line: 4, column: 30, scope: !424)
!446 = !DILocation(line: 4, column: 53, scope: !424)
!447 = !DILocation(line: 4, column: 56, scope: !417)
!448 = !DILocation(line: 3, column: 1, scope: !417)
