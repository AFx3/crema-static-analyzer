; ModuleID = '/tmp/project/target/debug/deps/b58_memmove_zero_extent_return_alias-69c3968d0dca5a4a.ll'
source_filename = "4kpxlafiw79welaz"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::ptr::metadata::PtrRepr<[u8]>" = type { [2 x i64] }
%"core::alloc::AllocError" = type {}
%"core::result::Result<core::convert::Infallible, core::alloc::AllocError>::Err" = type { %"core::alloc::AllocError" }
%"alloc::alloc::Global" = type {}
%"core::marker::PhantomData<[u8; 8]>" = type {}
%"core::marker::PhantomData<u8>" = type {}

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hc272c036f16e2cb7E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h746c500bea01f47eE", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h4ade43455e8f0168E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h4ade43455e8f0168E" }>, align 8, !dbg !0
@alloc_38a9d1c1fccd92e612dd2762da060982 = private unnamed_addr constant <{}> zeroinitializer, align 1
@__rust_no_alloc_shim_is_unstable = external global i8
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: noinline nonlazybind uwtable
define internal void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17he42368aabec1a58fE(ptr %f) unnamed_addr #0 !dbg !110 {
start:
  %result.dbg.spill = alloca {}, align 1
  %f.dbg.spill = alloca ptr, align 8
  %dummy.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !123, metadata !DIExpression()), !dbg !131
  store ptr %f, ptr %f.dbg.spill, align 8, !dbg !131
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !117, metadata !DIExpression()), !dbg !133
  call void @llvm.dbg.declare(metadata ptr %result.dbg.spill, metadata !118, metadata !DIExpression()), !dbg !134
  call void @_ZN4core3ops8function6FnOnce9call_once17h368617aa858c5733E(ptr %f), !dbg !135
  call void asm sideeffect "", "~{memory}"(), !dbg !136, !srcloc !137
  ret void, !dbg !138
}

; Function Attrs: nonlazybind uwtable
define hidden i64 @_ZN3std2rt10lang_start17hdde3ff3e7ef218b8E(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !dbg !139 {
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
define internal i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h4ade43455e8f0168E"(ptr align 8 %_1) unnamed_addr #2 !dbg !162 {
start:
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca i8, align 1
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !168, metadata !DIExpression(DW_OP_deref)), !dbg !169
  %_4 = load ptr, ptr %_1, align 8, !dbg !170, !nonnull !23, !noundef !23
  call void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17he42368aabec1a58fE(ptr %_4), !dbg !171
  %self = call i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h33502231177b5ab0E"(), !dbg !171
  store i8 %self, ptr %self.dbg.spill, align 1, !dbg !171
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !172, metadata !DIExpression()), !dbg !190
  store ptr %self.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !171
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !192, metadata !DIExpression()), !dbg !201
  %_0 = zext i8 %self to i32, !dbg !203
  ret i32 %_0, !dbg !204
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3mem4drop17h1c1212c389c125a1E(ptr align 1 %0) unnamed_addr #2 !dbg !205 {
start:
  %_x = alloca ptr, align 8
  store ptr %0, ptr %_x, align 8
  call void @llvm.dbg.declare(metadata ptr %_x, metadata !215, metadata !DIExpression()), !dbg !218
  call void @"_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17ha4690fd31d00179dE"(ptr align 8 %_x), !dbg !219
  ret void, !dbg !220
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h746c500bea01f47eE"(ptr %_1) unnamed_addr #2 !dbg !221 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !230, metadata !DIExpression()), !dbg !235
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !231, metadata !DIExpression()), !dbg !235
  %0 = load ptr, ptr %_1, align 8, !dbg !235, !nonnull !23, !noundef !23
  %_0 = call i32 @_ZN4core3ops8function6FnOnce9call_once17hda64feb6feb7d317E(ptr %0), !dbg !235
  ret i32 %_0, !dbg !235
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3ops8function6FnOnce9call_once17h368617aa858c5733E(ptr %_1) unnamed_addr #2 !dbg !236 {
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
define internal i32 @_ZN4core3ops8function6FnOnce9call_once17hda64feb6feb7d317E(ptr %0) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !243 {
start:
  %1 = alloca { ptr, i32 }, align 8
  %_2 = alloca {}, align 1
  %_1 = alloca ptr, align 8
  store ptr %0, ptr %_1, align 8
  call void @llvm.dbg.declare(metadata ptr %_1, metadata !247, metadata !DIExpression()), !dbg !249
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !248, metadata !DIExpression()), !dbg !249
  %_0 = invoke i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h4ade43455e8f0168E"(ptr align 8 %_1)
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
define internal void @"_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17ha4690fd31d00179dE"(ptr align 8 %_1) unnamed_addr #1 personality ptr @rust_eh_personality !dbg !250 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !256, metadata !DIExpression()), !dbg !257
  %_6 = load ptr, ptr %_1, align 8, !dbg !257, !noundef !23
  br label %bb3, !dbg !257

bb3:                                              ; preds = %start
  call void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h21f74eea19f6a8d2E"(ptr align 8 %_1), !dbg !257
  ret void, !dbg !257

bb4:                                              ; No predecessors!
  invoke void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h21f74eea19f6a8d2E"(ptr align 8 %_1) #13
          to label %bb1 unwind label %terminate, !dbg !257

terminate:                                        ; preds = %bb4
  %1 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %2 = extractvalue { ptr, i32 } %1, 0
  %3 = extractvalue { ptr, i32 } %1, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #14, !dbg !257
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
define internal void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hc272c036f16e2cb7E"(ptr align 8 %_1) unnamed_addr #2 !dbg !258 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !262, metadata !DIExpression()), !dbg !265
  ret void, !dbg !265
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h33502231177b5ab0E"() unnamed_addr #2 !dbg !266 {
start:
  %_1.dbg.spill = alloca {}, align 1
  %self.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !271, metadata !DIExpression()), !dbg !273
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !272, metadata !DIExpression()), !dbg !273
  ret i8 0, !dbg !274
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @_ZN5alloc5alloc15exchange_malloc17he14d9f7341455df2E(i64 %size, i64 %align) unnamed_addr #2 !dbg !275 {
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
  store ptr @alloc_38a9d1c1fccd92e612dd2762da060982, ptr %self.dbg.spill, align 8, !dbg !309
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !335, metadata !DIExpression()), !dbg !309
  store i64 %size, ptr %size.dbg.spill, align 8, !dbg !309
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !283, metadata !DIExpression()), !dbg !338
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !339, metadata !DIExpression()), !dbg !347
  store i64 %align, ptr %align.dbg.spill, align 8, !dbg !309
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !284, metadata !DIExpression()), !dbg !349
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !346, metadata !DIExpression()), !dbg !350
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !351, metadata !DIExpression()), !dbg !358
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !360, metadata !DIExpression()), !dbg !369
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !372, metadata !DIExpression()), !dbg !383
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !385, metadata !DIExpression()), !dbg !392
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !285, metadata !DIExpression()), !dbg !394
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !336, metadata !DIExpression()), !dbg !395
  call void @llvm.dbg.declare(metadata ptr %self, metadata !396, metadata !DIExpression()), !dbg !406
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !415
  store i64 %size, ptr %0, align 8, !dbg !415
  store i64 %align, ptr %layout, align 8, !dbg !415
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !416
  %2 = load i64, ptr %1, align 8, !dbg !416, !range !417, !noundef !23
  %3 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !416
  %4 = load i64, ptr %3, align 8, !dbg !416, !noundef !23
  %5 = call { ptr, i64 } @_ZN5alloc5alloc6Global10alloc_impl17h15a79f2ae590a6d5E(ptr align 1 @alloc_38a9d1c1fccd92e612dd2762da060982, i64 %2, i64 %4, i1 zeroext false), !dbg !416
  store { ptr, i64 } %5, ptr %_4, align 8, !dbg !416
  %6 = load ptr, ptr %_4, align 8, !dbg !418, !noundef !23
  %7 = ptrtoint ptr %6 to i64, !dbg !418
  %8 = icmp eq i64 %7, 0, !dbg !418
  %_5 = select i1 %8, i64 1, i64 0, !dbg !418
  %9 = icmp eq i64 %_5, 0, !dbg !419
  br i1 %9, label %bb3, label %bb1, !dbg !419

bb3:                                              ; preds = %start
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_4, i32 0, i32 0, !dbg !420
  %ptr.0 = load ptr, ptr %10, align 8, !dbg !420, !nonnull !23, !noundef !23
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_4, i32 0, i32 1, !dbg !420
  %ptr.1 = load i64, ptr %11, align 8, !dbg !420, !noundef !23
  %12 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill, i32 0, i32 0, !dbg !420
  store ptr %ptr.0, ptr %12, align 8, !dbg !420
  %13 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill, i32 0, i32 1, !dbg !420
  store i64 %ptr.1, ptr %13, align 8, !dbg !420
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !296, metadata !DIExpression()), !dbg !421
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !413, metadata !DIExpression()), !dbg !422
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !423, metadata !DIExpression()), !dbg !429
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !431, metadata !DIExpression()), !dbg !441
  %14 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill1, i32 0, i32 0, !dbg !443
  store ptr %ptr.0, ptr %14, align 8, !dbg !443
  %15 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill1, i32 0, i32 1, !dbg !443
  store i64 %ptr.1, ptr %15, align 8, !dbg !443
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill1, metadata !444, metadata !DIExpression()), !dbg !452
  store ptr %ptr.0, ptr %ptr.dbg.spill2, align 8, !dbg !454
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !455, metadata !DIExpression()), !dbg !461
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !463, metadata !DIExpression()), !dbg !471
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !474, metadata !DIExpression()), !dbg !480
  store ptr %ptr.0, ptr %self, align 8, !dbg !482
  %_16 = load ptr, ptr %self, align 8, !dbg !483, !noundef !23
  ret ptr %_16, !dbg !484

bb1:                                              ; preds = %start
  %16 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !485
  %17 = load i64, ptr %16, align 8, !dbg !485, !range !417, !noundef !23
  %18 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !485
  %19 = load i64, ptr %18, align 8, !dbg !485, !noundef !23
  call void @_ZN5alloc5alloc18handle_alloc_error17h2f9582cde13fb799E(i64 %17, i64 %19) #15, !dbg !485
  unreachable, !dbg !485

bb2:                                              ; No predecessors!
  unreachable, !dbg !418
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, i64 } @_ZN5alloc5alloc6Global10alloc_impl17h15a79f2ae590a6d5E(ptr align 1 %self, i64 %layout.0, i64 %layout.1, i1 zeroext %zeroed) unnamed_addr #2 !dbg !486 {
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
  call void @llvm.dbg.declare(metadata ptr %residual.dbg.spill, metadata !500, metadata !DIExpression()), !dbg !522
  store i64 0, ptr %len.dbg.spill, align 8, !dbg !523
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !530, metadata !DIExpression()), !dbg !523
  store i64 0, ptr %len.dbg.spill1, align 8, !dbg !532
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill1, metadata !538, metadata !DIExpression()), !dbg !532
  store i64 0, ptr %metadata.dbg.spill, align 8, !dbg !540
  call void @llvm.dbg.declare(metadata ptr %metadata.dbg.spill, metadata !549, metadata !DIExpression()), !dbg !540
  store ptr @__rust_no_alloc_shim_is_unstable, ptr %src.dbg.spill, align 8, !dbg !551
  call void @llvm.dbg.declare(metadata ptr %src.dbg.spill, metadata !556, metadata !DIExpression()), !dbg !551
  call void @llvm.dbg.declare(metadata ptr %err.dbg.spill, metadata !564, metadata !DIExpression()), !dbg !602
  call void @llvm.dbg.declare(metadata ptr %e.dbg.spill, metadata !604, metadata !DIExpression()), !dbg !632
  call void @llvm.dbg.declare(metadata ptr %residual.dbg.spill2, metadata !634, metadata !DIExpression()), !dbg !656
  call void @llvm.dbg.declare(metadata ptr %e.dbg.spill3, metadata !652, metadata !DIExpression()), !dbg !658
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !659, metadata !DIExpression()), !dbg !668
  store ptr %self, ptr %self.dbg.spill, align 8, !dbg !668
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !491, metadata !DIExpression()), !dbg !670
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0, !dbg !668
  store i64 %layout.0, ptr %1, align 8, !dbg !668
  %2 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1, !dbg !668
  store i64 %layout.1, ptr %2, align 8, !dbg !668
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !492, metadata !DIExpression()), !dbg !671
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !668
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !672, metadata !DIExpression()), !dbg !680
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill4, align 8, !dbg !668
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill4, metadata !682, metadata !DIExpression()), !dbg !688
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill5, align 8, !dbg !668
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill5, metadata !690, metadata !DIExpression()), !dbg !694
  %3 = zext i1 %zeroed to i8, !dbg !668
  store i8 %3, ptr %zeroed.dbg.spill, align 1, !dbg !668
  call void @llvm.dbg.declare(metadata ptr %zeroed.dbg.spill, metadata !493, metadata !DIExpression()), !dbg !696
  call void @llvm.dbg.declare(metadata ptr %data, metadata !529, metadata !DIExpression()), !dbg !697
  call void @llvm.dbg.declare(metadata ptr %data, metadata !698, metadata !DIExpression()), !dbg !701
  call void @llvm.dbg.declare(metadata ptr %raw_ptr, metadata !496, metadata !DIExpression()), !dbg !703
  call void @llvm.dbg.declare(metadata ptr %self6, metadata !629, metadata !DIExpression()), !dbg !704
  call void @llvm.dbg.declare(metadata ptr %self7, metadata !599, metadata !DIExpression()), !dbg !705
  store i64 %layout.1, ptr %size.dbg.spill, align 8, !dbg !706
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !494, metadata !DIExpression()), !dbg !707
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !708, metadata !DIExpression()), !dbg !712
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !714, metadata !DIExpression()), !dbg !718
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !720, metadata !DIExpression()), !dbg !724
  %4 = icmp eq i64 %layout.1, 0, !dbg !726
  br i1 %4, label %bb2, label %bb1, !dbg !726

bb2:                                              ; preds = %start
  store i64 %layout.0, ptr %self.dbg.spill8, align 8, !dbg !727
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !728, metadata !DIExpression()), !dbg !734
  store i64 %layout.0, ptr %_18, align 8, !dbg !736
  %_19 = load i64, ptr %_18, align 8, !dbg !736, !range !417, !noundef !23
  %_20 = icmp uge i64 %_19, 1, !dbg !736
  %_21 = icmp ule i64 %_19, -9223372036854775808, !dbg !736
  %_22 = and i1 %_20, %_21, !dbg !736
  call void @llvm.assume(i1 %_22), !dbg !736
  store i64 %_19, ptr %addr.dbg.spill, align 8, !dbg !736
  call void @llvm.dbg.declare(metadata ptr %addr.dbg.spill, metadata !737, metadata !DIExpression()), !dbg !742
  %ptr = inttoptr i64 %_19 to ptr, !dbg !744
  store ptr %ptr, ptr %ptr.dbg.spill, align 8, !dbg !744
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !745, metadata !DIExpression()), !dbg !748
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !750, metadata !DIExpression()), !dbg !754
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !757, metadata !DIExpression()), !dbg !760
  store ptr %ptr, ptr %data, align 8, !dbg !762
  %_27 = load ptr, ptr %data, align 8, !dbg !763, !noundef !23
  store ptr %_27, ptr %data.dbg.spill, align 8, !dbg !763
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !537, metadata !DIExpression()), !dbg !764
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !765, metadata !DIExpression()), !dbg !772
  store ptr %_27, ptr %data_address.dbg.spill, align 8, !dbg !774
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill, metadata !548, metadata !DIExpression()), !dbg !775
  store ptr %_27, ptr %_30, align 8, !dbg !776
  %5 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 1, !dbg !776
  store i64 0, ptr %5, align 8, !dbg !776
  %6 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 0, !dbg !777
  %7 = load ptr, ptr %6, align 8, !dbg !777, !noundef !23
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 1, !dbg !777
  %9 = load i64, ptr %8, align 8, !dbg !777, !noundef !23
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 0, !dbg !777
  store ptr %7, ptr %10, align 8, !dbg !777
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 1, !dbg !777
  store i64 %9, ptr %11, align 8, !dbg !777
  %12 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 0, !dbg !777
  %ptr.0 = load ptr, ptr %12, align 8, !dbg !777, !noundef !23
  %13 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 1, !dbg !777
  %ptr.1 = load i64, ptr %13, align 8, !dbg !777, !noundef !23
  %14 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill9, i32 0, i32 0, !dbg !777
  store ptr %ptr.0, ptr %14, align 8, !dbg !777
  %15 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill9, i32 0, i32 1, !dbg !777
  store i64 %ptr.1, ptr %15, align 8, !dbg !777
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !778, metadata !DIExpression()), !dbg !784
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !786, metadata !DIExpression()), !dbg !792
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !795, metadata !DIExpression()), !dbg !800
  %16 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 0, !dbg !802
  store ptr %ptr.0, ptr %16, align 8, !dbg !802
  %17 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 1, !dbg !802
  store i64 %ptr.1, ptr %17, align 8, !dbg !802
  %18 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 0, !dbg !803
  %19 = load ptr, ptr %18, align 8, !dbg !803, !nonnull !23, !noundef !23
  %20 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 1, !dbg !803
  %21 = load i64, ptr %20, align 8, !dbg !803, !noundef !23
  %22 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !803
  store ptr %19, ptr %22, align 8, !dbg !803
  %23 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !803
  store i64 %21, ptr %23, align 8, !dbg !803
  br label %bb10, !dbg !804

bb1:                                              ; preds = %start
  br i1 %zeroed, label %bb3, label %bb4, !dbg !805

bb10:                                             ; preds = %bb9, %bb7, %bb2
  %24 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !806
  %25 = load ptr, ptr %24, align 8, !dbg !806, !noundef !23
  %26 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !806
  %27 = load i64, ptr %26, align 8, !dbg !806
  %28 = insertvalue { ptr, i64 } poison, ptr %25, 0, !dbg !806
  %29 = insertvalue { ptr, i64 } %28, i64 %27, 1, !dbg !806
  ret { ptr, i64 } %29, !dbg !806

bb4:                                              ; preds = %bb1
  store i64 %layout.1, ptr %layout.dbg.spill10, align 8, !dbg !807
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill10, metadata !562, metadata !DIExpression()), !dbg !808
  store ptr %layout.dbg.spill10, ptr %self.ref0.dbg.spill11, align 8, !dbg !807
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill11, metadata !809, metadata !DIExpression()), !dbg !812
  store ptr %layout.dbg.spill10, ptr %self.ref0.dbg.spill12, align 8, !dbg !807
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill12, metadata !814, metadata !DIExpression()), !dbg !817
  store i64 %layout.0, ptr %layout.dbg.spill13, align 8, !dbg !807
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill13, metadata !562, metadata !DIExpression()), !dbg !808
  store ptr %layout.dbg.spill13, ptr %self.ref0.dbg.spill14, align 8, !dbg !807
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill14, metadata !809, metadata !DIExpression()), !dbg !812
  store ptr %layout.dbg.spill13, ptr %self.ref0.dbg.spill15, align 8, !dbg !807
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill15, metadata !814, metadata !DIExpression()), !dbg !817
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill13, metadata !819, metadata !DIExpression()), !dbg !822
  %30 = load volatile i8, ptr @__rust_no_alloc_shim_is_unstable, align 1, !dbg !824
  store i8 %30, ptr %0, align 1, !dbg !824
  %_40 = load i8, ptr %0, align 1, !dbg !824, !noundef !23
  store i64 %layout.0, ptr %_44, align 8, !dbg !825
  %_45 = load i64, ptr %_44, align 8, !dbg !825, !range !417, !noundef !23
  %_46 = icmp uge i64 %_45, 1, !dbg !825
  %_47 = icmp ule i64 %_45, -9223372036854775808, !dbg !825
  %_48 = and i1 %_46, %_47, !dbg !825
  call void @llvm.assume(i1 %_48), !dbg !825
  %31 = call ptr @__rust_alloc(i64 %layout.1, i64 %_45) #16, !dbg !826
  store ptr %31, ptr %raw_ptr, align 8, !dbg !826
  br label %bb5, !dbg !827

bb3:                                              ; preds = %bb1
  store i64 %layout.1, ptr %layout.dbg.spill16, align 8, !dbg !828
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill16, metadata !829, metadata !DIExpression()), !dbg !832
  store ptr %layout.dbg.spill16, ptr %self.ref0.dbg.spill17, align 8, !dbg !828
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill17, metadata !834, metadata !DIExpression()), !dbg !837
  store ptr %layout.dbg.spill16, ptr %self.ref0.dbg.spill18, align 8, !dbg !828
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill18, metadata !839, metadata !DIExpression()), !dbg !842
  store i64 %layout.0, ptr %layout.dbg.spill19, align 8, !dbg !828
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill19, metadata !829, metadata !DIExpression()), !dbg !832
  store ptr %layout.dbg.spill19, ptr %self.ref0.dbg.spill20, align 8, !dbg !828
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill20, metadata !834, metadata !DIExpression()), !dbg !837
  store ptr %layout.dbg.spill19, ptr %self.ref0.dbg.spill21, align 8, !dbg !828
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill21, metadata !839, metadata !DIExpression()), !dbg !842
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill19, metadata !844, metadata !DIExpression()), !dbg !847
  store i64 %layout.0, ptr %_35, align 8, !dbg !849
  %_36 = load i64, ptr %_35, align 8, !dbg !849, !range !417, !noundef !23
  %_37 = icmp uge i64 %_36, 1, !dbg !849
  %_38 = icmp ule i64 %_36, -9223372036854775808, !dbg !849
  %_39 = and i1 %_37, %_38, !dbg !849
  call void @llvm.assume(i1 %_39), !dbg !849
  %32 = call ptr @__rust_alloc_zeroed(i64 %layout.1, i64 %_36) #16, !dbg !850
  store ptr %32, ptr %raw_ptr, align 8, !dbg !850
  br label %bb5, !dbg !827

