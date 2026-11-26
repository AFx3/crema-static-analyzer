; ModuleID = 'rusty-main-module'
source_filename = "rusty-main-module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::marker::PhantomData<[u8; 8]>" = type {}

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hba270c2e1abf1107E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h462e535f367d20a9E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hfe496c17ae9f23d7E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hfe496c17ae9f23d7E" }>, align 8, !dbg !0
@alloc_38a9d1c1fccd92e612dd2762da060982 = private unnamed_addr constant <{}> zeroinitializer, align 1
@__rust_no_alloc_shim_is_unstable = external global i8
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hba270c2e1abf1107E"(ptr align 8) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h462e535f367d20a9E"(ptr) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hfe496c17ae9f23d7E"(ptr align 8) unnamed_addr #0

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #2

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3mem4drop17h80068122fe2dd293E(ptr align 1 %0) unnamed_addr #0 !dbg !110 {
start:
  %_x = alloca ptr, align 8
  store ptr %0, ptr %_x, align 8
  call void @llvm.dbg.declare(metadata ptr %_x, metadata !120, metadata !DIExpression()), !dbg !123
  call void @"_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17h66323999402f87b1E"(ptr align 8 %_x), !dbg !124
  ret void, !dbg !125
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17h66323999402f87b1E"(ptr align 8 %_1) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !126 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !132, metadata !DIExpression()), !dbg !133
  %_6 = load ptr, ptr %_1, align 8, !dbg !133, !noundef !23
  br label %bb3, !dbg !133

bb3:                                              ; preds = %start
  call void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h987f88a667d86f24E"(ptr align 8 %_1), !dbg !133
  ret void, !dbg !133

bb4:                                              ; No predecessors!
  invoke void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h987f88a667d86f24E"(ptr align 8 %_1) #5
          to label %bb1 unwind label %terminate, !dbg !133

terminate:                                        ; preds = %bb4
  %1 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %2 = extractvalue { ptr, i32 } %1, 0
  %3 = extractvalue { ptr, i32 } %1, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #6, !dbg !133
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
define internal void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h987f88a667d86f24E"(ptr align 8 %self) unnamed_addr #0 !dbg !134 {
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
define internal zeroext i1 @"_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h292a37209d466147E"(ptr %self) unnamed_addr #0 !dbg !439 {
start:
  %ptr.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !444, metadata !DIExpression()), !dbg !447
  store ptr %self, ptr %ptr.dbg.spill, align 8, !dbg !448
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !449, metadata !DIExpression()), !dbg !453
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !455, metadata !DIExpression()), !dbg !460
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !462, metadata !DIExpression()), !dbg !470
  %_3 = ptrtoint ptr %self to i64, !dbg !472
  %_0 = icmp eq i64 %_3, 0, !dbg !473
  ret i1 %_0, !dbg !474
}

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local i8 @_ZN4core4hint9black_box17h064d441445e7b64eE(i8) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
define internal align 1 ptr @"_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17h29a555ee34f5452fE"(ptr %raw) unnamed_addr #0 !dbg !475 {
start:
  %raw.dbg.spill = alloca ptr, align 8
  %_3 = alloca ptr, align 8
  %_2 = alloca ptr, align 8
  %_0 = alloca ptr, align 8
  %alloc.dbg.spill = alloca %"core::marker::PhantomData<[u8; 8]>", align 1
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !481, metadata !DIExpression()), !dbg !488
  store ptr %raw, ptr %raw.dbg.spill, align 8, !dbg !488
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !480, metadata !DIExpression()), !dbg !490
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !487, metadata !DIExpression()), !dbg !491
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !492, metadata !DIExpression()), !dbg !498
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !500, metadata !DIExpression()), !dbg !506
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !508, metadata !DIExpression()), !dbg !514
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !517, metadata !DIExpression()), !dbg !522
  store ptr %raw, ptr %_3, align 8, !dbg !524
  %0 = load ptr, ptr %_3, align 8, !dbg !525, !nonnull !23, !noundef !23
  store ptr %0, ptr %_2, align 8, !dbg !525
  %1 = load ptr, ptr %_2, align 8, !dbg !526, !nonnull !23, !noundef !23
  store ptr %1, ptr %_0, align 8, !dbg !526
  %2 = load ptr, ptr %_0, align 8, !dbg !527, !nonnull !23, !align !528, !noundef !23
  ret ptr %2, !dbg !527
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @"_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17hbcf440556c90edd3E"(ptr align 1 %b) unnamed_addr #0 !dbg !529 {
start:
  %reference.dbg.spill = alloca ptr, align 8
  %self.dbg.spill2 = alloca ptr, align 8
  %leaked.dbg.spill = alloca %"core::marker::PhantomData<[u8; 8]>", align 1
  %self.dbg.spill = alloca %"core::marker::PhantomData<[u8; 8]>", align 1
  %self.ref0.dbg.spill = alloca ptr, align 8
  %alloc.dbg.spill = alloca %"core::marker::PhantomData<[u8; 8]>", align 1
  %src.ref0.dbg.spill = alloca ptr, align 8
  %b.dbg.spill = alloca ptr, align 8
  %leaked = alloca ptr, align 8
  %self = alloca ptr, align 8
  %_2 = alloca ptr, align 8
  store ptr %b, ptr %b.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !533, metadata !DIExpression()), !dbg !534
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !535, metadata !DIExpression()), !dbg !547
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !549, metadata !DIExpression()), !dbg !560
  store ptr %b.dbg.spill, ptr %src.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %src.ref0.dbg.spill, metadata !562, metadata !DIExpression()), !dbg !571
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !573, metadata !DIExpression()), !dbg !579
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !581, metadata !DIExpression()), !dbg !592
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !546, metadata !DIExpression()), !dbg !594
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !558, metadata !DIExpression()), !dbg !595
  store ptr %self, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !596, metadata !DIExpression()), !dbg !605
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !606, metadata !DIExpression()), !dbg !609
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !544, metadata !DIExpression()), !dbg !611
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !612, metadata !DIExpression()), !dbg !618
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !627, metadata !DIExpression()), !dbg !630
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !632, metadata !DIExpression()), !dbg !635
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !544, metadata !DIExpression()), !dbg !611
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !627, metadata !DIExpression()), !dbg !630
  store ptr %b, ptr %self, align 8, !dbg !637
  %self1 = load ptr, ptr %self, align 8, !dbg !593, !nonnull !23, !noundef !23
  store ptr %self1, ptr %self.dbg.spill2, align 8, !dbg !593
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !606, metadata !DIExpression()), !dbg !609
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !638, metadata !DIExpression()), !dbg !641
  store ptr %self1, ptr %reference.dbg.spill, align 8, !dbg !643
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !625, metadata !DIExpression()), !dbg !644
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !645, metadata !DIExpression()), !dbg !651
  store ptr %self1, ptr %leaked, align 8, !dbg !653
  %_13 = load ptr, ptr %leaked, align 8, !dbg !654, !noundef !23
  store ptr %_13, ptr %_2, align 8, !dbg !655
  %_0 = load ptr, ptr %_2, align 8, !dbg !548, !noundef !23
  ret ptr %_0, !dbg !656
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN35b55_memchr_return_derived_alias_uaf4main17h6a80b32883bb9120E() unnamed_addr #2 personality ptr @rust_eh_personality !dbg !657 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %1 = alloca i64, align 8
  %x.i = alloca [8 x i8], align 1
  %self.dbg.spill.i = alloca ptr, align 8
  %returned.dbg.spill = alloca ptr, align 8
  %base.dbg.spill = alloca ptr, align 8
  %_3 = alloca [8 x i8], align 1
  %2 = getelementptr inbounds [8 x i8], ptr %_3, i64 0, i64 0, !dbg !665
  store i8 65, ptr %2, align 1, !dbg !665
  %3 = getelementptr inbounds [8 x i8], ptr %_3, i64 0, i64 1, !dbg !665
  store i8 66, ptr %3, align 1, !dbg !665
  %4 = getelementptr inbounds [8 x i8], ptr %_3, i64 0, i64 2, !dbg !665
  store i8 67, ptr %4, align 1, !dbg !665
  %5 = getelementptr inbounds [8 x i8], ptr %_3, i64 0, i64 3, !dbg !665
  store i8 0, ptr %5, align 1, !dbg !665
  %6 = getelementptr inbounds [8 x i8], ptr %_3, i64 0, i64 4, !dbg !665
  store i8 1, ptr %6, align 1, !dbg !665
  %7 = getelementptr inbounds [8 x i8], ptr %_3, i64 0, i64 5, !dbg !665
  store i8 2, ptr %7, align 1, !dbg !665
  %8 = getelementptr inbounds [8 x i8], ptr %_3, i64 0, i64 6, !dbg !665
  store i8 3, ptr %8, align 1, !dbg !665
  %9 = getelementptr inbounds [8 x i8], ptr %_3, i64 0, i64 7, !dbg !665
  store i8 4, ptr %9, align 1, !dbg !665
  %10 = load i64, ptr %_3, align 1, !dbg !666
  store i64 %10, ptr %1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %x.i, ptr align 8 %1, i64 8, i1 false)
  call void @llvm.dbg.declare(metadata ptr %x.i, metadata !667, metadata !DIExpression()), !dbg !673
  %_4.i = invoke ptr @_ZN5alloc5alloc15exchange_malloc_rusty(i64 8, i64 1)
          to label %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h4c0bae588791376dE.exit" unwind label %cleanup.i, !dbg !675

