; ModuleID = 'rusty-main-module'
source_filename = "rusty-main-module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::marker::PhantomData<[u8; 8]>" = type {}

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h80a4bd775f920b62E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hd99f91202d87912bE", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hf74004fa286f4f18E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hf74004fa286f4f18E" }>, align 8, !dbg !0
@alloc_38a9d1c1fccd92e612dd2762da060982 = private unnamed_addr constant <{}> zeroinitializer, align 1
@__rust_no_alloc_shim_is_unstable = external global i8
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h80a4bd775f920b62E"(ptr align 8) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hd99f91202d87912bE"(ptr) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hf74004fa286f4f18E"(ptr align 8) unnamed_addr #0

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #2

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3mem4drop17h0728033d90d51e3eE(ptr align 1 %0) unnamed_addr #0 !dbg !110 {
start:
  %_x = alloca ptr, align 8
  store ptr %0, ptr %_x, align 8
  call void @llvm.dbg.declare(metadata ptr %_x, metadata !120, metadata !DIExpression()), !dbg !123
  call void @"_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17ha1b6a19c37483751E"(ptr align 8 %_x), !dbg !124
  ret void, !dbg !125
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17ha1b6a19c37483751E"(ptr align 8 %_1) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !126 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !132, metadata !DIExpression()), !dbg !133
  %_6 = load ptr, ptr %_1, align 8, !dbg !133, !noundef !23
  br label %bb3, !dbg !133

bb3:                                              ; preds = %start
  call void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h4756b1ea76bfc1deE"(ptr align 8 %_1), !dbg !133
  ret void, !dbg !133

bb4:                                              ; No predecessors!
  invoke void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h4756b1ea76bfc1deE"(ptr align 8 %_1) #6
          to label %bb1 unwind label %terminate, !dbg !133

terminate:                                        ; preds = %bb4
  %1 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %2 = extractvalue { ptr, i32 } %1, 0
  %3 = extractvalue { ptr, i32 } %1, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #7, !dbg !133
  unreachable, !dbg !133

bb1:                                              ; preds = %bb4
  %4 = load ptr, ptr %0, align 8, !dbg !133, !noundef !23
  %5 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !133
  %6 = load i32, ptr %5, align 8, !dbg !133, !noundef !23
  %7 = insertvalue { ptr, i32 } poison, ptr %4, 0, !dbg !133
  %8 = insertvalue { ptr, i32 } %7, i32 %6, 1, !dbg !133
  resume { ptr, i32 } %8, !dbg !133
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h4756b1ea76bfc1deE"(ptr align 8 %self) unnamed_addr #0 !dbg !134 {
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
  %ptr.dbg.spill = alloca %"core::marker::PhantomData<[u8; 8]>", align 1
  %unique.dbg.spill = alloca %"core::marker::PhantomData<[u8; 8]>", align 1
  %self.dbg.spill2 = alloca %"core::marker::PhantomData<[u8; 8]>", align 1
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  %unique = alloca ptr, align 8
  %self1 = alloca ptr, align 8
  %_8 = alloca ptr, align 8
  %layout = alloca { i64, i64 }, align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !143, metadata !DIExpression()), !dbg !175
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !160, metadata !DIExpression()), !dbg !176
  store ptr %layout, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !177, metadata !DIExpression()), !dbg !186
  call void @llvm.dbg.declare(metadata ptr %self1, metadata !188, metadata !DIExpression()), !dbg !202
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !219, metadata !DIExpression()), !dbg !225
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !227, metadata !DIExpression()), !dbg !233
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !235, metadata !DIExpression()), !dbg !238
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !227, metadata !DIExpression()), !dbg !233
  call void @llvm.dbg.declare(metadata ptr %unique.dbg.spill, metadata !219, metadata !DIExpression()), !dbg !225
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !144, metadata !DIExpression()), !dbg !240
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !241, metadata !DIExpression()), !dbg !248
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !217, metadata !DIExpression()), !dbg !250
  %ptr = load ptr, ptr %self, align 8, !dbg !251, !nonnull !23, !noundef !23
  store ptr %ptr, ptr %ptr.dbg.spill3, align 8, !dbg !251
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !144, metadata !DIExpression()), !dbg !240
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !241, metadata !DIExpression()), !dbg !248
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !252, metadata !DIExpression()), !dbg !258
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !217, metadata !DIExpression()), !dbg !250
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !260, metadata !DIExpression()), !dbg !266
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !268, metadata !DIExpression()), !dbg !271
  store ptr %ptr, ptr %t.dbg.spill, align 8, !dbg !273
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !274, metadata !DIExpression()), !dbg !283
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !285, metadata !DIExpression()), !dbg !290
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !292, metadata !DIExpression()), !dbg !295
  store i64 8, ptr %1, align 8, !dbg !297
  %_10 = load i64, ptr %1, align 8, !dbg !297, !noundef !23
  store i64 1, ptr %0, align 8, !dbg !298
  %_11 = load i64, ptr %0, align 8, !dbg !298, !noundef !23
  store i64 %_10, ptr %size.dbg.spill, align 8, !dbg !299
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !280, metadata !DIExpression()), !dbg !300
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !301, metadata !DIExpression()), !dbg !308
  store i64 %_11, ptr %align.dbg.spill, align 8, !dbg !299
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !282, metadata !DIExpression()), !dbg !310
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !307, metadata !DIExpression()), !dbg !311
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !312, metadata !DIExpression()), !dbg !319
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !321, metadata !DIExpression()), !dbg !330
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !333, metadata !DIExpression()), !dbg !344
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !346, metadata !DIExpression()), !dbg !353
  %2 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !355
  store i64 %_10, ptr %2, align 8, !dbg !355
  store i64 %_11, ptr %layout, align 8, !dbg !355
  %3 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !356
  %_5 = load i64, ptr %3, align 8, !dbg !356, !noundef !23
  %4 = icmp eq i64 %_5, 0, !dbg !357
  br i1 %4, label %bb3, label %bb1, !dbg !357

bb3:                                              ; preds = %start
  br label %bb4, !dbg !358

bb1:                                              ; preds = %start
  store ptr %ptr, ptr %ptr.dbg.spill4, align 8, !dbg !359
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !360, metadata !DIExpression()), !dbg !366
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !368, metadata !DIExpression()), !dbg !376
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !379, metadata !DIExpression()), !dbg !387
  store ptr %ptr, ptr %self1, align 8, !dbg !389
  %_22 = load ptr, ptr %self1, align 8, !dbg !390, !noundef !23
  store ptr %_22, ptr %ptr.dbg.spill5, align 8, !dbg !390
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !391, metadata !DIExpression()), !dbg !397
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !399, metadata !DIExpression()), !dbg !402
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !404, metadata !DIExpression()), !dbg !408
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !411, metadata !DIExpression()), !dbg !414
  store ptr %_22, ptr %unique, align 8, !dbg !416
  %_27 = load ptr, ptr %unique, align 8, !dbg !417, !noundef !23
  store ptr %_27, ptr %ptr.dbg.spill6, align 8, !dbg !417
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !418, metadata !DIExpression()), !dbg !421
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !423, metadata !DIExpression()), !dbg !427
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !430, metadata !DIExpression()), !dbg !433
  store ptr %_27, ptr %_8, align 8, !dbg !435
  %5 = load ptr, ptr %_8, align 8, !dbg !436, !nonnull !23, !noundef !23
  %6 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !436
  %7 = load i64, ptr %6, align 8, !dbg !436, !range !437, !noundef !23
  %8 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !436
  %9 = load i64, ptr %8, align 8, !dbg !436, !noundef !23
  call void @__global__dealloc_rusty(ptr align 1 %self, ptr %5, i64 %7, i64 %9), !dbg !436
  br label %bb4, !dbg !358

bb4:                                              ; preds = %bb1, %bb3
  ret void, !dbg !438
}

