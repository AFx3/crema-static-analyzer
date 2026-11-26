; ModuleID = 'rusty-main-module'
source_filename = "rusty-main-module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::marker::PhantomData<[u8; 8]>" = type {}

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h2d87d9f7a1b9d5c3E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h5f784120d3dd7bbfE", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h521cf245dbfa69c7E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h521cf245dbfa69c7E" }>, align 8, !dbg !0
@alloc_38a9d1c1fccd92e612dd2762da060982 = private unnamed_addr constant <{}> zeroinitializer, align 1
@__rust_no_alloc_shim_is_unstable = external global i8
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h2d87d9f7a1b9d5c3E"(ptr align 8) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h5f784120d3dd7bbfE"(ptr) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h521cf245dbfa69c7E"(ptr align 8) unnamed_addr #0

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #2

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3mem4drop17h736fc9b755e00a0fE(ptr align 1 %0) unnamed_addr #0 !dbg !110 {
start:
  %_x = alloca ptr, align 8
  store ptr %0, ptr %_x, align 8
  call void @llvm.dbg.declare(metadata ptr %_x, metadata !121, metadata !DIExpression()), !dbg !124
  call void @"_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17h77b1042627c3cb39E"(ptr align 8 %_x), !dbg !125
  ret void, !dbg !126
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17h77b1042627c3cb39E"(ptr align 8 %_1) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !127 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !133, metadata !DIExpression()), !dbg !134
  %_6 = load ptr, ptr %_1, align 8, !dbg !134, !noundef !23
  br label %bb3, !dbg !134

bb3:                                              ; preds = %start
  call void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h96a3cce903407b2eE"(ptr align 8 %_1), !dbg !134
  ret void, !dbg !134

bb4:                                              ; No predecessors!
  invoke void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h96a3cce903407b2eE"(ptr align 8 %_1) #7
          to label %bb1 unwind label %terminate, !dbg !134

terminate:                                        ; preds = %bb4
  %1 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %2 = extractvalue { ptr, i32 } %1, 0
  %3 = extractvalue { ptr, i32 } %1, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #8, !dbg !134
  unreachable, !dbg !134

bb1:                                              ; preds = %bb4
  %4 = load ptr, ptr %0, align 8, !dbg !134, !noundef !23
  %5 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !134
  %6 = load i32, ptr %5, align 8, !dbg !134, !noundef !23
  %7 = insertvalue { ptr, i32 } poison, ptr %4, 0, !dbg !134
  %8 = insertvalue { ptr, i32 } %7, i32 %6, 1, !dbg !134
  resume { ptr, i32 } %8, !dbg !134
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h96a3cce903407b2eE"(ptr align 8 %self) unnamed_addr #0 !dbg !135 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !144, metadata !DIExpression()), !dbg !176
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !161, metadata !DIExpression()), !dbg !177
  store ptr %layout, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !178, metadata !DIExpression()), !dbg !187
  call void @llvm.dbg.declare(metadata ptr %self1, metadata !189, metadata !DIExpression()), !dbg !203
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !220, metadata !DIExpression()), !dbg !226
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !228, metadata !DIExpression()), !dbg !234
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !236, metadata !DIExpression()), !dbg !239
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !228, metadata !DIExpression()), !dbg !234
  call void @llvm.dbg.declare(metadata ptr %unique.dbg.spill, metadata !220, metadata !DIExpression()), !dbg !226
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !145, metadata !DIExpression()), !dbg !241
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !242, metadata !DIExpression()), !dbg !249
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !218, metadata !DIExpression()), !dbg !251
  %ptr = load ptr, ptr %self, align 8, !dbg !252, !nonnull !23, !noundef !23
  store ptr %ptr, ptr %ptr.dbg.spill3, align 8, !dbg !252
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !145, metadata !DIExpression()), !dbg !241
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !242, metadata !DIExpression()), !dbg !249
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !253, metadata !DIExpression()), !dbg !259
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !218, metadata !DIExpression()), !dbg !251
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !261, metadata !DIExpression()), !dbg !267
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !269, metadata !DIExpression()), !dbg !272
  store ptr %ptr, ptr %t.dbg.spill, align 8, !dbg !274
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !275, metadata !DIExpression()), !dbg !284
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !286, metadata !DIExpression()), !dbg !291
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !293, metadata !DIExpression()), !dbg !296
  store i64 8, ptr %1, align 8, !dbg !298
  %_10 = load i64, ptr %1, align 8, !dbg !298, !noundef !23
  store i64 1, ptr %0, align 8, !dbg !299
  %_11 = load i64, ptr %0, align 8, !dbg !299, !noundef !23
  store i64 %_10, ptr %size.dbg.spill, align 8, !dbg !300
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !281, metadata !DIExpression()), !dbg !301
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !302, metadata !DIExpression()), !dbg !309
  store i64 %_11, ptr %align.dbg.spill, align 8, !dbg !300
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !283, metadata !DIExpression()), !dbg !311
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !308, metadata !DIExpression()), !dbg !312
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !313, metadata !DIExpression()), !dbg !320
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !322, metadata !DIExpression()), !dbg !331
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !334, metadata !DIExpression()), !dbg !345
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !347, metadata !DIExpression()), !dbg !354
  %2 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !356
  store i64 %_10, ptr %2, align 8, !dbg !356
  store i64 %_11, ptr %layout, align 8, !dbg !356
  %3 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !357
  %_5 = load i64, ptr %3, align 8, !dbg !357, !noundef !23
  %4 = icmp eq i64 %_5, 0, !dbg !358
  br i1 %4, label %bb3, label %bb1, !dbg !358

bb3:                                              ; preds = %start
  br label %bb4, !dbg !359

bb1:                                              ; preds = %start
  store ptr %ptr, ptr %ptr.dbg.spill4, align 8, !dbg !360
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !361, metadata !DIExpression()), !dbg !367
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !369, metadata !DIExpression()), !dbg !377
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !380, metadata !DIExpression()), !dbg !388
  store ptr %ptr, ptr %self1, align 8, !dbg !390
  %_22 = load ptr, ptr %self1, align 8, !dbg !391, !noundef !23
  store ptr %_22, ptr %ptr.dbg.spill5, align 8, !dbg !391
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !392, metadata !DIExpression()), !dbg !398
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !400, metadata !DIExpression()), !dbg !403
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !405, metadata !DIExpression()), !dbg !409
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !412, metadata !DIExpression()), !dbg !415
  store ptr %_22, ptr %unique, align 8, !dbg !417
  %_27 = load ptr, ptr %unique, align 8, !dbg !418, !noundef !23
  store ptr %_27, ptr %ptr.dbg.spill6, align 8, !dbg !418
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !419, metadata !DIExpression()), !dbg !422
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !424, metadata !DIExpression()), !dbg !428
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !431, metadata !DIExpression()), !dbg !434
  store ptr %_27, ptr %_8, align 8, !dbg !436
  %5 = load ptr, ptr %_8, align 8, !dbg !437, !nonnull !23, !noundef !23
  %6 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !437
  %7 = load i64, ptr %6, align 8, !dbg !437, !range !438, !noundef !23
  %8 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !437
  %9 = load i64, ptr %8, align 8, !dbg !437, !noundef !23
  call void @__global__dealloc_rusty(ptr align 1 %self, ptr %5, i64 %7, i64 %9), !dbg !437
  br label %bb4, !dbg !359

bb4:                                              ; preds = %bb1, %bb3
  ret void, !dbg !439
}

