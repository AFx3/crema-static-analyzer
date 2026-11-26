; ModuleID = 'rusty-main-module'
source_filename = "rusty-main-module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::marker::PhantomData<[u8; 8]>" = type {}

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h8940684b73bfbbe4E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h5d97d7a190a53f29E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h45bfcb49e60903c3E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h45bfcb49e60903c3E" }>, align 8, !dbg !0
@alloc_38a9d1c1fccd92e612dd2762da060982 = private unnamed_addr constant <{}> zeroinitializer, align 1
@__rust_no_alloc_shim_is_unstable = external global i8
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h8940684b73bfbbe4E"(ptr align 8) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h5d97d7a190a53f29E"(ptr) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h45bfcb49e60903c3E"(ptr align 8) unnamed_addr #0

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #2

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3mem4drop17h1d95d21695cd0b1fE(ptr align 1 %0) unnamed_addr #0 !dbg !104 {
start:
  %_x = alloca ptr, align 8
  store ptr %0, ptr %_x, align 8
  call void @llvm.dbg.declare(metadata ptr %_x, metadata !115, metadata !DIExpression()), !dbg !118
  call void @"_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17hd990903c4e64135dE"(ptr align 8 %_x), !dbg !119
  ret void, !dbg !120
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17hd990903c4e64135dE"(ptr align 8 %_1) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !121 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !127, metadata !DIExpression()), !dbg !128
  %_6 = load ptr, ptr %_1, align 8, !dbg !128, !noundef !23
  br label %bb3, !dbg !128

bb3:                                              ; preds = %start
  call void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hba6925a51d5fda2aE"(ptr align 8 %_1), !dbg !128
  ret void, !dbg !128

bb4:                                              ; No predecessors!
  invoke void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hba6925a51d5fda2aE"(ptr align 8 %_1) #6
          to label %bb1 unwind label %terminate, !dbg !128

terminate:                                        ; preds = %bb4
  %1 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %2 = extractvalue { ptr, i32 } %1, 0
  %3 = extractvalue { ptr, i32 } %1, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #7, !dbg !128
  unreachable, !dbg !128

bb1:                                              ; preds = %bb4
  %4 = load ptr, ptr %0, align 8, !dbg !128, !noundef !23
  %5 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !128
  %6 = load i32, ptr %5, align 8, !dbg !128, !noundef !23
  %7 = insertvalue { ptr, i32 } poison, ptr %4, 0, !dbg !128
  %8 = insertvalue { ptr, i32 } %7, i32 %6, 1, !dbg !128
  resume { ptr, i32 } %8, !dbg !128
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hba6925a51d5fda2aE"(ptr align 8 %self) unnamed_addr #0 !dbg !129 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !138, metadata !DIExpression()), !dbg !170
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !155, metadata !DIExpression()), !dbg !171
  store ptr %layout, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !172, metadata !DIExpression()), !dbg !181
  call void @llvm.dbg.declare(metadata ptr %self1, metadata !183, metadata !DIExpression()), !dbg !197
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !214, metadata !DIExpression()), !dbg !220
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !222, metadata !DIExpression()), !dbg !228
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !230, metadata !DIExpression()), !dbg !233
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !222, metadata !DIExpression()), !dbg !228
  call void @llvm.dbg.declare(metadata ptr %unique.dbg.spill, metadata !214, metadata !DIExpression()), !dbg !220
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !139, metadata !DIExpression()), !dbg !235
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !236, metadata !DIExpression()), !dbg !243
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !212, metadata !DIExpression()), !dbg !245
  %ptr = load ptr, ptr %self, align 8, !dbg !246, !nonnull !23, !noundef !23
  store ptr %ptr, ptr %ptr.dbg.spill3, align 8, !dbg !246
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !139, metadata !DIExpression()), !dbg !235
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !236, metadata !DIExpression()), !dbg !243
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !247, metadata !DIExpression()), !dbg !253
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !212, metadata !DIExpression()), !dbg !245
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !255, metadata !DIExpression()), !dbg !261
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !263, metadata !DIExpression()), !dbg !266
  store ptr %ptr, ptr %t.dbg.spill, align 8, !dbg !268
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !269, metadata !DIExpression()), !dbg !278
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !280, metadata !DIExpression()), !dbg !285
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !287, metadata !DIExpression()), !dbg !290
  store i64 8, ptr %1, align 8, !dbg !292
  %_10 = load i64, ptr %1, align 8, !dbg !292, !noundef !23
  store i64 1, ptr %0, align 8, !dbg !293
  %_11 = load i64, ptr %0, align 8, !dbg !293, !noundef !23
  store i64 %_10, ptr %size.dbg.spill, align 8, !dbg !294
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !275, metadata !DIExpression()), !dbg !295
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !296, metadata !DIExpression()), !dbg !303
  store i64 %_11, ptr %align.dbg.spill, align 8, !dbg !294
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !277, metadata !DIExpression()), !dbg !305
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !302, metadata !DIExpression()), !dbg !306
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !307, metadata !DIExpression()), !dbg !314
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !316, metadata !DIExpression()), !dbg !325
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !328, metadata !DIExpression()), !dbg !339
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !341, metadata !DIExpression()), !dbg !348
  %2 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !350
  store i64 %_10, ptr %2, align 8, !dbg !350
  store i64 %_11, ptr %layout, align 8, !dbg !350
  %3 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !351
  %_5 = load i64, ptr %3, align 8, !dbg !351, !noundef !23
  %4 = icmp eq i64 %_5, 0, !dbg !352
  br i1 %4, label %bb3, label %bb1, !dbg !352

bb3:                                              ; preds = %start
  br label %bb4, !dbg !353

bb1:                                              ; preds = %start
  store ptr %ptr, ptr %ptr.dbg.spill4, align 8, !dbg !354
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !355, metadata !DIExpression()), !dbg !361
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !363, metadata !DIExpression()), !dbg !371
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !374, metadata !DIExpression()), !dbg !382
  store ptr %ptr, ptr %self1, align 8, !dbg !384
  %_22 = load ptr, ptr %self1, align 8, !dbg !385, !noundef !23
  store ptr %_22, ptr %ptr.dbg.spill5, align 8, !dbg !385
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !386, metadata !DIExpression()), !dbg !392
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !394, metadata !DIExpression()), !dbg !397
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !399, metadata !DIExpression()), !dbg !403
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !406, metadata !DIExpression()), !dbg !409
  store ptr %_22, ptr %unique, align 8, !dbg !411
  %_27 = load ptr, ptr %unique, align 8, !dbg !412, !noundef !23
  store ptr %_27, ptr %ptr.dbg.spill6, align 8, !dbg !412
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !413, metadata !DIExpression()), !dbg !416
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !418, metadata !DIExpression()), !dbg !422
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !425, metadata !DIExpression()), !dbg !428
  store ptr %_27, ptr %_8, align 8, !dbg !430
  %5 = load ptr, ptr %_8, align 8, !dbg !431, !nonnull !23, !noundef !23
  %6 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !431
  %7 = load i64, ptr %6, align 8, !dbg !431, !range !432, !noundef !23
  %8 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !431
  %9 = load i64, ptr %8, align 8, !dbg !431, !noundef !23
  call void @__global__dealloc_rusty(ptr align 1 %self, ptr %5, i64 %7, i64 %9), !dbg !431
  br label %bb4, !dbg !353

