; ModuleID = '/tmp/project/target/debug/deps/b20k_rust_box_realloc_mismatch_scope-22958576103d59a8.ll'
source_filename = "1snduyko7xcb4r3q"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::ptr::metadata::PtrRepr<[u8]>" = type { [2 x i64] }
%"core::alloc::AllocError" = type {}
%"core::result::Result<core::convert::Infallible, core::alloc::AllocError>::Err" = type { %"core::alloc::AllocError" }
%"alloc::alloc::Global" = type {}
%"core::marker::PhantomData<[u8; 16]>" = type {}
%"core::marker::PhantomData<u8>" = type {}

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h8b26ae25fc8659e7E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h23db264c38bdb6e4E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h9b77aa890fcc41c6E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h9b77aa890fcc41c6E" }>, align 8, !dbg !0
@alloc_38a9d1c1fccd92e612dd2762da060982 = private unnamed_addr constant <{}> zeroinitializer, align 1
@__rust_no_alloc_shim_is_unstable = external global i8
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: noinline nonlazybind uwtable
define internal void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h0c54a028477dc4b1E(ptr %f) unnamed_addr #0 !dbg !110 {
start:
  %result.dbg.spill = alloca {}, align 1
  %f.dbg.spill = alloca ptr, align 8
  %dummy.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !123, metadata !DIExpression()), !dbg !131
  store ptr %f, ptr %f.dbg.spill, align 8, !dbg !131
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !117, metadata !DIExpression()), !dbg !133
  call void @llvm.dbg.declare(metadata ptr %result.dbg.spill, metadata !118, metadata !DIExpression()), !dbg !134
  call void @_ZN4core3ops8function6FnOnce9call_once17h28bc3625c0394324E(ptr %f), !dbg !135
  call void asm sideeffect "", "~{memory}"(), !dbg !136, !srcloc !137
  ret void, !dbg !138
}

; Function Attrs: nonlazybind uwtable
define hidden i64 @_ZN3std2rt10lang_start17h0c7f58b9c4aaa180E(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !dbg !139 {
start:
  %v.dbg.spill = alloca i64, align 8
  %sigpipe.dbg.spill = alloca i8, align 1
  %argv.dbg.spill = alloca ptr, align 8
  %argc.dbg.spill = alloca i64, align 8
  %main.dbg.spill = alloca ptr, align 8
  %_8 = alloca ptr, align 8
  %_5 = alloca i64, align 8
  store ptr %main, ptr %main.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %main.dbg.spill, metadata !147, metadata !DIExpression()), !dbg !153
  store i64 %argc, ptr %argc.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %argc.dbg.spill, metadata !148, metadata !DIExpression()), !dbg !154
  store ptr %argv, ptr %argv.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %argv.dbg.spill, metadata !149, metadata !DIExpression()), !dbg !155
  store i8 %sigpipe, ptr %sigpipe.dbg.spill, align 1
  call void @llvm.dbg.declare(metadata ptr %sigpipe.dbg.spill, metadata !150, metadata !DIExpression()), !dbg !156
  store ptr %main, ptr %_8, align 8, !dbg !157
  %0 = call i64 @_ZN3std2rt19lang_start_internal17h7a7eedd630d50e0eE(ptr align 1 %_8, ptr align 8 @vtable.0, i64 %argc, ptr %argv, i8 %sigpipe), !dbg !158
  store i64 %0, ptr %_5, align 8, !dbg !158
  %v = load i64, ptr %_5, align 8, !dbg !159, !noundef !23
  store i64 %v, ptr %v.dbg.spill, align 8, !dbg !159
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill, metadata !151, metadata !DIExpression()), !dbg !160
  ret i64 %v, !dbg !161
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h9b77aa890fcc41c6E"(ptr align 8 %_1) unnamed_addr #2 !dbg !162 {
start:
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca i8, align 1
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !168, metadata !DIExpression(DW_OP_deref)), !dbg !169
  %_4 = load ptr, ptr %_1, align 8, !dbg !170, !nonnull !23, !noundef !23
  call void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h0c54a028477dc4b1E(ptr %_4), !dbg !171
  %self = call i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h9fd21e4963144d6eE"(), !dbg !171
  store i8 %self, ptr %self.dbg.spill, align 1, !dbg !171
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !172, metadata !DIExpression()), !dbg !190
  store ptr %self.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !171
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !192, metadata !DIExpression()), !dbg !201
  %_0 = zext i8 %self to i32, !dbg !203
  ret i32 %_0, !dbg !204
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3mem4drop17h996f9b25837b90f9E(ptr align 1 %0) unnamed_addr #2 !dbg !205 {
start:
  %_x = alloca ptr, align 8
  store ptr %0, ptr %_x, align 8
  call void @llvm.dbg.declare(metadata ptr %_x, metadata !215, metadata !DIExpression()), !dbg !218
  call void @"_ZN4core3ptr70drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$16$u5d$$GT$$GT$17h98a77b632811e1f1E"(ptr align 8 %_x), !dbg !219
  ret void, !dbg !220
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h23db264c38bdb6e4E"(ptr %_1) unnamed_addr #2 !dbg !221 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !230, metadata !DIExpression()), !dbg !235
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !231, metadata !DIExpression()), !dbg !235
  %0 = load ptr, ptr %_1, align 8, !dbg !235, !nonnull !23, !noundef !23
  %_0 = call i32 @_ZN4core3ops8function6FnOnce9call_once17hddca16f93c82f888E(ptr %0), !dbg !235
  ret i32 %_0, !dbg !235
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3ops8function6FnOnce9call_once17h28bc3625c0394324E(ptr %_1) unnamed_addr #2 !dbg !236 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !238, metadata !DIExpression()), !dbg !242
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !239, metadata !DIExpression()), !dbg !242
  call void %_1(), !dbg !242
  ret void, !dbg !242
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_ZN4core3ops8function6FnOnce9call_once17hddca16f93c82f888E(ptr %0) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !243 {
start:
  %1 = alloca { ptr, i32 }, align 8
  %_2 = alloca {}, align 1
  %_1 = alloca ptr, align 8
  store ptr %0, ptr %_1, align 8
  call void @llvm.dbg.declare(metadata ptr %_1, metadata !247, metadata !DIExpression()), !dbg !249
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !248, metadata !DIExpression()), !dbg !249
  %_0 = invoke i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h9b77aa890fcc41c6E"(ptr align 8 %_1)
          to label %bb1 unwind label %cleanup, !dbg !249

bb3:                                              ; preds = %cleanup
  %2 = load ptr, ptr %1, align 8, !dbg !249, !noundef !23
  %3 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1, !dbg !249
  %4 = load i32, ptr %3, align 8, !dbg !249, !noundef !23
  %5 = insertvalue { ptr, i32 } poison, ptr %2, 0, !dbg !249
  %6 = insertvalue { ptr, i32 } %5, i32 %4, 1, !dbg !249
  resume { ptr, i32 } %6, !dbg !249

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
  ret i32 %_0, !dbg !249
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr70drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$16$u5d$$GT$$GT$17h98a77b632811e1f1E"(ptr align 8 %_1) unnamed_addr #1 personality ptr @rust_eh_personality !dbg !250 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !256, metadata !DIExpression()), !dbg !257
  %_6 = load ptr, ptr %_1, align 8, !dbg !257, !noundef !23
  br label %bb3, !dbg !257

bb3:                                              ; preds = %start
  call void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h5f4f15dc047d1485E"(ptr align 8 %_1), !dbg !257
  ret void, !dbg !257

bb4:                                              ; No predecessors!
  invoke void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h5f4f15dc047d1485E"(ptr align 8 %_1) #12
          to label %bb1 unwind label %terminate, !dbg !257

terminate:                                        ; preds = %bb4
  %1 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %2 = extractvalue { ptr, i32 } %1, 0
  %3 = extractvalue { ptr, i32 } %1, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #13, !dbg !257
  unreachable, !dbg !257

bb1:                                              ; preds = %bb4
  %4 = load ptr, ptr %0, align 8, !dbg !257, !noundef !23
  %5 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !257
  %6 = load i32, ptr %5, align 8, !dbg !257, !noundef !23
  %7 = insertvalue { ptr, i32 } poison, ptr %4, 0, !dbg !257
  %8 = insertvalue { ptr, i32 } %7, i32 %6, 1, !dbg !257
  resume { ptr, i32 } %8, !dbg !257
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @"_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h766aeeba38702995E"(ptr %self) unnamed_addr #2 !dbg !258 {
start:
  %ptr.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !267, metadata !DIExpression()), !dbg !270
  store ptr %self, ptr %ptr.dbg.spill, align 8, !dbg !271
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !272, metadata !DIExpression()), !dbg !279
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !281, metadata !DIExpression()), !dbg !288
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !290, metadata !DIExpression()), !dbg !298
  %_3 = ptrtoint ptr %self to i64, !dbg !300
  %_0 = icmp eq i64 %_3, 0, !dbg !301
  ret i1 %_0, !dbg !302
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h8b26ae25fc8659e7E"(ptr align 8 %_1) unnamed_addr #2 !dbg !303 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !307, metadata !DIExpression()), !dbg !310
  ret void, !dbg !310
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h9fd21e4963144d6eE"() unnamed_addr #2 !dbg !311 {
start:
  %_1.dbg.spill = alloca {}, align 1
  %self.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !316, metadata !DIExpression()), !dbg !318
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !317, metadata !DIExpression()), !dbg !318
  ret i8 0, !dbg !319
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @_ZN5alloc5alloc15exchange_malloc17h7f1ada06ba3888b9E(i64 %size, i64 %align) unnamed_addr #2 !dbg !320 {
start:
  %ptr.dbg.spill2 = alloca ptr, align 8
  %self.dbg.spill1 = alloca { ptr, i64 }, align 8
  %ptr.dbg.spill = alloca { ptr, i64 }, align 8
  %align.dbg.spill = alloca i64, align 8
  %size.dbg.spill = alloca i64, align 8
  %self = alloca ptr, align 8
  %_4 = alloca { ptr, i64 }, align 8
  %layout = alloca { i64, i64 }, align 8
  %self.dbg.spill = alloca ptr, align 8
  store ptr @alloc_38a9d1c1fccd92e612dd2762da060982, ptr %self.dbg.spill, align 8, !dbg !351
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !377, metadata !DIExpression()), !dbg !351
  store i64 %size, ptr %size.dbg.spill, align 8, !dbg !351
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !327, metadata !DIExpression()), !dbg !380
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !381, metadata !DIExpression()), !dbg !389
  store i64 %align, ptr %align.dbg.spill, align 8, !dbg !351
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !328, metadata !DIExpression()), !dbg !391
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !388, metadata !DIExpression()), !dbg !392
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !393, metadata !DIExpression()), !dbg !400
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !402, metadata !DIExpression()), !dbg !411
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !414, metadata !DIExpression()), !dbg !424
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !426, metadata !DIExpression()), !dbg !433
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !329, metadata !DIExpression()), !dbg !435
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !378, metadata !DIExpression()), !dbg !436
  call void @llvm.dbg.declare(metadata ptr %self, metadata !437, metadata !DIExpression()), !dbg !447
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !456
  store i64 %size, ptr %0, align 8, !dbg !456
  store i64 %align, ptr %layout, align 8, !dbg !456
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !457
  %2 = load i64, ptr %1, align 8, !dbg !457, !range !458, !noundef !23
  %3 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !457
  %4 = load i64, ptr %3, align 8, !dbg !457, !noundef !23
  %5 = call { ptr, i64 } @_ZN5alloc5alloc6Global10alloc_impl17h5e189cee08034395E(ptr align 1 @alloc_38a9d1c1fccd92e612dd2762da060982, i64 %2, i64 %4, i1 zeroext false), !dbg !457
  store { ptr, i64 } %5, ptr %_4, align 8, !dbg !457
  %6 = load ptr, ptr %_4, align 8, !dbg !459, !noundef !23
  %7 = ptrtoint ptr %6 to i64, !dbg !459
  %8 = icmp eq i64 %7, 0, !dbg !459
  %_5 = select i1 %8, i64 1, i64 0, !dbg !459
  %9 = icmp eq i64 %_5, 0, !dbg !460
  br i1 %9, label %bb3, label %bb1, !dbg !460

bb3:                                              ; preds = %start
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_4, i32 0, i32 0, !dbg !461
  %ptr.0 = load ptr, ptr %10, align 8, !dbg !461, !nonnull !23, !noundef !23
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_4, i32 0, i32 1, !dbg !461
  %ptr.1 = load i64, ptr %11, align 8, !dbg !461, !noundef !23
  %12 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill, i32 0, i32 0, !dbg !461
  store ptr %ptr.0, ptr %12, align 8, !dbg !461
  %13 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill, i32 0, i32 1, !dbg !461
  store i64 %ptr.1, ptr %13, align 8, !dbg !461
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !340, metadata !DIExpression()), !dbg !462
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !454, metadata !DIExpression()), !dbg !463
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !464, metadata !DIExpression()), !dbg !470
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !472, metadata !DIExpression()), !dbg !482
  %14 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill1, i32 0, i32 0, !dbg !484
  store ptr %ptr.0, ptr %14, align 8, !dbg !484
  %15 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill1, i32 0, i32 1, !dbg !484
  store i64 %ptr.1, ptr %15, align 8, !dbg !484
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill1, metadata !485, metadata !DIExpression()), !dbg !491
  store ptr %ptr.0, ptr %ptr.dbg.spill2, align 8, !dbg !493
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !494, metadata !DIExpression()), !dbg !500
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !502, metadata !DIExpression()), !dbg !510
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !513, metadata !DIExpression()), !dbg !516
  store ptr %ptr.0, ptr %self, align 8, !dbg !518
  %_16 = load ptr, ptr %self, align 8, !dbg !519, !noundef !23
  ret ptr %_16, !dbg !520

bb1:                                              ; preds = %start
  %16 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !521
  %17 = load i64, ptr %16, align 8, !dbg !521, !range !458, !noundef !23
  %18 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !521
  %19 = load i64, ptr %18, align 8, !dbg !521, !noundef !23
  call void @_ZN5alloc5alloc18handle_alloc_error17h2f9582cde13fb799E(i64 %17, i64 %19) #14, !dbg !521
  unreachable, !dbg !521

bb2:                                              ; No predecessors!
  unreachable, !dbg !459
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, i64 } @_ZN5alloc5alloc6Global10alloc_impl17h5e189cee08034395E(ptr align 1 %self, i64 %layout.0, i64 %layout.1, i1 zeroext %zeroed) unnamed_addr #2 !dbg !522 {
start:
  %ptr.dbg.spill32 = alloca { ptr, i64 }, align 8
  %data_address.dbg.spill29 = alloca ptr, align 8
  %data.dbg.spill28 = alloca ptr, align 8
  %ptr.dbg.spill27 = alloca ptr, align 8
  %v.dbg.spill25 = alloca ptr, align 8
  %v.dbg.spill = alloca ptr, align 8
  %ptr.dbg.spill23 = alloca ptr, align 8
  %self.ref0.dbg.spill21 = alloca ptr, align 8
  %self.ref0.dbg.spill20 = alloca ptr, align 8
  %layout.dbg.spill19 = alloca i64, align 8
  %self.ref0.dbg.spill18 = alloca ptr, align 8
  %self.ref0.dbg.spill17 = alloca ptr, align 8
  %layout.dbg.spill16 = alloca i64, align 8
  %0 = alloca i8, align 1
  %self.ref0.dbg.spill15 = alloca ptr, align 8
  %self.ref0.dbg.spill14 = alloca ptr, align 8
  %layout.dbg.spill13 = alloca i64, align 8
  %self.ref0.dbg.spill12 = alloca ptr, align 8
  %self.ref0.dbg.spill11 = alloca ptr, align 8
  %layout.dbg.spill10 = alloca i64, align 8
  %ptr.dbg.spill9 = alloca { ptr, i64 }, align 8
  %data_address.dbg.spill = alloca ptr, align 8
  %data.dbg.spill = alloca ptr, align 8
  %ptr.dbg.spill = alloca ptr, align 8
  %addr.dbg.spill = alloca i64, align 8
  %self.dbg.spill8 = alloca i64, align 8
  %size.dbg.spill = alloca i64, align 8
  %zeroed.dbg.spill = alloca i8, align 1
  %self.ref0.dbg.spill5 = alloca ptr, align 8
  %self.ref0.dbg.spill4 = alloca ptr, align 8
  %self.ref0.dbg.spill = alloca ptr, align 8
  %layout.dbg.spill = alloca { i64, i64 }, align 8
  %self.dbg.spill = alloca ptr, align 8
  %_65 = alloca { ptr, i64 }, align 8
  %_64 = alloca %"core::ptr::metadata::PtrRepr<[u8]>", align 8
  %_51 = alloca ptr, align 8
  %_44 = alloca i64, align 8
  %_35 = alloca i64, align 8
  %_30 = alloca { ptr, i64 }, align 8
  %_29 = alloca %"core::ptr::metadata::PtrRepr<[u8]>", align 8
  %_18 = alloca i64, align 8
  %_14 = alloca { ptr, i64 }, align 8
  %self7 = alloca ptr, align 8
  %self6 = alloca ptr, align 8
  %_8 = alloca ptr, align 8
  %raw_ptr = alloca ptr, align 8
  %data = alloca ptr, align 8
  %_5 = alloca { ptr, i64 }, align 8
  %_0 = alloca { ptr, i64 }, align 8
  %t.dbg.spill = alloca %"core::alloc::AllocError", align 1
  %e.dbg.spill3 = alloca %"core::alloc::AllocError", align 1
  %residual.dbg.spill2 = alloca %"core::result::Result<core::convert::Infallible, core::alloc::AllocError>::Err", align 1
  %e.dbg.spill = alloca %"core::alloc::AllocError", align 1
  %err.dbg.spill = alloca %"core::alloc::AllocError", align 1
  %src.dbg.spill = alloca ptr, align 8
  %metadata.dbg.spill = alloca i64, align 8
  %len.dbg.spill1 = alloca i64, align 8
  %len.dbg.spill = alloca i64, align 8
  %residual.dbg.spill = alloca %"core::result::Result<core::convert::Infallible, core::alloc::AllocError>::Err", align 1
  call void @llvm.dbg.declare(metadata ptr %residual.dbg.spill, metadata !536, metadata !DIExpression()), !dbg !558
  store i64 0, ptr %len.dbg.spill, align 8, !dbg !559
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !566, metadata !DIExpression()), !dbg !559
  store i64 0, ptr %len.dbg.spill1, align 8, !dbg !568
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill1, metadata !574, metadata !DIExpression()), !dbg !568
  store i64 0, ptr %metadata.dbg.spill, align 8, !dbg !576
  call void @llvm.dbg.declare(metadata ptr %metadata.dbg.spill, metadata !584, metadata !DIExpression()), !dbg !576
  store ptr @__rust_no_alloc_shim_is_unstable, ptr %src.dbg.spill, align 8, !dbg !586
  call void @llvm.dbg.declare(metadata ptr %src.dbg.spill, metadata !591, metadata !DIExpression()), !dbg !586
  call void @llvm.dbg.declare(metadata ptr %err.dbg.spill, metadata !599, metadata !DIExpression()), !dbg !637
  call void @llvm.dbg.declare(metadata ptr %e.dbg.spill, metadata !639, metadata !DIExpression()), !dbg !667
  call void @llvm.dbg.declare(metadata ptr %residual.dbg.spill2, metadata !669, metadata !DIExpression()), !dbg !691
  call void @llvm.dbg.declare(metadata ptr %e.dbg.spill3, metadata !687, metadata !DIExpression()), !dbg !693
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !694, metadata !DIExpression()), !dbg !703
  store ptr %self, ptr %self.dbg.spill, align 8, !dbg !703
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !527, metadata !DIExpression()), !dbg !705
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0, !dbg !703
  store i64 %layout.0, ptr %1, align 8, !dbg !703
  %2 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1, !dbg !703
  store i64 %layout.1, ptr %2, align 8, !dbg !703
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !528, metadata !DIExpression()), !dbg !706
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !703
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !707, metadata !DIExpression()), !dbg !715
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill4, align 8, !dbg !703
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill4, metadata !717, metadata !DIExpression()), !dbg !723
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill5, align 8, !dbg !703
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill5, metadata !725, metadata !DIExpression()), !dbg !729
  %3 = zext i1 %zeroed to i8, !dbg !703
  store i8 %3, ptr %zeroed.dbg.spill, align 1, !dbg !703
  call void @llvm.dbg.declare(metadata ptr %zeroed.dbg.spill, metadata !529, metadata !DIExpression()), !dbg !731
  call void @llvm.dbg.declare(metadata ptr %data, metadata !565, metadata !DIExpression()), !dbg !732
  call void @llvm.dbg.declare(metadata ptr %data, metadata !733, metadata !DIExpression()), !dbg !736
  call void @llvm.dbg.declare(metadata ptr %raw_ptr, metadata !532, metadata !DIExpression()), !dbg !738
  call void @llvm.dbg.declare(metadata ptr %self6, metadata !664, metadata !DIExpression()), !dbg !739
  call void @llvm.dbg.declare(metadata ptr %self7, metadata !634, metadata !DIExpression()), !dbg !740
  store i64 %layout.1, ptr %size.dbg.spill, align 8, !dbg !741
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !530, metadata !DIExpression()), !dbg !742
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !743, metadata !DIExpression()), !dbg !747
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !749, metadata !DIExpression()), !dbg !753
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !755, metadata !DIExpression()), !dbg !759
  %4 = icmp eq i64 %layout.1, 0, !dbg !761
  br i1 %4, label %bb2, label %bb1, !dbg !761

bb2:                                              ; preds = %start
  store i64 %layout.0, ptr %self.dbg.spill8, align 8, !dbg !762
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !763, metadata !DIExpression()), !dbg !769
  store i64 %layout.0, ptr %_18, align 8, !dbg !771
  %_19 = load i64, ptr %_18, align 8, !dbg !771, !range !458, !noundef !23
  %_20 = icmp uge i64 %_19, 1, !dbg !771
  %_21 = icmp ule i64 %_19, -9223372036854775808, !dbg !771
  %_22 = and i1 %_20, %_21, !dbg !771
  call void @llvm.assume(i1 %_22), !dbg !771
  store i64 %_19, ptr %addr.dbg.spill, align 8, !dbg !771
  call void @llvm.dbg.declare(metadata ptr %addr.dbg.spill, metadata !772, metadata !DIExpression()), !dbg !777
  %ptr = inttoptr i64 %_19 to ptr, !dbg !779
  store ptr %ptr, ptr %ptr.dbg.spill, align 8, !dbg !779
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !780, metadata !DIExpression()), !dbg !783
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !785, metadata !DIExpression()), !dbg !789
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !792, metadata !DIExpression()), !dbg !795
  store ptr %ptr, ptr %data, align 8, !dbg !797
  %_27 = load ptr, ptr %data, align 8, !dbg !798, !noundef !23
  store ptr %_27, ptr %data.dbg.spill, align 8, !dbg !798
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !573, metadata !DIExpression()), !dbg !799
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !800, metadata !DIExpression()), !dbg !803
  store ptr %_27, ptr %data_address.dbg.spill, align 8, !dbg !805
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill, metadata !583, metadata !DIExpression()), !dbg !806
  store ptr %_27, ptr %_30, align 8, !dbg !807
  %5 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 1, !dbg !807
  store i64 0, ptr %5, align 8, !dbg !807
  %6 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 0, !dbg !808
  %7 = load ptr, ptr %6, align 8, !dbg !808, !noundef !23
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 1, !dbg !808
  %9 = load i64, ptr %8, align 8, !dbg !808, !noundef !23
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 0, !dbg !808
  store ptr %7, ptr %10, align 8, !dbg !808
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 1, !dbg !808
  store i64 %9, ptr %11, align 8, !dbg !808
  %12 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 0, !dbg !808
  %ptr.0 = load ptr, ptr %12, align 8, !dbg !808, !noundef !23
  %13 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 1, !dbg !808
  %ptr.1 = load i64, ptr %13, align 8, !dbg !808, !noundef !23
  %14 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill9, i32 0, i32 0, !dbg !808
  store ptr %ptr.0, ptr %14, align 8, !dbg !808
  %15 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill9, i32 0, i32 1, !dbg !808
  store i64 %ptr.1, ptr %15, align 8, !dbg !808
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !809, metadata !DIExpression()), !dbg !815
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !817, metadata !DIExpression()), !dbg !823
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !826, metadata !DIExpression()), !dbg !831
  %16 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 0, !dbg !833
  store ptr %ptr.0, ptr %16, align 8, !dbg !833
  %17 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 1, !dbg !833
  store i64 %ptr.1, ptr %17, align 8, !dbg !833
  %18 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 0, !dbg !834
  %19 = load ptr, ptr %18, align 8, !dbg !834, !nonnull !23, !noundef !23
  %20 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 1, !dbg !834
  %21 = load i64, ptr %20, align 8, !dbg !834, !noundef !23
  %22 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !834
  store ptr %19, ptr %22, align 8, !dbg !834
  %23 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !834
  store i64 %21, ptr %23, align 8, !dbg !834
  br label %bb10, !dbg !835

