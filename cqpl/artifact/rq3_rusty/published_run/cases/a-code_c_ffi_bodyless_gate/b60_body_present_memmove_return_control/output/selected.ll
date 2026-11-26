; ModuleID = 'rusty-main-module'
source_filename = "rusty-main-module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::marker::PhantomData<[u8; 8]>" = type {}

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h854c56343ff501d3E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h507ab0f937247e0eE", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h9a5787809992edbaE", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h9a5787809992edbaE" }>, align 8, !dbg !0
@alloc_38a9d1c1fccd92e612dd2762da060982 = private unnamed_addr constant <{}> zeroinitializer, align 1
@__rust_no_alloc_shim_is_unstable = external global i8
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h854c56343ff501d3E"(ptr align 8) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h507ab0f937247e0eE"(ptr) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h9a5787809992edbaE"(ptr align 8) unnamed_addr #0

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #2

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3mem4drop17hd1d9cf5c801f28e0E(ptr align 1 %0) unnamed_addr #0 !dbg !116 {
start:
  %_x = alloca ptr, align 8
  store ptr %0, ptr %_x, align 8
  call void @llvm.dbg.declare(metadata ptr %_x, metadata !126, metadata !DIExpression()), !dbg !129
  call void @"_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17h215ae2a433740b07E"(ptr align 8 %_x), !dbg !130
  ret void, !dbg !131
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17h215ae2a433740b07E"(ptr align 8 %_1) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !132 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !138, metadata !DIExpression()), !dbg !139
  %_6 = load ptr, ptr %_1, align 8, !dbg !139, !noundef !23
  br label %bb3, !dbg !139

bb3:                                              ; preds = %start
  call void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h08dd1dd1291d145aE"(ptr align 8 %_1), !dbg !139
  ret void, !dbg !139

bb4:                                              ; No predecessors!
  invoke void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h08dd1dd1291d145aE"(ptr align 8 %_1) #7
          to label %bb1 unwind label %terminate, !dbg !139

terminate:                                        ; preds = %bb4
  %1 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %2 = extractvalue { ptr, i32 } %1, 0
  %3 = extractvalue { ptr, i32 } %1, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #8, !dbg !139
  unreachable, !dbg !139

bb1:                                              ; preds = %bb4
  %4 = load ptr, ptr %0, align 8, !dbg !139, !noundef !23
  %5 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !139
  %6 = load i32, ptr %5, align 8, !dbg !139, !noundef !23
  %7 = insertvalue { ptr, i32 } poison, ptr %4, 0, !dbg !139
  %8 = insertvalue { ptr, i32 } %7, i32 %6, 1, !dbg !139
  resume { ptr, i32 } %8, !dbg !139
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h08dd1dd1291d145aE"(ptr align 8 %self) unnamed_addr #0 !dbg !140 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !149, metadata !DIExpression()), !dbg !181
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !166, metadata !DIExpression()), !dbg !182
  store ptr %layout, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !183, metadata !DIExpression()), !dbg !192
  call void @llvm.dbg.declare(metadata ptr %self1, metadata !194, metadata !DIExpression()), !dbg !208
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !225, metadata !DIExpression()), !dbg !231
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !233, metadata !DIExpression()), !dbg !239
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !241, metadata !DIExpression()), !dbg !244
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !233, metadata !DIExpression()), !dbg !239
  call void @llvm.dbg.declare(metadata ptr %unique.dbg.spill, metadata !225, metadata !DIExpression()), !dbg !231
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !150, metadata !DIExpression()), !dbg !246
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !247, metadata !DIExpression()), !dbg !254
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !223, metadata !DIExpression()), !dbg !256
  %ptr = load ptr, ptr %self, align 8, !dbg !257, !nonnull !23, !noundef !23
  store ptr %ptr, ptr %ptr.dbg.spill3, align 8, !dbg !257
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !150, metadata !DIExpression()), !dbg !246
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !247, metadata !DIExpression()), !dbg !254
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !258, metadata !DIExpression()), !dbg !264
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !223, metadata !DIExpression()), !dbg !256
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !266, metadata !DIExpression()), !dbg !272
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !274, metadata !DIExpression()), !dbg !277
  store ptr %ptr, ptr %t.dbg.spill, align 8, !dbg !279
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !280, metadata !DIExpression()), !dbg !289
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !291, metadata !DIExpression()), !dbg !296
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !298, metadata !DIExpression()), !dbg !301
  store i64 8, ptr %1, align 8, !dbg !303
  %_10 = load i64, ptr %1, align 8, !dbg !303, !noundef !23
  store i64 1, ptr %0, align 8, !dbg !304
  %_11 = load i64, ptr %0, align 8, !dbg !304, !noundef !23
  store i64 %_10, ptr %size.dbg.spill, align 8, !dbg !305
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !286, metadata !DIExpression()), !dbg !306
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !307, metadata !DIExpression()), !dbg !314
  store i64 %_11, ptr %align.dbg.spill, align 8, !dbg !305
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !288, metadata !DIExpression()), !dbg !316
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !313, metadata !DIExpression()), !dbg !317
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !318, metadata !DIExpression()), !dbg !325
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !327, metadata !DIExpression()), !dbg !336
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !339, metadata !DIExpression()), !dbg !350
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !352, metadata !DIExpression()), !dbg !359
  %2 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !361
  store i64 %_10, ptr %2, align 8, !dbg !361
  store i64 %_11, ptr %layout, align 8, !dbg !361
  %3 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !362
  %_5 = load i64, ptr %3, align 8, !dbg !362, !noundef !23
  %4 = icmp eq i64 %_5, 0, !dbg !363
  br i1 %4, label %bb3, label %bb1, !dbg !363

bb3:                                              ; preds = %start
  br label %bb4, !dbg !364

bb1:                                              ; preds = %start
  store ptr %ptr, ptr %ptr.dbg.spill4, align 8, !dbg !365
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !366, metadata !DIExpression()), !dbg !372
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !374, metadata !DIExpression()), !dbg !382
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !385, metadata !DIExpression()), !dbg !393
  store ptr %ptr, ptr %self1, align 8, !dbg !395
  %_22 = load ptr, ptr %self1, align 8, !dbg !396, !noundef !23
  store ptr %_22, ptr %ptr.dbg.spill5, align 8, !dbg !396
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !397, metadata !DIExpression()), !dbg !403
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !405, metadata !DIExpression()), !dbg !408
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !410, metadata !DIExpression()), !dbg !414
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !417, metadata !DIExpression()), !dbg !420
  store ptr %_22, ptr %unique, align 8, !dbg !422
  %_27 = load ptr, ptr %unique, align 8, !dbg !423, !noundef !23
  store ptr %_27, ptr %ptr.dbg.spill6, align 8, !dbg !423
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !424, metadata !DIExpression()), !dbg !427
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !429, metadata !DIExpression()), !dbg !433
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !436, metadata !DIExpression()), !dbg !439
  store ptr %_27, ptr %_8, align 8, !dbg !441
  %5 = load ptr, ptr %_8, align 8, !dbg !442, !nonnull !23, !noundef !23
  %6 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !442
  %7 = load i64, ptr %6, align 8, !dbg !442, !range !443, !noundef !23
  %8 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !442
  %9 = load i64, ptr %8, align 8, !dbg !442, !noundef !23
  call void @__global__dealloc_rusty(ptr align 1 %self, ptr %5, i64 %7, i64 %9), !dbg !442
  br label %bb4, !dbg !364

bb4:                                              ; preds = %bb1, %bb3
  ret void, !dbg !444
}

; Function Attrs: cold noinline noreturn nounwind nonlazybind uwtable
declare void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() unnamed_addr #3

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @__global__dealloc_rusty(ptr align 1, ptr, i64, i64) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @_ZN4core4hint9black_box17hf700537ba4adbca8E(ptr %dummy) unnamed_addr #0 !dbg !445 {
start:
  %0 = alloca ptr, align 8
  %dummy.dbg.spill = alloca ptr, align 8
  store ptr %dummy, ptr %dummy.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !452, metadata !DIExpression()), !dbg !455
  store ptr %dummy, ptr %0, align 8, !dbg !456
  call void asm sideeffect "", "r,~{memory}"(ptr %0), !dbg !456, !srcloc !457
  %_0 = load ptr, ptr %0, align 8, !dbg !456, !noundef !23
  ret ptr %_0, !dbg !458
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal align 1 ptr @"_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17h5bde2a697a07b853E"(ptr %raw) unnamed_addr #0 !dbg !459 {
start:
  %raw.dbg.spill = alloca ptr, align 8
  %_3 = alloca ptr, align 8
  %_2 = alloca ptr, align 8
  %_0 = alloca ptr, align 8
  %alloc.dbg.spill = alloca %"core::marker::PhantomData<[u8; 8]>", align 1
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !465, metadata !DIExpression()), !dbg !472
  store ptr %raw, ptr %raw.dbg.spill, align 8, !dbg !472
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !464, metadata !DIExpression()), !dbg !474
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !471, metadata !DIExpression()), !dbg !475
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !476, metadata !DIExpression()), !dbg !482
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !484, metadata !DIExpression()), !dbg !490
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !492, metadata !DIExpression()), !dbg !498
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !501, metadata !DIExpression()), !dbg !506
  store ptr %raw, ptr %_3, align 8, !dbg !508
  %0 = load ptr, ptr %_3, align 8, !dbg !509, !nonnull !23, !noundef !23
  store ptr %0, ptr %_2, align 8, !dbg !509
  %1 = load ptr, ptr %_2, align 8, !dbg !510, !nonnull !23, !noundef !23
  store ptr %1, ptr %_0, align 8, !dbg !510
  %2 = load ptr, ptr %_0, align 8, !dbg !511, !nonnull !23, !align !512, !noundef !23
  ret ptr %2, !dbg !511
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @"_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17hfc2e6e44fb4dca12E"(ptr align 1 %b) unnamed_addr #0 !dbg !513 {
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
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !517, metadata !DIExpression()), !dbg !518
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !519, metadata !DIExpression()), !dbg !531
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !533, metadata !DIExpression()), !dbg !544
  store ptr %b.dbg.spill, ptr %src.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %src.ref0.dbg.spill, metadata !546, metadata !DIExpression()), !dbg !555
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !557, metadata !DIExpression()), !dbg !563
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !565, metadata !DIExpression()), !dbg !576
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !530, metadata !DIExpression()), !dbg !578
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !542, metadata !DIExpression()), !dbg !579
  store ptr %self, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !580, metadata !DIExpression()), !dbg !589
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !590, metadata !DIExpression()), !dbg !593
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !528, metadata !DIExpression()), !dbg !595
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !596, metadata !DIExpression()), !dbg !602
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !611, metadata !DIExpression()), !dbg !614
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !616, metadata !DIExpression()), !dbg !619
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !528, metadata !DIExpression()), !dbg !595
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !611, metadata !DIExpression()), !dbg !614
  store ptr %b, ptr %self, align 8, !dbg !621
  %self1 = load ptr, ptr %self, align 8, !dbg !577, !nonnull !23, !noundef !23
  store ptr %self1, ptr %self.dbg.spill2, align 8, !dbg !577
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !590, metadata !DIExpression()), !dbg !593
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !622, metadata !DIExpression()), !dbg !625
  store ptr %self1, ptr %reference.dbg.spill, align 8, !dbg !627
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !609, metadata !DIExpression()), !dbg !628
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !629, metadata !DIExpression()), !dbg !635
  store ptr %self1, ptr %leaked, align 8, !dbg !637
  %_13 = load ptr, ptr %leaked, align 8, !dbg !638, !noundef !23
  store ptr %_13, ptr %_2, align 8, !dbg !639
  %_0 = load ptr, ptr %_2, align 8, !dbg !532, !noundef !23
  ret ptr %_0, !dbg !640
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN39b60_body_present_memmove_return_control4main17hbeb2ed3b3622ff70E() unnamed_addr #2 personality ptr @rust_eh_personality !dbg !641 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %1 = alloca i64, align 8
  %x.i3 = alloca [8 x i8], align 1
  %2 = alloca { ptr, i32 }, align 8
  %3 = alloca i64, align 8
  %x.i = alloca [8 x i8], align 1
  %self.dbg.spill.i2 = alloca { ptr, i64 }, align 8
  %self.dbg.spill.i1 = alloca ptr, align 8
  %self.dbg.spill.i = alloca ptr, align 8
  %returned.dbg.spill = alloca ptr, align 8
  %4 = alloca { ptr, i32 }, align 8
  %base.dbg.spill = alloca ptr, align 8
  %_5 = alloca [8 x i8], align 1
  %src = alloca ptr, align 8
  %_3 = alloca [8 x i8], align 1
  call void @llvm.dbg.declare(metadata ptr %src, metadata !647, metadata !DIExpression()), !dbg !651
  %5 = getelementptr inbounds [8 x i8], ptr %_3, i64 0, i64 0, !dbg !652
  store i8 65, ptr %5, align 1, !dbg !652
  %6 = getelementptr inbounds [8 x i8], ptr %_3, i64 0, i64 1, !dbg !652
  store i8 66, ptr %6, align 1, !dbg !652
  %7 = getelementptr inbounds [8 x i8], ptr %_3, i64 0, i64 2, !dbg !652
  store i8 67, ptr %7, align 1, !dbg !652
  %8 = getelementptr inbounds [8 x i8], ptr %_3, i64 0, i64 3, !dbg !652
  store i8 0, ptr %8, align 1, !dbg !652
  %9 = getelementptr inbounds [8 x i8], ptr %_3, i64 0, i64 4, !dbg !652
  store i8 1, ptr %9, align 1, !dbg !652
  %10 = getelementptr inbounds [8 x i8], ptr %_3, i64 0, i64 5, !dbg !652
  store i8 2, ptr %10, align 1, !dbg !652
  %11 = getelementptr inbounds [8 x i8], ptr %_3, i64 0, i64 6, !dbg !652
  store i8 3, ptr %11, align 1, !dbg !652
  %12 = getelementptr inbounds [8 x i8], ptr %_3, i64 0, i64 7, !dbg !652
  store i8 4, ptr %12, align 1, !dbg !652
  %13 = load i64, ptr %_3, align 1, !dbg !653
  store i64 %13, ptr %1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %x.i3, ptr align 8 %1, i64 8, i1 false)
  call void @llvm.dbg.declare(metadata ptr %x.i3, metadata !654, metadata !DIExpression()), !dbg !660
  %_4.i4 = invoke ptr @_ZN5alloc5alloc15exchange_malloc_rusty(i64 8, i64 1)
          to label %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h57d50e6d589a0046E.exit6" unwind label %cleanup.i5, !dbg !662