bb4:                                              ; preds = %bb1, %bb3
  ret void, !dbg !433
}

; Function Attrs: cold noinline noreturn nounwind nonlazybind uwtable
declare void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() unnamed_addr #3

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @__global__dealloc_rusty(ptr align 1, ptr, i64, i64) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local i32 @_ZN4core4hint9black_box17h1ce1c573f4278730E(i32) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
define internal void @_ZN29b13_memcmp_two_pointer_argmem4main17h554353ef7bfcc74eE() unnamed_addr #2 personality ptr @rust_eh_personality !dbg !434 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %1 = alloca i64, align 8
  %x.i3 = alloca [8 x i8], align 1
  %2 = alloca { ptr, i32 }, align 8
  %3 = alloca i64, align 8
  %x.i = alloca [8 x i8], align 1
  %self.dbg.spill.i2 = alloca { ptr, i64 }, align 8
  %self.dbg.spill.i = alloca { ptr, i64 }, align 8
  %4 = alloca { ptr, i32 }, align 8
  %_20 = alloca i8, align 1
  %_19 = alloca i8, align 1
  %_4 = alloca [8 x i8], align 1
  %b = alloca ptr, align 8
  %_2 = alloca [8 x i8], align 1
  %a = alloca ptr, align 8
  call void @llvm.dbg.declare(metadata ptr %a, metadata !438, metadata !DIExpression()), !dbg !442
  call void @llvm.dbg.declare(metadata ptr %b, metadata !440, metadata !DIExpression()), !dbg !443
  store i8 0, ptr %_20, align 1, !dbg !444
  store i8 0, ptr %_19, align 1, !dbg !444
  %5 = getelementptr inbounds [8 x i8], ptr %_2, i64 0, i64 0, !dbg !445
  call void @llvm.memset.p0.i64(ptr align 1 %5, i8 1, i64 8, i1 false), !dbg !445
  store i8 1, ptr %_20, align 1, !dbg !446
  %6 = load i64, ptr %_2, align 1, !dbg !446
  store i64 %6, ptr %1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %x.i3, ptr align 8 %1, i64 8, i1 false)
  call void @llvm.dbg.declare(metadata ptr %x.i3, metadata !447, metadata !DIExpression()), !dbg !453
  %_4.i4 = invoke ptr @_ZN5alloc5alloc15exchange_malloc_rusty(i64 8, i64 1)
          to label %"_ZN5alloc5boxed12Box$LT$T$GT$3new17he0a5f8c83b339163E.exit6" unwind label %cleanup.i5, !dbg !455

cleanup.i5:                                       ; preds = %start
  %7 = landingpad { ptr, i32 }
          cleanup
  %8 = extractvalue { ptr, i32 } %7, 0
  %9 = extractvalue { ptr, i32 } %7, 1
  store ptr %8, ptr %0, align 8
  %10 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1
  store i32 %9, ptr %10, align 8
  %11 = load ptr, ptr %0, align 8, !dbg !456, !noundef !23
  %12 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !456
  %13 = load i32, ptr %12, align 8, !dbg !456, !noundef !23
  %14 = insertvalue { ptr, i32 } poison, ptr %11, 0, !dbg !456
  %15 = insertvalue { ptr, i32 } %14, i32 %13, 1, !dbg !456
  resume { ptr, i32 } %15, !dbg !456

"_ZN5alloc5boxed12Box$LT$T$GT$3new17he0a5f8c83b339163E.exit6": ; preds = %start
  %16 = load <8 x i8>, ptr %x.i3, align 1, !dbg !457
  store <8 x i8> %16, ptr %_4.i4, align 1, !dbg !457
  store ptr %_4.i4, ptr %a, align 8, !dbg !446
  %17 = getelementptr inbounds [8 x i8], ptr %_4, i64 0, i64 0, !dbg !458
  call void @llvm.memset.p0.i64(ptr align 1 %17, i8 2, i64 8, i1 false), !dbg !458
  %18 = load i64, ptr %_4, align 1, !dbg !459
  store i64 %18, ptr %3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %x.i, ptr align 8 %3, i64 8, i1 false)
  call void @llvm.dbg.declare(metadata ptr %x.i, metadata !447, metadata !DIExpression()), !dbg !460
  %_4.i = invoke ptr @_ZN5alloc5alloc15exchange_malloc_rusty(i64 8, i64 1)
          to label %"_ZN5alloc5boxed12Box$LT$T$GT$3new17he0a5f8c83b339163E.exit" unwind label %cleanup.i, !dbg !462

cleanup.i:                                        ; preds = %"_ZN5alloc5boxed12Box$LT$T$GT$3new17he0a5f8c83b339163E.exit6"
  %19 = landingpad { ptr, i32 }
          cleanup
  %20 = extractvalue { ptr, i32 } %19, 0
  %21 = extractvalue { ptr, i32 } %19, 1
  store ptr %20, ptr %2, align 8
  %22 = getelementptr inbounds { ptr, i32 }, ptr %2, i32 0, i32 1
  store i32 %21, ptr %22, align 8
  %23 = load ptr, ptr %2, align 8, !dbg !463, !noundef !23
  %24 = getelementptr inbounds { ptr, i32 }, ptr %2, i32 0, i32 1, !dbg !463
  %25 = load i32, ptr %24, align 8, !dbg !463, !noundef !23
  %26 = insertvalue { ptr, i32 } poison, ptr %23, 0, !dbg !463
  %27 = insertvalue { ptr, i32 } %26, i32 %25, 1, !dbg !463
  br label %cleanup.body

"_ZN5alloc5boxed12Box$LT$T$GT$3new17he0a5f8c83b339163E.exit": ; preds = %"_ZN5alloc5boxed12Box$LT$T$GT$3new17he0a5f8c83b339163E.exit6"
  %28 = load <8 x i8>, ptr %x.i, align 1, !dbg !464
  store <8 x i8> %28, ptr %_4.i, align 1, !dbg !464
  br label %bb2, !dbg !465