bb1:                                              ; preds = %start
  br i1 %zeroed, label %bb3, label %bb4, !dbg !836

bb10:                                             ; preds = %bb9, %bb7, %bb2
  %24 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !837
  %25 = load ptr, ptr %24, align 8, !dbg !837, !noundef !23
  %26 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !837
  %27 = load i64, ptr %26, align 8, !dbg !837
  %28 = insertvalue { ptr, i64 } poison, ptr %25, 0, !dbg !837
  %29 = insertvalue { ptr, i64 } %28, i64 %27, 1, !dbg !837
  ret { ptr, i64 } %29, !dbg !837

bb4:                                              ; preds = %bb1
  store i64 %layout.1, ptr %layout.dbg.spill10, align 8, !dbg !838
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill10, metadata !597, metadata !DIExpression()), !dbg !839
  store ptr %layout.dbg.spill10, ptr %self.ref0.dbg.spill11, align 8, !dbg !838
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill11, metadata !840, metadata !DIExpression()), !dbg !843
  store ptr %layout.dbg.spill10, ptr %self.ref0.dbg.spill12, align 8, !dbg !838
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill12, metadata !845, metadata !DIExpression()), !dbg !848
  store i64 %layout.0, ptr %layout.dbg.spill13, align 8, !dbg !838
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill13, metadata !597, metadata !DIExpression()), !dbg !839
  store ptr %layout.dbg.spill13, ptr %self.ref0.dbg.spill14, align 8, !dbg !838
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill14, metadata !840, metadata !DIExpression()), !dbg !843
  store ptr %layout.dbg.spill13, ptr %self.ref0.dbg.spill15, align 8, !dbg !838
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill15, metadata !845, metadata !DIExpression()), !dbg !848
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill13, metadata !850, metadata !DIExpression()), !dbg !853
  %30 = load volatile i8, ptr @__rust_no_alloc_shim_is_unstable, align 1, !dbg !855
  store i8 %30, ptr %0, align 1, !dbg !855
  %_40 = load i8, ptr %0, align 1, !dbg !855, !noundef !23
  store i64 %layout.0, ptr %_44, align 8, !dbg !856
  %_45 = load i64, ptr %_44, align 8, !dbg !856, !range !458, !noundef !23
  %_46 = icmp uge i64 %_45, 1, !dbg !856
  %_47 = icmp ule i64 %_45, -9223372036854775808, !dbg !856
  %_48 = and i1 %_46, %_47, !dbg !856
  call void @llvm.assume(i1 %_48), !dbg !856
  %31 = call ptr @__rust_alloc(i64 %layout.1, i64 %_45) #15, !dbg !857
  store ptr %31, ptr %raw_ptr, align 8, !dbg !857
  br label %bb5, !dbg !858

bb3:                                              ; preds = %bb1
  store i64 %layout.1, ptr %layout.dbg.spill16, align 8, !dbg !859
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill16, metadata !860, metadata !DIExpression()), !dbg !863
  store ptr %layout.dbg.spill16, ptr %self.ref0.dbg.spill17, align 8, !dbg !859
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill17, metadata !865, metadata !DIExpression()), !dbg !868
  store ptr %layout.dbg.spill16, ptr %self.ref0.dbg.spill18, align 8, !dbg !859
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill18, metadata !870, metadata !DIExpression()), !dbg !873
  store i64 %layout.0, ptr %layout.dbg.spill19, align 8, !dbg !859
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill19, metadata !860, metadata !DIExpression()), !dbg !863
  store ptr %layout.dbg.spill19, ptr %self.ref0.dbg.spill20, align 8, !dbg !859
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill20, metadata !865, metadata !DIExpression()), !dbg !868
  store ptr %layout.dbg.spill19, ptr %self.ref0.dbg.spill21, align 8, !dbg !859
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill21, metadata !870, metadata !DIExpression()), !dbg !873
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill19, metadata !875, metadata !DIExpression()), !dbg !878
  store i64 %layout.0, ptr %_35, align 8, !dbg !880
  %_36 = load i64, ptr %_35, align 8, !dbg !880, !range !458, !noundef !23
  %_37 = icmp uge i64 %_36, 1, !dbg !880
  %_38 = icmp ule i64 %_36, -9223372036854775808, !dbg !880
  %_39 = and i1 %_37, %_38, !dbg !880
  call void @llvm.assume(i1 %_39), !dbg !880
  %32 = call ptr @__rust_alloc_zeroed(i64 %layout.1, i64 %_36) #15, !dbg !881
  store ptr %32, ptr %raw_ptr, align 8, !dbg !881
  br label %bb5, !dbg !858

bb5:                                              ; preds = %bb3, %bb4
  %ptr22 = load ptr, ptr %raw_ptr, align 8, !dbg !882, !noundef !23
  store ptr %ptr22, ptr %ptr.dbg.spill23, align 8, !dbg !882
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !883, metadata !DIExpression()), !dbg !889
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !890, metadata !DIExpression()), !dbg !893
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !895, metadata !DIExpression()), !dbg !898
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !900, metadata !DIExpression()), !dbg !903
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !905, metadata !DIExpression()), !dbg !908
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !910, metadata !DIExpression()), !dbg !913
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !915, metadata !DIExpression()), !dbg !919
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !922, metadata !DIExpression()), !dbg !925
  %_52 = ptrtoint ptr %ptr22 to i64, !dbg !927
  %_50 = icmp eq i64 %_52, 0, !dbg !928
  %_49 = xor i1 %_50, true, !dbg !929
  br i1 %_49, label %bb14, label %bb15, !dbg !929

bb15:                                             ; preds = %bb5
  store ptr null, ptr %self7, align 8, !dbg !930
  br label %bb16, !dbg !931

bb14:                                             ; preds = %bb5
  store ptr %ptr22, ptr %_51, align 8, !dbg !932
  %33 = load ptr, ptr %_51, align 8, !dbg !933, !nonnull !23, !noundef !23
  store ptr %33, ptr %self7, align 8, !dbg !933
  br label %bb16, !dbg !931

bb16:                                             ; preds = %bb14, %bb15
  %34 = load ptr, ptr %self7, align 8, !dbg !934, !noundef !23
  %35 = ptrtoint ptr %34 to i64, !dbg !934
  %36 = icmp eq i64 %35, 0, !dbg !934
  %_56 = select i1 %36, i64 0, i64 1, !dbg !934
  %37 = icmp eq i64 %_56, 0, !dbg !935
  br i1 %37, label %bb17, label %bb18, !dbg !935

bb17:                                             ; preds = %bb16
  store ptr null, ptr %self6, align 8, !dbg !936
  br label %bb19, !dbg !937

bb18:                                             ; preds = %bb16
  %v = load ptr, ptr %self7, align 8, !dbg !938, !nonnull !23, !noundef !23
  store ptr %v, ptr %v.dbg.spill, align 8, !dbg !938
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill, metadata !635, metadata !DIExpression()), !dbg !939
  store ptr %v, ptr %self6, align 8, !dbg !940
  br label %bb19, !dbg !941

bb19:                                             ; preds = %bb18, %bb17
  %38 = load ptr, ptr %self6, align 8, !dbg !942, !noundef !23
  %39 = ptrtoint ptr %38 to i64, !dbg !942
  %40 = icmp eq i64 %39, 0, !dbg !942
  %_58 = select i1 %40, i64 1, i64 0, !dbg !942
  %41 = icmp eq i64 %_58, 0, !dbg !943
  br i1 %41, label %bb21, label %bb20, !dbg !943

bb21:                                             ; preds = %bb19
  %v24 = load ptr, ptr %self6, align 8, !dbg !944, !nonnull !23, !noundef !23
  store ptr %v24, ptr %v.dbg.spill25, align 8, !dbg !944
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill25, metadata !665, metadata !DIExpression()), !dbg !945
  store ptr %v24, ptr %_8, align 8, !dbg !946
  br label %bb6, !dbg !947

bb20:                                             ; preds = %bb19
  store ptr null, ptr %_8, align 8, !dbg !948
  br label %bb6, !dbg !949

bb6:                                              ; preds = %bb20, %bb21
  %42 = load ptr, ptr %_8, align 8, !dbg !668, !noundef !23
  %43 = ptrtoint ptr %42 to i64, !dbg !668
  %44 = icmp eq i64 %43, 0, !dbg !668
  %_12 = select i1 %44, i64 1, i64 0, !dbg !668
  %45 = icmp eq i64 %_12, 0, !dbg !668
  br i1 %45, label %bb7, label %bb9, !dbg !668

bb7:                                              ; preds = %bb6
  %ptr26 = load ptr, ptr %_8, align 8, !dbg !668, !nonnull !23, !noundef !23
  store ptr %ptr26, ptr %ptr.dbg.spill27, align 8, !dbg !668
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !534, metadata !DIExpression()), !dbg !950
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !556, metadata !DIExpression()), !dbg !951
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !746, metadata !DIExpression()), !dbg !952
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !953, metadata !DIExpression()), !dbg !956
  store ptr %ptr26, ptr %data.dbg.spill28, align 8, !dbg !958
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill28, metadata !752, metadata !DIExpression()), !dbg !959
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill28, metadata !960, metadata !DIExpression()), !dbg !963
  store ptr %ptr26, ptr %data_address.dbg.spill29, align 8, !dbg !965
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill29, metadata !758, metadata !DIExpression()), !dbg !966
  store ptr %ptr26, ptr %_65, align 8, !dbg !967
  %46 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 1, !dbg !967
  store i64 %layout.1, ptr %46, align 8, !dbg !967
  %47 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 0, !dbg !968
  %48 = load ptr, ptr %47, align 8, !dbg !968, !noundef !23
  %49 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 1, !dbg !968
  %50 = load i64, ptr %49, align 8, !dbg !968, !noundef !23
  %51 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 0, !dbg !968
  store ptr %48, ptr %51, align 8, !dbg !968
  %52 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 1, !dbg !968
  store i64 %50, ptr %52, align 8, !dbg !968
  %53 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 0, !dbg !968
  %ptr.030 = load ptr, ptr %53, align 8, !dbg !968, !noundef !23
  %54 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 1, !dbg !968
  %ptr.131 = load i64, ptr %54, align 8, !dbg !968, !noundef !23
  %55 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill32, i32 0, i32 0, !dbg !968
  store ptr %ptr.030, ptr %55, align 8, !dbg !968
  %56 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill32, i32 0, i32 1, !dbg !968
  store i64 %ptr.131, ptr %56, align 8, !dbg !968
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !969, metadata !DIExpression()), !dbg !972
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !974, metadata !DIExpression()), !dbg !978
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !981, metadata !DIExpression()), !dbg !984
  %57 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !986
  store ptr %ptr.030, ptr %57, align 8, !dbg !986
  %58 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !986
  store i64 %ptr.131, ptr %58, align 8, !dbg !986
  %59 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !987
  %60 = load ptr, ptr %59, align 8, !dbg !987, !nonnull !23, !noundef !23
  %61 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !987
  %62 = load i64, ptr %61, align 8, !dbg !987, !noundef !23
  %63 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !987
  store ptr %60, ptr %63, align 8, !dbg !987
  %64 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !987
  store i64 %62, ptr %64, align 8, !dbg !987
  br label %bb10, !dbg !988

bb9:                                              ; preds = %bb6
  store ptr null, ptr %_0, align 8, !dbg !989
  br label %bb10, !dbg !837

bb8:                                              ; No predecessors!
  unreachable, !dbg !668
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal align 1 ptr @"_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17hb35c69ff25c416cdE"(ptr %raw) unnamed_addr #2 !dbg !990 {
start:
  %raw.dbg.spill = alloca ptr, align 8
  %_3 = alloca ptr, align 8
  %_2 = alloca ptr, align 8
  %_0 = alloca ptr, align 8
  %alloc.dbg.spill = alloca %"alloc::alloc::Global", align 1
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !1001, metadata !DIExpression()), !dbg !1010
  store ptr %raw, ptr %raw.dbg.spill, align 8, !dbg !1010
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !998, metadata !DIExpression()), !dbg !1012
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !1007, metadata !DIExpression()), !dbg !1013
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !1014, metadata !DIExpression()), !dbg !1032
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !1034, metadata !DIExpression()), !dbg !1040
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !1042, metadata !DIExpression()), !dbg !1048
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !1051, metadata !DIExpression()), !dbg !1056
  store ptr %raw, ptr %_3, align 8, !dbg !1058
  %0 = load ptr, ptr %_3, align 8, !dbg !1059, !nonnull !23, !noundef !23
  store ptr %0, ptr %_2, align 8, !dbg !1059
  %1 = load ptr, ptr %_2, align 8, !dbg !1060, !nonnull !23, !noundef !23
  store ptr %1, ptr %_0, align 8, !dbg !1060
  %2 = load ptr, ptr %_0, align 8, !dbg !1061, !nonnull !23, !align !1062, !noundef !23
  ret ptr %2, !dbg !1061
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @"_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17h7e249040d002d7acE"(ptr align 1 %b) unnamed_addr #2 !dbg !1063 {
start:
  %reference.dbg.spill = alloca ptr, align 8
  %self.dbg.spill2 = alloca ptr, align 8
  %leaked.dbg.spill = alloca %"core::marker::PhantomData<[u8; 16]>", align 1
  %self.dbg.spill = alloca %"core::marker::PhantomData<[u8; 16]>", align 1
  %self.ref0.dbg.spill = alloca ptr, align 8
  %alloc.dbg.spill = alloca %"alloc::alloc::Global", align 1
  %src.ref0.dbg.spill = alloca ptr, align 8
  %b.dbg.spill = alloca ptr, align 8
  %leaked = alloca ptr, align 8
  %self = alloca ptr, align 8
  %_2 = alloca ptr, align 8
  store ptr %b, ptr %b.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1067, metadata !DIExpression()), !dbg !1068
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1069, metadata !DIExpression()), !dbg !1081
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1083, metadata !DIExpression()), !dbg !1094
  store ptr %b.dbg.spill, ptr %src.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %src.ref0.dbg.spill, metadata !1096, metadata !DIExpression()), !dbg !1105
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1107, metadata !DIExpression()), !dbg !1113
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1115, metadata !DIExpression()), !dbg !1126
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !1080, metadata !DIExpression()), !dbg !1128
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !1092, metadata !DIExpression()), !dbg !1129
  store ptr %self, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1130, metadata !DIExpression()), !dbg !1139
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1140, metadata !DIExpression()), !dbg !1146
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1078, metadata !DIExpression()), !dbg !1148
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1149, metadata !DIExpression()), !dbg !1155
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1164, metadata !DIExpression()), !dbg !1167
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1169, metadata !DIExpression()), !dbg !1175
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !1078, metadata !DIExpression()), !dbg !1148
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !1164, metadata !DIExpression()), !dbg !1167
  store ptr %b, ptr %self, align 8, !dbg !1177
  %self1 = load ptr, ptr %self, align 8, !dbg !1127, !nonnull !23, !noundef !23
  store ptr %self1, ptr %self.dbg.spill2, align 8, !dbg !1127
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1140, metadata !DIExpression()), !dbg !1146
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1178, metadata !DIExpression()), !dbg !1181
  store ptr %self1, ptr %reference.dbg.spill, align 8, !dbg !1183
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !1162, metadata !DIExpression()), !dbg !1184
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !1185, metadata !DIExpression()), !dbg !1191
  store ptr %self1, ptr %leaked, align 8, !dbg !1193
  %_13 = load ptr, ptr %leaked, align 8, !dbg !1194, !noundef !23
  store ptr %_13, ptr %_2, align 8, !dbg !1195
  %_0 = load ptr, ptr %_2, align 8, !dbg !1082, !noundef !23
  ret ptr %_0, !dbg !1196
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h5d7ee61c5473cae6E"(ptr align 1 %self, ptr %ptr, i64 %layout.0, i64 %layout.1) unnamed_addr #2 !dbg !1197 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1201, metadata !DIExpression()), !dbg !1204
  store ptr %ptr, ptr %ptr.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1202, metadata !DIExpression()), !dbg !1205
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1206, metadata !DIExpression()), !dbg !1209
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0
  store i64 %layout.0, ptr %0, align 8
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1
  store i64 %layout.1, ptr %1, align 8
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !1203, metadata !DIExpression()), !dbg !1211
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1212, metadata !DIExpression()), !dbg !1215
  %2 = icmp eq i64 %layout.1, 0, !dbg !1217
  br i1 %2, label %bb2, label %bb1, !dbg !1217

bb2:                                              ; preds = %start
  br label %bb3, !dbg !1218

bb1:                                              ; preds = %start
  store ptr %ptr, ptr %ptr.dbg.spill1, align 8, !dbg !1219
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill1, metadata !1220, metadata !DIExpression()), !dbg !1226
  store i64 %layout.1, ptr %layout.dbg.spill2, align 8, !dbg !1228
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill2, metadata !1225, metadata !DIExpression()), !dbg !1229
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill3, align 8, !dbg !1228
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill3, metadata !1230, metadata !DIExpression()), !dbg !1233
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill4, align 8, !dbg !1228
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill4, metadata !1235, metadata !DIExpression()), !dbg !1238
  store i64 %layout.0, ptr %layout.dbg.spill5, align 8, !dbg !1228
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !1225, metadata !DIExpression()), !dbg !1229
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill6, align 8, !dbg !1228
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill6, metadata !1230, metadata !DIExpression()), !dbg !1233
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill7, align 8, !dbg !1228
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill7, metadata !1235, metadata !DIExpression()), !dbg !1238
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !1240, metadata !DIExpression()), !dbg !1243
  store i64 %layout.0, ptr %_8, align 8, !dbg !1245
  %_9 = load i64, ptr %_8, align 8, !dbg !1245, !range !458, !noundef !23
  %_10 = icmp uge i64 %_9, 1, !dbg !1245
  %_11 = icmp ule i64 %_9, -9223372036854775808, !dbg !1245
  %_12 = and i1 %_10, %_11, !dbg !1245
  call void @llvm.assume(i1 %_12), !dbg !1245
  call void @__rust_dealloc(ptr %ptr, i64 %layout.1, i64 %_9) #15, !dbg !1246
  br label %bb3, !dbg !1218

bb3:                                              ; preds = %bb1, %bb2
  ret void, !dbg !1247
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h5f4f15dc047d1485E"(ptr align 8 %self) unnamed_addr #2 !dbg !1248 {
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
  %ptr.dbg.spill = alloca %"core::marker::PhantomData<[u8; 16]>", align 1
  %unique.dbg.spill = alloca %"core::marker::PhantomData<u8>", align 1
  %self.dbg.spill2 = alloca %"core::marker::PhantomData<u8>", align 1
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  %unique = alloca ptr, align 8
  %self1 = alloca ptr, align 8
  %_8 = alloca ptr, align 8
  %layout = alloca { i64, i64 }, align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1254, metadata !DIExpression()), !dbg !1259
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !1257, metadata !DIExpression()), !dbg !1260
  store ptr %layout, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1261, metadata !DIExpression()), !dbg !1264
  call void @llvm.dbg.declare(metadata ptr %self1, metadata !1266, metadata !DIExpression()), !dbg !1269
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1285, metadata !DIExpression()), !dbg !1291
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1293, metadata !DIExpression()), !dbg !1299
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1301, metadata !DIExpression()), !dbg !1304
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1293, metadata !DIExpression()), !dbg !1299
  call void @llvm.dbg.declare(metadata ptr %unique.dbg.spill, metadata !1285, metadata !DIExpression()), !dbg !1291
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1255, metadata !DIExpression()), !dbg !1306
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1307, metadata !DIExpression()), !dbg !1310
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1283, metadata !DIExpression()), !dbg !1312
  %ptr = load ptr, ptr %self, align 8, !dbg !1313, !nonnull !23, !noundef !23
  store ptr %ptr, ptr %ptr.dbg.spill3, align 8, !dbg !1313
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1255, metadata !DIExpression()), !dbg !1306
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1307, metadata !DIExpression()), !dbg !1310
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1314, metadata !DIExpression()), !dbg !1317
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1283, metadata !DIExpression()), !dbg !1312
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1319, metadata !DIExpression()), !dbg !1325
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1327, metadata !DIExpression()), !dbg !1330
  store ptr %ptr, ptr %t.dbg.spill, align 8, !dbg !1332
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1333, metadata !DIExpression()), !dbg !1342
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1344, metadata !DIExpression()), !dbg !1349
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1351, metadata !DIExpression()), !dbg !1354
  store i64 16, ptr %1, align 8, !dbg !1356
  %_10 = load i64, ptr %1, align 8, !dbg !1356, !noundef !23
  store i64 1, ptr %0, align 8, !dbg !1357
  %_11 = load i64, ptr %0, align 8, !dbg !1357, !noundef !23
  store i64 %_10, ptr %size.dbg.spill, align 8, !dbg !1358
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1339, metadata !DIExpression()), !dbg !1359
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1360, metadata !DIExpression()), !dbg !1364
  store i64 %_11, ptr %align.dbg.spill, align 8, !dbg !1358
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1341, metadata !DIExpression()), !dbg !1366
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1363, metadata !DIExpression()), !dbg !1367
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1368, metadata !DIExpression()), !dbg !1371
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1373, metadata !DIExpression()), !dbg !1377
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1380, metadata !DIExpression()), !dbg !1384
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1386, metadata !DIExpression()), !dbg !1390
  %2 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1392
  store i64 %_10, ptr %2, align 8, !dbg !1392
  store i64 %_11, ptr %layout, align 8, !dbg !1392
  %3 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1393
  %_5 = load i64, ptr %3, align 8, !dbg !1393, !noundef !23
  %4 = icmp eq i64 %_5, 0, !dbg !1394
  br i1 %4, label %bb3, label %bb1, !dbg !1394

bb3:                                              ; preds = %start
  br label %bb4, !dbg !1395