; Function Attrs: cold noinline noreturn nounwind nonlazybind uwtable
declare void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() unnamed_addr #3

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @__global__dealloc_rusty(ptr align 1, ptr, i64, i64) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local i8 @_ZN4core4hint9black_box17hf65a05b3ff6bb1e2E(i8) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
define internal align 1 ptr @"_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17hcd7c2e8678a4d77fE"(ptr %raw) unnamed_addr #0 !dbg !440 {
start:
  %raw.dbg.spill = alloca ptr, align 8
  %_3 = alloca ptr, align 8
  %_2 = alloca ptr, align 8
  %_0 = alloca ptr, align 8
  %alloc.dbg.spill = alloca %"core::marker::PhantomData<[u8; 8]>", align 1
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !446, metadata !DIExpression()), !dbg !453
  store ptr %raw, ptr %raw.dbg.spill, align 8, !dbg !453
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !445, metadata !DIExpression()), !dbg !455
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !452, metadata !DIExpression()), !dbg !456
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !457, metadata !DIExpression()), !dbg !463
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !465, metadata !DIExpression()), !dbg !471
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !473, metadata !DIExpression()), !dbg !479
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !482, metadata !DIExpression()), !dbg !487
  store ptr %raw, ptr %_3, align 8, !dbg !489
  %0 = load ptr, ptr %_3, align 8, !dbg !490, !nonnull !23, !noundef !23
  store ptr %0, ptr %_2, align 8, !dbg !490
  %1 = load ptr, ptr %_2, align 8, !dbg !491, !nonnull !23, !noundef !23
  store ptr %1, ptr %_0, align 8, !dbg !491
  %2 = load ptr, ptr %_0, align 8, !dbg !492, !nonnull !23, !align !493, !noundef !23
  ret ptr %2, !dbg !492
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @"_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17heaf0d49ba229448fE"(ptr align 1 %b) unnamed_addr #0 !dbg !494 {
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
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !498, metadata !DIExpression()), !dbg !499
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !500, metadata !DIExpression()), !dbg !512
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !514, metadata !DIExpression()), !dbg !525
  store ptr %b.dbg.spill, ptr %src.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %src.ref0.dbg.spill, metadata !527, metadata !DIExpression()), !dbg !536
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !538, metadata !DIExpression()), !dbg !544
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !546, metadata !DIExpression()), !dbg !557
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !511, metadata !DIExpression()), !dbg !559
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !523, metadata !DIExpression()), !dbg !560
  store ptr %self, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !561, metadata !DIExpression()), !dbg !570
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !571, metadata !DIExpression()), !dbg !574
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !509, metadata !DIExpression()), !dbg !576
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !577, metadata !DIExpression()), !dbg !583
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !592, metadata !DIExpression()), !dbg !595
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !597, metadata !DIExpression()), !dbg !600
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !509, metadata !DIExpression()), !dbg !576
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !592, metadata !DIExpression()), !dbg !595
  store ptr %b, ptr %self, align 8, !dbg !602
  %self1 = load ptr, ptr %self, align 8, !dbg !558, !nonnull !23, !noundef !23
  store ptr %self1, ptr %self.dbg.spill2, align 8, !dbg !558
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !571, metadata !DIExpression()), !dbg !574
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !603, metadata !DIExpression()), !dbg !606
  store ptr %self1, ptr %reference.dbg.spill, align 8, !dbg !608
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !590, metadata !DIExpression()), !dbg !609
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !610, metadata !DIExpression()), !dbg !616
  store ptr %self1, ptr %leaked, align 8, !dbg !618
  %_13 = load ptr, ptr %leaked, align 8, !dbg !619, !noundef !23
  store ptr %_13, ptr %_2, align 8, !dbg !620
  %_0 = load ptr, ptr %_2, align 8, !dbg !513, !noundef !23
  ret ptr %_0, !dbg !621
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN34b27_body_present_reader_after_free4main17h976da949ababfb0fE() unnamed_addr #2 personality ptr @rust_eh_personality !dbg !622 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %1 = alloca i64, align 8
  %x.i = alloca [8 x i8], align 1
  %self.dbg.spill.i = alloca ptr, align 8
  %p.dbg.spill = alloca ptr, align 8
  %_3 = alloca [8 x i8], align 1
  %2 = getelementptr inbounds [8 x i8], ptr %_3, i64 0, i64 0, !dbg !628
  call void @llvm.memset.p0.i64(ptr align 1 %2, i8 9, i64 8, i1 false), !dbg !628
  %3 = load i64, ptr %_3, align 1, !dbg !629
  store i64 %3, ptr %1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %x.i, ptr align 8 %1, i64 8, i1 false)
  call void @llvm.dbg.declare(metadata ptr %x.i, metadata !630, metadata !DIExpression()), !dbg !636
  %_4.i = invoke ptr @_ZN5alloc5alloc15exchange_malloc_rusty(i64 8, i64 1)
          to label %"_ZN5alloc5boxed12Box$LT$T$GT$3new17hcd7fe7901a2bca90E.exit" unwind label %cleanup.i, !dbg !638

cleanup.i:                                        ; preds = %start
  %4 = landingpad { ptr, i32 }
          cleanup
  %5 = extractvalue { ptr, i32 } %4, 0
  %6 = extractvalue { ptr, i32 } %4, 1
  store ptr %5, ptr %0, align 8
  %7 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1
  store i32 %6, ptr %7, align 8
  %8 = load ptr, ptr %0, align 8, !dbg !639, !noundef !23
  %9 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !639
  %10 = load i32, ptr %9, align 8, !dbg !639, !noundef !23
  %11 = insertvalue { ptr, i32 } poison, ptr %8, 0, !dbg !639
  %12 = insertvalue { ptr, i32 } %11, i32 %10, 1, !dbg !639
  resume { ptr, i32 } %12, !dbg !639

"_ZN5alloc5boxed12Box$LT$T$GT$3new17hcd7fe7901a2bca90E.exit": ; preds = %start
  %13 = load <8 x i8>, ptr %x.i, align 1, !dbg !640
  store <8 x i8> %13, ptr %_4.i, align 1, !dbg !640
  %p = call ptr @"_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17heaf0d49ba229448fE"(ptr align 1 %_4.i), !dbg !641
  store ptr %p, ptr %p.dbg.spill, align 8, !dbg !641
  call void @llvm.dbg.declare(metadata ptr %p.dbg.spill, metadata !626, metadata !DIExpression()), !dbg !642
  %_5 = call align 1 ptr @"_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17hcd7c2e8678a4d77fE"(ptr %p), !dbg !643
  call void @_ZN4core3mem4drop17h736fc9b755e00a0fE(ptr align 1 %_5), !dbg !644
  store ptr %p, ptr %self.dbg.spill.i, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill.i, metadata !645, metadata !DIExpression()), !dbg !650
  %_8 = call zeroext i8 @body_present_read_first(ptr %p), !dbg !652
  %_7 = call i8 @_ZN4core4hint9black_box17hf65a05b3ff6bb1e2E(i8 %_8), !dbg !653
  ret void, !dbg !654
}

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #4

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #5

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local ptr @_ZN5alloc5alloc15exchange_malloc_rusty(i64, i64) unnamed_addr #0

; Function Attrs: noinline nounwind uwtable
define dso_local zeroext i8 @body_present_read_first(ptr noundef %0) #6 !dbg !655 {
  call void @llvm.dbg.value(metadata ptr %0, metadata !661, metadata !DIExpression()), !dbg !662
  %2 = getelementptr inbounds i8, ptr %0, i64 0, !dbg !663
  %3 = load i8, ptr %2, align 1, !dbg !663
  ret i8 %3, !dbg !664
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.value(metadata, metadata, metadata) #1