bb13:                                             ; preds = %bb10, %bb11, %cleanup.body
  %29 = load i8, ptr %_20, align 1, !dbg !466, !range !467, !noundef !23
  %30 = trunc i8 %29 to i1, !dbg !466
  br i1 %30, label %bb12, label %bb9, !dbg !466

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
  br label %bb13

bb2:                                              ; preds = %"_ZN5alloc5boxed12Box$LT$T$GT$3new17he0a5f8c83b339163E.exit"
  store ptr %_4.i, ptr %b, align 8, !dbg !459
  store i8 1, ptr %_19, align 1, !dbg !468
  %_21 = load ptr, ptr %a, align 8, !dbg !469, !noundef !23
  store ptr %_21, ptr %self.dbg.spill.i2, align 8
  %36 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill.i2, i32 0, i32 1
  store i64 8, ptr %36, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill.i2, metadata !470, metadata !DIExpression()), !dbg !483
  br label %bb3, !dbg !485

bb11:                                             ; preds = %cleanup1
  %37 = load i8, ptr %_19, align 1, !dbg !486, !range !467, !noundef !23
  %38 = trunc i8 %37 to i1, !dbg !486
  br i1 %38, label %bb10, label %bb13, !dbg !486

cleanup1:                                         ; preds = %bb7, %bb6, %bb5, %bb4
  %39 = landingpad { ptr, i32 }
          cleanup
  %40 = extractvalue { ptr, i32 } %39, 0
  %41 = extractvalue { ptr, i32 } %39, 1
  %42 = getelementptr inbounds { ptr, i32 }, ptr %4, i32 0, i32 0
  store ptr %40, ptr %42, align 8
  %43 = getelementptr inbounds { ptr, i32 }, ptr %4, i32 0, i32 1
  store i32 %41, ptr %43, align 8
  br label %bb11

bb3:                                              ; preds = %bb2
  %_22 = load ptr, ptr %b, align 8, !dbg !487, !noundef !23
  store ptr %_22, ptr %self.dbg.spill.i, align 8
  %44 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill.i, i32 0, i32 1
  store i64 8, ptr %44, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill.i, metadata !470, metadata !DIExpression()), !dbg !488
  br label %bb4, !dbg !490

bb4:                                              ; preds = %bb3
  %_6 = invoke i32 @memcmp(ptr %_21, ptr %_22, i64 8)
          to label %bb5 unwind label %cleanup1, !dbg !491

bb5:                                              ; preds = %bb4
  %_5 = invoke i32 @_ZN4core4hint9black_box17h1ce1c573f4278730E(i32 %_6)
          to label %bb6 unwind label %cleanup1, !dbg !492

bb6:                                              ; preds = %bb5
  store i8 0, ptr %_20, align 1, !dbg !493
  %_16 = load ptr, ptr %a, align 8, !dbg !493, !nonnull !23, !align !494, !noundef !23
  invoke void @_ZN4core3mem4drop17h1d95d21695cd0b1fE(ptr align 1 %_16)
          to label %bb7 unwind label %cleanup1, !dbg !495

bb7:                                              ; preds = %bb6
  store i8 0, ptr %_19, align 1, !dbg !496
  %_18 = load ptr, ptr %b, align 8, !dbg !496, !nonnull !23, !align !494, !noundef !23
  invoke void @_ZN4core3mem4drop17h1d95d21695cd0b1fE(ptr align 1 %_18)
          to label %bb8 unwind label %cleanup1, !dbg !497

bb8:                                              ; preds = %bb7
  store i8 0, ptr %_19, align 1, !dbg !486
  store i8 0, ptr %_20, align 1, !dbg !466
  ret void, !dbg !498

bb10:                                             ; preds = %bb11
  invoke void @"_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17hd990903c4e64135dE"(ptr align 8 %b) #6
          to label %bb13 unwind label %terminate, !dbg !486

terminate:                                        ; preds = %bb12, %bb10
  %45 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %46 = extractvalue { ptr, i32 } %45, 0
  %47 = extractvalue { ptr, i32 } %45, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #7, !dbg !499
  unreachable, !dbg !499

bb9:                                              ; preds = %bb12, %bb13
  %48 = load ptr, ptr %4, align 8, !dbg !499, !noundef !23
  %49 = getelementptr inbounds { ptr, i32 }, ptr %4, i32 0, i32 1, !dbg !499
  %50 = load i32, ptr %49, align 8, !dbg !499, !noundef !23
  %51 = insertvalue { ptr, i32 } poison, ptr %48, 0, !dbg !499
  %52 = insertvalue { ptr, i32 } %51, i32 %50, 1, !dbg !499
  resume { ptr, i32 } %52, !dbg !499