cleanup.i5:                                       ; preds = %start
  %14 = landingpad { ptr, i32 }
          cleanup
  %15 = extractvalue { ptr, i32 } %14, 0
  %16 = extractvalue { ptr, i32 } %14, 1
  store ptr %15, ptr %0, align 8
  %17 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1
  store i32 %16, ptr %17, align 8
  %18 = load ptr, ptr %0, align 8, !dbg !663, !noundef !23
  %19 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !663
  %20 = load i32, ptr %19, align 8, !dbg !663, !noundef !23
  %21 = insertvalue { ptr, i32 } poison, ptr %18, 0, !dbg !663
  %22 = insertvalue { ptr, i32 } %21, i32 %20, 1, !dbg !663
  resume { ptr, i32 } %22, !dbg !663

"_ZN5alloc5boxed12Box$LT$T$GT$3new17h57d50e6d589a0046E.exit6": ; preds = %start
  %23 = load <8 x i8>, ptr %x.i3, align 1, !dbg !664
  store <8 x i8> %23, ptr %_4.i4, align 1, !dbg !664
  %base = call ptr @"_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17hfc2e6e44fb4dca12E"(ptr align 1 %_4.i4), !dbg !665
  store ptr %base, ptr %base.dbg.spill, align 8, !dbg !665
  call void @llvm.dbg.declare(metadata ptr %base.dbg.spill, metadata !645, metadata !DIExpression()), !dbg !666
  %24 = getelementptr inbounds [8 x i8], ptr %_5, i64 0, i64 0, !dbg !667
  call void @llvm.memset.p0.i64(ptr align 1 %24, i8 1, i64 8, i1 false), !dbg !667
  %25 = load i64, ptr %_5, align 1, !dbg !668
  store i64 %25, ptr %3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %x.i, ptr align 8 %3, i64 8, i1 false)
  call void @llvm.dbg.declare(metadata ptr %x.i, metadata !654, metadata !DIExpression()), !dbg !669
  %_4.i = invoke ptr @_ZN5alloc5alloc15exchange_malloc_rusty(i64 8, i64 1)
          to label %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h57d50e6d589a0046E.exit" unwind label %cleanup.i, !dbg !671

cleanup.i:                                        ; preds = %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h57d50e6d589a0046E.exit6"
  %26 = landingpad { ptr, i32 }
          cleanup
  %27 = extractvalue { ptr, i32 } %26, 0
  %28 = extractvalue { ptr, i32 } %26, 1
  store ptr %27, ptr %2, align 8
  %29 = getelementptr inbounds { ptr, i32 }, ptr %2, i32 0, i32 1
  store i32 %28, ptr %29, align 8
  %30 = load ptr, ptr %2, align 8, !dbg !672, !noundef !23
  %31 = getelementptr inbounds { ptr, i32 }, ptr %2, i32 0, i32 1, !dbg !672
  %32 = load i32, ptr %31, align 8, !dbg !672, !noundef !23
  %33 = insertvalue { ptr, i32 } poison, ptr %30, 0, !dbg !672
  %34 = insertvalue { ptr, i32 } %33, i32 %32, 1, !dbg !672
  resume { ptr, i32 } %34, !dbg !672

"_ZN5alloc5boxed12Box$LT$T$GT$3new17h57d50e6d589a0046E.exit": ; preds = %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h57d50e6d589a0046E.exit6"
  %35 = load <8 x i8>, ptr %x.i, align 1, !dbg !673
  store <8 x i8> %35, ptr %_4.i, align 1, !dbg !673
  store ptr %_4.i, ptr %src, align 8, !dbg !668
  store ptr %base, ptr %self.dbg.spill.i, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill.i, metadata !674, metadata !DIExpression()), !dbg !681
  br label %bb4, !dbg !683

bb12:                                             ; preds = %cleanup
  invoke void @"_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17h215ae2a433740b07E"(ptr align 8 %src) #7
          to label %bb13 unwind label %terminate, !dbg !684

cleanup:                                          ; preds = %bb9, %bb8, %bb7, %bb6
  %36 = landingpad { ptr, i32 }
          cleanup
  %37 = extractvalue { ptr, i32 } %36, 0
  %38 = extractvalue { ptr, i32 } %36, 1
  %39 = getelementptr inbounds { ptr, i32 }, ptr %4, i32 0, i32 0
  store ptr %37, ptr %39, align 8
  %40 = getelementptr inbounds { ptr, i32 }, ptr %4, i32 0, i32 1
  store i32 %38, ptr %40, align 8
  br label %bb12

bb4:                                              ; preds = %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h57d50e6d589a0046E.exit"
  %_18 = load ptr, ptr %src, align 8, !dbg !685, !noundef !23
  store ptr %_18, ptr %self.dbg.spill.i2, align 8
  %41 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill.i2, i32 0, i32 1
  store i64 8, ptr %41, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill.i2, metadata !686, metadata !DIExpression()), !dbg !699
  br label %bb5, !dbg !701

bb5:                                              ; preds = %bb4
  store ptr %_18, ptr %self.dbg.spill.i1, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill.i1, metadata !702, metadata !DIExpression()), !dbg !712
  br label %bb6, !dbg !714

bb6:                                              ; preds = %bb5
  %returned = invoke ptr @memmove(ptr %base, ptr %_18, i64 8)
          to label %bb7 unwind label %cleanup, !dbg !715

bb7:                                              ; preds = %bb6
  store ptr %returned, ptr %returned.dbg.spill, align 8, !dbg !715
  call void @llvm.dbg.declare(metadata ptr %returned.dbg.spill, metadata !649, metadata !DIExpression()), !dbg !716
  %_13 = invoke ptr @_ZN4core4hint9black_box17hf700537ba4adbca8E(ptr %returned)
          to label %bb8 unwind label %cleanup, !dbg !717

bb8:                                              ; preds = %bb7
  %_16 = invoke align 1 ptr @"_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17h5bde2a697a07b853E"(ptr %base)
          to label %bb9 unwind label %cleanup, !dbg !718

bb9:                                              ; preds = %bb8
  invoke void @_ZN4core3mem4drop17hd1d9cf5c801f28e0E(ptr align 1 %_16)
          to label %bb10 unwind label %cleanup, !dbg !719

bb10:                                             ; preds = %bb9
  call void @"_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17h215ae2a433740b07E"(ptr align 8 %src), !dbg !684
  ret void, !dbg !720

terminate:                                        ; preds = %bb12
  %42 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %43 = extractvalue { ptr, i32 } %42, 0
  %44 = extractvalue { ptr, i32 } %42, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #8, !dbg !721
  unreachable, !dbg !721

bb13:                                             ; preds = %bb12
  %45 = load ptr, ptr %4, align 8, !dbg !721, !noundef !23
  %46 = getelementptr inbounds { ptr, i32 }, ptr %4, i32 0, i32 1, !dbg !721
  %47 = load i32, ptr %46, align 8, !dbg !721, !noundef !23
  %48 = insertvalue { ptr, i32 } poison, ptr %45, 0, !dbg !721
  %49 = insertvalue { ptr, i32 } %48, i32 %47, 1, !dbg !721
  resume { ptr, i32 } %49, !dbg !721
}

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #4

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local ptr @_ZN5alloc5alloc15exchange_malloc_rusty(i64, i64) unnamed_addr #0

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #5

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @memmove(ptr noundef %0, ptr noundef %1, i64 noundef %2) #6 !dbg !722 {
  call void @llvm.dbg.value(metadata ptr %0, metadata !731, metadata !DIExpression()), !dbg !732
  call void @llvm.dbg.value(metadata ptr %1, metadata !733, metadata !DIExpression()), !dbg !732
  call void @llvm.dbg.value(metadata i64 %2, metadata !734, metadata !DIExpression()), !dbg !732
  call void @llvm.dbg.value(metadata ptr %0, metadata !735, metadata !DIExpression()), !dbg !732
  call void @llvm.dbg.value(metadata ptr %1, metadata !738, metadata !DIExpression()), !dbg !732
  %4 = icmp ult ptr %0, %1, !dbg !741
  br i1 %4, label %5, label %15, !dbg !743

5:                                                ; preds = %3
  call void @llvm.dbg.value(metadata i64 0, metadata !744, metadata !DIExpression()), !dbg !747
  br label %6, !dbg !748

6:                                                ; preds = %12, %5
  %.01 = phi i64 [ 0, %5 ], [ %13, %12 ], !dbg !749
  call void @llvm.dbg.value(metadata i64 %.01, metadata !744, metadata !DIExpression()), !dbg !747
  %7 = icmp ult i64 %.01, %2, !dbg !750
  br i1 %7, label %8, label %14, !dbg !752