; Function Attrs: cold noinline noreturn nounwind nonlazybind uwtable
declare void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() unnamed_addr #3

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @__global__dealloc_rusty(ptr align 1, ptr, i64, i64) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local i64 @_ZN4core4hint9black_box17hf661583ea5dd2429E(i64) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @_ZN4core4hint9black_box17hfd45aa35f2d40a22E(ptr %dummy) unnamed_addr #0 !dbg !439 {
start:
  %0 = alloca ptr, align 8
  %dummy.dbg.spill = alloca ptr, align 8
  store ptr %dummy, ptr %dummy.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !446, metadata !DIExpression()), !dbg !449
  store ptr %dummy, ptr %0, align 8, !dbg !450
  call void asm sideeffect "", "r,~{memory}"(ptr %0), !dbg !450, !srcloc !451
  %_0 = load ptr, ptr %0, align 8, !dbg !450, !noundef !23
  ret ptr %_0, !dbg !452
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN37b51_memmove_dynamic_extent_may_effect4main17hdd3a984d43b95823E() unnamed_addr #2 personality ptr @rust_eh_personality !dbg !453 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %1 = alloca i64, align 8
  %x.i5 = alloca [8 x i8], align 1
  %2 = alloca { ptr, i32 }, align 8
  %3 = alloca i64, align 8
  %x.i = alloca [8 x i8], align 1
  %self.dbg.spill.i4 = alloca { ptr, i64 }, align 8
  %self.dbg.spill.i3 = alloca { ptr, i64 }, align 8
  %self.dbg.spill.i2 = alloca ptr, align 8
  %self.dbg.spill.i = alloca ptr, align 8
  %count.dbg.spill = alloca i64, align 8
  %4 = alloca { ptr, i32 }, align 8
  %_22 = alloca i8, align 1
  %_21 = alloca i8, align 1
  %_4 = alloca [8 x i8], align 1
  %dst = alloca ptr, align 8
  %_2 = alloca [8 x i8], align 1
  %src = alloca ptr, align 8
  call void @llvm.dbg.declare(metadata ptr %src, metadata !457, metadata !DIExpression()), !dbg !463
  call void @llvm.dbg.declare(metadata ptr %dst, metadata !459, metadata !DIExpression()), !dbg !464
  store i8 0, ptr %_22, align 1, !dbg !465
  store i8 0, ptr %_21, align 1, !dbg !465
  %5 = getelementptr inbounds [8 x i8], ptr %_2, i64 0, i64 0, !dbg !466
  call void @llvm.memset.p0.i64(ptr align 1 %5, i8 1, i64 8, i1 false), !dbg !466
  store i8 1, ptr %_22, align 1, !dbg !467
  %6 = load i64, ptr %_2, align 1, !dbg !467
  store i64 %6, ptr %1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %x.i5, ptr align 8 %1, i64 8, i1 false)
  call void @llvm.dbg.declare(metadata ptr %x.i5, metadata !468, metadata !DIExpression()), !dbg !474
  %_4.i6 = invoke ptr @_ZN5alloc5alloc15exchange_malloc_rusty(i64 8, i64 1)
          to label %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h9d66865e1c2b6c62E.exit8" unwind label %cleanup.i7, !dbg !476

cleanup.i7:                                       ; preds = %start
  %7 = landingpad { ptr, i32 }
          cleanup
  %8 = extractvalue { ptr, i32 } %7, 0
  %9 = extractvalue { ptr, i32 } %7, 1
  store ptr %8, ptr %0, align 8
  %10 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1
  store i32 %9, ptr %10, align 8
  %11 = load ptr, ptr %0, align 8, !dbg !477, !noundef !23
  %12 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !477
  %13 = load i32, ptr %12, align 8, !dbg !477, !noundef !23
  %14 = insertvalue { ptr, i32 } poison, ptr %11, 0, !dbg !477
  %15 = insertvalue { ptr, i32 } %14, i32 %13, 1, !dbg !477
  resume { ptr, i32 } %15, !dbg !477

"_ZN5alloc5boxed12Box$LT$T$GT$3new17h9d66865e1c2b6c62E.exit8": ; preds = %start
  %16 = load <8 x i8>, ptr %x.i5, align 1, !dbg !478
  store <8 x i8> %16, ptr %_4.i6, align 1, !dbg !478
  store ptr %_4.i6, ptr %src, align 8, !dbg !467
  %17 = getelementptr inbounds [8 x i8], ptr %_4, i64 0, i64 0, !dbg !479
  call void @llvm.memset.p0.i64(ptr align 1 %17, i8 2, i64 8, i1 false), !dbg !479
  %18 = load i64, ptr %_4, align 1, !dbg !480
  store i64 %18, ptr %3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %x.i, ptr align 8 %3, i64 8, i1 false)
  call void @llvm.dbg.declare(metadata ptr %x.i, metadata !468, metadata !DIExpression()), !dbg !481
  %_4.i = invoke ptr @_ZN5alloc5alloc15exchange_malloc_rusty(i64 8, i64 1)
          to label %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h9d66865e1c2b6c62E.exit" unwind label %cleanup.i, !dbg !483

cleanup.i:                                        ; preds = %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h9d66865e1c2b6c62E.exit8"
  %19 = landingpad { ptr, i32 }
          cleanup
  %20 = extractvalue { ptr, i32 } %19, 0
  %21 = extractvalue { ptr, i32 } %19, 1
  store ptr %20, ptr %2, align 8
  %22 = getelementptr inbounds { ptr, i32 }, ptr %2, i32 0, i32 1
  store i32 %21, ptr %22, align 8
  %23 = load ptr, ptr %2, align 8, !dbg !484, !noundef !23
  %24 = getelementptr inbounds { ptr, i32 }, ptr %2, i32 0, i32 1, !dbg !484
  %25 = load i32, ptr %24, align 8, !dbg !484, !noundef !23
  %26 = insertvalue { ptr, i32 } poison, ptr %23, 0, !dbg !484
  %27 = insertvalue { ptr, i32 } %26, i32 %25, 1, !dbg !484
  br label %cleanup.body

"_ZN5alloc5boxed12Box$LT$T$GT$3new17h9d66865e1c2b6c62E.exit": ; preds = %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h9d66865e1c2b6c62E.exit8"
  %28 = load <8 x i8>, ptr %x.i, align 1, !dbg !485
  store <8 x i8> %28, ptr %_4.i, align 1, !dbg !485
  br label %bb2, !dbg !486

bb16:                                             ; preds = %bb13, %bb14, %cleanup.body
  %29 = load i8, ptr %_22, align 1, !dbg !487, !range !488, !noundef !23
  %30 = trunc i8 %29 to i1, !dbg !487
  br i1 %30, label %bb15, label %bb12, !dbg !487

cleanup:                                          ; No predecessors!
  %31 = landingpad { ptr, i32 }
          cleanup
  br label %cleanup.body

cleanup.body:                                     ; preds = %cleanup, %cleanup.i
  %eh.lpad-body = phi { ptr, i32 } [ %31, %cleanup ], [ %27, %cleanup.i ]
  %32 = extractvalue { ptr, i32 } %eh.lpad-body, 0
  %33 = extractvalue { ptr, i32 } %eh.lpad-body, 1
  %34 = getelementptr inbounds { ptr, i32 }, ptr %4, i32 0, i32 0
  store ptr %32, ptr %34, align 8
  %35 = getelementptr inbounds { ptr, i32 }, ptr %4, i32 0, i32 1
  store i32 %33, ptr %35, align 8
  br label %bb16

bb2:                                              ; preds = %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h9d66865e1c2b6c62E.exit"
  store ptr %_4.i, ptr %dst, align 8, !dbg !480
  store i8 1, ptr %_21, align 1, !dbg !489
  %count = invoke i64 @_ZN4core4hint9black_box17hf661583ea5dd2429E(i64 8)
          to label %bb3 unwind label %cleanup1, !dbg !490

bb14:                                             ; preds = %cleanup1
  %36 = load i8, ptr %_21, align 1, !dbg !491, !range !488, !noundef !23
  %37 = trunc i8 %36 to i1, !dbg !491
  br i1 %37, label %bb13, label %bb16, !dbg !491

cleanup1:                                         ; preds = %bb10, %bb9, %bb8, %bb7, %bb2
  %38 = landingpad { ptr, i32 }
          cleanup
  %39 = extractvalue { ptr, i32 } %38, 0
  %40 = extractvalue { ptr, i32 } %38, 1
  %41 = getelementptr inbounds { ptr, i32 }, ptr %4, i32 0, i32 0
  store ptr %39, ptr %41, align 8
  %42 = getelementptr inbounds { ptr, i32 }, ptr %4, i32 0, i32 1
  store i32 %40, ptr %42, align 8
  br label %bb14

bb3:                                              ; preds = %bb2
  store i64 %count, ptr %count.dbg.spill, align 8, !dbg !490
  call void @llvm.dbg.declare(metadata ptr %count.dbg.spill, metadata !461, metadata !DIExpression()), !dbg !492
  %_23 = load ptr, ptr %dst, align 8, !dbg !493, !noundef !23
  store ptr %_23, ptr %self.dbg.spill.i3, align 8
  %43 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill.i3, i32 0, i32 1
  store i64 8, ptr %43, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill.i3, metadata !494, metadata !DIExpression()), !dbg !507
  br label %bb4, !dbg !509