bb5:                                              ; preds = %bb3, %bb4
  %ptr22 = load ptr, ptr %raw_ptr, align 8, !dbg !851, !noundef !23
  store ptr %ptr22, ptr %ptr.dbg.spill23, align 8, !dbg !851
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !852, metadata !DIExpression()), !dbg !858
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !859, metadata !DIExpression()), !dbg !862
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !864, metadata !DIExpression()), !dbg !868
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !870, metadata !DIExpression()), !dbg !875
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !877, metadata !DIExpression()), !dbg !880
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !882, metadata !DIExpression()), !dbg !885
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !887, metadata !DIExpression()), !dbg !891
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !894, metadata !DIExpression()), !dbg !897
  %_52 = ptrtoint ptr %ptr22 to i64, !dbg !899
  %_50 = icmp eq i64 %_52, 0, !dbg !900
  %_49 = xor i1 %_50, true, !dbg !901
  br i1 %_49, label %bb14, label %bb15, !dbg !901

bb15:                                             ; preds = %bb5
  store ptr null, ptr %self7, align 8, !dbg !902
  br label %bb16, !dbg !903

bb14:                                             ; preds = %bb5
  store ptr %ptr22, ptr %_51, align 8, !dbg !904
  %33 = load ptr, ptr %_51, align 8, !dbg !905, !nonnull !23, !noundef !23
  store ptr %33, ptr %self7, align 8, !dbg !905
  br label %bb16, !dbg !903

bb16:                                             ; preds = %bb14, %bb15
  %34 = load ptr, ptr %self7, align 8, !dbg !906, !noundef !23
  %35 = ptrtoint ptr %34 to i64, !dbg !906
  %36 = icmp eq i64 %35, 0, !dbg !906
  %_56 = select i1 %36, i64 0, i64 1, !dbg !906
  %37 = icmp eq i64 %_56, 0, !dbg !907
  br i1 %37, label %bb17, label %bb18, !dbg !907

bb17:                                             ; preds = %bb16
  store ptr null, ptr %self6, align 8, !dbg !908
  br label %bb19, !dbg !909

bb18:                                             ; preds = %bb16
  %v = load ptr, ptr %self7, align 8, !dbg !910, !nonnull !23, !noundef !23
  store ptr %v, ptr %v.dbg.spill, align 8, !dbg !910
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill, metadata !600, metadata !DIExpression()), !dbg !911
  store ptr %v, ptr %self6, align 8, !dbg !912
  br label %bb19, !dbg !913

bb19:                                             ; preds = %bb18, %bb17
  %38 = load ptr, ptr %self6, align 8, !dbg !914, !noundef !23
  %39 = ptrtoint ptr %38 to i64, !dbg !914
  %40 = icmp eq i64 %39, 0, !dbg !914
  %_58 = select i1 %40, i64 1, i64 0, !dbg !914
  %41 = icmp eq i64 %_58, 0, !dbg !915
  br i1 %41, label %bb21, label %bb20, !dbg !915

bb21:                                             ; preds = %bb19
  %v24 = load ptr, ptr %self6, align 8, !dbg !916, !nonnull !23, !noundef !23
  store ptr %v24, ptr %v.dbg.spill25, align 8, !dbg !916
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill25, metadata !630, metadata !DIExpression()), !dbg !917
  store ptr %v24, ptr %_8, align 8, !dbg !918
  br label %bb6, !dbg !919

bb20:                                             ; preds = %bb19
  store ptr null, ptr %_8, align 8, !dbg !920
  br label %bb6, !dbg !921

bb6:                                              ; preds = %bb20, %bb21
  %42 = load ptr, ptr %_8, align 8, !dbg !633, !noundef !23
  %43 = ptrtoint ptr %42 to i64, !dbg !633
  %44 = icmp eq i64 %43, 0, !dbg !633
  %_12 = select i1 %44, i64 1, i64 0, !dbg !633
  %45 = icmp eq i64 %_12, 0, !dbg !633
  br i1 %45, label %bb7, label %bb9, !dbg !633

bb7:                                              ; preds = %bb6
  %ptr26 = load ptr, ptr %_8, align 8, !dbg !633, !nonnull !23, !noundef !23
  store ptr %ptr26, ptr %ptr.dbg.spill27, align 8, !dbg !633
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !498, metadata !DIExpression()), !dbg !922
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !520, metadata !DIExpression()), !dbg !923
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !711, metadata !DIExpression()), !dbg !924
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !925, metadata !DIExpression()), !dbg !928
  store ptr %ptr26, ptr %data.dbg.spill28, align 8, !dbg !930
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill28, metadata !717, metadata !DIExpression()), !dbg !931
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill28, metadata !932, metadata !DIExpression()), !dbg !935
  store ptr %ptr26, ptr %data_address.dbg.spill29, align 8, !dbg !937
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill29, metadata !723, metadata !DIExpression()), !dbg !938
  store ptr %ptr26, ptr %_65, align 8, !dbg !939
  %46 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 1, !dbg !939
  store i64 %layout.1, ptr %46, align 8, !dbg !939
  %47 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 0, !dbg !940
  %48 = load ptr, ptr %47, align 8, !dbg !940, !noundef !23
  %49 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 1, !dbg !940
  %50 = load i64, ptr %49, align 8, !dbg !940, !noundef !23
  %51 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 0, !dbg !940
  store ptr %48, ptr %51, align 8, !dbg !940
  %52 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 1, !dbg !940
  store i64 %50, ptr %52, align 8, !dbg !940
  %53 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 0, !dbg !940
  %ptr.030 = load ptr, ptr %53, align 8, !dbg !940, !noundef !23
  %54 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 1, !dbg !940
  %ptr.131 = load i64, ptr %54, align 8, !dbg !940, !noundef !23
  %55 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill32, i32 0, i32 0, !dbg !940
  store ptr %ptr.030, ptr %55, align 8, !dbg !940
  %56 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill32, i32 0, i32 1, !dbg !940
  store i64 %ptr.131, ptr %56, align 8, !dbg !940
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !941, metadata !DIExpression()), !dbg !944
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !946, metadata !DIExpression()), !dbg !950
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !953, metadata !DIExpression()), !dbg !956
  %57 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !958
  store ptr %ptr.030, ptr %57, align 8, !dbg !958
  %58 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !958
  store i64 %ptr.131, ptr %58, align 8, !dbg !958
  %59 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !959
  %60 = load ptr, ptr %59, align 8, !dbg !959, !nonnull !23, !noundef !23
  %61 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !959
  %62 = load i64, ptr %61, align 8, !dbg !959, !noundef !23
  %63 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !959
  store ptr %60, ptr %63, align 8, !dbg !959
  %64 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !959
  store i64 %62, ptr %64, align 8, !dbg !959
  br label %bb10, !dbg !960

bb9:                                              ; preds = %bb6
  store ptr null, ptr %_0, align 8, !dbg !961
  br label %bb10, !dbg !806

bb8:                                              ; No predecessors!
  unreachable, !dbg !633
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal align 1 ptr @"_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17hb79ba0c02be8f3c9E"(ptr %raw) unnamed_addr #2 !dbg !962 {
start:
  %raw.dbg.spill = alloca ptr, align 8
  %_3 = alloca ptr, align 8
  %_2 = alloca ptr, align 8
  %_0 = alloca ptr, align 8
  %alloc.dbg.spill = alloca %"alloc::alloc::Global", align 1
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !973, metadata !DIExpression()), !dbg !982
  store ptr %raw, ptr %raw.dbg.spill, align 8, !dbg !982
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !970, metadata !DIExpression()), !dbg !984
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !979, metadata !DIExpression()), !dbg !985
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !986, metadata !DIExpression()), !dbg !1004
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !1006, metadata !DIExpression()), !dbg !1012
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !1014, metadata !DIExpression()), !dbg !1020
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !1023, metadata !DIExpression()), !dbg !1028
  store ptr %raw, ptr %_3, align 8, !dbg !1030
  %0 = load ptr, ptr %_3, align 8, !dbg !1031, !nonnull !23, !noundef !23
  store ptr %0, ptr %_2, align 8, !dbg !1031
  %1 = load ptr, ptr %_2, align 8, !dbg !1032, !nonnull !23, !noundef !23
  store ptr %1, ptr %_0, align 8, !dbg !1032
  %2 = load ptr, ptr %_0, align 8, !dbg !1033, !nonnull !23, !align !1034, !noundef !23
  ret ptr %2, !dbg !1033
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @"_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17hf09659fefc0e361cE"(ptr align 1 %b) unnamed_addr #2 !dbg !1035 {
start:
  %reference.dbg.spill = alloca ptr, align 8
  %self.dbg.spill2 = alloca ptr, align 8
  %leaked.dbg.spill = alloca %"core::marker::PhantomData<[u8; 8]>", align 1
  %self.dbg.spill = alloca %"core::marker::PhantomData<[u8; 8]>", align 1
  %self.ref0.dbg.spill = alloca ptr, align 8
  %alloc.dbg.spill = alloca %"alloc::alloc::Global", align 1
  %src.ref0.dbg.spill = alloca ptr, align 8
  %b.dbg.spill = alloca ptr, align 8
  %leaked = alloca ptr, align 8
  %self = alloca ptr, align 8
  %_2 = alloca ptr, align 8
  store ptr %b, ptr %b.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1039, metadata !DIExpression()), !dbg !1040
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1041, metadata !DIExpression()), !dbg !1053
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1055, metadata !DIExpression()), !dbg !1066
  store ptr %b.dbg.spill, ptr %src.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %src.ref0.dbg.spill, metadata !1068, metadata !DIExpression()), !dbg !1077
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1079, metadata !DIExpression()), !dbg !1085
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1087, metadata !DIExpression()), !dbg !1098
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !1052, metadata !DIExpression()), !dbg !1100
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !1064, metadata !DIExpression()), !dbg !1101
  store ptr %self, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1102, metadata !DIExpression()), !dbg !1111
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1112, metadata !DIExpression()), !dbg !1118
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1050, metadata !DIExpression()), !dbg !1120
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1121, metadata !DIExpression()), !dbg !1127
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1136, metadata !DIExpression()), !dbg !1139
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1141, metadata !DIExpression()), !dbg !1147
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !1050, metadata !DIExpression()), !dbg !1120
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !1136, metadata !DIExpression()), !dbg !1139
  store ptr %b, ptr %self, align 8, !dbg !1149
  %self1 = load ptr, ptr %self, align 8, !dbg !1099, !nonnull !23, !noundef !23
  store ptr %self1, ptr %self.dbg.spill2, align 8, !dbg !1099
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1112, metadata !DIExpression()), !dbg !1118
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1150, metadata !DIExpression()), !dbg !1153
  store ptr %self1, ptr %reference.dbg.spill, align 8, !dbg !1155
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !1134, metadata !DIExpression()), !dbg !1156
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !1157, metadata !DIExpression()), !dbg !1163
  store ptr %self1, ptr %leaked, align 8, !dbg !1165
  %_13 = load ptr, ptr %leaked, align 8, !dbg !1166, !noundef !23
  store ptr %_13, ptr %_2, align 8, !dbg !1167
  %_0 = load ptr, ptr %_2, align 8, !dbg !1054, !noundef !23
  ret ptr %_0, !dbg !1168
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h44bb418f3294c6d1E"(ptr align 1 %self, ptr %ptr, i64 %layout.0, i64 %layout.1) unnamed_addr #2 !dbg !1169 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1173, metadata !DIExpression()), !dbg !1176
  store ptr %ptr, ptr %ptr.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1174, metadata !DIExpression()), !dbg !1177
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1178, metadata !DIExpression()), !dbg !1181
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0
  store i64 %layout.0, ptr %0, align 8
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1
  store i64 %layout.1, ptr %1, align 8
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !1175, metadata !DIExpression()), !dbg !1183
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1184, metadata !DIExpression()), !dbg !1187
  %2 = icmp eq i64 %layout.1, 0, !dbg !1189
  br i1 %2, label %bb2, label %bb1, !dbg !1189

bb2:                                              ; preds = %start
  br label %bb3, !dbg !1190

bb1:                                              ; preds = %start
  store ptr %ptr, ptr %ptr.dbg.spill1, align 8, !dbg !1191
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill1, metadata !1192, metadata !DIExpression()), !dbg !1198
  store i64 %layout.1, ptr %layout.dbg.spill2, align 8, !dbg !1200
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill2, metadata !1197, metadata !DIExpression()), !dbg !1201
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill3, align 8, !dbg !1200
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill3, metadata !1202, metadata !DIExpression()), !dbg !1205
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill4, align 8, !dbg !1200
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill4, metadata !1207, metadata !DIExpression()), !dbg !1210
  store i64 %layout.0, ptr %layout.dbg.spill5, align 8, !dbg !1200
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !1197, metadata !DIExpression()), !dbg !1201
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill6, align 8, !dbg !1200
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill6, metadata !1202, metadata !DIExpression()), !dbg !1205
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill7, align 8, !dbg !1200
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill7, metadata !1207, metadata !DIExpression()), !dbg !1210
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !1212, metadata !DIExpression()), !dbg !1215
  store i64 %layout.0, ptr %_8, align 8, !dbg !1217
  %_9 = load i64, ptr %_8, align 8, !dbg !1217, !range !417, !noundef !23
  %_10 = icmp uge i64 %_9, 1, !dbg !1217
  %_11 = icmp ule i64 %_9, -9223372036854775808, !dbg !1217
  %_12 = and i1 %_10, %_11, !dbg !1217
  call void @llvm.assume(i1 %_12), !dbg !1217
  call void @__rust_dealloc(ptr %ptr, i64 %layout.1, i64 %_9) #16, !dbg !1218
  br label %bb3, !dbg !1190

bb3:                                              ; preds = %bb1, %bb2
  ret void, !dbg !1219
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h21f74eea19f6a8d2E"(ptr align 8 %self) unnamed_addr #2 !dbg !1220 {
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
  %unique.dbg.spill = alloca %"core::marker::PhantomData<u8>", align 1
  %self.dbg.spill2 = alloca %"core::marker::PhantomData<u8>", align 1
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  %unique = alloca ptr, align 8
  %self1 = alloca ptr, align 8
  %_8 = alloca ptr, align 8
  %layout = alloca { i64, i64 }, align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1226, metadata !DIExpression()), !dbg !1231
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !1229, metadata !DIExpression()), !dbg !1232
  store ptr %layout, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1233, metadata !DIExpression()), !dbg !1236
  call void @llvm.dbg.declare(metadata ptr %self1, metadata !1238, metadata !DIExpression()), !dbg !1241
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1257, metadata !DIExpression()), !dbg !1263
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1265, metadata !DIExpression()), !dbg !1271
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1273, metadata !DIExpression()), !dbg !1276
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1265, metadata !DIExpression()), !dbg !1271
  call void @llvm.dbg.declare(metadata ptr %unique.dbg.spill, metadata !1257, metadata !DIExpression()), !dbg !1263
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1227, metadata !DIExpression()), !dbg !1278
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1279, metadata !DIExpression()), !dbg !1282
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1255, metadata !DIExpression()), !dbg !1284
  %ptr = load ptr, ptr %self, align 8, !dbg !1285, !nonnull !23, !noundef !23
  store ptr %ptr, ptr %ptr.dbg.spill3, align 8, !dbg !1285
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1227, metadata !DIExpression()), !dbg !1278
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1279, metadata !DIExpression()), !dbg !1282
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1286, metadata !DIExpression()), !dbg !1289
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1255, metadata !DIExpression()), !dbg !1284
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1291, metadata !DIExpression()), !dbg !1297
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1299, metadata !DIExpression()), !dbg !1302
  store ptr %ptr, ptr %t.dbg.spill, align 8, !dbg !1304
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1305, metadata !DIExpression()), !dbg !1314
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1316, metadata !DIExpression()), !dbg !1321
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1323, metadata !DIExpression()), !dbg !1326
  store i64 8, ptr %1, align 8, !dbg !1328
  %_10 = load i64, ptr %1, align 8, !dbg !1328, !noundef !23
  store i64 1, ptr %0, align 8, !dbg !1329
  %_11 = load i64, ptr %0, align 8, !dbg !1329, !noundef !23
  store i64 %_10, ptr %size.dbg.spill, align 8, !dbg !1330
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1311, metadata !DIExpression()), !dbg !1331
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1332, metadata !DIExpression()), !dbg !1336
  store i64 %_11, ptr %align.dbg.spill, align 8, !dbg !1330
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1313, metadata !DIExpression()), !dbg !1338
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1335, metadata !DIExpression()), !dbg !1339
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1340, metadata !DIExpression()), !dbg !1343
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1345, metadata !DIExpression()), !dbg !1349
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1352, metadata !DIExpression()), !dbg !1356
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1358, metadata !DIExpression()), !dbg !1362
  %2 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1364
  store i64 %_10, ptr %2, align 8, !dbg !1364
  store i64 %_11, ptr %layout, align 8, !dbg !1364
  %3 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1365
  %_5 = load i64, ptr %3, align 8, !dbg !1365, !noundef !23
  %4 = icmp eq i64 %_5, 0, !dbg !1366
  br i1 %4, label %bb3, label %bb1, !dbg !1366

bb3:                                              ; preds = %start
  br label %bb4, !dbg !1367

bb1:                                              ; preds = %start
  store ptr %ptr, ptr %ptr.dbg.spill4, align 8, !dbg !1368
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1369, metadata !DIExpression()), !dbg !1372
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1374, metadata !DIExpression()), !dbg !1378
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1381, metadata !DIExpression()), !dbg !1384
  store ptr %ptr, ptr %self1, align 8, !dbg !1386
  %_22 = load ptr, ptr %self1, align 8, !dbg !1387, !noundef !23
  store ptr %_22, ptr %ptr.dbg.spill5, align 8, !dbg !1387
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1388, metadata !DIExpression()), !dbg !1394
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1396, metadata !DIExpression()), !dbg !1399
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1401, metadata !DIExpression()), !dbg !1405
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1408, metadata !DIExpression()), !dbg !1411
  store ptr %_22, ptr %unique, align 8, !dbg !1413
  %_27 = load ptr, ptr %unique, align 8, !dbg !1414, !noundef !23
  store ptr %_27, ptr %ptr.dbg.spill6, align 8, !dbg !1414
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1415, metadata !DIExpression()), !dbg !1418
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1420, metadata !DIExpression()), !dbg !1424
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1427, metadata !DIExpression()), !dbg !1430
  store ptr %_27, ptr %_8, align 8, !dbg !1432
  %5 = load ptr, ptr %_8, align 8, !dbg !1433, !nonnull !23, !noundef !23
  %6 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !1433
  %7 = load i64, ptr %6, align 8, !dbg !1433, !range !417, !noundef !23
  %8 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1433
  %9 = load i64, ptr %8, align 8, !dbg !1433, !noundef !23
  call void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h44bb418f3294c6d1E"(ptr align 1 %self, ptr %5, i64 %7, i64 %9), !dbg !1433
  br label %bb4, !dbg !1367

bb4:                                              ; preds = %bb1, %bb3
  ret void, !dbg !1434
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN36b58_memmove_zero_extent_return_alias4main17h79a20f344770d58eE() unnamed_addr #1 personality ptr @rust_eh_personality !dbg !1435 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %1 = alloca i64, align 8
  %x.i4 = alloca [8 x i8], align 1
  %2 = alloca { ptr, i32 }, align 8
  %3 = alloca i64, align 8
  %x.i = alloca [8 x i8], align 1
  %self.dbg.spill.i3 = alloca { ptr, i64 }, align 8
  %self.dbg.spill.i2 = alloca ptr, align 8
  %self.dbg.spill.i1 = alloca ptr, align 8
  %self.dbg.spill.i = alloca ptr, align 8
  %returned.dbg.spill = alloca ptr, align 8
  %4 = alloca { ptr, i32 }, align 8
  %base.dbg.spill = alloca ptr, align 8
  %_5 = alloca [8 x i8], align 1
  %src = alloca ptr, align 8
  %_3 = alloca [8 x i8], align 1
  call void @llvm.dbg.declare(metadata ptr %src, metadata !1441, metadata !DIExpression()), !dbg !1446
  %5 = getelementptr inbounds [8 x i8], ptr %_3, i64 0, i64 0, !dbg !1447
  store i8 65, ptr %5, align 1, !dbg !1447
  %6 = getelementptr inbounds [8 x i8], ptr %_3, i64 0, i64 1, !dbg !1447
  store i8 66, ptr %6, align 1, !dbg !1447
  %7 = getelementptr inbounds [8 x i8], ptr %_3, i64 0, i64 2, !dbg !1447
  store i8 67, ptr %7, align 1, !dbg !1447
  %8 = getelementptr inbounds [8 x i8], ptr %_3, i64 0, i64 3, !dbg !1447
  store i8 0, ptr %8, align 1, !dbg !1447
  %9 = getelementptr inbounds [8 x i8], ptr %_3, i64 0, i64 4, !dbg !1447
  store i8 1, ptr %9, align 1, !dbg !1447
  %10 = getelementptr inbounds [8 x i8], ptr %_3, i64 0, i64 5, !dbg !1447
  store i8 2, ptr %10, align 1, !dbg !1447
  %11 = getelementptr inbounds [8 x i8], ptr %_3, i64 0, i64 6, !dbg !1447
  store i8 3, ptr %11, align 1, !dbg !1447
  %12 = getelementptr inbounds [8 x i8], ptr %_3, i64 0, i64 7, !dbg !1447
  store i8 4, ptr %12, align 1, !dbg !1447
  %13 = load i64, ptr %_3, align 1, !dbg !1448
  store i64 %13, ptr %1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %x.i4, ptr align 8 %1, i64 8, i1 false)
  call void @llvm.dbg.declare(metadata ptr %x.i4, metadata !1449, metadata !DIExpression()), !dbg !1455
  %_4.i5 = invoke ptr @_ZN5alloc5alloc15exchange_malloc17he14d9f7341455df2E(i64 8, i64 1)
          to label %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h31fa8a64da89d372E.exit7" unwind label %cleanup.i6, !dbg !1457