cleanup.i:                                        ; preds = %start
  %11 = landingpad { ptr, i32 }
          cleanup
  %12 = extractvalue { ptr, i32 } %11, 0
  %13 = extractvalue { ptr, i32 } %11, 1
  store ptr %12, ptr %0, align 8
  %14 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1
  store i32 %13, ptr %14, align 8
  %15 = load ptr, ptr %0, align 8, !dbg !676, !noundef !23
  %16 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !676
  %17 = load i32, ptr %16, align 8, !dbg !676, !noundef !23
  %18 = insertvalue { ptr, i32 } poison, ptr %15, 0, !dbg !676
  %19 = insertvalue { ptr, i32 } %18, i32 %17, 1, !dbg !676
  resume { ptr, i32 } %19, !dbg !676

"_ZN5alloc5boxed12Box$LT$T$GT$3new17h4c0bae588791376dE.exit": ; preds = %start
  %20 = load <8 x i8>, ptr %x.i, align 1, !dbg !677
  store <8 x i8> %20, ptr %_4.i, align 1, !dbg !677
  %base = call ptr @"_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17hbcf440556c90edd3E"(ptr align 1 %_4.i), !dbg !678
  store ptr %base, ptr %base.dbg.spill, align 8, !dbg !678
  call void @llvm.dbg.declare(metadata ptr %base.dbg.spill, metadata !661, metadata !DIExpression()), !dbg !679
  store ptr %base, ptr %self.dbg.spill.i, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill.i, metadata !680, metadata !DIExpression()), !dbg !687
  %returned = call ptr @memchr(ptr %base, i32 66, i64 8), !dbg !689
  store ptr %returned, ptr %returned.dbg.spill, align 8, !dbg !689
  call void @llvm.dbg.declare(metadata ptr %returned.dbg.spill, metadata !663, metadata !DIExpression()), !dbg !690
  %_10 = call zeroext i1 @"_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h292a37209d466147E"(ptr %returned), !dbg !691
  %_9 = xor i1 %_10, true, !dbg !692
  br i1 %_9, label %bb6, label %bb9, !dbg !692

bb9:                                              ; preds = %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h4c0bae588791376dE.exit"
  %_20 = call align 1 ptr @"_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17h29a555ee34f5452fE"(ptr %base), !dbg !693
  call void @_ZN4core3mem4drop17h80068122fe2dd293E(ptr align 1 %_20), !dbg !694
  br label %bb11, !dbg !694

bb6:                                              ; preds = %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h4c0bae588791376dE.exit"
  %_13 = call align 1 ptr @"_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17h29a555ee34f5452fE"(ptr %base), !dbg !695
  call void @_ZN4core3mem4drop17h80068122fe2dd293E(ptr align 1 %_13), !dbg !696
  %_16 = load i8, ptr %returned, align 1, !dbg !697, !noundef !23
  %_15 = call i8 @_ZN4core4hint9black_box17h064d441445e7b64eE(i8 %_16), !dbg !698
  br label %bb11, !dbg !698

bb11:                                             ; preds = %bb6, %bb9
  ret void, !dbg !699
}

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #4

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local ptr @_ZN5alloc5alloc15exchange_malloc_rusty(i64, i64) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare ptr @memchr(ptr, i32, i64) unnamed_addr #2