bb4:                                              ; preds = %bb3
  store ptr %_23, ptr %self.dbg.spill.i, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill.i, metadata !510, metadata !DIExpression()), !dbg !517
  br label %bb5, !dbg !519

bb5:                                              ; preds = %bb4
  %_24 = load ptr, ptr %src, align 8, !dbg !520, !noundef !23
  store ptr %_24, ptr %self.dbg.spill.i4, align 8
  %44 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill.i4, i32 0, i32 1
  store i64 8, ptr %44, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill.i4, metadata !521, metadata !DIExpression()), !dbg !530
  br label %bb6, !dbg !532

bb6:                                              ; preds = %bb5
  store ptr %_24, ptr %self.dbg.spill.i2, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill.i2, metadata !533, metadata !DIExpression()), !dbg !542
  br label %bb7, !dbg !544

bb7:                                              ; preds = %bb6
  %_7 = invoke ptr @memmove(ptr %_23, ptr %_24, i64 %count)
          to label %bb8 unwind label %cleanup1, !dbg !545

bb8:                                              ; preds = %bb7
  %_6 = invoke ptr @_ZN4core4hint9black_box17hfd45aa35f2d40a22E(ptr %_7)
          to label %bb9 unwind label %cleanup1, !dbg !546

bb9:                                              ; preds = %bb8
  store i8 0, ptr %_22, align 1, !dbg !547
  %_18 = load ptr, ptr %src, align 8, !dbg !547, !nonnull !23, !align !548, !noundef !23
  invoke void @_ZN4core3mem4drop17h0728033d90d51e3eE(ptr align 1 %_18)
          to label %bb10 unwind label %cleanup1, !dbg !549

bb10:                                             ; preds = %bb9
  store i8 0, ptr %_21, align 1, !dbg !550
  %_20 = load ptr, ptr %dst, align 8, !dbg !550, !nonnull !23, !align !548, !noundef !23
  invoke void @_ZN4core3mem4drop17h0728033d90d51e3eE(ptr align 1 %_20)
          to label %bb11 unwind label %cleanup1, !dbg !551

bb11:                                             ; preds = %bb10
  store i8 0, ptr %_21, align 1, !dbg !491
  store i8 0, ptr %_22, align 1, !dbg !487
  ret void, !dbg !552

bb13:                                             ; preds = %bb14
  invoke void @"_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17ha1b6a19c37483751E"(ptr align 8 %dst) #6
          to label %bb16 unwind label %terminate, !dbg !491

terminate:                                        ; preds = %bb15, %bb13
  %45 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %46 = extractvalue { ptr, i32 } %45, 0
  %47 = extractvalue { ptr, i32 } %45, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #7, !dbg !553
  unreachable, !dbg !553

bb12:                                             ; preds = %bb15, %bb16
  %48 = load ptr, ptr %4, align 8, !dbg !553, !noundef !23
  %49 = getelementptr inbounds { ptr, i32 }, ptr %4, i32 0, i32 1, !dbg !553
  %50 = load i32, ptr %49, align 8, !dbg !553, !noundef !23
  %51 = insertvalue { ptr, i32 } poison, ptr %48, 0, !dbg !553
  %52 = insertvalue { ptr, i32 } %51, i32 %50, 1, !dbg !553
  resume { ptr, i32 } %52, !dbg !553

bb15:                                             ; preds = %bb16
  invoke void @"_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17ha1b6a19c37483751E"(ptr align 8 %src) #6
          to label %bb12 unwind label %terminate, !dbg !487
}

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #4

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #5

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local ptr @_ZN5alloc5alloc15exchange_malloc_rusty(i64, i64) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare ptr @memmove(ptr, ptr, i64) unnamed_addr #2

attributes #0 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { cold noinline noreturn nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #4 = { nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #5 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #6 = { noinline }
attributes #7 = { noinline noreturn nounwind }