cleanup.i6:                                       ; preds = %start
  %14 = landingpad { ptr, i32 }
          cleanup
  %15 = extractvalue { ptr, i32 } %14, 0
  %16 = extractvalue { ptr, i32 } %14, 1
  store ptr %15, ptr %0, align 8
  %17 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1
  store i32 %16, ptr %17, align 8
  %18 = load ptr, ptr %0, align 8, !dbg !1458, !noundef !23
  %19 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !1458
  %20 = load i32, ptr %19, align 8, !dbg !1458, !noundef !23
  %21 = insertvalue { ptr, i32 } poison, ptr %18, 0, !dbg !1458
  %22 = insertvalue { ptr, i32 } %21, i32 %20, 1, !dbg !1458
  resume { ptr, i32 } %22, !dbg !1458

"_ZN5alloc5boxed12Box$LT$T$GT$3new17h31fa8a64da89d372E.exit7": ; preds = %start
  %23 = load <8 x i8>, ptr %x.i4, align 1, !dbg !1459
  store <8 x i8> %23, ptr %_4.i5, align 1, !dbg !1459
  %base = call ptr @"_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17hf09659fefc0e361cE"(ptr align 1 %_4.i5), !dbg !1460
  store ptr %base, ptr %base.dbg.spill, align 8, !dbg !1460
  call void @llvm.dbg.declare(metadata ptr %base.dbg.spill, metadata !1439, metadata !DIExpression()), !dbg !1461
  %24 = getelementptr inbounds [8 x i8], ptr %_5, i64 0, i64 0, !dbg !1462
  call void @llvm.memset.p0.i64(ptr align 1 %24, i8 1, i64 8, i1 false), !dbg !1462
  %25 = load i64, ptr %_5, align 1, !dbg !1463
  store i64 %25, ptr %3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %x.i, ptr align 8 %3, i64 8, i1 false)
  call void @llvm.dbg.declare(metadata ptr %x.i, metadata !1449, metadata !DIExpression()), !dbg !1464
  %_4.i = invoke ptr @_ZN5alloc5alloc15exchange_malloc17he14d9f7341455df2E(i64 8, i64 1)
          to label %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h31fa8a64da89d372E.exit" unwind label %cleanup.i, !dbg !1466

cleanup.i:                                        ; preds = %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h31fa8a64da89d372E.exit7"
  %26 = landingpad { ptr, i32 }
          cleanup
  %27 = extractvalue { ptr, i32 } %26, 0
  %28 = extractvalue { ptr, i32 } %26, 1
  store ptr %27, ptr %2, align 8
  %29 = getelementptr inbounds { ptr, i32 }, ptr %2, i32 0, i32 1
  store i32 %28, ptr %29, align 8
  %30 = load ptr, ptr %2, align 8, !dbg !1467, !noundef !23
  %31 = getelementptr inbounds { ptr, i32 }, ptr %2, i32 0, i32 1, !dbg !1467
  %32 = load i32, ptr %31, align 8, !dbg !1467, !noundef !23
  %33 = insertvalue { ptr, i32 } poison, ptr %30, 0, !dbg !1467
  %34 = insertvalue { ptr, i32 } %33, i32 %32, 1, !dbg !1467
  resume { ptr, i32 } %34, !dbg !1467

"_ZN5alloc5boxed12Box$LT$T$GT$3new17h31fa8a64da89d372E.exit": ; preds = %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h31fa8a64da89d372E.exit7"
  %35 = load <8 x i8>, ptr %x.i, align 1, !dbg !1468
  store <8 x i8> %35, ptr %_4.i, align 1, !dbg !1468
  store ptr %_4.i, ptr %src, align 8, !dbg !1463
  store ptr %base, ptr %self.dbg.spill.i1, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill.i1, metadata !1469, metadata !DIExpression()), !dbg !1476
  br label %bb4, !dbg !1478

bb12:                                             ; preds = %cleanup
  invoke void @"_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17ha4690fd31d00179dE"(ptr align 8 %src) #13
          to label %bb13 unwind label %terminate, !dbg !1479

cleanup:                                          ; preds = %bb9, %bb8, %bb6
  %36 = landingpad { ptr, i32 }
          cleanup
  %37 = extractvalue { ptr, i32 } %36, 0
  %38 = extractvalue { ptr, i32 } %36, 1
  %39 = getelementptr inbounds { ptr, i32 }, ptr %4, i32 0, i32 0
  store ptr %37, ptr %39, align 8
  %40 = getelementptr inbounds { ptr, i32 }, ptr %4, i32 0, i32 1
  store i32 %38, ptr %40, align 8
  br label %bb12

bb4:                                              ; preds = %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h31fa8a64da89d372E.exit"
  %_17 = load ptr, ptr %src, align 8, !dbg !1480, !noundef !23
  store ptr %_17, ptr %self.dbg.spill.i3, align 8
  %41 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill.i3, i32 0, i32 1
  store i64 8, ptr %41, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill.i3, metadata !1481, metadata !DIExpression()), !dbg !1493
  br label %bb5, !dbg !1495

bb5:                                              ; preds = %bb4
  store ptr %_17, ptr %self.dbg.spill.i2, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill.i2, metadata !1496, metadata !DIExpression()), !dbg !1506
  br label %bb6, !dbg !1508

bb6:                                              ; preds = %bb5
  %returned = invoke ptr @memmove(ptr %base, ptr %_17, i64 0)
          to label %bb7 unwind label %cleanup, !dbg !1509

bb7:                                              ; preds = %bb6
  store ptr %returned, ptr %returned.dbg.spill, align 8, !dbg !1509
  call void @llvm.dbg.declare(metadata ptr %returned.dbg.spill, metadata !1443, metadata !DIExpression()), !dbg !1510
  store ptr %returned, ptr %self.dbg.spill.i, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill.i, metadata !1511, metadata !DIExpression()), !dbg !1519
  br label %bb8, !dbg !1521

bb8:                                              ; preds = %bb7
  %_14 = invoke align 1 ptr @"_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17hb79ba0c02be8f3c9E"(ptr %returned)
          to label %bb9 unwind label %cleanup, !dbg !1522

bb9:                                              ; preds = %bb8
  invoke void @_ZN4core3mem4drop17h1c1212c389c125a1E(ptr align 1 %_14)
          to label %bb10 unwind label %cleanup, !dbg !1523

bb10:                                             ; preds = %bb9
  call void @"_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17ha4690fd31d00179dE"(ptr align 8 %src), !dbg !1479
  ret void, !dbg !1524

terminate:                                        ; preds = %bb12
  %42 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %43 = extractvalue { ptr, i32 } %42, 0
  %44 = extractvalue { ptr, i32 } %42, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #14, !dbg !1525
  unreachable, !dbg !1525

bb13:                                             ; preds = %bb12
  %45 = load ptr, ptr %4, align 8, !dbg !1525, !noundef !23
  %46 = getelementptr inbounds { ptr, i32 }, ptr %4, i32 0, i32 1, !dbg !1525
  %47 = load i32, ptr %46, align 8, !dbg !1525, !noundef !23
  %48 = insertvalue { ptr, i32 } poison, ptr %45, 0, !dbg !1525
  %49 = insertvalue { ptr, i32 } %48, i32 %47, 1, !dbg !1525
  resume { ptr, i32 } %49, !dbg !1525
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

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #9

; Function Attrs: nounwind nonlazybind allockind("free") uwtable
declare void @__rust_dealloc(ptr allocptr, i64, i64) unnamed_addr #10

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #11