attributes #0 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { cold noinline noreturn nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #4 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { noinline }
attributes #6 = { noinline noreturn nounwind }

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
!26 = !DIFile(filename: "src/main.rs/@/5b5s479t2glhcjgs", directory: "/tmp/project")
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
!110 = distinct !DISubprogram(name: "drop<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN4core3mem4drop17h80068122fe2dd293E", scope: !112, file: !111, line: 987, type: !113, scopeLine: 987, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !121, retainedNodes: !119)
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
!126 = distinct !DISubprogram(name: "drop_in_place<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17h66323999402f87b1E", scope: !37, file: !127, line: 497, type: !128, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !121, retainedNodes: !131)
!127 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "dfdd5a2e45dc68ca91fd8b633881a6d6")
!128 = !DISubroutineType(types: !129)
!129 = !{null, !130}
!130 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::boxed::Box<[u8; 8], alloc::alloc::Global>", baseType: !115, size: 64, align: 64, dwarfAddressSpace: 0)
!131 = !{!132}
!132 = !DILocalVariable(arg: 1, scope: !126, file: !127, line: 497, type: !130)
!133 = !DILocation(line: 497, column: 1, scope: !126)
!134 = distinct !DISubprogram(name: "drop<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h987f88a667d86f24E", scope: !136, file: !135, line: 1227, type: !139, scopeLine: 1227, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !171, retainedNodes: !142)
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
!178 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h2c43e85f2e3165d0E", scope: !162, file: !179, line: 128, type: !180, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !23, declaration: !183, retainedNodes: !184)
!179 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/alloc/layout.rs", directory: "", checksumkind: CSK_MD5, checksum: "d613bdab018a93b8c272cd9c9695c075")
!180 = !DISubroutineType(types: !181)
!181 = !{!9, !182}
!182 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::alloc::layout::Layout", baseType: !162, size: 64, align: 64, dwarfAddressSpace: 0)
!183 = !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h2c43e85f2e3165d0E", scope: !162, file: !179, line: 128, type: !180, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!184 = !{!177}
!185 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::alloc::layout::Layout", baseType: !162, size: 64, align: 64, dwarfAddressSpace: 0)
!186 = !DILocation(line: 128, column: 23, scope: !178, inlinedAt: !187)
!187 = !DILocation(line: 1234, column: 23, scope: !161)
!188 = !DILocalVariable(name: "self", arg: 1, scope: !189, file: !190, line: 325, type: !191)
!189 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h579035b218fd126bE", scope: !191, file: !190, line: 325, type: !197, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !195, declaration: !200, retainedNodes: !201)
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
!200 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h579035b218fd126bE", scope: !191, file: !190, line: 325, type: !197, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !195)
!201 = !{!188}
!202 = !DILocation(line: 325, column: 25, scope: !189, inlinedAt: !203)
!203 = !DILocation(line: 142, column: 60, scope: !204, inlinedAt: !218)
!204 = distinct !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17ha852f2e3a1c551cbE", scope: !146, file: !205, line: 139, type: !206, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !214, declaration: !213, retainedNodes: !216)
!205 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/unique.rs", directory: "", checksumkind: CSK_MD5, checksum: "b03d94b280bcfecff8d78a47d618956e")
!206 = !DISubroutineType(types: !207)
!207 = !{!208, !146}
!208 = !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<u8>", scope: !147, file: !2, size: 64, align: 64, elements: !209, templateParams: !195, identifier: "9f4a21bc1f200edf4d7a824b1100c8dd")
!209 = !{!210, !211}
!210 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !208, file: !2, baseType: !191, size: 64, align: 64)
!211 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !208, file: !2, baseType: !212, align: 8)
!212 = !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<u8>", scope: !159, file: !2, align: 8, elements: !23, templateParams: !195, identifier: "74c925ef05305f202bb19a00dc87a715")
!213 = !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17ha852f2e3a1c551cbE", scope: !146, file: !205, line: 139, type: !206, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !214)
!214 = !{!156, !215}
!215 = !DITemplateTypeParameter(name: "U", type: !31)
!216 = !{!217}
!217 = !DILocalVariable(name: "self", scope: !204, file: !205, line: 139, type: !146, align: 8)
!218 = !DILocation(line: 1235, column: 50, scope: !161)
!219 = !DILocalVariable(name: "unique", scope: !220, file: !190, line: 796, type: !208, align: 8)
!220 = distinct !DISubprogram(name: "from<u8>", linkageName: "_ZN119_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..unique..Unique$LT$T$GT$$GT$$GT$4from17hf9748f863c1f8610E", scope: !221, file: !190, line: 796, type: !222, scopeLine: 796, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !195, retainedNodes: !224)
!221 = !DINamespace(name: "{impl#16}", scope: !151)
!222 = !DISubroutineType(types: !223)
!223 = !{!191, !208}
!224 = !{!219}
!225 = !DILocation(line: 796, column: 13, scope: !220, inlinedAt: !226)
!226 = !DILocation(line: 1235, column: 35, scope: !161)
!227 = !DILocalVariable(name: "self", scope: !228, file: !205, line: 106, type: !208, align: 8)
!228 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h11b42e00cb324caeE", scope: !208, file: !205, line: 106, type: !229, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !195, declaration: !231, retainedNodes: !232)
!229 = !DISubroutineType(types: !230)
!230 = !{!199, !208}
!231 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h11b42e00cb324caeE", scope: !208, file: !205, line: 106, type: !229, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !195)
!232 = !{!227}
!233 = !DILocation(line: 106, column: 25, scope: !228, inlinedAt: !234)
!234 = !DILocation(line: 799, column: 48, scope: !220, inlinedAt: !226)
!235 = !DILocalVariable(name: "self", arg: 1, scope: !236, file: !190, line: 325, type: !191)
!236 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h579035b218fd126bE", scope: !191, file: !190, line: 325, type: !197, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !195, declaration: !200, retainedNodes: !237)
!237 = !{!235}
!238 = !DILocation(line: 325, column: 25, scope: !236, inlinedAt: !239)
!239 = !DILocation(line: 107, column: 22, scope: !228, inlinedAt: !234)
!240 = !DILocation(line: 1230, column: 13, scope: !145)
!241 = !DILocalVariable(name: "self", scope: !242, file: !205, line: 106, type: !146, align: 8)
!242 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h3c0feeafd4536826E", scope: !146, file: !205, line: 106, type: !243, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !155, declaration: !246, retainedNodes: !247)
!243 = !DISubroutineType(types: !244)
!244 = !{!245, !146}
!245 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut [u8; 8]", baseType: !116, size: 64, align: 64, dwarfAddressSpace: 0)
!246 = !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h3c0feeafd4536826E", scope: !146, file: !205, line: 106, type: !243, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !155)
!247 = !{!241}
!248 = !DILocation(line: 106, column: 25, scope: !242, inlinedAt: !249)
!249 = !DILocation(line: 1233, column: 52, scope: !145)
!250 = !DILocation(line: 139, column: 26, scope: !204, inlinedAt: !218)
!251 = !DILocation(line: 1230, column: 19, scope: !134)
!252 = !DILocalVariable(name: "self", arg: 1, scope: !253, file: !190, line: 325, type: !150)
!253 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h08799208196caa31E", scope: !150, file: !190, line: 325, type: !254, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !155, declaration: !256, retainedNodes: !257)
!254 = !DISubroutineType(types: !255)
!255 = !{!245, !150}
!256 = !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h08799208196caa31E", scope: !150, file: !190, line: 325, type: !254, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !155)
!257 = !{!252}
!258 = !DILocation(line: 325, column: 25, scope: !253, inlinedAt: !259)
!259 = !DILocation(line: 107, column: 22, scope: !242, inlinedAt: !249)
!260 = !DILocalVariable(name: "self", arg: 1, scope: !261, file: !190, line: 448, type: !150)
!261 = distinct !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h7ac19fbc37c6a981E", scope: !150, file: !190, line: 448, type: !262, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !214, declaration: !264, retainedNodes: !265)
!262 = !DISubroutineType(types: !263)
!263 = !{!191, !150}
!264 = !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h7ac19fbc37c6a981E", scope: !150, file: !190, line: 448, type: !262, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !214)
!265 = !{!260}
!266 = !DILocation(line: 448, column: 26, scope: !261, inlinedAt: !267)
!267 = !DILocation(line: 142, column: 53, scope: !204, inlinedAt: !218)
!268 = !DILocalVariable(name: "self", arg: 1, scope: !269, file: !190, line: 325, type: !150)
!269 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h08799208196caa31E", scope: !150, file: !190, line: 325, type: !254, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !155, declaration: !256, retainedNodes: !270)
!270 = !{!268}
!271 = !DILocation(line: 325, column: 25, scope: !269, inlinedAt: !272)
!272 = !DILocation(line: 450, column: 46, scope: !261, inlinedAt: !267)
!273 = !DILocation(line: 1233, column: 48, scope: !145)
!274 = !DILocalVariable(name: "t", arg: 1, scope: !275, file: !179, line: 197, type: !154)
!275 = distinct !DISubprogram(name: "for_value_raw<[u8; 8]>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17hdaff655eda515f12E", scope: !162, file: !179, line: 197, type: !276, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !155, declaration: !278, retainedNodes: !279)
!276 = !DISubroutineType(types: !277)
!277 = !{!162, !154}
!278 = !DISubprogram(name: "for_value_raw<[u8; 8]>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17hdaff655eda515f12E", scope: !162, file: !179, line: 197, type: !276, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !155)
!279 = !{!274, !280, !282}
!280 = !DILocalVariable(name: "size", scope: !281, file: !179, line: 199, type: !9, align: 8)
!281 = distinct !DILexicalBlock(scope: !275, file: !179, line: 199, column: 9)
!282 = !DILocalVariable(name: "align", scope: !281, file: !179, line: 199, type: !9, align: 8)
!283 = !DILocation(line: 197, column: 50, scope: !275, inlinedAt: !284)
!284 = !DILocation(line: 1233, column: 26, scope: !145)
!285 = !DILocalVariable(name: "val", arg: 1, scope: !286, file: !111, line: 392, type: !154)
!286 = distinct !DISubprogram(name: "size_of_val_raw<[u8; 8]>", linkageName: "_ZN4core3mem15size_of_val_raw17hfc909d4054f2d680E", scope: !112, file: !111, line: 392, type: !287, scopeLine: 392, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !155, retainedNodes: !289)
!287 = !DISubroutineType(types: !288)
!288 = !{!9, !154}
!289 = !{!285}
!290 = !DILocation(line: 392, column: 48, scope: !286, inlinedAt: !291)
!291 = !DILocation(line: 199, column: 39, scope: !275, inlinedAt: !284)
!292 = !DILocalVariable(name: "val", arg: 1, scope: !293, file: !111, line: 534, type: !154)
!293 = distinct !DISubprogram(name: "align_of_val_raw<[u8; 8]>", linkageName: "_ZN4core3mem16align_of_val_raw17hc299c1e2be368a00E", scope: !112, file: !111, line: 534, type: !287, scopeLine: 534, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !155, retainedNodes: !294)
!294 = !{!292}
!295 = !DILocation(line: 534, column: 49, scope: !293, inlinedAt: !296)
!296 = !DILocation(line: 199, column: 64, scope: !275, inlinedAt: !284)
!297 = !DILocation(line: 394, column: 14, scope: !286, inlinedAt: !291)
!298 = !DILocation(line: 536, column: 14, scope: !293, inlinedAt: !296)
!299 = !DILocation(line: 199, column: 38, scope: !275, inlinedAt: !284)
!300 = !DILocation(line: 199, column: 14, scope: !281, inlinedAt: !284)
!301 = !DILocalVariable(name: "size", arg: 1, scope: !302, file: !179, line: 118, type: !9)
!302 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h628379f31bcedfe2E", scope: !162, file: !179, line: 118, type: !303, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !23, declaration: !305, retainedNodes: !306)
!303 = !DISubroutineType(types: !304)
!304 = !{!162, !9, !9}
!305 = !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h628379f31bcedfe2E", scope: !162, file: !179, line: 118, type: !303, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!306 = !{!301, !307}
!307 = !DILocalVariable(name: "align", arg: 2, scope: !302, file: !179, line: 118, type: !9)
!308 = !DILocation(line: 118, column: 51, scope: !302, inlinedAt: !309)
!309 = !DILocation(line: 201, column: 18, scope: !281, inlinedAt: !284)
!310 = !DILocation(line: 199, column: 20, scope: !281, inlinedAt: !284)
!311 = !DILocation(line: 118, column: 64, scope: !302, inlinedAt: !309)
!312 = !DILocalVariable(name: "align", arg: 1, scope: !313, file: !314, line: 77, type: !9)
!313 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h499a64ef351c6841E", scope: !168, file: !314, line: 77, type: !315, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !23, declaration: !317, retainedNodes: !318)
!314 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/alignment.rs", directory: "", checksumkind: CSK_MD5, checksum: "09998dabf99f2d06bc79b524351f25b6")
!315 = !DISubroutineType(types: !316)
!316 = !{!168, !9}
!317 = !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h499a64ef351c6841E", scope: !168, file: !314, line: 77, type: !315, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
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
!361 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hc558ea45af1dea7fE", scope: !191, file: !190, line: 197, type: !362, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !195, declaration: !364, retainedNodes: !365)
!362 = !DISubroutineType(types: !363)
!363 = !{!191, !199}
!364 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hc558ea45af1dea7fE", scope: !191, file: !190, line: 197, type: !362, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !195)
!365 = !{!360}
!366 = !DILocation(line: 197, column: 39, scope: !361, inlinedAt: !367)
!367 = !DILocation(line: 450, column: 18, scope: !261, inlinedAt: !267)
!368 = !DILocalVariable(name: "ptr", arg: 1, scope: !369, file: !190, line: 200, type: !199)
!369 = !DILexicalBlockFile(scope: !370, file: !190, discriminator: 0)
!370 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17hfe16f3ab6fe9592eE", scope: !371, file: !324, line: 2507, type: !373, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !195, retainedNodes: !375)
!371 = !DINamespace(name: "new_unchecked", scope: !372)
!372 = !DINamespace(name: "{impl#3}", scope: !151)
!373 = !DISubroutineType(types: !374)
!374 = !{null, !199}
!375 = !{!368}
!376 = !DILocation(line: 200, column: 13, scope: !369, inlinedAt: !377)
!377 = !DILocation(line: 2519, column: 13, scope: !378, inlinedAt: !367)
!378 = !DILexicalBlockFile(scope: !361, file: !324, discriminator: 0)
!379 = !DILocalVariable(name: "self", arg: 1, scope: !380, file: !381, line: 34, type: !199)
!380 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h555d56a2567c4255E", scope: !382, file: !381, line: 34, type: !384, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !195, retainedNodes: !386)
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
!392 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h49298bcae89e7656E", scope: !208, file: !205, line: 88, type: !393, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !195, declaration: !395, retainedNodes: !396)
!393 = !DISubroutineType(types: !394)
!394 = !{!208, !199}
!395 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h49298bcae89e7656E", scope: !208, file: !205, line: 88, type: !393, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !195)
!396 = !{!391}
!397 = !DILocation(line: 88, column: 39, scope: !392, inlinedAt: !398)
!398 = !DILocation(line: 142, column: 18, scope: !204, inlinedAt: !218)
!399 = !DILocalVariable(name: "ptr", arg: 1, scope: !400, file: !190, line: 197, type: !199)
!400 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hc558ea45af1dea7fE", scope: !191, file: !190, line: 197, type: !362, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !195, declaration: !364, retainedNodes: !401)
!401 = !{!399}
!402 = !DILocation(line: 197, column: 39, scope: !400, inlinedAt: !403)
!403 = !DILocation(line: 90, column: 36, scope: !392, inlinedAt: !398)
!404 = !DILocalVariable(name: "ptr", arg: 1, scope: !405, file: !190, line: 200, type: !199)
!405 = !DILexicalBlockFile(scope: !406, file: !190, discriminator: 0)
!406 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17hfe16f3ab6fe9592eE", scope: !371, file: !324, line: 2507, type: !373, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !195, retainedNodes: !407)
!407 = !{!404}
!408 = !DILocation(line: 200, column: 13, scope: !405, inlinedAt: !409)
!409 = !DILocation(line: 2519, column: 13, scope: !410, inlinedAt: !403)
!410 = !DILexicalBlockFile(scope: !400, file: !324, discriminator: 0)
!411 = !DILocalVariable(name: "self", arg: 1, scope: !412, file: !381, line: 34, type: !199)
!412 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h555d56a2567c4255E", scope: !382, file: !381, line: 34, type: !384, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !195, retainedNodes: !413)
!413 = !{!411}
!414 = !DILocation(line: 34, column: 26, scope: !412, inlinedAt: !415)
!415 = !DILocation(line: 200, column: 138, scope: !405, inlinedAt: !409)
!416 = !DILocation(line: 201, column: 13, scope: !400, inlinedAt: !403)
!417 = !DILocation(line: 326, column: 9, scope: !236, inlinedAt: !239)
!418 = !DILocalVariable(name: "ptr", arg: 1, scope: !419, file: !190, line: 197, type: !199)
!419 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hc558ea45af1dea7fE", scope: !191, file: !190, line: 197, type: !362, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !195, declaration: !364, retainedNodes: !420)
!420 = !{!418}
!421 = !DILocation(line: 197, column: 39, scope: !419, inlinedAt: !422)
!422 = !DILocation(line: 799, column: 18, scope: !220, inlinedAt: !226)
!423 = !DILocalVariable(name: "ptr", arg: 1, scope: !424, file: !190, line: 200, type: !199)
!424 = !DILexicalBlockFile(scope: !425, file: !190, discriminator: 0)
!425 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17hfe16f3ab6fe9592eE", scope: !371, file: !324, line: 2507, type: !373, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !195, retainedNodes: !426)
!426 = !{!423}
!427 = !DILocation(line: 200, column: 13, scope: !424, inlinedAt: !428)
!428 = !DILocation(line: 2519, column: 13, scope: !429, inlinedAt: !422)
!429 = !DILexicalBlockFile(scope: !419, file: !324, discriminator: 0)
!430 = !DILocalVariable(name: "self", arg: 1, scope: !431, file: !381, line: 34, type: !199)
!431 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h555d56a2567c4255E", scope: !382, file: !381, line: 34, type: !384, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !195, retainedNodes: !432)
!432 = !{!430}
!433 = !DILocation(line: 34, column: 26, scope: !431, inlinedAt: !434)
!434 = !DILocation(line: 200, column: 138, scope: !424, inlinedAt: !428)
!435 = !DILocation(line: 201, column: 13, scope: !419, inlinedAt: !422)
!436 = !DILocation(line: 1235, column: 17, scope: !161)
!437 = !{i64 1, i64 -9223372036854775807}
!438 = !DILocation(line: 1238, column: 6, scope: !134)
!439 = distinct !DISubprogram(name: "is_null<core::ffi::c_void>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h292a37209d466147E", scope: !382, file: !381, line: 34, type: !440, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !445, retainedNodes: !443)
!440 = !DISubroutineType(types: !441)
!441 = !{!342, !442}
!442 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::ffi::c_void", baseType: !28, size: 64, align: 64, dwarfAddressSpace: 0)
!443 = !{!444}
!444 = !DILocalVariable(name: "self", arg: 1, scope: !439, file: !381, line: 34, type: !442)
!445 = !{!446}
!446 = !DITemplateTypeParameter(name: "T", type: !28)
!447 = !DILocation(line: 34, column: 26, scope: !439)
!448 = !DILocation(line: 51, column: 37, scope: !439)
!449 = !DILocalVariable(name: "ptr", arg: 1, scope: !450, file: !381, line: 36, type: !199)
!450 = distinct !DISubprogram(name: "runtime_impl", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null12runtime_impl17h02646704a85e1779E", scope: !451, file: !381, line: 36, type: !384, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !23, retainedNodes: !452)
!451 = !DINamespace(name: "is_null", scope: !382)
!452 = !{!449}
!453 = !DILocation(line: 36, column: 25, scope: !450, inlinedAt: !454)
!454 = !DILocation(line: 51, column: 18, scope: !439)
!455 = !DILocalVariable(name: "self", arg: 1, scope: !456, file: !381, line: 210, type: !199)
!456 = distinct !DISubprogram(name: "addr<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4addr17ha15a6f4d15ada367E", scope: !382, file: !381, line: 210, type: !457, scopeLine: 210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !195, retainedNodes: !459)
!457 = !DISubroutineType(types: !458)
!458 = !{!9, !199}
!459 = !{!455}
!460 = !DILocation(line: 210, column: 17, scope: !456, inlinedAt: !461)
!461 = !DILocation(line: 37, column: 17, scope: !450, inlinedAt: !454)
!462 = !DILocalVariable(name: "self", arg: 1, scope: !463, file: !381, line: 58, type: !199)
!463 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17hcad3affa512eb987E", scope: !382, file: !381, line: 58, type: !464, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !468, retainedNodes: !467)
!464 = !DISubroutineType(types: !465)
!465 = !{!466, !199}
!466 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut ()", baseType: !7, size: 64, align: 64, dwarfAddressSpace: 0)
!467 = !{!462}
!468 = !{!196, !469}
!469 = !DITemplateTypeParameter(name: "U", type: !7)
!470 = !DILocation(line: 58, column: 26, scope: !463, inlinedAt: !471)
!471 = !DILocation(line: 214, column: 38, scope: !456, inlinedAt: !461)
!472 = !DILocation(line: 214, column: 18, scope: !456, inlinedAt: !461)
!473 = !DILocation(line: 37, column: 13, scope: !450, inlinedAt: !454)
!474 = !DILocation(line: 52, column: 6, scope: !439)
!475 = distinct !DISubprogram(name: "from_raw<[u8; 8]>", linkageName: "_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17h29a555ee34f5452fE", scope: !476, file: !135, line: 950, type: !477, scopeLine: 950, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !155, retainedNodes: !479)
!476 = !DINamespace(name: "{impl#6}", scope: !137)
!477 = !DISubroutineType(types: !478)
!478 = !{!115, !245}
!479 = !{!480}
!480 = !DILocalVariable(name: "raw", arg: 1, scope: !475, file: !135, line: 950, type: !245)
!481 = !DILocalVariable(name: "alloc", scope: !482, file: !135, line: 1006, type: !173, align: 1)
!482 = distinct !DISubprogram(name: "from_raw_in<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$11from_raw_in17h92ad9b5ba29fe828E", scope: !483, file: !135, line: 1006, type: !484, scopeLine: 1006, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !171, retainedNodes: !486)
!483 = !DINamespace(name: "{impl#7}", scope: !137)
!484 = !DISubroutineType(types: !485)
!485 = !{!115, !245, !173}
!486 = !{!487, !481}
!487 = !DILocalVariable(name: "raw", arg: 1, scope: !482, file: !135, line: 1006, type: !245)
!488 = !DILocation(line: 1006, column: 50, scope: !482, inlinedAt: !489)
!489 = !DILocation(line: 951, column: 18, scope: !475)
!490 = !DILocation(line: 950, column: 28, scope: !475)
!491 = !DILocation(line: 1006, column: 37, scope: !482, inlinedAt: !489)
!492 = !DILocalVariable(name: "ptr", arg: 1, scope: !493, file: !205, line: 88, type: !245)
!493 = distinct !DISubprogram(name: "new_unchecked<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h55949b755e7b9a0aE", scope: !146, file: !205, line: 88, type: !494, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !155, declaration: !496, retainedNodes: !497)
!494 = !DISubroutineType(types: !495)
!495 = !{!146, !245}
!496 = !DISubprogram(name: "new_unchecked<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h55949b755e7b9a0aE", scope: !146, file: !205, line: 88, type: !494, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !155)
!497 = !{!492}
!498 = !DILocation(line: 88, column: 39, scope: !493, inlinedAt: !499)
!499 = !DILocation(line: 1007, column: 22, scope: !482, inlinedAt: !489)
!500 = !DILocalVariable(name: "ptr", arg: 1, scope: !501, file: !190, line: 197, type: !245)
!501 = distinct !DISubprogram(name: "new_unchecked<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hdf4e0374b60b5352E", scope: !150, file: !190, line: 197, type: !502, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !155, declaration: !504, retainedNodes: !505)
!502 = !DISubroutineType(types: !503)
!503 = !{!150, !245}
!504 = !DISubprogram(name: "new_unchecked<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hdf4e0374b60b5352E", scope: !150, file: !190, line: 197, type: !502, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !155)
!505 = !{!500}
!506 = !DILocation(line: 197, column: 39, scope: !501, inlinedAt: !507)
!507 = !DILocation(line: 90, column: 36, scope: !493, inlinedAt: !499)
!508 = !DILocalVariable(name: "ptr", arg: 1, scope: !509, file: !190, line: 200, type: !245)
!509 = !DILexicalBlockFile(scope: !510, file: !190, discriminator: 0)
!510 = distinct !DISubprogram(name: "runtime<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h516701fdceeba350E", scope: !371, file: !324, line: 2507, type: !511, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !155, retainedNodes: !513)
!511 = !DISubroutineType(types: !512)
!512 = !{null, !245}
!513 = !{!508}
!514 = !DILocation(line: 200, column: 13, scope: !509, inlinedAt: !515)
!515 = !DILocation(line: 2519, column: 13, scope: !516, inlinedAt: !507)
!516 = !DILexicalBlockFile(scope: !501, file: !324, discriminator: 0)
!517 = !DILocalVariable(name: "self", arg: 1, scope: !518, file: !381, line: 34, type: !245)
!518 = distinct !DISubprogram(name: "is_null<[u8; 8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h4db80cea00ab4335E", scope: !382, file: !381, line: 34, type: !519, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !155, retainedNodes: !521)
!519 = !DISubroutineType(types: !520)
!520 = !{!342, !245}
!521 = !{!517}
!522 = !DILocation(line: 34, column: 26, scope: !518, inlinedAt: !523)
!523 = !DILocation(line: 200, column: 138, scope: !509, inlinedAt: !515)
!524 = !DILocation(line: 201, column: 13, scope: !501, inlinedAt: !507)
!525 = !DILocation(line: 90, column: 18, scope: !493, inlinedAt: !499)
!526 = !DILocation(line: 1007, column: 9, scope: !482, inlinedAt: !489)
!527 = !DILocation(line: 952, column: 6, scope: !475)
!528 = !{i64 1}
!529 = distinct !DISubprogram(name: "into_raw<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17hbcf440556c90edd3E", scope: !483, file: !135, line: 1051, type: !530, scopeLine: 1051, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !171, retainedNodes: !532)
!530 = !DISubroutineType(types: !531)
!531 = !{!245, !115}
!532 = !{!533}
!533 = !DILocalVariable(name: "b", arg: 1, scope: !529, file: !135, line: 1051, type: !115)
!534 = !DILocation(line: 1051, column: 21, scope: !529)
!535 = !DILocalVariable(name: "b", arg: 1, scope: !536, file: !135, line: 1103, type: !115)
!536 = distinct !DISubprogram(name: "into_raw_with_allocator<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$23into_raw_with_allocator17hb63a3019b4f68305E", scope: !483, file: !135, line: 1103, type: !537, scopeLine: 1103, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !171, retainedNodes: !543)
!537 = !DISubroutineType(types: !538)
!538 = !{!539, !115}
!539 = !DICompositeType(tag: DW_TAG_structure_type, name: "(*mut [u8; 8], alloc::alloc::Global)", file: !2, size: 64, align: 64, elements: !540, templateParams: !23, identifier: "8261421c82ce2ad47773787c50fec89")
!540 = !{!541, !542}
!541 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !539, file: !2, baseType: !245, size: 64, align: 64)
!542 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !539, file: !2, baseType: !173, align: 8, offset: 64)
!543 = !{!535, !544, !546}
!544 = !DILocalVariable(name: "leaked", scope: !545, file: !135, line: 1104, type: !146, align: 8)
!545 = distinct !DILexicalBlock(scope: !536, file: !135, line: 1104, column: 9)
!546 = !DILocalVariable(name: "alloc", scope: !545, file: !135, line: 1104, type: !173, align: 1)
!547 = !DILocation(line: 1103, column: 36, scope: !536, inlinedAt: !548)
!548 = !DILocation(line: 1052, column: 9, scope: !529)
!549 = !DILocalVariable(name: "b", arg: 1, scope: !550, file: !135, line: 1115, type: !115)
!550 = distinct !DISubprogram(name: "into_unique<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$11into_unique17he57e8f9fbad44d4aE", scope: !483, file: !135, line: 1115, type: !551, scopeLine: 1115, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !171, retainedNodes: !557)
!551 = !DISubroutineType(types: !552)
!552 = !{!553, !115}
!553 = !DICompositeType(tag: DW_TAG_structure_type, name: "(core::ptr::unique::Unique<[u8; 8]>, alloc::alloc::Global)", file: !2, size: 64, align: 64, elements: !554, templateParams: !23, identifier: "46594eee029b2bbaca745fac456633f4")
!554 = !{!555, !556}
!555 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !553, file: !2, baseType: !146, size: 64, align: 64)
!556 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !553, file: !2, baseType: !173, align: 8, offset: 64)
!557 = !{!549, !558}
!558 = !DILocalVariable(name: "alloc", scope: !559, file: !135, line: 1121, type: !173, align: 1)
!559 = distinct !DILexicalBlock(scope: !550, file: !135, line: 1121, column: 9)
!560 = !DILocation(line: 1115, column: 24, scope: !550, inlinedAt: !561)
!561 = !DILocation(line: 1104, column: 31, scope: !536, inlinedAt: !548)
!562 = !DILocalVariable(name: "src", scope: !563, file: !127, line: 1146, type: !570, align: 8)
!563 = distinct !DISubprogram(name: "read<alloc::alloc::Global>", linkageName: "_ZN4core3ptr4read17h3343e2bfc9dd85d9E", scope: !37, file: !127, line: 1146, type: !564, scopeLine: 1146, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !568, retainedNodes: !567)
!564 = !DISubroutineType(types: !565)
!565 = !{null, !566}
!566 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const alloc::alloc::Global", baseType: !173, size: 64, align: 64, dwarfAddressSpace: 0)
!567 = !{!562}
!568 = !{!569}
!569 = !DITemplateTypeParameter(name: "T", type: !173)
!570 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::alloc::Global", baseType: !173, size: 64, align: 64, dwarfAddressSpace: 0)
!571 = !DILocation(line: 1146, column: 29, scope: !563, inlinedAt: !572)
!572 = !DILocation(line: 1121, column: 30, scope: !550, inlinedAt: !561)
!573 = !DILocalVariable(name: "b", arg: 1, scope: !574, file: !135, line: 1174, type: !115)
!574 = distinct !DISubprogram(name: "leak<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$4leak17h242f06ed988d7509E", scope: !483, file: !135, line: 1174, type: !575, scopeLine: 1174, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !171, retainedNodes: !578)
!575 = !DISubroutineType(types: !576)
!576 = !{!577, !115}
!577 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut [u8; 8]", baseType: !116, size: 64, align: 64, dwarfAddressSpace: 0)
!578 = !{!573}
!579 = !DILocation(line: 1174, column: 21, scope: !574, inlinedAt: !580)
!580 = !DILocation(line: 1122, column: 23, scope: !559, inlinedAt: !561)
!581 = !DILocalVariable(name: "value", arg: 1, scope: !582, file: !583, line: 70, type: !115)
!582 = distinct !DISubprogram(name: "new<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17h65a530d581ed0255E", scope: !584, file: !583, line: 70, type: !588, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !121, declaration: !590, retainedNodes: !591)
!583 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/manually_drop.rs", directory: "", checksumkind: CSK_MD5, checksum: "757172e61d55c773a9468e6d26f74706")
!584 = !DICompositeType(tag: DW_TAG_structure_type, name: "ManuallyDrop<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", scope: !585, file: !2, size: 64, align: 64, elements: !586, templateParams: !121, identifier: "2075b9cdf4705a4fcfe3f07d2718950f")
!585 = !DINamespace(name: "manually_drop", scope: !112)
!586 = !{!587}
!587 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !584, file: !2, baseType: !115, size: 64, align: 64)
!588 = !DISubroutineType(types: !589)
!589 = !{!584, !115}
!590 = !DISubprogram(name: "new<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17h65a530d581ed0255E", scope: !584, file: !583, line: 70, type: !588, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !121)
!591 = !{!581}
!592 = !DILocation(line: 70, column: 22, scope: !582, inlinedAt: !593)
!593 = !DILocation(line: 1178, column: 24, scope: !574, inlinedAt: !580)
!594 = !DILocation(line: 1104, column: 22, scope: !545, inlinedAt: !548)
!595 = !DILocation(line: 1121, column: 13, scope: !559, inlinedAt: !561)
!596 = !DILocalVariable(name: "self", arg: 1, scope: !597, file: !583, line: 152, type: !604)
!597 = distinct !DISubprogram(name: "deref<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN91_$LT$core..mem..manually_drop..ManuallyDrop$LT$T$GT$$u20$as$u20$core..ops..deref..Deref$GT$5deref17h22435c374561a1f5E", scope: !598, file: !583, line: 152, type: !599, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !121, retainedNodes: !603)
!598 = !DINamespace(name: "{impl#2}", scope: !585)
!599 = !DISubroutineType(types: !600)
!600 = !{!601, !602}
!601 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::boxed::Box<[u8; 8], alloc::alloc::Global>", baseType: !115, size: 64, align: 64, dwarfAddressSpace: 0)
!602 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", baseType: !584, size: 64, align: 64, dwarfAddressSpace: 0)
!603 = !{!596}
!604 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", baseType: !584, size: 64, align: 64, dwarfAddressSpace: 0)
!605 = !DILocation(line: 152, column: 14, scope: !597, inlinedAt: !593)
!606 = !DILocalVariable(name: "self", scope: !607, file: !205, line: 106, type: !146, align: 8)
!607 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h3c0feeafd4536826E", scope: !146, file: !205, line: 106, type: !243, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !155, declaration: !246, retainedNodes: !608)
!608 = !{!606}
!609 = !DILocation(line: 106, column: 25, scope: !607, inlinedAt: !610)
!610 = !DILocation(line: 1178, column: 52, scope: !574, inlinedAt: !580)
!611 = !DILocation(line: 1104, column: 14, scope: !545, inlinedAt: !548)
!612 = !DILocalVariable(name: "pointer", arg: 1, scope: !613, file: !205, line: 194, type: !150)
!613 = distinct !DISubprogram(name: "from<[u8; 8]>", linkageName: "_ZN119_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..non_null..NonNull$LT$T$GT$$GT$$GT$4from17h0f3fc557ebe94b17E", scope: !614, file: !205, line: 194, type: !615, scopeLine: 194, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !155, retainedNodes: !617)
!614 = !DINamespace(name: "{impl#11}", scope: !147)
!615 = !DISubroutineType(types: !616)
!616 = !{!146, !150}
!617 = !{!612}
!618 = !DILocation(line: 194, column: 13, scope: !613, inlinedAt: !619)
!619 = !DILocation(line: 184, column: 9, scope: !620, inlinedAt: !626)
!620 = distinct !DISubprogram(name: "from<[u8; 8]>", linkageName: "_ZN95_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17h7c9cf0b9e7bf66eaE", scope: !621, file: !205, line: 183, type: !622, scopeLine: 183, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !155, retainedNodes: !624)
!621 = !DINamespace(name: "{impl#10}", scope: !147)
!622 = !DISubroutineType(types: !623)
!623 = !{!146, !577}
!624 = !{!625}
!625 = !DILocalVariable(name: "reference", arg: 1, scope: !620, file: !205, line: 183, type: !245)
!626 = !DILocation(line: 1122, column: 10, scope: !559, inlinedAt: !561)
!627 = !DILocalVariable(name: "self", scope: !628, file: !205, line: 106, type: !146, align: 8)
!628 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h3c0feeafd4536826E", scope: !146, file: !205, line: 106, type: !243, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !155, declaration: !246, retainedNodes: !629)
!629 = !{!627}
!630 = !DILocation(line: 106, column: 25, scope: !628, inlinedAt: !631)
!631 = !DILocation(line: 1105, column: 17, scope: !545, inlinedAt: !548)
!632 = !DILocalVariable(name: "self", arg: 1, scope: !633, file: !190, line: 325, type: !150)
!633 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h08799208196caa31E", scope: !150, file: !190, line: 325, type: !254, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !155, declaration: !256, retainedNodes: !634)
!634 = !{!632}
!635 = !DILocation(line: 325, column: 25, scope: !633, inlinedAt: !636)
!636 = !DILocation(line: 107, column: 22, scope: !628, inlinedAt: !631)
!637 = !DILocation(line: 71, column: 9, scope: !582, inlinedAt: !593)
!638 = !DILocalVariable(name: "self", arg: 1, scope: !639, file: !190, line: 325, type: !150)
!639 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h08799208196caa31E", scope: !150, file: !190, line: 325, type: !254, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !155, declaration: !256, retainedNodes: !640)
!640 = !{!638}
!641 = !DILocation(line: 325, column: 25, scope: !639, inlinedAt: !642)
!642 = !DILocation(line: 107, column: 22, scope: !607, inlinedAt: !610)
!643 = !DILocation(line: 326, column: 9, scope: !639, inlinedAt: !642)
!644 = !DILocation(line: 183, column: 13, scope: !620, inlinedAt: !626)
!645 = !DILocalVariable(name: "reference", arg: 1, scope: !646, file: !190, line: 809, type: !245)
!646 = distinct !DISubprogram(name: "from<[u8; 8]>", linkageName: "_ZN98_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17h7c091f623d169e07E", scope: !647, file: !190, line: 809, type: !648, scopeLine: 809, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !155, retainedNodes: !650)
!647 = !DINamespace(name: "{impl#17}", scope: !151)
!648 = !DISubroutineType(types: !649)
!649 = !{!150, !577}
!650 = !{!645}
!651 = !DILocation(line: 809, column: 13, scope: !646, inlinedAt: !652)
!652 = !DILocation(line: 184, column: 20, scope: !620, inlinedAt: !626)
!653 = !DILocation(line: 811, column: 18, scope: !646, inlinedAt: !652)
!654 = !DILocation(line: 326, column: 9, scope: !633, inlinedAt: !636)
!655 = !DILocation(line: 1105, column: 9, scope: !545, inlinedAt: !548)
!656 = !DILocation(line: 1053, column: 6, scope: !529)
!657 = distinct !DISubprogram(name: "main", linkageName: "_ZN35b55_memchr_return_derived_alias_uaf4main17h6a80b32883bb9120E", scope: !659, file: !658, line: 5, type: !21, scopeLine: 5, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !25, templateParams: !23, retainedNodes: !660)
!658 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "12f1e1464fa2f0ca4a1efef7d3abfb75")
!659 = !DINamespace(name: "b55_memchr_return_derived_alias_uaf", scope: null)
!660 = !{!661, !663}
!661 = !DILocalVariable(name: "base", scope: !662, file: !658, line: 6, type: !245, align: 8)
!662 = distinct !DILexicalBlock(scope: !657, file: !658, line: 6, column: 5)
!663 = !DILocalVariable(name: "returned", scope: !664, file: !658, line: 8, type: !442, align: 8)
!664 = distinct !DILexicalBlock(scope: !662, file: !658, line: 8, column: 9)
!665 = !DILocation(line: 6, column: 39, scope: !657)
!666 = !DILocation(line: 6, column: 30, scope: !657)
!667 = !DILocalVariable(name: "x", arg: 1, scope: !668, file: !135, line: 215, type: !116)
!668 = distinct !DISubprogram(name: "new<[u8; 8]>", linkageName: "_ZN5alloc5boxed12Box$LT$T$GT$3new17h4c0bae588791376dE", scope: !669, file: !135, line: 215, type: !670, scopeLine: 215, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !155, retainedNodes: !672)
!669 = !DINamespace(name: "{impl#0}", scope: !137)
!670 = !DISubroutineType(types: !671)
!671 = !{!115, !116}
!672 = !{!667}
!673 = !DILocation(line: 215, column: 16, scope: !668, inlinedAt: !674)
!674 = distinct !DILocation(line: 6, column: 30, scope: !657)
!675 = !DILocation(line: 217, column: 9, scope: !668, inlinedAt: !674)
!676 = !DILocation(line: 215, column: 5, scope: !668, inlinedAt: !674)
!677 = !DILocation(line: 217, column: 18, scope: !668, inlinedAt: !674)
!678 = !DILocation(line: 6, column: 16, scope: !657)
!679 = !DILocation(line: 6, column: 9, scope: !662)
!680 = !DILocalVariable(name: "self", arg: 1, scope: !681, file: !381, line: 58, type: !245)
!681 = distinct !DISubprogram(name: "cast<[u8; 8], core::ffi::c_void>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h46c10e6f8ca2d193E", scope: !382, file: !381, line: 58, type: !682, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !685, retainedNodes: !684)
!682 = !DISubroutineType(types: !683)
!683 = !{!442, !245}
!684 = !{!680}
!685 = !{!156, !686}
!686 = !DITemplateTypeParameter(name: "U", type: !28)
!687 = !DILocation(line: 58, column: 26, scope: !681, inlinedAt: !688)
!688 = distinct !DILocation(line: 8, column: 31, scope: !662)
!689 = !DILocation(line: 8, column: 24, scope: !662)
!690 = !DILocation(line: 8, column: 13, scope: !664)
!691 = !DILocation(line: 9, column: 13, scope: !664)
!692 = !DILocation(line: 9, column: 12, scope: !664)
!693 = !DILocation(line: 12, column: 23, scope: !664)
!694 = !DILocation(line: 12, column: 18, scope: !664)
!695 = !DILocation(line: 10, column: 18, scope: !664)
!696 = !DILocation(line: 10, column: 13, scope: !664)
!697 = !DILocation(line: 11, column: 23, scope: !664)
!698 = !DILocation(line: 11, column: 13, scope: !664)
!699 = !DILocation(line: 14, column: 2, scope: !657)