bb1:                                              ; preds = %start
  store ptr %ptr, ptr %ptr.dbg.spill4, align 8, !dbg !1396
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1397, metadata !DIExpression()), !dbg !1400
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1402, metadata !DIExpression()), !dbg !1406
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1409, metadata !DIExpression()), !dbg !1412
  store ptr %ptr, ptr %self1, align 8, !dbg !1414
  %_22 = load ptr, ptr %self1, align 8, !dbg !1415, !noundef !23
  store ptr %_22, ptr %ptr.dbg.spill5, align 8, !dbg !1415
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1416, metadata !DIExpression()), !dbg !1422
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1424, metadata !DIExpression()), !dbg !1427
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1429, metadata !DIExpression()), !dbg !1433
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1436, metadata !DIExpression()), !dbg !1439
  store ptr %_22, ptr %unique, align 8, !dbg !1441
  %_27 = load ptr, ptr %unique, align 8, !dbg !1442, !noundef !23
  store ptr %_27, ptr %ptr.dbg.spill6, align 8, !dbg !1442
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1443, metadata !DIExpression()), !dbg !1446
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1448, metadata !DIExpression()), !dbg !1452
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1455, metadata !DIExpression()), !dbg !1458
  store ptr %_27, ptr %_8, align 8, !dbg !1460
  %5 = load ptr, ptr %_8, align 8, !dbg !1461, !nonnull !23, !noundef !23
  %6 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !1461
  %7 = load i64, ptr %6, align 8, !dbg !1461, !range !458, !noundef !23
  %8 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1461
  %9 = load i64, ptr %8, align 8, !dbg !1461, !noundef !23
  call void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h5d7ee61c5473cae6E"(ptr align 1 %self, ptr %5, i64 %7, i64 %9), !dbg !1461
  br label %bb4, !dbg !1395

bb4:                                              ; preds = %bb1, %bb3
  ret void, !dbg !1462
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN36b20k_rust_box_realloc_mismatch_scope4main17h54f806c97e8b9f55E() unnamed_addr #1 personality ptr @rust_eh_personality !dbg !1463 {
start:
  %0 = alloca { ptr, i32 }, align 8, !dbg !1471
  %self.dbg.spill.i = alloca ptr, align 8
  %q.dbg.spill = alloca ptr, align 8
  %p.dbg.spill = alloca ptr, align 8
  %_3 = alloca [16 x i8], align 1
  %1 = getelementptr inbounds [16 x i8], ptr %_3, i64 0, i64 0, !dbg !1479
  call void @llvm.memset.p0.i64(ptr align 1 %1, i8 0, i64 16, i1 false), !dbg !1479
  call void @llvm.dbg.declare(metadata ptr %_3, metadata !1477, metadata !DIExpression()), !dbg !1471
  %_4.i = invoke ptr @_ZN5alloc5alloc15exchange_malloc17h7f1ada06ba3888b9E(i64 16, i64 1)
          to label %"_ZN5alloc5boxed12Box$LT$T$GT$3new17ha83251b6877f1911E.exit" unwind label %cleanup.i, !dbg !1480

cleanup.i:                                        ; preds = %start
  %2 = landingpad { ptr, i32 }
          cleanup
  %3 = extractvalue { ptr, i32 } %2, 0
  %4 = extractvalue { ptr, i32 } %2, 1
  store ptr %3, ptr %0, align 8
  %5 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1
  store i32 %4, ptr %5, align 8
  %6 = load ptr, ptr %0, align 8, !dbg !1481, !noundef !23
  %7 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !1481
  %8 = load i32, ptr %7, align 8, !dbg !1481, !noundef !23
  %9 = insertvalue { ptr, i32 } poison, ptr %6, 0, !dbg !1481
  %10 = insertvalue { ptr, i32 } %9, i32 %8, 1, !dbg !1481
  resume { ptr, i32 } %10, !dbg !1481

"_ZN5alloc5boxed12Box$LT$T$GT$3new17ha83251b6877f1911E.exit": ; preds = %start
  %11 = load <16 x i8>, ptr %_3, align 1, !dbg !1482
  store <16 x i8> %11, ptr %_4.i, align 1, !dbg !1482
  %p = call ptr @"_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17h7e249040d002d7acE"(ptr align 1 %_4.i), !dbg !1483
  store ptr %p, ptr %p.dbg.spill, align 8, !dbg !1483
  call void @llvm.dbg.declare(metadata ptr %p.dbg.spill, metadata !1467, metadata !DIExpression()), !dbg !1484
  store ptr %p, ptr %self.dbg.spill.i, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill.i, metadata !1485, metadata !DIExpression()), !dbg !1492
  %q = call ptr @realloc(ptr %p, i64 64), !dbg !1494
  store ptr %q, ptr %q.dbg.spill, align 8, !dbg !1494
  call void @llvm.dbg.declare(metadata ptr %q.dbg.spill, metadata !1469, metadata !DIExpression()), !dbg !1495
  %_7 = call zeroext i1 @"_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h766aeeba38702995E"(ptr %q), !dbg !1496
  br i1 %_7, label %bb6, label %bb8, !dbg !1496

bb8:                                              ; preds = %"_ZN5alloc5boxed12Box$LT$T$GT$3new17ha83251b6877f1911E.exit"
  call void @free(ptr %q), !dbg !1497
  br label %bb9, !dbg !1497

bb6:                                              ; preds = %"_ZN5alloc5boxed12Box$LT$T$GT$3new17ha83251b6877f1911E.exit"
  %_10 = call align 1 ptr @"_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17hb35c69ff25c416cdE"(ptr %p), !dbg !1498
  call void @_ZN4core3mem4drop17h996f9b25837b90f9E(ptr align 1 %_10), !dbg !1499
  br label %bb9, !dbg !1499

bb9:                                              ; preds = %bb6, %bb8
  ret void, !dbg !1500
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #3

; Function Attrs: nonlazybind uwtable
declare i64 @_ZN3std2rt19lang_start_internal17h7a7eedd630d50e0eE(ptr align 1, ptr align 8, i64, ptr, i8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #1

; Function Attrs: cold noinline noreturn nounwind nonlazybind uwtable
declare void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() unnamed_addr #4

; Function Attrs: cold noreturn nonlazybind uwtable
declare void @_ZN5alloc5alloc18handle_alloc_error17h2f9582cde13fb799E(i64, i64) unnamed_addr #5

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite)
declare void @llvm.assume(i1 noundef) #6

; Function Attrs: nounwind nonlazybind allockind("alloc,uninitialized,aligned") allocsize(0) uwtable
declare noalias ptr @__rust_alloc(i64, i64 allocalign) unnamed_addr #7

; Function Attrs: nounwind nonlazybind allockind("alloc,zeroed,aligned") allocsize(0) uwtable
declare noalias ptr @__rust_alloc_zeroed(i64, i64 allocalign) unnamed_addr #8

; Function Attrs: nounwind nonlazybind allockind("free") uwtable
declare void @__rust_dealloc(ptr allocptr, i64, i64) unnamed_addr #9

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #10

; Function Attrs: nonlazybind uwtable
declare ptr @realloc(ptr, i64) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare void @free(ptr) unnamed_addr #1

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #11 {
top:
  %2 = load volatile i8, ptr @__rustc_debug_gdb_scripts_section__, align 1
  %3 = sext i32 %0 to i64
  %4 = call i64 @_ZN3std2rt10lang_start17h0c7f58b9c4aaa180E(ptr @_ZN36b20k_rust_box_realloc_mismatch_scope4main17h54f806c97e8b9f55E, i64 %3, ptr %1, i8 0)
  %5 = trunc i64 %4 to i32
  ret i32 %5
}

attributes #0 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { cold noinline noreturn nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #5 = { cold noreturn nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #6 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite) }
attributes #7 = { nounwind nonlazybind allockind("alloc,uninitialized,aligned") allocsize(0) uwtable "alloc-family"="__rust_alloc" "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #8 = { nounwind nonlazybind allockind("alloc,zeroed,aligned") allocsize(0) uwtable "alloc-family"="__rust_alloc" "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #9 = { nounwind nonlazybind allockind("free") uwtable "alloc-family"="__rust_alloc" "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #10 = { nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #11 = { nonlazybind "target-cpu"="x86-64" }
attributes #12 = { noinline }
attributes #13 = { noinline noreturn nounwind }
attributes #14 = { noreturn }
attributes #15 = { nounwind }