; Function Attrs: nonlazybind uwtable
declare ptr @memmove(ptr, ptr, i64) unnamed_addr #1

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #12 {
top:
  %2 = load volatile i8, ptr @__rustc_debug_gdb_scripts_section__, align 1
  %3 = sext i32 %0 to i64
  %4 = call i64 @_ZN3std2rt10lang_start17hdde3ff3e7ef218b8E(ptr @_ZN36b58_memmove_zero_extent_return_alias4main17h79a20f344770d58eE, i64 %3, ptr %1, i8 0)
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
attributes #9 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #10 = { nounwind nonlazybind allockind("free") uwtable "alloc-family"="__rust_alloc" "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #11 = { nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #12 = { nonlazybind "target-cpu"="x86-64" }
attributes #13 = { noinline }
attributes #14 = { noinline noreturn nounwind }
attributes #15 = { noreturn }
attributes #16 = { nounwind }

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
!31 = !DIFile(filename: "src/main.rs/@/4kpxlafiw79welaz", directory: "/tmp/project")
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
!110 = distinct !DISubprogram(name: "__rust_begin_short_backtrace<fn(), ()>", linkageName: "_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17he42368aabec1a58fE", scope: !112, file: !111, line: 131, type: !114, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !120, retainedNodes: !116)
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
!124 = distinct !DISubprogram(name: "black_box<()>", linkageName: "_ZN4core4hint9black_box17h28262cf0e08e60b4E", scope: !126, file: !125, line: 292, type: !127, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !130, retainedNodes: !129)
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
!137 = !{i32 337412}
!138 = !DILocation(line: 141, column: 2, scope: !110)
!139 = distinct !DISubprogram(name: "lang_start<()>", linkageName: "_ZN3std2rt10lang_start17hdde3ff3e7ef218b8E", scope: !16, file: !140, line: 159, type: !141, scopeLine: 159, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !130, retainedNodes: !146)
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
!162 = distinct !DISubprogram(name: "{closure#0}<()>", linkageName: "_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h4ade43455e8f0168E", scope: !15, file: !140, line: 166, type: !163, scopeLine: 166, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !130, retainedNodes: !167)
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
!173 = distinct !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217h3cc918c3260529a3E", scope: !175, file: !174, line: 1888, type: !186, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !188, retainedNodes: !189)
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
!188 = !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217h3cc918c3260529a3E", scope: !175, file: !174, line: 1888, type: !186, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!189 = !{!172}
!190 = !DILocation(line: 1888, column: 19, scope: !173, inlinedAt: !191)
!191 = !DILocation(line: 166, column: 92, scope: !162)
!192 = !DILocalVariable(name: "self", scope: !193, file: !194, line: 593, type: !200, align: 8)
!193 = distinct !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217h3595da060becf37cE", scope: !179, file: !194, line: 593, type: !195, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !198, retainedNodes: !199)
!194 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys/unix/process/process_common.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc99ea2d03ef7296b61bb7763bd7a561")
!195 = !DISubroutineType(types: !196)
!196 = !{!165, !197}
!197 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::sys::unix::process::process_common::ExitCode", baseType: !179, size: 64, align: 64, dwarfAddressSpace: 0)
!198 = !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217h3595da060becf37cE", scope: !179, file: !194, line: 593, type: !195, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!199 = !{!192}
!200 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::sys::unix::process::process_common::ExitCode", baseType: !179, size: 64, align: 64, dwarfAddressSpace: 0)
!201 = !DILocation(line: 593, column: 19, scope: !193, inlinedAt: !202)
!202 = !DILocation(line: 1889, column: 16, scope: !173, inlinedAt: !191)
!203 = !DILocation(line: 594, column: 9, scope: !193, inlinedAt: !202)
!204 = !DILocation(line: 166, column: 100, scope: !162)
!205 = distinct !DISubprogram(name: "drop<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN4core3mem4drop17h1c1212c389c125a1E", scope: !207, file: !206, line: 987, type: !208, scopeLine: 987, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !216, retainedNodes: !214)
!206 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "649b5410b75659e664abe347c740dcc3")
!207 = !DINamespace(name: "mem", scope: !35)
!208 = !DISubroutineType(types: !209)
!209 = !{null, !210}
!210 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "alloc::boxed::Box<[u8; 8], alloc::alloc::Global>", baseType: !211, size: 64, align: 64, dwarfAddressSpace: 0)
!211 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 64, align: 8, elements: !212)
!212 = !{!213}
!213 = !DISubrange(count: 8, lowerBound: 0)
!214 = !{!215}
!215 = !DILocalVariable(name: "_x", arg: 1, scope: !205, file: !206, line: 987, type: !210)
!216 = !{!217}
!217 = !DITemplateTypeParameter(name: "T", type: !210)
!218 = !DILocation(line: 987, column: 16, scope: !205)
!219 = !DILocation(line: 987, column: 24, scope: !205)
!220 = !DILocation(line: 987, column: 25, scope: !205)
!221 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h746c500bea01f47eE", scope: !223, file: !222, line: 250, type: !226, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !232, retainedNodes: !229)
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
!236 = distinct !DISubprogram(name: "call_once<fn(), ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17h368617aa858c5733E", scope: !223, file: !222, line: 250, type: !114, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !240, retainedNodes: !237)
!237 = !{!238, !239}
!238 = !DILocalVariable(arg: 1, scope: !236, file: !222, line: 250, type: !20)
!239 = !DILocalVariable(arg: 2, scope: !236, file: !222, line: 250, type: !7)
!240 = !{!241, !234}
!241 = !DITemplateTypeParameter(name: "Self", type: !20)
!242 = !DILocation(line: 250, column: 5, scope: !236)
!243 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17hda64feb6feb7d317E", scope: !223, file: !222, line: 250, type: !244, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !232, retainedNodes: !246)
!244 = !DISubroutineType(types: !245)
!245 = !{!165, !14}
!246 = !{!247, !248}
!247 = !DILocalVariable(arg: 1, scope: !243, file: !222, line: 250, type: !14)
!248 = !DILocalVariable(arg: 2, scope: !243, file: !222, line: 250, type: !7)
!249 = !DILocation(line: 250, column: 5, scope: !243)
!250 = distinct !DISubprogram(name: "drop_in_place<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17ha4690fd31d00179dE", scope: !42, file: !251, line: 497, type: !252, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !216, retainedNodes: !255)
!251 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "dfdd5a2e45dc68ca91fd8b633881a6d6")
!252 = !DISubroutineType(types: !253)
!253 = !{null, !254}
!254 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::boxed::Box<[u8; 8], alloc::alloc::Global>", baseType: !210, size: 64, align: 64, dwarfAddressSpace: 0)
!255 = !{!256}
!256 = !DILocalVariable(arg: 1, scope: !250, file: !251, line: 497, type: !254)
!257 = !DILocation(line: 497, column: 1, scope: !250)
!258 = distinct !DISubprogram(name: "drop_in_place<std::rt::lang_start::{closure_env#0}<()>>", linkageName: "_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hc272c036f16e2cb7E", scope: !42, file: !251, line: 497, type: !259, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !263, retainedNodes: !261)
!259 = !DISubroutineType(types: !260)
!260 = !{null, !228}
!261 = !{!262}
!262 = !DILocalVariable(arg: 1, scope: !258, file: !251, line: 497, type: !228)
!263 = !{!264}
!264 = !DITemplateTypeParameter(name: "T", type: !14)
!265 = !DILocation(line: 497, column: 1, scope: !258)
!266 = distinct !DISubprogram(name: "report", linkageName: "_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h33502231177b5ab0E", scope: !267, file: !174, line: 2252, type: !268, scopeLine: 2252, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !270)
!267 = !DINamespace(name: "{impl#53}", scope: !176)
!268 = !DISubroutineType(types: !269)
!269 = !{!175, !7}
!270 = !{!271, !272}
!271 = !DILocalVariable(name: "self", scope: !266, file: !174, line: 2252, type: !7, align: 1)
!272 = !DILocalVariable(arg: 1, scope: !266, file: !174, line: 2252, type: !7)
!273 = !DILocation(line: 2252, column: 15, scope: !266)
!274 = !DILocation(line: 2254, column: 6, scope: !266)
!275 = distinct !DISubprogram(name: "exchange_malloc", linkageName: "_ZN5alloc5alloc15exchange_malloc17he14d9f7341455df2E", scope: !277, file: !276, line: 328, type: !279, scopeLine: 328, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !282)
!276 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/alloc.rs", directory: "", checksumkind: CSK_MD5, checksum: "32e6a138584dd961a3642ece9b031484")
!277 = !DINamespace(name: "alloc", scope: !278)
!278 = !DINamespace(name: "alloc", scope: null)
!279 = !DISubroutineType(types: !280)
!280 = !{!281, !9, !9}
!281 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut u8", baseType: !36, size: 64, align: 64, dwarfAddressSpace: 0)
!282 = !{!283, !284, !285, !296}
!283 = !DILocalVariable(name: "size", arg: 1, scope: !275, file: !276, line: 328, type: !9)
!284 = !DILocalVariable(name: "align", arg: 2, scope: !275, file: !276, line: 328, type: !9)
!285 = !DILocalVariable(name: "layout", scope: !286, file: !276, line: 329, type: !287, align: 8)
!286 = distinct !DILexicalBlock(scope: !275, file: !276, line: 329, column: 5)
!287 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Layout", scope: !288, file: !2, size: 128, align: 64, elements: !290, templateParams: !23, identifier: "e572e2d8e4a66b3b4c62801a14a42022")
!288 = !DINamespace(name: "layout", scope: !289)
!289 = !DINamespace(name: "alloc", scope: !35)
!290 = !{!291, !292}
!291 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !287, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!292 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !287, file: !2, baseType: !293, size: 64, align: 64)
!293 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Alignment", scope: !41, file: !2, size: 64, align: 64, elements: !294, templateParams: !23, identifier: "53e7465057f5059f4d4815ecaef0aed4")
!294 = !{!295}
!295 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !293, file: !2, baseType: !40, size: 64, align: 64)
!296 = !DILocalVariable(name: "ptr", scope: !297, file: !276, line: 331, type: !298, align: 8)
!297 = distinct !DILexicalBlock(scope: !286, file: !276, line: 331, column: 9)
!298 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<[u8]>", scope: !299, file: !2, size: 128, align: 64, elements: !300, templateParams: !307, identifier: "ea95251820f559e0bdd42ec243da4f79")
!299 = !DINamespace(name: "non_null", scope: !42)
!300 = !{!301}
!301 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !298, file: !2, baseType: !302, size: 128, align: 64)
!302 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*const [u8]", file: !2, size: 128, align: 64, elements: !303, templateParams: !23, identifier: "a329dffc2f36de2e98a77091932cf429")
!303 = !{!304, !306}
!304 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !302, file: !2, baseType: !305, size: 64, align: 64)
!305 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !36, size: 64, align: 64, dwarfAddressSpace: 0)
!306 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !302, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!307 = !{!308}
!308 = !DITemplateTypeParameter(name: "T", type: !36)
!309 = !DILocation(line: 240, column: 17, scope: !310, inlinedAt: !337)
!310 = distinct !DISubprogram(name: "allocate", linkageName: "_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$8allocate17h47f5153d53fd545fE", scope: !311, file: !276, line: 240, type: !312, scopeLine: 240, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !334)
!311 = !DINamespace(name: "{impl#1}", scope: !277)
!312 = !DISubroutineType(types: !313)
!313 = !{!314, !332, !287}
!314 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::ptr::non_null::NonNull<[u8]>, core::alloc::AllocError>", scope: !315, file: !2, size: 128, align: 64, elements: !316, templateParams: !23, identifier: "470de7d6de9fbee3663d1e141671a6e")
!315 = !DINamespace(name: "result", scope: !35)
!316 = !{!317}
!317 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !314, file: !2, size: 128, align: 64, elements: !318, templateParams: !23, identifier: "51aed2fc79160140893dd6b7deb9b642", discriminator: !331)
!318 = !{!319, !327}
!319 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !317, file: !2, baseType: !320, size: 128, align: 64)
!320 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !314, file: !2, size: 128, align: 64, elements: !321, templateParams: !323, identifier: "5f970237e6f55a03c8a6d5e546051fe2")
!321 = !{!322}
!322 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !320, file: !2, baseType: !298, size: 128, align: 64)
!323 = !{!324, !325}
!324 = !DITemplateTypeParameter(name: "T", type: !298)
!325 = !DITemplateTypeParameter(name: "E", type: !326)
!326 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AllocError", scope: !289, file: !2, align: 8, elements: !23, identifier: "4a206373d5ca551dd28e3255f57855ed")
!327 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !317, file: !2, baseType: !328, size: 128, align: 64, extraData: i128 0)
!328 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !314, file: !2, size: 128, align: 64, elements: !329, templateParams: !323, identifier: "1daada0c240980d7c5e9605bf575cfcd")
!329 = !{!330}
!330 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !328, file: !2, baseType: !326, align: 8)
!331 = !DIDerivedType(tag: DW_TAG_member, scope: !314, file: !2, baseType: !43, size: 64, align: 64, flags: DIFlagArtificial)
!332 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::alloc::Global", baseType: !333, size: 64, align: 64, dwarfAddressSpace: 0)
!333 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Global", scope: !277, file: !2, align: 8, elements: !23, identifier: "88df75db01bbb9c13c65e01a4721ecc")
!334 = !{!335, !336}
!335 = !DILocalVariable(name: "self", scope: !310, file: !276, line: 240, type: !332, align: 8)
!336 = !DILocalVariable(name: "layout", arg: 2, scope: !310, file: !276, line: 240, type: !287)
!337 = !DILocation(line: 330, column: 18, scope: !286)
!338 = !DILocation(line: 328, column: 27, scope: !275)
!339 = !DILocalVariable(name: "size", arg: 1, scope: !340, file: !341, line: 118, type: !9)
!340 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h59b2a5ccc4992a8aE", scope: !287, file: !341, line: 118, type: !342, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !344, retainedNodes: !345)
!341 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/alloc/layout.rs", directory: "", checksumkind: CSK_MD5, checksum: "d613bdab018a93b8c272cd9c9695c075")
!342 = !DISubroutineType(types: !343)
!343 = !{!287, !9, !9}
!344 = !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h59b2a5ccc4992a8aE", scope: !287, file: !341, line: 118, type: !342, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!345 = !{!339, !346}
!346 = !DILocalVariable(name: "align", arg: 2, scope: !340, file: !341, line: 118, type: !9)
!347 = !DILocation(line: 118, column: 51, scope: !340, inlinedAt: !348)
!348 = !DILocation(line: 329, column: 27, scope: !275)
!349 = !DILocation(line: 328, column: 40, scope: !275)
!350 = !DILocation(line: 118, column: 64, scope: !340, inlinedAt: !348)
!351 = !DILocalVariable(name: "align", arg: 1, scope: !352, file: !353, line: 77, type: !9)
!352 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h632df547580824a6E", scope: !293, file: !353, line: 77, type: !354, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !356, retainedNodes: !357)
!353 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/alignment.rs", directory: "", checksumkind: CSK_MD5, checksum: "09998dabf99f2d06bc79b524351f25b6")
!354 = !DISubroutineType(types: !355)
!355 = !{!293, !9}
!356 = !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h632df547580824a6E", scope: !293, file: !353, line: 77, type: !354, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!357 = !{!351}
!358 = !DILocation(line: 77, column: 39, scope: !352, inlinedAt: !359)
!359 = !DILocation(line: 120, column: 40, scope: !340, inlinedAt: !348)
!360 = !DILocalVariable(name: "align", arg: 1, scope: !361, file: !353, line: 80, type: !9)
!361 = !DILexicalBlockFile(scope: !362, file: !353, discriminator: 0)
!362 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !364, file: !363, line: 2507, type: !366, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !368)
!363 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/intrinsics.rs", directory: "", checksumkind: CSK_MD5, checksum: "7539ce1ad5cc4da50c7ebea7f944cff0")
!364 = !DINamespace(name: "new_unchecked", scope: !365)
!365 = !DINamespace(name: "{impl#0}", scope: !41)
!366 = !DISubroutineType(types: !367)
!367 = !{null, !9}
!368 = !{!360}
!369 = !DILocation(line: 80, column: 13, scope: !361, inlinedAt: !370)
!370 = !DILocation(line: 2519, column: 13, scope: !371, inlinedAt: !359)
!371 = !DILexicalBlockFile(scope: !352, file: !363, discriminator: 0)
!372 = !DILocalVariable(name: "self", arg: 1, scope: !373, file: !374, line: 1267, type: !9)
!373 = !DILexicalBlockFile(scope: !375, file: !374, discriminator: 0)
!374 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "485b7f1260dde1d93a4b675baf0b06e5")
!375 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !377, file: !376, line: 2169, type: !379, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !382)
!376 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/uint_macros.rs", directory: "", checksumkind: CSK_MD5, checksum: "9f9a8c2611080e433b531f707b01187e")
!377 = !DINamespace(name: "{impl#11}", scope: !378)
!378 = !DINamespace(name: "num", scope: !35)
!379 = !DISubroutineType(types: !380)
!380 = !{!381, !9}
!381 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!382 = !{!372}
!383 = !DILocation(line: 1267, column: 5, scope: !373, inlinedAt: !384)
!384 = !DILocation(line: 82, column: 41, scope: !361, inlinedAt: !370)
!385 = !DILocalVariable(name: "self", arg: 1, scope: !386, file: !374, line: 1267, type: !9)
!386 = !DILexicalBlockFile(scope: !387, file: !374, discriminator: 0)
!387 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !377, file: !376, line: 106, type: !388, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !391)
!388 = !DISubroutineType(types: !389)
!389 = !{!390, !9}
!390 = !DIBasicType(name: "u32", size: 32, encoding: DW_ATE_unsigned)
!391 = !{!385}
!392 = !DILocation(line: 1267, column: 5, scope: !386, inlinedAt: !393)
!393 = !DILocation(line: 2170, column: 18, scope: !375, inlinedAt: !384)
!394 = !DILocation(line: 329, column: 9, scope: !286)
!395 = !DILocation(line: 240, column: 24, scope: !310, inlinedAt: !337)
!396 = !DILocalVariable(name: "self", arg: 1, scope: !397, file: !398, line: 325, type: !399)
!397 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hc4760dae4f86b892E", scope: !399, file: !398, line: 325, type: !402, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !307, declaration: !404, retainedNodes: !405)
!398 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/non_null.rs", directory: "", checksumkind: CSK_MD5, checksum: "40b742b4ed978e8adca19e7a6eff23dc")
!399 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<u8>", scope: !299, file: !2, size: 64, align: 64, elements: !400, templateParams: !307, identifier: "90e58bc23055dca9c3925004006e86")
!400 = !{!401}
!401 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !399, file: !2, baseType: !145, size: 64, align: 64)
!402 = !DISubroutineType(types: !403)
!403 = !{!281, !399}
!404 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hc4760dae4f86b892E", scope: !399, file: !398, line: 325, type: !402, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !307)
!405 = !{!396}
!406 = !DILocation(line: 325, column: 25, scope: !397, inlinedAt: !407)
!407 = !DILocation(line: 582, column: 32, scope: !408, inlinedAt: !414)
!408 = distinct !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$10as_mut_ptr17h9b63dbd4b7f92565E", scope: !298, file: !398, line: 581, type: !409, scopeLine: 581, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !307, declaration: !411, retainedNodes: !412)
!409 = !DISubroutineType(types: !410)
!410 = !{!281, !298}
!411 = !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$10as_mut_ptr17h9b63dbd4b7f92565E", scope: !298, file: !398, line: 581, type: !409, scopeLine: 581, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !307)
!412 = !{!413}
!413 = !DILocalVariable(name: "self", arg: 1, scope: !408, file: !398, line: 581, type: !298)
!414 = !DILocation(line: 331, column: 24, scope: !297)
!415 = !DILocation(line: 120, column: 18, scope: !340, inlinedAt: !348)
!416 = !DILocation(line: 241, column: 9, scope: !310, inlinedAt: !337)
!417 = !{i64 1, i64 -9223372036854775807}
!418 = !DILocation(line: 330, column: 11, scope: !286)
!419 = !DILocation(line: 330, column: 5, scope: !286)
!420 = !DILocation(line: 331, column: 12, scope: !286)
!421 = !DILocation(line: 331, column: 12, scope: !297)
!422 = !DILocation(line: 581, column: 29, scope: !408, inlinedAt: !414)
!423 = !DILocalVariable(name: "self", arg: 1, scope: !424, file: !398, line: 561, type: !298)
!424 = distinct !DISubprogram(name: "as_non_null_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$15as_non_null_ptr17h92902676b6c0a58aE", scope: !298, file: !398, line: 561, type: !425, scopeLine: 561, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !307, declaration: !427, retainedNodes: !428)
!425 = !DISubroutineType(types: !426)
!426 = !{!399, !298}
!427 = !DISubprogram(name: "as_non_null_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$15as_non_null_ptr17h92902676b6c0a58aE", scope: !298, file: !398, line: 561, type: !425, scopeLine: 561, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !307)
!428 = !{!423}
!429 = !DILocation(line: 561, column: 34, scope: !424, inlinedAt: !430)
!430 = !DILocation(line: 582, column: 14, scope: !408, inlinedAt: !414)
!431 = !DILocalVariable(name: "self", arg: 1, scope: !432, file: !398, line: 325, type: !298)
!432 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h62fa53fc88c4064aE", scope: !298, file: !398, line: 325, type: !433, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !307, declaration: !439, retainedNodes: !440)
!433 = !DISubroutineType(types: !434)
!434 = !{!435, !298}
!435 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*mut [u8]", file: !2, size: 128, align: 64, elements: !436, templateParams: !23, identifier: "bd558e033735f213c244d7572860f8f0")
!436 = !{!437, !438}
!437 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !435, file: !2, baseType: !305, size: 64, align: 64)
!438 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !435, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!439 = !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h62fa53fc88c4064aE", scope: !298, file: !398, line: 325, type: !433, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !307)
!440 = !{!431}
!441 = !DILocation(line: 325, column: 25, scope: !432, inlinedAt: !442)
!442 = !DILocation(line: 563, column: 46, scope: !424, inlinedAt: !430)
!443 = !DILocation(line: 326, column: 9, scope: !432, inlinedAt: !442)
!444 = !DILocalVariable(name: "self", arg: 1, scope: !445, file: !446, line: 2015, type: !435)
!445 = distinct !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr7mut_ptr41_$LT$impl$u20$$BP$mut$u20$$u5b$T$u5d$$GT$10as_mut_ptr17hb4dd463c29102ce5E", scope: !447, file: !446, line: 2015, type: !449, scopeLine: 2015, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !307, retainedNodes: !451)
!446 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mut_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "eda7c59918c57fd8d0dc6c8dafe7fdbe")
!447 = !DINamespace(name: "{impl#1}", scope: !448)
!448 = !DINamespace(name: "mut_ptr", scope: !42)
!449 = !DISubroutineType(types: !450)
!450 = !{!281, !435}
!451 = !{!444}
!452 = !DILocation(line: 2015, column: 29, scope: !445, inlinedAt: !453)
!453 = !DILocation(line: 563, column: 55, scope: !424, inlinedAt: !430)
!454 = !DILocation(line: 2016, column: 9, scope: !445, inlinedAt: !453)
!455 = !DILocalVariable(name: "ptr", arg: 1, scope: !456, file: !398, line: 197, type: !281)
!456 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hc586aa8313170d1fE", scope: !399, file: !398, line: 197, type: !457, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !307, declaration: !459, retainedNodes: !460)
!457 = !DISubroutineType(types: !458)
!458 = !{!399, !281}
!459 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hc586aa8313170d1fE", scope: !399, file: !398, line: 197, type: !457, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !307)
!460 = !{!455}
!461 = !DILocation(line: 197, column: 39, scope: !456, inlinedAt: !462)
!462 = !DILocation(line: 563, column: 18, scope: !424, inlinedAt: !430)
!463 = !DILocalVariable(name: "ptr", arg: 1, scope: !464, file: !398, line: 200, type: !281)
!464 = !DILexicalBlockFile(scope: !465, file: !398, discriminator: 0)
!465 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h0a04fe082936c730E", scope: !466, file: !363, line: 2507, type: !468, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !307, retainedNodes: !470)
!466 = !DINamespace(name: "new_unchecked", scope: !467)
!467 = !DINamespace(name: "{impl#3}", scope: !299)
!468 = !DISubroutineType(types: !469)
!469 = !{null, !281}
!470 = !{!463}
!471 = !DILocation(line: 200, column: 13, scope: !464, inlinedAt: !472)
!472 = !DILocation(line: 2519, column: 13, scope: !473, inlinedAt: !462)
!473 = !DILexicalBlockFile(scope: !456, file: !363, discriminator: 0)
!474 = !DILocalVariable(name: "self", arg: 1, scope: !475, file: !446, line: 34, type: !281)
!475 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hf367de08d3fab914E", scope: !476, file: !446, line: 34, type: !477, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !307, retainedNodes: !479)
!476 = !DINamespace(name: "{impl#0}", scope: !448)
!477 = !DISubroutineType(types: !478)
!478 = !{!381, !281}
!479 = !{!474}
!480 = !DILocation(line: 34, column: 26, scope: !475, inlinedAt: !481)
!481 = !DILocation(line: 200, column: 138, scope: !464, inlinedAt: !472)
!482 = !DILocation(line: 201, column: 13, scope: !456, inlinedAt: !462)
!483 = !DILocation(line: 326, column: 9, scope: !397, inlinedAt: !407)
!484 = !DILocation(line: 334, column: 2, scope: !275)
!485 = !DILocation(line: 332, column: 19, scope: !286)
!486 = distinct !DISubprogram(name: "alloc_impl", linkageName: "_ZN5alloc5alloc6Global10alloc_impl17h15a79f2ae590a6d5E", scope: !333, file: !276, line: 176, type: !487, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !489, retainedNodes: !490)
!487 = !DISubroutineType(types: !488)
!488 = !{!314, !332, !287, !381}
!489 = !DISubprogram(name: "alloc_impl", linkageName: "_ZN5alloc5alloc6Global10alloc_impl17h15a79f2ae590a6d5E", scope: !333, file: !276, line: 176, type: !487, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!490 = !{!491, !492, !493, !494, !496, !498, !500, !520}
!491 = !DILocalVariable(name: "self", arg: 1, scope: !486, file: !276, line: 176, type: !332)
!492 = !DILocalVariable(name: "layout", arg: 2, scope: !486, file: !276, line: 176, type: !287)
!493 = !DILocalVariable(name: "zeroed", arg: 3, scope: !486, file: !276, line: 176, type: !381)
!494 = !DILocalVariable(name: "size", scope: !495, file: !276, line: 180, type: !9, align: 8)
!495 = distinct !DILexicalBlock(scope: !486, file: !276, line: 180, column: 13)
!496 = !DILocalVariable(name: "raw_ptr", scope: !497, file: !276, line: 181, type: !281, align: 8)
!497 = distinct !DILexicalBlock(scope: !495, file: !276, line: 181, column: 17)
!498 = !DILocalVariable(name: "ptr", scope: !499, file: !276, line: 182, type: !399, align: 8)
!499 = distinct !DILexicalBlock(scope: !497, file: !276, line: 182, column: 17)
!500 = !DILocalVariable(name: "residual", scope: !501, file: !276, line: 182, type: !502, align: 1)
!501 = distinct !DILexicalBlock(scope: !497, file: !276, line: 182, column: 66)
!502 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::convert::Infallible, core::alloc::AllocError>", scope: !315, file: !2, align: 8, elements: !503, templateParams: !23, identifier: "6483f73126044c05cc97441547ea288c")
!503 = !{!504}
!504 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !502, file: !2, align: 8, elements: !505, templateParams: !23, identifier: "eb2dad56da4c22ca433e9470ac3e399")
!505 = !{!506, !516}
!506 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !504, file: !2, baseType: !507, align: 8)
!507 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !502, file: !2, align: 8, elements: !508, templateParams: !514, identifier: "8aa4f10c78b59ee8dd356b443ef0272e")
!508 = !{!509}
!509 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !507, file: !2, baseType: !510, align: 8)
!510 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Infallible", scope: !511, file: !2, align: 8, elements: !512, templateParams: !23, identifier: "4b5e73032079eca1a92db1fdb16a024")
!511 = !DINamespace(name: "convert", scope: !35)
!512 = !{!513}
!513 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !510, file: !2, align: 8, elements: !23, identifier: "61f793cc911023eb491abdce4f35d471")
!514 = !{!515, !325}
!515 = !DITemplateTypeParameter(name: "T", type: !510)
!516 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !504, file: !2, baseType: !517, align: 8)
!517 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !502, file: !2, align: 8, elements: !518, templateParams: !514, identifier: "2d78e01b790a412d9e5db3ec421de039")
!518 = !{!519}
!519 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !517, file: !2, baseType: !326, align: 8)
!520 = !DILocalVariable(name: "val", scope: !521, file: !276, line: 182, type: !399, align: 8)
!521 = distinct !DILexicalBlock(scope: !497, file: !276, line: 182, column: 27)
!522 = !DILocation(line: 182, column: 66, scope: !501)
!523 = !DILocation(line: 517, column: 57, scope: !524, inlinedAt: !531)
!524 = distinct !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17h72e955e5ff5491ecE", scope: !298, file: !398, line: 517, type: !525, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !307, declaration: !527, retainedNodes: !528)
!525 = !DISubroutineType(types: !526)
!526 = !{!298, !399, !9}
!527 = !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17h72e955e5ff5491ecE", scope: !298, file: !398, line: 517, type: !525, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !307)
!528 = !{!529, !530}
!529 = !DILocalVariable(name: "data", arg: 1, scope: !524, file: !398, line: 517, type: !399)
!530 = !DILocalVariable(name: "len", scope: !524, file: !398, line: 517, type: !9, align: 8)
!531 = !DILocation(line: 178, column: 21, scope: !486)
!532 = !DILocation(line: 773, column: 56, scope: !533, inlinedAt: !539)
!533 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17h3cdf895fc093adc4E", scope: !42, file: !251, line: 773, type: !534, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !307, retainedNodes: !536)
!534 = !DISubroutineType(types: !535)
!535 = !{!435, !281, !9}
!536 = !{!537, !538}
!537 = !DILocalVariable(name: "data", arg: 1, scope: !533, file: !251, line: 773, type: !281)
!538 = !DILocalVariable(name: "len", scope: !533, file: !251, line: 773, type: !9, align: 8)
!539 = !DILocation(line: 519, column: 38, scope: !524, inlinedAt: !531)
!540 = !DILocation(line: 130, column: 5, scope: !541, inlinedAt: !550)
!541 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17h3358e44d88ba823cE", scope: !543, file: !542, line: 128, type: !544, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !307, retainedNodes: !547)
!542 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/metadata.rs", directory: "", checksumkind: CSK_MD5, checksum: "02a0aa93591cf45ea40bc18b5bf8fc0d")
!543 = !DINamespace(name: "metadata", scope: !42)
!544 = !DISubroutineType(types: !545)
!545 = !{!435, !546, !9}
!546 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut ()", baseType: !7, size: 64, align: 64, dwarfAddressSpace: 0)
!547 = !{!548, !549}
!548 = !DILocalVariable(name: "data_address", arg: 1, scope: !541, file: !542, line: 129, type: !546)
!549 = !DILocalVariable(name: "metadata", scope: !541, file: !542, line: 130, type: !9, align: 8)
!550 = !DILocation(line: 774, column: 5, scope: !533, inlinedAt: !539)
!551 = !DILocation(line: 1536, column: 32, scope: !552, inlinedAt: !557)
!552 = distinct !DISubprogram(name: "read_volatile<u8>", linkageName: "_ZN4core3ptr13read_volatile17h8c65692c241fceaaE", scope: !42, file: !251, line: 1536, type: !553, scopeLine: 1536, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !307, retainedNodes: !555)
!553 = !DISubroutineType(types: !554)
!554 = !{!36, !145}
!555 = !{!556}
!556 = !DILocalVariable(name: "src", scope: !552, file: !251, line: 1536, type: !145, align: 8)
!557 = !DILocation(line: 96, column: 9, scope: !558, inlinedAt: !563)
!558 = distinct !DISubprogram(name: "alloc", linkageName: "_ZN5alloc5alloc5alloc17ha97d227bd6984f9fE", scope: !277, file: !276, line: 92, type: !559, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !561)
!559 = !DISubroutineType(types: !560)
!560 = !{!281, !287}
!561 = !{!562}
!562 = !DILocalVariable(name: "layout", scope: !558, file: !276, line: 92, type: !287, align: 8)
!563 = !DILocation(line: 181, column: 73, scope: !495)
!564 = !DILocalVariable(name: "err", scope: !565, file: !566, line: 1207, type: !326, align: 1)
!565 = distinct !DISubprogram(name: "ok_or<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN4core6option15Option$LT$T$GT$5ok_or17h2b2231bf27cf6072E", scope: !567, file: !566, line: 1207, type: !581, scopeLine: 1207, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !591, declaration: !597, retainedNodes: !598)
!566 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/option.rs", directory: "", checksumkind: CSK_MD5, checksum: "e360d39c1fcd7b986ad585271cd47867")
!567 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<core::ptr::non_null::NonNull<u8>>", scope: !568, file: !2, size: 64, align: 64, elements: !569, templateParams: !23, identifier: "efa0cccd4852b06257c336f5346600bf")
!568 = !DINamespace(name: "option", scope: !35)
!569 = !{!570}
!570 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !567, file: !2, size: 64, align: 64, elements: !571, templateParams: !23, identifier: "254745ba4b2e3a70cd1666d9d81e3510", discriminator: !580)
!571 = !{!572, !576}
!572 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !570, file: !2, baseType: !573, size: 64, align: 64, extraData: i128 0)
!573 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !567, file: !2, size: 64, align: 64, elements: !23, templateParams: !574, identifier: "153bcace1956b6211e8959704a624e41")
!574 = !{!575}
!575 = !DITemplateTypeParameter(name: "T", type: !399)
!576 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !570, file: !2, baseType: !577, size: 64, align: 64)
!577 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !567, file: !2, size: 64, align: 64, elements: !578, templateParams: !574, identifier: "7dd11dd161ed51293720a52a1a2243b")
!578 = !{!579}
!579 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !577, file: !2, baseType: !399, size: 64, align: 64)
!580 = !DIDerivedType(tag: DW_TAG_member, scope: !567, file: !2, baseType: !43, size: 64, align: 64, flags: DIFlagArtificial)
!581 = !DISubroutineType(types: !582)
!582 = !{!583, !567, !326}
!583 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", scope: !315, file: !2, size: 64, align: 64, elements: !584, templateParams: !23, identifier: "ae4735918fc9bc935c2013fc5a42782a")
!584 = !{!585}
!585 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !583, file: !2, size: 64, align: 64, elements: !586, templateParams: !23, identifier: "cb2abf5162d6c3c2a2199a679e57ef44", discriminator: !596)
!586 = !{!587, !592}
!587 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !585, file: !2, baseType: !588, size: 64, align: 64)
!588 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !583, file: !2, size: 64, align: 64, elements: !589, templateParams: !591, identifier: "16688262f6865a0167ebcfdabcbea8f8")
!589 = !{!590}
!590 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !588, file: !2, baseType: !399, size: 64, align: 64)
!591 = !{!575, !325}
!592 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !585, file: !2, baseType: !593, size: 64, align: 64, extraData: i128 0)
!593 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !583, file: !2, size: 64, align: 64, elements: !594, templateParams: !591, identifier: "8b0c006a701159c6ebc86ff402d6fa3b")
!594 = !{!595}
!595 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !593, file: !2, baseType: !326, align: 8)
!596 = !DIDerivedType(tag: DW_TAG_member, scope: !583, file: !2, baseType: !43, size: 64, align: 64, flags: DIFlagArtificial)
!597 = !DISubprogram(name: "ok_or<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN4core6option15Option$LT$T$GT$5ok_or17h2b2231bf27cf6072E", scope: !567, file: !566, line: 1207, type: !581, scopeLine: 1207, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !591)
!598 = !{!599, !564, !600}
!599 = !DILocalVariable(name: "self", arg: 1, scope: !565, file: !566, line: 1207, type: !567)
!600 = !DILocalVariable(name: "v", scope: !601, file: !566, line: 1209, type: !399, align: 8)
!601 = distinct !DILexicalBlock(scope: !565, file: !566, line: 1209, column: 13)
!602 = !DILocation(line: 1207, column: 27, scope: !565, inlinedAt: !603)
!603 = !DILocation(line: 182, column: 49, scope: !497)
!604 = !DILocalVariable(name: "e", scope: !605, file: !606, line: 1950, type: !326, align: 1)
!605 = distinct !DILexicalBlock(scope: !607, file: !606, line: 1950, column: 13)
!606 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/result.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc5a60bd854808f064598d4193434956")
!607 = distinct !DISubprogram(name: "branch<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN79_$LT$core..result..Result$LT$T$C$E$GT$$u20$as$u20$core..ops..try_trait..Try$GT$6branch17h3e6201254aaa3215E", scope: !608, file: !606, line: 1947, type: !609, scopeLine: 1947, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !591, retainedNodes: !628)
!608 = !DINamespace(name: "{impl#26}", scope: !315)
!609 = !DISubroutineType(types: !610)
!610 = !{!611, !583}
!611 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ControlFlow<core::result::Result<core::convert::Infallible, core::alloc::AllocError>, core::ptr::non_null::NonNull<u8>>", scope: !612, file: !2, size: 64, align: 64, elements: !613, templateParams: !23, identifier: "2b1bc1f25ca4f7899b86e2e7039c4df9")
!612 = !DINamespace(name: "control_flow", scope: !225)
!613 = !{!614}
!614 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !611, file: !2, size: 64, align: 64, elements: !615, templateParams: !23, identifier: "fd1316eb2883f5ae608cf6f1ac568676", discriminator: !627)
!615 = !{!616, !623}
!616 = !DIDerivedType(tag: DW_TAG_member, name: "Continue", scope: !614, file: !2, baseType: !617, size: 64, align: 64)
!617 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Continue", scope: !611, file: !2, size: 64, align: 64, elements: !618, templateParams: !620, identifier: "e7ebe7feacb8f42da794555eb78a7240")
!618 = !{!619}
!619 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !617, file: !2, baseType: !399, size: 64, align: 64)
!620 = !{!621, !622}
!621 = !DITemplateTypeParameter(name: "B", type: !502)
!622 = !DITemplateTypeParameter(name: "C", type: !399)
!623 = !DIDerivedType(tag: DW_TAG_member, name: "Break", scope: !614, file: !2, baseType: !624, size: 64, align: 64, extraData: i128 0)
!624 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Break", scope: !611, file: !2, size: 64, align: 64, elements: !625, templateParams: !620, identifier: "99f79ef63e652b8dfab744ac31b0a50d")
!625 = !{!626}
!626 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !624, file: !2, baseType: !502, align: 8)
!627 = !DIDerivedType(tag: DW_TAG_member, scope: !611, file: !2, baseType: !43, size: 64, align: 64, flags: DIFlagArtificial)
!628 = !{!629, !630, !604}
!629 = !DILocalVariable(name: "self", arg: 1, scope: !607, file: !606, line: 1947, type: !583)
!630 = !DILocalVariable(name: "v", scope: !631, file: !606, line: 1949, type: !399, align: 8)
!631 = distinct !DILexicalBlock(scope: !607, file: !606, line: 1949, column: 13)
!632 = !DILocation(line: 1950, column: 17, scope: !605, inlinedAt: !633)
!633 = !DILocation(line: 182, column: 27, scope: !497)
!634 = !DILocalVariable(name: "residual", scope: !635, file: !606, line: 1959, type: !502, align: 1)
!635 = distinct !DISubprogram(name: "from_residual<core::ptr::non_null::NonNull<[u8]>, core::alloc::AllocError, core::alloc::AllocError>", linkageName: "_ZN153_$LT$core..result..Result$LT$T$C$F$GT$$u20$as$u20$core..ops..try_trait..FromResidual$LT$core..result..Result$LT$core..convert..Infallible$C$E$GT$$GT$$GT$13from_residual17h464589d91c36cce3E", scope: !636, file: !606, line: 1959, type: !637, scopeLine: 1959, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !654, retainedNodes: !651)
!636 = !DINamespace(name: "{impl#27}", scope: !315)
!637 = !DISubroutineType(types: !638)
!638 = !{!314, !502, !639}
!639 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::panic::location::Location", baseType: !640, size: 64, align: 64, dwarfAddressSpace: 0)
!640 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Location", scope: !641, file: !2, size: 192, align: 64, elements: !643, templateParams: !23, identifier: "f862a06a515bcb95b0a2474a4028877b")
!641 = !DINamespace(name: "location", scope: !642)
!642 = !DINamespace(name: "panic", scope: !35)
!643 = !{!644, !649, !650}
!644 = !DIDerivedType(tag: DW_TAG_member, name: "file", scope: !640, file: !2, baseType: !645, size: 128, align: 64)
!645 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&str", file: !2, size: 128, align: 64, elements: !646, templateParams: !23, identifier: "857c99401054bcaa39f98e6e0c6d74b")
!646 = !{!647, !648}
!647 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !645, file: !2, baseType: !305, size: 64, align: 64)
!648 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !645, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!649 = !DIDerivedType(tag: DW_TAG_member, name: "line", scope: !640, file: !2, baseType: !390, size: 32, align: 32, offset: 128)
!650 = !DIDerivedType(tag: DW_TAG_member, name: "col", scope: !640, file: !2, baseType: !390, size: 32, align: 32, offset: 160)
!651 = !{!634, !652}
!652 = !DILocalVariable(name: "e", scope: !653, file: !606, line: 1961, type: !326, align: 1)
!653 = distinct !DILexicalBlock(scope: !635, file: !606, line: 1961, column: 13)
!654 = !{!324, !325, !655}
!655 = !DITemplateTypeParameter(name: "F", type: !326)
!656 = !DILocation(line: 1959, column: 22, scope: !635, inlinedAt: !657)
!657 = !DILocation(line: 182, column: 27, scope: !501)
!658 = !DILocation(line: 1961, column: 17, scope: !653, inlinedAt: !657)
!659 = !DILocalVariable(name: "t", scope: !660, file: !661, line: 725, type: !326, align: 1)
!660 = distinct !DISubprogram(name: "from<core::alloc::AllocError>", linkageName: "_ZN50_$LT$T$u20$as$u20$core..convert..From$LT$T$GT$$GT$4from17h066abea594f38e47E", scope: !662, file: !661, line: 725, type: !663, scopeLine: 725, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !666, retainedNodes: !665)
!661 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/convert/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "531608a51cd1b9b3916a83566b62987f")
!662 = !DINamespace(name: "{impl#4}", scope: !511)
!663 = !DISubroutineType(types: !664)
!664 = !{null, !326}
!665 = !{!659}
!666 = !{!667}
!667 = !DITemplateTypeParameter(name: "T", type: !326)
!668 = !DILocation(line: 725, column: 13, scope: !660, inlinedAt: !669)
!669 = !DILocation(line: 1961, column: 27, scope: !653, inlinedAt: !657)
!670 = !DILocation(line: 176, column: 19, scope: !486)
!671 = !DILocation(line: 176, column: 26, scope: !486)
!672 = !DILocalVariable(name: "self", arg: 1, scope: !673, file: !341, line: 128, type: !679)
!673 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hdb987aae0113dbafE", scope: !287, file: !341, line: 128, type: !674, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !677, retainedNodes: !678)
!674 = !DISubroutineType(types: !675)
!675 = !{!9, !676}
!676 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::alloc::layout::Layout", baseType: !287, size: 64, align: 64, dwarfAddressSpace: 0)
!677 = !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hdb987aae0113dbafE", scope: !287, file: !341, line: 128, type: !674, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!678 = !{!672}
!679 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::alloc::layout::Layout", baseType: !287, size: 64, align: 64, dwarfAddressSpace: 0)
!680 = !DILocation(line: 128, column: 23, scope: !673, inlinedAt: !681)
!681 = !DILocation(line: 177, column: 22, scope: !486)
!682 = !DILocalVariable(name: "self", arg: 1, scope: !683, file: !341, line: 214, type: !679)
!683 = distinct !DISubprogram(name: "dangling", linkageName: "_ZN4core5alloc6layout6Layout8dangling17h4516aed5d0c7777eE", scope: !287, file: !341, line: 214, type: !684, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !686, retainedNodes: !687)
!684 = !DISubroutineType(types: !685)
!685 = !{!399, !676}
!686 = !DISubprogram(name: "dangling", linkageName: "_ZN4core5alloc6layout6Layout8dangling17h4516aed5d0c7777eE", scope: !287, file: !341, line: 214, type: !684, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!687 = !{!682}
!688 = !DILocation(line: 214, column: 27, scope: !683, inlinedAt: !689)
!689 = !DILocation(line: 178, column: 58, scope: !486)
!690 = !DILocalVariable(name: "self", arg: 1, scope: !691, file: !341, line: 139, type: !679)
!691 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17hbf3080b74ec49364E", scope: !287, file: !341, line: 139, type: !674, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !692, retainedNodes: !693)
!692 = !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17hbf3080b74ec49364E", scope: !287, file: !341, line: 139, type: !674, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!693 = !{!690}
!694 = !DILocation(line: 139, column: 24, scope: !691, inlinedAt: !695)
!695 = !DILocation(line: 216, column: 76, scope: !683, inlinedAt: !689)
!696 = !DILocation(line: 176, column: 42, scope: !486)
!697 = !DILocation(line: 517, column: 39, scope: !524, inlinedAt: !531)
!698 = !DILocalVariable(name: "self", arg: 1, scope: !699, file: !398, line: 325, type: !399)
!699 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hc4760dae4f86b892E", scope: !399, file: !398, line: 325, type: !402, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !307, declaration: !404, retainedNodes: !700)
!700 = !{!698}
!701 = !DILocation(line: 325, column: 25, scope: !699, inlinedAt: !702)
!702 = !DILocation(line: 519, column: 75, scope: !524, inlinedAt: !531)
!703 = !DILocation(line: 181, column: 21, scope: !497)
!704 = !DILocation(line: 1947, column: 15, scope: !607, inlinedAt: !633)
!705 = !DILocation(line: 1207, column: 21, scope: !565, inlinedAt: !603)
!706 = !DILocation(line: 129, column: 9, scope: !673, inlinedAt: !681)
!707 = !DILocation(line: 180, column: 13, scope: !495)
!708 = !DILocalVariable(name: "len", arg: 2, scope: !709, file: !398, line: 517, type: !9)
!709 = distinct !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17h72e955e5ff5491ecE", scope: !298, file: !398, line: 517, type: !525, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !307, declaration: !527, retainedNodes: !710)
!710 = !{!711, !708}
!711 = !DILocalVariable(name: "data", arg: 1, scope: !709, file: !398, line: 517, type: !399)
!712 = !DILocation(line: 517, column: 57, scope: !709, inlinedAt: !713)
!713 = !DILocation(line: 183, column: 20, scope: !499)
!714 = !DILocalVariable(name: "len", arg: 2, scope: !715, file: !251, line: 773, type: !9)
!715 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17h3cdf895fc093adc4E", scope: !42, file: !251, line: 773, type: !534, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !307, retainedNodes: !716)
!716 = !{!717, !714}
!717 = !DILocalVariable(name: "data", arg: 1, scope: !715, file: !251, line: 773, type: !281)
!718 = !DILocation(line: 773, column: 56, scope: !715, inlinedAt: !719)
!719 = !DILocation(line: 519, column: 38, scope: !709, inlinedAt: !713)
!720 = !DILocalVariable(name: "metadata", arg: 2, scope: !721, file: !542, line: 130, type: !9)
!721 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17h3358e44d88ba823cE", scope: !543, file: !542, line: 128, type: !544, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !307, retainedNodes: !722)
!722 = !{!723, !720}
!723 = !DILocalVariable(name: "data_address", arg: 1, scope: !721, file: !542, line: 129, type: !546)
!724 = !DILocation(line: 130, column: 5, scope: !721, inlinedAt: !725)
!725 = !DILocation(line: 774, column: 5, scope: !715, inlinedAt: !719)
!726 = !DILocation(line: 177, column: 9, scope: !486)
!727 = !DILocation(line: 140, column: 9, scope: !691, inlinedAt: !695)
!728 = !DILocalVariable(name: "self", arg: 1, scope: !729, file: !353, line: 95, type: !293)
!729 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h4703354ee71a803bE", scope: !293, file: !353, line: 95, type: !730, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !732, retainedNodes: !733)
!730 = !DISubroutineType(types: !731)
!731 = !{!9, !293}
!732 = !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h4703354ee71a803bE", scope: !293, file: !353, line: 95, type: !730, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!733 = !{!728}
!734 = !DILocation(line: 95, column: 27, scope: !729, inlinedAt: !735)
!735 = !DILocation(line: 140, column: 20, scope: !691, inlinedAt: !695)
!736 = !DILocation(line: 96, column: 9, scope: !729, inlinedAt: !735)
!737 = !DILocalVariable(name: "addr", arg: 1, scope: !738, file: !251, line: 600, type: !9)
!738 = distinct !DISubprogram(name: "invalid_mut<u8>", linkageName: "_ZN4core3ptr11invalid_mut17hd3e9f168e458ee29E", scope: !42, file: !251, line: 600, type: !739, scopeLine: 600, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !307, retainedNodes: !741)
!739 = !DISubroutineType(types: !740)
!740 = !{!281, !9}
!741 = !{!737}
!742 = !DILocation(line: 600, column: 29, scope: !738, inlinedAt: !743)
!743 = !DILocation(line: 216, column: 41, scope: !683, inlinedAt: !689)
!744 = !DILocation(line: 606, column: 14, scope: !738, inlinedAt: !743)
!745 = !DILocalVariable(name: "ptr", arg: 1, scope: !746, file: !398, line: 197, type: !281)
!746 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hc586aa8313170d1fE", scope: !399, file: !398, line: 197, type: !457, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !307, declaration: !459, retainedNodes: !747)
!747 = !{!745}
!748 = !DILocation(line: 197, column: 39, scope: !746, inlinedAt: !749)
!749 = !DILocation(line: 216, column: 18, scope: !683, inlinedAt: !689)
!750 = !DILocalVariable(name: "ptr", arg: 1, scope: !751, file: !398, line: 200, type: !281)
!751 = !DILexicalBlockFile(scope: !752, file: !398, discriminator: 0)
!752 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h0a04fe082936c730E", scope: !466, file: !363, line: 2507, type: !468, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !307, retainedNodes: !753)
!753 = !{!750}
!754 = !DILocation(line: 200, column: 13, scope: !751, inlinedAt: !755)
!755 = !DILocation(line: 2519, column: 13, scope: !756, inlinedAt: !749)
!756 = !DILexicalBlockFile(scope: !746, file: !363, discriminator: 0)
!757 = !DILocalVariable(name: "self", arg: 1, scope: !758, file: !446, line: 34, type: !281)
!758 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hf367de08d3fab914E", scope: !476, file: !446, line: 34, type: !477, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !307, retainedNodes: !759)
!759 = !{!757}
!760 = !DILocation(line: 34, column: 26, scope: !758, inlinedAt: !761)
!761 = !DILocation(line: 200, column: 138, scope: !751, inlinedAt: !755)
!762 = !DILocation(line: 201, column: 13, scope: !746, inlinedAt: !749)
!763 = !DILocation(line: 326, column: 9, scope: !699, inlinedAt: !702)
!764 = !DILocation(line: 773, column: 42, scope: !533, inlinedAt: !539)
!765 = !DILocalVariable(name: "self", arg: 1, scope: !766, file: !446, line: 58, type: !281)
!766 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h5576fa9817368606E", scope: !476, file: !446, line: 58, type: !767, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !770, retainedNodes: !769)
!767 = !DISubroutineType(types: !768)
!768 = !{!546, !281}
!769 = !{!765}
!770 = !{!308, !771}
!771 = !DITemplateTypeParameter(name: "U", type: !7)
!772 = !DILocation(line: 58, column: 26, scope: !766, inlinedAt: !773)
!773 = !DILocation(line: 774, column: 29, scope: !533, inlinedAt: !539)
!774 = !DILocation(line: 59, column: 9, scope: !766, inlinedAt: !773)
!775 = !DILocation(line: 129, column: 5, scope: !541, inlinedAt: !550)
!776 = !DILocation(line: 135, column: 36, scope: !541, inlinedAt: !550)
!777 = !DILocation(line: 135, column: 14, scope: !541, inlinedAt: !550)
!778 = !DILocalVariable(name: "ptr", arg: 1, scope: !779, file: !398, line: 197, type: !435)
!779 = distinct !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h5354339c024b52ddE", scope: !298, file: !398, line: 197, type: !780, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !307, declaration: !782, retainedNodes: !783)
!780 = !DISubroutineType(types: !781)
!781 = !{!298, !435}
!782 = !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h5354339c024b52ddE", scope: !298, file: !398, line: 197, type: !780, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !307)
!783 = !{!778}
!784 = !DILocation(line: 197, column: 39, scope: !779, inlinedAt: !785)
!785 = !DILocation(line: 519, column: 18, scope: !524, inlinedAt: !531)
!786 = !DILocalVariable(name: "ptr", arg: 1, scope: !787, file: !398, line: 200, type: !435)
!787 = !DILexicalBlockFile(scope: !788, file: !398, discriminator: 0)
!788 = distinct !DISubprogram(name: "runtime<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17hcf0db1ab722c9c0eE", scope: !466, file: !363, line: 2507, type: !789, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !307, retainedNodes: !791)
!789 = !DISubroutineType(types: !790)
!790 = !{null, !435}
!791 = !{!786}
!792 = !DILocation(line: 200, column: 13, scope: !787, inlinedAt: !793)
!793 = !DILocation(line: 2519, column: 13, scope: !794, inlinedAt: !785)
!794 = !DILexicalBlockFile(scope: !779, file: !363, discriminator: 0)
!795 = !DILocalVariable(name: "self", arg: 1, scope: !796, file: !446, line: 34, type: !435)
!796 = distinct !DISubprogram(name: "is_null<[u8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h8d1359245bfa8916E", scope: !476, file: !446, line: 34, type: !797, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !307, retainedNodes: !799)
!797 = !DISubroutineType(types: !798)
!798 = !{!381, !435}
!799 = !{!795}
!800 = !DILocation(line: 34, column: 26, scope: !796, inlinedAt: !801)
!801 = !DILocation(line: 200, column: 138, scope: !787, inlinedAt: !793)
!802 = !DILocation(line: 201, column: 13, scope: !779, inlinedAt: !785)
!803 = !DILocation(line: 178, column: 18, scope: !486)
!804 = !DILocation(line: 178, column: 72, scope: !486)
!805 = !DILocation(line: 181, column: 34, scope: !495)
!806 = !DILocation(line: 186, column: 6, scope: !486)
!807 = !DILocation(line: 181, column: 79, scope: !495)
!808 = !DILocation(line: 92, column: 21, scope: !558, inlinedAt: !563)
!809 = !DILocalVariable(name: "self", scope: !810, file: !341, line: 128, type: !679, align: 8)
!810 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hdb987aae0113dbafE", scope: !287, file: !341, line: 128, type: !674, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !677, retainedNodes: !811)
!811 = !{!809}
!812 = !DILocation(line: 128, column: 23, scope: !810, inlinedAt: !813)
!813 = !DILocation(line: 98, column: 29, scope: !558, inlinedAt: !563)
!814 = !DILocalVariable(name: "self", scope: !815, file: !341, line: 139, type: !679, align: 8)
!815 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17hbf3080b74ec49364E", scope: !287, file: !341, line: 139, type: !674, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !692, retainedNodes: !816)
!816 = !{!814}
!817 = !DILocation(line: 139, column: 24, scope: !815, inlinedAt: !818)
!818 = !DILocation(line: 98, column: 44, scope: !558, inlinedAt: !563)
!819 = !DILocalVariable(name: "self", arg: 1, scope: !820, file: !353, line: 95, type: !293)
!820 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h4703354ee71a803bE", scope: !293, file: !353, line: 95, type: !730, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !732, retainedNodes: !821)
!821 = !{!819}
!822 = !DILocation(line: 95, column: 27, scope: !820, inlinedAt: !823)
!823 = !DILocation(line: 140, column: 20, scope: !815, inlinedAt: !818)
!824 = !DILocation(line: 1543, column: 9, scope: !552, inlinedAt: !557)
!825 = !DILocation(line: 96, column: 9, scope: !820, inlinedAt: !823)
!826 = !DILocation(line: 98, column: 9, scope: !558, inlinedAt: !563)
!827 = !DILocation(line: 181, column: 31, scope: !495)
!828 = !DILocation(line: 181, column: 56, scope: !495)
!829 = !DILocalVariable(name: "layout", scope: !830, file: !276, line: 169, type: !287, align: 8)
!830 = distinct !DISubprogram(name: "alloc_zeroed", linkageName: "_ZN5alloc5alloc12alloc_zeroed17h93e398e881159908E", scope: !277, file: !276, line: 169, type: !559, scopeLine: 169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !831)
!831 = !{!829}
!832 = !DILocation(line: 169, column: 28, scope: !830, inlinedAt: !833)
!833 = !DILocation(line: 181, column: 43, scope: !495)
!834 = !DILocalVariable(name: "self", scope: !835, file: !341, line: 128, type: !679, align: 8)
!835 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hdb987aae0113dbafE", scope: !287, file: !341, line: 128, type: !674, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !677, retainedNodes: !836)
!836 = !{!834}
!837 = !DILocation(line: 128, column: 23, scope: !835, inlinedAt: !838)
!838 = !DILocation(line: 170, column: 41, scope: !830, inlinedAt: !833)
!839 = !DILocalVariable(name: "self", scope: !840, file: !341, line: 139, type: !679, align: 8)
!840 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17hbf3080b74ec49364E", scope: !287, file: !341, line: 139, type: !674, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !692, retainedNodes: !841)
!841 = !{!839}
!842 = !DILocation(line: 139, column: 24, scope: !840, inlinedAt: !843)
!843 = !DILocation(line: 170, column: 56, scope: !830, inlinedAt: !833)
!844 = !DILocalVariable(name: "self", arg: 1, scope: !845, file: !353, line: 95, type: !293)
!845 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h4703354ee71a803bE", scope: !293, file: !353, line: 95, type: !730, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !732, retainedNodes: !846)
!846 = !{!844}
!847 = !DILocation(line: 95, column: 27, scope: !845, inlinedAt: !848)
!848 = !DILocation(line: 140, column: 20, scope: !840, inlinedAt: !843)
!849 = !DILocation(line: 96, column: 9, scope: !845, inlinedAt: !848)
!850 = !DILocation(line: 170, column: 14, scope: !830, inlinedAt: !833)
!851 = !DILocation(line: 182, column: 40, scope: !497)
!852 = !DILocalVariable(name: "ptr", arg: 1, scope: !853, file: !398, line: 222, type: !281)
!853 = distinct !DISubprogram(name: "new<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$3new17h24c6d3b407fe0e83E", scope: !399, file: !398, line: 222, type: !854, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !307, declaration: !856, retainedNodes: !857)
!854 = !DISubroutineType(types: !855)
!855 = !{!567, !281}
!856 = !DISubprogram(name: "new<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$3new17h24c6d3b407fe0e83E", scope: !399, file: !398, line: 222, type: !854, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !307)
!857 = !{!852}
!858 = !DILocation(line: 222, column: 22, scope: !853, inlinedAt: !633)
!859 = !DILocalVariable(name: "self", arg: 1, scope: !860, file: !446, line: 34, type: !281)
!860 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hf367de08d3fab914E", scope: !476, file: !446, line: 34, type: !477, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !307, retainedNodes: !861)
!861 = !{!859}
!862 = !DILocation(line: 34, column: 26, scope: !860, inlinedAt: !863)
!863 = !DILocation(line: 223, column: 17, scope: !853, inlinedAt: !633)
!864 = !DILocalVariable(name: "ptr", arg: 1, scope: !865, file: !446, line: 36, type: !281)
!865 = distinct !DISubprogram(name: "runtime_impl", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null12runtime_impl17h8587ff9a8de63568E", scope: !866, file: !446, line: 36, type: !477, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !867)
!866 = !DINamespace(name: "is_null", scope: !476)
!867 = !{!864}
!868 = !DILocation(line: 36, column: 25, scope: !865, inlinedAt: !869)
!869 = !DILocation(line: 51, column: 18, scope: !860, inlinedAt: !863)
!870 = !DILocalVariable(name: "self", arg: 1, scope: !871, file: !446, line: 210, type: !281)
!871 = distinct !DISubprogram(name: "addr<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4addr17hb77ea7362a475c8aE", scope: !476, file: !446, line: 210, type: !872, scopeLine: 210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !307, retainedNodes: !874)
!872 = !DISubroutineType(types: !873)
!873 = !{!9, !281}
!874 = !{!870}
!875 = !DILocation(line: 210, column: 17, scope: !871, inlinedAt: !876)
!876 = !DILocation(line: 37, column: 17, scope: !865, inlinedAt: !869)
!877 = !DILocalVariable(name: "self", arg: 1, scope: !878, file: !446, line: 58, type: !281)
!878 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h5576fa9817368606E", scope: !476, file: !446, line: 58, type: !767, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !770, retainedNodes: !879)
!879 = !{!877}
!880 = !DILocation(line: 58, column: 26, scope: !878, inlinedAt: !881)
!881 = !DILocation(line: 214, column: 38, scope: !871, inlinedAt: !876)
!882 = !DILocalVariable(name: "ptr", arg: 1, scope: !883, file: !398, line: 197, type: !281)
!883 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hc586aa8313170d1fE", scope: !399, file: !398, line: 197, type: !457, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !307, declaration: !459, retainedNodes: !884)
!884 = !{!882}
!885 = !DILocation(line: 197, column: 39, scope: !883, inlinedAt: !886)
!886 = !DILocation(line: 225, column: 27, scope: !853, inlinedAt: !633)
!887 = !DILocalVariable(name: "ptr", arg: 1, scope: !888, file: !398, line: 200, type: !281)
!888 = !DILexicalBlockFile(scope: !889, file: !398, discriminator: 0)
!889 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h0a04fe082936c730E", scope: !466, file: !363, line: 2507, type: !468, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !307, retainedNodes: !890)
!890 = !{!887}
!891 = !DILocation(line: 200, column: 13, scope: !888, inlinedAt: !892)
!892 = !DILocation(line: 2519, column: 13, scope: !893, inlinedAt: !886)
!893 = !DILexicalBlockFile(scope: !883, file: !363, discriminator: 0)
!894 = !DILocalVariable(name: "self", arg: 1, scope: !895, file: !446, line: 34, type: !281)
!895 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hf367de08d3fab914E", scope: !476, file: !446, line: 34, type: !477, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !307, retainedNodes: !896)
!896 = !{!894}
!897 = !DILocation(line: 34, column: 26, scope: !895, inlinedAt: !898)
!898 = !DILocation(line: 200, column: 138, scope: !888, inlinedAt: !892)
!899 = !DILocation(line: 214, column: 18, scope: !871, inlinedAt: !876)
!900 = !DILocation(line: 37, column: 13, scope: !865, inlinedAt: !869)
!901 = !DILocation(line: 223, column: 12, scope: !853, inlinedAt: !633)
!902 = !DILocation(line: 227, column: 13, scope: !853, inlinedAt: !633)
!903 = !DILocation(line: 223, column: 9, scope: !853, inlinedAt: !633)
!904 = !DILocation(line: 201, column: 13, scope: !883, inlinedAt: !886)
!905 = !DILocation(line: 225, column: 13, scope: !853, inlinedAt: !633)
!906 = !DILocation(line: 1208, column: 15, scope: !565, inlinedAt: !603)
!907 = !DILocation(line: 1208, column: 9, scope: !565, inlinedAt: !603)
!908 = !DILocation(line: 1210, column: 21, scope: !565, inlinedAt: !603)
!909 = !DILocation(line: 1210, column: 28, scope: !565, inlinedAt: !603)
!910 = !DILocation(line: 1209, column: 18, scope: !565, inlinedAt: !603)
!911 = !DILocation(line: 1209, column: 18, scope: !601, inlinedAt: !603)
!912 = !DILocation(line: 1209, column: 24, scope: !601, inlinedAt: !603)
!913 = !DILocation(line: 1209, column: 28, scope: !565, inlinedAt: !603)
!914 = !DILocation(line: 1948, column: 15, scope: !607, inlinedAt: !633)
!915 = !DILocation(line: 1948, column: 9, scope: !607, inlinedAt: !633)
!916 = !DILocation(line: 1949, column: 16, scope: !607, inlinedAt: !633)
!917 = !DILocation(line: 1949, column: 16, scope: !631, inlinedAt: !633)
!918 = !DILocation(line: 1949, column: 22, scope: !631, inlinedAt: !633)
!919 = !DILocation(line: 1949, column: 45, scope: !607, inlinedAt: !633)
!920 = !DILocation(line: 1950, column: 23, scope: !605, inlinedAt: !633)
!921 = !DILocation(line: 1950, column: 48, scope: !607, inlinedAt: !633)
!922 = !DILocation(line: 182, column: 21, scope: !499)
!923 = !DILocation(line: 182, column: 27, scope: !521)
!924 = !DILocation(line: 517, column: 39, scope: !709, inlinedAt: !713)
!925 = !DILocalVariable(name: "self", arg: 1, scope: !926, file: !398, line: 325, type: !399)
!926 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hc4760dae4f86b892E", scope: !399, file: !398, line: 325, type: !402, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !307, declaration: !404, retainedNodes: !927)
!927 = !{!925}
!928 = !DILocation(line: 325, column: 25, scope: !926, inlinedAt: !929)
!929 = !DILocation(line: 519, column: 75, scope: !709, inlinedAt: !713)
!930 = !DILocation(line: 326, column: 9, scope: !926, inlinedAt: !929)
!931 = !DILocation(line: 773, column: 42, scope: !715, inlinedAt: !719)
!932 = !DILocalVariable(name: "self", arg: 1, scope: !933, file: !446, line: 58, type: !281)
!933 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h5576fa9817368606E", scope: !476, file: !446, line: 58, type: !767, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !770, retainedNodes: !934)
!934 = !{!932}
!935 = !DILocation(line: 58, column: 26, scope: !933, inlinedAt: !936)
!936 = !DILocation(line: 774, column: 29, scope: !715, inlinedAt: !719)
!937 = !DILocation(line: 59, column: 9, scope: !933, inlinedAt: !936)
!938 = !DILocation(line: 129, column: 5, scope: !721, inlinedAt: !725)
!939 = !DILocation(line: 135, column: 36, scope: !721, inlinedAt: !725)
!940 = !DILocation(line: 135, column: 14, scope: !721, inlinedAt: !725)
!941 = !DILocalVariable(name: "ptr", arg: 1, scope: !942, file: !398, line: 197, type: !435)
!942 = distinct !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h5354339c024b52ddE", scope: !298, file: !398, line: 197, type: !780, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !307, declaration: !782, retainedNodes: !943)
!943 = !{!941}
!944 = !DILocation(line: 197, column: 39, scope: !942, inlinedAt: !945)
!945 = !DILocation(line: 519, column: 18, scope: !709, inlinedAt: !713)
!946 = !DILocalVariable(name: "ptr", arg: 1, scope: !947, file: !398, line: 200, type: !435)
!947 = !DILexicalBlockFile(scope: !948, file: !398, discriminator: 0)
!948 = distinct !DISubprogram(name: "runtime<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17hcf0db1ab722c9c0eE", scope: !466, file: !363, line: 2507, type: !789, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !307, retainedNodes: !949)
!949 = !{!946}
!950 = !DILocation(line: 200, column: 13, scope: !947, inlinedAt: !951)
!951 = !DILocation(line: 2519, column: 13, scope: !952, inlinedAt: !945)
!952 = !DILexicalBlockFile(scope: !942, file: !363, discriminator: 0)
!953 = !DILocalVariable(name: "self", arg: 1, scope: !954, file: !446, line: 34, type: !435)
!954 = distinct !DISubprogram(name: "is_null<[u8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h8d1359245bfa8916E", scope: !476, file: !446, line: 34, type: !797, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !307, retainedNodes: !955)
!955 = !{!953}
!956 = !DILocation(line: 34, column: 26, scope: !954, inlinedAt: !957)
!957 = !DILocation(line: 200, column: 138, scope: !947, inlinedAt: !951)
!958 = !DILocation(line: 201, column: 13, scope: !942, inlinedAt: !945)
!959 = !DILocation(line: 183, column: 17, scope: !499)
!960 = !DILocation(line: 184, column: 13, scope: !486)
!961 = !DILocation(line: 1961, column: 23, scope: !653, inlinedAt: !657)
!962 = distinct !DISubprogram(name: "from_raw<[u8; 8]>", linkageName: "_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17hb79ba0c02be8f3c9E", scope: !964, file: !963, line: 950, type: !966, scopeLine: 950, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !971, retainedNodes: !969)
!963 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/boxed.rs", directory: "", checksumkind: CSK_MD5, checksum: "220b829ed773aa995e7e1275cc5f1b0b")
!964 = !DINamespace(name: "{impl#6}", scope: !965)
!965 = !DINamespace(name: "boxed", scope: !278)
!966 = !DISubroutineType(types: !967)
!967 = !{!210, !968}
!968 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut [u8; 8]", baseType: !211, size: 64, align: 64, dwarfAddressSpace: 0)
!969 = !{!970}
!970 = !DILocalVariable(name: "raw", arg: 1, scope: !962, file: !963, line: 950, type: !968)
!971 = !{!972}
!972 = !DITemplateTypeParameter(name: "T", type: !211)
!973 = !DILocalVariable(name: "alloc", scope: !974, file: !963, line: 1006, type: !333, align: 1)
!974 = distinct !DISubprogram(name: "from_raw_in<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$11from_raw_in17hf53cc1bae97f06e9E", scope: !975, file: !963, line: 1006, type: !976, scopeLine: 1006, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !980, retainedNodes: !978)
!975 = !DINamespace(name: "{impl#7}", scope: !965)
!976 = !DISubroutineType(types: !977)
!977 = !{!210, !968, !333}
!978 = !{!979, !973}
!979 = !DILocalVariable(name: "raw", arg: 1, scope: !974, file: !963, line: 1006, type: !968)
!980 = !{!972, !981}
!981 = !DITemplateTypeParameter(name: "A", type: !333)
!982 = !DILocation(line: 1006, column: 50, scope: !974, inlinedAt: !983)
!983 = !DILocation(line: 951, column: 18, scope: !962)
!984 = !DILocation(line: 950, column: 28, scope: !962)
!985 = !DILocation(line: 1006, column: 37, scope: !974, inlinedAt: !983)
!986 = !DILocalVariable(name: "ptr", arg: 1, scope: !987, file: !988, line: 88, type: !968)
!987 = distinct !DISubprogram(name: "new_unchecked<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h73332fe6577d9e84E", scope: !989, file: !988, line: 88, type: !1000, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !971, declaration: !1002, retainedNodes: !1003)
!988 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/unique.rs", directory: "", checksumkind: CSK_MD5, checksum: "b03d94b280bcfecff8d78a47d618956e")
!989 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<[u8; 8]>", scope: !990, file: !2, size: 64, align: 64, elements: !991, templateParams: !971, identifier: "57079f3cbe2d0cffdd47add65000cb93")
!990 = !DINamespace(name: "unique", scope: !42)
!991 = !{!992, !997}
!992 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !989, file: !2, baseType: !993, size: 64, align: 64)
!993 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<[u8; 8]>", scope: !299, file: !2, size: 64, align: 64, elements: !994, templateParams: !971, identifier: "3f920d05121492355591a16a79cc340")
!994 = !{!995}
!995 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !993, file: !2, baseType: !996, size: 64, align: 64)
!996 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const [u8; 8]", baseType: !211, size: 64, align: 64, dwarfAddressSpace: 0)
!997 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !989, file: !2, baseType: !998, align: 8)
!998 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<[u8; 8]>", scope: !999, file: !2, align: 8, elements: !23, templateParams: !971, identifier: "7fbfa8022441f38939d49c57281d5aa3")
!999 = !DINamespace(name: "marker", scope: !35)
!1000 = !DISubroutineType(types: !1001)
!1001 = !{!989, !968}
!1002 = !DISubprogram(name: "new_unchecked<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h73332fe6577d9e84E", scope: !989, file: !988, line: 88, type: !1000, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !971)
!1003 = !{!986}
!1004 = !DILocation(line: 88, column: 39, scope: !987, inlinedAt: !1005)
!1005 = !DILocation(line: 1007, column: 22, scope: !974, inlinedAt: !983)
!1006 = !DILocalVariable(name: "ptr", arg: 1, scope: !1007, file: !398, line: 197, type: !968)
!1007 = distinct !DISubprogram(name: "new_unchecked<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h0a48ef5e36cc0920E", scope: !993, file: !398, line: 197, type: !1008, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !971, declaration: !1010, retainedNodes: !1011)
!1008 = !DISubroutineType(types: !1009)
!1009 = !{!993, !968}
!1010 = !DISubprogram(name: "new_unchecked<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h0a48ef5e36cc0920E", scope: !993, file: !398, line: 197, type: !1008, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !971)
!1011 = !{!1006}
!1012 = !DILocation(line: 197, column: 39, scope: !1007, inlinedAt: !1013)
!1013 = !DILocation(line: 90, column: 36, scope: !987, inlinedAt: !1005)
!1014 = !DILocalVariable(name: "ptr", arg: 1, scope: !1015, file: !398, line: 200, type: !968)
!1015 = !DILexicalBlockFile(scope: !1016, file: !398, discriminator: 0)
!1016 = distinct !DISubprogram(name: "runtime<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17hd8f225d4b060f936E", scope: !466, file: !363, line: 2507, type: !1017, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !971, retainedNodes: !1019)
!1017 = !DISubroutineType(types: !1018)
!1018 = !{null, !968}
!1019 = !{!1014}
!1020 = !DILocation(line: 200, column: 13, scope: !1015, inlinedAt: !1021)
!1021 = !DILocation(line: 2519, column: 13, scope: !1022, inlinedAt: !1013)
!1022 = !DILexicalBlockFile(scope: !1007, file: !363, discriminator: 0)
!1023 = !DILocalVariable(name: "self", arg: 1, scope: !1024, file: !446, line: 34, type: !968)
!1024 = distinct !DISubprogram(name: "is_null<[u8; 8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h785ec007c6ce51aeE", scope: !476, file: !446, line: 34, type: !1025, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !971, retainedNodes: !1027)
!1025 = !DISubroutineType(types: !1026)
!1026 = !{!381, !968}
!1027 = !{!1023}
!1028 = !DILocation(line: 34, column: 26, scope: !1024, inlinedAt: !1029)
!1029 = !DILocation(line: 200, column: 138, scope: !1015, inlinedAt: !1021)
!1030 = !DILocation(line: 201, column: 13, scope: !1007, inlinedAt: !1013)
!1031 = !DILocation(line: 90, column: 18, scope: !987, inlinedAt: !1005)
!1032 = !DILocation(line: 1007, column: 9, scope: !974, inlinedAt: !983)
!1033 = !DILocation(line: 952, column: 6, scope: !962)
!1034 = !{i64 1}
!1035 = distinct !DISubprogram(name: "into_raw<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17hf09659fefc0e361cE", scope: !975, file: !963, line: 1051, type: !1036, scopeLine: 1051, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !980, retainedNodes: !1038)
!1036 = !DISubroutineType(types: !1037)
!1037 = !{!968, !210}
!1038 = !{!1039}
!1039 = !DILocalVariable(name: "b", arg: 1, scope: !1035, file: !963, line: 1051, type: !210)
!1040 = !DILocation(line: 1051, column: 21, scope: !1035)
!1041 = !DILocalVariable(name: "b", arg: 1, scope: !1042, file: !963, line: 1103, type: !210)
!1042 = distinct !DISubprogram(name: "into_raw_with_allocator<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$23into_raw_with_allocator17h270f11997eedca71E", scope: !975, file: !963, line: 1103, type: !1043, scopeLine: 1103, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !980, retainedNodes: !1049)
!1043 = !DISubroutineType(types: !1044)
!1044 = !{!1045, !210}
!1045 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(*mut [u8; 8], alloc::alloc::Global)", file: !2, size: 64, align: 64, elements: !1046, templateParams: !23, identifier: "8261421c82ce2ad47773787c50fec89")
!1046 = !{!1047, !1048}
!1047 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !1045, file: !2, baseType: !968, size: 64, align: 64)
!1048 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !1045, file: !2, baseType: !333, align: 8, offset: 64)
!1049 = !{!1041, !1050, !1052}
!1050 = !DILocalVariable(name: "leaked", scope: !1051, file: !963, line: 1104, type: !989, align: 8)
!1051 = distinct !DILexicalBlock(scope: !1042, file: !963, line: 1104, column: 9)
!1052 = !DILocalVariable(name: "alloc", scope: !1051, file: !963, line: 1104, type: !333, align: 1)
!1053 = !DILocation(line: 1103, column: 36, scope: !1042, inlinedAt: !1054)
!1054 = !DILocation(line: 1052, column: 9, scope: !1035)
!1055 = !DILocalVariable(name: "b", arg: 1, scope: !1056, file: !963, line: 1115, type: !210)
!1056 = distinct !DISubprogram(name: "into_unique<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$11into_unique17h8573bbe41ea9c9d4E", scope: !975, file: !963, line: 1115, type: !1057, scopeLine: 1115, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !980, retainedNodes: !1063)
!1057 = !DISubroutineType(types: !1058)
!1058 = !{!1059, !210}
!1059 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(core::ptr::unique::Unique<[u8; 8]>, alloc::alloc::Global)", file: !2, size: 64, align: 64, elements: !1060, templateParams: !23, identifier: "46594eee029b2bbaca745fac456633f4")
!1060 = !{!1061, !1062}
!1061 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !1059, file: !2, baseType: !989, size: 64, align: 64)
!1062 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !1059, file: !2, baseType: !333, align: 8, offset: 64)
!1063 = !{!1055, !1064}
!1064 = !DILocalVariable(name: "alloc", scope: !1065, file: !963, line: 1121, type: !333, align: 1)
!1065 = distinct !DILexicalBlock(scope: !1056, file: !963, line: 1121, column: 9)
!1066 = !DILocation(line: 1115, column: 24, scope: !1056, inlinedAt: !1067)
!1067 = !DILocation(line: 1104, column: 31, scope: !1042, inlinedAt: !1054)
!1068 = !DILocalVariable(name: "src", scope: !1069, file: !251, line: 1146, type: !1076, align: 8)
!1069 = distinct !DISubprogram(name: "read<alloc::alloc::Global>", linkageName: "_ZN4core3ptr4read17h8f0a580045494370E", scope: !42, file: !251, line: 1146, type: !1070, scopeLine: 1146, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1074, retainedNodes: !1073)
!1070 = !DISubroutineType(types: !1071)
!1071 = !{null, !1072}
!1072 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const alloc::alloc::Global", baseType: !333, size: 64, align: 64, dwarfAddressSpace: 0)
!1073 = !{!1068}
!1074 = !{!1075}
!1075 = !DITemplateTypeParameter(name: "T", type: !333)
!1076 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::alloc::Global", baseType: !333, size: 64, align: 64, dwarfAddressSpace: 0)
!1077 = !DILocation(line: 1146, column: 29, scope: !1069, inlinedAt: !1078)
!1078 = !DILocation(line: 1121, column: 30, scope: !1056, inlinedAt: !1067)
!1079 = !DILocalVariable(name: "b", arg: 1, scope: !1080, file: !963, line: 1174, type: !210)
!1080 = distinct !DISubprogram(name: "leak<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$4leak17h34246133e522ae31E", scope: !975, file: !963, line: 1174, type: !1081, scopeLine: 1174, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !980, retainedNodes: !1084)
!1081 = !DISubroutineType(types: !1082)
!1082 = !{!1083, !210}
!1083 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut [u8; 8]", baseType: !211, size: 64, align: 64, dwarfAddressSpace: 0)
!1084 = !{!1079}
!1085 = !DILocation(line: 1174, column: 21, scope: !1080, inlinedAt: !1086)
!1086 = !DILocation(line: 1122, column: 23, scope: !1065, inlinedAt: !1067)
!1087 = !DILocalVariable(name: "value", arg: 1, scope: !1088, file: !1089, line: 70, type: !210)
!1088 = distinct !DISubprogram(name: "new<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17hfef14251aa32e6a5E", scope: !1090, file: !1089, line: 70, type: !1094, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !216, declaration: !1096, retainedNodes: !1097)
!1089 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/manually_drop.rs", directory: "", checksumkind: CSK_MD5, checksum: "757172e61d55c773a9468e6d26f74706")
!1090 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ManuallyDrop<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", scope: !1091, file: !2, size: 64, align: 64, elements: !1092, templateParams: !216, identifier: "2075b9cdf4705a4fcfe3f07d2718950f")
!1091 = !DINamespace(name: "manually_drop", scope: !207)
!1092 = !{!1093}
!1093 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !1090, file: !2, baseType: !210, size: 64, align: 64)
!1094 = !DISubroutineType(types: !1095)
!1095 = !{!1090, !210}
!1096 = !DISubprogram(name: "new<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17hfef14251aa32e6a5E", scope: !1090, file: !1089, line: 70, type: !1094, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !216)
!1097 = !{!1087}
!1098 = !DILocation(line: 70, column: 22, scope: !1088, inlinedAt: !1099)
!1099 = !DILocation(line: 1178, column: 24, scope: !1080, inlinedAt: !1086)
!1100 = !DILocation(line: 1104, column: 22, scope: !1051, inlinedAt: !1054)
!1101 = !DILocation(line: 1121, column: 13, scope: !1065, inlinedAt: !1067)
!1102 = !DILocalVariable(name: "self", arg: 1, scope: !1103, file: !1089, line: 152, type: !1110)
!1103 = distinct !DISubprogram(name: "deref<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN91_$LT$core..mem..manually_drop..ManuallyDrop$LT$T$GT$$u20$as$u20$core..ops..deref..Deref$GT$5deref17h377c666b9c3c4497E", scope: !1104, file: !1089, line: 152, type: !1105, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !216, retainedNodes: !1109)
!1104 = !DINamespace(name: "{impl#2}", scope: !1091)
!1105 = !DISubroutineType(types: !1106)
!1106 = !{!1107, !1108}
!1107 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::boxed::Box<[u8; 8], alloc::alloc::Global>", baseType: !210, size: 64, align: 64, dwarfAddressSpace: 0)
!1108 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", baseType: !1090, size: 64, align: 64, dwarfAddressSpace: 0)
!1109 = !{!1102}
!1110 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", baseType: !1090, size: 64, align: 64, dwarfAddressSpace: 0)
!1111 = !DILocation(line: 152, column: 14, scope: !1103, inlinedAt: !1099)
!1112 = !DILocalVariable(name: "self", scope: !1113, file: !988, line: 106, type: !989, align: 8)
!1113 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h419b92607f6813ddE", scope: !989, file: !988, line: 106, type: !1114, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !971, declaration: !1116, retainedNodes: !1117)
!1114 = !DISubroutineType(types: !1115)
!1115 = !{!968, !989}
!1116 = !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h419b92607f6813ddE", scope: !989, file: !988, line: 106, type: !1114, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !971)
!1117 = !{!1112}
!1118 = !DILocation(line: 106, column: 25, scope: !1113, inlinedAt: !1119)
!1119 = !DILocation(line: 1178, column: 52, scope: !1080, inlinedAt: !1086)
!1120 = !DILocation(line: 1104, column: 14, scope: !1051, inlinedAt: !1054)
!1121 = !DILocalVariable(name: "pointer", arg: 1, scope: !1122, file: !988, line: 194, type: !993)
!1122 = distinct !DISubprogram(name: "from<[u8; 8]>", linkageName: "_ZN119_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..non_null..NonNull$LT$T$GT$$GT$$GT$4from17ha40af31840a7b6c6E", scope: !1123, file: !988, line: 194, type: !1124, scopeLine: 194, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !971, retainedNodes: !1126)
!1123 = !DINamespace(name: "{impl#11}", scope: !990)
!1124 = !DISubroutineType(types: !1125)
!1125 = !{!989, !993}
!1126 = !{!1121}
!1127 = !DILocation(line: 194, column: 13, scope: !1122, inlinedAt: !1128)
!1128 = !DILocation(line: 184, column: 9, scope: !1129, inlinedAt: !1135)
!1129 = distinct !DISubprogram(name: "from<[u8; 8]>", linkageName: "_ZN95_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17h91543d88f21d8478E", scope: !1130, file: !988, line: 183, type: !1131, scopeLine: 183, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !971, retainedNodes: !1133)
!1130 = !DINamespace(name: "{impl#10}", scope: !990)
!1131 = !DISubroutineType(types: !1132)
!1132 = !{!989, !1083}
!1133 = !{!1134}
!1134 = !DILocalVariable(name: "reference", arg: 1, scope: !1129, file: !988, line: 183, type: !968)
!1135 = !DILocation(line: 1122, column: 10, scope: !1065, inlinedAt: !1067)
!1136 = !DILocalVariable(name: "self", scope: !1137, file: !988, line: 106, type: !989, align: 8)
!1137 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h419b92607f6813ddE", scope: !989, file: !988, line: 106, type: !1114, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !971, declaration: !1116, retainedNodes: !1138)
!1138 = !{!1136}
!1139 = !DILocation(line: 106, column: 25, scope: !1137, inlinedAt: !1140)
!1140 = !DILocation(line: 1105, column: 17, scope: !1051, inlinedAt: !1054)
!1141 = !DILocalVariable(name: "self", arg: 1, scope: !1142, file: !398, line: 325, type: !993)
!1142 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h2210e2fefd248f9fE", scope: !993, file: !398, line: 325, type: !1143, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !971, declaration: !1145, retainedNodes: !1146)
!1143 = !DISubroutineType(types: !1144)
!1144 = !{!968, !993}
!1145 = !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h2210e2fefd248f9fE", scope: !993, file: !398, line: 325, type: !1143, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !971)
!1146 = !{!1141}
!1147 = !DILocation(line: 325, column: 25, scope: !1142, inlinedAt: !1148)
!1148 = !DILocation(line: 107, column: 22, scope: !1137, inlinedAt: !1140)
!1149 = !DILocation(line: 71, column: 9, scope: !1088, inlinedAt: !1099)
!1150 = !DILocalVariable(name: "self", arg: 1, scope: !1151, file: !398, line: 325, type: !993)
!1151 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h2210e2fefd248f9fE", scope: !993, file: !398, line: 325, type: !1143, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !971, declaration: !1145, retainedNodes: !1152)
!1152 = !{!1150}
!1153 = !DILocation(line: 325, column: 25, scope: !1151, inlinedAt: !1154)
!1154 = !DILocation(line: 107, column: 22, scope: !1113, inlinedAt: !1119)
!1155 = !DILocation(line: 326, column: 9, scope: !1151, inlinedAt: !1154)
!1156 = !DILocation(line: 183, column: 13, scope: !1129, inlinedAt: !1135)
!1157 = !DILocalVariable(name: "reference", arg: 1, scope: !1158, file: !398, line: 809, type: !968)
!1158 = distinct !DISubprogram(name: "from<[u8; 8]>", linkageName: "_ZN98_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17h02934a84f942dd93E", scope: !1159, file: !398, line: 809, type: !1160, scopeLine: 809, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !971, retainedNodes: !1162)
!1159 = !DINamespace(name: "{impl#17}", scope: !299)
!1160 = !DISubroutineType(types: !1161)
!1161 = !{!993, !1083}
!1162 = !{!1157}
!1163 = !DILocation(line: 809, column: 13, scope: !1158, inlinedAt: !1164)
!1164 = !DILocation(line: 184, column: 20, scope: !1129, inlinedAt: !1135)
!1165 = !DILocation(line: 811, column: 18, scope: !1158, inlinedAt: !1164)
!1166 = !DILocation(line: 326, column: 9, scope: !1142, inlinedAt: !1148)
!1167 = !DILocation(line: 1105, column: 9, scope: !1051, inlinedAt: !1054)
!1168 = !DILocation(line: 1053, column: 6, scope: !1035)
!1169 = distinct !DISubprogram(name: "deallocate", linkageName: "_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h44bb418f3294c6d1E", scope: !311, file: !276, line: 250, type: !1170, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1172)
!1170 = !DISubroutineType(types: !1171)
!1171 = !{null, !332, !399, !287}
!1172 = !{!1173, !1174, !1175}
!1173 = !DILocalVariable(name: "self", arg: 1, scope: !1169, file: !276, line: 250, type: !332)
!1174 = !DILocalVariable(name: "ptr", arg: 2, scope: !1169, file: !276, line: 250, type: !399)
!1175 = !DILocalVariable(name: "layout", arg: 3, scope: !1169, file: !276, line: 250, type: !287)
!1176 = !DILocation(line: 250, column: 26, scope: !1169)
!1177 = !DILocation(line: 250, column: 33, scope: !1169)
!1178 = !DILocalVariable(name: "self", arg: 1, scope: !1179, file: !398, line: 325, type: !399)
!1179 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hc4760dae4f86b892E", scope: !399, file: !398, line: 325, type: !402, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !307, declaration: !404, retainedNodes: !1180)
!1180 = !{!1178}
!1181 = !DILocation(line: 325, column: 25, scope: !1179, inlinedAt: !1182)
!1182 = !DILocation(line: 254, column: 34, scope: !1169)
!1183 = !DILocation(line: 250, column: 51, scope: !1169)
!1184 = !DILocalVariable(name: "self", arg: 1, scope: !1185, file: !341, line: 128, type: !679)
!1185 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hdb987aae0113dbafE", scope: !287, file: !341, line: 128, type: !674, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !677, retainedNodes: !1186)
!1186 = !{!1184}
!1187 = !DILocation(line: 128, column: 23, scope: !1185, inlinedAt: !1188)
!1188 = !DILocation(line: 251, column: 19, scope: !1169)
!1189 = !DILocation(line: 251, column: 12, scope: !1169)
!1190 = !DILocation(line: 251, column: 9, scope: !1169)
!1191 = !DILocation(line: 326, column: 9, scope: !1179, inlinedAt: !1182)
!1192 = !DILocalVariable(name: "ptr", arg: 1, scope: !1193, file: !276, line: 116, type: !281)
!1193 = distinct !DISubprogram(name: "dealloc", linkageName: "_ZN5alloc5alloc7dealloc17h699b61f56d334e56E", scope: !277, file: !276, line: 116, type: !1194, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1196)
!1194 = !DISubroutineType(types: !1195)
!1195 = !{null, !281, !287}
!1196 = !{!1192, !1197}
!1197 = !DILocalVariable(name: "layout", scope: !1193, file: !276, line: 116, type: !287, align: 8)
!1198 = !DILocation(line: 116, column: 23, scope: !1193, inlinedAt: !1199)
!1199 = !DILocation(line: 254, column: 22, scope: !1169)
!1200 = !DILocation(line: 254, column: 44, scope: !1169)
!1201 = !DILocation(line: 116, column: 37, scope: !1193, inlinedAt: !1199)
!1202 = !DILocalVariable(name: "self", scope: !1203, file: !341, line: 128, type: !679, align: 8)
!1203 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hdb987aae0113dbafE", scope: !287, file: !341, line: 128, type: !674, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !677, retainedNodes: !1204)
!1204 = !{!1202}
!1205 = !DILocation(line: 128, column: 23, scope: !1203, inlinedAt: !1206)
!1206 = !DILocation(line: 117, column: 41, scope: !1193, inlinedAt: !1199)
!1207 = !DILocalVariable(name: "self", scope: !1208, file: !341, line: 139, type: !679, align: 8)
!1208 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17hbf3080b74ec49364E", scope: !287, file: !341, line: 139, type: !674, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !692, retainedNodes: !1209)
!1209 = !{!1207}
!1210 = !DILocation(line: 139, column: 24, scope: !1208, inlinedAt: !1211)
!1211 = !DILocation(line: 117, column: 56, scope: !1193, inlinedAt: !1199)
!1212 = !DILocalVariable(name: "self", arg: 1, scope: !1213, file: !353, line: 95, type: !293)
!1213 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h4703354ee71a803bE", scope: !293, file: !353, line: 95, type: !730, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !732, retainedNodes: !1214)
!1214 = !{!1212}
!1215 = !DILocation(line: 95, column: 27, scope: !1213, inlinedAt: !1216)
!1216 = !DILocation(line: 140, column: 20, scope: !1208, inlinedAt: !1211)
!1217 = !DILocation(line: 96, column: 9, scope: !1213, inlinedAt: !1216)
!1218 = !DILocation(line: 117, column: 14, scope: !1193, inlinedAt: !1199)
!1219 = !DILocation(line: 256, column: 6, scope: !1169)
!1220 = distinct !DISubprogram(name: "drop<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h21f74eea19f6a8d2E", scope: !1221, file: !963, line: 1227, type: !1222, scopeLine: 1227, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !980, retainedNodes: !1225)
!1221 = !DINamespace(name: "{impl#8}", scope: !965)
!1222 = !DISubroutineType(types: !1223)
!1223 = !{null, !1224}
!1224 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::boxed::Box<[u8; 8], alloc::alloc::Global>", baseType: !210, size: 64, align: 64, dwarfAddressSpace: 0)
!1225 = !{!1226, !1227, !1229}
!1226 = !DILocalVariable(name: "self", arg: 1, scope: !1220, file: !963, line: 1227, type: !1224)
!1227 = !DILocalVariable(name: "ptr", scope: !1228, file: !963, line: 1230, type: !989, align: 8)
!1228 = distinct !DILexicalBlock(scope: !1220, file: !963, line: 1230, column: 9)
!1229 = !DILocalVariable(name: "layout", scope: !1230, file: !963, line: 1233, type: !287, align: 8)
!1230 = distinct !DILexicalBlock(scope: !1228, file: !963, line: 1233, column: 13)
!1231 = !DILocation(line: 1227, column: 13, scope: !1220)
!1232 = !DILocation(line: 1233, column: 17, scope: !1230)
!1233 = !DILocalVariable(name: "self", arg: 1, scope: !1234, file: !341, line: 128, type: !679)
!1234 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hdb987aae0113dbafE", scope: !287, file: !341, line: 128, type: !674, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !677, retainedNodes: !1235)
!1235 = !{!1233}
!1236 = !DILocation(line: 128, column: 23, scope: !1234, inlinedAt: !1237)
!1237 = !DILocation(line: 1234, column: 23, scope: !1230)
!1238 = !DILocalVariable(name: "self", arg: 1, scope: !1239, file: !398, line: 325, type: !399)
!1239 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hc4760dae4f86b892E", scope: !399, file: !398, line: 325, type: !402, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !307, declaration: !404, retainedNodes: !1240)
!1240 = !{!1238}
!1241 = !DILocation(line: 325, column: 25, scope: !1239, inlinedAt: !1242)
!1242 = !DILocation(line: 142, column: 60, scope: !1243, inlinedAt: !1256)
!1243 = distinct !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17h54baabf4be22cb3cE", scope: !989, file: !988, line: 139, type: !1244, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1252, declaration: !1251, retainedNodes: !1254)
!1244 = !DISubroutineType(types: !1245)
!1245 = !{!1246, !989}
!1246 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<u8>", scope: !990, file: !2, size: 64, align: 64, elements: !1247, templateParams: !307, identifier: "9f4a21bc1f200edf4d7a824b1100c8dd")
!1247 = !{!1248, !1249}
!1248 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !1246, file: !2, baseType: !399, size: 64, align: 64)
!1249 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !1246, file: !2, baseType: !1250, align: 8)
!1250 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<u8>", scope: !999, file: !2, align: 8, elements: !23, templateParams: !307, identifier: "74c925ef05305f202bb19a00dc87a715")
!1251 = !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17h54baabf4be22cb3cE", scope: !989, file: !988, line: 139, type: !1244, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1252)
!1252 = !{!972, !1253}
!1253 = !DITemplateTypeParameter(name: "U", type: !36)
!1254 = !{!1255}
!1255 = !DILocalVariable(name: "self", scope: !1243, file: !988, line: 139, type: !989, align: 8)
!1256 = !DILocation(line: 1235, column: 50, scope: !1230)
!1257 = !DILocalVariable(name: "unique", scope: !1258, file: !398, line: 796, type: !1246, align: 8)
!1258 = distinct !DISubprogram(name: "from<u8>", linkageName: "_ZN119_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..unique..Unique$LT$T$GT$$GT$$GT$4from17h842a3f9afdc54aabE", scope: !1259, file: !398, line: 796, type: !1260, scopeLine: 796, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !307, retainedNodes: !1262)
!1259 = !DINamespace(name: "{impl#16}", scope: !299)
!1260 = !DISubroutineType(types: !1261)
!1261 = !{!399, !1246}
!1262 = !{!1257}
!1263 = !DILocation(line: 796, column: 13, scope: !1258, inlinedAt: !1264)
!1264 = !DILocation(line: 1235, column: 35, scope: !1230)
!1265 = !DILocalVariable(name: "self", scope: !1266, file: !988, line: 106, type: !1246, align: 8)
!1266 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h0f75a2a9a390cab0E", scope: !1246, file: !988, line: 106, type: !1267, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !307, declaration: !1269, retainedNodes: !1270)
!1267 = !DISubroutineType(types: !1268)
!1268 = !{!281, !1246}
!1269 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h0f75a2a9a390cab0E", scope: !1246, file: !988, line: 106, type: !1267, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !307)
!1270 = !{!1265}
!1271 = !DILocation(line: 106, column: 25, scope: !1266, inlinedAt: !1272)
!1272 = !DILocation(line: 799, column: 48, scope: !1258, inlinedAt: !1264)
!1273 = !DILocalVariable(name: "self", arg: 1, scope: !1274, file: !398, line: 325, type: !399)
!1274 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hc4760dae4f86b892E", scope: !399, file: !398, line: 325, type: !402, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !307, declaration: !404, retainedNodes: !1275)
!1275 = !{!1273}
!1276 = !DILocation(line: 325, column: 25, scope: !1274, inlinedAt: !1277)
!1277 = !DILocation(line: 107, column: 22, scope: !1266, inlinedAt: !1272)
!1278 = !DILocation(line: 1230, column: 13, scope: !1228)
!1279 = !DILocalVariable(name: "self", scope: !1280, file: !988, line: 106, type: !989, align: 8)
!1280 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h419b92607f6813ddE", scope: !989, file: !988, line: 106, type: !1114, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !971, declaration: !1116, retainedNodes: !1281)
!1281 = !{!1279}
!1282 = !DILocation(line: 106, column: 25, scope: !1280, inlinedAt: !1283)
!1283 = !DILocation(line: 1233, column: 52, scope: !1228)
!1284 = !DILocation(line: 139, column: 26, scope: !1243, inlinedAt: !1256)
!1285 = !DILocation(line: 1230, column: 19, scope: !1220)
!1286 = !DILocalVariable(name: "self", arg: 1, scope: !1287, file: !398, line: 325, type: !993)
!1287 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h2210e2fefd248f9fE", scope: !993, file: !398, line: 325, type: !1143, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !971, declaration: !1145, retainedNodes: !1288)
!1288 = !{!1286}
!1289 = !DILocation(line: 325, column: 25, scope: !1287, inlinedAt: !1290)
!1290 = !DILocation(line: 107, column: 22, scope: !1280, inlinedAt: !1283)
!1291 = !DILocalVariable(name: "self", arg: 1, scope: !1292, file: !398, line: 448, type: !993)
!1292 = distinct !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h3a9f641a9e1721b8E", scope: !993, file: !398, line: 448, type: !1293, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1252, declaration: !1295, retainedNodes: !1296)
!1293 = !DISubroutineType(types: !1294)
!1294 = !{!399, !993}
!1295 = !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h3a9f641a9e1721b8E", scope: !993, file: !398, line: 448, type: !1293, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1252)
!1296 = !{!1291}
!1297 = !DILocation(line: 448, column: 26, scope: !1292, inlinedAt: !1298)
!1298 = !DILocation(line: 142, column: 53, scope: !1243, inlinedAt: !1256)
!1299 = !DILocalVariable(name: "self", arg: 1, scope: !1300, file: !398, line: 325, type: !993)
!1300 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h2210e2fefd248f9fE", scope: !993, file: !398, line: 325, type: !1143, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !971, declaration: !1145, retainedNodes: !1301)
!1301 = !{!1299}
!1302 = !DILocation(line: 325, column: 25, scope: !1300, inlinedAt: !1303)
!1303 = !DILocation(line: 450, column: 46, scope: !1292, inlinedAt: !1298)
!1304 = !DILocation(line: 1233, column: 48, scope: !1228)
!1305 = !DILocalVariable(name: "t", arg: 1, scope: !1306, file: !341, line: 197, type: !996)
!1306 = distinct !DISubprogram(name: "for_value_raw<[u8; 8]>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17h8f8bcd22b1d197c3E", scope: !287, file: !341, line: 197, type: !1307, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !971, declaration: !1309, retainedNodes: !1310)
!1307 = !DISubroutineType(types: !1308)
!1308 = !{!287, !996}
!1309 = !DISubprogram(name: "for_value_raw<[u8; 8]>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17h8f8bcd22b1d197c3E", scope: !287, file: !341, line: 197, type: !1307, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !971)
!1310 = !{!1305, !1311, !1313}
!1311 = !DILocalVariable(name: "size", scope: !1312, file: !341, line: 199, type: !9, align: 8)
!1312 = distinct !DILexicalBlock(scope: !1306, file: !341, line: 199, column: 9)
!1313 = !DILocalVariable(name: "align", scope: !1312, file: !341, line: 199, type: !9, align: 8)
!1314 = !DILocation(line: 197, column: 50, scope: !1306, inlinedAt: !1315)
!1315 = !DILocation(line: 1233, column: 26, scope: !1228)
!1316 = !DILocalVariable(name: "val", arg: 1, scope: !1317, file: !206, line: 392, type: !996)
!1317 = distinct !DISubprogram(name: "size_of_val_raw<[u8; 8]>", linkageName: "_ZN4core3mem15size_of_val_raw17h183d1c15b7425b32E", scope: !207, file: !206, line: 392, type: !1318, scopeLine: 392, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !971, retainedNodes: !1320)
!1318 = !DISubroutineType(types: !1319)
!1319 = !{!9, !996}
!1320 = !{!1316}
!1321 = !DILocation(line: 392, column: 48, scope: !1317, inlinedAt: !1322)
!1322 = !DILocation(line: 199, column: 39, scope: !1306, inlinedAt: !1315)
!1323 = !DILocalVariable(name: "val", arg: 1, scope: !1324, file: !206, line: 534, type: !996)
!1324 = distinct !DISubprogram(name: "align_of_val_raw<[u8; 8]>", linkageName: "_ZN4core3mem16align_of_val_raw17h20ce7223e2c7b195E", scope: !207, file: !206, line: 534, type: !1318, scopeLine: 534, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !971, retainedNodes: !1325)
!1325 = !{!1323}
!1326 = !DILocation(line: 534, column: 49, scope: !1324, inlinedAt: !1327)
!1327 = !DILocation(line: 199, column: 64, scope: !1306, inlinedAt: !1315)
!1328 = !DILocation(line: 394, column: 14, scope: !1317, inlinedAt: !1322)
!1329 = !DILocation(line: 536, column: 14, scope: !1324, inlinedAt: !1327)
!1330 = !DILocation(line: 199, column: 38, scope: !1306, inlinedAt: !1315)
!1331 = !DILocation(line: 199, column: 14, scope: !1312, inlinedAt: !1315)
!1332 = !DILocalVariable(name: "size", arg: 1, scope: !1333, file: !341, line: 118, type: !9)
!1333 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h59b2a5ccc4992a8aE", scope: !287, file: !341, line: 118, type: !342, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !344, retainedNodes: !1334)
!1334 = !{!1332, !1335}
!1335 = !DILocalVariable(name: "align", arg: 2, scope: !1333, file: !341, line: 118, type: !9)
!1336 = !DILocation(line: 118, column: 51, scope: !1333, inlinedAt: !1337)
!1337 = !DILocation(line: 201, column: 18, scope: !1312, inlinedAt: !1315)
!1338 = !DILocation(line: 199, column: 20, scope: !1312, inlinedAt: !1315)
!1339 = !DILocation(line: 118, column: 64, scope: !1333, inlinedAt: !1337)
!1340 = !DILocalVariable(name: "align", arg: 1, scope: !1341, file: !353, line: 77, type: !9)
!1341 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h632df547580824a6E", scope: !293, file: !353, line: 77, type: !354, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !356, retainedNodes: !1342)
!1342 = !{!1340}
!1343 = !DILocation(line: 77, column: 39, scope: !1341, inlinedAt: !1344)
!1344 = !DILocation(line: 120, column: 40, scope: !1333, inlinedAt: !1337)
!1345 = !DILocalVariable(name: "align", arg: 1, scope: !1346, file: !353, line: 80, type: !9)
!1346 = !DILexicalBlockFile(scope: !1347, file: !353, discriminator: 0)
!1347 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !364, file: !363, line: 2507, type: !366, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1348)
!1348 = !{!1345}
!1349 = !DILocation(line: 80, column: 13, scope: !1346, inlinedAt: !1350)
!1350 = !DILocation(line: 2519, column: 13, scope: !1351, inlinedAt: !1344)
!1351 = !DILexicalBlockFile(scope: !1341, file: !363, discriminator: 0)
!1352 = !DILocalVariable(name: "self", arg: 1, scope: !1353, file: !374, line: 1267, type: !9)
!1353 = !DILexicalBlockFile(scope: !1354, file: !374, discriminator: 0)
!1354 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !377, file: !376, line: 2169, type: !379, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1355)
!1355 = !{!1352}
!1356 = !DILocation(line: 1267, column: 5, scope: !1353, inlinedAt: !1357)
!1357 = !DILocation(line: 82, column: 41, scope: !1346, inlinedAt: !1350)
!1358 = !DILocalVariable(name: "self", arg: 1, scope: !1359, file: !374, line: 1267, type: !9)
!1359 = !DILexicalBlockFile(scope: !1360, file: !374, discriminator: 0)
!1360 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !377, file: !376, line: 106, type: !388, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1361)
!1361 = !{!1358}
!1362 = !DILocation(line: 1267, column: 5, scope: !1359, inlinedAt: !1363)
!1363 = !DILocation(line: 2170, column: 18, scope: !1354, inlinedAt: !1357)
!1364 = !DILocation(line: 120, column: 18, scope: !1333, inlinedAt: !1337)
!1365 = !DILocation(line: 129, column: 9, scope: !1234, inlinedAt: !1237)
!1366 = !DILocation(line: 1234, column: 16, scope: !1230)
!1367 = !DILocation(line: 1234, column: 13, scope: !1230)
!1368 = !DILocation(line: 450, column: 41, scope: !1292, inlinedAt: !1298)
!1369 = !DILocalVariable(name: "ptr", arg: 1, scope: !1370, file: !398, line: 197, type: !281)
!1370 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hc586aa8313170d1fE", scope: !399, file: !398, line: 197, type: !457, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !307, declaration: !459, retainedNodes: !1371)
!1371 = !{!1369}
!1372 = !DILocation(line: 197, column: 39, scope: !1370, inlinedAt: !1373)
!1373 = !DILocation(line: 450, column: 18, scope: !1292, inlinedAt: !1298)
!1374 = !DILocalVariable(name: "ptr", arg: 1, scope: !1375, file: !398, line: 200, type: !281)
!1375 = !DILexicalBlockFile(scope: !1376, file: !398, discriminator: 0)
!1376 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h0a04fe082936c730E", scope: !466, file: !363, line: 2507, type: !468, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !307, retainedNodes: !1377)
!1377 = !{!1374}
!1378 = !DILocation(line: 200, column: 13, scope: !1375, inlinedAt: !1379)
!1379 = !DILocation(line: 2519, column: 13, scope: !1380, inlinedAt: !1373)
!1380 = !DILexicalBlockFile(scope: !1370, file: !363, discriminator: 0)
!1381 = !DILocalVariable(name: "self", arg: 1, scope: !1382, file: !446, line: 34, type: !281)
!1382 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hf367de08d3fab914E", scope: !476, file: !446, line: 34, type: !477, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !307, retainedNodes: !1383)
!1383 = !{!1381}
!1384 = !DILocation(line: 34, column: 26, scope: !1382, inlinedAt: !1385)
!1385 = !DILocation(line: 200, column: 138, scope: !1375, inlinedAt: !1379)
!1386 = !DILocation(line: 201, column: 13, scope: !1370, inlinedAt: !1373)
!1387 = !DILocation(line: 326, column: 9, scope: !1239, inlinedAt: !1242)
!1388 = !DILocalVariable(name: "ptr", arg: 1, scope: !1389, file: !988, line: 88, type: !281)
!1389 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h199dc05bf489eb65E", scope: !1246, file: !988, line: 88, type: !1390, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !307, declaration: !1392, retainedNodes: !1393)
!1390 = !DISubroutineType(types: !1391)
!1391 = !{!1246, !281}
!1392 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h199dc05bf489eb65E", scope: !1246, file: !988, line: 88, type: !1390, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !307)
!1393 = !{!1388}
!1394 = !DILocation(line: 88, column: 39, scope: !1389, inlinedAt: !1395)
!1395 = !DILocation(line: 142, column: 18, scope: !1243, inlinedAt: !1256)
!1396 = !DILocalVariable(name: "ptr", arg: 1, scope: !1397, file: !398, line: 197, type: !281)
!1397 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hc586aa8313170d1fE", scope: !399, file: !398, line: 197, type: !457, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !307, declaration: !459, retainedNodes: !1398)
!1398 = !{!1396}
!1399 = !DILocation(line: 197, column: 39, scope: !1397, inlinedAt: !1400)
!1400 = !DILocation(line: 90, column: 36, scope: !1389, inlinedAt: !1395)
!1401 = !DILocalVariable(name: "ptr", arg: 1, scope: !1402, file: !398, line: 200, type: !281)
!1402 = !DILexicalBlockFile(scope: !1403, file: !398, discriminator: 0)
!1403 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h0a04fe082936c730E", scope: !466, file: !363, line: 2507, type: !468, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !307, retainedNodes: !1404)
!1404 = !{!1401}
!1405 = !DILocation(line: 200, column: 13, scope: !1402, inlinedAt: !1406)
!1406 = !DILocation(line: 2519, column: 13, scope: !1407, inlinedAt: !1400)
!1407 = !DILexicalBlockFile(scope: !1397, file: !363, discriminator: 0)
!1408 = !DILocalVariable(name: "self", arg: 1, scope: !1409, file: !446, line: 34, type: !281)
!1409 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hf367de08d3fab914E", scope: !476, file: !446, line: 34, type: !477, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !307, retainedNodes: !1410)
!1410 = !{!1408}
!1411 = !DILocation(line: 34, column: 26, scope: !1409, inlinedAt: !1412)
!1412 = !DILocation(line: 200, column: 138, scope: !1402, inlinedAt: !1406)
!1413 = !DILocation(line: 201, column: 13, scope: !1397, inlinedAt: !1400)
!1414 = !DILocation(line: 326, column: 9, scope: !1274, inlinedAt: !1277)
!1415 = !DILocalVariable(name: "ptr", arg: 1, scope: !1416, file: !398, line: 197, type: !281)
!1416 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hc586aa8313170d1fE", scope: !399, file: !398, line: 197, type: !457, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !307, declaration: !459, retainedNodes: !1417)
!1417 = !{!1415}
!1418 = !DILocation(line: 197, column: 39, scope: !1416, inlinedAt: !1419)
!1419 = !DILocation(line: 799, column: 18, scope: !1258, inlinedAt: !1264)
!1420 = !DILocalVariable(name: "ptr", arg: 1, scope: !1421, file: !398, line: 200, type: !281)
!1421 = !DILexicalBlockFile(scope: !1422, file: !398, discriminator: 0)
!1422 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h0a04fe082936c730E", scope: !466, file: !363, line: 2507, type: !468, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !307, retainedNodes: !1423)
!1423 = !{!1420}
!1424 = !DILocation(line: 200, column: 13, scope: !1421, inlinedAt: !1425)
!1425 = !DILocation(line: 2519, column: 13, scope: !1426, inlinedAt: !1419)
!1426 = !DILexicalBlockFile(scope: !1416, file: !363, discriminator: 0)
!1427 = !DILocalVariable(name: "self", arg: 1, scope: !1428, file: !446, line: 34, type: !281)
!1428 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hf367de08d3fab914E", scope: !476, file: !446, line: 34, type: !477, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !307, retainedNodes: !1429)
!1429 = !{!1427}
!1430 = !DILocation(line: 34, column: 26, scope: !1428, inlinedAt: !1431)
!1431 = !DILocation(line: 200, column: 138, scope: !1421, inlinedAt: !1425)
!1432 = !DILocation(line: 201, column: 13, scope: !1416, inlinedAt: !1419)
!1433 = !DILocation(line: 1235, column: 17, scope: !1230)
!1434 = !DILocation(line: 1238, column: 6, scope: !1220)
!1435 = distinct !DISubprogram(name: "main", linkageName: "_ZN36b58_memmove_zero_extent_return_alias4main17h79a20f344770d58eE", scope: !1437, file: !1436, line: 5, type: !21, scopeLine: 5, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !30, templateParams: !23, retainedNodes: !1438)
!1436 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "58861ffaf5180490e51722f1ea43474d")
!1437 = !DINamespace(name: "b58_memmove_zero_extent_return_alias", scope: null)
!1438 = !{!1439, !1441, !1443}
!1439 = !DILocalVariable(name: "base", scope: !1440, file: !1436, line: 6, type: !968, align: 8)
!1440 = distinct !DILexicalBlock(scope: !1435, file: !1436, line: 6, column: 5)
!1441 = !DILocalVariable(name: "src", scope: !1442, file: !1436, line: 7, type: !210, align: 8)
!1442 = distinct !DILexicalBlock(scope: !1440, file: !1436, line: 7, column: 5)
!1443 = !DILocalVariable(name: "returned", scope: !1444, file: !1436, line: 9, type: !1445, align: 8)
!1444 = distinct !DILexicalBlock(scope: !1442, file: !1436, line: 9, column: 9)
!1445 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::ffi::c_void", baseType: !33, size: 64, align: 64, dwarfAddressSpace: 0)
!1446 = !DILocation(line: 7, column: 9, scope: !1442)
!1447 = !DILocation(line: 6, column: 39, scope: !1435)
!1448 = !DILocation(line: 6, column: 30, scope: !1435)
!1449 = !DILocalVariable(name: "x", arg: 1, scope: !1450, file: !963, line: 215, type: !211)
!1450 = distinct !DISubprogram(name: "new<[u8; 8]>", linkageName: "_ZN5alloc5boxed12Box$LT$T$GT$3new17h31fa8a64da89d372E", scope: !1451, file: !963, line: 215, type: !1452, scopeLine: 215, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !971, retainedNodes: !1454)
!1451 = !DINamespace(name: "{impl#0}", scope: !965)
!1452 = !DISubroutineType(types: !1453)
!1453 = !{!210, !211}
!1454 = !{!1449}
!1455 = !DILocation(line: 215, column: 16, scope: !1450, inlinedAt: !1456)
!1456 = distinct !DILocation(line: 6, column: 30, scope: !1435)
!1457 = !DILocation(line: 217, column: 9, scope: !1450, inlinedAt: !1456)
!1458 = !DILocation(line: 215, column: 5, scope: !1450, inlinedAt: !1456)
!1459 = !DILocation(line: 217, column: 18, scope: !1450, inlinedAt: !1456)
!1460 = !DILocation(line: 6, column: 16, scope: !1435)
!1461 = !DILocation(line: 6, column: 9, scope: !1440)
!1462 = !DILocation(line: 7, column: 24, scope: !1440)
!1463 = !DILocation(line: 7, column: 15, scope: !1440)
!1464 = !DILocation(line: 215, column: 16, scope: !1450, inlinedAt: !1465)
!1465 = distinct !DILocation(line: 7, column: 15, scope: !1440)
!1466 = !DILocation(line: 217, column: 9, scope: !1450, inlinedAt: !1465)
!1467 = !DILocation(line: 215, column: 5, scope: !1450, inlinedAt: !1465)
!1468 = !DILocation(line: 217, column: 18, scope: !1450, inlinedAt: !1465)
!1469 = !DILocalVariable(name: "self", arg: 1, scope: !1470, file: !446, line: 58, type: !968)
!1470 = distinct !DISubprogram(name: "cast<[u8; 8], core::ffi::c_void>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17hefabae23a7bbaf4eE", scope: !476, file: !446, line: 58, type: !1471, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1474, retainedNodes: !1473)
!1471 = !DISubroutineType(types: !1472)
!1472 = !{!1445, !968}
!1473 = !{!1469}
!1474 = !{!972, !1475}
!1475 = !DITemplateTypeParameter(name: "U", type: !33)
!1476 = !DILocation(line: 58, column: 26, scope: !1470, inlinedAt: !1477)
!1477 = distinct !DILocation(line: 9, column: 32, scope: !1442)
!1478 = !DILocation(line: 60, column: 6, scope: !1470, inlinedAt: !1477)
!1479 = !DILocation(line: 12, column: 1, scope: !1440)
!1480 = !DILocation(line: 9, column: 45, scope: !1442)
!1481 = !DILocalVariable(name: "self", arg: 1, scope: !1482, file: !1483, line: 735, type: !1488)
!1482 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core5slice29_$LT$impl$u20$$u5b$T$u5d$$GT$6as_ptr17h16b81bb7e7d1bb0cE", scope: !1484, file: !1483, line: 735, type: !1486, scopeLine: 735, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !307, retainedNodes: !1492)
!1483 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/slice/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "0e4d4565deba429279dd63f12c3964fc")
!1484 = !DINamespace(name: "{impl#0}", scope: !1485)
!1485 = !DINamespace(name: "slice", scope: !35)
!1486 = !DISubroutineType(types: !1487)
!1487 = !{!145, !1488}
!1488 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[u8]", file: !2, size: 128, align: 64, elements: !1489, templateParams: !23, identifier: "4f7d759e2003ffb713a77bd933fd0146")
!1489 = !{!1490, !1491}
!1490 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !1488, file: !2, baseType: !305, size: 64, align: 64)
!1491 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !1488, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!1492 = !{!1481}
!1493 = !DILocation(line: 735, column: 25, scope: !1482, inlinedAt: !1494)
!1494 = distinct !DILocation(line: 9, column: 45, scope: !1442)
!1495 = !DILocation(line: 737, column: 6, scope: !1482, inlinedAt: !1494)
!1496 = !DILocalVariable(name: "self", arg: 1, scope: !1497, file: !1498, line: 59, type: !145)
!1497 = distinct !DISubprogram(name: "cast<u8, core::ffi::c_void>", linkageName: "_ZN4core3ptr9const_ptr33_$LT$impl$u20$$BP$const$u20$T$GT$4cast17h206871208ae74606E", scope: !1499, file: !1498, line: 59, type: !1501, scopeLine: 59, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1505, retainedNodes: !1504)
!1498 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/const_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "e1bff70015183f22ab04002807588cb8")
!1499 = !DINamespace(name: "{impl#0}", scope: !1500)
!1500 = !DINamespace(name: "const_ptr", scope: !42)
!1501 = !DISubroutineType(types: !1502)
!1502 = !{!1503, !145}
!1503 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const core::ffi::c_void", baseType: !33, size: 64, align: 64, dwarfAddressSpace: 0)
!1504 = !{!1496}
!1505 = !{!308, !1475}
!1506 = !DILocation(line: 59, column: 26, scope: !1497, inlinedAt: !1507)
!1507 = distinct !DILocation(line: 9, column: 45, scope: !1442)
!1508 = !DILocation(line: 61, column: 6, scope: !1497, inlinedAt: !1507)
!1509 = !DILocation(line: 9, column: 24, scope: !1442)
!1510 = !DILocation(line: 9, column: 13, scope: !1444)
!1511 = !DILocalVariable(name: "self", arg: 1, scope: !1512, file: !446, line: 58, type: !1445)
!1512 = distinct !DISubprogram(name: "cast<core::ffi::c_void, [u8; 8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h3b01bd26527a4eeeE", scope: !476, file: !446, line: 58, type: !1513, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1516, retainedNodes: !1515)
!1513 = !DISubroutineType(types: !1514)
!1514 = !{!968, !1445}
!1515 = !{!1511}
!1516 = !{!1517, !1518}
!1517 = !DITemplateTypeParameter(name: "T", type: !33)
!1518 = !DITemplateTypeParameter(name: "U", type: !211)
!1519 = !DILocation(line: 58, column: 26, scope: !1512, inlinedAt: !1520)
!1520 = distinct !DILocation(line: 10, column: 28, scope: !1444)
!1521 = !DILocation(line: 60, column: 6, scope: !1512, inlinedAt: !1520)
!1522 = !DILocation(line: 10, column: 14, scope: !1444)
!1523 = !DILocation(line: 10, column: 9, scope: !1444)
!1524 = !DILocation(line: 12, column: 2, scope: !1435)
!1525 = !DILocation(line: 5, column: 1, scope: !1435)