8:                                                ; preds = %6
  %9 = getelementptr inbounds i8, ptr %1, i64 %.01, !dbg !753
  %10 = load i8, ptr %9, align 1, !dbg !753
  %11 = getelementptr inbounds i8, ptr %0, i64 %.01, !dbg !755
  store i8 %10, ptr %11, align 1, !dbg !756
  br label %12, !dbg !757

12:                                               ; preds = %8
  %13 = add i64 %.01, 1, !dbg !758
  call void @llvm.dbg.value(metadata i64 %13, metadata !744, metadata !DIExpression()), !dbg !747
  br label %6, !dbg !759, !llvm.loop !760

14:                                               ; preds = %6
  br label %30, !dbg !763

15:                                               ; preds = %3
  %16 = icmp ugt ptr %0, %1, !dbg !764
  br i1 %16, label %17, label %29, !dbg !766

17:                                               ; preds = %15
  call void @llvm.dbg.value(metadata i64 %2, metadata !767, metadata !DIExpression()), !dbg !770
  br label %18, !dbg !771

18:                                               ; preds = %26, %17
  %.0 = phi i64 [ %2, %17 ], [ %27, %26 ], !dbg !772
  call void @llvm.dbg.value(metadata i64 %.0, metadata !767, metadata !DIExpression()), !dbg !770
  %19 = icmp ugt i64 %.0, 0, !dbg !773
  br i1 %19, label %20, label %28, !dbg !775

20:                                               ; preds = %18
  %21 = sub i64 %.0, 1, !dbg !776
  %22 = getelementptr inbounds i8, ptr %1, i64 %21, !dbg !778
  %23 = load i8, ptr %22, align 1, !dbg !778
  %24 = sub i64 %.0, 1, !dbg !779
  %25 = getelementptr inbounds i8, ptr %0, i64 %24, !dbg !780
  store i8 %23, ptr %25, align 1, !dbg !781
  br label %26, !dbg !782

26:                                               ; preds = %20
  %27 = add i64 %.0, -1, !dbg !783
  call void @llvm.dbg.value(metadata i64 %27, metadata !767, metadata !DIExpression()), !dbg !770
  br label %18, !dbg !784, !llvm.loop !785

28:                                               ; preds = %18
  br label %29, !dbg !787

29:                                               ; preds = %28, %15
  br label %30

30:                                               ; preds = %29, %14
  ret ptr %0, !dbg !788
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.value(metadata, metadata, metadata) #1

attributes #0 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { cold noinline noreturn nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #4 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #6 = { noinline nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-builtin-memmove" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { noinline }
attributes #8 = { noinline noreturn nounwind }