bb12:                                             ; preds = %bb13
  invoke void @"_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17hd990903c4e64135dE"(ptr align 8 %a) #6
          to label %bb9 unwind label %terminate, !dbg !466
}

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #4

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #5

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local ptr @_ZN5alloc5alloc15exchange_malloc_rusty(i64, i64) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare i32 @memcmp(ptr, ptr, i64) unnamed_addr #2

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
!26 = !DIFile(filename: "src/main.rs/@/4wam7zx3x7hxkzmo", directory: "/tmp/project")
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
!104 = distinct !DISubprogram(name: "drop<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN4core3mem4drop17h1d95d21695cd0b1fE", scope: !106, file: !105, line: 987, type: !107, scopeLine: 987, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !116, retainedNodes: !114)
!105 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "649b5410b75659e664abe347c740dcc3")
!106 = !DINamespace(name: "mem", scope: !31)
!107 = !DISubroutineType(types: !108)
!108 = !{null, !109}
!109 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "alloc::boxed::Box<[u8; 8], alloc::alloc::Global>", baseType: !110, size: 64, align: 64, dwarfAddressSpace: 0)
!110 = !DICompositeType(tag: DW_TAG_array_type, baseType: !111, size: 64, align: 8, elements: !112)
!111 = !DIBasicType(name: "u8", size: 8, encoding: DW_ATE_unsigned)
!112 = !{!113}
!113 = !DISubrange(count: 8, lowerBound: 0)
!114 = !{!115}
!115 = !DILocalVariable(name: "_x", arg: 1, scope: !104, file: !105, line: 987, type: !109)
!116 = !{!117}
!117 = !DITemplateTypeParameter(name: "T", type: !109)
!118 = !DILocation(line: 987, column: 16, scope: !104)
!119 = !DILocation(line: 987, column: 24, scope: !104)
!120 = !DILocation(line: 987, column: 25, scope: !104)
!121 = distinct !DISubprogram(name: "drop_in_place<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17hd990903c4e64135dE", scope: !30, file: !122, line: 497, type: !123, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !116, retainedNodes: !126)
!122 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "dfdd5a2e45dc68ca91fd8b633881a6d6")
!123 = !DISubroutineType(types: !124)
!124 = !{null, !125}
!125 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::boxed::Box<[u8; 8], alloc::alloc::Global>", baseType: !109, size: 64, align: 64, dwarfAddressSpace: 0)
!126 = !{!127}
!127 = !DILocalVariable(arg: 1, scope: !121, file: !122, line: 497, type: !125)
!128 = !DILocation(line: 497, column: 1, scope: !121)
!129 = distinct !DISubprogram(name: "drop<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hba6925a51d5fda2aE", scope: !131, file: !130, line: 1227, type: !134, scopeLine: 1227, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !166, retainedNodes: !137)
!130 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/boxed.rs", directory: "", checksumkind: CSK_MD5, checksum: "220b829ed773aa995e7e1275cc5f1b0b")
!131 = !DINamespace(name: "{impl#8}", scope: !132)
!132 = !DINamespace(name: "boxed", scope: !133)
!133 = !DINamespace(name: "alloc", scope: null)
!134 = !DISubroutineType(types: !135)
!135 = !{null, !136}
!136 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::boxed::Box<[u8; 8], alloc::alloc::Global>", baseType: !109, size: 64, align: 64, dwarfAddressSpace: 0)
!137 = !{!138, !139, !155}
!138 = !DILocalVariable(name: "self", arg: 1, scope: !129, file: !130, line: 1227, type: !136)
!139 = !DILocalVariable(name: "ptr", scope: !140, file: !130, line: 1230, type: !141, align: 8)
!140 = distinct !DILexicalBlock(scope: !129, file: !130, line: 1230, column: 9)
!141 = !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<[u8; 8]>", scope: !142, file: !2, size: 64, align: 64, elements: !143, templateParams: !150, identifier: "57079f3cbe2d0cffdd47add65000cb93")
!142 = !DINamespace(name: "unique", scope: !30)
!143 = !{!144, !152}
!144 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !141, file: !2, baseType: !145, size: 64, align: 64)
!145 = !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<[u8; 8]>", scope: !146, file: !2, size: 64, align: 64, elements: !147, templateParams: !150, identifier: "3f920d05121492355591a16a79cc340")
!146 = !DINamespace(name: "non_null", scope: !30)
!147 = !{!148}
!148 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !145, file: !2, baseType: !149, size: 64, align: 64)
!149 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const [u8; 8]", baseType: !110, size: 64, align: 64, dwarfAddressSpace: 0)
!150 = !{!151}
!151 = !DITemplateTypeParameter(name: "T", type: !110)
!152 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !141, file: !2, baseType: !153, align: 8)
!153 = !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<[u8; 8]>", scope: !154, file: !2, align: 8, elements: !23, templateParams: !150, identifier: "7fbfa8022441f38939d49c57281d5aa3")
!154 = !DINamespace(name: "marker", scope: !31)
!155 = !DILocalVariable(name: "layout", scope: !156, file: !130, line: 1233, type: !157, align: 8)
!156 = distinct !DILexicalBlock(scope: !140, file: !130, line: 1233, column: 13)
!157 = !DICompositeType(tag: DW_TAG_structure_type, name: "Layout", scope: !158, file: !2, size: 128, align: 64, elements: !160, templateParams: !23, identifier: "e572e2d8e4a66b3b4c62801a14a42022")
!158 = !DINamespace(name: "layout", scope: !159)
!159 = !DINamespace(name: "alloc", scope: !31)
!160 = !{!161, !162}
!161 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !157, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!162 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !157, file: !2, baseType: !163, size: 64, align: 64)
!163 = !DICompositeType(tag: DW_TAG_structure_type, name: "Alignment", scope: !29, file: !2, size: 64, align: 64, elements: !164, templateParams: !23, identifier: "53e7465057f5059f4d4815ecaef0aed4")
!164 = !{!165}
!165 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !163, file: !2, baseType: !28, size: 64, align: 64)
!166 = !{!151, !167}
!167 = !DITemplateTypeParameter(name: "A", type: !168)
!168 = !DICompositeType(tag: DW_TAG_structure_type, name: "Global", scope: !169, file: !2, align: 8, elements: !23, identifier: "88df75db01bbb9c13c65e01a4721ecc")
!169 = !DINamespace(name: "alloc", scope: !133)
!170 = !DILocation(line: 1227, column: 13, scope: !129)
!171 = !DILocation(line: 1233, column: 17, scope: !156)
!172 = !DILocalVariable(name: "self", arg: 1, scope: !173, file: !174, line: 128, type: !180)
!173 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h488c74d4b0b40d50E", scope: !157, file: !174, line: 128, type: !175, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !23, declaration: !178, retainedNodes: !179)
!174 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/alloc/layout.rs", directory: "", checksumkind: CSK_MD5, checksum: "d613bdab018a93b8c272cd9c9695c075")
!175 = !DISubroutineType(types: !176)
!176 = !{!9, !177}
!177 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::alloc::layout::Layout", baseType: !157, size: 64, align: 64, dwarfAddressSpace: 0)
!178 = !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h488c74d4b0b40d50E", scope: !157, file: !174, line: 128, type: !175, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!179 = !{!172}
!180 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::alloc::layout::Layout", baseType: !157, size: 64, align: 64, dwarfAddressSpace: 0)
!181 = !DILocation(line: 128, column: 23, scope: !173, inlinedAt: !182)
!182 = !DILocation(line: 1234, column: 23, scope: !156)
!183 = !DILocalVariable(name: "self", arg: 1, scope: !184, file: !185, line: 325, type: !186)
!184 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h15d04204c6b92248E", scope: !186, file: !185, line: 325, type: !192, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !190, declaration: !195, retainedNodes: !196)
!185 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/non_null.rs", directory: "", checksumkind: CSK_MD5, checksum: "40b742b4ed978e8adca19e7a6eff23dc")
!186 = !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<u8>", scope: !146, file: !2, size: 64, align: 64, elements: !187, templateParams: !190, identifier: "90e58bc23055dca9c3925004006e86")
!187 = !{!188}
!188 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !186, file: !2, baseType: !189, size: 64, align: 64)
!189 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const u8", baseType: !111, size: 64, align: 64, dwarfAddressSpace: 0)
!190 = !{!191}
!191 = !DITemplateTypeParameter(name: "T", type: !111)
!192 = !DISubroutineType(types: !193)
!193 = !{!194, !186}
!194 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut u8", baseType: !111, size: 64, align: 64, dwarfAddressSpace: 0)
!195 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h15d04204c6b92248E", scope: !186, file: !185, line: 325, type: !192, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !190)
!196 = !{!183}
!197 = !DILocation(line: 325, column: 25, scope: !184, inlinedAt: !198)
!198 = !DILocation(line: 142, column: 60, scope: !199, inlinedAt: !213)
!199 = distinct !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17he980791c9acc54d9E", scope: !141, file: !200, line: 139, type: !201, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !209, declaration: !208, retainedNodes: !211)
!200 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/unique.rs", directory: "", checksumkind: CSK_MD5, checksum: "b03d94b280bcfecff8d78a47d618956e")
!201 = !DISubroutineType(types: !202)
!202 = !{!203, !141}
!203 = !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<u8>", scope: !142, file: !2, size: 64, align: 64, elements: !204, templateParams: !190, identifier: "9f4a21bc1f200edf4d7a824b1100c8dd")
!204 = !{!205, !206}
!205 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !203, file: !2, baseType: !186, size: 64, align: 64)
!206 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !203, file: !2, baseType: !207, align: 8)
!207 = !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<u8>", scope: !154, file: !2, align: 8, elements: !23, templateParams: !190, identifier: "74c925ef05305f202bb19a00dc87a715")
!208 = !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17he980791c9acc54d9E", scope: !141, file: !200, line: 139, type: !201, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !209)
!209 = !{!151, !210}
!210 = !DITemplateTypeParameter(name: "U", type: !111)
!211 = !{!212}
!212 = !DILocalVariable(name: "self", scope: !199, file: !200, line: 139, type: !141, align: 8)
!213 = !DILocation(line: 1235, column: 50, scope: !156)
!214 = !DILocalVariable(name: "unique", scope: !215, file: !185, line: 796, type: !203, align: 8)
!215 = distinct !DISubprogram(name: "from<u8>", linkageName: "_ZN119_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..unique..Unique$LT$T$GT$$GT$$GT$4from17hdf4c06332b8a1e4cE", scope: !216, file: !185, line: 796, type: !217, scopeLine: 796, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !190, retainedNodes: !219)
!216 = !DINamespace(name: "{impl#16}", scope: !146)
!217 = !DISubroutineType(types: !218)
!218 = !{!186, !203}
!219 = !{!214}
!220 = !DILocation(line: 796, column: 13, scope: !215, inlinedAt: !221)
!221 = !DILocation(line: 1235, column: 35, scope: !156)
!222 = !DILocalVariable(name: "self", scope: !223, file: !200, line: 106, type: !203, align: 8)
!223 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hfa7f52c0a3af1240E", scope: !203, file: !200, line: 106, type: !224, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !190, declaration: !226, retainedNodes: !227)
!224 = !DISubroutineType(types: !225)
!225 = !{!194, !203}
!226 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hfa7f52c0a3af1240E", scope: !203, file: !200, line: 106, type: !224, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !190)
!227 = !{!222}
!228 = !DILocation(line: 106, column: 25, scope: !223, inlinedAt: !229)
!229 = !DILocation(line: 799, column: 48, scope: !215, inlinedAt: !221)
!230 = !DILocalVariable(name: "self", arg: 1, scope: !231, file: !185, line: 325, type: !186)
!231 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h15d04204c6b92248E", scope: !186, file: !185, line: 325, type: !192, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !190, declaration: !195, retainedNodes: !232)
!232 = !{!230}
!233 = !DILocation(line: 325, column: 25, scope: !231, inlinedAt: !234)
!234 = !DILocation(line: 107, column: 22, scope: !223, inlinedAt: !229)
!235 = !DILocation(line: 1230, column: 13, scope: !140)
!236 = !DILocalVariable(name: "self", scope: !237, file: !200, line: 106, type: !141, align: 8)
!237 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h12663ccfb295759fE", scope: !141, file: !200, line: 106, type: !238, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !150, declaration: !241, retainedNodes: !242)
!238 = !DISubroutineType(types: !239)
!239 = !{!240, !141}
!240 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut [u8; 8]", baseType: !110, size: 64, align: 64, dwarfAddressSpace: 0)
!241 = !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h12663ccfb295759fE", scope: !141, file: !200, line: 106, type: !238, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !150)
!242 = !{!236}
!243 = !DILocation(line: 106, column: 25, scope: !237, inlinedAt: !244)
!244 = !DILocation(line: 1233, column: 52, scope: !140)
!245 = !DILocation(line: 139, column: 26, scope: !199, inlinedAt: !213)
!246 = !DILocation(line: 1230, column: 19, scope: !129)
!247 = !DILocalVariable(name: "self", arg: 1, scope: !248, file: !185, line: 325, type: !145)
!248 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h10a5eab212e6bebdE", scope: !145, file: !185, line: 325, type: !249, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !150, declaration: !251, retainedNodes: !252)
!249 = !DISubroutineType(types: !250)
!250 = !{!240, !145}
!251 = !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h10a5eab212e6bebdE", scope: !145, file: !185, line: 325, type: !249, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !150)
!252 = !{!247}
!253 = !DILocation(line: 325, column: 25, scope: !248, inlinedAt: !254)
!254 = !DILocation(line: 107, column: 22, scope: !237, inlinedAt: !244)
!255 = !DILocalVariable(name: "self", arg: 1, scope: !256, file: !185, line: 448, type: !145)
!256 = distinct !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17hbd1b42f5dca9f64eE", scope: !145, file: !185, line: 448, type: !257, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !209, declaration: !259, retainedNodes: !260)
!257 = !DISubroutineType(types: !258)
!258 = !{!186, !145}
!259 = !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17hbd1b42f5dca9f64eE", scope: !145, file: !185, line: 448, type: !257, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !209)
!260 = !{!255}
!261 = !DILocation(line: 448, column: 26, scope: !256, inlinedAt: !262)
!262 = !DILocation(line: 142, column: 53, scope: !199, inlinedAt: !213)
!263 = !DILocalVariable(name: "self", arg: 1, scope: !264, file: !185, line: 325, type: !145)
!264 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h10a5eab212e6bebdE", scope: !145, file: !185, line: 325, type: !249, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !150, declaration: !251, retainedNodes: !265)
!265 = !{!263}
!266 = !DILocation(line: 325, column: 25, scope: !264, inlinedAt: !267)
!267 = !DILocation(line: 450, column: 46, scope: !256, inlinedAt: !262)
!268 = !DILocation(line: 1233, column: 48, scope: !140)
!269 = !DILocalVariable(name: "t", arg: 1, scope: !270, file: !174, line: 197, type: !149)
!270 = distinct !DISubprogram(name: "for_value_raw<[u8; 8]>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17haeec3c5f459b8e8cE", scope: !157, file: !174, line: 197, type: !271, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !150, declaration: !273, retainedNodes: !274)
!271 = !DISubroutineType(types: !272)
!272 = !{!157, !149}
!273 = !DISubprogram(name: "for_value_raw<[u8; 8]>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17haeec3c5f459b8e8cE", scope: !157, file: !174, line: 197, type: !271, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !150)
!274 = !{!269, !275, !277}
!275 = !DILocalVariable(name: "size", scope: !276, file: !174, line: 199, type: !9, align: 8)
!276 = distinct !DILexicalBlock(scope: !270, file: !174, line: 199, column: 9)
!277 = !DILocalVariable(name: "align", scope: !276, file: !174, line: 199, type: !9, align: 8)
!278 = !DILocation(line: 197, column: 50, scope: !270, inlinedAt: !279)
!279 = !DILocation(line: 1233, column: 26, scope: !140)
!280 = !DILocalVariable(name: "val", arg: 1, scope: !281, file: !105, line: 392, type: !149)
!281 = distinct !DISubprogram(name: "size_of_val_raw<[u8; 8]>", linkageName: "_ZN4core3mem15size_of_val_raw17hef0df4901f03abf9E", scope: !106, file: !105, line: 392, type: !282, scopeLine: 392, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !150, retainedNodes: !284)
!282 = !DISubroutineType(types: !283)
!283 = !{!9, !149}
!284 = !{!280}
!285 = !DILocation(line: 392, column: 48, scope: !281, inlinedAt: !286)
!286 = !DILocation(line: 199, column: 39, scope: !270, inlinedAt: !279)
!287 = !DILocalVariable(name: "val", arg: 1, scope: !288, file: !105, line: 534, type: !149)
!288 = distinct !DISubprogram(name: "align_of_val_raw<[u8; 8]>", linkageName: "_ZN4core3mem16align_of_val_raw17he5fea910cf123ea5E", scope: !106, file: !105, line: 534, type: !282, scopeLine: 534, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !150, retainedNodes: !289)
!289 = !{!287}
!290 = !DILocation(line: 534, column: 49, scope: !288, inlinedAt: !291)
!291 = !DILocation(line: 199, column: 64, scope: !270, inlinedAt: !279)
!292 = !DILocation(line: 394, column: 14, scope: !281, inlinedAt: !286)
!293 = !DILocation(line: 536, column: 14, scope: !288, inlinedAt: !291)
!294 = !DILocation(line: 199, column: 38, scope: !270, inlinedAt: !279)
!295 = !DILocation(line: 199, column: 14, scope: !276, inlinedAt: !279)
!296 = !DILocalVariable(name: "size", arg: 1, scope: !297, file: !174, line: 118, type: !9)
!297 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h575a64d0e9bf3123E", scope: !157, file: !174, line: 118, type: !298, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !23, declaration: !300, retainedNodes: !301)
!298 = !DISubroutineType(types: !299)
!299 = !{!157, !9, !9}
!300 = !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h575a64d0e9bf3123E", scope: !157, file: !174, line: 118, type: !298, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!301 = !{!296, !302}
!302 = !DILocalVariable(name: "align", arg: 2, scope: !297, file: !174, line: 118, type: !9)
!303 = !DILocation(line: 118, column: 51, scope: !297, inlinedAt: !304)
!304 = !DILocation(line: 201, column: 18, scope: !276, inlinedAt: !279)
!305 = !DILocation(line: 199, column: 20, scope: !276, inlinedAt: !279)
!306 = !DILocation(line: 118, column: 64, scope: !297, inlinedAt: !304)
!307 = !DILocalVariable(name: "align", arg: 1, scope: !308, file: !309, line: 77, type: !9)
!308 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h43d489de5c3a676dE", scope: !163, file: !309, line: 77, type: !310, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !23, declaration: !312, retainedNodes: !313)
!309 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/alignment.rs", directory: "", checksumkind: CSK_MD5, checksum: "09998dabf99f2d06bc79b524351f25b6")
!310 = !DISubroutineType(types: !311)
!311 = !{!163, !9}
!312 = !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h43d489de5c3a676dE", scope: !163, file: !309, line: 77, type: !310, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!313 = !{!307}
!314 = !DILocation(line: 77, column: 39, scope: !308, inlinedAt: !315)
!315 = !DILocation(line: 120, column: 40, scope: !297, inlinedAt: !304)
!316 = !DILocalVariable(name: "align", arg: 1, scope: !317, file: !309, line: 80, type: !9)
!317 = !DILexicalBlockFile(scope: !318, file: !309, discriminator: 0)
!318 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !320, file: !319, line: 2507, type: !322, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !23, retainedNodes: !324)
!319 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/intrinsics.rs", directory: "", checksumkind: CSK_MD5, checksum: "7539ce1ad5cc4da50c7ebea7f944cff0")
!320 = !DINamespace(name: "new_unchecked", scope: !321)
!321 = !DINamespace(name: "{impl#0}", scope: !29)
!322 = !DISubroutineType(types: !323)
!323 = !{null, !9}
!324 = !{!316}
!325 = !DILocation(line: 80, column: 13, scope: !317, inlinedAt: !326)
!326 = !DILocation(line: 2519, column: 13, scope: !327, inlinedAt: !315)
!327 = !DILexicalBlockFile(scope: !308, file: !319, discriminator: 0)
!328 = !DILocalVariable(name: "self", arg: 1, scope: !329, file: !330, line: 1267, type: !9)
!329 = !DILexicalBlockFile(scope: !331, file: !330, discriminator: 0)
!330 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "485b7f1260dde1d93a4b675baf0b06e5")
!331 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !333, file: !332, line: 2169, type: !335, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !23, retainedNodes: !338)
!332 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/uint_macros.rs", directory: "", checksumkind: CSK_MD5, checksum: "9f9a8c2611080e433b531f707b01187e")
!333 = !DINamespace(name: "{impl#11}", scope: !334)
!334 = !DINamespace(name: "num", scope: !31)
!335 = !DISubroutineType(types: !336)
!336 = !{!337, !9}
!337 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!338 = !{!328}
!339 = !DILocation(line: 1267, column: 5, scope: !329, inlinedAt: !340)
!340 = !DILocation(line: 82, column: 41, scope: !317, inlinedAt: !326)
!341 = !DILocalVariable(name: "self", arg: 1, scope: !342, file: !330, line: 1267, type: !9)
!342 = !DILexicalBlockFile(scope: !343, file: !330, discriminator: 0)
!343 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !333, file: !332, line: 106, type: !344, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !23, retainedNodes: !347)
!344 = !DISubroutineType(types: !345)
!345 = !{!346, !9}
!346 = !DIBasicType(name: "u32", size: 32, encoding: DW_ATE_unsigned)
!347 = !{!341}
!348 = !DILocation(line: 1267, column: 5, scope: !342, inlinedAt: !349)
!349 = !DILocation(line: 2170, column: 18, scope: !331, inlinedAt: !340)
!350 = !DILocation(line: 120, column: 18, scope: !297, inlinedAt: !304)
!351 = !DILocation(line: 129, column: 9, scope: !173, inlinedAt: !182)
!352 = !DILocation(line: 1234, column: 16, scope: !156)
!353 = !DILocation(line: 1234, column: 13, scope: !156)
!354 = !DILocation(line: 450, column: 41, scope: !256, inlinedAt: !262)
!355 = !DILocalVariable(name: "ptr", arg: 1, scope: !356, file: !185, line: 197, type: !194)
!356 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h2cc4724deb4c2e86E", scope: !186, file: !185, line: 197, type: !357, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !190, declaration: !359, retainedNodes: !360)
!357 = !DISubroutineType(types: !358)
!358 = !{!186, !194}
!359 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h2cc4724deb4c2e86E", scope: !186, file: !185, line: 197, type: !357, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !190)
!360 = !{!355}
!361 = !DILocation(line: 197, column: 39, scope: !356, inlinedAt: !362)
!362 = !DILocation(line: 450, column: 18, scope: !256, inlinedAt: !262)
!363 = !DILocalVariable(name: "ptr", arg: 1, scope: !364, file: !185, line: 200, type: !194)
!364 = !DILexicalBlockFile(scope: !365, file: !185, discriminator: 0)
!365 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17ha8ed61ca110060b5E", scope: !366, file: !319, line: 2507, type: !368, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !190, retainedNodes: !370)
!366 = !DINamespace(name: "new_unchecked", scope: !367)
!367 = !DINamespace(name: "{impl#3}", scope: !146)
!368 = !DISubroutineType(types: !369)
!369 = !{null, !194}
!370 = !{!363}
!371 = !DILocation(line: 200, column: 13, scope: !364, inlinedAt: !372)
!372 = !DILocation(line: 2519, column: 13, scope: !373, inlinedAt: !362)
!373 = !DILexicalBlockFile(scope: !356, file: !319, discriminator: 0)
!374 = !DILocalVariable(name: "self", arg: 1, scope: !375, file: !376, line: 34, type: !194)
!375 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h456ca7245d006089E", scope: !377, file: !376, line: 34, type: !379, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !190, retainedNodes: !381)
!376 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mut_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "eda7c59918c57fd8d0dc6c8dafe7fdbe")
!377 = !DINamespace(name: "{impl#0}", scope: !378)
!378 = !DINamespace(name: "mut_ptr", scope: !30)
!379 = !DISubroutineType(types: !380)
!380 = !{!337, !194}
!381 = !{!374}
!382 = !DILocation(line: 34, column: 26, scope: !375, inlinedAt: !383)
!383 = !DILocation(line: 200, column: 138, scope: !364, inlinedAt: !372)
!384 = !DILocation(line: 201, column: 13, scope: !356, inlinedAt: !362)
!385 = !DILocation(line: 326, column: 9, scope: !184, inlinedAt: !198)
!386 = !DILocalVariable(name: "ptr", arg: 1, scope: !387, file: !200, line: 88, type: !194)
!387 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17hb1e47e7e4d8d9b1bE", scope: !203, file: !200, line: 88, type: !388, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !190, declaration: !390, retainedNodes: !391)
!388 = !DISubroutineType(types: !389)
!389 = !{!203, !194}
!390 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17hb1e47e7e4d8d9b1bE", scope: !203, file: !200, line: 88, type: !388, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !190)
!391 = !{!386}
!392 = !DILocation(line: 88, column: 39, scope: !387, inlinedAt: !393)
!393 = !DILocation(line: 142, column: 18, scope: !199, inlinedAt: !213)
!394 = !DILocalVariable(name: "ptr", arg: 1, scope: !395, file: !185, line: 197, type: !194)
!395 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h2cc4724deb4c2e86E", scope: !186, file: !185, line: 197, type: !357, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !190, declaration: !359, retainedNodes: !396)
!396 = !{!394}
!397 = !DILocation(line: 197, column: 39, scope: !395, inlinedAt: !398)
!398 = !DILocation(line: 90, column: 36, scope: !387, inlinedAt: !393)
!399 = !DILocalVariable(name: "ptr", arg: 1, scope: !400, file: !185, line: 200, type: !194)
!400 = !DILexicalBlockFile(scope: !401, file: !185, discriminator: 0)
!401 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17ha8ed61ca110060b5E", scope: !366, file: !319, line: 2507, type: !368, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !190, retainedNodes: !402)
!402 = !{!399}
!403 = !DILocation(line: 200, column: 13, scope: !400, inlinedAt: !404)
!404 = !DILocation(line: 2519, column: 13, scope: !405, inlinedAt: !398)
!405 = !DILexicalBlockFile(scope: !395, file: !319, discriminator: 0)
!406 = !DILocalVariable(name: "self", arg: 1, scope: !407, file: !376, line: 34, type: !194)
!407 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h456ca7245d006089E", scope: !377, file: !376, line: 34, type: !379, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !190, retainedNodes: !408)
!408 = !{!406}
!409 = !DILocation(line: 34, column: 26, scope: !407, inlinedAt: !410)
!410 = !DILocation(line: 200, column: 138, scope: !400, inlinedAt: !404)
!411 = !DILocation(line: 201, column: 13, scope: !395, inlinedAt: !398)
!412 = !DILocation(line: 326, column: 9, scope: !231, inlinedAt: !234)
!413 = !DILocalVariable(name: "ptr", arg: 1, scope: !414, file: !185, line: 197, type: !194)
!414 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h2cc4724deb4c2e86E", scope: !186, file: !185, line: 197, type: !357, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !190, declaration: !359, retainedNodes: !415)
!415 = !{!413}
!416 = !DILocation(line: 197, column: 39, scope: !414, inlinedAt: !417)
!417 = !DILocation(line: 799, column: 18, scope: !215, inlinedAt: !221)
!418 = !DILocalVariable(name: "ptr", arg: 1, scope: !419, file: !185, line: 200, type: !194)
!419 = !DILexicalBlockFile(scope: !420, file: !185, discriminator: 0)
!420 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17ha8ed61ca110060b5E", scope: !366, file: !319, line: 2507, type: !368, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !190, retainedNodes: !421)
!421 = !{!418}
!422 = !DILocation(line: 200, column: 13, scope: !419, inlinedAt: !423)
!423 = !DILocation(line: 2519, column: 13, scope: !424, inlinedAt: !417)
!424 = !DILexicalBlockFile(scope: !414, file: !319, discriminator: 0)
!425 = !DILocalVariable(name: "self", arg: 1, scope: !426, file: !376, line: 34, type: !194)
!426 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h456ca7245d006089E", scope: !377, file: !376, line: 34, type: !379, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !190, retainedNodes: !427)
!427 = !{!425}
!428 = !DILocation(line: 34, column: 26, scope: !426, inlinedAt: !429)
!429 = !DILocation(line: 200, column: 138, scope: !419, inlinedAt: !423)
!430 = !DILocation(line: 201, column: 13, scope: !414, inlinedAt: !417)
!431 = !DILocation(line: 1235, column: 17, scope: !156)
!432 = !{i64 1, i64 -9223372036854775807}
!433 = !DILocation(line: 1238, column: 6, scope: !129)
!434 = distinct !DISubprogram(name: "main", linkageName: "_ZN29b13_memcmp_two_pointer_argmem4main17h554353ef7bfcc74eE", scope: !436, file: !435, line: 9, type: !21, scopeLine: 9, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !25, templateParams: !23, retainedNodes: !437)
!435 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "fb3fca66698b04ab819066d498fe6dad")
!436 = !DINamespace(name: "b13_memcmp_two_pointer_argmem", scope: null)
!437 = !{!438, !440}
!438 = !DILocalVariable(name: "a", scope: !439, file: !435, line: 10, type: !109, align: 8)
!439 = distinct !DILexicalBlock(scope: !434, file: !435, line: 10, column: 5)
!440 = !DILocalVariable(name: "b", scope: !441, file: !435, line: 11, type: !109, align: 8)
!441 = distinct !DILexicalBlock(scope: !439, file: !435, line: 11, column: 5)
!442 = !DILocation(line: 10, column: 9, scope: !439)
!443 = !DILocation(line: 11, column: 9, scope: !441)
!444 = !DILocation(line: 10, column: 9, scope: !434)
!445 = !DILocation(line: 10, column: 22, scope: !434)
!446 = !DILocation(line: 10, column: 13, scope: !434)
!447 = !DILocalVariable(name: "x", arg: 1, scope: !448, file: !130, line: 215, type: !110)
!448 = distinct !DISubprogram(name: "new<[u8; 8]>", linkageName: "_ZN5alloc5boxed12Box$LT$T$GT$3new17he0a5f8c83b339163E", scope: !449, file: !130, line: 215, type: !450, scopeLine: 215, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !150, retainedNodes: !452)
!449 = !DINamespace(name: "{impl#0}", scope: !132)
!450 = !DISubroutineType(types: !451)
!451 = !{!109, !110}
!452 = !{!447}
!453 = !DILocation(line: 215, column: 16, scope: !448, inlinedAt: !454)
!454 = distinct !DILocation(line: 10, column: 13, scope: !434)
!455 = !DILocation(line: 217, column: 9, scope: !448, inlinedAt: !454)
!456 = !DILocation(line: 215, column: 5, scope: !448, inlinedAt: !454)
!457 = !DILocation(line: 217, column: 18, scope: !448, inlinedAt: !454)
!458 = !DILocation(line: 11, column: 22, scope: !439)
!459 = !DILocation(line: 11, column: 13, scope: !439)
!460 = !DILocation(line: 215, column: 16, scope: !448, inlinedAt: !461)
!461 = distinct !DILocation(line: 11, column: 13, scope: !439)
!462 = !DILocation(line: 217, column: 9, scope: !448, inlinedAt: !461)
!463 = !DILocation(line: 215, column: 5, scope: !448, inlinedAt: !461)
!464 = !DILocation(line: 217, column: 18, scope: !448, inlinedAt: !461)
!465 = !DILocation(line: 218, column: 6, scope: !448, inlinedAt: !461)
!466 = !DILocation(line: 21, column: 1, scope: !434)
!467 = !{i8 0, i8 2}
!468 = !DILocation(line: 11, column: 30, scope: !439)
!469 = !DILocation(line: 14, column: 13, scope: !441)
!470 = !DILocalVariable(name: "self", arg: 1, scope: !471, file: !472, line: 735, type: !477)
!471 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core5slice29_$LT$impl$u20$$u5b$T$u5d$$GT$6as_ptr17h307e6ec6384f1951E", scope: !473, file: !472, line: 735, type: !475, scopeLine: 735, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !190, retainedNodes: !482)
!472 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/slice/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "0e4d4565deba429279dd63f12c3964fc")
!473 = !DINamespace(name: "{impl#0}", scope: !474)
!474 = !DINamespace(name: "slice", scope: !31)
!475 = !DISubroutineType(types: !476)
!476 = !{!189, !477}
!477 = !DICompositeType(tag: DW_TAG_structure_type, name: "&[u8]", file: !2, size: 128, align: 64, elements: !478, templateParams: !23, identifier: "4f7d759e2003ffb713a77bd933fd0146")
!478 = !{!479, !481}
!479 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !477, file: !2, baseType: !480, size: 64, align: 64)
!480 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !111, size: 64, align: 64, dwarfAddressSpace: 0)
!481 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !477, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!482 = !{!470}
!483 = !DILocation(line: 735, column: 25, scope: !471, inlinedAt: !484)
!484 = distinct !DILocation(line: 14, column: 13, scope: !441)
!485 = !DILocation(line: 737, column: 6, scope: !471, inlinedAt: !484)
!486 = !DILocation(line: 21, column: 1, scope: !439)
!487 = !DILocation(line: 15, column: 13, scope: !441)
!488 = !DILocation(line: 735, column: 25, scope: !471, inlinedAt: !489)
!489 = distinct !DILocation(line: 15, column: 13, scope: !441)
!490 = !DILocation(line: 737, column: 6, scope: !471, inlinedAt: !489)
!491 = !DILocation(line: 13, column: 19, scope: !441)
!492 = !DILocation(line: 13, column: 9, scope: !441)
!493 = !DILocation(line: 19, column: 10, scope: !441)
!494 = !{i64 1}
!495 = !DILocation(line: 19, column: 5, scope: !441)
!496 = !DILocation(line: 20, column: 10, scope: !441)
!497 = !DILocation(line: 20, column: 5, scope: !441)
!498 = !DILocation(line: 21, column: 2, scope: !434)
!499 = !DILocation(line: 9, column: 1, scope: !434)