attributes #0 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { cold noinline noreturn nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #4 = { nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #5 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #6 = { noinline nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { noinline }
attributes #8 = { noinline noreturn nounwind }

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
!27 = !DIFile(filename: "src/main.rs/@/5gb3gk5d0k01whnp", directory: "/tmp/project")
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
!101 = !DIFile(filename: "src/ffi.c", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "6eb20a9da62b1eeaba7aee1a20c4bf1e")
!102 = !{i32 8, !"PIC Level", i32 2}
!103 = !{i32 7, !"PIE Level", i32 2}
!104 = !{i32 2, !"RtLibUseGOT", i32 1}
!105 = !{i32 7, !"Dwarf Version", i32 5}
!106 = !{i32 2, !"Debug Info Version", i32 3}
!107 = !{i32 1, !"wchar_size", i32 4}
!108 = !{i32 7, !"uwtable", i32 2}
!109 = !{i32 7, !"frame-pointer", i32 2}
!110 = distinct !DISubprogram(name: "drop<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN4core3mem4drop17h736fc9b755e00a0fE", scope: !112, file: !111, line: 987, type: !113, scopeLine: 987, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !122, retainedNodes: !120)
!111 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "649b5410b75659e664abe347c740dcc3")
!112 = !DINamespace(name: "mem", scope: !32)
!113 = !DISubroutineType(types: !114)
!114 = !{null, !115}
!115 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "alloc::boxed::Box<[u8; 8], alloc::alloc::Global>", baseType: !116, size: 64, align: 64, dwarfAddressSpace: 0)
!116 = !DICompositeType(tag: DW_TAG_array_type, baseType: !117, size: 64, align: 8, elements: !118)
!117 = !DIBasicType(name: "u8", size: 8, encoding: DW_ATE_unsigned)
!118 = !{!119}
!119 = !DISubrange(count: 8, lowerBound: 0)
!120 = !{!121}
!121 = !DILocalVariable(name: "_x", arg: 1, scope: !110, file: !111, line: 987, type: !115)
!122 = !{!123}
!123 = !DITemplateTypeParameter(name: "T", type: !115)
!124 = !DILocation(line: 987, column: 16, scope: !110)
!125 = !DILocation(line: 987, column: 24, scope: !110)
!126 = !DILocation(line: 987, column: 25, scope: !110)
!127 = distinct !DISubprogram(name: "drop_in_place<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17h77b1042627c3cb39E", scope: !31, file: !128, line: 497, type: !129, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !122, retainedNodes: !132)
!128 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "dfdd5a2e45dc68ca91fd8b633881a6d6")
!129 = !DISubroutineType(types: !130)
!130 = !{null, !131}
!131 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::boxed::Box<[u8; 8], alloc::alloc::Global>", baseType: !115, size: 64, align: 64, dwarfAddressSpace: 0)
!132 = !{!133}
!133 = !DILocalVariable(arg: 1, scope: !127, file: !128, line: 497, type: !131)
!134 = !DILocation(line: 497, column: 1, scope: !127)
!135 = distinct !DISubprogram(name: "drop<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h96a3cce903407b2eE", scope: !137, file: !136, line: 1227, type: !140, scopeLine: 1227, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !172, retainedNodes: !143)
!136 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/boxed.rs", directory: "", checksumkind: CSK_MD5, checksum: "220b829ed773aa995e7e1275cc5f1b0b")
!137 = !DINamespace(name: "{impl#8}", scope: !138)
!138 = !DINamespace(name: "boxed", scope: !139)
!139 = !DINamespace(name: "alloc", scope: null)
!140 = !DISubroutineType(types: !141)
!141 = !{null, !142}
!142 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::boxed::Box<[u8; 8], alloc::alloc::Global>", baseType: !115, size: 64, align: 64, dwarfAddressSpace: 0)
!143 = !{!144, !145, !161}
!144 = !DILocalVariable(name: "self", arg: 1, scope: !135, file: !136, line: 1227, type: !142)
!145 = !DILocalVariable(name: "ptr", scope: !146, file: !136, line: 1230, type: !147, align: 8)
!146 = distinct !DILexicalBlock(scope: !135, file: !136, line: 1230, column: 9)
!147 = !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<[u8; 8]>", scope: !148, file: !2, size: 64, align: 64, elements: !149, templateParams: !156, identifier: "57079f3cbe2d0cffdd47add65000cb93")
!148 = !DINamespace(name: "unique", scope: !31)
!149 = !{!150, !158}
!150 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !147, file: !2, baseType: !151, size: 64, align: 64)
!151 = !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<[u8; 8]>", scope: !152, file: !2, size: 64, align: 64, elements: !153, templateParams: !156, identifier: "3f920d05121492355591a16a79cc340")
!152 = !DINamespace(name: "non_null", scope: !31)
!153 = !{!154}
!154 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !151, file: !2, baseType: !155, size: 64, align: 64)
!155 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const [u8; 8]", baseType: !116, size: 64, align: 64, dwarfAddressSpace: 0)
!156 = !{!157}
!157 = !DITemplateTypeParameter(name: "T", type: !116)
!158 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !147, file: !2, baseType: !159, align: 8)
!159 = !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<[u8; 8]>", scope: !160, file: !2, align: 8, elements: !23, templateParams: !156, identifier: "7fbfa8022441f38939d49c57281d5aa3")
!160 = !DINamespace(name: "marker", scope: !32)
!161 = !DILocalVariable(name: "layout", scope: !162, file: !136, line: 1233, type: !163, align: 8)
!162 = distinct !DILexicalBlock(scope: !146, file: !136, line: 1233, column: 13)
!163 = !DICompositeType(tag: DW_TAG_structure_type, name: "Layout", scope: !164, file: !2, size: 128, align: 64, elements: !166, templateParams: !23, identifier: "e572e2d8e4a66b3b4c62801a14a42022")
!164 = !DINamespace(name: "layout", scope: !165)
!165 = !DINamespace(name: "alloc", scope: !32)
!166 = !{!167, !168}
!167 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !163, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!168 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !163, file: !2, baseType: !169, size: 64, align: 64)
!169 = !DICompositeType(tag: DW_TAG_structure_type, name: "Alignment", scope: !30, file: !2, size: 64, align: 64, elements: !170, templateParams: !23, identifier: "53e7465057f5059f4d4815ecaef0aed4")
!170 = !{!171}
!171 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !169, file: !2, baseType: !29, size: 64, align: 64)
!172 = !{!157, !173}
!173 = !DITemplateTypeParameter(name: "A", type: !174)
!174 = !DICompositeType(tag: DW_TAG_structure_type, name: "Global", scope: !175, file: !2, align: 8, elements: !23, identifier: "88df75db01bbb9c13c65e01a4721ecc")
!175 = !DINamespace(name: "alloc", scope: !139)
!176 = !DILocation(line: 1227, column: 13, scope: !135)
!177 = !DILocation(line: 1233, column: 17, scope: !162)
!178 = !DILocalVariable(name: "self", arg: 1, scope: !179, file: !180, line: 128, type: !186)
!179 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h1c0e89a233842408E", scope: !163, file: !180, line: 128, type: !181, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !23, declaration: !184, retainedNodes: !185)
!180 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/alloc/layout.rs", directory: "", checksumkind: CSK_MD5, checksum: "d613bdab018a93b8c272cd9c9695c075")
!181 = !DISubroutineType(types: !182)
!182 = !{!9, !183}
!183 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::alloc::layout::Layout", baseType: !163, size: 64, align: 64, dwarfAddressSpace: 0)
!184 = !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h1c0e89a233842408E", scope: !163, file: !180, line: 128, type: !181, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!185 = !{!178}
!186 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::alloc::layout::Layout", baseType: !163, size: 64, align: 64, dwarfAddressSpace: 0)
!187 = !DILocation(line: 128, column: 23, scope: !179, inlinedAt: !188)
!188 = !DILocation(line: 1234, column: 23, scope: !162)
!189 = !DILocalVariable(name: "self", arg: 1, scope: !190, file: !191, line: 325, type: !192)
!190 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hd1e2e4608051194bE", scope: !192, file: !191, line: 325, type: !198, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !196, declaration: !201, retainedNodes: !202)
!191 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/non_null.rs", directory: "", checksumkind: CSK_MD5, checksum: "40b742b4ed978e8adca19e7a6eff23dc")
!192 = !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<u8>", scope: !152, file: !2, size: 64, align: 64, elements: !193, templateParams: !196, identifier: "90e58bc23055dca9c3925004006e86")
!193 = !{!194}
!194 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !192, file: !2, baseType: !195, size: 64, align: 64)
!195 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const u8", baseType: !117, size: 64, align: 64, dwarfAddressSpace: 0)
!196 = !{!197}
!197 = !DITemplateTypeParameter(name: "T", type: !117)
!198 = !DISubroutineType(types: !199)
!199 = !{!200, !192}
!200 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut u8", baseType: !117, size: 64, align: 64, dwarfAddressSpace: 0)
!201 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hd1e2e4608051194bE", scope: !192, file: !191, line: 325, type: !198, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !196)
!202 = !{!189}
!203 = !DILocation(line: 325, column: 25, scope: !190, inlinedAt: !204)
!204 = !DILocation(line: 142, column: 60, scope: !205, inlinedAt: !219)
!205 = distinct !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17hb4b73110184ddfb5E", scope: !147, file: !206, line: 139, type: !207, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !215, declaration: !214, retainedNodes: !217)
!206 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/unique.rs", directory: "", checksumkind: CSK_MD5, checksum: "b03d94b280bcfecff8d78a47d618956e")
!207 = !DISubroutineType(types: !208)
!208 = !{!209, !147}
!209 = !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<u8>", scope: !148, file: !2, size: 64, align: 64, elements: !210, templateParams: !196, identifier: "9f4a21bc1f200edf4d7a824b1100c8dd")
!210 = !{!211, !212}
!211 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !209, file: !2, baseType: !192, size: 64, align: 64)
!212 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !209, file: !2, baseType: !213, align: 8)
!213 = !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<u8>", scope: !160, file: !2, align: 8, elements: !23, templateParams: !196, identifier: "74c925ef05305f202bb19a00dc87a715")
!214 = !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17hb4b73110184ddfb5E", scope: !147, file: !206, line: 139, type: !207, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !215)
!215 = !{!157, !216}
!216 = !DITemplateTypeParameter(name: "U", type: !117)
!217 = !{!218}
!218 = !DILocalVariable(name: "self", scope: !205, file: !206, line: 139, type: !147, align: 8)
!219 = !DILocation(line: 1235, column: 50, scope: !162)
!220 = !DILocalVariable(name: "unique", scope: !221, file: !191, line: 796, type: !209, align: 8)
!221 = distinct !DISubprogram(name: "from<u8>", linkageName: "_ZN119_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..unique..Unique$LT$T$GT$$GT$$GT$4from17hbc4bf69014ae7612E", scope: !222, file: !191, line: 796, type: !223, scopeLine: 796, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !196, retainedNodes: !225)
!222 = !DINamespace(name: "{impl#16}", scope: !152)
!223 = !DISubroutineType(types: !224)
!224 = !{!192, !209}
!225 = !{!220}
!226 = !DILocation(line: 796, column: 13, scope: !221, inlinedAt: !227)
!227 = !DILocation(line: 1235, column: 35, scope: !162)
!228 = !DILocalVariable(name: "self", scope: !229, file: !206, line: 106, type: !209, align: 8)
!229 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17he2918dd5c69fe726E", scope: !209, file: !206, line: 106, type: !230, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !196, declaration: !232, retainedNodes: !233)
!230 = !DISubroutineType(types: !231)
!231 = !{!200, !209}
!232 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17he2918dd5c69fe726E", scope: !209, file: !206, line: 106, type: !230, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !196)
!233 = !{!228}
!234 = !DILocation(line: 106, column: 25, scope: !229, inlinedAt: !235)
!235 = !DILocation(line: 799, column: 48, scope: !221, inlinedAt: !227)
!236 = !DILocalVariable(name: "self", arg: 1, scope: !237, file: !191, line: 325, type: !192)
!237 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hd1e2e4608051194bE", scope: !192, file: !191, line: 325, type: !198, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !196, declaration: !201, retainedNodes: !238)
!238 = !{!236}
!239 = !DILocation(line: 325, column: 25, scope: !237, inlinedAt: !240)
!240 = !DILocation(line: 107, column: 22, scope: !229, inlinedAt: !235)
!241 = !DILocation(line: 1230, column: 13, scope: !146)
!242 = !DILocalVariable(name: "self", scope: !243, file: !206, line: 106, type: !147, align: 8)
!243 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h59b19402c2f60d4fE", scope: !147, file: !206, line: 106, type: !244, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !156, declaration: !247, retainedNodes: !248)
!244 = !DISubroutineType(types: !245)
!245 = !{!246, !147}
!246 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut [u8; 8]", baseType: !116, size: 64, align: 64, dwarfAddressSpace: 0)
!247 = !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h59b19402c2f60d4fE", scope: !147, file: !206, line: 106, type: !244, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !156)
!248 = !{!242}
!249 = !DILocation(line: 106, column: 25, scope: !243, inlinedAt: !250)
!250 = !DILocation(line: 1233, column: 52, scope: !146)
!251 = !DILocation(line: 139, column: 26, scope: !205, inlinedAt: !219)
!252 = !DILocation(line: 1230, column: 19, scope: !135)
!253 = !DILocalVariable(name: "self", arg: 1, scope: !254, file: !191, line: 325, type: !151)
!254 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h20e33444664d5a4bE", scope: !151, file: !191, line: 325, type: !255, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !156, declaration: !257, retainedNodes: !258)
!255 = !DISubroutineType(types: !256)
!256 = !{!246, !151}
!257 = !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h20e33444664d5a4bE", scope: !151, file: !191, line: 325, type: !255, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !156)
!258 = !{!253}
!259 = !DILocation(line: 325, column: 25, scope: !254, inlinedAt: !260)
!260 = !DILocation(line: 107, column: 22, scope: !243, inlinedAt: !250)
!261 = !DILocalVariable(name: "self", arg: 1, scope: !262, file: !191, line: 448, type: !151)
!262 = distinct !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h51588ae506d711d1E", scope: !151, file: !191, line: 448, type: !263, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !215, declaration: !265, retainedNodes: !266)
!263 = !DISubroutineType(types: !264)
!264 = !{!192, !151}
!265 = !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h51588ae506d711d1E", scope: !151, file: !191, line: 448, type: !263, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !215)
!266 = !{!261}
!267 = !DILocation(line: 448, column: 26, scope: !262, inlinedAt: !268)
!268 = !DILocation(line: 142, column: 53, scope: !205, inlinedAt: !219)
!269 = !DILocalVariable(name: "self", arg: 1, scope: !270, file: !191, line: 325, type: !151)
!270 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h20e33444664d5a4bE", scope: !151, file: !191, line: 325, type: !255, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !156, declaration: !257, retainedNodes: !271)
!271 = !{!269}
!272 = !DILocation(line: 325, column: 25, scope: !270, inlinedAt: !273)
!273 = !DILocation(line: 450, column: 46, scope: !262, inlinedAt: !268)
!274 = !DILocation(line: 1233, column: 48, scope: !146)
!275 = !DILocalVariable(name: "t", arg: 1, scope: !276, file: !180, line: 197, type: !155)
!276 = distinct !DISubprogram(name: "for_value_raw<[u8; 8]>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17h0f6c56252679ffd5E", scope: !163, file: !180, line: 197, type: !277, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !156, declaration: !279, retainedNodes: !280)
!277 = !DISubroutineType(types: !278)
!278 = !{!163, !155}
!279 = !DISubprogram(name: "for_value_raw<[u8; 8]>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17h0f6c56252679ffd5E", scope: !163, file: !180, line: 197, type: !277, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !156)
!280 = !{!275, !281, !283}
!281 = !DILocalVariable(name: "size", scope: !282, file: !180, line: 199, type: !9, align: 8)
!282 = distinct !DILexicalBlock(scope: !276, file: !180, line: 199, column: 9)
!283 = !DILocalVariable(name: "align", scope: !282, file: !180, line: 199, type: !9, align: 8)
!284 = !DILocation(line: 197, column: 50, scope: !276, inlinedAt: !285)
!285 = !DILocation(line: 1233, column: 26, scope: !146)
!286 = !DILocalVariable(name: "val", arg: 1, scope: !287, file: !111, line: 392, type: !155)
!287 = distinct !DISubprogram(name: "size_of_val_raw<[u8; 8]>", linkageName: "_ZN4core3mem15size_of_val_raw17h696291ee6fa30ca4E", scope: !112, file: !111, line: 392, type: !288, scopeLine: 392, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !156, retainedNodes: !290)
!288 = !DISubroutineType(types: !289)
!289 = !{!9, !155}
!290 = !{!286}
!291 = !DILocation(line: 392, column: 48, scope: !287, inlinedAt: !292)
!292 = !DILocation(line: 199, column: 39, scope: !276, inlinedAt: !285)
!293 = !DILocalVariable(name: "val", arg: 1, scope: !294, file: !111, line: 534, type: !155)
!294 = distinct !DISubprogram(name: "align_of_val_raw<[u8; 8]>", linkageName: "_ZN4core3mem16align_of_val_raw17h066d242f21d3c7b3E", scope: !112, file: !111, line: 534, type: !288, scopeLine: 534, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !156, retainedNodes: !295)
!295 = !{!293}
!296 = !DILocation(line: 534, column: 49, scope: !294, inlinedAt: !297)
!297 = !DILocation(line: 199, column: 64, scope: !276, inlinedAt: !285)
!298 = !DILocation(line: 394, column: 14, scope: !287, inlinedAt: !292)
!299 = !DILocation(line: 536, column: 14, scope: !294, inlinedAt: !297)
!300 = !DILocation(line: 199, column: 38, scope: !276, inlinedAt: !285)
!301 = !DILocation(line: 199, column: 14, scope: !282, inlinedAt: !285)
!302 = !DILocalVariable(name: "size", arg: 1, scope: !303, file: !180, line: 118, type: !9)
!303 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17hca74dbb61316510dE", scope: !163, file: !180, line: 118, type: !304, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !23, declaration: !306, retainedNodes: !307)
!304 = !DISubroutineType(types: !305)
!305 = !{!163, !9, !9}
!306 = !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17hca74dbb61316510dE", scope: !163, file: !180, line: 118, type: !304, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!307 = !{!302, !308}
!308 = !DILocalVariable(name: "align", arg: 2, scope: !303, file: !180, line: 118, type: !9)
!309 = !DILocation(line: 118, column: 51, scope: !303, inlinedAt: !310)
!310 = !DILocation(line: 201, column: 18, scope: !282, inlinedAt: !285)
!311 = !DILocation(line: 199, column: 20, scope: !282, inlinedAt: !285)
!312 = !DILocation(line: 118, column: 64, scope: !303, inlinedAt: !310)
!313 = !DILocalVariable(name: "align", arg: 1, scope: !314, file: !315, line: 77, type: !9)
!314 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h17608c92c11d1d46E", scope: !169, file: !315, line: 77, type: !316, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !23, declaration: !318, retainedNodes: !319)
!315 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/alignment.rs", directory: "", checksumkind: CSK_MD5, checksum: "09998dabf99f2d06bc79b524351f25b6")
!316 = !DISubroutineType(types: !317)
!317 = !{!169, !9}
!318 = !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h17608c92c11d1d46E", scope: !169, file: !315, line: 77, type: !316, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!319 = !{!313}
!320 = !DILocation(line: 77, column: 39, scope: !314, inlinedAt: !321)
!321 = !DILocation(line: 120, column: 40, scope: !303, inlinedAt: !310)
!322 = !DILocalVariable(name: "align", arg: 1, scope: !323, file: !315, line: 80, type: !9)
!323 = !DILexicalBlockFile(scope: !324, file: !315, discriminator: 0)
!324 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !326, file: !325, line: 2507, type: !328, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !23, retainedNodes: !330)
!325 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/intrinsics.rs", directory: "", checksumkind: CSK_MD5, checksum: "7539ce1ad5cc4da50c7ebea7f944cff0")
!326 = !DINamespace(name: "new_unchecked", scope: !327)
!327 = !DINamespace(name: "{impl#0}", scope: !30)
!328 = !DISubroutineType(types: !329)
!329 = !{null, !9}
!330 = !{!322}
!331 = !DILocation(line: 80, column: 13, scope: !323, inlinedAt: !332)
!332 = !DILocation(line: 2519, column: 13, scope: !333, inlinedAt: !321)
!333 = !DILexicalBlockFile(scope: !314, file: !325, discriminator: 0)
!334 = !DILocalVariable(name: "self", arg: 1, scope: !335, file: !336, line: 1267, type: !9)
!335 = !DILexicalBlockFile(scope: !337, file: !336, discriminator: 0)
!336 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "485b7f1260dde1d93a4b675baf0b06e5")
!337 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !339, file: !338, line: 2169, type: !341, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !23, retainedNodes: !344)
!338 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/uint_macros.rs", directory: "", checksumkind: CSK_MD5, checksum: "9f9a8c2611080e433b531f707b01187e")
!339 = !DINamespace(name: "{impl#11}", scope: !340)
!340 = !DINamespace(name: "num", scope: !32)
!341 = !DISubroutineType(types: !342)
!342 = !{!343, !9}
!343 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!344 = !{!334}
!345 = !DILocation(line: 1267, column: 5, scope: !335, inlinedAt: !346)
!346 = !DILocation(line: 82, column: 41, scope: !323, inlinedAt: !332)
!347 = !DILocalVariable(name: "self", arg: 1, scope: !348, file: !336, line: 1267, type: !9)
!348 = !DILexicalBlockFile(scope: !349, file: !336, discriminator: 0)
!349 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !339, file: !338, line: 106, type: !350, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !23, retainedNodes: !353)
!350 = !DISubroutineType(types: !351)
!351 = !{!352, !9}
!352 = !DIBasicType(name: "u32", size: 32, encoding: DW_ATE_unsigned)
!353 = !{!347}
!354 = !DILocation(line: 1267, column: 5, scope: !348, inlinedAt: !355)
!355 = !DILocation(line: 2170, column: 18, scope: !337, inlinedAt: !346)
!356 = !DILocation(line: 120, column: 18, scope: !303, inlinedAt: !310)
!357 = !DILocation(line: 129, column: 9, scope: !179, inlinedAt: !188)
!358 = !DILocation(line: 1234, column: 16, scope: !162)
!359 = !DILocation(line: 1234, column: 13, scope: !162)
!360 = !DILocation(line: 450, column: 41, scope: !262, inlinedAt: !268)
!361 = !DILocalVariable(name: "ptr", arg: 1, scope: !362, file: !191, line: 197, type: !200)
!362 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hdc647f58ea5566f1E", scope: !192, file: !191, line: 197, type: !363, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !196, declaration: !365, retainedNodes: !366)
!363 = !DISubroutineType(types: !364)
!364 = !{!192, !200}
!365 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hdc647f58ea5566f1E", scope: !192, file: !191, line: 197, type: !363, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !196)
!366 = !{!361}
!367 = !DILocation(line: 197, column: 39, scope: !362, inlinedAt: !368)
!368 = !DILocation(line: 450, column: 18, scope: !262, inlinedAt: !268)
!369 = !DILocalVariable(name: "ptr", arg: 1, scope: !370, file: !191, line: 200, type: !200)
!370 = !DILexicalBlockFile(scope: !371, file: !191, discriminator: 0)
!371 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h29d1fab7d7fd821cE", scope: !372, file: !325, line: 2507, type: !374, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !196, retainedNodes: !376)
!372 = !DINamespace(name: "new_unchecked", scope: !373)
!373 = !DINamespace(name: "{impl#3}", scope: !152)
!374 = !DISubroutineType(types: !375)
!375 = !{null, !200}
!376 = !{!369}
!377 = !DILocation(line: 200, column: 13, scope: !370, inlinedAt: !378)
!378 = !DILocation(line: 2519, column: 13, scope: !379, inlinedAt: !368)
!379 = !DILexicalBlockFile(scope: !362, file: !325, discriminator: 0)
!380 = !DILocalVariable(name: "self", arg: 1, scope: !381, file: !382, line: 34, type: !200)
!381 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h3cacadf0d02c6233E", scope: !383, file: !382, line: 34, type: !385, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !196, retainedNodes: !387)
!382 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mut_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "eda7c59918c57fd8d0dc6c8dafe7fdbe")
!383 = !DINamespace(name: "{impl#0}", scope: !384)
!384 = !DINamespace(name: "mut_ptr", scope: !31)
!385 = !DISubroutineType(types: !386)
!386 = !{!343, !200}
!387 = !{!380}
!388 = !DILocation(line: 34, column: 26, scope: !381, inlinedAt: !389)
!389 = !DILocation(line: 200, column: 138, scope: !370, inlinedAt: !378)
!390 = !DILocation(line: 201, column: 13, scope: !362, inlinedAt: !368)
!391 = !DILocation(line: 326, column: 9, scope: !190, inlinedAt: !204)
!392 = !DILocalVariable(name: "ptr", arg: 1, scope: !393, file: !206, line: 88, type: !200)
!393 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h84e1ee786c385548E", scope: !209, file: !206, line: 88, type: !394, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !196, declaration: !396, retainedNodes: !397)
!394 = !DISubroutineType(types: !395)
!395 = !{!209, !200}
!396 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h84e1ee786c385548E", scope: !209, file: !206, line: 88, type: !394, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !196)
!397 = !{!392}
!398 = !DILocation(line: 88, column: 39, scope: !393, inlinedAt: !399)
!399 = !DILocation(line: 142, column: 18, scope: !205, inlinedAt: !219)
!400 = !DILocalVariable(name: "ptr", arg: 1, scope: !401, file: !191, line: 197, type: !200)
!401 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hdc647f58ea5566f1E", scope: !192, file: !191, line: 197, type: !363, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !196, declaration: !365, retainedNodes: !402)
!402 = !{!400}
!403 = !DILocation(line: 197, column: 39, scope: !401, inlinedAt: !404)
!404 = !DILocation(line: 90, column: 36, scope: !393, inlinedAt: !399)
!405 = !DILocalVariable(name: "ptr", arg: 1, scope: !406, file: !191, line: 200, type: !200)
!406 = !DILexicalBlockFile(scope: !407, file: !191, discriminator: 0)
!407 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h29d1fab7d7fd821cE", scope: !372, file: !325, line: 2507, type: !374, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !196, retainedNodes: !408)
!408 = !{!405}
!409 = !DILocation(line: 200, column: 13, scope: !406, inlinedAt: !410)
!410 = !DILocation(line: 2519, column: 13, scope: !411, inlinedAt: !404)
!411 = !DILexicalBlockFile(scope: !401, file: !325, discriminator: 0)
!412 = !DILocalVariable(name: "self", arg: 1, scope: !413, file: !382, line: 34, type: !200)
!413 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h3cacadf0d02c6233E", scope: !383, file: !382, line: 34, type: !385, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !196, retainedNodes: !414)
!414 = !{!412}
!415 = !DILocation(line: 34, column: 26, scope: !413, inlinedAt: !416)
!416 = !DILocation(line: 200, column: 138, scope: !406, inlinedAt: !410)
!417 = !DILocation(line: 201, column: 13, scope: !401, inlinedAt: !404)
!418 = !DILocation(line: 326, column: 9, scope: !237, inlinedAt: !240)
!419 = !DILocalVariable(name: "ptr", arg: 1, scope: !420, file: !191, line: 197, type: !200)
!420 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hdc647f58ea5566f1E", scope: !192, file: !191, line: 197, type: !363, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !196, declaration: !365, retainedNodes: !421)
!421 = !{!419}
!422 = !DILocation(line: 197, column: 39, scope: !420, inlinedAt: !423)
!423 = !DILocation(line: 799, column: 18, scope: !221, inlinedAt: !227)
!424 = !DILocalVariable(name: "ptr", arg: 1, scope: !425, file: !191, line: 200, type: !200)
!425 = !DILexicalBlockFile(scope: !426, file: !191, discriminator: 0)
!426 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h29d1fab7d7fd821cE", scope: !372, file: !325, line: 2507, type: !374, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !196, retainedNodes: !427)
!427 = !{!424}
!428 = !DILocation(line: 200, column: 13, scope: !425, inlinedAt: !429)
!429 = !DILocation(line: 2519, column: 13, scope: !430, inlinedAt: !423)
!430 = !DILexicalBlockFile(scope: !420, file: !325, discriminator: 0)
!431 = !DILocalVariable(name: "self", arg: 1, scope: !432, file: !382, line: 34, type: !200)
!432 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h3cacadf0d02c6233E", scope: !383, file: !382, line: 34, type: !385, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !196, retainedNodes: !433)
!433 = !{!431}
!434 = !DILocation(line: 34, column: 26, scope: !432, inlinedAt: !435)
!435 = !DILocation(line: 200, column: 138, scope: !425, inlinedAt: !429)
!436 = !DILocation(line: 201, column: 13, scope: !420, inlinedAt: !423)
!437 = !DILocation(line: 1235, column: 17, scope: !162)
!438 = !{i64 1, i64 -9223372036854775807}
!439 = !DILocation(line: 1238, column: 6, scope: !135)
!440 = distinct !DISubprogram(name: "from_raw<[u8; 8]>", linkageName: "_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17hcd7c2e8678a4d77fE", scope: !441, file: !136, line: 950, type: !442, scopeLine: 950, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !156, retainedNodes: !444)
!441 = !DINamespace(name: "{impl#6}", scope: !138)
!442 = !DISubroutineType(types: !443)
!443 = !{!115, !246}
!444 = !{!445}
!445 = !DILocalVariable(name: "raw", arg: 1, scope: !440, file: !136, line: 950, type: !246)
!446 = !DILocalVariable(name: "alloc", scope: !447, file: !136, line: 1006, type: !174, align: 1)
!447 = distinct !DISubprogram(name: "from_raw_in<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$11from_raw_in17h96d74c466d0a54efE", scope: !448, file: !136, line: 1006, type: !449, scopeLine: 1006, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !172, retainedNodes: !451)
!448 = !DINamespace(name: "{impl#7}", scope: !138)
!449 = !DISubroutineType(types: !450)
!450 = !{!115, !246, !174}
!451 = !{!452, !446}
!452 = !DILocalVariable(name: "raw", arg: 1, scope: !447, file: !136, line: 1006, type: !246)
!453 = !DILocation(line: 1006, column: 50, scope: !447, inlinedAt: !454)
!454 = !DILocation(line: 951, column: 18, scope: !440)
!455 = !DILocation(line: 950, column: 28, scope: !440)
!456 = !DILocation(line: 1006, column: 37, scope: !447, inlinedAt: !454)
!457 = !DILocalVariable(name: "ptr", arg: 1, scope: !458, file: !206, line: 88, type: !246)
!458 = distinct !DISubprogram(name: "new_unchecked<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h643a334c09a5092bE", scope: !147, file: !206, line: 88, type: !459, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !156, declaration: !461, retainedNodes: !462)
!459 = !DISubroutineType(types: !460)
!460 = !{!147, !246}
!461 = !DISubprogram(name: "new_unchecked<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h643a334c09a5092bE", scope: !147, file: !206, line: 88, type: !459, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !156)
!462 = !{!457}
!463 = !DILocation(line: 88, column: 39, scope: !458, inlinedAt: !464)
!464 = !DILocation(line: 1007, column: 22, scope: !447, inlinedAt: !454)
!465 = !DILocalVariable(name: "ptr", arg: 1, scope: !466, file: !191, line: 197, type: !246)
!466 = distinct !DISubprogram(name: "new_unchecked<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h8fb61367dc7d3637E", scope: !151, file: !191, line: 197, type: !467, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !156, declaration: !469, retainedNodes: !470)
!467 = !DISubroutineType(types: !468)
!468 = !{!151, !246}
!469 = !DISubprogram(name: "new_unchecked<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h8fb61367dc7d3637E", scope: !151, file: !191, line: 197, type: !467, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !156)
!470 = !{!465}
!471 = !DILocation(line: 197, column: 39, scope: !466, inlinedAt: !472)
!472 = !DILocation(line: 90, column: 36, scope: !458, inlinedAt: !464)
!473 = !DILocalVariable(name: "ptr", arg: 1, scope: !474, file: !191, line: 200, type: !246)
!474 = !DILexicalBlockFile(scope: !475, file: !191, discriminator: 0)
!475 = distinct !DISubprogram(name: "runtime<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h91c70b2d807dcc00E", scope: !372, file: !325, line: 2507, type: !476, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !156, retainedNodes: !478)
!476 = !DISubroutineType(types: !477)
!477 = !{null, !246}
!478 = !{!473}
!479 = !DILocation(line: 200, column: 13, scope: !474, inlinedAt: !480)
!480 = !DILocation(line: 2519, column: 13, scope: !481, inlinedAt: !472)
!481 = !DILexicalBlockFile(scope: !466, file: !325, discriminator: 0)
!482 = !DILocalVariable(name: "self", arg: 1, scope: !483, file: !382, line: 34, type: !246)
!483 = distinct !DISubprogram(name: "is_null<[u8; 8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h190c714470815ff3E", scope: !383, file: !382, line: 34, type: !484, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !156, retainedNodes: !486)
!484 = !DISubroutineType(types: !485)
!485 = !{!343, !246}
!486 = !{!482}
!487 = !DILocation(line: 34, column: 26, scope: !483, inlinedAt: !488)
!488 = !DILocation(line: 200, column: 138, scope: !474, inlinedAt: !480)
!489 = !DILocation(line: 201, column: 13, scope: !466, inlinedAt: !472)
!490 = !DILocation(line: 90, column: 18, scope: !458, inlinedAt: !464)
!491 = !DILocation(line: 1007, column: 9, scope: !447, inlinedAt: !454)
!492 = !DILocation(line: 952, column: 6, scope: !440)
!493 = !{i64 1}
!494 = distinct !DISubprogram(name: "into_raw<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17heaf0d49ba229448fE", scope: !448, file: !136, line: 1051, type: !495, scopeLine: 1051, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !172, retainedNodes: !497)
!495 = !DISubroutineType(types: !496)
!496 = !{!246, !115}
!497 = !{!498}
!498 = !DILocalVariable(name: "b", arg: 1, scope: !494, file: !136, line: 1051, type: !115)
!499 = !DILocation(line: 1051, column: 21, scope: !494)
!500 = !DILocalVariable(name: "b", arg: 1, scope: !501, file: !136, line: 1103, type: !115)
!501 = distinct !DISubprogram(name: "into_raw_with_allocator<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$23into_raw_with_allocator17h45ee3394fd1c243aE", scope: !448, file: !136, line: 1103, type: !502, scopeLine: 1103, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !172, retainedNodes: !508)
!502 = !DISubroutineType(types: !503)
!503 = !{!504, !115}
!504 = !DICompositeType(tag: DW_TAG_structure_type, name: "(*mut [u8; 8], alloc::alloc::Global)", file: !2, size: 64, align: 64, elements: !505, templateParams: !23, identifier: "8261421c82ce2ad47773787c50fec89")
!505 = !{!506, !507}
!506 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !504, file: !2, baseType: !246, size: 64, align: 64)
!507 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !504, file: !2, baseType: !174, align: 8, offset: 64)
!508 = !{!500, !509, !511}
!509 = !DILocalVariable(name: "leaked", scope: !510, file: !136, line: 1104, type: !147, align: 8)
!510 = distinct !DILexicalBlock(scope: !501, file: !136, line: 1104, column: 9)
!511 = !DILocalVariable(name: "alloc", scope: !510, file: !136, line: 1104, type: !174, align: 1)
!512 = !DILocation(line: 1103, column: 36, scope: !501, inlinedAt: !513)
!513 = !DILocation(line: 1052, column: 9, scope: !494)
!514 = !DILocalVariable(name: "b", arg: 1, scope: !515, file: !136, line: 1115, type: !115)
!515 = distinct !DISubprogram(name: "into_unique<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$11into_unique17hb90b61805e553516E", scope: !448, file: !136, line: 1115, type: !516, scopeLine: 1115, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !172, retainedNodes: !522)
!516 = !DISubroutineType(types: !517)
!517 = !{!518, !115}
!518 = !DICompositeType(tag: DW_TAG_structure_type, name: "(core::ptr::unique::Unique<[u8; 8]>, alloc::alloc::Global)", file: !2, size: 64, align: 64, elements: !519, templateParams: !23, identifier: "46594eee029b2bbaca745fac456633f4")
!519 = !{!520, !521}
!520 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !518, file: !2, baseType: !147, size: 64, align: 64)
!521 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !518, file: !2, baseType: !174, align: 8, offset: 64)
!522 = !{!514, !523}
!523 = !DILocalVariable(name: "alloc", scope: !524, file: !136, line: 1121, type: !174, align: 1)
!524 = distinct !DILexicalBlock(scope: !515, file: !136, line: 1121, column: 9)
!525 = !DILocation(line: 1115, column: 24, scope: !515, inlinedAt: !526)
!526 = !DILocation(line: 1104, column: 31, scope: !501, inlinedAt: !513)
!527 = !DILocalVariable(name: "src", scope: !528, file: !128, line: 1146, type: !535, align: 8)
!528 = distinct !DISubprogram(name: "read<alloc::alloc::Global>", linkageName: "_ZN4core3ptr4read17h14a37b756a19e7e7E", scope: !31, file: !128, line: 1146, type: !529, scopeLine: 1146, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !533, retainedNodes: !532)
!529 = !DISubroutineType(types: !530)
!530 = !{null, !531}
!531 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const alloc::alloc::Global", baseType: !174, size: 64, align: 64, dwarfAddressSpace: 0)
!532 = !{!527}
!533 = !{!534}
!534 = !DITemplateTypeParameter(name: "T", type: !174)
!535 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::alloc::Global", baseType: !174, size: 64, align: 64, dwarfAddressSpace: 0)
!536 = !DILocation(line: 1146, column: 29, scope: !528, inlinedAt: !537)
!537 = !DILocation(line: 1121, column: 30, scope: !515, inlinedAt: !526)
!538 = !DILocalVariable(name: "b", arg: 1, scope: !539, file: !136, line: 1174, type: !115)
!539 = distinct !DISubprogram(name: "leak<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$4leak17h350edca0e72e4b70E", scope: !448, file: !136, line: 1174, type: !540, scopeLine: 1174, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !172, retainedNodes: !543)
!540 = !DISubroutineType(types: !541)
!541 = !{!542, !115}
!542 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut [u8; 8]", baseType: !116, size: 64, align: 64, dwarfAddressSpace: 0)
!543 = !{!538}
!544 = !DILocation(line: 1174, column: 21, scope: !539, inlinedAt: !545)
!545 = !DILocation(line: 1122, column: 23, scope: !524, inlinedAt: !526)
!546 = !DILocalVariable(name: "value", arg: 1, scope: !547, file: !548, line: 70, type: !115)
!547 = distinct !DISubprogram(name: "new<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17h49916144b78bfffeE", scope: !549, file: !548, line: 70, type: !553, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !122, declaration: !555, retainedNodes: !556)
!548 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/manually_drop.rs", directory: "", checksumkind: CSK_MD5, checksum: "757172e61d55c773a9468e6d26f74706")
!549 = !DICompositeType(tag: DW_TAG_structure_type, name: "ManuallyDrop<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", scope: !550, file: !2, size: 64, align: 64, elements: !551, templateParams: !122, identifier: "2075b9cdf4705a4fcfe3f07d2718950f")
!550 = !DINamespace(name: "manually_drop", scope: !112)
!551 = !{!552}
!552 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !549, file: !2, baseType: !115, size: 64, align: 64)
!553 = !DISubroutineType(types: !554)
!554 = !{!549, !115}
!555 = !DISubprogram(name: "new<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17h49916144b78bfffeE", scope: !549, file: !548, line: 70, type: !553, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !122)
!556 = !{!546}
!557 = !DILocation(line: 70, column: 22, scope: !547, inlinedAt: !558)
!558 = !DILocation(line: 1178, column: 24, scope: !539, inlinedAt: !545)
!559 = !DILocation(line: 1104, column: 22, scope: !510, inlinedAt: !513)
!560 = !DILocation(line: 1121, column: 13, scope: !524, inlinedAt: !526)
!561 = !DILocalVariable(name: "self", arg: 1, scope: !562, file: !548, line: 152, type: !569)
!562 = distinct !DISubprogram(name: "deref<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN91_$LT$core..mem..manually_drop..ManuallyDrop$LT$T$GT$$u20$as$u20$core..ops..deref..Deref$GT$5deref17hefbeefb1ba60b827E", scope: !563, file: !548, line: 152, type: !564, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !122, retainedNodes: !568)
!563 = !DINamespace(name: "{impl#2}", scope: !550)
!564 = !DISubroutineType(types: !565)
!565 = !{!566, !567}
!566 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::boxed::Box<[u8; 8], alloc::alloc::Global>", baseType: !115, size: 64, align: 64, dwarfAddressSpace: 0)
!567 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", baseType: !549, size: 64, align: 64, dwarfAddressSpace: 0)
!568 = !{!561}
!569 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", baseType: !549, size: 64, align: 64, dwarfAddressSpace: 0)
!570 = !DILocation(line: 152, column: 14, scope: !562, inlinedAt: !558)
!571 = !DILocalVariable(name: "self", scope: !572, file: !206, line: 106, type: !147, align: 8)
!572 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h59b19402c2f60d4fE", scope: !147, file: !206, line: 106, type: !244, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !156, declaration: !247, retainedNodes: !573)
!573 = !{!571}
!574 = !DILocation(line: 106, column: 25, scope: !572, inlinedAt: !575)
!575 = !DILocation(line: 1178, column: 52, scope: !539, inlinedAt: !545)
!576 = !DILocation(line: 1104, column: 14, scope: !510, inlinedAt: !513)
!577 = !DILocalVariable(name: "pointer", arg: 1, scope: !578, file: !206, line: 194, type: !151)
!578 = distinct !DISubprogram(name: "from<[u8; 8]>", linkageName: "_ZN119_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..non_null..NonNull$LT$T$GT$$GT$$GT$4from17h7339c96dfcb97112E", scope: !579, file: !206, line: 194, type: !580, scopeLine: 194, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !156, retainedNodes: !582)
!579 = !DINamespace(name: "{impl#11}", scope: !148)
!580 = !DISubroutineType(types: !581)
!581 = !{!147, !151}
!582 = !{!577}
!583 = !DILocation(line: 194, column: 13, scope: !578, inlinedAt: !584)
!584 = !DILocation(line: 184, column: 9, scope: !585, inlinedAt: !591)
!585 = distinct !DISubprogram(name: "from<[u8; 8]>", linkageName: "_ZN95_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17h492e04c9de75c76aE", scope: !586, file: !206, line: 183, type: !587, scopeLine: 183, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !156, retainedNodes: !589)
!586 = !DINamespace(name: "{impl#10}", scope: !148)
!587 = !DISubroutineType(types: !588)
!588 = !{!147, !542}
!589 = !{!590}
!590 = !DILocalVariable(name: "reference", arg: 1, scope: !585, file: !206, line: 183, type: !246)
!591 = !DILocation(line: 1122, column: 10, scope: !524, inlinedAt: !526)
!592 = !DILocalVariable(name: "self", scope: !593, file: !206, line: 106, type: !147, align: 8)
!593 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h59b19402c2f60d4fE", scope: !147, file: !206, line: 106, type: !244, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !156, declaration: !247, retainedNodes: !594)
!594 = !{!592}
!595 = !DILocation(line: 106, column: 25, scope: !593, inlinedAt: !596)
!596 = !DILocation(line: 1105, column: 17, scope: !510, inlinedAt: !513)
!597 = !DILocalVariable(name: "self", arg: 1, scope: !598, file: !191, line: 325, type: !151)
!598 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h20e33444664d5a4bE", scope: !151, file: !191, line: 325, type: !255, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !156, declaration: !257, retainedNodes: !599)
!599 = !{!597}
!600 = !DILocation(line: 325, column: 25, scope: !598, inlinedAt: !601)
!601 = !DILocation(line: 107, column: 22, scope: !593, inlinedAt: !596)
!602 = !DILocation(line: 71, column: 9, scope: !547, inlinedAt: !558)
!603 = !DILocalVariable(name: "self", arg: 1, scope: !604, file: !191, line: 325, type: !151)
!604 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h20e33444664d5a4bE", scope: !151, file: !191, line: 325, type: !255, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !156, declaration: !257, retainedNodes: !605)
!605 = !{!603}
!606 = !DILocation(line: 325, column: 25, scope: !604, inlinedAt: !607)
!607 = !DILocation(line: 107, column: 22, scope: !572, inlinedAt: !575)
!608 = !DILocation(line: 326, column: 9, scope: !604, inlinedAt: !607)
!609 = !DILocation(line: 183, column: 13, scope: !585, inlinedAt: !591)
!610 = !DILocalVariable(name: "reference", arg: 1, scope: !611, file: !191, line: 809, type: !246)
!611 = distinct !DISubprogram(name: "from<[u8; 8]>", linkageName: "_ZN98_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17hfde2ea2670434532E", scope: !612, file: !191, line: 809, type: !613, scopeLine: 809, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !156, retainedNodes: !615)
!612 = !DINamespace(name: "{impl#17}", scope: !152)
!613 = !DISubroutineType(types: !614)
!614 = !{!151, !542}
!615 = !{!610}
!616 = !DILocation(line: 809, column: 13, scope: !611, inlinedAt: !617)
!617 = !DILocation(line: 184, column: 20, scope: !585, inlinedAt: !591)
!618 = !DILocation(line: 811, column: 18, scope: !611, inlinedAt: !617)
!619 = !DILocation(line: 326, column: 9, scope: !598, inlinedAt: !601)
!620 = !DILocation(line: 1105, column: 9, scope: !510, inlinedAt: !513)
!621 = !DILocation(line: 1053, column: 6, scope: !494)
!622 = distinct !DISubprogram(name: "main", linkageName: "_ZN34b27_body_present_reader_after_free4main17h976da949ababfb0fE", scope: !624, file: !623, line: 4, type: !21, scopeLine: 4, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !26, templateParams: !23, retainedNodes: !625)
!623 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "b90bccb0c9484b968bed40747b3dadff")
!624 = !DINamespace(name: "b27_body_present_reader_after_free", scope: null)
!625 = !{!626}
!626 = !DILocalVariable(name: "p", scope: !627, file: !623, line: 4, type: !246, align: 8)
!627 = distinct !DILexicalBlock(scope: !622, file: !623, line: 4, column: 12)
!628 = !DILocation(line: 4, column: 41, scope: !622)
!629 = !DILocation(line: 4, column: 32, scope: !622)
!630 = !DILocalVariable(name: "x", arg: 1, scope: !631, file: !136, line: 215, type: !116)
!631 = distinct !DISubprogram(name: "new<[u8; 8]>", linkageName: "_ZN5alloc5boxed12Box$LT$T$GT$3new17hcd7fe7901a2bca90E", scope: !632, file: !136, line: 215, type: !633, scopeLine: 215, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !156, retainedNodes: !635)
!632 = !DINamespace(name: "{impl#0}", scope: !138)
!633 = !DISubroutineType(types: !634)
!634 = !{!115, !116}
!635 = !{!630}
!636 = !DILocation(line: 215, column: 16, scope: !631, inlinedAt: !637)
!637 = distinct !DILocation(line: 4, column: 32, scope: !622)
!638 = !DILocation(line: 217, column: 9, scope: !631, inlinedAt: !637)
!639 = !DILocation(line: 215, column: 5, scope: !631, inlinedAt: !637)
!640 = !DILocation(line: 217, column: 18, scope: !631, inlinedAt: !637)
!641 = !DILocation(line: 4, column: 18, scope: !622)
!642 = !DILocation(line: 4, column: 16, scope: !627)
!643 = !DILocation(line: 4, column: 66, scope: !627)
!644 = !DILocation(line: 4, column: 61, scope: !627)
!645 = !DILocalVariable(name: "self", arg: 1, scope: !646, file: !382, line: 58, type: !246)
!646 = distinct !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h7ffe856cb96a4af7E", scope: !383, file: !382, line: 58, type: !647, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !215, retainedNodes: !649)
!647 = !DISubroutineType(types: !648)
!648 = !{!200, !246}
!649 = !{!645}
!650 = !DILocation(line: 58, column: 26, scope: !646, inlinedAt: !651)
!651 = distinct !DILocation(line: 4, column: 119, scope: !627)
!652 = !DILocation(line: 4, column: 95, scope: !627)
!653 = !DILocation(line: 4, column: 85, scope: !627)
!654 = !DILocation(line: 4, column: 140, scope: !622)
!655 = distinct !DISubprogram(name: "body_present_read_first", scope: !101, file: !101, line: 1, type: !656, scopeLine: 1, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !100, retainedNodes: !23)
!656 = !DISubroutineType(types: !657)
!657 = !{!658, !659}
!658 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!659 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !660, size: 64)
!660 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !658)
!661 = !DILocalVariable(name: "p", arg: 1, scope: !655, file: !101, line: 1, type: !659)
!662 = !DILocation(line: 0, scope: !655)
!663 = !DILocation(line: 1, column: 72, scope: !655)
!664 = !DILocation(line: 1, column: 65, scope: !655)