!llvm.ident = !{!24, !25}
!llvm.dbg.cu = !{!26, !106}
!llvm.module.flags = !{!108, !109, !110, !111, !112, !113, !114, !115}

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
!26 = distinct !DICompileUnit(language: DW_LANG_Rust, file: !27, producer: "clang LLVM (rustc version 1.73.0-nightly (0d95f9132 2023-07-26))", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !28, globals: !105, splitDebugInlining: false)
!27 = !DIFile(filename: "src/main.rs/@/rmg1dmrsmkj3zyd", directory: "/tmp/project")
!28 = !{!29, !36}
!29 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "c_void", scope: !30, file: !2, baseType: !32, size: 8, align: 8, flags: DIFlagEnumClass, elements: !33)
!30 = !DINamespace(name: "ffi", scope: !31)
!31 = !DINamespace(name: "core", scope: null)
!32 = !DIBasicType(name: "u8", size: 8, encoding: DW_ATE_unsigned)
!33 = !{!34, !35}
!34 = !DIEnumerator(name: "__variant1", value: 0, isUnsigned: true)
!35 = !DIEnumerator(name: "__variant2", value: 1, isUnsigned: true)
!36 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "AlignmentEnum64", scope: !37, file: !2, baseType: !39, size: 64, align: 64, flags: DIFlagEnumClass, elements: !40)
!37 = !DINamespace(name: "alignment", scope: !38)
!38 = !DINamespace(name: "ptr", scope: !31)
!39 = !DIBasicType(name: "u64", size: 64, encoding: DW_ATE_unsigned)
!40 = !{!41, !42, !43, !44, !45, !46, !47, !48, !49, !50, !51, !52, !53, !54, !55, !56, !57, !58, !59, !60, !61, !62, !63, !64, !65, !66, !67, !68, !69, !70, !71, !72, !73, !74, !75, !76, !77, !78, !79, !80, !81, !82, !83, !84, !85, !86, !87, !88, !89, !90, !91, !92, !93, !94, !95, !96, !97, !98, !99, !100, !101, !102, !103, !104}
!41 = !DIEnumerator(name: "_Align1Shl0", value: 1, isUnsigned: true)
!42 = !DIEnumerator(name: "_Align1Shl1", value: 2, isUnsigned: true)
!43 = !DIEnumerator(name: "_Align1Shl2", value: 4, isUnsigned: true)
!44 = !DIEnumerator(name: "_Align1Shl3", value: 8, isUnsigned: true)
!45 = !DIEnumerator(name: "_Align1Shl4", value: 16, isUnsigned: true)
!46 = !DIEnumerator(name: "_Align1Shl5", value: 32, isUnsigned: true)
!47 = !DIEnumerator(name: "_Align1Shl6", value: 64, isUnsigned: true)
!48 = !DIEnumerator(name: "_Align1Shl7", value: 128, isUnsigned: true)
!49 = !DIEnumerator(name: "_Align1Shl8", value: 256, isUnsigned: true)
!50 = !DIEnumerator(name: "_Align1Shl9", value: 512, isUnsigned: true)
!51 = !DIEnumerator(name: "_Align1Shl10", value: 1024, isUnsigned: true)
!52 = !DIEnumerator(name: "_Align1Shl11", value: 2048, isUnsigned: true)
!53 = !DIEnumerator(name: "_Align1Shl12", value: 4096, isUnsigned: true)
!54 = !DIEnumerator(name: "_Align1Shl13", value: 8192, isUnsigned: true)
!55 = !DIEnumerator(name: "_Align1Shl14", value: 16384, isUnsigned: true)
!56 = !DIEnumerator(name: "_Align1Shl15", value: 32768, isUnsigned: true)
!57 = !DIEnumerator(name: "_Align1Shl16", value: 65536, isUnsigned: true)
!58 = !DIEnumerator(name: "_Align1Shl17", value: 131072, isUnsigned: true)
!59 = !DIEnumerator(name: "_Align1Shl18", value: 262144, isUnsigned: true)
!60 = !DIEnumerator(name: "_Align1Shl19", value: 524288, isUnsigned: true)
!61 = !DIEnumerator(name: "_Align1Shl20", value: 1048576, isUnsigned: true)
!62 = !DIEnumerator(name: "_Align1Shl21", value: 2097152, isUnsigned: true)
!63 = !DIEnumerator(name: "_Align1Shl22", value: 4194304, isUnsigned: true)
!64 = !DIEnumerator(name: "_Align1Shl23", value: 8388608, isUnsigned: true)
!65 = !DIEnumerator(name: "_Align1Shl24", value: 16777216, isUnsigned: true)
!66 = !DIEnumerator(name: "_Align1Shl25", value: 33554432, isUnsigned: true)
!67 = !DIEnumerator(name: "_Align1Shl26", value: 67108864, isUnsigned: true)
!68 = !DIEnumerator(name: "_Align1Shl27", value: 134217728, isUnsigned: true)
!69 = !DIEnumerator(name: "_Align1Shl28", value: 268435456, isUnsigned: true)
!70 = !DIEnumerator(name: "_Align1Shl29", value: 536870912, isUnsigned: true)
!71 = !DIEnumerator(name: "_Align1Shl30", value: 1073741824, isUnsigned: true)
!72 = !DIEnumerator(name: "_Align1Shl31", value: 2147483648, isUnsigned: true)
!73 = !DIEnumerator(name: "_Align1Shl32", value: 4294967296, isUnsigned: true)
!74 = !DIEnumerator(name: "_Align1Shl33", value: 8589934592, isUnsigned: true)
!75 = !DIEnumerator(name: "_Align1Shl34", value: 17179869184, isUnsigned: true)
!76 = !DIEnumerator(name: "_Align1Shl35", value: 34359738368, isUnsigned: true)
!77 = !DIEnumerator(name: "_Align1Shl36", value: 68719476736, isUnsigned: true)
!78 = !DIEnumerator(name: "_Align1Shl37", value: 137438953472, isUnsigned: true)
!79 = !DIEnumerator(name: "_Align1Shl38", value: 274877906944, isUnsigned: true)
!80 = !DIEnumerator(name: "_Align1Shl39", value: 549755813888, isUnsigned: true)
!81 = !DIEnumerator(name: "_Align1Shl40", value: 1099511627776, isUnsigned: true)
!82 = !DIEnumerator(name: "_Align1Shl41", value: 2199023255552, isUnsigned: true)
!83 = !DIEnumerator(name: "_Align1Shl42", value: 4398046511104, isUnsigned: true)
!84 = !DIEnumerator(name: "_Align1Shl43", value: 8796093022208, isUnsigned: true)
!85 = !DIEnumerator(name: "_Align1Shl44", value: 17592186044416, isUnsigned: true)
!86 = !DIEnumerator(name: "_Align1Shl45", value: 35184372088832, isUnsigned: true)
!87 = !DIEnumerator(name: "_Align1Shl46", value: 70368744177664, isUnsigned: true)
!88 = !DIEnumerator(name: "_Align1Shl47", value: 140737488355328, isUnsigned: true)
!89 = !DIEnumerator(name: "_Align1Shl48", value: 281474976710656, isUnsigned: true)
!90 = !DIEnumerator(name: "_Align1Shl49", value: 562949953421312, isUnsigned: true)
!91 = !DIEnumerator(name: "_Align1Shl50", value: 1125899906842624, isUnsigned: true)
!92 = !DIEnumerator(name: "_Align1Shl51", value: 2251799813685248, isUnsigned: true)
!93 = !DIEnumerator(name: "_Align1Shl52", value: 4503599627370496, isUnsigned: true)
!94 = !DIEnumerator(name: "_Align1Shl53", value: 9007199254740992, isUnsigned: true)
!95 = !DIEnumerator(name: "_Align1Shl54", value: 18014398509481984, isUnsigned: true)
!96 = !DIEnumerator(name: "_Align1Shl55", value: 36028797018963968, isUnsigned: true)
!97 = !DIEnumerator(name: "_Align1Shl56", value: 72057594037927936, isUnsigned: true)
!98 = !DIEnumerator(name: "_Align1Shl57", value: 144115188075855872, isUnsigned: true)
!99 = !DIEnumerator(name: "_Align1Shl58", value: 288230376151711744, isUnsigned: true)
!100 = !DIEnumerator(name: "_Align1Shl59", value: 576460752303423488, isUnsigned: true)
!101 = !DIEnumerator(name: "_Align1Shl60", value: 1152921504606846976, isUnsigned: true)
!102 = !DIEnumerator(name: "_Align1Shl61", value: 2305843009213693952, isUnsigned: true)
!103 = !DIEnumerator(name: "_Align1Shl62", value: 4611686018427387904, isUnsigned: true)
!104 = !DIEnumerator(name: "_Align1Shl63", value: 9223372036854775808, isUnsigned: true)
!105 = !{!0}
!106 = distinct !DICompileUnit(language: DW_LANG_C11, file: !107, producer: "Debian clang version 16.0.6 (15~deb12u1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false, nameTableKind: None)
!107 = !DIFile(filename: "src/memmove.c", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "fd5fc1ed5ea404943413add217c99067")
!108 = !{i32 8, !"PIC Level", i32 2}
!109 = !{i32 7, !"PIE Level", i32 2}
!110 = !{i32 2, !"RtLibUseGOT", i32 1}
!111 = !{i32 7, !"Dwarf Version", i32 5}
!112 = !{i32 2, !"Debug Info Version", i32 3}
!113 = !{i32 1, !"wchar_size", i32 4}
!114 = !{i32 7, !"uwtable", i32 2}
!115 = !{i32 7, !"frame-pointer", i32 2}
!116 = distinct !DISubprogram(name: "drop<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN4core3mem4drop17hd1d9cf5c801f28e0E", scope: !118, file: !117, line: 987, type: !119, scopeLine: 987, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !127, retainedNodes: !125)
!117 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "649b5410b75659e664abe347c740dcc3")
!118 = !DINamespace(name: "mem", scope: !31)
!119 = !DISubroutineType(types: !120)
!120 = !{null, !121}
!121 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "alloc::boxed::Box<[u8; 8], alloc::alloc::Global>", baseType: !122, size: 64, align: 64, dwarfAddressSpace: 0)
!122 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 64, align: 8, elements: !123)
!123 = !{!124}
!124 = !DISubrange(count: 8, lowerBound: 0)
!125 = !{!126}
!126 = !DILocalVariable(name: "_x", arg: 1, scope: !116, file: !117, line: 987, type: !121)
!127 = !{!128}
!128 = !DITemplateTypeParameter(name: "T", type: !121)
!129 = !DILocation(line: 987, column: 16, scope: !116)
!130 = !DILocation(line: 987, column: 24, scope: !116)
!131 = !DILocation(line: 987, column: 25, scope: !116)
!132 = distinct !DISubprogram(name: "drop_in_place<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17h215ae2a433740b07E", scope: !38, file: !133, line: 497, type: !134, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !127, retainedNodes: !137)
!133 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "dfdd5a2e45dc68ca91fd8b633881a6d6")
!134 = !DISubroutineType(types: !135)
!135 = !{null, !136}
!136 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::boxed::Box<[u8; 8], alloc::alloc::Global>", baseType: !121, size: 64, align: 64, dwarfAddressSpace: 0)
!137 = !{!138}
!138 = !DILocalVariable(arg: 1, scope: !132, file: !133, line: 497, type: !136)
!139 = !DILocation(line: 497, column: 1, scope: !132)
!140 = distinct !DISubprogram(name: "drop<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h08dd1dd1291d145aE", scope: !142, file: !141, line: 1227, type: !145, scopeLine: 1227, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !177, retainedNodes: !148)
!141 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/boxed.rs", directory: "", checksumkind: CSK_MD5, checksum: "220b829ed773aa995e7e1275cc5f1b0b")
!142 = !DINamespace(name: "{impl#8}", scope: !143)
!143 = !DINamespace(name: "boxed", scope: !144)
!144 = !DINamespace(name: "alloc", scope: null)
!145 = !DISubroutineType(types: !146)
!146 = !{null, !147}
!147 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::boxed::Box<[u8; 8], alloc::alloc::Global>", baseType: !121, size: 64, align: 64, dwarfAddressSpace: 0)
!148 = !{!149, !150, !166}
!149 = !DILocalVariable(name: "self", arg: 1, scope: !140, file: !141, line: 1227, type: !147)
!150 = !DILocalVariable(name: "ptr", scope: !151, file: !141, line: 1230, type: !152, align: 8)
!151 = distinct !DILexicalBlock(scope: !140, file: !141, line: 1230, column: 9)
!152 = !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<[u8; 8]>", scope: !153, file: !2, size: 64, align: 64, elements: !154, templateParams: !161, identifier: "57079f3cbe2d0cffdd47add65000cb93")
!153 = !DINamespace(name: "unique", scope: !38)
!154 = !{!155, !163}
!155 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !152, file: !2, baseType: !156, size: 64, align: 64)
!156 = !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<[u8; 8]>", scope: !157, file: !2, size: 64, align: 64, elements: !158, templateParams: !161, identifier: "3f920d05121492355591a16a79cc340")
!157 = !DINamespace(name: "non_null", scope: !38)
!158 = !{!159}
!159 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !156, file: !2, baseType: !160, size: 64, align: 64)
!160 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const [u8; 8]", baseType: !122, size: 64, align: 64, dwarfAddressSpace: 0)
!161 = !{!162}
!162 = !DITemplateTypeParameter(name: "T", type: !122)
!163 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !152, file: !2, baseType: !164, align: 8)
!164 = !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<[u8; 8]>", scope: !165, file: !2, align: 8, elements: !23, templateParams: !161, identifier: "7fbfa8022441f38939d49c57281d5aa3")
!165 = !DINamespace(name: "marker", scope: !31)
!166 = !DILocalVariable(name: "layout", scope: !167, file: !141, line: 1233, type: !168, align: 8)
!167 = distinct !DILexicalBlock(scope: !151, file: !141, line: 1233, column: 13)
!168 = !DICompositeType(tag: DW_TAG_structure_type, name: "Layout", scope: !169, file: !2, size: 128, align: 64, elements: !171, templateParams: !23, identifier: "e572e2d8e4a66b3b4c62801a14a42022")
!169 = !DINamespace(name: "layout", scope: !170)
!170 = !DINamespace(name: "alloc", scope: !31)
!171 = !{!172, !173}
!172 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !168, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!173 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !168, file: !2, baseType: !174, size: 64, align: 64)
!174 = !DICompositeType(tag: DW_TAG_structure_type, name: "Alignment", scope: !37, file: !2, size: 64, align: 64, elements: !175, templateParams: !23, identifier: "53e7465057f5059f4d4815ecaef0aed4")
!175 = !{!176}
!176 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !174, file: !2, baseType: !36, size: 64, align: 64)
!177 = !{!162, !178}
!178 = !DITemplateTypeParameter(name: "A", type: !179)
!179 = !DICompositeType(tag: DW_TAG_structure_type, name: "Global", scope: !180, file: !2, align: 8, elements: !23, identifier: "88df75db01bbb9c13c65e01a4721ecc")
!180 = !DINamespace(name: "alloc", scope: !144)
!181 = !DILocation(line: 1227, column: 13, scope: !140)
!182 = !DILocation(line: 1233, column: 17, scope: !167)
!183 = !DILocalVariable(name: "self", arg: 1, scope: !184, file: !185, line: 128, type: !191)
!184 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hb14b844e87512e6aE", scope: !168, file: !185, line: 128, type: !186, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !23, declaration: !189, retainedNodes: !190)
!185 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/alloc/layout.rs", directory: "", checksumkind: CSK_MD5, checksum: "d613bdab018a93b8c272cd9c9695c075")
!186 = !DISubroutineType(types: !187)
!187 = !{!9, !188}
!188 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::alloc::layout::Layout", baseType: !168, size: 64, align: 64, dwarfAddressSpace: 0)
!189 = !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hb14b844e87512e6aE", scope: !168, file: !185, line: 128, type: !186, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!190 = !{!183}
!191 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::alloc::layout::Layout", baseType: !168, size: 64, align: 64, dwarfAddressSpace: 0)
!192 = !DILocation(line: 128, column: 23, scope: !184, inlinedAt: !193)
!193 = !DILocation(line: 1234, column: 23, scope: !167)
!194 = !DILocalVariable(name: "self", arg: 1, scope: !195, file: !196, line: 325, type: !197)
!195 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hd81e70206f62ae02E", scope: !197, file: !196, line: 325, type: !203, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !201, declaration: !206, retainedNodes: !207)
!196 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/non_null.rs", directory: "", checksumkind: CSK_MD5, checksum: "40b742b4ed978e8adca19e7a6eff23dc")
!197 = !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<u8>", scope: !157, file: !2, size: 64, align: 64, elements: !198, templateParams: !201, identifier: "90e58bc23055dca9c3925004006e86")
!198 = !{!199}
!199 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !197, file: !2, baseType: !200, size: 64, align: 64)
!200 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const u8", baseType: !32, size: 64, align: 64, dwarfAddressSpace: 0)
!201 = !{!202}
!202 = !DITemplateTypeParameter(name: "T", type: !32)
!203 = !DISubroutineType(types: !204)
!204 = !{!205, !197}
!205 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut u8", baseType: !32, size: 64, align: 64, dwarfAddressSpace: 0)
!206 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hd81e70206f62ae02E", scope: !197, file: !196, line: 325, type: !203, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !201)
!207 = !{!194}
!208 = !DILocation(line: 325, column: 25, scope: !195, inlinedAt: !209)
!209 = !DILocation(line: 142, column: 60, scope: !210, inlinedAt: !224)
!210 = distinct !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17h5d94604ab3be4777E", scope: !152, file: !211, line: 139, type: !212, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !220, declaration: !219, retainedNodes: !222)
!211 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/unique.rs", directory: "", checksumkind: CSK_MD5, checksum: "b03d94b280bcfecff8d78a47d618956e")
!212 = !DISubroutineType(types: !213)
!213 = !{!214, !152}
!214 = !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<u8>", scope: !153, file: !2, size: 64, align: 64, elements: !215, templateParams: !201, identifier: "9f4a21bc1f200edf4d7a824b1100c8dd")
!215 = !{!216, !217}
!216 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !214, file: !2, baseType: !197, size: 64, align: 64)
!217 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !214, file: !2, baseType: !218, align: 8)
!218 = !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<u8>", scope: !165, file: !2, align: 8, elements: !23, templateParams: !201, identifier: "74c925ef05305f202bb19a00dc87a715")
!219 = !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17h5d94604ab3be4777E", scope: !152, file: !211, line: 139, type: !212, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !220)
!220 = !{!162, !221}
!221 = !DITemplateTypeParameter(name: "U", type: !32)
!222 = !{!223}
!223 = !DILocalVariable(name: "self", scope: !210, file: !211, line: 139, type: !152, align: 8)
!224 = !DILocation(line: 1235, column: 50, scope: !167)
!225 = !DILocalVariable(name: "unique", scope: !226, file: !196, line: 796, type: !214, align: 8)
!226 = distinct !DISubprogram(name: "from<u8>", linkageName: "_ZN119_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..unique..Unique$LT$T$GT$$GT$$GT$4from17hbd0e5a015155b108E", scope: !227, file: !196, line: 796, type: !228, scopeLine: 796, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !201, retainedNodes: !230)
!227 = !DINamespace(name: "{impl#16}", scope: !157)
!228 = !DISubroutineType(types: !229)
!229 = !{!197, !214}
!230 = !{!225}
!231 = !DILocation(line: 796, column: 13, scope: !226, inlinedAt: !232)
!232 = !DILocation(line: 1235, column: 35, scope: !167)
!233 = !DILocalVariable(name: "self", scope: !234, file: !211, line: 106, type: !214, align: 8)
!234 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hbdebc56e96bf2806E", scope: !214, file: !211, line: 106, type: !235, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !201, declaration: !237, retainedNodes: !238)
!235 = !DISubroutineType(types: !236)
!236 = !{!205, !214}
!237 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hbdebc56e96bf2806E", scope: !214, file: !211, line: 106, type: !235, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !201)
!238 = !{!233}
!239 = !DILocation(line: 106, column: 25, scope: !234, inlinedAt: !240)
!240 = !DILocation(line: 799, column: 48, scope: !226, inlinedAt: !232)
!241 = !DILocalVariable(name: "self", arg: 1, scope: !242, file: !196, line: 325, type: !197)
!242 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hd81e70206f62ae02E", scope: !197, file: !196, line: 325, type: !203, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !201, declaration: !206, retainedNodes: !243)
!243 = !{!241}
!244 = !DILocation(line: 325, column: 25, scope: !242, inlinedAt: !245)
!245 = !DILocation(line: 107, column: 22, scope: !234, inlinedAt: !240)
!246 = !DILocation(line: 1230, column: 13, scope: !151)
!247 = !DILocalVariable(name: "self", scope: !248, file: !211, line: 106, type: !152, align: 8)
!248 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hccc45fcb8a79b1ceE", scope: !152, file: !211, line: 106, type: !249, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !161, declaration: !252, retainedNodes: !253)
!249 = !DISubroutineType(types: !250)
!250 = !{!251, !152}
!251 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut [u8; 8]", baseType: !122, size: 64, align: 64, dwarfAddressSpace: 0)
!252 = !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hccc45fcb8a79b1ceE", scope: !152, file: !211, line: 106, type: !249, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !161)
!253 = !{!247}
!254 = !DILocation(line: 106, column: 25, scope: !248, inlinedAt: !255)
!255 = !DILocation(line: 1233, column: 52, scope: !151)
!256 = !DILocation(line: 139, column: 26, scope: !210, inlinedAt: !224)
!257 = !DILocation(line: 1230, column: 19, scope: !140)
!258 = !DILocalVariable(name: "self", arg: 1, scope: !259, file: !196, line: 325, type: !156)
!259 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hf80099aa0d46fb16E", scope: !156, file: !196, line: 325, type: !260, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !161, declaration: !262, retainedNodes: !263)
!260 = !DISubroutineType(types: !261)
!261 = !{!251, !156}
!262 = !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hf80099aa0d46fb16E", scope: !156, file: !196, line: 325, type: !260, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !161)
!263 = !{!258}
!264 = !DILocation(line: 325, column: 25, scope: !259, inlinedAt: !265)
!265 = !DILocation(line: 107, column: 22, scope: !248, inlinedAt: !255)
!266 = !DILocalVariable(name: "self", arg: 1, scope: !267, file: !196, line: 448, type: !156)
!267 = distinct !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h135722165bec1cb1E", scope: !156, file: !196, line: 448, type: !268, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !220, declaration: !270, retainedNodes: !271)
!268 = !DISubroutineType(types: !269)
!269 = !{!197, !156}
!270 = !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h135722165bec1cb1E", scope: !156, file: !196, line: 448, type: !268, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !220)
!271 = !{!266}
!272 = !DILocation(line: 448, column: 26, scope: !267, inlinedAt: !273)
!273 = !DILocation(line: 142, column: 53, scope: !210, inlinedAt: !224)
!274 = !DILocalVariable(name: "self", arg: 1, scope: !275, file: !196, line: 325, type: !156)
!275 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hf80099aa0d46fb16E", scope: !156, file: !196, line: 325, type: !260, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !161, declaration: !262, retainedNodes: !276)
!276 = !{!274}
!277 = !DILocation(line: 325, column: 25, scope: !275, inlinedAt: !278)
!278 = !DILocation(line: 450, column: 46, scope: !267, inlinedAt: !273)
!279 = !DILocation(line: 1233, column: 48, scope: !151)
!280 = !DILocalVariable(name: "t", arg: 1, scope: !281, file: !185, line: 197, type: !160)
!281 = distinct !DISubprogram(name: "for_value_raw<[u8; 8]>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17h491a1bc6eb03086aE", scope: !168, file: !185, line: 197, type: !282, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !161, declaration: !284, retainedNodes: !285)
!282 = !DISubroutineType(types: !283)
!283 = !{!168, !160}
!284 = !DISubprogram(name: "for_value_raw<[u8; 8]>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17h491a1bc6eb03086aE", scope: !168, file: !185, line: 197, type: !282, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !161)
!285 = !{!280, !286, !288}
!286 = !DILocalVariable(name: "size", scope: !287, file: !185, line: 199, type: !9, align: 8)
!287 = distinct !DILexicalBlock(scope: !281, file: !185, line: 199, column: 9)
!288 = !DILocalVariable(name: "align", scope: !287, file: !185, line: 199, type: !9, align: 8)
!289 = !DILocation(line: 197, column: 50, scope: !281, inlinedAt: !290)
!290 = !DILocation(line: 1233, column: 26, scope: !151)
!291 = !DILocalVariable(name: "val", arg: 1, scope: !292, file: !117, line: 392, type: !160)
!292 = distinct !DISubprogram(name: "size_of_val_raw<[u8; 8]>", linkageName: "_ZN4core3mem15size_of_val_raw17h9f1f1f4b53fd6d2eE", scope: !118, file: !117, line: 392, type: !293, scopeLine: 392, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !161, retainedNodes: !295)
!293 = !DISubroutineType(types: !294)
!294 = !{!9, !160}
!295 = !{!291}
!296 = !DILocation(line: 392, column: 48, scope: !292, inlinedAt: !297)
!297 = !DILocation(line: 199, column: 39, scope: !281, inlinedAt: !290)
!298 = !DILocalVariable(name: "val", arg: 1, scope: !299, file: !117, line: 534, type: !160)
!299 = distinct !DISubprogram(name: "align_of_val_raw<[u8; 8]>", linkageName: "_ZN4core3mem16align_of_val_raw17he35aea2e784374d1E", scope: !118, file: !117, line: 534, type: !293, scopeLine: 534, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !161, retainedNodes: !300)
!300 = !{!298}
!301 = !DILocation(line: 534, column: 49, scope: !299, inlinedAt: !302)
!302 = !DILocation(line: 199, column: 64, scope: !281, inlinedAt: !290)
!303 = !DILocation(line: 394, column: 14, scope: !292, inlinedAt: !297)
!304 = !DILocation(line: 536, column: 14, scope: !299, inlinedAt: !302)
!305 = !DILocation(line: 199, column: 38, scope: !281, inlinedAt: !290)
!306 = !DILocation(line: 199, column: 14, scope: !287, inlinedAt: !290)
!307 = !DILocalVariable(name: "size", arg: 1, scope: !308, file: !185, line: 118, type: !9)
!308 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17hb26baefe994bdbcbE", scope: !168, file: !185, line: 118, type: !309, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !23, declaration: !311, retainedNodes: !312)
!309 = !DISubroutineType(types: !310)
!310 = !{!168, !9, !9}
!311 = !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17hb26baefe994bdbcbE", scope: !168, file: !185, line: 118, type: !309, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!312 = !{!307, !313}
!313 = !DILocalVariable(name: "align", arg: 2, scope: !308, file: !185, line: 118, type: !9)
!314 = !DILocation(line: 118, column: 51, scope: !308, inlinedAt: !315)
!315 = !DILocation(line: 201, column: 18, scope: !287, inlinedAt: !290)
!316 = !DILocation(line: 199, column: 20, scope: !287, inlinedAt: !290)
!317 = !DILocation(line: 118, column: 64, scope: !308, inlinedAt: !315)
!318 = !DILocalVariable(name: "align", arg: 1, scope: !319, file: !320, line: 77, type: !9)
!319 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17hefc58637e26d372aE", scope: !174, file: !320, line: 77, type: !321, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !23, declaration: !323, retainedNodes: !324)
!320 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/alignment.rs", directory: "", checksumkind: CSK_MD5, checksum: "09998dabf99f2d06bc79b524351f25b6")
!321 = !DISubroutineType(types: !322)
!322 = !{!174, !9}
!323 = !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17hefc58637e26d372aE", scope: !174, file: !320, line: 77, type: !321, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!324 = !{!318}
!325 = !DILocation(line: 77, column: 39, scope: !319, inlinedAt: !326)
!326 = !DILocation(line: 120, column: 40, scope: !308, inlinedAt: !315)
!327 = !DILocalVariable(name: "align", arg: 1, scope: !328, file: !320, line: 80, type: !9)
!328 = !DILexicalBlockFile(scope: !329, file: !320, discriminator: 0)
!329 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !331, file: !330, line: 2507, type: !333, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !23, retainedNodes: !335)
!330 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/intrinsics.rs", directory: "", checksumkind: CSK_MD5, checksum: "7539ce1ad5cc4da50c7ebea7f944cff0")
!331 = !DINamespace(name: "new_unchecked", scope: !332)
!332 = !DINamespace(name: "{impl#0}", scope: !37)
!333 = !DISubroutineType(types: !334)
!334 = !{null, !9}
!335 = !{!327}
!336 = !DILocation(line: 80, column: 13, scope: !328, inlinedAt: !337)
!337 = !DILocation(line: 2519, column: 13, scope: !338, inlinedAt: !326)
!338 = !DILexicalBlockFile(scope: !319, file: !330, discriminator: 0)
!339 = !DILocalVariable(name: "self", arg: 1, scope: !340, file: !341, line: 1267, type: !9)
!340 = !DILexicalBlockFile(scope: !342, file: !341, discriminator: 0)
!341 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "485b7f1260dde1d93a4b675baf0b06e5")
!342 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !344, file: !343, line: 2169, type: !346, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !23, retainedNodes: !349)
!343 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/uint_macros.rs", directory: "", checksumkind: CSK_MD5, checksum: "9f9a8c2611080e433b531f707b01187e")
!344 = !DINamespace(name: "{impl#11}", scope: !345)
!345 = !DINamespace(name: "num", scope: !31)
!346 = !DISubroutineType(types: !347)
!347 = !{!348, !9}
!348 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!349 = !{!339}
!350 = !DILocation(line: 1267, column: 5, scope: !340, inlinedAt: !351)
!351 = !DILocation(line: 82, column: 41, scope: !328, inlinedAt: !337)
!352 = !DILocalVariable(name: "self", arg: 1, scope: !353, file: !341, line: 1267, type: !9)
!353 = !DILexicalBlockFile(scope: !354, file: !341, discriminator: 0)
!354 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !344, file: !343, line: 106, type: !355, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !23, retainedNodes: !358)
!355 = !DISubroutineType(types: !356)
!356 = !{!357, !9}
!357 = !DIBasicType(name: "u32", size: 32, encoding: DW_ATE_unsigned)
!358 = !{!352}
!359 = !DILocation(line: 1267, column: 5, scope: !353, inlinedAt: !360)
!360 = !DILocation(line: 2170, column: 18, scope: !342, inlinedAt: !351)
!361 = !DILocation(line: 120, column: 18, scope: !308, inlinedAt: !315)
!362 = !DILocation(line: 129, column: 9, scope: !184, inlinedAt: !193)
!363 = !DILocation(line: 1234, column: 16, scope: !167)
!364 = !DILocation(line: 1234, column: 13, scope: !167)
!365 = !DILocation(line: 450, column: 41, scope: !267, inlinedAt: !273)
!366 = !DILocalVariable(name: "ptr", arg: 1, scope: !367, file: !196, line: 197, type: !205)
!367 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h42990c81bd04cb37E", scope: !197, file: !196, line: 197, type: !368, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !201, declaration: !370, retainedNodes: !371)
!368 = !DISubroutineType(types: !369)
!369 = !{!197, !205}
!370 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h42990c81bd04cb37E", scope: !197, file: !196, line: 197, type: !368, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !201)
!371 = !{!366}
!372 = !DILocation(line: 197, column: 39, scope: !367, inlinedAt: !373)
!373 = !DILocation(line: 450, column: 18, scope: !267, inlinedAt: !273)
!374 = !DILocalVariable(name: "ptr", arg: 1, scope: !375, file: !196, line: 200, type: !205)
!375 = !DILexicalBlockFile(scope: !376, file: !196, discriminator: 0)
!376 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h67dbfdfb050b7707E", scope: !377, file: !330, line: 2507, type: !379, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !201, retainedNodes: !381)
!377 = !DINamespace(name: "new_unchecked", scope: !378)
!378 = !DINamespace(name: "{impl#3}", scope: !157)
!379 = !DISubroutineType(types: !380)
!380 = !{null, !205}
!381 = !{!374}
!382 = !DILocation(line: 200, column: 13, scope: !375, inlinedAt: !383)
!383 = !DILocation(line: 2519, column: 13, scope: !384, inlinedAt: !373)
!384 = !DILexicalBlockFile(scope: !367, file: !330, discriminator: 0)
!385 = !DILocalVariable(name: "self", arg: 1, scope: !386, file: !387, line: 34, type: !205)
!386 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17ha9a16eb98625a7c4E", scope: !388, file: !387, line: 34, type: !390, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !201, retainedNodes: !392)
!387 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mut_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "eda7c59918c57fd8d0dc6c8dafe7fdbe")
!388 = !DINamespace(name: "{impl#0}", scope: !389)
!389 = !DINamespace(name: "mut_ptr", scope: !38)
!390 = !DISubroutineType(types: !391)
!391 = !{!348, !205}
!392 = !{!385}
!393 = !DILocation(line: 34, column: 26, scope: !386, inlinedAt: !394)
!394 = !DILocation(line: 200, column: 138, scope: !375, inlinedAt: !383)
!395 = !DILocation(line: 201, column: 13, scope: !367, inlinedAt: !373)
!396 = !DILocation(line: 326, column: 9, scope: !195, inlinedAt: !209)
!397 = !DILocalVariable(name: "ptr", arg: 1, scope: !398, file: !211, line: 88, type: !205)
!398 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h3af239aa472db887E", scope: !214, file: !211, line: 88, type: !399, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !201, declaration: !401, retainedNodes: !402)
!399 = !DISubroutineType(types: !400)
!400 = !{!214, !205}
!401 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h3af239aa472db887E", scope: !214, file: !211, line: 88, type: !399, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !201)
!402 = !{!397}
!403 = !DILocation(line: 88, column: 39, scope: !398, inlinedAt: !404)
!404 = !DILocation(line: 142, column: 18, scope: !210, inlinedAt: !224)
!405 = !DILocalVariable(name: "ptr", arg: 1, scope: !406, file: !196, line: 197, type: !205)
!406 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h42990c81bd04cb37E", scope: !197, file: !196, line: 197, type: !368, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !201, declaration: !370, retainedNodes: !407)
!407 = !{!405}
!408 = !DILocation(line: 197, column: 39, scope: !406, inlinedAt: !409)
!409 = !DILocation(line: 90, column: 36, scope: !398, inlinedAt: !404)
!410 = !DILocalVariable(name: "ptr", arg: 1, scope: !411, file: !196, line: 200, type: !205)
!411 = !DILexicalBlockFile(scope: !412, file: !196, discriminator: 0)
!412 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h67dbfdfb050b7707E", scope: !377, file: !330, line: 2507, type: !379, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !201, retainedNodes: !413)
!413 = !{!410}
!414 = !DILocation(line: 200, column: 13, scope: !411, inlinedAt: !415)
!415 = !DILocation(line: 2519, column: 13, scope: !416, inlinedAt: !409)
!416 = !DILexicalBlockFile(scope: !406, file: !330, discriminator: 0)
!417 = !DILocalVariable(name: "self", arg: 1, scope: !418, file: !387, line: 34, type: !205)
!418 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17ha9a16eb98625a7c4E", scope: !388, file: !387, line: 34, type: !390, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !201, retainedNodes: !419)
!419 = !{!417}
!420 = !DILocation(line: 34, column: 26, scope: !418, inlinedAt: !421)
!421 = !DILocation(line: 200, column: 138, scope: !411, inlinedAt: !415)
!422 = !DILocation(line: 201, column: 13, scope: !406, inlinedAt: !409)
!423 = !DILocation(line: 326, column: 9, scope: !242, inlinedAt: !245)
!424 = !DILocalVariable(name: "ptr", arg: 1, scope: !425, file: !196, line: 197, type: !205)
!425 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h42990c81bd04cb37E", scope: !197, file: !196, line: 197, type: !368, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !201, declaration: !370, retainedNodes: !426)
!426 = !{!424}
!427 = !DILocation(line: 197, column: 39, scope: !425, inlinedAt: !428)
!428 = !DILocation(line: 799, column: 18, scope: !226, inlinedAt: !232)
!429 = !DILocalVariable(name: "ptr", arg: 1, scope: !430, file: !196, line: 200, type: !205)
!430 = !DILexicalBlockFile(scope: !431, file: !196, discriminator: 0)
!431 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h67dbfdfb050b7707E", scope: !377, file: !330, line: 2507, type: !379, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !201, retainedNodes: !432)
!432 = !{!429}
!433 = !DILocation(line: 200, column: 13, scope: !430, inlinedAt: !434)
!434 = !DILocation(line: 2519, column: 13, scope: !435, inlinedAt: !428)
!435 = !DILexicalBlockFile(scope: !425, file: !330, discriminator: 0)
!436 = !DILocalVariable(name: "self", arg: 1, scope: !437, file: !387, line: 34, type: !205)
!437 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17ha9a16eb98625a7c4E", scope: !388, file: !387, line: 34, type: !390, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !201, retainedNodes: !438)
!438 = !{!436}
!439 = !DILocation(line: 34, column: 26, scope: !437, inlinedAt: !440)
!440 = !DILocation(line: 200, column: 138, scope: !430, inlinedAt: !434)
!441 = !DILocation(line: 201, column: 13, scope: !425, inlinedAt: !428)
!442 = !DILocation(line: 1235, column: 17, scope: !167)
!443 = !{i64 1, i64 -9223372036854775807}
!444 = !DILocation(line: 1238, column: 6, scope: !140)
!445 = distinct !DISubprogram(name: "black_box<*mut core::ffi::c_void>", linkageName: "_ZN4core4hint9black_box17hf700537ba4adbca8E", scope: !447, file: !446, line: 292, type: !448, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !453, retainedNodes: !451)
!446 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/hint.rs", directory: "", checksumkind: CSK_MD5, checksum: "abfb30215b829e2044a72c49db9551bc")
!447 = !DINamespace(name: "hint", scope: !31)
!448 = !DISubroutineType(types: !449)
!449 = !{!450, !450}
!450 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::ffi::c_void", baseType: !29, size: 64, align: 64, dwarfAddressSpace: 0)
!451 = !{!452}
!452 = !DILocalVariable(name: "dummy", arg: 1, scope: !445, file: !446, line: 292, type: !450)
!453 = !{!454}
!454 = !DITemplateTypeParameter(name: "T", type: !450)
!455 = !DILocation(line: 292, column: 27, scope: !445)
!456 = !DILocation(line: 293, column: 5, scope: !445)
!457 = !{i32 337419}
!458 = !DILocation(line: 294, column: 2, scope: !445)
!459 = distinct !DISubprogram(name: "from_raw<[u8; 8]>", linkageName: "_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17h5bde2a697a07b853E", scope: !460, file: !141, line: 950, type: !461, scopeLine: 950, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !161, retainedNodes: !463)
!460 = !DINamespace(name: "{impl#6}", scope: !143)
!461 = !DISubroutineType(types: !462)
!462 = !{!121, !251}
!463 = !{!464}
!464 = !DILocalVariable(name: "raw", arg: 1, scope: !459, file: !141, line: 950, type: !251)
!465 = !DILocalVariable(name: "alloc", scope: !466, file: !141, line: 1006, type: !179, align: 1)
!466 = distinct !DISubprogram(name: "from_raw_in<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$11from_raw_in17hf31e95afc3c4af0bE", scope: !467, file: !141, line: 1006, type: !468, scopeLine: 1006, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !177, retainedNodes: !470)
!467 = !DINamespace(name: "{impl#7}", scope: !143)
!468 = !DISubroutineType(types: !469)
!469 = !{!121, !251, !179}
!470 = !{!471, !465}
!471 = !DILocalVariable(name: "raw", arg: 1, scope: !466, file: !141, line: 1006, type: !251)
!472 = !DILocation(line: 1006, column: 50, scope: !466, inlinedAt: !473)
!473 = !DILocation(line: 951, column: 18, scope: !459)
!474 = !DILocation(line: 950, column: 28, scope: !459)
!475 = !DILocation(line: 1006, column: 37, scope: !466, inlinedAt: !473)
!476 = !DILocalVariable(name: "ptr", arg: 1, scope: !477, file: !211, line: 88, type: !251)
!477 = distinct !DISubprogram(name: "new_unchecked<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h01d686602d39f99cE", scope: !152, file: !211, line: 88, type: !478, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !161, declaration: !480, retainedNodes: !481)
!478 = !DISubroutineType(types: !479)
!479 = !{!152, !251}
!480 = !DISubprogram(name: "new_unchecked<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h01d686602d39f99cE", scope: !152, file: !211, line: 88, type: !478, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !161)
!481 = !{!476}
!482 = !DILocation(line: 88, column: 39, scope: !477, inlinedAt: !483)
!483 = !DILocation(line: 1007, column: 22, scope: !466, inlinedAt: !473)
!484 = !DILocalVariable(name: "ptr", arg: 1, scope: !485, file: !196, line: 197, type: !251)
!485 = distinct !DISubprogram(name: "new_unchecked<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h39f4ed44605dc181E", scope: !156, file: !196, line: 197, type: !486, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !161, declaration: !488, retainedNodes: !489)
!486 = !DISubroutineType(types: !487)
!487 = !{!156, !251}
!488 = !DISubprogram(name: "new_unchecked<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h39f4ed44605dc181E", scope: !156, file: !196, line: 197, type: !486, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !161)
!489 = !{!484}
!490 = !DILocation(line: 197, column: 39, scope: !485, inlinedAt: !491)
!491 = !DILocation(line: 90, column: 36, scope: !477, inlinedAt: !483)
!492 = !DILocalVariable(name: "ptr", arg: 1, scope: !493, file: !196, line: 200, type: !251)
!493 = !DILexicalBlockFile(scope: !494, file: !196, discriminator: 0)
!494 = distinct !DISubprogram(name: "runtime<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h45e3539c25cd7875E", scope: !377, file: !330, line: 2507, type: !495, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !161, retainedNodes: !497)
!495 = !DISubroutineType(types: !496)
!496 = !{null, !251}
!497 = !{!492}
!498 = !DILocation(line: 200, column: 13, scope: !493, inlinedAt: !499)
!499 = !DILocation(line: 2519, column: 13, scope: !500, inlinedAt: !491)
!500 = !DILexicalBlockFile(scope: !485, file: !330, discriminator: 0)
!501 = !DILocalVariable(name: "self", arg: 1, scope: !502, file: !387, line: 34, type: !251)
!502 = distinct !DISubprogram(name: "is_null<[u8; 8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h091dd865e37a5e9eE", scope: !388, file: !387, line: 34, type: !503, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !161, retainedNodes: !505)
!503 = !DISubroutineType(types: !504)
!504 = !{!348, !251}
!505 = !{!501}
!506 = !DILocation(line: 34, column: 26, scope: !502, inlinedAt: !507)
!507 = !DILocation(line: 200, column: 138, scope: !493, inlinedAt: !499)
!508 = !DILocation(line: 201, column: 13, scope: !485, inlinedAt: !491)
!509 = !DILocation(line: 90, column: 18, scope: !477, inlinedAt: !483)
!510 = !DILocation(line: 1007, column: 9, scope: !466, inlinedAt: !473)
!511 = !DILocation(line: 952, column: 6, scope: !459)
!512 = !{i64 1}
!513 = distinct !DISubprogram(name: "into_raw<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17hfc2e6e44fb4dca12E", scope: !467, file: !141, line: 1051, type: !514, scopeLine: 1051, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !177, retainedNodes: !516)
!514 = !DISubroutineType(types: !515)
!515 = !{!251, !121}
!516 = !{!517}
!517 = !DILocalVariable(name: "b", arg: 1, scope: !513, file: !141, line: 1051, type: !121)
!518 = !DILocation(line: 1051, column: 21, scope: !513)
!519 = !DILocalVariable(name: "b", arg: 1, scope: !520, file: !141, line: 1103, type: !121)
!520 = distinct !DISubprogram(name: "into_raw_with_allocator<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$23into_raw_with_allocator17h6a8f100d9b242334E", scope: !467, file: !141, line: 1103, type: !521, scopeLine: 1103, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !177, retainedNodes: !527)
!521 = !DISubroutineType(types: !522)
!522 = !{!523, !121}
!523 = !DICompositeType(tag: DW_TAG_structure_type, name: "(*mut [u8; 8], alloc::alloc::Global)", file: !2, size: 64, align: 64, elements: !524, templateParams: !23, identifier: "8261421c82ce2ad47773787c50fec89")
!524 = !{!525, !526}
!525 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !523, file: !2, baseType: !251, size: 64, align: 64)
!526 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !523, file: !2, baseType: !179, align: 8, offset: 64)
!527 = !{!519, !528, !530}
!528 = !DILocalVariable(name: "leaked", scope: !529, file: !141, line: 1104, type: !152, align: 8)
!529 = distinct !DILexicalBlock(scope: !520, file: !141, line: 1104, column: 9)
!530 = !DILocalVariable(name: "alloc", scope: !529, file: !141, line: 1104, type: !179, align: 1)
!531 = !DILocation(line: 1103, column: 36, scope: !520, inlinedAt: !532)
!532 = !DILocation(line: 1052, column: 9, scope: !513)
!533 = !DILocalVariable(name: "b", arg: 1, scope: !534, file: !141, line: 1115, type: !121)
!534 = distinct !DISubprogram(name: "into_unique<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$11into_unique17h471f171e4674ae30E", scope: !467, file: !141, line: 1115, type: !535, scopeLine: 1115, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !177, retainedNodes: !541)
!535 = !DISubroutineType(types: !536)
!536 = !{!537, !121}
!537 = !DICompositeType(tag: DW_TAG_structure_type, name: "(core::ptr::unique::Unique<[u8; 8]>, alloc::alloc::Global)", file: !2, size: 64, align: 64, elements: !538, templateParams: !23, identifier: "46594eee029b2bbaca745fac456633f4")
!538 = !{!539, !540}
!539 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !537, file: !2, baseType: !152, size: 64, align: 64)
!540 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !537, file: !2, baseType: !179, align: 8, offset: 64)
!541 = !{!533, !542}
!542 = !DILocalVariable(name: "alloc", scope: !543, file: !141, line: 1121, type: !179, align: 1)
!543 = distinct !DILexicalBlock(scope: !534, file: !141, line: 1121, column: 9)
!544 = !DILocation(line: 1115, column: 24, scope: !534, inlinedAt: !545)
!545 = !DILocation(line: 1104, column: 31, scope: !520, inlinedAt: !532)
!546 = !DILocalVariable(name: "src", scope: !547, file: !133, line: 1146, type: !554, align: 8)
!547 = distinct !DISubprogram(name: "read<alloc::alloc::Global>", linkageName: "_ZN4core3ptr4read17h6947561a39d9612cE", scope: !38, file: !133, line: 1146, type: !548, scopeLine: 1146, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !552, retainedNodes: !551)
!548 = !DISubroutineType(types: !549)
!549 = !{null, !550}
!550 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const alloc::alloc::Global", baseType: !179, size: 64, align: 64, dwarfAddressSpace: 0)
!551 = !{!546}
!552 = !{!553}
!553 = !DITemplateTypeParameter(name: "T", type: !179)
!554 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::alloc::Global", baseType: !179, size: 64, align: 64, dwarfAddressSpace: 0)
!555 = !DILocation(line: 1146, column: 29, scope: !547, inlinedAt: !556)
!556 = !DILocation(line: 1121, column: 30, scope: !534, inlinedAt: !545)
!557 = !DILocalVariable(name: "b", arg: 1, scope: !558, file: !141, line: 1174, type: !121)
!558 = distinct !DISubprogram(name: "leak<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$4leak17h4b902f0930032d09E", scope: !467, file: !141, line: 1174, type: !559, scopeLine: 1174, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !177, retainedNodes: !562)
!559 = !DISubroutineType(types: !560)
!560 = !{!561, !121}
!561 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut [u8; 8]", baseType: !122, size: 64, align: 64, dwarfAddressSpace: 0)
!562 = !{!557}
!563 = !DILocation(line: 1174, column: 21, scope: !558, inlinedAt: !564)
!564 = !DILocation(line: 1122, column: 23, scope: !543, inlinedAt: !545)
!565 = !DILocalVariable(name: "value", arg: 1, scope: !566, file: !567, line: 70, type: !121)
!566 = distinct !DISubprogram(name: "new<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17hb2b67d9204c7a789E", scope: !568, file: !567, line: 70, type: !572, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !127, declaration: !574, retainedNodes: !575)
!567 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/manually_drop.rs", directory: "", checksumkind: CSK_MD5, checksum: "757172e61d55c773a9468e6d26f74706")
!568 = !DICompositeType(tag: DW_TAG_structure_type, name: "ManuallyDrop<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", scope: !569, file: !2, size: 64, align: 64, elements: !570, templateParams: !127, identifier: "2075b9cdf4705a4fcfe3f07d2718950f")
!569 = !DINamespace(name: "manually_drop", scope: !118)
!570 = !{!571}
!571 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !568, file: !2, baseType: !121, size: 64, align: 64)
!572 = !DISubroutineType(types: !573)
!573 = !{!568, !121}
!574 = !DISubprogram(name: "new<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17hb2b67d9204c7a789E", scope: !568, file: !567, line: 70, type: !572, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !127)
!575 = !{!565}
!576 = !DILocation(line: 70, column: 22, scope: !566, inlinedAt: !577)
!577 = !DILocation(line: 1178, column: 24, scope: !558, inlinedAt: !564)
!578 = !DILocation(line: 1104, column: 22, scope: !529, inlinedAt: !532)
!579 = !DILocation(line: 1121, column: 13, scope: !543, inlinedAt: !545)
!580 = !DILocalVariable(name: "self", arg: 1, scope: !581, file: !567, line: 152, type: !588)
!581 = distinct !DISubprogram(name: "deref<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN91_$LT$core..mem..manually_drop..ManuallyDrop$LT$T$GT$$u20$as$u20$core..ops..deref..Deref$GT$5deref17h7be5e2d586707d4fE", scope: !582, file: !567, line: 152, type: !583, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !127, retainedNodes: !587)
!582 = !DINamespace(name: "{impl#2}", scope: !569)
!583 = !DISubroutineType(types: !584)
!584 = !{!585, !586}
!585 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::boxed::Box<[u8; 8], alloc::alloc::Global>", baseType: !121, size: 64, align: 64, dwarfAddressSpace: 0)
!586 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", baseType: !568, size: 64, align: 64, dwarfAddressSpace: 0)
!587 = !{!580}
!588 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", baseType: !568, size: 64, align: 64, dwarfAddressSpace: 0)
!589 = !DILocation(line: 152, column: 14, scope: !581, inlinedAt: !577)
!590 = !DILocalVariable(name: "self", scope: !591, file: !211, line: 106, type: !152, align: 8)
!591 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hccc45fcb8a79b1ceE", scope: !152, file: !211, line: 106, type: !249, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !161, declaration: !252, retainedNodes: !592)
!592 = !{!590}
!593 = !DILocation(line: 106, column: 25, scope: !591, inlinedAt: !594)
!594 = !DILocation(line: 1178, column: 52, scope: !558, inlinedAt: !564)
!595 = !DILocation(line: 1104, column: 14, scope: !529, inlinedAt: !532)
!596 = !DILocalVariable(name: "pointer", arg: 1, scope: !597, file: !211, line: 194, type: !156)
!597 = distinct !DISubprogram(name: "from<[u8; 8]>", linkageName: "_ZN119_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..non_null..NonNull$LT$T$GT$$GT$$GT$4from17h0f2cdaaa4c15f456E", scope: !598, file: !211, line: 194, type: !599, scopeLine: 194, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !161, retainedNodes: !601)
!598 = !DINamespace(name: "{impl#11}", scope: !153)
!599 = !DISubroutineType(types: !600)
!600 = !{!152, !156}
!601 = !{!596}
!602 = !DILocation(line: 194, column: 13, scope: !597, inlinedAt: !603)
!603 = !DILocation(line: 184, column: 9, scope: !604, inlinedAt: !610)
!604 = distinct !DISubprogram(name: "from<[u8; 8]>", linkageName: "_ZN95_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17h20e7a2ed3d1cb9f6E", scope: !605, file: !211, line: 183, type: !606, scopeLine: 183, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !161, retainedNodes: !608)
!605 = !DINamespace(name: "{impl#10}", scope: !153)
!606 = !DISubroutineType(types: !607)
!607 = !{!152, !561}
!608 = !{!609}
!609 = !DILocalVariable(name: "reference", arg: 1, scope: !604, file: !211, line: 183, type: !251)
!610 = !DILocation(line: 1122, column: 10, scope: !543, inlinedAt: !545)
!611 = !DILocalVariable(name: "self", scope: !612, file: !211, line: 106, type: !152, align: 8)
!612 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hccc45fcb8a79b1ceE", scope: !152, file: !211, line: 106, type: !249, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !161, declaration: !252, retainedNodes: !613)
!613 = !{!611}
!614 = !DILocation(line: 106, column: 25, scope: !612, inlinedAt: !615)
!615 = !DILocation(line: 1105, column: 17, scope: !529, inlinedAt: !532)
!616 = !DILocalVariable(name: "self", arg: 1, scope: !617, file: !196, line: 325, type: !156)
!617 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hf80099aa0d46fb16E", scope: !156, file: !196, line: 325, type: !260, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !161, declaration: !262, retainedNodes: !618)
!618 = !{!616}
!619 = !DILocation(line: 325, column: 25, scope: !617, inlinedAt: !620)
!620 = !DILocation(line: 107, column: 22, scope: !612, inlinedAt: !615)
!621 = !DILocation(line: 71, column: 9, scope: !566, inlinedAt: !577)
!622 = !DILocalVariable(name: "self", arg: 1, scope: !623, file: !196, line: 325, type: !156)
!623 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hf80099aa0d46fb16E", scope: !156, file: !196, line: 325, type: !260, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !161, declaration: !262, retainedNodes: !624)
!624 = !{!622}
!625 = !DILocation(line: 325, column: 25, scope: !623, inlinedAt: !626)
!626 = !DILocation(line: 107, column: 22, scope: !591, inlinedAt: !594)
!627 = !DILocation(line: 326, column: 9, scope: !623, inlinedAt: !626)
!628 = !DILocation(line: 183, column: 13, scope: !604, inlinedAt: !610)
!629 = !DILocalVariable(name: "reference", arg: 1, scope: !630, file: !196, line: 809, type: !251)
!630 = distinct !DISubprogram(name: "from<[u8; 8]>", linkageName: "_ZN98_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17h0b033feb36ff3e9fE", scope: !631, file: !196, line: 809, type: !632, scopeLine: 809, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !161, retainedNodes: !634)
!631 = !DINamespace(name: "{impl#17}", scope: !157)
!632 = !DISubroutineType(types: !633)
!633 = !{!156, !561}
!634 = !{!629}
!635 = !DILocation(line: 809, column: 13, scope: !630, inlinedAt: !636)
!636 = !DILocation(line: 184, column: 20, scope: !604, inlinedAt: !610)
!637 = !DILocation(line: 811, column: 18, scope: !630, inlinedAt: !636)
!638 = !DILocation(line: 326, column: 9, scope: !617, inlinedAt: !620)
!639 = !DILocation(line: 1105, column: 9, scope: !529, inlinedAt: !532)
!640 = !DILocation(line: 1053, column: 6, scope: !513)
!641 = distinct !DISubprogram(name: "main", linkageName: "_ZN39b60_body_present_memmove_return_control4main17hbeb2ed3b3622ff70E", scope: !643, file: !642, line: 5, type: !21, scopeLine: 5, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !26, templateParams: !23, retainedNodes: !644)
!642 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "4c71e3959bf6118491a0007664340b6f")
!643 = !DINamespace(name: "b60_body_present_memmove_return_control", scope: null)
!644 = !{!645, !647, !649}
!645 = !DILocalVariable(name: "base", scope: !646, file: !642, line: 6, type: !251, align: 8)
!646 = distinct !DILexicalBlock(scope: !641, file: !642, line: 6, column: 5)
!647 = !DILocalVariable(name: "src", scope: !648, file: !642, line: 7, type: !121, align: 8)
!648 = distinct !DILexicalBlock(scope: !646, file: !642, line: 7, column: 5)
!649 = !DILocalVariable(name: "returned", scope: !650, file: !642, line: 9, type: !450, align: 8)
!650 = distinct !DILexicalBlock(scope: !648, file: !642, line: 9, column: 9)
!651 = !DILocation(line: 7, column: 9, scope: !648)
!652 = !DILocation(line: 6, column: 39, scope: !641)
!653 = !DILocation(line: 6, column: 30, scope: !641)
!654 = !DILocalVariable(name: "x", arg: 1, scope: !655, file: !141, line: 215, type: !122)
!655 = distinct !DISubprogram(name: "new<[u8; 8]>", linkageName: "_ZN5alloc5boxed12Box$LT$T$GT$3new17h57d50e6d589a0046E", scope: !656, file: !141, line: 215, type: !657, scopeLine: 215, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !161, retainedNodes: !659)
!656 = !DINamespace(name: "{impl#0}", scope: !143)
!657 = !DISubroutineType(types: !658)
!658 = !{!121, !122}
!659 = !{!654}
!660 = !DILocation(line: 215, column: 16, scope: !655, inlinedAt: !661)
!661 = distinct !DILocation(line: 6, column: 30, scope: !641)
!662 = !DILocation(line: 217, column: 9, scope: !655, inlinedAt: !661)
!663 = !DILocation(line: 215, column: 5, scope: !655, inlinedAt: !661)
!664 = !DILocation(line: 217, column: 18, scope: !655, inlinedAt: !661)
!665 = !DILocation(line: 6, column: 16, scope: !641)
!666 = !DILocation(line: 6, column: 9, scope: !646)
!667 = !DILocation(line: 7, column: 24, scope: !646)
!668 = !DILocation(line: 7, column: 15, scope: !646)
!669 = !DILocation(line: 215, column: 16, scope: !655, inlinedAt: !670)
!670 = distinct !DILocation(line: 7, column: 15, scope: !646)
!671 = !DILocation(line: 217, column: 9, scope: !655, inlinedAt: !670)
!672 = !DILocation(line: 215, column: 5, scope: !655, inlinedAt: !670)
!673 = !DILocation(line: 217, column: 18, scope: !655, inlinedAt: !670)
!674 = !DILocalVariable(name: "self", arg: 1, scope: !675, file: !387, line: 58, type: !251)
!675 = distinct !DISubprogram(name: "cast<[u8; 8], core::ffi::c_void>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h4985f0d1123d02b6E", scope: !388, file: !387, line: 58, type: !676, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !679, retainedNodes: !678)
!676 = !DISubroutineType(types: !677)
!677 = !{!450, !251}
!678 = !{!674}
!679 = !{!162, !680}
!680 = !DITemplateTypeParameter(name: "U", type: !29)
!681 = !DILocation(line: 58, column: 26, scope: !675, inlinedAt: !682)
!682 = distinct !DILocation(line: 9, column: 32, scope: !648)
!683 = !DILocation(line: 60, column: 6, scope: !675, inlinedAt: !682)
!684 = !DILocation(line: 13, column: 1, scope: !646)
!685 = !DILocation(line: 9, column: 45, scope: !648)
!686 = !DILocalVariable(name: "self", arg: 1, scope: !687, file: !688, line: 735, type: !693)
!687 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core5slice29_$LT$impl$u20$$u5b$T$u5d$$GT$6as_ptr17h081c8f762c1e8d55E", scope: !689, file: !688, line: 735, type: !691, scopeLine: 735, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !201, retainedNodes: !698)
!688 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/slice/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "0e4d4565deba429279dd63f12c3964fc")
!689 = !DINamespace(name: "{impl#0}", scope: !690)
!690 = !DINamespace(name: "slice", scope: !31)
!691 = !DISubroutineType(types: !692)
!692 = !{!200, !693}
!693 = !DICompositeType(tag: DW_TAG_structure_type, name: "&[u8]", file: !2, size: 128, align: 64, elements: !694, templateParams: !23, identifier: "4f7d759e2003ffb713a77bd933fd0146")
!694 = !{!695, !697}
!695 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !693, file: !2, baseType: !696, size: 64, align: 64)
!696 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !32, size: 64, align: 64, dwarfAddressSpace: 0)
!697 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !693, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!698 = !{!686}
!699 = !DILocation(line: 735, column: 25, scope: !687, inlinedAt: !700)
!700 = distinct !DILocation(line: 9, column: 45, scope: !648)
!701 = !DILocation(line: 737, column: 6, scope: !687, inlinedAt: !700)
!702 = !DILocalVariable(name: "self", arg: 1, scope: !703, file: !704, line: 59, type: !200)
!703 = distinct !DISubprogram(name: "cast<u8, core::ffi::c_void>", linkageName: "_ZN4core3ptr9const_ptr33_$LT$impl$u20$$BP$const$u20$T$GT$4cast17h77a8baed823aa8c8E", scope: !705, file: !704, line: 59, type: !707, scopeLine: 59, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !711, retainedNodes: !710)
!704 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/const_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "e1bff70015183f22ab04002807588cb8")
!705 = !DINamespace(name: "{impl#0}", scope: !706)
!706 = !DINamespace(name: "const_ptr", scope: !38)
!707 = !DISubroutineType(types: !708)
!708 = !{!709, !200}
!709 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const core::ffi::c_void", baseType: !29, size: 64, align: 64, dwarfAddressSpace: 0)
!710 = !{!702}
!711 = !{!202, !680}
!712 = !DILocation(line: 59, column: 26, scope: !703, inlinedAt: !713)
!713 = distinct !DILocation(line: 9, column: 45, scope: !648)
!714 = !DILocation(line: 61, column: 6, scope: !703, inlinedAt: !713)
!715 = !DILocation(line: 9, column: 24, scope: !648)
!716 = !DILocation(line: 9, column: 13, scope: !650)
!717 = !DILocation(line: 10, column: 9, scope: !650)
!718 = !DILocation(line: 11, column: 14, scope: !650)
!719 = !DILocation(line: 11, column: 9, scope: !650)
!720 = !DILocation(line: 13, column: 2, scope: !641)
!721 = !DILocation(line: 5, column: 1, scope: !641)
!722 = distinct !DISubprogram(name: "memmove", scope: !107, file: !107, line: 3, type: !723, scopeLine: 3, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !106, retainedNodes: !23)
!723 = !DISubroutineType(types: !724)
!724 = !{!725, !725, !726, !728}
!725 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!726 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !727, size: 64)
!727 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!728 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !729, line: 46, baseType: !730)
!729 = !DIFile(filename: "/usr/lib/llvm-16/lib/clang/16/include/stddef.h", directory: "", checksumkind: CSK_MD5, checksum: "f95079da609b0e8f201cb8136304bf3b")
!730 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!731 = !DILocalVariable(name: "destination", arg: 1, scope: !722, file: !107, line: 3, type: !725)
!732 = !DILocation(line: 0, scope: !722)
!733 = !DILocalVariable(name: "source", arg: 2, scope: !722, file: !107, line: 3, type: !726)
!734 = !DILocalVariable(name: "count", arg: 3, scope: !722, file: !107, line: 3, type: !728)
!735 = !DILocalVariable(name: "dst", scope: !722, file: !107, line: 4, type: !736)
!736 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !737, size: 64)
!737 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!738 = !DILocalVariable(name: "src", scope: !722, file: !107, line: 5, type: !739)
!739 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !740, size: 64)
!740 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !737)
!741 = !DILocation(line: 6, column: 13, scope: !742)
!742 = distinct !DILexicalBlock(scope: !722, file: !107, line: 6, column: 9)
!743 = !DILocation(line: 6, column: 9, scope: !722)
!744 = !DILocalVariable(name: "i", scope: !745, file: !107, line: 7, type: !728)
!745 = distinct !DILexicalBlock(scope: !746, file: !107, line: 7, column: 9)
!746 = distinct !DILexicalBlock(scope: !742, file: !107, line: 6, column: 20)
!747 = !DILocation(line: 0, scope: !745)
!748 = !DILocation(line: 7, column: 14, scope: !745)
!749 = !DILocation(line: 7, scope: !745)
!750 = !DILocation(line: 7, column: 30, scope: !751)
!751 = distinct !DILexicalBlock(scope: !745, file: !107, line: 7, column: 9)
!752 = !DILocation(line: 7, column: 9, scope: !745)
!753 = !DILocation(line: 8, column: 22, scope: !754)
!754 = distinct !DILexicalBlock(scope: !751, file: !107, line: 7, column: 44)
!755 = !DILocation(line: 8, column: 13, scope: !754)
!756 = !DILocation(line: 8, column: 20, scope: !754)
!757 = !DILocation(line: 9, column: 9, scope: !754)
!758 = !DILocation(line: 7, column: 39, scope: !751)
!759 = !DILocation(line: 7, column: 9, scope: !751)
!760 = distinct !{!760, !752, !761, !762}
!761 = !DILocation(line: 9, column: 9, scope: !745)
!762 = !{!"llvm.loop.mustprogress"}
!763 = !DILocation(line: 10, column: 5, scope: !746)
!764 = !DILocation(line: 10, column: 20, scope: !765)
!765 = distinct !DILexicalBlock(scope: !742, file: !107, line: 10, column: 16)
!766 = !DILocation(line: 10, column: 16, scope: !742)
!767 = !DILocalVariable(name: "i", scope: !768, file: !107, line: 11, type: !728)
!768 = distinct !DILexicalBlock(scope: !769, file: !107, line: 11, column: 9)
!769 = distinct !DILexicalBlock(scope: !765, file: !107, line: 10, column: 27)
!770 = !DILocation(line: 0, scope: !768)
!771 = !DILocation(line: 11, column: 14, scope: !768)
!772 = !DILocation(line: 11, scope: !768)
!773 = !DILocation(line: 11, column: 34, scope: !774)
!774 = distinct !DILexicalBlock(scope: !768, file: !107, line: 11, column: 9)
!775 = !DILocation(line: 11, column: 9, scope: !768)
!776 = !DILocation(line: 12, column: 32, scope: !777)
!777 = distinct !DILexicalBlock(scope: !774, file: !107, line: 11, column: 44)
!778 = !DILocation(line: 12, column: 26, scope: !777)
!779 = !DILocation(line: 12, column: 19, scope: !777)
!780 = !DILocation(line: 12, column: 13, scope: !777)
!781 = !DILocation(line: 12, column: 24, scope: !777)
!782 = !DILocation(line: 13, column: 9, scope: !777)
!783 = !DILocation(line: 11, column: 39, scope: !774)
!784 = !DILocation(line: 11, column: 9, scope: !774)
!785 = distinct !{!785, !775, !786, !762}
!786 = !DILocation(line: 13, column: 9, scope: !768)
!787 = !DILocation(line: 14, column: 5, scope: !769)
!788 = !DILocation(line: 15, column: 5, scope: !722)