!llvm.ident = !{!24}
!llvm.dbg.cu = !{!25}
!llvm.module.flags = !{!105, !106, !107, !108, !109}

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
!25 = distinct !DICompileUnit(language: DW_LANG_Rust, file: !26, producer: "clang LLVM (rustc version 1.73.0-nightly (0d95f9132 2023-07-26))", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !27, globals: !104, splitDebugInlining: false)
!26 = !DIFile(filename: "src/main.rs/@/4l8j0o1xlydso8zj", directory: "/tmp/project")
!27 = !{!28, !35}
!28 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "c_void", scope: !29, file: !2, baseType: !31, size: 8, align: 8, flags: DIFlagEnumClass, elements: !32)
!29 = !DINamespace(name: "ffi", scope: !30)
!30 = !DINamespace(name: "core", scope: null)
!31 = !DIBasicType(name: "u8", size: 8, encoding: DW_ATE_unsigned)
!32 = !{!33, !34}
!33 = !DIEnumerator(name: "__variant1", value: 0, isUnsigned: true)
!34 = !DIEnumerator(name: "__variant2", value: 1, isUnsigned: true)
!35 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "AlignmentEnum64", scope: !36, file: !2, baseType: !38, size: 64, align: 64, flags: DIFlagEnumClass, elements: !39)
!36 = !DINamespace(name: "alignment", scope: !37)
!37 = !DINamespace(name: "ptr", scope: !30)
!38 = !DIBasicType(name: "u64", size: 64, encoding: DW_ATE_unsigned)
!39 = !{!40, !41, !42, !43, !44, !45, !46, !47, !48, !49, !50, !51, !52, !53, !54, !55, !56, !57, !58, !59, !60, !61, !62, !63, !64, !65, !66, !67, !68, !69, !70, !71, !72, !73, !74, !75, !76, !77, !78, !79, !80, !81, !82, !83, !84, !85, !86, !87, !88, !89, !90, !91, !92, !93, !94, !95, !96, !97, !98, !99, !100, !101, !102, !103}
!40 = !DIEnumerator(name: "_Align1Shl0", value: 1, isUnsigned: true)
!41 = !DIEnumerator(name: "_Align1Shl1", value: 2, isUnsigned: true)
!42 = !DIEnumerator(name: "_Align1Shl2", value: 4, isUnsigned: true)
!43 = !DIEnumerator(name: "_Align1Shl3", value: 8, isUnsigned: true)
!44 = !DIEnumerator(name: "_Align1Shl4", value: 16, isUnsigned: true)
!45 = !DIEnumerator(name: "_Align1Shl5", value: 32, isUnsigned: true)
!46 = !DIEnumerator(name: "_Align1Shl6", value: 64, isUnsigned: true)
!47 = !DIEnumerator(name: "_Align1Shl7", value: 128, isUnsigned: true)
!48 = !DIEnumerator(name: "_Align1Shl8", value: 256, isUnsigned: true)
!49 = !DIEnumerator(name: "_Align1Shl9", value: 512, isUnsigned: true)
!50 = !DIEnumerator(name: "_Align1Shl10", value: 1024, isUnsigned: true)
!51 = !DIEnumerator(name: "_Align1Shl11", value: 2048, isUnsigned: true)
!52 = !DIEnumerator(name: "_Align1Shl12", value: 4096, isUnsigned: true)
!53 = !DIEnumerator(name: "_Align1Shl13", value: 8192, isUnsigned: true)
!54 = !DIEnumerator(name: "_Align1Shl14", value: 16384, isUnsigned: true)
!55 = !DIEnumerator(name: "_Align1Shl15", value: 32768, isUnsigned: true)
!56 = !DIEnumerator(name: "_Align1Shl16", value: 65536, isUnsigned: true)
!57 = !DIEnumerator(name: "_Align1Shl17", value: 131072, isUnsigned: true)
!58 = !DIEnumerator(name: "_Align1Shl18", value: 262144, isUnsigned: true)
!59 = !DIEnumerator(name: "_Align1Shl19", value: 524288, isUnsigned: true)
!60 = !DIEnumerator(name: "_Align1Shl20", value: 1048576, isUnsigned: true)
!61 = !DIEnumerator(name: "_Align1Shl21", value: 2097152, isUnsigned: true)
!62 = !DIEnumerator(name: "_Align1Shl22", value: 4194304, isUnsigned: true)
!63 = !DIEnumerator(name: "_Align1Shl23", value: 8388608, isUnsigned: true)
!64 = !DIEnumerator(name: "_Align1Shl24", value: 16777216, isUnsigned: true)
!65 = !DIEnumerator(name: "_Align1Shl25", value: 33554432, isUnsigned: true)
!66 = !DIEnumerator(name: "_Align1Shl26", value: 67108864, isUnsigned: true)
!67 = !DIEnumerator(name: "_Align1Shl27", value: 134217728, isUnsigned: true)
!68 = !DIEnumerator(name: "_Align1Shl28", value: 268435456, isUnsigned: true)
!69 = !DIEnumerator(name: "_Align1Shl29", value: 536870912, isUnsigned: true)
!70 = !DIEnumerator(name: "_Align1Shl30", value: 1073741824, isUnsigned: true)
!71 = !DIEnumerator(name: "_Align1Shl31", value: 2147483648, isUnsigned: true)
!72 = !DIEnumerator(name: "_Align1Shl32", value: 4294967296, isUnsigned: true)
!73 = !DIEnumerator(name: "_Align1Shl33", value: 8589934592, isUnsigned: true)
!74 = !DIEnumerator(name: "_Align1Shl34", value: 17179869184, isUnsigned: true)
!75 = !DIEnumerator(name: "_Align1Shl35", value: 34359738368, isUnsigned: true)
!76 = !DIEnumerator(name: "_Align1Shl36", value: 68719476736, isUnsigned: true)
!77 = !DIEnumerator(name: "_Align1Shl37", value: 137438953472, isUnsigned: true)
!78 = !DIEnumerator(name: "_Align1Shl38", value: 274877906944, isUnsigned: true)
!79 = !DIEnumerator(name: "_Align1Shl39", value: 549755813888, isUnsigned: true)
!80 = !DIEnumerator(name: "_Align1Shl40", value: 1099511627776, isUnsigned: true)
!81 = !DIEnumerator(name: "_Align1Shl41", value: 2199023255552, isUnsigned: true)
!82 = !DIEnumerator(name: "_Align1Shl42", value: 4398046511104, isUnsigned: true)
!83 = !DIEnumerator(name: "_Align1Shl43", value: 8796093022208, isUnsigned: true)
!84 = !DIEnumerator(name: "_Align1Shl44", value: 17592186044416, isUnsigned: true)
!85 = !DIEnumerator(name: "_Align1Shl45", value: 35184372088832, isUnsigned: true)
!86 = !DIEnumerator(name: "_Align1Shl46", value: 70368744177664, isUnsigned: true)
!87 = !DIEnumerator(name: "_Align1Shl47", value: 140737488355328, isUnsigned: true)
!88 = !DIEnumerator(name: "_Align1Shl48", value: 281474976710656, isUnsigned: true)
!89 = !DIEnumerator(name: "_Align1Shl49", value: 562949953421312, isUnsigned: true)
!90 = !DIEnumerator(name: "_Align1Shl50", value: 1125899906842624, isUnsigned: true)
!91 = !DIEnumerator(name: "_Align1Shl51", value: 2251799813685248, isUnsigned: true)
!92 = !DIEnumerator(name: "_Align1Shl52", value: 4503599627370496, isUnsigned: true)
!93 = !DIEnumerator(name: "_Align1Shl53", value: 9007199254740992, isUnsigned: true)
!94 = !DIEnumerator(name: "_Align1Shl54", value: 18014398509481984, isUnsigned: true)
!95 = !DIEnumerator(name: "_Align1Shl55", value: 36028797018963968, isUnsigned: true)
!96 = !DIEnumerator(name: "_Align1Shl56", value: 72057594037927936, isUnsigned: true)
!97 = !DIEnumerator(name: "_Align1Shl57", value: 144115188075855872, isUnsigned: true)
!98 = !DIEnumerator(name: "_Align1Shl58", value: 288230376151711744, isUnsigned: true)
!99 = !DIEnumerator(name: "_Align1Shl59", value: 576460752303423488, isUnsigned: true)
!100 = !DIEnumerator(name: "_Align1Shl60", value: 1152921504606846976, isUnsigned: true)
!101 = !DIEnumerator(name: "_Align1Shl61", value: 2305843009213693952, isUnsigned: true)
!102 = !DIEnumerator(name: "_Align1Shl62", value: 4611686018427387904, isUnsigned: true)
!103 = !DIEnumerator(name: "_Align1Shl63", value: 9223372036854775808, isUnsigned: true)
!104 = !{!0}
!105 = !{i32 8, !"PIC Level", i32 2}
!106 = !{i32 7, !"PIE Level", i32 2}
!107 = !{i32 2, !"RtLibUseGOT", i32 1}
!108 = !{i32 2, !"Dwarf Version", i32 4}
!109 = !{i32 2, !"Debug Info Version", i32 3}
!110 = distinct !DISubprogram(name: "drop<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN4core3mem4drop17h0728033d90d51e3eE", scope: !112, file: !111, line: 987, type: !113, scopeLine: 987, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !121, retainedNodes: !119)
!111 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "649b5410b75659e664abe347c740dcc3")
!112 = !DINamespace(name: "mem", scope: !30)
!113 = !DISubroutineType(types: !114)
!114 = !{null, !115}
!115 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "alloc::boxed::Box<[u8; 8], alloc::alloc::Global>", baseType: !116, size: 64, align: 64, dwarfAddressSpace: 0)
!116 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 64, align: 8, elements: !117)
!117 = !{!118}
!118 = !DISubrange(count: 8, lowerBound: 0)
!119 = !{!120}
!120 = !DILocalVariable(name: "_x", arg: 1, scope: !110, file: !111, line: 987, type: !115)
!121 = !{!122}
!122 = !DITemplateTypeParameter(name: "T", type: !115)
!123 = !DILocation(line: 987, column: 16, scope: !110)
!124 = !DILocation(line: 987, column: 24, scope: !110)
!125 = !DILocation(line: 987, column: 25, scope: !110)
!126 = distinct !DISubprogram(name: "drop_in_place<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17ha1b6a19c37483751E", scope: !37, file: !127, line: 497, type: !128, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !121, retainedNodes: !131)
!127 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "dfdd5a2e45dc68ca91fd8b633881a6d6")
!128 = !DISubroutineType(types: !129)
!129 = !{null, !130}
!130 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::boxed::Box<[u8; 8], alloc::alloc::Global>", baseType: !115, size: 64, align: 64, dwarfAddressSpace: 0)
!131 = !{!132}
!132 = !DILocalVariable(arg: 1, scope: !126, file: !127, line: 497, type: !130)
!133 = !DILocation(line: 497, column: 1, scope: !126)
!134 = distinct !DISubprogram(name: "drop<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h4756b1ea76bfc1deE", scope: !136, file: !135, line: 1227, type: !139, scopeLine: 1227, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !171, retainedNodes: !142)
!135 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/boxed.rs", directory: "", checksumkind: CSK_MD5, checksum: "220b829ed773aa995e7e1275cc5f1b0b")
!136 = !DINamespace(name: "{impl#8}", scope: !137)
!137 = !DINamespace(name: "boxed", scope: !138)
!138 = !DINamespace(name: "alloc", scope: null)
!139 = !DISubroutineType(types: !140)
!140 = !{null, !141}
!141 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::boxed::Box<[u8; 8], alloc::alloc::Global>", baseType: !115, size: 64, align: 64, dwarfAddressSpace: 0)
!142 = !{!143, !144, !160}
!143 = !DILocalVariable(name: "self", arg: 1, scope: !134, file: !135, line: 1227, type: !141)
!144 = !DILocalVariable(name: "ptr", scope: !145, file: !135, line: 1230, type: !146, align: 8)
!145 = distinct !DILexicalBlock(scope: !134, file: !135, line: 1230, column: 9)
!146 = !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<[u8; 8]>", scope: !147, file: !2, size: 64, align: 64, elements: !148, templateParams: !155, identifier: "57079f3cbe2d0cffdd47add65000cb93")
!147 = !DINamespace(name: "unique", scope: !37)
!148 = !{!149, !157}
!149 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !146, file: !2, baseType: !150, size: 64, align: 64)
!150 = !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<[u8; 8]>", scope: !151, file: !2, size: 64, align: 64, elements: !152, templateParams: !155, identifier: "3f920d05121492355591a16a79cc340")
!151 = !DINamespace(name: "non_null", scope: !37)
!152 = !{!153}
!153 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !150, file: !2, baseType: !154, size: 64, align: 64)
!154 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const [u8; 8]", baseType: !116, size: 64, align: 64, dwarfAddressSpace: 0)
!155 = !{!156}
!156 = !DITemplateTypeParameter(name: "T", type: !116)
!157 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !146, file: !2, baseType: !158, align: 8)
!158 = !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<[u8; 8]>", scope: !159, file: !2, align: 8, elements: !23, templateParams: !155, identifier: "7fbfa8022441f38939d49c57281d5aa3")
!159 = !DINamespace(name: "marker", scope: !30)
!160 = !DILocalVariable(name: "layout", scope: !161, file: !135, line: 1233, type: !162, align: 8)
!161 = distinct !DILexicalBlock(scope: !145, file: !135, line: 1233, column: 13)
!162 = !DICompositeType(tag: DW_TAG_structure_type, name: "Layout", scope: !163, file: !2, size: 128, align: 64, elements: !165, templateParams: !23, identifier: "e572e2d8e4a66b3b4c62801a14a42022")
!163 = !DINamespace(name: "layout", scope: !164)
!164 = !DINamespace(name: "alloc", scope: !30)
!165 = !{!166, !167}
!166 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !162, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!167 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !162, file: !2, baseType: !168, size: 64, align: 64)
!168 = !DICompositeType(tag: DW_TAG_structure_type, name: "Alignment", scope: !36, file: !2, size: 64, align: 64, elements: !169, templateParams: !23, identifier: "53e7465057f5059f4d4815ecaef0aed4")
!169 = !{!170}
!170 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !168, file: !2, baseType: !35, size: 64, align: 64)
!171 = !{!156, !172}
!172 = !DITemplateTypeParameter(name: "A", type: !173)
!173 = !DICompositeType(tag: DW_TAG_structure_type, name: "Global", scope: !174, file: !2, align: 8, elements: !23, identifier: "88df75db01bbb9c13c65e01a4721ecc")
!174 = !DINamespace(name: "alloc", scope: !138)
!175 = !DILocation(line: 1227, column: 13, scope: !134)
!176 = !DILocation(line: 1233, column: 17, scope: !161)
!177 = !DILocalVariable(name: "self", arg: 1, scope: !178, file: !179, line: 128, type: !185)
!178 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h7331d7b7c094edbeE", scope: !162, file: !179, line: 128, type: !180, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !23, declaration: !183, retainedNodes: !184)
!179 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/alloc/layout.rs", directory: "", checksumkind: CSK_MD5, checksum: "d613bdab018a93b8c272cd9c9695c075")
!180 = !DISubroutineType(types: !181)
!181 = !{!9, !182}
!182 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::alloc::layout::Layout", baseType: !162, size: 64, align: 64, dwarfAddressSpace: 0)
!183 = !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h7331d7b7c094edbeE", scope: !162, file: !179, line: 128, type: !180, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!184 = !{!177}
!185 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::alloc::layout::Layout", baseType: !162, size: 64, align: 64, dwarfAddressSpace: 0)
!186 = !DILocation(line: 128, column: 23, scope: !178, inlinedAt: !187)
!187 = !DILocation(line: 1234, column: 23, scope: !161)
!188 = !DILocalVariable(name: "self", arg: 1, scope: !189, file: !190, line: 325, type: !191)
!189 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h5594b8cf9d4b45f6E", scope: !191, file: !190, line: 325, type: !197, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !195, declaration: !200, retainedNodes: !201)
!190 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/non_null.rs", directory: "", checksumkind: CSK_MD5, checksum: "40b742b4ed978e8adca19e7a6eff23dc")
!191 = !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<u8>", scope: !151, file: !2, size: 64, align: 64, elements: !192, templateParams: !195, identifier: "90e58bc23055dca9c3925004006e86")
!192 = !{!193}
!193 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !191, file: !2, baseType: !194, size: 64, align: 64)
!194 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const u8", baseType: !31, size: 64, align: 64, dwarfAddressSpace: 0)
!195 = !{!196}
!196 = !DITemplateTypeParameter(name: "T", type: !31)
!197 = !DISubroutineType(types: !198)
!198 = !{!199, !191}
!199 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut u8", baseType: !31, size: 64, align: 64, dwarfAddressSpace: 0)
!200 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h5594b8cf9d4b45f6E", scope: !191, file: !190, line: 325, type: !197, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !195)
!201 = !{!188}
!202 = !DILocation(line: 325, column: 25, scope: !189, inlinedAt: !203)
!203 = !DILocation(line: 142, column: 60, scope: !204, inlinedAt: !218)
!204 = distinct !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17h5373519e94457795E", scope: !146, file: !205, line: 139, type: !206, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !214, declaration: !213, retainedNodes: !216)
!205 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/unique.rs", directory: "", checksumkind: CSK_MD5, checksum: "b03d94b280bcfecff8d78a47d618956e")
!206 = !DISubroutineType(types: !207)
!207 = !{!208, !146}
!208 = !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<u8>", scope: !147, file: !2, size: 64, align: 64, elements: !209, templateParams: !195, identifier: "9f4a21bc1f200edf4d7a824b1100c8dd")
!209 = !{!210, !211}
!210 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !208, file: !2, baseType: !191, size: 64, align: 64)
!211 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !208, file: !2, baseType: !212, align: 8)
!212 = !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<u8>", scope: !159, file: !2, align: 8, elements: !23, templateParams: !195, identifier: "74c925ef05305f202bb19a00dc87a715")
!213 = !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17h5373519e94457795E", scope: !146, file: !205, line: 139, type: !206, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !214)
!214 = !{!156, !215}
!215 = !DITemplateTypeParameter(name: "U", type: !31)
!216 = !{!217}
!217 = !DILocalVariable(name: "self", scope: !204, file: !205, line: 139, type: !146, align: 8)
!218 = !DILocation(line: 1235, column: 50, scope: !161)
!219 = !DILocalVariable(name: "unique", scope: !220, file: !190, line: 796, type: !208, align: 8)
!220 = distinct !DISubprogram(name: "from<u8>", linkageName: "_ZN119_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..unique..Unique$LT$T$GT$$GT$$GT$4from17h403a44b08e0bbd15E", scope: !221, file: !190, line: 796, type: !222, scopeLine: 796, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !195, retainedNodes: !224)
!221 = !DINamespace(name: "{impl#16}", scope: !151)
!222 = !DISubroutineType(types: !223)
!223 = !{!191, !208}
!224 = !{!219}
!225 = !DILocation(line: 796, column: 13, scope: !220, inlinedAt: !226)
!226 = !DILocation(line: 1235, column: 35, scope: !161)
!227 = !DILocalVariable(name: "self", scope: !228, file: !205, line: 106, type: !208, align: 8)
!228 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hc1f4531a77cb7337E", scope: !208, file: !205, line: 106, type: !229, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !195, declaration: !231, retainedNodes: !232)
!229 = !DISubroutineType(types: !230)
!230 = !{!199, !208}
!231 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hc1f4531a77cb7337E", scope: !208, file: !205, line: 106, type: !229, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !195)
!232 = !{!227}
!233 = !DILocation(line: 106, column: 25, scope: !228, inlinedAt: !234)
!234 = !DILocation(line: 799, column: 48, scope: !220, inlinedAt: !226)
!235 = !DILocalVariable(name: "self", arg: 1, scope: !236, file: !190, line: 325, type: !191)
!236 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h5594b8cf9d4b45f6E", scope: !191, file: !190, line: 325, type: !197, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !195, declaration: !200, retainedNodes: !237)
!237 = !{!235}
!238 = !DILocation(line: 325, column: 25, scope: !236, inlinedAt: !239)
!239 = !DILocation(line: 107, column: 22, scope: !228, inlinedAt: !234)
!240 = !DILocation(line: 1230, column: 13, scope: !145)
!241 = !DILocalVariable(name: "self", scope: !242, file: !205, line: 106, type: !146, align: 8)
!242 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hbd41b86b6528d008E", scope: !146, file: !205, line: 106, type: !243, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !155, declaration: !246, retainedNodes: !247)
!243 = !DISubroutineType(types: !244)
!244 = !{!245, !146}
!245 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut [u8; 8]", baseType: !116, size: 64, align: 64, dwarfAddressSpace: 0)
!246 = !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hbd41b86b6528d008E", scope: !146, file: !205, line: 106, type: !243, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !155)
!247 = !{!241}
!248 = !DILocation(line: 106, column: 25, scope: !242, inlinedAt: !249)
!249 = !DILocation(line: 1233, column: 52, scope: !145)
!250 = !DILocation(line: 139, column: 26, scope: !204, inlinedAt: !218)
!251 = !DILocation(line: 1230, column: 19, scope: !134)
!252 = !DILocalVariable(name: "self", arg: 1, scope: !253, file: !190, line: 325, type: !150)
!253 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h3ccf88b01662d895E", scope: !150, file: !190, line: 325, type: !254, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !155, declaration: !256, retainedNodes: !257)
!254 = !DISubroutineType(types: !255)
!255 = !{!245, !150}
!256 = !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h3ccf88b01662d895E", scope: !150, file: !190, line: 325, type: !254, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !155)
!257 = !{!252}
!258 = !DILocation(line: 325, column: 25, scope: !253, inlinedAt: !259)
!259 = !DILocation(line: 107, column: 22, scope: !242, inlinedAt: !249)
!260 = !DILocalVariable(name: "self", arg: 1, scope: !261, file: !190, line: 448, type: !150)
!261 = distinct !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h0fd686186d69bf6bE", scope: !150, file: !190, line: 448, type: !262, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !214, declaration: !264, retainedNodes: !265)
!262 = !DISubroutineType(types: !263)
!263 = !{!191, !150}
!264 = !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h0fd686186d69bf6bE", scope: !150, file: !190, line: 448, type: !262, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !214)
!265 = !{!260}
!266 = !DILocation(line: 448, column: 26, scope: !261, inlinedAt: !267)
!267 = !DILocation(line: 142, column: 53, scope: !204, inlinedAt: !218)
!268 = !DILocalVariable(name: "self", arg: 1, scope: !269, file: !190, line: 325, type: !150)
!269 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h3ccf88b01662d895E", scope: !150, file: !190, line: 325, type: !254, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !155, declaration: !256, retainedNodes: !270)
!270 = !{!268}
!271 = !DILocation(line: 325, column: 25, scope: !269, inlinedAt: !272)
!272 = !DILocation(line: 450, column: 46, scope: !261, inlinedAt: !267)
!273 = !DILocation(line: 1233, column: 48, scope: !145)
!274 = !DILocalVariable(name: "t", arg: 1, scope: !275, file: !179, line: 197, type: !154)
!275 = distinct !DISubprogram(name: "for_value_raw<[u8; 8]>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17hff407e2ce7358e28E", scope: !162, file: !179, line: 197, type: !276, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !155, declaration: !278, retainedNodes: !279)
!276 = !DISubroutineType(types: !277)
!277 = !{!162, !154}
!278 = !DISubprogram(name: "for_value_raw<[u8; 8]>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17hff407e2ce7358e28E", scope: !162, file: !179, line: 197, type: !276, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !155)
!279 = !{!274, !280, !282}
!280 = !DILocalVariable(name: "size", scope: !281, file: !179, line: 199, type: !9, align: 8)
!281 = distinct !DILexicalBlock(scope: !275, file: !179, line: 199, column: 9)
!282 = !DILocalVariable(name: "align", scope: !281, file: !179, line: 199, type: !9, align: 8)
!283 = !DILocation(line: 197, column: 50, scope: !275, inlinedAt: !284)
!284 = !DILocation(line: 1233, column: 26, scope: !145)
!285 = !DILocalVariable(name: "val", arg: 1, scope: !286, file: !111, line: 392, type: !154)
!286 = distinct !DISubprogram(name: "size_of_val_raw<[u8; 8]>", linkageName: "_ZN4core3mem15size_of_val_raw17h0e210f408ff95d5dE", scope: !112, file: !111, line: 392, type: !287, scopeLine: 392, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !155, retainedNodes: !289)
!287 = !DISubroutineType(types: !288)
!288 = !{!9, !154}
!289 = !{!285}
!290 = !DILocation(line: 392, column: 48, scope: !286, inlinedAt: !291)
!291 = !DILocation(line: 199, column: 39, scope: !275, inlinedAt: !284)
!292 = !DILocalVariable(name: "val", arg: 1, scope: !293, file: !111, line: 534, type: !154)
!293 = distinct !DISubprogram(name: "align_of_val_raw<[u8; 8]>", linkageName: "_ZN4core3mem16align_of_val_raw17h98c02df622de70b4E", scope: !112, file: !111, line: 534, type: !287, scopeLine: 534, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !155, retainedNodes: !294)
!294 = !{!292}
!295 = !DILocation(line: 534, column: 49, scope: !293, inlinedAt: !296)
!296 = !DILocation(line: 199, column: 64, scope: !275, inlinedAt: !284)
!297 = !DILocation(line: 394, column: 14, scope: !286, inlinedAt: !291)
!298 = !DILocation(line: 536, column: 14, scope: !293, inlinedAt: !296)
!299 = !DILocation(line: 199, column: 38, scope: !275, inlinedAt: !284)
!300 = !DILocation(line: 199, column: 14, scope: !281, inlinedAt: !284)
!301 = !DILocalVariable(name: "size", arg: 1, scope: !302, file: !179, line: 118, type: !9)
!302 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17hdf96982efb804970E", scope: !162, file: !179, line: 118, type: !303, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !23, declaration: !305, retainedNodes: !306)
!303 = !DISubroutineType(types: !304)
!304 = !{!162, !9, !9}
!305 = !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17hdf96982efb804970E", scope: !162, file: !179, line: 118, type: !303, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!306 = !{!301, !307}
!307 = !DILocalVariable(name: "align", arg: 2, scope: !302, file: !179, line: 118, type: !9)
!308 = !DILocation(line: 118, column: 51, scope: !302, inlinedAt: !309)
!309 = !DILocation(line: 201, column: 18, scope: !281, inlinedAt: !284)
!310 = !DILocation(line: 199, column: 20, scope: !281, inlinedAt: !284)
!311 = !DILocation(line: 118, column: 64, scope: !302, inlinedAt: !309)
!312 = !DILocalVariable(name: "align", arg: 1, scope: !313, file: !314, line: 77, type: !9)
!313 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h68ade01cd646838aE", scope: !168, file: !314, line: 77, type: !315, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !23, declaration: !317, retainedNodes: !318)
!314 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/alignment.rs", directory: "", checksumkind: CSK_MD5, checksum: "09998dabf99f2d06bc79b524351f25b6")
!315 = !DISubroutineType(types: !316)
!316 = !{!168, !9}
!317 = !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h68ade01cd646838aE", scope: !168, file: !314, line: 77, type: !315, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!318 = !{!312}
!319 = !DILocation(line: 77, column: 39, scope: !313, inlinedAt: !320)
!320 = !DILocation(line: 120, column: 40, scope: !302, inlinedAt: !309)
!321 = !DILocalVariable(name: "align", arg: 1, scope: !322, file: !314, line: 80, type: !9)
!322 = !DILexicalBlockFile(scope: !323, file: !314, discriminator: 0)
!323 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !325, file: !324, line: 2507, type: !327, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !23, retainedNodes: !329)
!324 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/intrinsics.rs", directory: "", checksumkind: CSK_MD5, checksum: "7539ce1ad5cc4da50c7ebea7f944cff0")
!325 = !DINamespace(name: "new_unchecked", scope: !326)
!326 = !DINamespace(name: "{impl#0}", scope: !36)
!327 = !DISubroutineType(types: !328)
!328 = !{null, !9}
!329 = !{!321}
!330 = !DILocation(line: 80, column: 13, scope: !322, inlinedAt: !331)
!331 = !DILocation(line: 2519, column: 13, scope: !332, inlinedAt: !320)
!332 = !DILexicalBlockFile(scope: !313, file: !324, discriminator: 0)
!333 = !DILocalVariable(name: "self", arg: 1, scope: !334, file: !335, line: 1267, type: !9)
!334 = !DILexicalBlockFile(scope: !336, file: !335, discriminator: 0)
!335 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "485b7f1260dde1d93a4b675baf0b06e5")
!336 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !338, file: !337, line: 2169, type: !340, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !23, retainedNodes: !343)
!337 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/uint_macros.rs", directory: "", checksumkind: CSK_MD5, checksum: "9f9a8c2611080e433b531f707b01187e")
!338 = !DINamespace(name: "{impl#11}", scope: !339)
!339 = !DINamespace(name: "num", scope: !30)
!340 = !DISubroutineType(types: !341)
!341 = !{!342, !9}
!342 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!343 = !{!333}
!344 = !DILocation(line: 1267, column: 5, scope: !334, inlinedAt: !345)
!345 = !DILocation(line: 82, column: 41, scope: !322, inlinedAt: !331)
!346 = !DILocalVariable(name: "self", arg: 1, scope: !347, file: !335, line: 1267, type: !9)
!347 = !DILexicalBlockFile(scope: !348, file: !335, discriminator: 0)
!348 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !338, file: !337, line: 106, type: !349, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !23, retainedNodes: !352)
!349 = !DISubroutineType(types: !350)
!350 = !{!351, !9}
!351 = !DIBasicType(name: "u32", size: 32, encoding: DW_ATE_unsigned)
!352 = !{!346}
!353 = !DILocation(line: 1267, column: 5, scope: !347, inlinedAt: !354)
!354 = !DILocation(line: 2170, column: 18, scope: !336, inlinedAt: !345)
!355 = !DILocation(line: 120, column: 18, scope: !302, inlinedAt: !309)
!356 = !DILocation(line: 129, column: 9, scope: !178, inlinedAt: !187)
!357 = !DILocation(line: 1234, column: 16, scope: !161)
!358 = !DILocation(line: 1234, column: 13, scope: !161)
!359 = !DILocation(line: 450, column: 41, scope: !261, inlinedAt: !267)
!360 = !DILocalVariable(name: "ptr", arg: 1, scope: !361, file: !190, line: 197, type: !199)
!361 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17ha56ae210c7724b4fE", scope: !191, file: !190, line: 197, type: !362, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !195, declaration: !364, retainedNodes: !365)
!362 = !DISubroutineType(types: !363)
!363 = !{!191, !199}
!364 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17ha56ae210c7724b4fE", scope: !191, file: !190, line: 197, type: !362, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !195)
!365 = !{!360}
!366 = !DILocation(line: 197, column: 39, scope: !361, inlinedAt: !367)
!367 = !DILocation(line: 450, column: 18, scope: !261, inlinedAt: !267)
!368 = !DILocalVariable(name: "ptr", arg: 1, scope: !369, file: !190, line: 200, type: !199)
!369 = !DILexicalBlockFile(scope: !370, file: !190, discriminator: 0)
!370 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17hf655109a0fecb714E", scope: !371, file: !324, line: 2507, type: !373, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !195, retainedNodes: !375)
!371 = !DINamespace(name: "new_unchecked", scope: !372)
!372 = !DINamespace(name: "{impl#3}", scope: !151)
!373 = !DISubroutineType(types: !374)
!374 = !{null, !199}
!375 = !{!368}
!376 = !DILocation(line: 200, column: 13, scope: !369, inlinedAt: !377)
!377 = !DILocation(line: 2519, column: 13, scope: !378, inlinedAt: !367)
!378 = !DILexicalBlockFile(scope: !361, file: !324, discriminator: 0)
!379 = !DILocalVariable(name: "self", arg: 1, scope: !380, file: !381, line: 34, type: !199)
!380 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hf09dce156d9aeb87E", scope: !382, file: !381, line: 34, type: !384, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !195, retainedNodes: !386)
!381 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mut_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "eda7c59918c57fd8d0dc6c8dafe7fdbe")
!382 = !DINamespace(name: "{impl#0}", scope: !383)
!383 = !DINamespace(name: "mut_ptr", scope: !37)
!384 = !DISubroutineType(types: !385)
!385 = !{!342, !199}
!386 = !{!379}
!387 = !DILocation(line: 34, column: 26, scope: !380, inlinedAt: !388)
!388 = !DILocation(line: 200, column: 138, scope: !369, inlinedAt: !377)
!389 = !DILocation(line: 201, column: 13, scope: !361, inlinedAt: !367)
!390 = !DILocation(line: 326, column: 9, scope: !189, inlinedAt: !203)
!391 = !DILocalVariable(name: "ptr", arg: 1, scope: !392, file: !205, line: 88, type: !199)
!392 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h9fab36d4cab5981cE", scope: !208, file: !205, line: 88, type: !393, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !195, declaration: !395, retainedNodes: !396)
!393 = !DISubroutineType(types: !394)
!394 = !{!208, !199}
!395 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h9fab36d4cab5981cE", scope: !208, file: !205, line: 88, type: !393, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !195)
!396 = !{!391}
!397 = !DILocation(line: 88, column: 39, scope: !392, inlinedAt: !398)
!398 = !DILocation(line: 142, column: 18, scope: !204, inlinedAt: !218)
!399 = !DILocalVariable(name: "ptr", arg: 1, scope: !400, file: !190, line: 197, type: !199)
!400 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17ha56ae210c7724b4fE", scope: !191, file: !190, line: 197, type: !362, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !195, declaration: !364, retainedNodes: !401)
!401 = !{!399}
!402 = !DILocation(line: 197, column: 39, scope: !400, inlinedAt: !403)
!403 = !DILocation(line: 90, column: 36, scope: !392, inlinedAt: !398)
!404 = !DILocalVariable(name: "ptr", arg: 1, scope: !405, file: !190, line: 200, type: !199)
!405 = !DILexicalBlockFile(scope: !406, file: !190, discriminator: 0)
!406 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17hf655109a0fecb714E", scope: !371, file: !324, line: 2507, type: !373, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !195, retainedNodes: !407)
!407 = !{!404}
!408 = !DILocation(line: 200, column: 13, scope: !405, inlinedAt: !409)
!409 = !DILocation(line: 2519, column: 13, scope: !410, inlinedAt: !403)
!410 = !DILexicalBlockFile(scope: !400, file: !324, discriminator: 0)
!411 = !DILocalVariable(name: "self", arg: 1, scope: !412, file: !381, line: 34, type: !199)
!412 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hf09dce156d9aeb87E", scope: !382, file: !381, line: 34, type: !384, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !195, retainedNodes: !413)
!413 = !{!411}
!414 = !DILocation(line: 34, column: 26, scope: !412, inlinedAt: !415)
!415 = !DILocation(line: 200, column: 138, scope: !405, inlinedAt: !409)
!416 = !DILocation(line: 201, column: 13, scope: !400, inlinedAt: !403)
!417 = !DILocation(line: 326, column: 9, scope: !236, inlinedAt: !239)
!418 = !DILocalVariable(name: "ptr", arg: 1, scope: !419, file: !190, line: 197, type: !199)
!419 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17ha56ae210c7724b4fE", scope: !191, file: !190, line: 197, type: !362, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !195, declaration: !364, retainedNodes: !420)
!420 = !{!418}
!421 = !DILocation(line: 197, column: 39, scope: !419, inlinedAt: !422)
!422 = !DILocation(line: 799, column: 18, scope: !220, inlinedAt: !226)
!423 = !DILocalVariable(name: "ptr", arg: 1, scope: !424, file: !190, line: 200, type: !199)
!424 = !DILexicalBlockFile(scope: !425, file: !190, discriminator: 0)
!425 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17hf655109a0fecb714E", scope: !371, file: !324, line: 2507, type: !373, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !195, retainedNodes: !426)
!426 = !{!423}
!427 = !DILocation(line: 200, column: 13, scope: !424, inlinedAt: !428)
!428 = !DILocation(line: 2519, column: 13, scope: !429, inlinedAt: !422)
!429 = !DILexicalBlockFile(scope: !419, file: !324, discriminator: 0)
!430 = !DILocalVariable(name: "self", arg: 1, scope: !431, file: !381, line: 34, type: !199)
!431 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hf09dce156d9aeb87E", scope: !382, file: !381, line: 34, type: !384, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !195, retainedNodes: !432)
!432 = !{!430}
!433 = !DILocation(line: 34, column: 26, scope: !431, inlinedAt: !434)
!434 = !DILocation(line: 200, column: 138, scope: !424, inlinedAt: !428)
!435 = !DILocation(line: 201, column: 13, scope: !419, inlinedAt: !422)
!436 = !DILocation(line: 1235, column: 17, scope: !161)
!437 = !{i64 1, i64 -9223372036854775807}
!438 = !DILocation(line: 1238, column: 6, scope: !134)
!439 = distinct !DISubprogram(name: "black_box<*mut core::ffi::c_void>", linkageName: "_ZN4core4hint9black_box17hfd45aa35f2d40a22E", scope: !441, file: !440, line: 292, type: !442, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !447, retainedNodes: !445)
!440 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/hint.rs", directory: "", checksumkind: CSK_MD5, checksum: "abfb30215b829e2044a72c49db9551bc")
!441 = !DINamespace(name: "hint", scope: !30)
!442 = !DISubroutineType(types: !443)
!443 = !{!444, !444}
!444 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::ffi::c_void", baseType: !28, size: 64, align: 64, dwarfAddressSpace: 0)
!445 = !{!446}
!446 = !DILocalVariable(name: "dummy", arg: 1, scope: !439, file: !440, line: 292, type: !444)
!447 = !{!448}
!448 = !DITemplateTypeParameter(name: "T", type: !444)
!449 = !DILocation(line: 292, column: 27, scope: !439)
!450 = !DILocation(line: 293, column: 5, scope: !439)
!451 = !{i32 337467}
!452 = !DILocation(line: 294, column: 2, scope: !439)
!453 = distinct !DISubprogram(name: "main", linkageName: "_ZN37b51_memmove_dynamic_extent_may_effect4main17hdd3a984d43b95823E", scope: !455, file: !454, line: 9, type: !21, scopeLine: 9, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !25, templateParams: !23, retainedNodes: !456)
!454 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "df7d7cfd4b14a1636e773194a0c914e5")
!455 = !DINamespace(name: "b51_memmove_dynamic_extent_may_effect", scope: null)
!456 = !{!457, !459, !461}
!457 = !DILocalVariable(name: "src", scope: !458, file: !454, line: 10, type: !115, align: 8)
!458 = distinct !DILexicalBlock(scope: !453, file: !454, line: 10, column: 5)
!459 = !DILocalVariable(name: "dst", scope: !460, file: !454, line: 11, type: !115, align: 8)
!460 = distinct !DILexicalBlock(scope: !458, file: !454, line: 11, column: 5)
!461 = !DILocalVariable(name: "count", scope: !462, file: !454, line: 12, type: !9, align: 8)
!462 = distinct !DILexicalBlock(scope: !460, file: !454, line: 12, column: 5)
!463 = !DILocation(line: 10, column: 9, scope: !458)
!464 = !DILocation(line: 11, column: 9, scope: !460)
!465 = !DILocation(line: 10, column: 9, scope: !453)
!466 = !DILocation(line: 10, column: 24, scope: !453)
!467 = !DILocation(line: 10, column: 15, scope: !453)
!468 = !DILocalVariable(name: "x", arg: 1, scope: !469, file: !135, line: 215, type: !116)
!469 = distinct !DISubprogram(name: "new<[u8; 8]>", linkageName: "_ZN5alloc5boxed12Box$LT$T$GT$3new17h9d66865e1c2b6c62E", scope: !470, file: !135, line: 215, type: !471, scopeLine: 215, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !155, retainedNodes: !473)
!470 = !DINamespace(name: "{impl#0}", scope: !137)
!471 = !DISubroutineType(types: !472)
!472 = !{!115, !116}
!473 = !{!468}
!474 = !DILocation(line: 215, column: 16, scope: !469, inlinedAt: !475)
!475 = distinct !DILocation(line: 10, column: 15, scope: !453)
!476 = !DILocation(line: 217, column: 9, scope: !469, inlinedAt: !475)
!477 = !DILocation(line: 215, column: 5, scope: !469, inlinedAt: !475)
!478 = !DILocation(line: 217, column: 18, scope: !469, inlinedAt: !475)
!479 = !DILocation(line: 11, column: 28, scope: !458)
!480 = !DILocation(line: 11, column: 19, scope: !458)
!481 = !DILocation(line: 215, column: 16, scope: !469, inlinedAt: !482)
!482 = distinct !DILocation(line: 11, column: 19, scope: !458)
!483 = !DILocation(line: 217, column: 9, scope: !469, inlinedAt: !482)
!484 = !DILocation(line: 215, column: 5, scope: !469, inlinedAt: !482)
!485 = !DILocation(line: 217, column: 18, scope: !469, inlinedAt: !482)
!486 = !DILocation(line: 218, column: 6, scope: !469, inlinedAt: !482)
!487 = !DILocation(line: 22, column: 1, scope: !453)
!488 = !{i8 0, i8 2}
!489 = !DILocation(line: 11, column: 37, scope: !458)
!490 = !DILocation(line: 12, column: 17, scope: !460)
!491 = !DILocation(line: 22, column: 1, scope: !458)
!492 = !DILocation(line: 12, column: 9, scope: !462)
!493 = !DILocation(line: 15, column: 13, scope: !462)
!494 = !DILocalVariable(name: "self", arg: 1, scope: !495, file: !496, line: 765, type: !501)
!495 = distinct !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core5slice29_$LT$impl$u20$$u5b$T$u5d$$GT$10as_mut_ptr17h5b07fdba23fc8191E", scope: !497, file: !496, line: 765, type: !499, scopeLine: 765, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !195, retainedNodes: !506)
!496 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/slice/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "0e4d4565deba429279dd63f12c3964fc")
!497 = !DINamespace(name: "{impl#0}", scope: !498)
!498 = !DINamespace(name: "slice", scope: !30)
!499 = !DISubroutineType(types: !500)
!500 = !{!199, !501}
!501 = !DICompositeType(tag: DW_TAG_structure_type, name: "&mut [u8]", file: !2, size: 128, align: 64, elements: !502, templateParams: !23, identifier: "5acbf15c847666982b641ea58cf98317")
!502 = !{!503, !505}
!503 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !501, file: !2, baseType: !504, size: 64, align: 64)
!504 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !31, size: 64, align: 64, dwarfAddressSpace: 0)
!505 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !501, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!506 = !{!494}
!507 = !DILocation(line: 765, column: 29, scope: !495, inlinedAt: !508)
!508 = distinct !DILocation(line: 15, column: 13, scope: !462)
!509 = !DILocation(line: 767, column: 6, scope: !495, inlinedAt: !508)
!510 = !DILocalVariable(name: "self", arg: 1, scope: !511, file: !381, line: 58, type: !199)
!511 = distinct !DISubprogram(name: "cast<u8, core::ffi::c_void>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17hf7ce98efe5a9f2a7E", scope: !382, file: !381, line: 58, type: !512, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !515, retainedNodes: !514)
!512 = !DISubroutineType(types: !513)
!513 = !{!444, !199}
!514 = !{!510}
!515 = !{!196, !516}
!516 = !DITemplateTypeParameter(name: "U", type: !28)
!517 = !DILocation(line: 58, column: 26, scope: !511, inlinedAt: !518)
!518 = distinct !DILocation(line: 15, column: 13, scope: !462)
!519 = !DILocation(line: 60, column: 6, scope: !511, inlinedAt: !518)
!520 = !DILocation(line: 16, column: 13, scope: !462)
!521 = !DILocalVariable(name: "self", arg: 1, scope: !522, file: !496, line: 735, type: !525)
!522 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core5slice29_$LT$impl$u20$$u5b$T$u5d$$GT$6as_ptr17h51460bce86db60a5E", scope: !497, file: !496, line: 735, type: !523, scopeLine: 735, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !195, retainedNodes: !529)
!523 = !DISubroutineType(types: !524)
!524 = !{!194, !525}
!525 = !DICompositeType(tag: DW_TAG_structure_type, name: "&[u8]", file: !2, size: 128, align: 64, elements: !526, templateParams: !23, identifier: "4f7d759e2003ffb713a77bd933fd0146")
!526 = !{!527, !528}
!527 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !525, file: !2, baseType: !504, size: 64, align: 64)
!528 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !525, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!529 = !{!521}
!530 = !DILocation(line: 735, column: 25, scope: !522, inlinedAt: !531)
!531 = distinct !DILocation(line: 16, column: 13, scope: !462)
!532 = !DILocation(line: 737, column: 6, scope: !522, inlinedAt: !531)
!533 = !DILocalVariable(name: "self", arg: 1, scope: !534, file: !535, line: 59, type: !194)
!534 = distinct !DISubprogram(name: "cast<u8, core::ffi::c_void>", linkageName: "_ZN4core3ptr9const_ptr33_$LT$impl$u20$$BP$const$u20$T$GT$4cast17hed2d6068cfe1b4e7E", scope: !536, file: !535, line: 59, type: !538, scopeLine: 59, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !515, retainedNodes: !541)
!535 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/const_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "e1bff70015183f22ab04002807588cb8")
!536 = !DINamespace(name: "{impl#0}", scope: !537)
!537 = !DINamespace(name: "const_ptr", scope: !37)
!538 = !DISubroutineType(types: !539)
!539 = !{!540, !194}
!540 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const core::ffi::c_void", baseType: !28, size: 64, align: 64, dwarfAddressSpace: 0)
!541 = !{!533}
!542 = !DILocation(line: 59, column: 26, scope: !534, inlinedAt: !543)
!543 = distinct !DILocation(line: 16, column: 13, scope: !462)
!544 = !DILocation(line: 61, column: 6, scope: !534, inlinedAt: !543)
!545 = !DILocation(line: 14, column: 19, scope: !462)
!546 = !DILocation(line: 14, column: 9, scope: !462)
!547 = !DILocation(line: 20, column: 10, scope: !462)
!548 = !{i64 1}
!549 = !DILocation(line: 20, column: 5, scope: !462)
!550 = !DILocation(line: 21, column: 10, scope: !462)
!551 = !DILocation(line: 21, column: 5, scope: !462)
!552 = !DILocation(line: 22, column: 2, scope: !453)
!553 = !DILocation(line: 9, column: 1, scope: !453)