!llvm.module.flags = !{!24, !25, !26, !27, !28}
!llvm.ident = !{!29}
!llvm.dbg.cu = !{!30}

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
!24 = !{i32 8, !"PIC Level", i32 2}
!25 = !{i32 7, !"PIE Level", i32 2}
!26 = !{i32 2, !"RtLibUseGOT", i32 1}
!27 = !{i32 2, !"Dwarf Version", i32 4}
!28 = !{i32 2, !"Debug Info Version", i32 3}
!29 = !{!"rustc version 1.73.0-nightly (0d95f9132 2023-07-26)"}
!30 = distinct !DICompileUnit(language: DW_LANG_Rust, file: !31, producer: "clang LLVM (rustc version 1.73.0-nightly (0d95f9132 2023-07-26))", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !32, globals: !109, splitDebugInlining: false)
!31 = !DIFile(filename: "src/main.rs/@/1snduyko7xcb4r3q", directory: "/tmp/project")
!32 = !{!33, !40}
!33 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "c_void", scope: !34, file: !2, baseType: !36, size: 8, align: 8, flags: DIFlagEnumClass, elements: !37)
!34 = !DINamespace(name: "ffi", scope: !35)
!35 = !DINamespace(name: "core", scope: null)
!36 = !DIBasicType(name: "u8", size: 8, encoding: DW_ATE_unsigned)
!37 = !{!38, !39}
!38 = !DIEnumerator(name: "__variant1", value: 0, isUnsigned: true)
!39 = !DIEnumerator(name: "__variant2", value: 1, isUnsigned: true)
!40 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "AlignmentEnum64", scope: !41, file: !2, baseType: !43, size: 64, align: 64, flags: DIFlagEnumClass, elements: !44)
!41 = !DINamespace(name: "alignment", scope: !42)
!42 = !DINamespace(name: "ptr", scope: !35)
!43 = !DIBasicType(name: "u64", size: 64, encoding: DW_ATE_unsigned)
!44 = !{!45, !46, !47, !48, !49, !50, !51, !52, !53, !54, !55, !56, !57, !58, !59, !60, !61, !62, !63, !64, !65, !66, !67, !68, !69, !70, !71, !72, !73, !74, !75, !76, !77, !78, !79, !80, !81, !82, !83, !84, !85, !86, !87, !88, !89, !90, !91, !92, !93, !94, !95, !96, !97, !98, !99, !100, !101, !102, !103, !104, !105, !106, !107, !108}
!45 = !DIEnumerator(name: "_Align1Shl0", value: 1, isUnsigned: true)
!46 = !DIEnumerator(name: "_Align1Shl1", value: 2, isUnsigned: true)
!47 = !DIEnumerator(name: "_Align1Shl2", value: 4, isUnsigned: true)
!48 = !DIEnumerator(name: "_Align1Shl3", value: 8, isUnsigned: true)
!49 = !DIEnumerator(name: "_Align1Shl4", value: 16, isUnsigned: true)
!50 = !DIEnumerator(name: "_Align1Shl5", value: 32, isUnsigned: true)
!51 = !DIEnumerator(name: "_Align1Shl6", value: 64, isUnsigned: true)
!52 = !DIEnumerator(name: "_Align1Shl7", value: 128, isUnsigned: true)
!53 = !DIEnumerator(name: "_Align1Shl8", value: 256, isUnsigned: true)
!54 = !DIEnumerator(name: "_Align1Shl9", value: 512, isUnsigned: true)
!55 = !DIEnumerator(name: "_Align1Shl10", value: 1024, isUnsigned: true)
!56 = !DIEnumerator(name: "_Align1Shl11", value: 2048, isUnsigned: true)
!57 = !DIEnumerator(name: "_Align1Shl12", value: 4096, isUnsigned: true)
!58 = !DIEnumerator(name: "_Align1Shl13", value: 8192, isUnsigned: true)
!59 = !DIEnumerator(name: "_Align1Shl14", value: 16384, isUnsigned: true)
!60 = !DIEnumerator(name: "_Align1Shl15", value: 32768, isUnsigned: true)
!61 = !DIEnumerator(name: "_Align1Shl16", value: 65536, isUnsigned: true)
!62 = !DIEnumerator(name: "_Align1Shl17", value: 131072, isUnsigned: true)
!63 = !DIEnumerator(name: "_Align1Shl18", value: 262144, isUnsigned: true)
!64 = !DIEnumerator(name: "_Align1Shl19", value: 524288, isUnsigned: true)
!65 = !DIEnumerator(name: "_Align1Shl20", value: 1048576, isUnsigned: true)
!66 = !DIEnumerator(name: "_Align1Shl21", value: 2097152, isUnsigned: true)
!67 = !DIEnumerator(name: "_Align1Shl22", value: 4194304, isUnsigned: true)
!68 = !DIEnumerator(name: "_Align1Shl23", value: 8388608, isUnsigned: true)
!69 = !DIEnumerator(name: "_Align1Shl24", value: 16777216, isUnsigned: true)
!70 = !DIEnumerator(name: "_Align1Shl25", value: 33554432, isUnsigned: true)
!71 = !DIEnumerator(name: "_Align1Shl26", value: 67108864, isUnsigned: true)
!72 = !DIEnumerator(name: "_Align1Shl27", value: 134217728, isUnsigned: true)
!73 = !DIEnumerator(name: "_Align1Shl28", value: 268435456, isUnsigned: true)
!74 = !DIEnumerator(name: "_Align1Shl29", value: 536870912, isUnsigned: true)
!75 = !DIEnumerator(name: "_Align1Shl30", value: 1073741824, isUnsigned: true)
!76 = !DIEnumerator(name: "_Align1Shl31", value: 2147483648, isUnsigned: true)
!77 = !DIEnumerator(name: "_Align1Shl32", value: 4294967296, isUnsigned: true)
!78 = !DIEnumerator(name: "_Align1Shl33", value: 8589934592, isUnsigned: true)
!79 = !DIEnumerator(name: "_Align1Shl34", value: 17179869184, isUnsigned: true)
!80 = !DIEnumerator(name: "_Align1Shl35", value: 34359738368, isUnsigned: true)
!81 = !DIEnumerator(name: "_Align1Shl36", value: 68719476736, isUnsigned: true)
!82 = !DIEnumerator(name: "_Align1Shl37", value: 137438953472, isUnsigned: true)
!83 = !DIEnumerator(name: "_Align1Shl38", value: 274877906944, isUnsigned: true)
!84 = !DIEnumerator(name: "_Align1Shl39", value: 549755813888, isUnsigned: true)
!85 = !DIEnumerator(name: "_Align1Shl40", value: 1099511627776, isUnsigned: true)
!86 = !DIEnumerator(name: "_Align1Shl41", value: 2199023255552, isUnsigned: true)
!87 = !DIEnumerator(name: "_Align1Shl42", value: 4398046511104, isUnsigned: true)
!88 = !DIEnumerator(name: "_Align1Shl43", value: 8796093022208, isUnsigned: true)
!89 = !DIEnumerator(name: "_Align1Shl44", value: 17592186044416, isUnsigned: true)
!90 = !DIEnumerator(name: "_Align1Shl45", value: 35184372088832, isUnsigned: true)
!91 = !DIEnumerator(name: "_Align1Shl46", value: 70368744177664, isUnsigned: true)
!92 = !DIEnumerator(name: "_Align1Shl47", value: 140737488355328, isUnsigned: true)
!93 = !DIEnumerator(name: "_Align1Shl48", value: 281474976710656, isUnsigned: true)
!94 = !DIEnumerator(name: "_Align1Shl49", value: 562949953421312, isUnsigned: true)
!95 = !DIEnumerator(name: "_Align1Shl50", value: 1125899906842624, isUnsigned: true)
!96 = !DIEnumerator(name: "_Align1Shl51", value: 2251799813685248, isUnsigned: true)
!97 = !DIEnumerator(name: "_Align1Shl52", value: 4503599627370496, isUnsigned: true)
!98 = !DIEnumerator(name: "_Align1Shl53", value: 9007199254740992, isUnsigned: true)
!99 = !DIEnumerator(name: "_Align1Shl54", value: 18014398509481984, isUnsigned: true)
!100 = !DIEnumerator(name: "_Align1Shl55", value: 36028797018963968, isUnsigned: true)
!101 = !DIEnumerator(name: "_Align1Shl56", value: 72057594037927936, isUnsigned: true)
!102 = !DIEnumerator(name: "_Align1Shl57", value: 144115188075855872, isUnsigned: true)
!103 = !DIEnumerator(name: "_Align1Shl58", value: 288230376151711744, isUnsigned: true)
!104 = !DIEnumerator(name: "_Align1Shl59", value: 576460752303423488, isUnsigned: true)
!105 = !DIEnumerator(name: "_Align1Shl60", value: 1152921504606846976, isUnsigned: true)
!106 = !DIEnumerator(name: "_Align1Shl61", value: 2305843009213693952, isUnsigned: true)
!107 = !DIEnumerator(name: "_Align1Shl62", value: 4611686018427387904, isUnsigned: true)
!108 = !DIEnumerator(name: "_Align1Shl63", value: 9223372036854775808, isUnsigned: true)
!109 = !{!0}
!110 = distinct !DISubprogram(name: "__rust_begin_short_backtrace<fn(), ()>", linkageName: "_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h0c54a028477dc4b1E", scope: !112, file: !111, line: 131, type: !114, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !120, retainedNodes: !116)
!111 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys_common/backtrace.rs", directory: "", checksumkind: CSK_MD5, checksum: "0553836ccb1e2c5bcd0b50f9a33399f2")
!112 = !DINamespace(name: "backtrace", scope: !113)
!113 = !DINamespace(name: "sys_common", scope: !17)
!114 = !DISubroutineType(types: !115)
!115 = !{null, !20}
!116 = !{!117, !118}
!117 = !DILocalVariable(name: "f", arg: 1, scope: !110, file: !111, line: 131, type: !20)
!118 = !DILocalVariable(name: "result", scope: !119, file: !111, line: 135, type: !7, align: 1)
!119 = distinct !DILexicalBlock(scope: !110, file: !111, line: 135, column: 5)
!120 = !{!121, !122}
!121 = !DITemplateTypeParameter(name: "F", type: !20)
!122 = !DITemplateTypeParameter(name: "T", type: !7)
!123 = !DILocalVariable(name: "dummy", scope: !124, file: !125, line: 292, type: !7, align: 1)
!124 = distinct !DISubprogram(name: "black_box<()>", linkageName: "_ZN4core4hint9black_box17hfe429e4ffd45b56dE", scope: !126, file: !125, line: 292, type: !127, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !130, retainedNodes: !129)
!125 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/hint.rs", directory: "", checksumkind: CSK_MD5, checksum: "abfb30215b829e2044a72c49db9551bc")
!126 = !DINamespace(name: "hint", scope: !35)
!127 = !DISubroutineType(types: !128)
!128 = !{null, !7}
!129 = !{!123}
!130 = !{!122}
!131 = !DILocation(line: 292, column: 27, scope: !124, inlinedAt: !132)
!132 = !DILocation(line: 138, column: 5, scope: !119)
!133 = !DILocation(line: 131, column: 43, scope: !110)
!134 = !DILocation(line: 135, column: 9, scope: !119)
!135 = !DILocation(line: 135, column: 18, scope: !110)
!136 = !DILocation(line: 293, column: 5, scope: !124, inlinedAt: !132)
!137 = !{i32 2072970}
!138 = !DILocation(line: 141, column: 2, scope: !110)
!139 = distinct !DISubprogram(name: "lang_start<()>", linkageName: "_ZN3std2rt10lang_start17h0c7f58b9c4aaa180E", scope: !16, file: !140, line: 159, type: !141, scopeLine: 159, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !130, retainedNodes: !146)
!140 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/rt.rs", directory: "", checksumkind: CSK_MD5, checksum: "cc84fb732e98226bd431c2a38372d049")
!141 = !DISubroutineType(types: !142)
!142 = !{!143, !20, !143, !144, !36}
!143 = !DIBasicType(name: "isize", size: 64, encoding: DW_ATE_signed)
!144 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const *const u8", baseType: !145, size: 64, align: 64, dwarfAddressSpace: 0)
!145 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const u8", baseType: !36, size: 64, align: 64, dwarfAddressSpace: 0)
!146 = !{!147, !148, !149, !150, !151}
!147 = !DILocalVariable(name: "main", arg: 1, scope: !139, file: !140, line: 160, type: !20)
!148 = !DILocalVariable(name: "argc", arg: 2, scope: !139, file: !140, line: 161, type: !143)
!149 = !DILocalVariable(name: "argv", arg: 3, scope: !139, file: !140, line: 162, type: !144)
!150 = !DILocalVariable(name: "sigpipe", arg: 4, scope: !139, file: !140, line: 163, type: !36)
!151 = !DILocalVariable(name: "v", scope: !152, file: !140, line: 165, type: !143, align: 8)
!152 = distinct !DILexicalBlock(scope: !139, file: !140, line: 165, column: 5)
!153 = !DILocation(line: 160, column: 5, scope: !139)
!154 = !DILocation(line: 161, column: 5, scope: !139)
!155 = !DILocation(line: 162, column: 5, scope: !139)
!156 = !DILocation(line: 163, column: 5, scope: !139)
!157 = !DILocation(line: 166, column: 10, scope: !139)
!158 = !DILocation(line: 165, column: 17, scope: !139)
!159 = !DILocation(line: 165, column: 12, scope: !139)
!160 = !DILocation(line: 165, column: 12, scope: !152)
!161 = !DILocation(line: 172, column: 2, scope: !139)
!162 = distinct !DISubprogram(name: "{closure#0}<()>", linkageName: "_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h9b77aa890fcc41c6E", scope: !15, file: !140, line: 166, type: !163, scopeLine: 166, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !130, retainedNodes: !167)
!163 = !DISubroutineType(types: !164)
!164 = !{!165, !166}
!165 = !DIBasicType(name: "i32", size: 32, encoding: DW_ATE_signed)
!166 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::rt::lang_start::{closure_env#0}<()>", baseType: !14, size: 64, align: 64, dwarfAddressSpace: 0)
!167 = !{!168}
!168 = !DILocalVariable(name: "main", scope: !162, file: !140, line: 160, type: !20, align: 8)
!169 = !DILocation(line: 160, column: 5, scope: !162)
!170 = !DILocation(line: 166, column: 77, scope: !162)
!171 = !DILocation(line: 166, column: 18, scope: !162)
!172 = !DILocalVariable(name: "self", arg: 1, scope: !173, file: !174, line: 1888, type: !175)
!173 = distinct !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217h67615d27ede92972E", scope: !175, file: !174, line: 1888, type: !186, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !188, retainedNodes: !189)
!174 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/process.rs", directory: "", checksumkind: CSK_MD5, checksum: "a3ab41e1c7072c6722e8fac9d4b59562")
!175 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ExitCode", scope: !176, file: !2, size: 8, align: 8, elements: !177, templateParams: !23, identifier: "8536e64df2e8277ae58e7b5ed6b0a094")
!176 = !DINamespace(name: "process", scope: !17)
!177 = !{!178}
!178 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !175, file: !2, baseType: !179, size: 8, align: 8)
!179 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ExitCode", scope: !180, file: !2, size: 8, align: 8, elements: !184, templateParams: !23, identifier: "66c6440b7a4854b9e0d43b251526d08f")
!180 = !DINamespace(name: "process_common", scope: !181)
!181 = !DINamespace(name: "process", scope: !182)
!182 = !DINamespace(name: "unix", scope: !183)
!183 = !DINamespace(name: "sys", scope: !17)
!184 = !{!185}
!185 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !179, file: !2, baseType: !36, size: 8, align: 8)
!186 = !DISubroutineType(types: !187)
!187 = !{!165, !175}
!188 = !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217h67615d27ede92972E", scope: !175, file: !174, line: 1888, type: !186, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!189 = !{!172}
!190 = !DILocation(line: 1888, column: 19, scope: !173, inlinedAt: !191)
!191 = !DILocation(line: 166, column: 92, scope: !162)
!192 = !DILocalVariable(name: "self", scope: !193, file: !194, line: 593, type: !200, align: 8)
!193 = distinct !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217h6b08400e29891febE", scope: !179, file: !194, line: 593, type: !195, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !198, retainedNodes: !199)
!194 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys/unix/process/process_common.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc99ea2d03ef7296b61bb7763bd7a561")
!195 = !DISubroutineType(types: !196)
!196 = !{!165, !197}
!197 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::sys::unix::process::process_common::ExitCode", baseType: !179, size: 64, align: 64, dwarfAddressSpace: 0)
!198 = !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217h6b08400e29891febE", scope: !179, file: !194, line: 593, type: !195, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!199 = !{!192}
!200 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::sys::unix::process::process_common::ExitCode", baseType: !179, size: 64, align: 64, dwarfAddressSpace: 0)
!201 = !DILocation(line: 593, column: 19, scope: !193, inlinedAt: !202)
!202 = !DILocation(line: 1889, column: 16, scope: !173, inlinedAt: !191)
!203 = !DILocation(line: 594, column: 9, scope: !193, inlinedAt: !202)
!204 = !DILocation(line: 166, column: 100, scope: !162)
!205 = distinct !DISubprogram(name: "drop<alloc::boxed::Box<[u8; 16], alloc::alloc::Global>>", linkageName: "_ZN4core3mem4drop17h996f9b25837b90f9E", scope: !207, file: !206, line: 987, type: !208, scopeLine: 987, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !216, retainedNodes: !214)
!206 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "649b5410b75659e664abe347c740dcc3")
!207 = !DINamespace(name: "mem", scope: !35)
!208 = !DISubroutineType(types: !209)
!209 = !{null, !210}
!210 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "alloc::boxed::Box<[u8; 16], alloc::alloc::Global>", baseType: !211, size: 64, align: 64, dwarfAddressSpace: 0)
!211 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 128, align: 8, elements: !212)
!212 = !{!213}
!213 = !DISubrange(count: 16, lowerBound: 0)
!214 = !{!215}
!215 = !DILocalVariable(name: "_x", arg: 1, scope: !205, file: !206, line: 987, type: !210)
!216 = !{!217}
!217 = !DITemplateTypeParameter(name: "T", type: !210)
!218 = !DILocation(line: 987, column: 16, scope: !205)
!219 = !DILocation(line: 987, column: 24, scope: !205)
!220 = !DILocation(line: 987, column: 25, scope: !205)
!221 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h23db264c38bdb6e4E", scope: !223, file: !222, line: 250, type: !226, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !232, retainedNodes: !229)
!222 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ops/function.rs", directory: "", checksumkind: CSK_MD5, checksum: "cfb73adf0f4bb6df3856d6eaf613e707")
!223 = !DINamespace(name: "FnOnce", scope: !224)
!224 = !DINamespace(name: "function", scope: !225)
!225 = !DINamespace(name: "ops", scope: !35)
!226 = !DISubroutineType(types: !227)
!227 = !{!165, !228}
!228 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::rt::lang_start::{closure_env#0}<()>", baseType: !14, size: 64, align: 64, dwarfAddressSpace: 0)
!229 = !{!230, !231}
!230 = !DILocalVariable(arg: 1, scope: !221, file: !222, line: 250, type: !228)
!231 = !DILocalVariable(arg: 2, scope: !221, file: !222, line: 250, type: !7)
!232 = !{!233, !234}
!233 = !DITemplateTypeParameter(name: "Self", type: !14)
!234 = !DITemplateTypeParameter(name: "Args", type: !7)
!235 = !DILocation(line: 250, column: 5, scope: !221)
!236 = distinct !DISubprogram(name: "call_once<fn(), ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17h28bc3625c0394324E", scope: !223, file: !222, line: 250, type: !114, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !240, retainedNodes: !237)
!237 = !{!238, !239}
!238 = !DILocalVariable(arg: 1, scope: !236, file: !222, line: 250, type: !20)
!239 = !DILocalVariable(arg: 2, scope: !236, file: !222, line: 250, type: !7)
!240 = !{!241, !234}
!241 = !DITemplateTypeParameter(name: "Self", type: !20)
!242 = !DILocation(line: 250, column: 5, scope: !236)
!243 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17hddca16f93c82f888E", scope: !223, file: !222, line: 250, type: !244, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !232, retainedNodes: !246)
!244 = !DISubroutineType(types: !245)
!245 = !{!165, !14}
!246 = !{!247, !248}
!247 = !DILocalVariable(arg: 1, scope: !243, file: !222, line: 250, type: !14)
!248 = !DILocalVariable(arg: 2, scope: !243, file: !222, line: 250, type: !7)
!249 = !DILocation(line: 250, column: 5, scope: !243)
!250 = distinct !DISubprogram(name: "drop_in_place<alloc::boxed::Box<[u8; 16], alloc::alloc::Global>>", linkageName: "_ZN4core3ptr70drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$16$u5d$$GT$$GT$17h98a77b632811e1f1E", scope: !42, file: !251, line: 497, type: !252, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !216, retainedNodes: !255)
!251 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "dfdd5a2e45dc68ca91fd8b633881a6d6")
!252 = !DISubroutineType(types: !253)
!253 = !{null, !254}
!254 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::boxed::Box<[u8; 16], alloc::alloc::Global>", baseType: !210, size: 64, align: 64, dwarfAddressSpace: 0)
!255 = !{!256}
!256 = !DILocalVariable(arg: 1, scope: !250, file: !251, line: 497, type: !254)
!257 = !DILocation(line: 497, column: 1, scope: !250)
!258 = distinct !DISubprogram(name: "is_null<core::ffi::c_void>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h766aeeba38702995E", scope: !260, file: !259, line: 34, type: !262, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !268, retainedNodes: !266)
!259 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mut_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "eda7c59918c57fd8d0dc6c8dafe7fdbe")
!260 = !DINamespace(name: "{impl#0}", scope: !261)
!261 = !DINamespace(name: "mut_ptr", scope: !42)
!262 = !DISubroutineType(types: !263)
!263 = !{!264, !265}
!264 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!265 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::ffi::c_void", baseType: !33, size: 64, align: 64, dwarfAddressSpace: 0)
!266 = !{!267}
!267 = !DILocalVariable(name: "self", arg: 1, scope: !258, file: !259, line: 34, type: !265)
!268 = !{!269}
!269 = !DITemplateTypeParameter(name: "T", type: !33)
!270 = !DILocation(line: 34, column: 26, scope: !258)
!271 = !DILocation(line: 51, column: 37, scope: !258)
!272 = !DILocalVariable(name: "ptr", arg: 1, scope: !273, file: !259, line: 36, type: !277)
!273 = distinct !DISubprogram(name: "runtime_impl", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null12runtime_impl17h69dfb44fc5cd1b3fE", scope: !274, file: !259, line: 36, type: !275, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !278)
!274 = !DINamespace(name: "is_null", scope: !260)
!275 = !DISubroutineType(types: !276)
!276 = !{!264, !277}
!277 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut u8", baseType: !36, size: 64, align: 64, dwarfAddressSpace: 0)
!278 = !{!272}
!279 = !DILocation(line: 36, column: 25, scope: !273, inlinedAt: !280)
!280 = !DILocation(line: 51, column: 18, scope: !258)
!281 = !DILocalVariable(name: "self", arg: 1, scope: !282, file: !259, line: 210, type: !277)
!282 = distinct !DISubprogram(name: "addr<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4addr17hdfe32007e8968864E", scope: !260, file: !259, line: 210, type: !283, scopeLine: 210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !285)
!283 = !DISubroutineType(types: !284)
!284 = !{!9, !277}
!285 = !{!281}
!286 = !{!287}
!287 = !DITemplateTypeParameter(name: "T", type: !36)
!288 = !DILocation(line: 210, column: 17, scope: !282, inlinedAt: !289)
!289 = !DILocation(line: 37, column: 17, scope: !273, inlinedAt: !280)
!290 = !DILocalVariable(name: "self", arg: 1, scope: !291, file: !259, line: 58, type: !277)
!291 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h5b66972ce2ed9c14E", scope: !260, file: !259, line: 58, type: !292, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !296, retainedNodes: !295)
!292 = !DISubroutineType(types: !293)
!293 = !{!294, !277}
!294 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut ()", baseType: !7, size: 64, align: 64, dwarfAddressSpace: 0)
!295 = !{!290}
!296 = !{!287, !297}
!297 = !DITemplateTypeParameter(name: "U", type: !7)
!298 = !DILocation(line: 58, column: 26, scope: !291, inlinedAt: !299)
!299 = !DILocation(line: 214, column: 38, scope: !282, inlinedAt: !289)
!300 = !DILocation(line: 214, column: 18, scope: !282, inlinedAt: !289)
!301 = !DILocation(line: 37, column: 13, scope: !273, inlinedAt: !280)
!302 = !DILocation(line: 52, column: 6, scope: !258)
!303 = distinct !DISubprogram(name: "drop_in_place<std::rt::lang_start::{closure_env#0}<()>>", linkageName: "_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h8b26ae25fc8659e7E", scope: !42, file: !251, line: 497, type: !304, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !308, retainedNodes: !306)
!304 = !DISubroutineType(types: !305)
!305 = !{null, !228}
!306 = !{!307}
!307 = !DILocalVariable(arg: 1, scope: !303, file: !251, line: 497, type: !228)
!308 = !{!309}
!309 = !DITemplateTypeParameter(name: "T", type: !14)
!310 = !DILocation(line: 497, column: 1, scope: !303)
!311 = distinct !DISubprogram(name: "report", linkageName: "_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h9fd21e4963144d6eE", scope: !312, file: !174, line: 2252, type: !313, scopeLine: 2252, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !315)
!312 = !DINamespace(name: "{impl#53}", scope: !176)
!313 = !DISubroutineType(types: !314)
!314 = !{!175, !7}
!315 = !{!316, !317}
!316 = !DILocalVariable(name: "self", scope: !311, file: !174, line: 2252, type: !7, align: 1)
!317 = !DILocalVariable(arg: 1, scope: !311, file: !174, line: 2252, type: !7)
!318 = !DILocation(line: 2252, column: 15, scope: !311)
!319 = !DILocation(line: 2254, column: 6, scope: !311)
!320 = distinct !DISubprogram(name: "exchange_malloc", linkageName: "_ZN5alloc5alloc15exchange_malloc17h7f1ada06ba3888b9E", scope: !322, file: !321, line: 328, type: !324, scopeLine: 328, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !326)
!321 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/alloc.rs", directory: "", checksumkind: CSK_MD5, checksum: "32e6a138584dd961a3642ece9b031484")
!322 = !DINamespace(name: "alloc", scope: !323)
!323 = !DINamespace(name: "alloc", scope: null)
!324 = !DISubroutineType(types: !325)
!325 = !{!277, !9, !9}
!326 = !{!327, !328, !329, !340}
!327 = !DILocalVariable(name: "size", arg: 1, scope: !320, file: !321, line: 328, type: !9)
!328 = !DILocalVariable(name: "align", arg: 2, scope: !320, file: !321, line: 328, type: !9)
!329 = !DILocalVariable(name: "layout", scope: !330, file: !321, line: 329, type: !331, align: 8)
!330 = distinct !DILexicalBlock(scope: !320, file: !321, line: 329, column: 5)
!331 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Layout", scope: !332, file: !2, size: 128, align: 64, elements: !334, templateParams: !23, identifier: "e572e2d8e4a66b3b4c62801a14a42022")
!332 = !DINamespace(name: "layout", scope: !333)
!333 = !DINamespace(name: "alloc", scope: !35)
!334 = !{!335, !336}
!335 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !331, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!336 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !331, file: !2, baseType: !337, size: 64, align: 64)
!337 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Alignment", scope: !41, file: !2, size: 64, align: 64, elements: !338, templateParams: !23, identifier: "53e7465057f5059f4d4815ecaef0aed4")
!338 = !{!339}
!339 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !337, file: !2, baseType: !40, size: 64, align: 64)
!340 = !DILocalVariable(name: "ptr", scope: !341, file: !321, line: 331, type: !342, align: 8)
!341 = distinct !DILexicalBlock(scope: !330, file: !321, line: 331, column: 9)
!342 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<[u8]>", scope: !343, file: !2, size: 128, align: 64, elements: !344, templateParams: !286, identifier: "ea95251820f559e0bdd42ec243da4f79")
!343 = !DINamespace(name: "non_null", scope: !42)
!344 = !{!345}
!345 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !342, file: !2, baseType: !346, size: 128, align: 64)
!346 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*const [u8]", file: !2, size: 128, align: 64, elements: !347, templateParams: !23, identifier: "a329dffc2f36de2e98a77091932cf429")
!347 = !{!348, !350}
!348 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !346, file: !2, baseType: !349, size: 64, align: 64)
!349 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !36, size: 64, align: 64, dwarfAddressSpace: 0)
!350 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !346, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!351 = !DILocation(line: 240, column: 17, scope: !352, inlinedAt: !379)
!352 = distinct !DISubprogram(name: "allocate", linkageName: "_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$8allocate17ha239ef1eb399c643E", scope: !353, file: !321, line: 240, type: !354, scopeLine: 240, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !376)
!353 = !DINamespace(name: "{impl#1}", scope: !322)
!354 = !DISubroutineType(types: !355)
!355 = !{!356, !374, !331}
!356 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::ptr::non_null::NonNull<[u8]>, core::alloc::AllocError>", scope: !357, file: !2, size: 128, align: 64, elements: !358, templateParams: !23, identifier: "470de7d6de9fbee3663d1e141671a6e")
!357 = !DINamespace(name: "result", scope: !35)
!358 = !{!359}
!359 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !356, file: !2, size: 128, align: 64, elements: !360, templateParams: !23, identifier: "51aed2fc79160140893dd6b7deb9b642", discriminator: !373)
!360 = !{!361, !369}
!361 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !359, file: !2, baseType: !362, size: 128, align: 64)
!362 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !356, file: !2, size: 128, align: 64, elements: !363, templateParams: !365, identifier: "5f970237e6f55a03c8a6d5e546051fe2")
!363 = !{!364}
!364 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !362, file: !2, baseType: !342, size: 128, align: 64)
!365 = !{!366, !367}
!366 = !DITemplateTypeParameter(name: "T", type: !342)
!367 = !DITemplateTypeParameter(name: "E", type: !368)
!368 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AllocError", scope: !333, file: !2, align: 8, elements: !23, identifier: "4a206373d5ca551dd28e3255f57855ed")
!369 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !359, file: !2, baseType: !370, size: 128, align: 64, extraData: i128 0)
!370 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !356, file: !2, size: 128, align: 64, elements: !371, templateParams: !365, identifier: "1daada0c240980d7c5e9605bf575cfcd")
!371 = !{!372}
!372 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !370, file: !2, baseType: !368, align: 8)
!373 = !DIDerivedType(tag: DW_TAG_member, scope: !356, file: !2, baseType: !43, size: 64, align: 64, flags: DIFlagArtificial)
!374 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::alloc::Global", baseType: !375, size: 64, align: 64, dwarfAddressSpace: 0)
!375 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Global", scope: !322, file: !2, align: 8, elements: !23, identifier: "88df75db01bbb9c13c65e01a4721ecc")
!376 = !{!377, !378}
!377 = !DILocalVariable(name: "self", scope: !352, file: !321, line: 240, type: !374, align: 8)
!378 = !DILocalVariable(name: "layout", arg: 2, scope: !352, file: !321, line: 240, type: !331)
!379 = !DILocation(line: 330, column: 18, scope: !330)
!380 = !DILocation(line: 328, column: 27, scope: !320)
!381 = !DILocalVariable(name: "size", arg: 1, scope: !382, file: !383, line: 118, type: !9)
!382 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h2699bb3c22992aa6E", scope: !331, file: !383, line: 118, type: !384, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !386, retainedNodes: !387)
!383 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/alloc/layout.rs", directory: "", checksumkind: CSK_MD5, checksum: "d613bdab018a93b8c272cd9c9695c075")
!384 = !DISubroutineType(types: !385)
!385 = !{!331, !9, !9}
!386 = !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h2699bb3c22992aa6E", scope: !331, file: !383, line: 118, type: !384, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!387 = !{!381, !388}
!388 = !DILocalVariable(name: "align", arg: 2, scope: !382, file: !383, line: 118, type: !9)
!389 = !DILocation(line: 118, column: 51, scope: !382, inlinedAt: !390)
!390 = !DILocation(line: 329, column: 27, scope: !320)
!391 = !DILocation(line: 328, column: 40, scope: !320)
!392 = !DILocation(line: 118, column: 64, scope: !382, inlinedAt: !390)
!393 = !DILocalVariable(name: "align", arg: 1, scope: !394, file: !395, line: 77, type: !9)
!394 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17hd838cea6e979f79dE", scope: !337, file: !395, line: 77, type: !396, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !398, retainedNodes: !399)
!395 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/alignment.rs", directory: "", checksumkind: CSK_MD5, checksum: "09998dabf99f2d06bc79b524351f25b6")
!396 = !DISubroutineType(types: !397)
!397 = !{!337, !9}
!398 = !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17hd838cea6e979f79dE", scope: !337, file: !395, line: 77, type: !396, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!399 = !{!393}
!400 = !DILocation(line: 77, column: 39, scope: !394, inlinedAt: !401)
!401 = !DILocation(line: 120, column: 40, scope: !382, inlinedAt: !390)
!402 = !DILocalVariable(name: "align", arg: 1, scope: !403, file: !395, line: 80, type: !9)
!403 = !DILexicalBlockFile(scope: !404, file: !395, discriminator: 0)
!404 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !406, file: !405, line: 2507, type: !408, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !410)
!405 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/intrinsics.rs", directory: "", checksumkind: CSK_MD5, checksum: "7539ce1ad5cc4da50c7ebea7f944cff0")
!406 = !DINamespace(name: "new_unchecked", scope: !407)
!407 = !DINamespace(name: "{impl#0}", scope: !41)
!408 = !DISubroutineType(types: !409)
!409 = !{null, !9}
!410 = !{!402}
!411 = !DILocation(line: 80, column: 13, scope: !403, inlinedAt: !412)
!412 = !DILocation(line: 2519, column: 13, scope: !413, inlinedAt: !401)
!413 = !DILexicalBlockFile(scope: !394, file: !405, discriminator: 0)
!414 = !DILocalVariable(name: "self", arg: 1, scope: !415, file: !416, line: 1267, type: !9)
!415 = !DILexicalBlockFile(scope: !417, file: !416, discriminator: 0)
!416 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "485b7f1260dde1d93a4b675baf0b06e5")
!417 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !419, file: !418, line: 2169, type: !421, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !423)
!418 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/uint_macros.rs", directory: "", checksumkind: CSK_MD5, checksum: "9f9a8c2611080e433b531f707b01187e")
!419 = !DINamespace(name: "{impl#11}", scope: !420)
!420 = !DINamespace(name: "num", scope: !35)
!421 = !DISubroutineType(types: !422)
!422 = !{!264, !9}
!423 = !{!414}
!424 = !DILocation(line: 1267, column: 5, scope: !415, inlinedAt: !425)
!425 = !DILocation(line: 82, column: 41, scope: !403, inlinedAt: !412)
!426 = !DILocalVariable(name: "self", arg: 1, scope: !427, file: !416, line: 1267, type: !9)
!427 = !DILexicalBlockFile(scope: !428, file: !416, discriminator: 0)
!428 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !419, file: !418, line: 106, type: !429, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !432)
!429 = !DISubroutineType(types: !430)
!430 = !{!431, !9}
!431 = !DIBasicType(name: "u32", size: 32, encoding: DW_ATE_unsigned)
!432 = !{!426}
!433 = !DILocation(line: 1267, column: 5, scope: !427, inlinedAt: !434)
!434 = !DILocation(line: 2170, column: 18, scope: !417, inlinedAt: !425)
!435 = !DILocation(line: 329, column: 9, scope: !330)
!436 = !DILocation(line: 240, column: 24, scope: !352, inlinedAt: !379)
!437 = !DILocalVariable(name: "self", arg: 1, scope: !438, file: !439, line: 325, type: !440)
!438 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hf5bbc53ff474d4c5E", scope: !440, file: !439, line: 325, type: !443, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, declaration: !445, retainedNodes: !446)
!439 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/non_null.rs", directory: "", checksumkind: CSK_MD5, checksum: "40b742b4ed978e8adca19e7a6eff23dc")
!440 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<u8>", scope: !343, file: !2, size: 64, align: 64, elements: !441, templateParams: !286, identifier: "90e58bc23055dca9c3925004006e86")
!441 = !{!442}
!442 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !440, file: !2, baseType: !145, size: 64, align: 64)
!443 = !DISubroutineType(types: !444)
!444 = !{!277, !440}
!445 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hf5bbc53ff474d4c5E", scope: !440, file: !439, line: 325, type: !443, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !286)
!446 = !{!437}
!447 = !DILocation(line: 325, column: 25, scope: !438, inlinedAt: !448)
!448 = !DILocation(line: 582, column: 32, scope: !449, inlinedAt: !455)
!449 = distinct !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$10as_mut_ptr17hf2a7be47dcb0f9ceE", scope: !342, file: !439, line: 581, type: !450, scopeLine: 581, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, declaration: !452, retainedNodes: !453)
!450 = !DISubroutineType(types: !451)
!451 = !{!277, !342}
!452 = !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$10as_mut_ptr17hf2a7be47dcb0f9ceE", scope: !342, file: !439, line: 581, type: !450, scopeLine: 581, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !286)
!453 = !{!454}
!454 = !DILocalVariable(name: "self", arg: 1, scope: !449, file: !439, line: 581, type: !342)
!455 = !DILocation(line: 331, column: 24, scope: !341)
!456 = !DILocation(line: 120, column: 18, scope: !382, inlinedAt: !390)
!457 = !DILocation(line: 241, column: 9, scope: !352, inlinedAt: !379)
!458 = !{i64 1, i64 -9223372036854775807}
!459 = !DILocation(line: 330, column: 11, scope: !330)
!460 = !DILocation(line: 330, column: 5, scope: !330)
!461 = !DILocation(line: 331, column: 12, scope: !330)
!462 = !DILocation(line: 331, column: 12, scope: !341)
!463 = !DILocation(line: 581, column: 29, scope: !449, inlinedAt: !455)
!464 = !DILocalVariable(name: "self", arg: 1, scope: !465, file: !439, line: 561, type: !342)
!465 = distinct !DISubprogram(name: "as_non_null_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$15as_non_null_ptr17hf381ef9347777c16E", scope: !342, file: !439, line: 561, type: !466, scopeLine: 561, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, declaration: !468, retainedNodes: !469)
!466 = !DISubroutineType(types: !467)
!467 = !{!440, !342}
!468 = !DISubprogram(name: "as_non_null_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$15as_non_null_ptr17hf381ef9347777c16E", scope: !342, file: !439, line: 561, type: !466, scopeLine: 561, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !286)
!469 = !{!464}
!470 = !DILocation(line: 561, column: 34, scope: !465, inlinedAt: !471)
!471 = !DILocation(line: 582, column: 14, scope: !449, inlinedAt: !455)
!472 = !DILocalVariable(name: "self", arg: 1, scope: !473, file: !439, line: 325, type: !342)
!473 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hec34bfcbde03c86dE", scope: !342, file: !439, line: 325, type: !474, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, declaration: !480, retainedNodes: !481)
!474 = !DISubroutineType(types: !475)
!475 = !{!476, !342}
!476 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*mut [u8]", file: !2, size: 128, align: 64, elements: !477, templateParams: !23, identifier: "bd558e033735f213c244d7572860f8f0")
!477 = !{!478, !479}
!478 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !476, file: !2, baseType: !349, size: 64, align: 64)
!479 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !476, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!480 = !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hec34bfcbde03c86dE", scope: !342, file: !439, line: 325, type: !474, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !286)
!481 = !{!472}
!482 = !DILocation(line: 325, column: 25, scope: !473, inlinedAt: !483)
!483 = !DILocation(line: 563, column: 46, scope: !465, inlinedAt: !471)
!484 = !DILocation(line: 326, column: 9, scope: !473, inlinedAt: !483)
!485 = !DILocalVariable(name: "self", arg: 1, scope: !486, file: !259, line: 2015, type: !476)
!486 = distinct !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr7mut_ptr41_$LT$impl$u20$$BP$mut$u20$$u5b$T$u5d$$GT$10as_mut_ptr17h42442b7783f08157E", scope: !487, file: !259, line: 2015, type: !488, scopeLine: 2015, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !490)
!487 = !DINamespace(name: "{impl#1}", scope: !261)
!488 = !DISubroutineType(types: !489)
!489 = !{!277, !476}
!490 = !{!485}
!491 = !DILocation(line: 2015, column: 29, scope: !486, inlinedAt: !492)
!492 = !DILocation(line: 563, column: 55, scope: !465, inlinedAt: !471)
!493 = !DILocation(line: 2016, column: 9, scope: !486, inlinedAt: !492)
!494 = !DILocalVariable(name: "ptr", arg: 1, scope: !495, file: !439, line: 197, type: !277)
!495 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h3901febd003fcbc5E", scope: !440, file: !439, line: 197, type: !496, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, declaration: !498, retainedNodes: !499)
!496 = !DISubroutineType(types: !497)
!497 = !{!440, !277}
!498 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h3901febd003fcbc5E", scope: !440, file: !439, line: 197, type: !496, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !286)
!499 = !{!494}
!500 = !DILocation(line: 197, column: 39, scope: !495, inlinedAt: !501)
!501 = !DILocation(line: 563, column: 18, scope: !465, inlinedAt: !471)
!502 = !DILocalVariable(name: "ptr", arg: 1, scope: !503, file: !439, line: 200, type: !277)
!503 = !DILexicalBlockFile(scope: !504, file: !439, discriminator: 0)
!504 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17had0f71916dfe744bE", scope: !505, file: !405, line: 2507, type: !507, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !509)
!505 = !DINamespace(name: "new_unchecked", scope: !506)
!506 = !DINamespace(name: "{impl#3}", scope: !343)
!507 = !DISubroutineType(types: !508)
!508 = !{null, !277}
!509 = !{!502}
!510 = !DILocation(line: 200, column: 13, scope: !503, inlinedAt: !511)
!511 = !DILocation(line: 2519, column: 13, scope: !512, inlinedAt: !501)
!512 = !DILexicalBlockFile(scope: !495, file: !405, discriminator: 0)
!513 = !DILocalVariable(name: "self", arg: 1, scope: !514, file: !259, line: 34, type: !277)
!514 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hcf9cdcb4b0b5813fE", scope: !260, file: !259, line: 34, type: !275, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !515)
!515 = !{!513}
!516 = !DILocation(line: 34, column: 26, scope: !514, inlinedAt: !517)
!517 = !DILocation(line: 200, column: 138, scope: !503, inlinedAt: !511)
!518 = !DILocation(line: 201, column: 13, scope: !495, inlinedAt: !501)
!519 = !DILocation(line: 326, column: 9, scope: !438, inlinedAt: !448)
!520 = !DILocation(line: 334, column: 2, scope: !320)
!521 = !DILocation(line: 332, column: 19, scope: !330)
!522 = distinct !DISubprogram(name: "alloc_impl", linkageName: "_ZN5alloc5alloc6Global10alloc_impl17h5e189cee08034395E", scope: !375, file: !321, line: 176, type: !523, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !525, retainedNodes: !526)
!523 = !DISubroutineType(types: !524)
!524 = !{!356, !374, !331, !264}
!525 = !DISubprogram(name: "alloc_impl", linkageName: "_ZN5alloc5alloc6Global10alloc_impl17h5e189cee08034395E", scope: !375, file: !321, line: 176, type: !523, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!526 = !{!527, !528, !529, !530, !532, !534, !536, !556}
!527 = !DILocalVariable(name: "self", arg: 1, scope: !522, file: !321, line: 176, type: !374)
!528 = !DILocalVariable(name: "layout", arg: 2, scope: !522, file: !321, line: 176, type: !331)
!529 = !DILocalVariable(name: "zeroed", arg: 3, scope: !522, file: !321, line: 176, type: !264)
!530 = !DILocalVariable(name: "size", scope: !531, file: !321, line: 180, type: !9, align: 8)
!531 = distinct !DILexicalBlock(scope: !522, file: !321, line: 180, column: 13)
!532 = !DILocalVariable(name: "raw_ptr", scope: !533, file: !321, line: 181, type: !277, align: 8)
!533 = distinct !DILexicalBlock(scope: !531, file: !321, line: 181, column: 17)
!534 = !DILocalVariable(name: "ptr", scope: !535, file: !321, line: 182, type: !440, align: 8)
!535 = distinct !DILexicalBlock(scope: !533, file: !321, line: 182, column: 17)
!536 = !DILocalVariable(name: "residual", scope: !537, file: !321, line: 182, type: !538, align: 1)
!537 = distinct !DILexicalBlock(scope: !533, file: !321, line: 182, column: 66)
!538 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::convert::Infallible, core::alloc::AllocError>", scope: !357, file: !2, align: 8, elements: !539, templateParams: !23, identifier: "6483f73126044c05cc97441547ea288c")
!539 = !{!540}
!540 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !538, file: !2, align: 8, elements: !541, templateParams: !23, identifier: "eb2dad56da4c22ca433e9470ac3e399")
!541 = !{!542, !552}
!542 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !540, file: !2, baseType: !543, align: 8)
!543 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !538, file: !2, align: 8, elements: !544, templateParams: !550, identifier: "8aa4f10c78b59ee8dd356b443ef0272e")
!544 = !{!545}
!545 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !543, file: !2, baseType: !546, align: 8)
!546 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Infallible", scope: !547, file: !2, align: 8, elements: !548, templateParams: !23, identifier: "4b5e73032079eca1a92db1fdb16a024")
!547 = !DINamespace(name: "convert", scope: !35)
!548 = !{!549}
!549 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !546, file: !2, align: 8, elements: !23, identifier: "61f793cc911023eb491abdce4f35d471")
!550 = !{!551, !367}
!551 = !DITemplateTypeParameter(name: "T", type: !546)
!552 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !540, file: !2, baseType: !553, align: 8)
!553 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !538, file: !2, align: 8, elements: !554, templateParams: !550, identifier: "2d78e01b790a412d9e5db3ec421de039")
!554 = !{!555}
!555 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !553, file: !2, baseType: !368, align: 8)
!556 = !DILocalVariable(name: "val", scope: !557, file: !321, line: 182, type: !440, align: 8)
!557 = distinct !DILexicalBlock(scope: !533, file: !321, line: 182, column: 27)
!558 = !DILocation(line: 182, column: 66, scope: !537)
!559 = !DILocation(line: 517, column: 57, scope: !560, inlinedAt: !567)
!560 = distinct !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17ha51c5e9403184addE", scope: !342, file: !439, line: 517, type: !561, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, declaration: !563, retainedNodes: !564)
!561 = !DISubroutineType(types: !562)
!562 = !{!342, !440, !9}
!563 = !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17ha51c5e9403184addE", scope: !342, file: !439, line: 517, type: !561, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !286)
!564 = !{!565, !566}
!565 = !DILocalVariable(name: "data", arg: 1, scope: !560, file: !439, line: 517, type: !440)
!566 = !DILocalVariable(name: "len", scope: !560, file: !439, line: 517, type: !9, align: 8)
!567 = !DILocation(line: 178, column: 21, scope: !522)
!568 = !DILocation(line: 773, column: 56, scope: !569, inlinedAt: !575)
!569 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17h46b453a32f815837E", scope: !42, file: !251, line: 773, type: !570, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !572)
!570 = !DISubroutineType(types: !571)
!571 = !{!476, !277, !9}
!572 = !{!573, !574}
!573 = !DILocalVariable(name: "data", arg: 1, scope: !569, file: !251, line: 773, type: !277)
!574 = !DILocalVariable(name: "len", scope: !569, file: !251, line: 773, type: !9, align: 8)
!575 = !DILocation(line: 519, column: 38, scope: !560, inlinedAt: !567)
!576 = !DILocation(line: 130, column: 5, scope: !577, inlinedAt: !585)
!577 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17he7cc933f7cef7d1cE", scope: !579, file: !578, line: 128, type: !580, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !582)
!578 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/metadata.rs", directory: "", checksumkind: CSK_MD5, checksum: "02a0aa93591cf45ea40bc18b5bf8fc0d")
!579 = !DINamespace(name: "metadata", scope: !42)
!580 = !DISubroutineType(types: !581)
!581 = !{!476, !294, !9}
!582 = !{!583, !584}
!583 = !DILocalVariable(name: "data_address", arg: 1, scope: !577, file: !578, line: 129, type: !294)
!584 = !DILocalVariable(name: "metadata", scope: !577, file: !578, line: 130, type: !9, align: 8)
!585 = !DILocation(line: 774, column: 5, scope: !569, inlinedAt: !575)
!586 = !DILocation(line: 1536, column: 32, scope: !587, inlinedAt: !592)
!587 = distinct !DISubprogram(name: "read_volatile<u8>", linkageName: "_ZN4core3ptr13read_volatile17h6de88170de16b9c2E", scope: !42, file: !251, line: 1536, type: !588, scopeLine: 1536, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !590)
!588 = !DISubroutineType(types: !589)
!589 = !{!36, !145}
!590 = !{!591}
!591 = !DILocalVariable(name: "src", scope: !587, file: !251, line: 1536, type: !145, align: 8)
!592 = !DILocation(line: 96, column: 9, scope: !593, inlinedAt: !598)
!593 = distinct !DISubprogram(name: "alloc", linkageName: "_ZN5alloc5alloc5alloc17he7f55d0cbb71e7feE", scope: !322, file: !321, line: 92, type: !594, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !596)
!594 = !DISubroutineType(types: !595)
!595 = !{!277, !331}
!596 = !{!597}
!597 = !DILocalVariable(name: "layout", scope: !593, file: !321, line: 92, type: !331, align: 8)
!598 = !DILocation(line: 181, column: 73, scope: !531)
!599 = !DILocalVariable(name: "err", scope: !600, file: !601, line: 1207, type: !368, align: 1)
!600 = distinct !DISubprogram(name: "ok_or<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN4core6option15Option$LT$T$GT$5ok_or17hd79960cb395fbc82E", scope: !602, file: !601, line: 1207, type: !616, scopeLine: 1207, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !626, declaration: !632, retainedNodes: !633)
!601 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/option.rs", directory: "", checksumkind: CSK_MD5, checksum: "e360d39c1fcd7b986ad585271cd47867")
!602 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<core::ptr::non_null::NonNull<u8>>", scope: !603, file: !2, size: 64, align: 64, elements: !604, templateParams: !23, identifier: "efa0cccd4852b06257c336f5346600bf")
!603 = !DINamespace(name: "option", scope: !35)
!604 = !{!605}
!605 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !602, file: !2, size: 64, align: 64, elements: !606, templateParams: !23, identifier: "254745ba4b2e3a70cd1666d9d81e3510", discriminator: !615)
!606 = !{!607, !611}
!607 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !605, file: !2, baseType: !608, size: 64, align: 64, extraData: i128 0)
!608 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !602, file: !2, size: 64, align: 64, elements: !23, templateParams: !609, identifier: "153bcace1956b6211e8959704a624e41")
!609 = !{!610}
!610 = !DITemplateTypeParameter(name: "T", type: !440)
!611 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !605, file: !2, baseType: !612, size: 64, align: 64)
!612 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !602, file: !2, size: 64, align: 64, elements: !613, templateParams: !609, identifier: "7dd11dd161ed51293720a52a1a2243b")
!613 = !{!614}
!614 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !612, file: !2, baseType: !440, size: 64, align: 64)
!615 = !DIDerivedType(tag: DW_TAG_member, scope: !602, file: !2, baseType: !43, size: 64, align: 64, flags: DIFlagArtificial)
!616 = !DISubroutineType(types: !617)
!617 = !{!618, !602, !368}
!618 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", scope: !357, file: !2, size: 64, align: 64, elements: !619, templateParams: !23, identifier: "ae4735918fc9bc935c2013fc5a42782a")
!619 = !{!620}
!620 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !618, file: !2, size: 64, align: 64, elements: !621, templateParams: !23, identifier: "cb2abf5162d6c3c2a2199a679e57ef44", discriminator: !631)
!621 = !{!622, !627}
!622 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !620, file: !2, baseType: !623, size: 64, align: 64)
!623 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !618, file: !2, size: 64, align: 64, elements: !624, templateParams: !626, identifier: "16688262f6865a0167ebcfdabcbea8f8")
!624 = !{!625}
!625 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !623, file: !2, baseType: !440, size: 64, align: 64)
!626 = !{!610, !367}
!627 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !620, file: !2, baseType: !628, size: 64, align: 64, extraData: i128 0)
!628 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !618, file: !2, size: 64, align: 64, elements: !629, templateParams: !626, identifier: "8b0c006a701159c6ebc86ff402d6fa3b")
!629 = !{!630}
!630 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !628, file: !2, baseType: !368, align: 8)
!631 = !DIDerivedType(tag: DW_TAG_member, scope: !618, file: !2, baseType: !43, size: 64, align: 64, flags: DIFlagArtificial)
!632 = !DISubprogram(name: "ok_or<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN4core6option15Option$LT$T$GT$5ok_or17hd79960cb395fbc82E", scope: !602, file: !601, line: 1207, type: !616, scopeLine: 1207, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !626)
!633 = !{!634, !599, !635}
!634 = !DILocalVariable(name: "self", arg: 1, scope: !600, file: !601, line: 1207, type: !602)
!635 = !DILocalVariable(name: "v", scope: !636, file: !601, line: 1209, type: !440, align: 8)
!636 = distinct !DILexicalBlock(scope: !600, file: !601, line: 1209, column: 13)
!637 = !DILocation(line: 1207, column: 27, scope: !600, inlinedAt: !638)
!638 = !DILocation(line: 182, column: 49, scope: !533)
!639 = !DILocalVariable(name: "e", scope: !640, file: !641, line: 1950, type: !368, align: 1)
!640 = distinct !DILexicalBlock(scope: !642, file: !641, line: 1950, column: 13)
!641 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/result.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc5a60bd854808f064598d4193434956")
!642 = distinct !DISubprogram(name: "branch<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN79_$LT$core..result..Result$LT$T$C$E$GT$$u20$as$u20$core..ops..try_trait..Try$GT$6branch17ha1a74ec94dd9be55E", scope: !643, file: !641, line: 1947, type: !644, scopeLine: 1947, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !626, retainedNodes: !663)
!643 = !DINamespace(name: "{impl#26}", scope: !357)
!644 = !DISubroutineType(types: !645)
!645 = !{!646, !618}
!646 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ControlFlow<core::result::Result<core::convert::Infallible, core::alloc::AllocError>, core::ptr::non_null::NonNull<u8>>", scope: !647, file: !2, size: 64, align: 64, elements: !648, templateParams: !23, identifier: "2b1bc1f25ca4f7899b86e2e7039c4df9")
!647 = !DINamespace(name: "control_flow", scope: !225)
!648 = !{!649}
!649 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !646, file: !2, size: 64, align: 64, elements: !650, templateParams: !23, identifier: "fd1316eb2883f5ae608cf6f1ac568676", discriminator: !662)
!650 = !{!651, !658}
!651 = !DIDerivedType(tag: DW_TAG_member, name: "Continue", scope: !649, file: !2, baseType: !652, size: 64, align: 64)
!652 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Continue", scope: !646, file: !2, size: 64, align: 64, elements: !653, templateParams: !655, identifier: "e7ebe7feacb8f42da794555eb78a7240")
!653 = !{!654}
!654 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !652, file: !2, baseType: !440, size: 64, align: 64)
!655 = !{!656, !657}
!656 = !DITemplateTypeParameter(name: "B", type: !538)
!657 = !DITemplateTypeParameter(name: "C", type: !440)
!658 = !DIDerivedType(tag: DW_TAG_member, name: "Break", scope: !649, file: !2, baseType: !659, size: 64, align: 64, extraData: i128 0)
!659 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Break", scope: !646, file: !2, size: 64, align: 64, elements: !660, templateParams: !655, identifier: "99f79ef63e652b8dfab744ac31b0a50d")
!660 = !{!661}
!661 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !659, file: !2, baseType: !538, align: 8)
!662 = !DIDerivedType(tag: DW_TAG_member, scope: !646, file: !2, baseType: !43, size: 64, align: 64, flags: DIFlagArtificial)
!663 = !{!664, !665, !639}
!664 = !DILocalVariable(name: "self", arg: 1, scope: !642, file: !641, line: 1947, type: !618)
!665 = !DILocalVariable(name: "v", scope: !666, file: !641, line: 1949, type: !440, align: 8)
!666 = distinct !DILexicalBlock(scope: !642, file: !641, line: 1949, column: 13)
!667 = !DILocation(line: 1950, column: 17, scope: !640, inlinedAt: !668)
!668 = !DILocation(line: 182, column: 27, scope: !533)
!669 = !DILocalVariable(name: "residual", scope: !670, file: !641, line: 1959, type: !538, align: 1)
!670 = distinct !DISubprogram(name: "from_residual<core::ptr::non_null::NonNull<[u8]>, core::alloc::AllocError, core::alloc::AllocError>", linkageName: "_ZN153_$LT$core..result..Result$LT$T$C$F$GT$$u20$as$u20$core..ops..try_trait..FromResidual$LT$core..result..Result$LT$core..convert..Infallible$C$E$GT$$GT$$GT$13from_residual17h204613f406e74a3bE", scope: !671, file: !641, line: 1959, type: !672, scopeLine: 1959, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !689, retainedNodes: !686)
!671 = !DINamespace(name: "{impl#27}", scope: !357)
!672 = !DISubroutineType(types: !673)
!673 = !{!356, !538, !674}
!674 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::panic::location::Location", baseType: !675, size: 64, align: 64, dwarfAddressSpace: 0)
!675 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Location", scope: !676, file: !2, size: 192, align: 64, elements: !678, templateParams: !23, identifier: "f862a06a515bcb95b0a2474a4028877b")
!676 = !DINamespace(name: "location", scope: !677)
!677 = !DINamespace(name: "panic", scope: !35)
!678 = !{!679, !684, !685}
!679 = !DIDerivedType(tag: DW_TAG_member, name: "file", scope: !675, file: !2, baseType: !680, size: 128, align: 64)
!680 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&str", file: !2, size: 128, align: 64, elements: !681, templateParams: !23, identifier: "857c99401054bcaa39f98e6e0c6d74b")
!681 = !{!682, !683}
!682 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !680, file: !2, baseType: !349, size: 64, align: 64)
!683 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !680, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!684 = !DIDerivedType(tag: DW_TAG_member, name: "line", scope: !675, file: !2, baseType: !431, size: 32, align: 32, offset: 128)
!685 = !DIDerivedType(tag: DW_TAG_member, name: "col", scope: !675, file: !2, baseType: !431, size: 32, align: 32, offset: 160)
!686 = !{!669, !687}
!687 = !DILocalVariable(name: "e", scope: !688, file: !641, line: 1961, type: !368, align: 1)
!688 = distinct !DILexicalBlock(scope: !670, file: !641, line: 1961, column: 13)
!689 = !{!366, !367, !690}
!690 = !DITemplateTypeParameter(name: "F", type: !368)
!691 = !DILocation(line: 1959, column: 22, scope: !670, inlinedAt: !692)
!692 = !DILocation(line: 182, column: 27, scope: !537)
!693 = !DILocation(line: 1961, column: 17, scope: !688, inlinedAt: !692)
!694 = !DILocalVariable(name: "t", scope: !695, file: !696, line: 725, type: !368, align: 1)
!695 = distinct !DISubprogram(name: "from<core::alloc::AllocError>", linkageName: "_ZN50_$LT$T$u20$as$u20$core..convert..From$LT$T$GT$$GT$4from17h60f81fefcbab3e00E", scope: !697, file: !696, line: 725, type: !698, scopeLine: 725, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !701, retainedNodes: !700)
!696 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/convert/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "531608a51cd1b9b3916a83566b62987f")
!697 = !DINamespace(name: "{impl#4}", scope: !547)
!698 = !DISubroutineType(types: !699)
!699 = !{null, !368}
!700 = !{!694}
!701 = !{!702}
!702 = !DITemplateTypeParameter(name: "T", type: !368)
!703 = !DILocation(line: 725, column: 13, scope: !695, inlinedAt: !704)
!704 = !DILocation(line: 1961, column: 27, scope: !688, inlinedAt: !692)
!705 = !DILocation(line: 176, column: 19, scope: !522)
!706 = !DILocation(line: 176, column: 26, scope: !522)
!707 = !DILocalVariable(name: "self", arg: 1, scope: !708, file: !383, line: 128, type: !714)
!708 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h379b3d678607d966E", scope: !331, file: !383, line: 128, type: !709, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !712, retainedNodes: !713)
!709 = !DISubroutineType(types: !710)
!710 = !{!9, !711}
!711 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::alloc::layout::Layout", baseType: !331, size: 64, align: 64, dwarfAddressSpace: 0)
!712 = !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h379b3d678607d966E", scope: !331, file: !383, line: 128, type: !709, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!713 = !{!707}
!714 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::alloc::layout::Layout", baseType: !331, size: 64, align: 64, dwarfAddressSpace: 0)
!715 = !DILocation(line: 128, column: 23, scope: !708, inlinedAt: !716)
!716 = !DILocation(line: 177, column: 22, scope: !522)
!717 = !DILocalVariable(name: "self", arg: 1, scope: !718, file: !383, line: 214, type: !714)
!718 = distinct !DISubprogram(name: "dangling", linkageName: "_ZN4core5alloc6layout6Layout8dangling17h553369e5e1358a37E", scope: !331, file: !383, line: 214, type: !719, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !721, retainedNodes: !722)
!719 = !DISubroutineType(types: !720)
!720 = !{!440, !711}
!721 = !DISubprogram(name: "dangling", linkageName: "_ZN4core5alloc6layout6Layout8dangling17h553369e5e1358a37E", scope: !331, file: !383, line: 214, type: !719, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!722 = !{!717}
!723 = !DILocation(line: 214, column: 27, scope: !718, inlinedAt: !724)
!724 = !DILocation(line: 178, column: 58, scope: !522)
!725 = !DILocalVariable(name: "self", arg: 1, scope: !726, file: !383, line: 139, type: !714)
!726 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h2829e34d5ea61d6dE", scope: !331, file: !383, line: 139, type: !709, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !727, retainedNodes: !728)
!727 = !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h2829e34d5ea61d6dE", scope: !331, file: !383, line: 139, type: !709, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!728 = !{!725}
!729 = !DILocation(line: 139, column: 24, scope: !726, inlinedAt: !730)
!730 = !DILocation(line: 216, column: 76, scope: !718, inlinedAt: !724)
!731 = !DILocation(line: 176, column: 42, scope: !522)
!732 = !DILocation(line: 517, column: 39, scope: !560, inlinedAt: !567)
!733 = !DILocalVariable(name: "self", arg: 1, scope: !734, file: !439, line: 325, type: !440)
!734 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hf5bbc53ff474d4c5E", scope: !440, file: !439, line: 325, type: !443, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, declaration: !445, retainedNodes: !735)
!735 = !{!733}
!736 = !DILocation(line: 325, column: 25, scope: !734, inlinedAt: !737)
!737 = !DILocation(line: 519, column: 75, scope: !560, inlinedAt: !567)
!738 = !DILocation(line: 181, column: 21, scope: !533)
!739 = !DILocation(line: 1947, column: 15, scope: !642, inlinedAt: !668)
!740 = !DILocation(line: 1207, column: 21, scope: !600, inlinedAt: !638)
!741 = !DILocation(line: 129, column: 9, scope: !708, inlinedAt: !716)
!742 = !DILocation(line: 180, column: 13, scope: !531)
!743 = !DILocalVariable(name: "len", arg: 2, scope: !744, file: !439, line: 517, type: !9)
!744 = distinct !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17ha51c5e9403184addE", scope: !342, file: !439, line: 517, type: !561, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, declaration: !563, retainedNodes: !745)
!745 = !{!746, !743}
!746 = !DILocalVariable(name: "data", arg: 1, scope: !744, file: !439, line: 517, type: !440)
!747 = !DILocation(line: 517, column: 57, scope: !744, inlinedAt: !748)
!748 = !DILocation(line: 183, column: 20, scope: !535)
!749 = !DILocalVariable(name: "len", arg: 2, scope: !750, file: !251, line: 773, type: !9)
!750 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17h46b453a32f815837E", scope: !42, file: !251, line: 773, type: !570, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !751)
!751 = !{!752, !749}
!752 = !DILocalVariable(name: "data", arg: 1, scope: !750, file: !251, line: 773, type: !277)
!753 = !DILocation(line: 773, column: 56, scope: !750, inlinedAt: !754)
!754 = !DILocation(line: 519, column: 38, scope: !744, inlinedAt: !748)
!755 = !DILocalVariable(name: "metadata", arg: 2, scope: !756, file: !578, line: 130, type: !9)
!756 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17he7cc933f7cef7d1cE", scope: !579, file: !578, line: 128, type: !580, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !757)
!757 = !{!758, !755}
!758 = !DILocalVariable(name: "data_address", arg: 1, scope: !756, file: !578, line: 129, type: !294)
!759 = !DILocation(line: 130, column: 5, scope: !756, inlinedAt: !760)
!760 = !DILocation(line: 774, column: 5, scope: !750, inlinedAt: !754)
!761 = !DILocation(line: 177, column: 9, scope: !522)
!762 = !DILocation(line: 140, column: 9, scope: !726, inlinedAt: !730)
!763 = !DILocalVariable(name: "self", arg: 1, scope: !764, file: !395, line: 95, type: !337)
!764 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17he732dae8f944f7ccE", scope: !337, file: !395, line: 95, type: !765, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !767, retainedNodes: !768)
!765 = !DISubroutineType(types: !766)
!766 = !{!9, !337}
!767 = !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17he732dae8f944f7ccE", scope: !337, file: !395, line: 95, type: !765, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!768 = !{!763}
!769 = !DILocation(line: 95, column: 27, scope: !764, inlinedAt: !770)
!770 = !DILocation(line: 140, column: 20, scope: !726, inlinedAt: !730)
!771 = !DILocation(line: 96, column: 9, scope: !764, inlinedAt: !770)
!772 = !DILocalVariable(name: "addr", arg: 1, scope: !773, file: !251, line: 600, type: !9)
!773 = distinct !DISubprogram(name: "invalid_mut<u8>", linkageName: "_ZN4core3ptr11invalid_mut17hcf539ad30193a795E", scope: !42, file: !251, line: 600, type: !774, scopeLine: 600, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !776)
!774 = !DISubroutineType(types: !775)
!775 = !{!277, !9}
!776 = !{!772}
!777 = !DILocation(line: 600, column: 29, scope: !773, inlinedAt: !778)
!778 = !DILocation(line: 216, column: 41, scope: !718, inlinedAt: !724)
!779 = !DILocation(line: 606, column: 14, scope: !773, inlinedAt: !778)
!780 = !DILocalVariable(name: "ptr", arg: 1, scope: !781, file: !439, line: 197, type: !277)
!781 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h3901febd003fcbc5E", scope: !440, file: !439, line: 197, type: !496, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, declaration: !498, retainedNodes: !782)
!782 = !{!780}
!783 = !DILocation(line: 197, column: 39, scope: !781, inlinedAt: !784)
!784 = !DILocation(line: 216, column: 18, scope: !718, inlinedAt: !724)
!785 = !DILocalVariable(name: "ptr", arg: 1, scope: !786, file: !439, line: 200, type: !277)
!786 = !DILexicalBlockFile(scope: !787, file: !439, discriminator: 0)
!787 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17had0f71916dfe744bE", scope: !505, file: !405, line: 2507, type: !507, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !788)
!788 = !{!785}
!789 = !DILocation(line: 200, column: 13, scope: !786, inlinedAt: !790)
!790 = !DILocation(line: 2519, column: 13, scope: !791, inlinedAt: !784)
!791 = !DILexicalBlockFile(scope: !781, file: !405, discriminator: 0)
!792 = !DILocalVariable(name: "self", arg: 1, scope: !793, file: !259, line: 34, type: !277)
!793 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hcf9cdcb4b0b5813fE", scope: !260, file: !259, line: 34, type: !275, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !794)
!794 = !{!792}
!795 = !DILocation(line: 34, column: 26, scope: !793, inlinedAt: !796)
!796 = !DILocation(line: 200, column: 138, scope: !786, inlinedAt: !790)
!797 = !DILocation(line: 201, column: 13, scope: !781, inlinedAt: !784)
!798 = !DILocation(line: 326, column: 9, scope: !734, inlinedAt: !737)
!799 = !DILocation(line: 773, column: 42, scope: !569, inlinedAt: !575)
!800 = !DILocalVariable(name: "self", arg: 1, scope: !801, file: !259, line: 58, type: !277)
!801 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h5b66972ce2ed9c14E", scope: !260, file: !259, line: 58, type: !292, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !296, retainedNodes: !802)
!802 = !{!800}
!803 = !DILocation(line: 58, column: 26, scope: !801, inlinedAt: !804)
!804 = !DILocation(line: 774, column: 29, scope: !569, inlinedAt: !575)
!805 = !DILocation(line: 59, column: 9, scope: !801, inlinedAt: !804)
!806 = !DILocation(line: 129, column: 5, scope: !577, inlinedAt: !585)
!807 = !DILocation(line: 135, column: 36, scope: !577, inlinedAt: !585)
!808 = !DILocation(line: 135, column: 14, scope: !577, inlinedAt: !585)
!809 = !DILocalVariable(name: "ptr", arg: 1, scope: !810, file: !439, line: 197, type: !476)
!810 = distinct !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h3143c70b9b4bc405E", scope: !342, file: !439, line: 197, type: !811, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, declaration: !813, retainedNodes: !814)
!811 = !DISubroutineType(types: !812)
!812 = !{!342, !476}
!813 = !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h3143c70b9b4bc405E", scope: !342, file: !439, line: 197, type: !811, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !286)
!814 = !{!809}
!815 = !DILocation(line: 197, column: 39, scope: !810, inlinedAt: !816)
!816 = !DILocation(line: 519, column: 18, scope: !560, inlinedAt: !567)
!817 = !DILocalVariable(name: "ptr", arg: 1, scope: !818, file: !439, line: 200, type: !476)
!818 = !DILexicalBlockFile(scope: !819, file: !439, discriminator: 0)
!819 = distinct !DISubprogram(name: "runtime<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h50218e25c5554addE", scope: !505, file: !405, line: 2507, type: !820, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !822)
!820 = !DISubroutineType(types: !821)
!821 = !{null, !476}
!822 = !{!817}
!823 = !DILocation(line: 200, column: 13, scope: !818, inlinedAt: !824)
!824 = !DILocation(line: 2519, column: 13, scope: !825, inlinedAt: !816)
!825 = !DILexicalBlockFile(scope: !810, file: !405, discriminator: 0)
!826 = !DILocalVariable(name: "self", arg: 1, scope: !827, file: !259, line: 34, type: !476)
!827 = distinct !DISubprogram(name: "is_null<[u8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h022ac0256c77719aE", scope: !260, file: !259, line: 34, type: !828, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !830)
!828 = !DISubroutineType(types: !829)
!829 = !{!264, !476}
!830 = !{!826}
!831 = !DILocation(line: 34, column: 26, scope: !827, inlinedAt: !832)
!832 = !DILocation(line: 200, column: 138, scope: !818, inlinedAt: !824)
!833 = !DILocation(line: 201, column: 13, scope: !810, inlinedAt: !816)
!834 = !DILocation(line: 178, column: 18, scope: !522)
!835 = !DILocation(line: 178, column: 72, scope: !522)
!836 = !DILocation(line: 181, column: 34, scope: !531)
!837 = !DILocation(line: 186, column: 6, scope: !522)
!838 = !DILocation(line: 181, column: 79, scope: !531)
!839 = !DILocation(line: 92, column: 21, scope: !593, inlinedAt: !598)
!840 = !DILocalVariable(name: "self", scope: !841, file: !383, line: 128, type: !714, align: 8)
!841 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h379b3d678607d966E", scope: !331, file: !383, line: 128, type: !709, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !712, retainedNodes: !842)
!842 = !{!840}
!843 = !DILocation(line: 128, column: 23, scope: !841, inlinedAt: !844)
!844 = !DILocation(line: 98, column: 29, scope: !593, inlinedAt: !598)
!845 = !DILocalVariable(name: "self", scope: !846, file: !383, line: 139, type: !714, align: 8)
!846 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h2829e34d5ea61d6dE", scope: !331, file: !383, line: 139, type: !709, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !727, retainedNodes: !847)
!847 = !{!845}
!848 = !DILocation(line: 139, column: 24, scope: !846, inlinedAt: !849)
!849 = !DILocation(line: 98, column: 44, scope: !593, inlinedAt: !598)
!850 = !DILocalVariable(name: "self", arg: 1, scope: !851, file: !395, line: 95, type: !337)
!851 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17he732dae8f944f7ccE", scope: !337, file: !395, line: 95, type: !765, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !767, retainedNodes: !852)
!852 = !{!850}
!853 = !DILocation(line: 95, column: 27, scope: !851, inlinedAt: !854)
!854 = !DILocation(line: 140, column: 20, scope: !846, inlinedAt: !849)
!855 = !DILocation(line: 1543, column: 9, scope: !587, inlinedAt: !592)
!856 = !DILocation(line: 96, column: 9, scope: !851, inlinedAt: !854)
!857 = !DILocation(line: 98, column: 9, scope: !593, inlinedAt: !598)
!858 = !DILocation(line: 181, column: 31, scope: !531)
!859 = !DILocation(line: 181, column: 56, scope: !531)
!860 = !DILocalVariable(name: "layout", scope: !861, file: !321, line: 169, type: !331, align: 8)
!861 = distinct !DISubprogram(name: "alloc_zeroed", linkageName: "_ZN5alloc5alloc12alloc_zeroed17hc66af292d32a95e2E", scope: !322, file: !321, line: 169, type: !594, scopeLine: 169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !862)
!862 = !{!860}
!863 = !DILocation(line: 169, column: 28, scope: !861, inlinedAt: !864)
!864 = !DILocation(line: 181, column: 43, scope: !531)
!865 = !DILocalVariable(name: "self", scope: !866, file: !383, line: 128, type: !714, align: 8)
!866 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h379b3d678607d966E", scope: !331, file: !383, line: 128, type: !709, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !712, retainedNodes: !867)
!867 = !{!865}
!868 = !DILocation(line: 128, column: 23, scope: !866, inlinedAt: !869)
!869 = !DILocation(line: 170, column: 41, scope: !861, inlinedAt: !864)
!870 = !DILocalVariable(name: "self", scope: !871, file: !383, line: 139, type: !714, align: 8)
!871 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h2829e34d5ea61d6dE", scope: !331, file: !383, line: 139, type: !709, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !727, retainedNodes: !872)
!872 = !{!870}
!873 = !DILocation(line: 139, column: 24, scope: !871, inlinedAt: !874)
!874 = !DILocation(line: 170, column: 56, scope: !861, inlinedAt: !864)
!875 = !DILocalVariable(name: "self", arg: 1, scope: !876, file: !395, line: 95, type: !337)
!876 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17he732dae8f944f7ccE", scope: !337, file: !395, line: 95, type: !765, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !767, retainedNodes: !877)
!877 = !{!875}
!878 = !DILocation(line: 95, column: 27, scope: !876, inlinedAt: !879)
!879 = !DILocation(line: 140, column: 20, scope: !871, inlinedAt: !874)
!880 = !DILocation(line: 96, column: 9, scope: !876, inlinedAt: !879)
!881 = !DILocation(line: 170, column: 14, scope: !861, inlinedAt: !864)
!882 = !DILocation(line: 182, column: 40, scope: !533)
!883 = !DILocalVariable(name: "ptr", arg: 1, scope: !884, file: !439, line: 222, type: !277)
!884 = distinct !DISubprogram(name: "new<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$3new17h13be4ccb61217120E", scope: !440, file: !439, line: 222, type: !885, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, declaration: !887, retainedNodes: !888)
!885 = !DISubroutineType(types: !886)
!886 = !{!602, !277}
!887 = !DISubprogram(name: "new<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$3new17h13be4ccb61217120E", scope: !440, file: !439, line: 222, type: !885, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !286)
!888 = !{!883}
!889 = !DILocation(line: 222, column: 22, scope: !884, inlinedAt: !668)
!890 = !DILocalVariable(name: "self", arg: 1, scope: !891, file: !259, line: 34, type: !277)
!891 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hcf9cdcb4b0b5813fE", scope: !260, file: !259, line: 34, type: !275, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !892)
!892 = !{!890}
!893 = !DILocation(line: 34, column: 26, scope: !891, inlinedAt: !894)
!894 = !DILocation(line: 223, column: 17, scope: !884, inlinedAt: !668)
!895 = !DILocalVariable(name: "ptr", arg: 1, scope: !896, file: !259, line: 36, type: !277)
!896 = distinct !DISubprogram(name: "runtime_impl", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null12runtime_impl17h69dfb44fc5cd1b3fE", scope: !274, file: !259, line: 36, type: !275, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !897)
!897 = !{!895}
!898 = !DILocation(line: 36, column: 25, scope: !896, inlinedAt: !899)
!899 = !DILocation(line: 51, column: 18, scope: !891, inlinedAt: !894)
!900 = !DILocalVariable(name: "self", arg: 1, scope: !901, file: !259, line: 210, type: !277)
!901 = distinct !DISubprogram(name: "addr<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4addr17hdfe32007e8968864E", scope: !260, file: !259, line: 210, type: !283, scopeLine: 210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !902)
!902 = !{!900}
!903 = !DILocation(line: 210, column: 17, scope: !901, inlinedAt: !904)
!904 = !DILocation(line: 37, column: 17, scope: !896, inlinedAt: !899)
!905 = !DILocalVariable(name: "self", arg: 1, scope: !906, file: !259, line: 58, type: !277)
!906 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h5b66972ce2ed9c14E", scope: !260, file: !259, line: 58, type: !292, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !296, retainedNodes: !907)
!907 = !{!905}
!908 = !DILocation(line: 58, column: 26, scope: !906, inlinedAt: !909)
!909 = !DILocation(line: 214, column: 38, scope: !901, inlinedAt: !904)
!910 = !DILocalVariable(name: "ptr", arg: 1, scope: !911, file: !439, line: 197, type: !277)
!911 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h3901febd003fcbc5E", scope: !440, file: !439, line: 197, type: !496, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, declaration: !498, retainedNodes: !912)
!912 = !{!910}
!913 = !DILocation(line: 197, column: 39, scope: !911, inlinedAt: !914)
!914 = !DILocation(line: 225, column: 27, scope: !884, inlinedAt: !668)
!915 = !DILocalVariable(name: "ptr", arg: 1, scope: !916, file: !439, line: 200, type: !277)
!916 = !DILexicalBlockFile(scope: !917, file: !439, discriminator: 0)
!917 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17had0f71916dfe744bE", scope: !505, file: !405, line: 2507, type: !507, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !918)
!918 = !{!915}
!919 = !DILocation(line: 200, column: 13, scope: !916, inlinedAt: !920)
!920 = !DILocation(line: 2519, column: 13, scope: !921, inlinedAt: !914)
!921 = !DILexicalBlockFile(scope: !911, file: !405, discriminator: 0)
!922 = !DILocalVariable(name: "self", arg: 1, scope: !923, file: !259, line: 34, type: !277)
!923 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hcf9cdcb4b0b5813fE", scope: !260, file: !259, line: 34, type: !275, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !924)
!924 = !{!922}
!925 = !DILocation(line: 34, column: 26, scope: !923, inlinedAt: !926)
!926 = !DILocation(line: 200, column: 138, scope: !916, inlinedAt: !920)
!927 = !DILocation(line: 214, column: 18, scope: !901, inlinedAt: !904)
!928 = !DILocation(line: 37, column: 13, scope: !896, inlinedAt: !899)
!929 = !DILocation(line: 223, column: 12, scope: !884, inlinedAt: !668)
!930 = !DILocation(line: 227, column: 13, scope: !884, inlinedAt: !668)
!931 = !DILocation(line: 223, column: 9, scope: !884, inlinedAt: !668)
!932 = !DILocation(line: 201, column: 13, scope: !911, inlinedAt: !914)
!933 = !DILocation(line: 225, column: 13, scope: !884, inlinedAt: !668)
!934 = !DILocation(line: 1208, column: 15, scope: !600, inlinedAt: !638)
!935 = !DILocation(line: 1208, column: 9, scope: !600, inlinedAt: !638)
!936 = !DILocation(line: 1210, column: 21, scope: !600, inlinedAt: !638)
!937 = !DILocation(line: 1210, column: 28, scope: !600, inlinedAt: !638)
!938 = !DILocation(line: 1209, column: 18, scope: !600, inlinedAt: !638)
!939 = !DILocation(line: 1209, column: 18, scope: !636, inlinedAt: !638)
!940 = !DILocation(line: 1209, column: 24, scope: !636, inlinedAt: !638)
!941 = !DILocation(line: 1209, column: 28, scope: !600, inlinedAt: !638)
!942 = !DILocation(line: 1948, column: 15, scope: !642, inlinedAt: !668)
!943 = !DILocation(line: 1948, column: 9, scope: !642, inlinedAt: !668)
!944 = !DILocation(line: 1949, column: 16, scope: !642, inlinedAt: !668)
!945 = !DILocation(line: 1949, column: 16, scope: !666, inlinedAt: !668)
!946 = !DILocation(line: 1949, column: 22, scope: !666, inlinedAt: !668)
!947 = !DILocation(line: 1949, column: 45, scope: !642, inlinedAt: !668)
!948 = !DILocation(line: 1950, column: 23, scope: !640, inlinedAt: !668)
!949 = !DILocation(line: 1950, column: 48, scope: !642, inlinedAt: !668)
!950 = !DILocation(line: 182, column: 21, scope: !535)
!951 = !DILocation(line: 182, column: 27, scope: !557)
!952 = !DILocation(line: 517, column: 39, scope: !744, inlinedAt: !748)
!953 = !DILocalVariable(name: "self", arg: 1, scope: !954, file: !439, line: 325, type: !440)
!954 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hf5bbc53ff474d4c5E", scope: !440, file: !439, line: 325, type: !443, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, declaration: !445, retainedNodes: !955)
!955 = !{!953}
!956 = !DILocation(line: 325, column: 25, scope: !954, inlinedAt: !957)
!957 = !DILocation(line: 519, column: 75, scope: !744, inlinedAt: !748)
!958 = !DILocation(line: 326, column: 9, scope: !954, inlinedAt: !957)
!959 = !DILocation(line: 773, column: 42, scope: !750, inlinedAt: !754)
!960 = !DILocalVariable(name: "self", arg: 1, scope: !961, file: !259, line: 58, type: !277)
!961 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h5b66972ce2ed9c14E", scope: !260, file: !259, line: 58, type: !292, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !296, retainedNodes: !962)
!962 = !{!960}
!963 = !DILocation(line: 58, column: 26, scope: !961, inlinedAt: !964)
!964 = !DILocation(line: 774, column: 29, scope: !750, inlinedAt: !754)
!965 = !DILocation(line: 59, column: 9, scope: !961, inlinedAt: !964)
!966 = !DILocation(line: 129, column: 5, scope: !756, inlinedAt: !760)
!967 = !DILocation(line: 135, column: 36, scope: !756, inlinedAt: !760)
!968 = !DILocation(line: 135, column: 14, scope: !756, inlinedAt: !760)
!969 = !DILocalVariable(name: "ptr", arg: 1, scope: !970, file: !439, line: 197, type: !476)
!970 = distinct !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h3143c70b9b4bc405E", scope: !342, file: !439, line: 197, type: !811, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, declaration: !813, retainedNodes: !971)
!971 = !{!969}
!972 = !DILocation(line: 197, column: 39, scope: !970, inlinedAt: !973)
!973 = !DILocation(line: 519, column: 18, scope: !744, inlinedAt: !748)
!974 = !DILocalVariable(name: "ptr", arg: 1, scope: !975, file: !439, line: 200, type: !476)
!975 = !DILexicalBlockFile(scope: !976, file: !439, discriminator: 0)
!976 = distinct !DISubprogram(name: "runtime<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h50218e25c5554addE", scope: !505, file: !405, line: 2507, type: !820, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !977)
!977 = !{!974}
!978 = !DILocation(line: 200, column: 13, scope: !975, inlinedAt: !979)
!979 = !DILocation(line: 2519, column: 13, scope: !980, inlinedAt: !973)
!980 = !DILexicalBlockFile(scope: !970, file: !405, discriminator: 0)
!981 = !DILocalVariable(name: "self", arg: 1, scope: !982, file: !259, line: 34, type: !476)
!982 = distinct !DISubprogram(name: "is_null<[u8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h022ac0256c77719aE", scope: !260, file: !259, line: 34, type: !828, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !983)
!983 = !{!981}
!984 = !DILocation(line: 34, column: 26, scope: !982, inlinedAt: !985)
!985 = !DILocation(line: 200, column: 138, scope: !975, inlinedAt: !979)
!986 = !DILocation(line: 201, column: 13, scope: !970, inlinedAt: !973)
!987 = !DILocation(line: 183, column: 17, scope: !535)
!988 = !DILocation(line: 184, column: 13, scope: !522)
!989 = !DILocation(line: 1961, column: 23, scope: !688, inlinedAt: !692)
!990 = distinct !DISubprogram(name: "from_raw<[u8; 16]>", linkageName: "_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17hb35c69ff25c416cdE", scope: !992, file: !991, line: 950, type: !994, scopeLine: 950, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !999, retainedNodes: !997)
!991 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/boxed.rs", directory: "", checksumkind: CSK_MD5, checksum: "220b829ed773aa995e7e1275cc5f1b0b")
!992 = !DINamespace(name: "{impl#6}", scope: !993)
!993 = !DINamespace(name: "boxed", scope: !323)
!994 = !DISubroutineType(types: !995)
!995 = !{!210, !996}
!996 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut [u8; 16]", baseType: !211, size: 64, align: 64, dwarfAddressSpace: 0)
!997 = !{!998}
!998 = !DILocalVariable(name: "raw", arg: 1, scope: !990, file: !991, line: 950, type: !996)
!999 = !{!1000}
!1000 = !DITemplateTypeParameter(name: "T", type: !211)
!1001 = !DILocalVariable(name: "alloc", scope: !1002, file: !991, line: 1006, type: !375, align: 1)
!1002 = distinct !DISubprogram(name: "from_raw_in<[u8; 16], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$11from_raw_in17h2a07fb4678abf167E", scope: !1003, file: !991, line: 1006, type: !1004, scopeLine: 1006, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1008, retainedNodes: !1006)
!1003 = !DINamespace(name: "{impl#7}", scope: !993)
!1004 = !DISubroutineType(types: !1005)
!1005 = !{!210, !996, !375}
!1006 = !{!1007, !1001}
!1007 = !DILocalVariable(name: "raw", arg: 1, scope: !1002, file: !991, line: 1006, type: !996)
!1008 = !{!1000, !1009}
!1009 = !DITemplateTypeParameter(name: "A", type: !375)
!1010 = !DILocation(line: 1006, column: 50, scope: !1002, inlinedAt: !1011)
!1011 = !DILocation(line: 951, column: 18, scope: !990)
!1012 = !DILocation(line: 950, column: 28, scope: !990)
!1013 = !DILocation(line: 1006, column: 37, scope: !1002, inlinedAt: !1011)
!1014 = !DILocalVariable(name: "ptr", arg: 1, scope: !1015, file: !1016, line: 88, type: !996)
!1015 = distinct !DISubprogram(name: "new_unchecked<[u8; 16]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17hb584835ab728e6c7E", scope: !1017, file: !1016, line: 88, type: !1028, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !999, declaration: !1030, retainedNodes: !1031)
!1016 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/unique.rs", directory: "", checksumkind: CSK_MD5, checksum: "b03d94b280bcfecff8d78a47d618956e")
!1017 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<[u8; 16]>", scope: !1018, file: !2, size: 64, align: 64, elements: !1019, templateParams: !999, identifier: "bd50b90068ece56c7738b806e4051e30")
!1018 = !DINamespace(name: "unique", scope: !42)
!1019 = !{!1020, !1025}
!1020 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !1017, file: !2, baseType: !1021, size: 64, align: 64)
!1021 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<[u8; 16]>", scope: !343, file: !2, size: 64, align: 64, elements: !1022, templateParams: !999, identifier: "9528226582af2306ee7fdfe6b91a1372")
!1022 = !{!1023}
!1023 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !1021, file: !2, baseType: !1024, size: 64, align: 64)
!1024 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const [u8; 16]", baseType: !211, size: 64, align: 64, dwarfAddressSpace: 0)
!1025 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !1017, file: !2, baseType: !1026, align: 8)
!1026 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<[u8; 16]>", scope: !1027, file: !2, align: 8, elements: !23, templateParams: !999, identifier: "524dbef2e754fd2b482431fa2d4e82b2")
!1027 = !DINamespace(name: "marker", scope: !35)
!1028 = !DISubroutineType(types: !1029)
!1029 = !{!1017, !996}
!1030 = !DISubprogram(name: "new_unchecked<[u8; 16]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17hb584835ab728e6c7E", scope: !1017, file: !1016, line: 88, type: !1028, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !999)
!1031 = !{!1014}
!1032 = !DILocation(line: 88, column: 39, scope: !1015, inlinedAt: !1033)
!1033 = !DILocation(line: 1007, column: 22, scope: !1002, inlinedAt: !1011)
!1034 = !DILocalVariable(name: "ptr", arg: 1, scope: !1035, file: !439, line: 197, type: !996)
!1035 = distinct !DISubprogram(name: "new_unchecked<[u8; 16]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h8e9ef69bc6a88e41E", scope: !1021, file: !439, line: 197, type: !1036, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !999, declaration: !1038, retainedNodes: !1039)
!1036 = !DISubroutineType(types: !1037)
!1037 = !{!1021, !996}
!1038 = !DISubprogram(name: "new_unchecked<[u8; 16]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h8e9ef69bc6a88e41E", scope: !1021, file: !439, line: 197, type: !1036, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !999)
!1039 = !{!1034}
!1040 = !DILocation(line: 197, column: 39, scope: !1035, inlinedAt: !1041)
!1041 = !DILocation(line: 90, column: 36, scope: !1015, inlinedAt: !1033)
!1042 = !DILocalVariable(name: "ptr", arg: 1, scope: !1043, file: !439, line: 200, type: !996)
!1043 = !DILexicalBlockFile(scope: !1044, file: !439, discriminator: 0)
!1044 = distinct !DISubprogram(name: "runtime<[u8; 16]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h33002d5c0cf8ad8eE", scope: !505, file: !405, line: 2507, type: !1045, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !999, retainedNodes: !1047)
!1045 = !DISubroutineType(types: !1046)
!1046 = !{null, !996}
!1047 = !{!1042}
!1048 = !DILocation(line: 200, column: 13, scope: !1043, inlinedAt: !1049)
!1049 = !DILocation(line: 2519, column: 13, scope: !1050, inlinedAt: !1041)
!1050 = !DILexicalBlockFile(scope: !1035, file: !405, discriminator: 0)
!1051 = !DILocalVariable(name: "self", arg: 1, scope: !1052, file: !259, line: 34, type: !996)
!1052 = distinct !DISubprogram(name: "is_null<[u8; 16]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17he2888a9ec501f22aE", scope: !260, file: !259, line: 34, type: !1053, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !999, retainedNodes: !1055)
!1053 = !DISubroutineType(types: !1054)
!1054 = !{!264, !996}
!1055 = !{!1051}
!1056 = !DILocation(line: 34, column: 26, scope: !1052, inlinedAt: !1057)
!1057 = !DILocation(line: 200, column: 138, scope: !1043, inlinedAt: !1049)
!1058 = !DILocation(line: 201, column: 13, scope: !1035, inlinedAt: !1041)
!1059 = !DILocation(line: 90, column: 18, scope: !1015, inlinedAt: !1033)
!1060 = !DILocation(line: 1007, column: 9, scope: !1002, inlinedAt: !1011)
!1061 = !DILocation(line: 952, column: 6, scope: !990)
!1062 = !{i64 1}
!1063 = distinct !DISubprogram(name: "into_raw<[u8; 16], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17h7e249040d002d7acE", scope: !1003, file: !991, line: 1051, type: !1064, scopeLine: 1051, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1008, retainedNodes: !1066)
!1064 = !DISubroutineType(types: !1065)
!1065 = !{!996, !210}
!1066 = !{!1067}
!1067 = !DILocalVariable(name: "b", arg: 1, scope: !1063, file: !991, line: 1051, type: !210)
!1068 = !DILocation(line: 1051, column: 21, scope: !1063)
!1069 = !DILocalVariable(name: "b", arg: 1, scope: !1070, file: !991, line: 1103, type: !210)
!1070 = distinct !DISubprogram(name: "into_raw_with_allocator<[u8; 16], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$23into_raw_with_allocator17h7d955ba92c01ef4cE", scope: !1003, file: !991, line: 1103, type: !1071, scopeLine: 1103, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1008, retainedNodes: !1077)
!1071 = !DISubroutineType(types: !1072)
!1072 = !{!1073, !210}
!1073 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(*mut [u8; 16], alloc::alloc::Global)", file: !2, size: 64, align: 64, elements: !1074, templateParams: !23, identifier: "c39635fe2c082fe96156ebfe3e19f81")
!1074 = !{!1075, !1076}
!1075 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !1073, file: !2, baseType: !996, size: 64, align: 64)
!1076 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !1073, file: !2, baseType: !375, align: 8, offset: 64)
!1077 = !{!1069, !1078, !1080}
!1078 = !DILocalVariable(name: "leaked", scope: !1079, file: !991, line: 1104, type: !1017, align: 8)
!1079 = distinct !DILexicalBlock(scope: !1070, file: !991, line: 1104, column: 9)
!1080 = !DILocalVariable(name: "alloc", scope: !1079, file: !991, line: 1104, type: !375, align: 1)
!1081 = !DILocation(line: 1103, column: 36, scope: !1070, inlinedAt: !1082)
!1082 = !DILocation(line: 1052, column: 9, scope: !1063)
!1083 = !DILocalVariable(name: "b", arg: 1, scope: !1084, file: !991, line: 1115, type: !210)
!1084 = distinct !DISubprogram(name: "into_unique<[u8; 16], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$11into_unique17hb9cdbc751cd6bdf0E", scope: !1003, file: !991, line: 1115, type: !1085, scopeLine: 1115, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1008, retainedNodes: !1091)
!1085 = !DISubroutineType(types: !1086)
!1086 = !{!1087, !210}
!1087 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(core::ptr::unique::Unique<[u8; 16]>, alloc::alloc::Global)", file: !2, size: 64, align: 64, elements: !1088, templateParams: !23, identifier: "b140e38d3ca83526c45fd6376c1f608a")
!1088 = !{!1089, !1090}
!1089 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !1087, file: !2, baseType: !1017, size: 64, align: 64)
!1090 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !1087, file: !2, baseType: !375, align: 8, offset: 64)
!1091 = !{!1083, !1092}
!1092 = !DILocalVariable(name: "alloc", scope: !1093, file: !991, line: 1121, type: !375, align: 1)
!1093 = distinct !DILexicalBlock(scope: !1084, file: !991, line: 1121, column: 9)
!1094 = !DILocation(line: 1115, column: 24, scope: !1084, inlinedAt: !1095)
!1095 = !DILocation(line: 1104, column: 31, scope: !1070, inlinedAt: !1082)
!1096 = !DILocalVariable(name: "src", scope: !1097, file: !251, line: 1146, type: !1104, align: 8)
!1097 = distinct !DISubprogram(name: "read<alloc::alloc::Global>", linkageName: "_ZN4core3ptr4read17hf6c4124865952062E", scope: !42, file: !251, line: 1146, type: !1098, scopeLine: 1146, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1102, retainedNodes: !1101)
!1098 = !DISubroutineType(types: !1099)
!1099 = !{null, !1100}
!1100 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const alloc::alloc::Global", baseType: !375, size: 64, align: 64, dwarfAddressSpace: 0)
!1101 = !{!1096}
!1102 = !{!1103}
!1103 = !DITemplateTypeParameter(name: "T", type: !375)
!1104 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::alloc::Global", baseType: !375, size: 64, align: 64, dwarfAddressSpace: 0)
!1105 = !DILocation(line: 1146, column: 29, scope: !1097, inlinedAt: !1106)
!1106 = !DILocation(line: 1121, column: 30, scope: !1084, inlinedAt: !1095)
!1107 = !DILocalVariable(name: "b", arg: 1, scope: !1108, file: !991, line: 1174, type: !210)
!1108 = distinct !DISubprogram(name: "leak<[u8; 16], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$4leak17h6cbeb5a00b74de56E", scope: !1003, file: !991, line: 1174, type: !1109, scopeLine: 1174, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1008, retainedNodes: !1112)
!1109 = !DISubroutineType(types: !1110)
!1110 = !{!1111, !210}
!1111 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut [u8; 16]", baseType: !211, size: 64, align: 64, dwarfAddressSpace: 0)
!1112 = !{!1107}
!1113 = !DILocation(line: 1174, column: 21, scope: !1108, inlinedAt: !1114)
!1114 = !DILocation(line: 1122, column: 23, scope: !1093, inlinedAt: !1095)
!1115 = !DILocalVariable(name: "value", arg: 1, scope: !1116, file: !1117, line: 70, type: !210)
!1116 = distinct !DISubprogram(name: "new<alloc::boxed::Box<[u8; 16], alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17h4376f9f6d0473334E", scope: !1118, file: !1117, line: 70, type: !1122, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !216, declaration: !1124, retainedNodes: !1125)
!1117 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/manually_drop.rs", directory: "", checksumkind: CSK_MD5, checksum: "757172e61d55c773a9468e6d26f74706")
!1118 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ManuallyDrop<alloc::boxed::Box<[u8; 16], alloc::alloc::Global>>", scope: !1119, file: !2, size: 64, align: 64, elements: !1120, templateParams: !216, identifier: "bb22e63af9890035f3095d2326fc5632")
!1119 = !DINamespace(name: "manually_drop", scope: !207)
!1120 = !{!1121}
!1121 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !1118, file: !2, baseType: !210, size: 64, align: 64)
!1122 = !DISubroutineType(types: !1123)
!1123 = !{!1118, !210}
!1124 = !DISubprogram(name: "new<alloc::boxed::Box<[u8; 16], alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17h4376f9f6d0473334E", scope: !1118, file: !1117, line: 70, type: !1122, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !216)
!1125 = !{!1115}
!1126 = !DILocation(line: 70, column: 22, scope: !1116, inlinedAt: !1127)
!1127 = !DILocation(line: 1178, column: 24, scope: !1108, inlinedAt: !1114)
!1128 = !DILocation(line: 1104, column: 22, scope: !1079, inlinedAt: !1082)
!1129 = !DILocation(line: 1121, column: 13, scope: !1093, inlinedAt: !1095)
!1130 = !DILocalVariable(name: "self", arg: 1, scope: !1131, file: !1117, line: 152, type: !1138)
!1131 = distinct !DISubprogram(name: "deref<alloc::boxed::Box<[u8; 16], alloc::alloc::Global>>", linkageName: "_ZN91_$LT$core..mem..manually_drop..ManuallyDrop$LT$T$GT$$u20$as$u20$core..ops..deref..Deref$GT$5deref17hc13ab9b65422ccabE", scope: !1132, file: !1117, line: 152, type: !1133, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !216, retainedNodes: !1137)
!1132 = !DINamespace(name: "{impl#2}", scope: !1119)
!1133 = !DISubroutineType(types: !1134)
!1134 = !{!1135, !1136}
!1135 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::boxed::Box<[u8; 16], alloc::alloc::Global>", baseType: !210, size: 64, align: 64, dwarfAddressSpace: 0)
!1136 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<[u8; 16], alloc::alloc::Global>>", baseType: !1118, size: 64, align: 64, dwarfAddressSpace: 0)
!1137 = !{!1130}
!1138 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<[u8; 16], alloc::alloc::Global>>", baseType: !1118, size: 64, align: 64, dwarfAddressSpace: 0)
!1139 = !DILocation(line: 152, column: 14, scope: !1131, inlinedAt: !1127)
!1140 = !DILocalVariable(name: "self", scope: !1141, file: !1016, line: 106, type: !1017, align: 8)
!1141 = distinct !DISubprogram(name: "as_ptr<[u8; 16]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h4dcdd37d83f9325aE", scope: !1017, file: !1016, line: 106, type: !1142, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !999, declaration: !1144, retainedNodes: !1145)
!1142 = !DISubroutineType(types: !1143)
!1143 = !{!996, !1017}
!1144 = !DISubprogram(name: "as_ptr<[u8; 16]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h4dcdd37d83f9325aE", scope: !1017, file: !1016, line: 106, type: !1142, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !999)
!1145 = !{!1140}
!1146 = !DILocation(line: 106, column: 25, scope: !1141, inlinedAt: !1147)
!1147 = !DILocation(line: 1178, column: 52, scope: !1108, inlinedAt: !1114)
!1148 = !DILocation(line: 1104, column: 14, scope: !1079, inlinedAt: !1082)
!1149 = !DILocalVariable(name: "pointer", arg: 1, scope: !1150, file: !1016, line: 194, type: !1021)
!1150 = distinct !DISubprogram(name: "from<[u8; 16]>", linkageName: "_ZN119_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..non_null..NonNull$LT$T$GT$$GT$$GT$4from17h9c2a98bcf5d4b34dE", scope: !1151, file: !1016, line: 194, type: !1152, scopeLine: 194, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !999, retainedNodes: !1154)
!1151 = !DINamespace(name: "{impl#11}", scope: !1018)
!1152 = !DISubroutineType(types: !1153)
!1153 = !{!1017, !1021}
!1154 = !{!1149}
!1155 = !DILocation(line: 194, column: 13, scope: !1150, inlinedAt: !1156)
!1156 = !DILocation(line: 184, column: 9, scope: !1157, inlinedAt: !1163)
!1157 = distinct !DISubprogram(name: "from<[u8; 16]>", linkageName: "_ZN95_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17h448e29b9b80a15d3E", scope: !1158, file: !1016, line: 183, type: !1159, scopeLine: 183, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !999, retainedNodes: !1161)
!1158 = !DINamespace(name: "{impl#10}", scope: !1018)
!1159 = !DISubroutineType(types: !1160)
!1160 = !{!1017, !1111}
!1161 = !{!1162}
!1162 = !DILocalVariable(name: "reference", arg: 1, scope: !1157, file: !1016, line: 183, type: !996)
!1163 = !DILocation(line: 1122, column: 10, scope: !1093, inlinedAt: !1095)
!1164 = !DILocalVariable(name: "self", scope: !1165, file: !1016, line: 106, type: !1017, align: 8)
!1165 = distinct !DISubprogram(name: "as_ptr<[u8; 16]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h4dcdd37d83f9325aE", scope: !1017, file: !1016, line: 106, type: !1142, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !999, declaration: !1144, retainedNodes: !1166)
!1166 = !{!1164}
!1167 = !DILocation(line: 106, column: 25, scope: !1165, inlinedAt: !1168)
!1168 = !DILocation(line: 1105, column: 17, scope: !1079, inlinedAt: !1082)
!1169 = !DILocalVariable(name: "self", arg: 1, scope: !1170, file: !439, line: 325, type: !1021)
!1170 = distinct !DISubprogram(name: "as_ptr<[u8; 16]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h94b569169385ff7dE", scope: !1021, file: !439, line: 325, type: !1171, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !999, declaration: !1173, retainedNodes: !1174)
!1171 = !DISubroutineType(types: !1172)
!1172 = !{!996, !1021}
!1173 = !DISubprogram(name: "as_ptr<[u8; 16]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h94b569169385ff7dE", scope: !1021, file: !439, line: 325, type: !1171, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !999)
!1174 = !{!1169}
!1175 = !DILocation(line: 325, column: 25, scope: !1170, inlinedAt: !1176)
!1176 = !DILocation(line: 107, column: 22, scope: !1165, inlinedAt: !1168)
!1177 = !DILocation(line: 71, column: 9, scope: !1116, inlinedAt: !1127)
!1178 = !DILocalVariable(name: "self", arg: 1, scope: !1179, file: !439, line: 325, type: !1021)
!1179 = distinct !DISubprogram(name: "as_ptr<[u8; 16]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h94b569169385ff7dE", scope: !1021, file: !439, line: 325, type: !1171, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !999, declaration: !1173, retainedNodes: !1180)
!1180 = !{!1178}
!1181 = !DILocation(line: 325, column: 25, scope: !1179, inlinedAt: !1182)
!1182 = !DILocation(line: 107, column: 22, scope: !1141, inlinedAt: !1147)
!1183 = !DILocation(line: 326, column: 9, scope: !1179, inlinedAt: !1182)
!1184 = !DILocation(line: 183, column: 13, scope: !1157, inlinedAt: !1163)
!1185 = !DILocalVariable(name: "reference", arg: 1, scope: !1186, file: !439, line: 809, type: !996)
!1186 = distinct !DISubprogram(name: "from<[u8; 16]>", linkageName: "_ZN98_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17h298d3d343840db7aE", scope: !1187, file: !439, line: 809, type: !1188, scopeLine: 809, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !999, retainedNodes: !1190)
!1187 = !DINamespace(name: "{impl#17}", scope: !343)
!1188 = !DISubroutineType(types: !1189)
!1189 = !{!1021, !1111}
!1190 = !{!1185}
!1191 = !DILocation(line: 809, column: 13, scope: !1186, inlinedAt: !1192)
!1192 = !DILocation(line: 184, column: 20, scope: !1157, inlinedAt: !1163)
!1193 = !DILocation(line: 811, column: 18, scope: !1186, inlinedAt: !1192)
!1194 = !DILocation(line: 326, column: 9, scope: !1170, inlinedAt: !1176)
!1195 = !DILocation(line: 1105, column: 9, scope: !1079, inlinedAt: !1082)
!1196 = !DILocation(line: 1053, column: 6, scope: !1063)
!1197 = distinct !DISubprogram(name: "deallocate", linkageName: "_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h5d7ee61c5473cae6E", scope: !353, file: !321, line: 250, type: !1198, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1200)
!1198 = !DISubroutineType(types: !1199)
!1199 = !{null, !374, !440, !331}
!1200 = !{!1201, !1202, !1203}
!1201 = !DILocalVariable(name: "self", arg: 1, scope: !1197, file: !321, line: 250, type: !374)
!1202 = !DILocalVariable(name: "ptr", arg: 2, scope: !1197, file: !321, line: 250, type: !440)
!1203 = !DILocalVariable(name: "layout", arg: 3, scope: !1197, file: !321, line: 250, type: !331)
!1204 = !DILocation(line: 250, column: 26, scope: !1197)
!1205 = !DILocation(line: 250, column: 33, scope: !1197)
!1206 = !DILocalVariable(name: "self", arg: 1, scope: !1207, file: !439, line: 325, type: !440)
!1207 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hf5bbc53ff474d4c5E", scope: !440, file: !439, line: 325, type: !443, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, declaration: !445, retainedNodes: !1208)
!1208 = !{!1206}
!1209 = !DILocation(line: 325, column: 25, scope: !1207, inlinedAt: !1210)
!1210 = !DILocation(line: 254, column: 34, scope: !1197)
!1211 = !DILocation(line: 250, column: 51, scope: !1197)
!1212 = !DILocalVariable(name: "self", arg: 1, scope: !1213, file: !383, line: 128, type: !714)
!1213 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h379b3d678607d966E", scope: !331, file: !383, line: 128, type: !709, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !712, retainedNodes: !1214)
!1214 = !{!1212}
!1215 = !DILocation(line: 128, column: 23, scope: !1213, inlinedAt: !1216)
!1216 = !DILocation(line: 251, column: 19, scope: !1197)
!1217 = !DILocation(line: 251, column: 12, scope: !1197)
!1218 = !DILocation(line: 251, column: 9, scope: !1197)
!1219 = !DILocation(line: 326, column: 9, scope: !1207, inlinedAt: !1210)
!1220 = !DILocalVariable(name: "ptr", arg: 1, scope: !1221, file: !321, line: 116, type: !277)
!1221 = distinct !DISubprogram(name: "dealloc", linkageName: "_ZN5alloc5alloc7dealloc17hc7edfead85c40fcdE", scope: !322, file: !321, line: 116, type: !1222, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1224)
!1222 = !DISubroutineType(types: !1223)
!1223 = !{null, !277, !331}
!1224 = !{!1220, !1225}
!1225 = !DILocalVariable(name: "layout", scope: !1221, file: !321, line: 116, type: !331, align: 8)
!1226 = !DILocation(line: 116, column: 23, scope: !1221, inlinedAt: !1227)
!1227 = !DILocation(line: 254, column: 22, scope: !1197)
!1228 = !DILocation(line: 254, column: 44, scope: !1197)
!1229 = !DILocation(line: 116, column: 37, scope: !1221, inlinedAt: !1227)
!1230 = !DILocalVariable(name: "self", scope: !1231, file: !383, line: 128, type: !714, align: 8)
!1231 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h379b3d678607d966E", scope: !331, file: !383, line: 128, type: !709, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !712, retainedNodes: !1232)
!1232 = !{!1230}
!1233 = !DILocation(line: 128, column: 23, scope: !1231, inlinedAt: !1234)
!1234 = !DILocation(line: 117, column: 41, scope: !1221, inlinedAt: !1227)
!1235 = !DILocalVariable(name: "self", scope: !1236, file: !383, line: 139, type: !714, align: 8)
!1236 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h2829e34d5ea61d6dE", scope: !331, file: !383, line: 139, type: !709, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !727, retainedNodes: !1237)
!1237 = !{!1235}
!1238 = !DILocation(line: 139, column: 24, scope: !1236, inlinedAt: !1239)
!1239 = !DILocation(line: 117, column: 56, scope: !1221, inlinedAt: !1227)
!1240 = !DILocalVariable(name: "self", arg: 1, scope: !1241, file: !395, line: 95, type: !337)
!1241 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17he732dae8f944f7ccE", scope: !337, file: !395, line: 95, type: !765, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !767, retainedNodes: !1242)
!1242 = !{!1240}
!1243 = !DILocation(line: 95, column: 27, scope: !1241, inlinedAt: !1244)
!1244 = !DILocation(line: 140, column: 20, scope: !1236, inlinedAt: !1239)
!1245 = !DILocation(line: 96, column: 9, scope: !1241, inlinedAt: !1244)
!1246 = !DILocation(line: 117, column: 14, scope: !1221, inlinedAt: !1227)
!1247 = !DILocation(line: 256, column: 6, scope: !1197)
!1248 = distinct !DISubprogram(name: "drop<[u8; 16], alloc::alloc::Global>", linkageName: "_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h5f4f15dc047d1485E", scope: !1249, file: !991, line: 1227, type: !1250, scopeLine: 1227, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1008, retainedNodes: !1253)
!1249 = !DINamespace(name: "{impl#8}", scope: !993)
!1250 = !DISubroutineType(types: !1251)
!1251 = !{null, !1252}
!1252 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::boxed::Box<[u8; 16], alloc::alloc::Global>", baseType: !210, size: 64, align: 64, dwarfAddressSpace: 0)
!1253 = !{!1254, !1255, !1257}
!1254 = !DILocalVariable(name: "self", arg: 1, scope: !1248, file: !991, line: 1227, type: !1252)
!1255 = !DILocalVariable(name: "ptr", scope: !1256, file: !991, line: 1230, type: !1017, align: 8)
!1256 = distinct !DILexicalBlock(scope: !1248, file: !991, line: 1230, column: 9)
!1257 = !DILocalVariable(name: "layout", scope: !1258, file: !991, line: 1233, type: !331, align: 8)
!1258 = distinct !DILexicalBlock(scope: !1256, file: !991, line: 1233, column: 13)
!1259 = !DILocation(line: 1227, column: 13, scope: !1248)
!1260 = !DILocation(line: 1233, column: 17, scope: !1258)
!1261 = !DILocalVariable(name: "self", arg: 1, scope: !1262, file: !383, line: 128, type: !714)
!1262 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h379b3d678607d966E", scope: !331, file: !383, line: 128, type: !709, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !712, retainedNodes: !1263)
!1263 = !{!1261}
!1264 = !DILocation(line: 128, column: 23, scope: !1262, inlinedAt: !1265)
!1265 = !DILocation(line: 1234, column: 23, scope: !1258)
!1266 = !DILocalVariable(name: "self", arg: 1, scope: !1267, file: !439, line: 325, type: !440)
!1267 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hf5bbc53ff474d4c5E", scope: !440, file: !439, line: 325, type: !443, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, declaration: !445, retainedNodes: !1268)
!1268 = !{!1266}
!1269 = !DILocation(line: 325, column: 25, scope: !1267, inlinedAt: !1270)
!1270 = !DILocation(line: 142, column: 60, scope: !1271, inlinedAt: !1284)
!1271 = distinct !DISubprogram(name: "cast<[u8; 16], u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17h5a5b63432535360bE", scope: !1017, file: !1016, line: 139, type: !1272, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1280, declaration: !1279, retainedNodes: !1282)
!1272 = !DISubroutineType(types: !1273)
!1273 = !{!1274, !1017}
!1274 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<u8>", scope: !1018, file: !2, size: 64, align: 64, elements: !1275, templateParams: !286, identifier: "9f4a21bc1f200edf4d7a824b1100c8dd")
!1275 = !{!1276, !1277}
!1276 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !1274, file: !2, baseType: !440, size: 64, align: 64)
!1277 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !1274, file: !2, baseType: !1278, align: 8)
!1278 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<u8>", scope: !1027, file: !2, align: 8, elements: !23, templateParams: !286, identifier: "74c925ef05305f202bb19a00dc87a715")
!1279 = !DISubprogram(name: "cast<[u8; 16], u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17h5a5b63432535360bE", scope: !1017, file: !1016, line: 139, type: !1272, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1280)
!1280 = !{!1000, !1281}
!1281 = !DITemplateTypeParameter(name: "U", type: !36)
!1282 = !{!1283}
!1283 = !DILocalVariable(name: "self", scope: !1271, file: !1016, line: 139, type: !1017, align: 8)
!1284 = !DILocation(line: 1235, column: 50, scope: !1258)
!1285 = !DILocalVariable(name: "unique", scope: !1286, file: !439, line: 796, type: !1274, align: 8)
!1286 = distinct !DISubprogram(name: "from<u8>", linkageName: "_ZN119_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..unique..Unique$LT$T$GT$$GT$$GT$4from17h3e0b9999c43da305E", scope: !1287, file: !439, line: 796, type: !1288, scopeLine: 796, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !1290)
!1287 = !DINamespace(name: "{impl#16}", scope: !343)
!1288 = !DISubroutineType(types: !1289)
!1289 = !{!440, !1274}
!1290 = !{!1285}
!1291 = !DILocation(line: 796, column: 13, scope: !1286, inlinedAt: !1292)
!1292 = !DILocation(line: 1235, column: 35, scope: !1258)
!1293 = !DILocalVariable(name: "self", scope: !1294, file: !1016, line: 106, type: !1274, align: 8)
!1294 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hc0c2235f5c00e6c9E", scope: !1274, file: !1016, line: 106, type: !1295, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, declaration: !1297, retainedNodes: !1298)
!1295 = !DISubroutineType(types: !1296)
!1296 = !{!277, !1274}
!1297 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hc0c2235f5c00e6c9E", scope: !1274, file: !1016, line: 106, type: !1295, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !286)
!1298 = !{!1293}
!1299 = !DILocation(line: 106, column: 25, scope: !1294, inlinedAt: !1300)
!1300 = !DILocation(line: 799, column: 48, scope: !1286, inlinedAt: !1292)
!1301 = !DILocalVariable(name: "self", arg: 1, scope: !1302, file: !439, line: 325, type: !440)
!1302 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hf5bbc53ff474d4c5E", scope: !440, file: !439, line: 325, type: !443, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, declaration: !445, retainedNodes: !1303)
!1303 = !{!1301}
!1304 = !DILocation(line: 325, column: 25, scope: !1302, inlinedAt: !1305)
!1305 = !DILocation(line: 107, column: 22, scope: !1294, inlinedAt: !1300)
!1306 = !DILocation(line: 1230, column: 13, scope: !1256)
!1307 = !DILocalVariable(name: "self", scope: !1308, file: !1016, line: 106, type: !1017, align: 8)
!1308 = distinct !DISubprogram(name: "as_ptr<[u8; 16]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h4dcdd37d83f9325aE", scope: !1017, file: !1016, line: 106, type: !1142, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !999, declaration: !1144, retainedNodes: !1309)
!1309 = !{!1307}
!1310 = !DILocation(line: 106, column: 25, scope: !1308, inlinedAt: !1311)
!1311 = !DILocation(line: 1233, column: 52, scope: !1256)
!1312 = !DILocation(line: 139, column: 26, scope: !1271, inlinedAt: !1284)
!1313 = !DILocation(line: 1230, column: 19, scope: !1248)
!1314 = !DILocalVariable(name: "self", arg: 1, scope: !1315, file: !439, line: 325, type: !1021)
!1315 = distinct !DISubprogram(name: "as_ptr<[u8; 16]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h94b569169385ff7dE", scope: !1021, file: !439, line: 325, type: !1171, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !999, declaration: !1173, retainedNodes: !1316)
!1316 = !{!1314}
!1317 = !DILocation(line: 325, column: 25, scope: !1315, inlinedAt: !1318)
!1318 = !DILocation(line: 107, column: 22, scope: !1308, inlinedAt: !1311)
!1319 = !DILocalVariable(name: "self", arg: 1, scope: !1320, file: !439, line: 448, type: !1021)
!1320 = distinct !DISubprogram(name: "cast<[u8; 16], u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h24f760ea88c92b9eE", scope: !1021, file: !439, line: 448, type: !1321, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1280, declaration: !1323, retainedNodes: !1324)
!1321 = !DISubroutineType(types: !1322)
!1322 = !{!440, !1021}
!1323 = !DISubprogram(name: "cast<[u8; 16], u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h24f760ea88c92b9eE", scope: !1021, file: !439, line: 448, type: !1321, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1280)
!1324 = !{!1319}
!1325 = !DILocation(line: 448, column: 26, scope: !1320, inlinedAt: !1326)
!1326 = !DILocation(line: 142, column: 53, scope: !1271, inlinedAt: !1284)
!1327 = !DILocalVariable(name: "self", arg: 1, scope: !1328, file: !439, line: 325, type: !1021)
!1328 = distinct !DISubprogram(name: "as_ptr<[u8; 16]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h94b569169385ff7dE", scope: !1021, file: !439, line: 325, type: !1171, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !999, declaration: !1173, retainedNodes: !1329)
!1329 = !{!1327}
!1330 = !DILocation(line: 325, column: 25, scope: !1328, inlinedAt: !1331)
!1331 = !DILocation(line: 450, column: 46, scope: !1320, inlinedAt: !1326)
!1332 = !DILocation(line: 1233, column: 48, scope: !1256)
!1333 = !DILocalVariable(name: "t", arg: 1, scope: !1334, file: !383, line: 197, type: !1024)
!1334 = distinct !DISubprogram(name: "for_value_raw<[u8; 16]>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17h3eae5255e30d12eaE", scope: !331, file: !383, line: 197, type: !1335, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !999, declaration: !1337, retainedNodes: !1338)
!1335 = !DISubroutineType(types: !1336)
!1336 = !{!331, !1024}
!1337 = !DISubprogram(name: "for_value_raw<[u8; 16]>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17h3eae5255e30d12eaE", scope: !331, file: !383, line: 197, type: !1335, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !999)
!1338 = !{!1333, !1339, !1341}
!1339 = !DILocalVariable(name: "size", scope: !1340, file: !383, line: 199, type: !9, align: 8)
!1340 = distinct !DILexicalBlock(scope: !1334, file: !383, line: 199, column: 9)
!1341 = !DILocalVariable(name: "align", scope: !1340, file: !383, line: 199, type: !9, align: 8)
!1342 = !DILocation(line: 197, column: 50, scope: !1334, inlinedAt: !1343)
!1343 = !DILocation(line: 1233, column: 26, scope: !1256)
!1344 = !DILocalVariable(name: "val", arg: 1, scope: !1345, file: !206, line: 392, type: !1024)
!1345 = distinct !DISubprogram(name: "size_of_val_raw<[u8; 16]>", linkageName: "_ZN4core3mem15size_of_val_raw17h0921f307c366ea9eE", scope: !207, file: !206, line: 392, type: !1346, scopeLine: 392, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !999, retainedNodes: !1348)
!1346 = !DISubroutineType(types: !1347)
!1347 = !{!9, !1024}
!1348 = !{!1344}
!1349 = !DILocation(line: 392, column: 48, scope: !1345, inlinedAt: !1350)
!1350 = !DILocation(line: 199, column: 39, scope: !1334, inlinedAt: !1343)
!1351 = !DILocalVariable(name: "val", arg: 1, scope: !1352, file: !206, line: 534, type: !1024)
!1352 = distinct !DISubprogram(name: "align_of_val_raw<[u8; 16]>", linkageName: "_ZN4core3mem16align_of_val_raw17h0a15021d25e422dbE", scope: !207, file: !206, line: 534, type: !1346, scopeLine: 534, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !999, retainedNodes: !1353)
!1353 = !{!1351}
!1354 = !DILocation(line: 534, column: 49, scope: !1352, inlinedAt: !1355)
!1355 = !DILocation(line: 199, column: 64, scope: !1334, inlinedAt: !1343)
!1356 = !DILocation(line: 394, column: 14, scope: !1345, inlinedAt: !1350)
!1357 = !DILocation(line: 536, column: 14, scope: !1352, inlinedAt: !1355)
!1358 = !DILocation(line: 199, column: 38, scope: !1334, inlinedAt: !1343)
!1359 = !DILocation(line: 199, column: 14, scope: !1340, inlinedAt: !1343)
!1360 = !DILocalVariable(name: "size", arg: 1, scope: !1361, file: !383, line: 118, type: !9)
!1361 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h2699bb3c22992aa6E", scope: !331, file: !383, line: 118, type: !384, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !386, retainedNodes: !1362)
!1362 = !{!1360, !1363}
!1363 = !DILocalVariable(name: "align", arg: 2, scope: !1361, file: !383, line: 118, type: !9)
!1364 = !DILocation(line: 118, column: 51, scope: !1361, inlinedAt: !1365)
!1365 = !DILocation(line: 201, column: 18, scope: !1340, inlinedAt: !1343)
!1366 = !DILocation(line: 199, column: 20, scope: !1340, inlinedAt: !1343)
!1367 = !DILocation(line: 118, column: 64, scope: !1361, inlinedAt: !1365)
!1368 = !DILocalVariable(name: "align", arg: 1, scope: !1369, file: !395, line: 77, type: !9)
!1369 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17hd838cea6e979f79dE", scope: !337, file: !395, line: 77, type: !396, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !398, retainedNodes: !1370)
!1370 = !{!1368}
!1371 = !DILocation(line: 77, column: 39, scope: !1369, inlinedAt: !1372)
!1372 = !DILocation(line: 120, column: 40, scope: !1361, inlinedAt: !1365)
!1373 = !DILocalVariable(name: "align", arg: 1, scope: !1374, file: !395, line: 80, type: !9)
!1374 = !DILexicalBlockFile(scope: !1375, file: !395, discriminator: 0)
!1375 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !406, file: !405, line: 2507, type: !408, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1376)
!1376 = !{!1373}
!1377 = !DILocation(line: 80, column: 13, scope: !1374, inlinedAt: !1378)
!1378 = !DILocation(line: 2519, column: 13, scope: !1379, inlinedAt: !1372)
!1379 = !DILexicalBlockFile(scope: !1369, file: !405, discriminator: 0)
!1380 = !DILocalVariable(name: "self", arg: 1, scope: !1381, file: !416, line: 1267, type: !9)
!1381 = !DILexicalBlockFile(scope: !1382, file: !416, discriminator: 0)
!1382 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !419, file: !418, line: 2169, type: !421, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1383)
!1383 = !{!1380}
!1384 = !DILocation(line: 1267, column: 5, scope: !1381, inlinedAt: !1385)
!1385 = !DILocation(line: 82, column: 41, scope: !1374, inlinedAt: !1378)
!1386 = !DILocalVariable(name: "self", arg: 1, scope: !1387, file: !416, line: 1267, type: !9)
!1387 = !DILexicalBlockFile(scope: !1388, file: !416, discriminator: 0)
!1388 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !419, file: !418, line: 106, type: !429, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1389)
!1389 = !{!1386}
!1390 = !DILocation(line: 1267, column: 5, scope: !1387, inlinedAt: !1391)
!1391 = !DILocation(line: 2170, column: 18, scope: !1382, inlinedAt: !1385)
!1392 = !DILocation(line: 120, column: 18, scope: !1361, inlinedAt: !1365)
!1393 = !DILocation(line: 129, column: 9, scope: !1262, inlinedAt: !1265)
!1394 = !DILocation(line: 1234, column: 16, scope: !1258)
!1395 = !DILocation(line: 1234, column: 13, scope: !1258)
!1396 = !DILocation(line: 450, column: 41, scope: !1320, inlinedAt: !1326)
!1397 = !DILocalVariable(name: "ptr", arg: 1, scope: !1398, file: !439, line: 197, type: !277)
!1398 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h3901febd003fcbc5E", scope: !440, file: !439, line: 197, type: !496, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, declaration: !498, retainedNodes: !1399)
!1399 = !{!1397}
!1400 = !DILocation(line: 197, column: 39, scope: !1398, inlinedAt: !1401)
!1401 = !DILocation(line: 450, column: 18, scope: !1320, inlinedAt: !1326)
!1402 = !DILocalVariable(name: "ptr", arg: 1, scope: !1403, file: !439, line: 200, type: !277)
!1403 = !DILexicalBlockFile(scope: !1404, file: !439, discriminator: 0)
!1404 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17had0f71916dfe744bE", scope: !505, file: !405, line: 2507, type: !507, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !1405)
!1405 = !{!1402}
!1406 = !DILocation(line: 200, column: 13, scope: !1403, inlinedAt: !1407)
!1407 = !DILocation(line: 2519, column: 13, scope: !1408, inlinedAt: !1401)
!1408 = !DILexicalBlockFile(scope: !1398, file: !405, discriminator: 0)
!1409 = !DILocalVariable(name: "self", arg: 1, scope: !1410, file: !259, line: 34, type: !277)
!1410 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hcf9cdcb4b0b5813fE", scope: !260, file: !259, line: 34, type: !275, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !1411)
!1411 = !{!1409}
!1412 = !DILocation(line: 34, column: 26, scope: !1410, inlinedAt: !1413)
!1413 = !DILocation(line: 200, column: 138, scope: !1403, inlinedAt: !1407)
!1414 = !DILocation(line: 201, column: 13, scope: !1398, inlinedAt: !1401)
!1415 = !DILocation(line: 326, column: 9, scope: !1267, inlinedAt: !1270)
!1416 = !DILocalVariable(name: "ptr", arg: 1, scope: !1417, file: !1016, line: 88, type: !277)
!1417 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h58612be99e0e4ce0E", scope: !1274, file: !1016, line: 88, type: !1418, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, declaration: !1420, retainedNodes: !1421)
!1418 = !DISubroutineType(types: !1419)
!1419 = !{!1274, !277}
!1420 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h58612be99e0e4ce0E", scope: !1274, file: !1016, line: 88, type: !1418, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !286)
!1421 = !{!1416}
!1422 = !DILocation(line: 88, column: 39, scope: !1417, inlinedAt: !1423)
!1423 = !DILocation(line: 142, column: 18, scope: !1271, inlinedAt: !1284)
!1424 = !DILocalVariable(name: "ptr", arg: 1, scope: !1425, file: !439, line: 197, type: !277)
!1425 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h3901febd003fcbc5E", scope: !440, file: !439, line: 197, type: !496, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, declaration: !498, retainedNodes: !1426)
!1426 = !{!1424}
!1427 = !DILocation(line: 197, column: 39, scope: !1425, inlinedAt: !1428)
!1428 = !DILocation(line: 90, column: 36, scope: !1417, inlinedAt: !1423)
!1429 = !DILocalVariable(name: "ptr", arg: 1, scope: !1430, file: !439, line: 200, type: !277)
!1430 = !DILexicalBlockFile(scope: !1431, file: !439, discriminator: 0)
!1431 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17had0f71916dfe744bE", scope: !505, file: !405, line: 2507, type: !507, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !1432)
!1432 = !{!1429}
!1433 = !DILocation(line: 200, column: 13, scope: !1430, inlinedAt: !1434)
!1434 = !DILocation(line: 2519, column: 13, scope: !1435, inlinedAt: !1428)
!1435 = !DILexicalBlockFile(scope: !1425, file: !405, discriminator: 0)
!1436 = !DILocalVariable(name: "self", arg: 1, scope: !1437, file: !259, line: 34, type: !277)
!1437 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hcf9cdcb4b0b5813fE", scope: !260, file: !259, line: 34, type: !275, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !1438)
!1438 = !{!1436}
!1439 = !DILocation(line: 34, column: 26, scope: !1437, inlinedAt: !1440)
!1440 = !DILocation(line: 200, column: 138, scope: !1430, inlinedAt: !1434)
!1441 = !DILocation(line: 201, column: 13, scope: !1425, inlinedAt: !1428)
!1442 = !DILocation(line: 326, column: 9, scope: !1302, inlinedAt: !1305)
!1443 = !DILocalVariable(name: "ptr", arg: 1, scope: !1444, file: !439, line: 197, type: !277)
!1444 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h3901febd003fcbc5E", scope: !440, file: !439, line: 197, type: !496, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, declaration: !498, retainedNodes: !1445)
!1445 = !{!1443}
!1446 = !DILocation(line: 197, column: 39, scope: !1444, inlinedAt: !1447)
!1447 = !DILocation(line: 799, column: 18, scope: !1286, inlinedAt: !1292)
!1448 = !DILocalVariable(name: "ptr", arg: 1, scope: !1449, file: !439, line: 200, type: !277)
!1449 = !DILexicalBlockFile(scope: !1450, file: !439, discriminator: 0)
!1450 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17had0f71916dfe744bE", scope: !505, file: !405, line: 2507, type: !507, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !1451)
!1451 = !{!1448}
!1452 = !DILocation(line: 200, column: 13, scope: !1449, inlinedAt: !1453)
!1453 = !DILocation(line: 2519, column: 13, scope: !1454, inlinedAt: !1447)
!1454 = !DILexicalBlockFile(scope: !1444, file: !405, discriminator: 0)
!1455 = !DILocalVariable(name: "self", arg: 1, scope: !1456, file: !259, line: 34, type: !277)
!1456 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hcf9cdcb4b0b5813fE", scope: !260, file: !259, line: 34, type: !275, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !1457)
!1457 = !{!1455}
!1458 = !DILocation(line: 34, column: 26, scope: !1456, inlinedAt: !1459)
!1459 = !DILocation(line: 200, column: 138, scope: !1449, inlinedAt: !1453)
!1460 = !DILocation(line: 201, column: 13, scope: !1444, inlinedAt: !1447)
!1461 = !DILocation(line: 1235, column: 17, scope: !1258)
!1462 = !DILocation(line: 1238, column: 6, scope: !1248)
!1463 = distinct !DISubprogram(name: "main", linkageName: "_ZN36b20k_rust_box_realloc_mismatch_scope4main17h54f806c97e8b9f55E", scope: !1465, file: !1464, line: 3, type: !21, scopeLine: 3, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !30, templateParams: !23, retainedNodes: !1466)
!1464 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "e23363e3c986dc85cceda3c574b0b694")
!1465 = !DINamespace(name: "b20k_rust_box_realloc_mismatch_scope", scope: null)
!1466 = !{!1467, !1469}
!1467 = !DILocalVariable(name: "p", scope: !1468, file: !1464, line: 3, type: !996, align: 8)
!1468 = distinct !DILexicalBlock(scope: !1463, file: !1464, line: 3, column: 12)
!1469 = !DILocalVariable(name: "q", scope: !1470, file: !1464, line: 3, type: !265, align: 8)
!1470 = distinct !DILexicalBlock(scope: !1468, file: !1464, line: 3, column: 62)
!1471 = !DILocation(line: 215, column: 16, scope: !1472, inlinedAt: !1478)
!1472 = distinct !DISubprogram(name: "new<[u8; 16]>", linkageName: "_ZN5alloc5boxed12Box$LT$T$GT$3new17ha83251b6877f1911E", scope: !1473, file: !991, line: 215, type: !1474, scopeLine: 215, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !999, retainedNodes: !1476)
!1473 = !DINamespace(name: "{impl#0}", scope: !993)
!1474 = !DISubroutineType(types: !1475)
!1475 = !{!210, !211}
!1476 = !{!1477}
!1477 = !DILocalVariable(name: "x", arg: 1, scope: !1472, file: !991, line: 215, type: !211)
!1478 = distinct !DILocation(line: 3, column: 32, scope: !1463)
!1479 = !DILocation(line: 3, column: 41, scope: !1463)
!1480 = !DILocation(line: 217, column: 9, scope: !1472, inlinedAt: !1478)
!1481 = !DILocation(line: 215, column: 5, scope: !1472, inlinedAt: !1478)
!1482 = !DILocation(line: 217, column: 18, scope: !1472, inlinedAt: !1478)
!1483 = !DILocation(line: 3, column: 18, scope: !1463)
!1484 = !DILocation(line: 3, column: 16, scope: !1468)
!1485 = !DILocalVariable(name: "self", arg: 1, scope: !1486, file: !259, line: 58, type: !996)
!1486 = distinct !DISubprogram(name: "cast<[u8; 16], core::ffi::c_void>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h5d7a7256a3a2e6beE", scope: !260, file: !259, line: 58, type: !1487, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1490, retainedNodes: !1489)
!1487 = !DISubroutineType(types: !1488)
!1488 = !{!265, !996}
!1489 = !{!1485}
!1490 = !{!1000, !1491}
!1491 = !DITemplateTypeParameter(name: "U", type: !33)
!1492 = !DILocation(line: 58, column: 26, scope: !1486, inlinedAt: !1493)
!1493 = distinct !DILocation(line: 3, column: 76, scope: !1468)
!1494 = !DILocation(line: 3, column: 68, scope: !1468)
!1495 = !DILocation(line: 3, column: 66, scope: !1470)
!1496 = !DILocation(line: 3, column: 103, scope: !1470)
!1497 = !DILocation(line: 3, column: 149, scope: !1470)
!1498 = !DILocation(line: 3, column: 121, scope: !1470)
!1499 = !DILocation(line: 3, column: 116, scope: !1470)
!1500 = !DILocation(line: 3, column: 163, scope: !1463)
