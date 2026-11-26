; ModuleID = '/tmp/project/target/debug/deps/b45_memmove_freed_dst_uaf_write-96d3c0fb286ec8f7.ll'
source_filename = "1yblo90ppgeb3tnb"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::ptr::metadata::PtrRepr<[u8]>" = type { [2 x i64] }
%"core::alloc::AllocError" = type {}
%"core::result::Result<core::convert::Infallible, core::alloc::AllocError>::Err" = type { %"core::alloc::AllocError" }
%"alloc::alloc::Global" = type {}
%"core::marker::PhantomData<[u8; 8]>" = type {}
%"core::marker::PhantomData<u8>" = type {}

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h1ab0f18f817b761cE", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h67bfabc877e32df9E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h0069727830f22619E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h0069727830f22619E" }>, align 8, !dbg !0
@alloc_38a9d1c1fccd92e612dd2762da060982 = private unnamed_addr constant <{}> zeroinitializer, align 1
@__rust_no_alloc_shim_is_unstable = external global i8
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: noinline nonlazybind uwtable
define internal void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17heae59dd9f8988ec0E(ptr %f) unnamed_addr #0 !dbg !110 {
start:
  %result.dbg.spill = alloca {}, align 1
  %f.dbg.spill = alloca ptr, align 8
  %dummy.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !123, metadata !DIExpression()), !dbg !131
  store ptr %f, ptr %f.dbg.spill, align 8, !dbg !131
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !117, metadata !DIExpression()), !dbg !133
  call void @llvm.dbg.declare(metadata ptr %result.dbg.spill, metadata !118, metadata !DIExpression()), !dbg !134
  call void @_ZN4core3ops8function6FnOnce9call_once17hed0f590aa24c96d4E(ptr %f), !dbg !135
  call void asm sideeffect "", "~{memory}"(), !dbg !136, !srcloc !137
  ret void, !dbg !138
}

; Function Attrs: nonlazybind uwtable
define hidden i64 @_ZN3std2rt10lang_start17hea4d12a1e0292e53E(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !dbg !139 {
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
define internal i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h0069727830f22619E"(ptr align 8 %_1) unnamed_addr #2 !dbg !162 {
start:
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca i8, align 1
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !168, metadata !DIExpression(DW_OP_deref)), !dbg !169
  %_4 = load ptr, ptr %_1, align 8, !dbg !170, !nonnull !23, !noundef !23
  call void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17heae59dd9f8988ec0E(ptr %_4), !dbg !171
  %self = call i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17hafffb17d2e6ba083E"(), !dbg !171
  store i8 %self, ptr %self.dbg.spill, align 1, !dbg !171
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !172, metadata !DIExpression()), !dbg !190
  store ptr %self.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !171
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !192, metadata !DIExpression()), !dbg !201
  %_0 = zext i8 %self to i32, !dbg !203
  ret i32 %_0, !dbg !204
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3mem4drop17hd615ece5a3118c95E(ptr align 1 %0) unnamed_addr #2 !dbg !205 {
start:
  %_x = alloca ptr, align 8
  store ptr %0, ptr %_x, align 8
  call void @llvm.dbg.declare(metadata ptr %_x, metadata !215, metadata !DIExpression()), !dbg !218
  call void @"_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17h9013e7d0dd9947a0E"(ptr align 8 %_x), !dbg !219
  ret void, !dbg !220
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h67bfabc877e32df9E"(ptr %_1) unnamed_addr #2 !dbg !221 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !230, metadata !DIExpression()), !dbg !235
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !231, metadata !DIExpression()), !dbg !235
  %0 = load ptr, ptr %_1, align 8, !dbg !235, !nonnull !23, !noundef !23
  %_0 = call i32 @_ZN4core3ops8function6FnOnce9call_once17hccf0b057eb7222ebE(ptr %0), !dbg !235
  ret i32 %_0, !dbg !235
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_ZN4core3ops8function6FnOnce9call_once17hccf0b057eb7222ebE(ptr %0) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !236 {
start:
  %1 = alloca { ptr, i32 }, align 8
  %_2 = alloca {}, align 1
  %_1 = alloca ptr, align 8
  store ptr %0, ptr %_1, align 8
  call void @llvm.dbg.declare(metadata ptr %_1, metadata !240, metadata !DIExpression()), !dbg !242
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !241, metadata !DIExpression()), !dbg !242
  %_0 = invoke i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h0069727830f22619E"(ptr align 8 %_1)
          to label %bb1 unwind label %cleanup, !dbg !242

bb3:                                              ; preds = %cleanup
  %2 = load ptr, ptr %1, align 8, !dbg !242, !noundef !23
  %3 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1, !dbg !242
  %4 = load i32, ptr %3, align 8, !dbg !242, !noundef !23
  %5 = insertvalue { ptr, i32 } poison, ptr %2, 0, !dbg !242
  %6 = insertvalue { ptr, i32 } %5, i32 %4, 1, !dbg !242
  resume { ptr, i32 } %6, !dbg !242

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
  ret i32 %_0, !dbg !242
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3ops8function6FnOnce9call_once17hed0f590aa24c96d4E(ptr %_1) unnamed_addr #2 !dbg !243 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !245, metadata !DIExpression()), !dbg !249
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !246, metadata !DIExpression()), !dbg !249
  call void %_1(), !dbg !249
  ret void, !dbg !249
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17h9013e7d0dd9947a0E"(ptr align 8 %_1) unnamed_addr #1 personality ptr @rust_eh_personality !dbg !250 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !256, metadata !DIExpression()), !dbg !257
  %_6 = load ptr, ptr %_1, align 8, !dbg !257, !noundef !23
  br label %bb3, !dbg !257

bb3:                                              ; preds = %start
  call void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hbbeef4d3b4de0362E"(ptr align 8 %_1), !dbg !257
  ret void, !dbg !257

bb4:                                              ; No predecessors!
  invoke void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hbbeef4d3b4de0362E"(ptr align 8 %_1) #13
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
define internal void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h1ab0f18f817b761cE"(ptr align 8 %_1) unnamed_addr #2 !dbg !258 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !262, metadata !DIExpression()), !dbg !265
  ret void, !dbg !265
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @_ZN4core4hint9black_box17hd116d9c0672cd339E(ptr %dummy) unnamed_addr #2 !dbg !266 {
start:
  %0 = alloca ptr, align 8
  %dummy.dbg.spill = alloca ptr, align 8
  store ptr %dummy, ptr %dummy.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !271, metadata !DIExpression()), !dbg !274
  store ptr %dummy, ptr %0, align 8, !dbg !275
  call void asm sideeffect "", "r,~{memory}"(ptr %0), !dbg !275, !srcloc !137
  %_0 = load ptr, ptr %0, align 8, !dbg !275, !noundef !23
  ret ptr %_0, !dbg !276
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17hafffb17d2e6ba083E"() unnamed_addr #2 !dbg !277 {
start:
  %_1.dbg.spill = alloca {}, align 1
  %self.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !282, metadata !DIExpression()), !dbg !284
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !283, metadata !DIExpression()), !dbg !284
  ret i8 0, !dbg !285
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @_ZN5alloc5alloc15exchange_malloc17h51676af06ad5dee8E(i64 %size, i64 %align) unnamed_addr #2 !dbg !286 {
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
  store ptr @alloc_38a9d1c1fccd92e612dd2762da060982, ptr %self.dbg.spill, align 8, !dbg !320
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !346, metadata !DIExpression()), !dbg !320
  store i64 %size, ptr %size.dbg.spill, align 8, !dbg !320
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !294, metadata !DIExpression()), !dbg !349
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !350, metadata !DIExpression()), !dbg !358
  store i64 %align, ptr %align.dbg.spill, align 8, !dbg !320
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !295, metadata !DIExpression()), !dbg !360
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !357, metadata !DIExpression()), !dbg !361
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !362, metadata !DIExpression()), !dbg !369
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !371, metadata !DIExpression()), !dbg !380
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !383, metadata !DIExpression()), !dbg !394
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !396, metadata !DIExpression()), !dbg !403
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !296, metadata !DIExpression()), !dbg !405
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !347, metadata !DIExpression()), !dbg !406
  call void @llvm.dbg.declare(metadata ptr %self, metadata !407, metadata !DIExpression()), !dbg !417
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !426
  store i64 %size, ptr %0, align 8, !dbg !426
  store i64 %align, ptr %layout, align 8, !dbg !426
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !427
  %2 = load i64, ptr %1, align 8, !dbg !427, !range !428, !noundef !23
  %3 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !427
  %4 = load i64, ptr %3, align 8, !dbg !427, !noundef !23
  %5 = call { ptr, i64 } @_ZN5alloc5alloc6Global10alloc_impl17hced949ffd038af6dE(ptr align 1 @alloc_38a9d1c1fccd92e612dd2762da060982, i64 %2, i64 %4, i1 zeroext false), !dbg !427
  store { ptr, i64 } %5, ptr %_4, align 8, !dbg !427
  %6 = load ptr, ptr %_4, align 8, !dbg !429, !noundef !23
  %7 = ptrtoint ptr %6 to i64, !dbg !429
  %8 = icmp eq i64 %7, 0, !dbg !429
  %_5 = select i1 %8, i64 1, i64 0, !dbg !429
  %9 = icmp eq i64 %_5, 0, !dbg !430
  br i1 %9, label %bb3, label %bb1, !dbg !430

bb3:                                              ; preds = %start
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_4, i32 0, i32 0, !dbg !431
  %ptr.0 = load ptr, ptr %10, align 8, !dbg !431, !nonnull !23, !noundef !23
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_4, i32 0, i32 1, !dbg !431
  %ptr.1 = load i64, ptr %11, align 8, !dbg !431, !noundef !23
  %12 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill, i32 0, i32 0, !dbg !431
  store ptr %ptr.0, ptr %12, align 8, !dbg !431
  %13 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill, i32 0, i32 1, !dbg !431
  store i64 %ptr.1, ptr %13, align 8, !dbg !431
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !307, metadata !DIExpression()), !dbg !432
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !424, metadata !DIExpression()), !dbg !433
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !434, metadata !DIExpression()), !dbg !440
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !442, metadata !DIExpression()), !dbg !452
  %14 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill1, i32 0, i32 0, !dbg !454
  store ptr %ptr.0, ptr %14, align 8, !dbg !454
  %15 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill1, i32 0, i32 1, !dbg !454
  store i64 %ptr.1, ptr %15, align 8, !dbg !454
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill1, metadata !455, metadata !DIExpression()), !dbg !463
  store ptr %ptr.0, ptr %ptr.dbg.spill2, align 8, !dbg !465
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !466, metadata !DIExpression()), !dbg !472
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !474, metadata !DIExpression()), !dbg !482
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !485, metadata !DIExpression()), !dbg !491
  store ptr %ptr.0, ptr %self, align 8, !dbg !493
  %_16 = load ptr, ptr %self, align 8, !dbg !494, !noundef !23
  ret ptr %_16, !dbg !495

bb1:                                              ; preds = %start
  %16 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !496
  %17 = load i64, ptr %16, align 8, !dbg !496, !range !428, !noundef !23
  %18 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !496
  %19 = load i64, ptr %18, align 8, !dbg !496, !noundef !23
  call void @_ZN5alloc5alloc18handle_alloc_error17h2f9582cde13fb799E(i64 %17, i64 %19) #15, !dbg !496
  unreachable, !dbg !496

bb2:                                              ; No predecessors!
  unreachable, !dbg !429
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, i64 } @_ZN5alloc5alloc6Global10alloc_impl17hced949ffd038af6dE(ptr align 1 %self, i64 %layout.0, i64 %layout.1, i1 zeroext %zeroed) unnamed_addr #2 !dbg !497 {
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
  call void @llvm.dbg.declare(metadata ptr %residual.dbg.spill, metadata !511, metadata !DIExpression()), !dbg !533
  store i64 0, ptr %len.dbg.spill, align 8, !dbg !534
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !541, metadata !DIExpression()), !dbg !534
  store i64 0, ptr %len.dbg.spill1, align 8, !dbg !543
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill1, metadata !549, metadata !DIExpression()), !dbg !543
  store i64 0, ptr %metadata.dbg.spill, align 8, !dbg !551
  call void @llvm.dbg.declare(metadata ptr %metadata.dbg.spill, metadata !560, metadata !DIExpression()), !dbg !551
  store ptr @__rust_no_alloc_shim_is_unstable, ptr %src.dbg.spill, align 8, !dbg !562
  call void @llvm.dbg.declare(metadata ptr %src.dbg.spill, metadata !567, metadata !DIExpression()), !dbg !562
  call void @llvm.dbg.declare(metadata ptr %err.dbg.spill, metadata !575, metadata !DIExpression()), !dbg !613
  call void @llvm.dbg.declare(metadata ptr %e.dbg.spill, metadata !615, metadata !DIExpression()), !dbg !643
  call void @llvm.dbg.declare(metadata ptr %residual.dbg.spill2, metadata !645, metadata !DIExpression()), !dbg !667
  call void @llvm.dbg.declare(metadata ptr %e.dbg.spill3, metadata !663, metadata !DIExpression()), !dbg !669
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !670, metadata !DIExpression()), !dbg !679
  store ptr %self, ptr %self.dbg.spill, align 8, !dbg !679
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !502, metadata !DIExpression()), !dbg !681
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0, !dbg !679
  store i64 %layout.0, ptr %1, align 8, !dbg !679
  %2 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1, !dbg !679
  store i64 %layout.1, ptr %2, align 8, !dbg !679
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !503, metadata !DIExpression()), !dbg !682
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !679
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !683, metadata !DIExpression()), !dbg !691
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill4, align 8, !dbg !679
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill4, metadata !693, metadata !DIExpression()), !dbg !699
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill5, align 8, !dbg !679
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill5, metadata !701, metadata !DIExpression()), !dbg !705
  %3 = zext i1 %zeroed to i8, !dbg !679
  store i8 %3, ptr %zeroed.dbg.spill, align 1, !dbg !679
  call void @llvm.dbg.declare(metadata ptr %zeroed.dbg.spill, metadata !504, metadata !DIExpression()), !dbg !707
  call void @llvm.dbg.declare(metadata ptr %data, metadata !540, metadata !DIExpression()), !dbg !708
  call void @llvm.dbg.declare(metadata ptr %data, metadata !709, metadata !DIExpression()), !dbg !712
  call void @llvm.dbg.declare(metadata ptr %raw_ptr, metadata !507, metadata !DIExpression()), !dbg !714
  call void @llvm.dbg.declare(metadata ptr %self6, metadata !640, metadata !DIExpression()), !dbg !715
  call void @llvm.dbg.declare(metadata ptr %self7, metadata !610, metadata !DIExpression()), !dbg !716
  store i64 %layout.1, ptr %size.dbg.spill, align 8, !dbg !717
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !505, metadata !DIExpression()), !dbg !718
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !719, metadata !DIExpression()), !dbg !723
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !725, metadata !DIExpression()), !dbg !729
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !731, metadata !DIExpression()), !dbg !735
  %4 = icmp eq i64 %layout.1, 0, !dbg !737
  br i1 %4, label %bb2, label %bb1, !dbg !737

bb2:                                              ; preds = %start
  store i64 %layout.0, ptr %self.dbg.spill8, align 8, !dbg !738
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !739, metadata !DIExpression()), !dbg !745
  store i64 %layout.0, ptr %_18, align 8, !dbg !747
  %_19 = load i64, ptr %_18, align 8, !dbg !747, !range !428, !noundef !23
  %_20 = icmp uge i64 %_19, 1, !dbg !747
  %_21 = icmp ule i64 %_19, -9223372036854775808, !dbg !747
  %_22 = and i1 %_20, %_21, !dbg !747
  call void @llvm.assume(i1 %_22), !dbg !747
  store i64 %_19, ptr %addr.dbg.spill, align 8, !dbg !747
  call void @llvm.dbg.declare(metadata ptr %addr.dbg.spill, metadata !748, metadata !DIExpression()), !dbg !753
  %ptr = inttoptr i64 %_19 to ptr, !dbg !755
  store ptr %ptr, ptr %ptr.dbg.spill, align 8, !dbg !755
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !756, metadata !DIExpression()), !dbg !759
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !761, metadata !DIExpression()), !dbg !765
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !768, metadata !DIExpression()), !dbg !771
  store ptr %ptr, ptr %data, align 8, !dbg !773
  %_27 = load ptr, ptr %data, align 8, !dbg !774, !noundef !23
  store ptr %_27, ptr %data.dbg.spill, align 8, !dbg !774
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !548, metadata !DIExpression()), !dbg !775
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !776, metadata !DIExpression()), !dbg !783
  store ptr %_27, ptr %data_address.dbg.spill, align 8, !dbg !785
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill, metadata !559, metadata !DIExpression()), !dbg !786
  store ptr %_27, ptr %_30, align 8, !dbg !787
  %5 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 1, !dbg !787
  store i64 0, ptr %5, align 8, !dbg !787
  %6 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 0, !dbg !788
  %7 = load ptr, ptr %6, align 8, !dbg !788, !noundef !23
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 1, !dbg !788
  %9 = load i64, ptr %8, align 8, !dbg !788, !noundef !23
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 0, !dbg !788
  store ptr %7, ptr %10, align 8, !dbg !788
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 1, !dbg !788
  store i64 %9, ptr %11, align 8, !dbg !788
  %12 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 0, !dbg !788
  %ptr.0 = load ptr, ptr %12, align 8, !dbg !788, !noundef !23
  %13 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 1, !dbg !788
  %ptr.1 = load i64, ptr %13, align 8, !dbg !788, !noundef !23
  %14 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill9, i32 0, i32 0, !dbg !788
  store ptr %ptr.0, ptr %14, align 8, !dbg !788
  %15 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill9, i32 0, i32 1, !dbg !788
  store i64 %ptr.1, ptr %15, align 8, !dbg !788
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !789, metadata !DIExpression()), !dbg !795
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !797, metadata !DIExpression()), !dbg !803
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !806, metadata !DIExpression()), !dbg !811
  %16 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 0, !dbg !813
  store ptr %ptr.0, ptr %16, align 8, !dbg !813
  %17 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 1, !dbg !813
  store i64 %ptr.1, ptr %17, align 8, !dbg !813
  %18 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 0, !dbg !814
  %19 = load ptr, ptr %18, align 8, !dbg !814, !nonnull !23, !noundef !23
  %20 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 1, !dbg !814
  %21 = load i64, ptr %20, align 8, !dbg !814, !noundef !23
  %22 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !814
  store ptr %19, ptr %22, align 8, !dbg !814
  %23 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !814
  store i64 %21, ptr %23, align 8, !dbg !814
  br label %bb10, !dbg !815

bb1:                                              ; preds = %start
  br i1 %zeroed, label %bb3, label %bb4, !dbg !816

bb10:                                             ; preds = %bb9, %bb7, %bb2
  %24 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !817
  %25 = load ptr, ptr %24, align 8, !dbg !817, !noundef !23
  %26 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !817
  %27 = load i64, ptr %26, align 8, !dbg !817
  %28 = insertvalue { ptr, i64 } poison, ptr %25, 0, !dbg !817
  %29 = insertvalue { ptr, i64 } %28, i64 %27, 1, !dbg !817
  ret { ptr, i64 } %29, !dbg !817

bb4:                                              ; preds = %bb1
  store i64 %layout.1, ptr %layout.dbg.spill10, align 8, !dbg !818
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill10, metadata !573, metadata !DIExpression()), !dbg !819
  store ptr %layout.dbg.spill10, ptr %self.ref0.dbg.spill11, align 8, !dbg !818
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill11, metadata !820, metadata !DIExpression()), !dbg !823
  store ptr %layout.dbg.spill10, ptr %self.ref0.dbg.spill12, align 8, !dbg !818
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill12, metadata !825, metadata !DIExpression()), !dbg !828
  store i64 %layout.0, ptr %layout.dbg.spill13, align 8, !dbg !818
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill13, metadata !573, metadata !DIExpression()), !dbg !819
  store ptr %layout.dbg.spill13, ptr %self.ref0.dbg.spill14, align 8, !dbg !818
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill14, metadata !820, metadata !DIExpression()), !dbg !823
  store ptr %layout.dbg.spill13, ptr %self.ref0.dbg.spill15, align 8, !dbg !818
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill15, metadata !825, metadata !DIExpression()), !dbg !828
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill13, metadata !830, metadata !DIExpression()), !dbg !833
  %30 = load volatile i8, ptr @__rust_no_alloc_shim_is_unstable, align 1, !dbg !835
  store i8 %30, ptr %0, align 1, !dbg !835
  %_40 = load i8, ptr %0, align 1, !dbg !835, !noundef !23
  store i64 %layout.0, ptr %_44, align 8, !dbg !836
  %_45 = load i64, ptr %_44, align 8, !dbg !836, !range !428, !noundef !23
  %_46 = icmp uge i64 %_45, 1, !dbg !836
  %_47 = icmp ule i64 %_45, -9223372036854775808, !dbg !836
  %_48 = and i1 %_46, %_47, !dbg !836
  call void @llvm.assume(i1 %_48), !dbg !836
  %31 = call ptr @__rust_alloc(i64 %layout.1, i64 %_45) #16, !dbg !837
  store ptr %31, ptr %raw_ptr, align 8, !dbg !837
  br label %bb5, !dbg !838

bb3:                                              ; preds = %bb1
  store i64 %layout.1, ptr %layout.dbg.spill16, align 8, !dbg !839
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill16, metadata !840, metadata !DIExpression()), !dbg !843
  store ptr %layout.dbg.spill16, ptr %self.ref0.dbg.spill17, align 8, !dbg !839
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill17, metadata !845, metadata !DIExpression()), !dbg !848
  store ptr %layout.dbg.spill16, ptr %self.ref0.dbg.spill18, align 8, !dbg !839
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill18, metadata !850, metadata !DIExpression()), !dbg !853
  store i64 %layout.0, ptr %layout.dbg.spill19, align 8, !dbg !839
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill19, metadata !840, metadata !DIExpression()), !dbg !843
  store ptr %layout.dbg.spill19, ptr %self.ref0.dbg.spill20, align 8, !dbg !839
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill20, metadata !845, metadata !DIExpression()), !dbg !848
  store ptr %layout.dbg.spill19, ptr %self.ref0.dbg.spill21, align 8, !dbg !839
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill21, metadata !850, metadata !DIExpression()), !dbg !853
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill19, metadata !855, metadata !DIExpression()), !dbg !858
  store i64 %layout.0, ptr %_35, align 8, !dbg !860
  %_36 = load i64, ptr %_35, align 8, !dbg !860, !range !428, !noundef !23
  %_37 = icmp uge i64 %_36, 1, !dbg !860
  %_38 = icmp ule i64 %_36, -9223372036854775808, !dbg !860
  %_39 = and i1 %_37, %_38, !dbg !860
  call void @llvm.assume(i1 %_39), !dbg !860
  %32 = call ptr @__rust_alloc_zeroed(i64 %layout.1, i64 %_36) #16, !dbg !861
  store ptr %32, ptr %raw_ptr, align 8, !dbg !861
  br label %bb5, !dbg !838

bb5:                                              ; preds = %bb3, %bb4
  %ptr22 = load ptr, ptr %raw_ptr, align 8, !dbg !862, !noundef !23
  store ptr %ptr22, ptr %ptr.dbg.spill23, align 8, !dbg !862
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !863, metadata !DIExpression()), !dbg !869
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !870, metadata !DIExpression()), !dbg !873
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !875, metadata !DIExpression()), !dbg !879
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !881, metadata !DIExpression()), !dbg !886
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !888, metadata !DIExpression()), !dbg !891
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !893, metadata !DIExpression()), !dbg !896
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !898, metadata !DIExpression()), !dbg !902
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !905, metadata !DIExpression()), !dbg !908
  %_52 = ptrtoint ptr %ptr22 to i64, !dbg !910
  %_50 = icmp eq i64 %_52, 0, !dbg !911
  %_49 = xor i1 %_50, true, !dbg !912
  br i1 %_49, label %bb14, label %bb15, !dbg !912

bb15:                                             ; preds = %bb5
  store ptr null, ptr %self7, align 8, !dbg !913
  br label %bb16, !dbg !914

bb14:                                             ; preds = %bb5
  store ptr %ptr22, ptr %_51, align 8, !dbg !915
  %33 = load ptr, ptr %_51, align 8, !dbg !916, !nonnull !23, !noundef !23
  store ptr %33, ptr %self7, align 8, !dbg !916
  br label %bb16, !dbg !914

bb16:                                             ; preds = %bb14, %bb15
  %34 = load ptr, ptr %self7, align 8, !dbg !917, !noundef !23
  %35 = ptrtoint ptr %34 to i64, !dbg !917
  %36 = icmp eq i64 %35, 0, !dbg !917
  %_56 = select i1 %36, i64 0, i64 1, !dbg !917
  %37 = icmp eq i64 %_56, 0, !dbg !918
  br i1 %37, label %bb17, label %bb18, !dbg !918

bb17:                                             ; preds = %bb16
  store ptr null, ptr %self6, align 8, !dbg !919
  br label %bb19, !dbg !920

bb18:                                             ; preds = %bb16
  %v = load ptr, ptr %self7, align 8, !dbg !921, !nonnull !23, !noundef !23
  store ptr %v, ptr %v.dbg.spill, align 8, !dbg !921
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill, metadata !611, metadata !DIExpression()), !dbg !922
  store ptr %v, ptr %self6, align 8, !dbg !923
  br label %bb19, !dbg !924

bb19:                                             ; preds = %bb18, %bb17
  %38 = load ptr, ptr %self6, align 8, !dbg !925, !noundef !23
  %39 = ptrtoint ptr %38 to i64, !dbg !925
  %40 = icmp eq i64 %39, 0, !dbg !925
  %_58 = select i1 %40, i64 1, i64 0, !dbg !925
  %41 = icmp eq i64 %_58, 0, !dbg !926
  br i1 %41, label %bb21, label %bb20, !dbg !926

bb21:                                             ; preds = %bb19
  %v24 = load ptr, ptr %self6, align 8, !dbg !927, !nonnull !23, !noundef !23
  store ptr %v24, ptr %v.dbg.spill25, align 8, !dbg !927
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill25, metadata !641, metadata !DIExpression()), !dbg !928
  store ptr %v24, ptr %_8, align 8, !dbg !929
  br label %bb6, !dbg !930

bb20:                                             ; preds = %bb19
  store ptr null, ptr %_8, align 8, !dbg !931
  br label %bb6, !dbg !932

bb6:                                              ; preds = %bb20, %bb21
  %42 = load ptr, ptr %_8, align 8, !dbg !644, !noundef !23
  %43 = ptrtoint ptr %42 to i64, !dbg !644
  %44 = icmp eq i64 %43, 0, !dbg !644
  %_12 = select i1 %44, i64 1, i64 0, !dbg !644
  %45 = icmp eq i64 %_12, 0, !dbg !644
  br i1 %45, label %bb7, label %bb9, !dbg !644

bb7:                                              ; preds = %bb6
  %ptr26 = load ptr, ptr %_8, align 8, !dbg !644, !nonnull !23, !noundef !23
  store ptr %ptr26, ptr %ptr.dbg.spill27, align 8, !dbg !644
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !509, metadata !DIExpression()), !dbg !933
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !531, metadata !DIExpression()), !dbg !934
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !722, metadata !DIExpression()), !dbg !935
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !936, metadata !DIExpression()), !dbg !939
  store ptr %ptr26, ptr %data.dbg.spill28, align 8, !dbg !941
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill28, metadata !728, metadata !DIExpression()), !dbg !942
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill28, metadata !943, metadata !DIExpression()), !dbg !946
  store ptr %ptr26, ptr %data_address.dbg.spill29, align 8, !dbg !948
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill29, metadata !734, metadata !DIExpression()), !dbg !949
  store ptr %ptr26, ptr %_65, align 8, !dbg !950
  %46 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 1, !dbg !950
  store i64 %layout.1, ptr %46, align 8, !dbg !950
  %47 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 0, !dbg !951
  %48 = load ptr, ptr %47, align 8, !dbg !951, !noundef !23
  %49 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 1, !dbg !951
  %50 = load i64, ptr %49, align 8, !dbg !951, !noundef !23
  %51 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 0, !dbg !951
  store ptr %48, ptr %51, align 8, !dbg !951
  %52 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 1, !dbg !951
  store i64 %50, ptr %52, align 8, !dbg !951
  %53 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 0, !dbg !951
  %ptr.030 = load ptr, ptr %53, align 8, !dbg !951, !noundef !23
  %54 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 1, !dbg !951
  %ptr.131 = load i64, ptr %54, align 8, !dbg !951, !noundef !23
  %55 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill32, i32 0, i32 0, !dbg !951
  store ptr %ptr.030, ptr %55, align 8, !dbg !951
  %56 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill32, i32 0, i32 1, !dbg !951
  store i64 %ptr.131, ptr %56, align 8, !dbg !951
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !952, metadata !DIExpression()), !dbg !955
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !957, metadata !DIExpression()), !dbg !961
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !964, metadata !DIExpression()), !dbg !967
  %57 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !969
  store ptr %ptr.030, ptr %57, align 8, !dbg !969
  %58 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !969
  store i64 %ptr.131, ptr %58, align 8, !dbg !969
  %59 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !970
  %60 = load ptr, ptr %59, align 8, !dbg !970, !nonnull !23, !noundef !23
  %61 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !970
  %62 = load i64, ptr %61, align 8, !dbg !970, !noundef !23
  %63 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !970
  store ptr %60, ptr %63, align 8, !dbg !970
  %64 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !970
  store i64 %62, ptr %64, align 8, !dbg !970
  br label %bb10, !dbg !971

bb9:                                              ; preds = %bb6
  store ptr null, ptr %_0, align 8, !dbg !972
  br label %bb10, !dbg !817

bb8:                                              ; No predecessors!
  unreachable, !dbg !644
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal align 1 ptr @"_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17hbfc353402e2b6842E"(ptr %raw) unnamed_addr #2 !dbg !973 {
start:
  %raw.dbg.spill = alloca ptr, align 8
  %_3 = alloca ptr, align 8
  %_2 = alloca ptr, align 8
  %_0 = alloca ptr, align 8
  %alloc.dbg.spill = alloca %"alloc::alloc::Global", align 1
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !984, metadata !DIExpression()), !dbg !993
  store ptr %raw, ptr %raw.dbg.spill, align 8, !dbg !993
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !981, metadata !DIExpression()), !dbg !995
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !990, metadata !DIExpression()), !dbg !996
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !997, metadata !DIExpression()), !dbg !1015
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !1017, metadata !DIExpression()), !dbg !1023
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !1025, metadata !DIExpression()), !dbg !1031
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !1034, metadata !DIExpression()), !dbg !1039
  store ptr %raw, ptr %_3, align 8, !dbg !1041
  %0 = load ptr, ptr %_3, align 8, !dbg !1042, !nonnull !23, !noundef !23
  store ptr %0, ptr %_2, align 8, !dbg !1042
  %1 = load ptr, ptr %_2, align 8, !dbg !1043, !nonnull !23, !noundef !23
  store ptr %1, ptr %_0, align 8, !dbg !1043
  %2 = load ptr, ptr %_0, align 8, !dbg !1044, !nonnull !23, !align !1045, !noundef !23
  ret ptr %2, !dbg !1044
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @"_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17hd910fc57eb97a0dbE"(ptr align 1 %b) unnamed_addr #2 !dbg !1046 {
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
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1050, metadata !DIExpression()), !dbg !1051
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1052, metadata !DIExpression()), !dbg !1064
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1066, metadata !DIExpression()), !dbg !1077
  store ptr %b.dbg.spill, ptr %src.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %src.ref0.dbg.spill, metadata !1079, metadata !DIExpression()), !dbg !1088
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1090, metadata !DIExpression()), !dbg !1096
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1098, metadata !DIExpression()), !dbg !1109
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !1063, metadata !DIExpression()), !dbg !1111
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !1075, metadata !DIExpression()), !dbg !1112
  store ptr %self, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1113, metadata !DIExpression()), !dbg !1122
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1123, metadata !DIExpression()), !dbg !1129
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1061, metadata !DIExpression()), !dbg !1131
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1132, metadata !DIExpression()), !dbg !1138
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1147, metadata !DIExpression()), !dbg !1150
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1152, metadata !DIExpression()), !dbg !1158
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !1061, metadata !DIExpression()), !dbg !1131
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !1147, metadata !DIExpression()), !dbg !1150
  store ptr %b, ptr %self, align 8, !dbg !1160
  %self1 = load ptr, ptr %self, align 8, !dbg !1110, !nonnull !23, !noundef !23
  store ptr %self1, ptr %self.dbg.spill2, align 8, !dbg !1110
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1123, metadata !DIExpression()), !dbg !1129
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1161, metadata !DIExpression()), !dbg !1164
  store ptr %self1, ptr %reference.dbg.spill, align 8, !dbg !1166
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !1145, metadata !DIExpression()), !dbg !1167
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !1168, metadata !DIExpression()), !dbg !1174
  store ptr %self1, ptr %leaked, align 8, !dbg !1176
  %_13 = load ptr, ptr %leaked, align 8, !dbg !1177, !noundef !23
  store ptr %_13, ptr %_2, align 8, !dbg !1178
  %_0 = load ptr, ptr %_2, align 8, !dbg !1065, !noundef !23
  ret ptr %_0, !dbg !1179
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h2d880b1657129b70E"(ptr align 1 %self, ptr %ptr, i64 %layout.0, i64 %layout.1) unnamed_addr #2 !dbg !1180 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1184, metadata !DIExpression()), !dbg !1187
  store ptr %ptr, ptr %ptr.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1185, metadata !DIExpression()), !dbg !1188
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1189, metadata !DIExpression()), !dbg !1192
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0
  store i64 %layout.0, ptr %0, align 8
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1
  store i64 %layout.1, ptr %1, align 8
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !1186, metadata !DIExpression()), !dbg !1194
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1195, metadata !DIExpression()), !dbg !1198
  %2 = icmp eq i64 %layout.1, 0, !dbg !1200
  br i1 %2, label %bb2, label %bb1, !dbg !1200

bb2:                                              ; preds = %start
  br label %bb3, !dbg !1201

bb1:                                              ; preds = %start
  store ptr %ptr, ptr %ptr.dbg.spill1, align 8, !dbg !1202
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill1, metadata !1203, metadata !DIExpression()), !dbg !1209
  store i64 %layout.1, ptr %layout.dbg.spill2, align 8, !dbg !1211
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill2, metadata !1208, metadata !DIExpression()), !dbg !1212
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill3, align 8, !dbg !1211
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill3, metadata !1213, metadata !DIExpression()), !dbg !1216
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill4, align 8, !dbg !1211
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill4, metadata !1218, metadata !DIExpression()), !dbg !1221
  store i64 %layout.0, ptr %layout.dbg.spill5, align 8, !dbg !1211
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !1208, metadata !DIExpression()), !dbg !1212
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill6, align 8, !dbg !1211
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill6, metadata !1213, metadata !DIExpression()), !dbg !1216
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill7, align 8, !dbg !1211
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill7, metadata !1218, metadata !DIExpression()), !dbg !1221
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !1223, metadata !DIExpression()), !dbg !1226
  store i64 %layout.0, ptr %_8, align 8, !dbg !1228
  %_9 = load i64, ptr %_8, align 8, !dbg !1228, !range !428, !noundef !23
  %_10 = icmp uge i64 %_9, 1, !dbg !1228
  %_11 = icmp ule i64 %_9, -9223372036854775808, !dbg !1228
  %_12 = and i1 %_10, %_11, !dbg !1228
  call void @llvm.assume(i1 %_12), !dbg !1228
  call void @__rust_dealloc(ptr %ptr, i64 %layout.1, i64 %_9) #16, !dbg !1229
  br label %bb3, !dbg !1201

bb3:                                              ; preds = %bb1, %bb2
  ret void, !dbg !1230
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hbbeef4d3b4de0362E"(ptr align 8 %self) unnamed_addr #2 !dbg !1231 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1237, metadata !DIExpression()), !dbg !1242
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !1240, metadata !DIExpression()), !dbg !1243
  store ptr %layout, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1244, metadata !DIExpression()), !dbg !1247
  call void @llvm.dbg.declare(metadata ptr %self1, metadata !1249, metadata !DIExpression()), !dbg !1252
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1268, metadata !DIExpression()), !dbg !1274
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1276, metadata !DIExpression()), !dbg !1282
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1284, metadata !DIExpression()), !dbg !1287
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1276, metadata !DIExpression()), !dbg !1282
  call void @llvm.dbg.declare(metadata ptr %unique.dbg.spill, metadata !1268, metadata !DIExpression()), !dbg !1274
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1238, metadata !DIExpression()), !dbg !1289
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1290, metadata !DIExpression()), !dbg !1293
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1266, metadata !DIExpression()), !dbg !1295
  %ptr = load ptr, ptr %self, align 8, !dbg !1296, !nonnull !23, !noundef !23
  store ptr %ptr, ptr %ptr.dbg.spill3, align 8, !dbg !1296
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1238, metadata !DIExpression()), !dbg !1289
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1290, metadata !DIExpression()), !dbg !1293
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1297, metadata !DIExpression()), !dbg !1300
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1266, metadata !DIExpression()), !dbg !1295
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1302, metadata !DIExpression()), !dbg !1308
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1310, metadata !DIExpression()), !dbg !1313
  store ptr %ptr, ptr %t.dbg.spill, align 8, !dbg !1315
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1316, metadata !DIExpression()), !dbg !1325
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1327, metadata !DIExpression()), !dbg !1332
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1334, metadata !DIExpression()), !dbg !1337
  store i64 8, ptr %1, align 8, !dbg !1339
  %_10 = load i64, ptr %1, align 8, !dbg !1339, !noundef !23
  store i64 1, ptr %0, align 8, !dbg !1340
  %_11 = load i64, ptr %0, align 8, !dbg !1340, !noundef !23
  store i64 %_10, ptr %size.dbg.spill, align 8, !dbg !1341
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1322, metadata !DIExpression()), !dbg !1342
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1343, metadata !DIExpression()), !dbg !1347
  store i64 %_11, ptr %align.dbg.spill, align 8, !dbg !1341
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1324, metadata !DIExpression()), !dbg !1349
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1346, metadata !DIExpression()), !dbg !1350
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1351, metadata !DIExpression()), !dbg !1354
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1356, metadata !DIExpression()), !dbg !1360
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1363, metadata !DIExpression()), !dbg !1367
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1369, metadata !DIExpression()), !dbg !1373
  %2 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1375
  store i64 %_10, ptr %2, align 8, !dbg !1375
  store i64 %_11, ptr %layout, align 8, !dbg !1375
  %3 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1376
  %_5 = load i64, ptr %3, align 8, !dbg !1376, !noundef !23
  %4 = icmp eq i64 %_5, 0, !dbg !1377
  br i1 %4, label %bb3, label %bb1, !dbg !1377

bb3:                                              ; preds = %start
  br label %bb4, !dbg !1378

bb1:                                              ; preds = %start
  store ptr %ptr, ptr %ptr.dbg.spill4, align 8, !dbg !1379
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1380, metadata !DIExpression()), !dbg !1383
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1385, metadata !DIExpression()), !dbg !1389
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1392, metadata !DIExpression()), !dbg !1395
  store ptr %ptr, ptr %self1, align 8, !dbg !1397
  %_22 = load ptr, ptr %self1, align 8, !dbg !1398, !noundef !23
  store ptr %_22, ptr %ptr.dbg.spill5, align 8, !dbg !1398
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1399, metadata !DIExpression()), !dbg !1405
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1407, metadata !DIExpression()), !dbg !1410
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1412, metadata !DIExpression()), !dbg !1416
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1419, metadata !DIExpression()), !dbg !1422
  store ptr %_22, ptr %unique, align 8, !dbg !1424
  %_27 = load ptr, ptr %unique, align 8, !dbg !1425, !noundef !23
  store ptr %_27, ptr %ptr.dbg.spill6, align 8, !dbg !1425
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1426, metadata !DIExpression()), !dbg !1429
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1431, metadata !DIExpression()), !dbg !1435
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1438, metadata !DIExpression()), !dbg !1441
  store ptr %_27, ptr %_8, align 8, !dbg !1443
  %5 = load ptr, ptr %_8, align 8, !dbg !1444, !nonnull !23, !noundef !23
  %6 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !1444
  %7 = load i64, ptr %6, align 8, !dbg !1444, !range !428, !noundef !23
  %8 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1444
  %9 = load i64, ptr %8, align 8, !dbg !1444, !noundef !23
  call void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h2d880b1657129b70E"(ptr align 1 %self, ptr %5, i64 %7, i64 %9), !dbg !1444
  br label %bb4, !dbg !1378

bb4:                                              ; preds = %bb1, %bb3
  ret void, !dbg !1445
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN31b45_memmove_freed_dst_uaf_write4main17h4a5f07b325797f74E() unnamed_addr #1 personality ptr @rust_eh_personality !dbg !1446 {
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
  %4 = alloca { ptr, i32 }, align 8
  %dst.dbg.spill = alloca ptr, align 8
  %_20 = alloca i8, align 1
  %_5 = alloca [8 x i8], align 1
  %src = alloca ptr, align 8
  %_3 = alloca [8 x i8], align 1
  call void @llvm.dbg.declare(metadata ptr %src, metadata !1452, metadata !DIExpression()), !dbg !1454
  store i8 0, ptr %_20, align 1, !dbg !1455
  %5 = getelementptr inbounds [8 x i8], ptr %_3, i64 0, i64 0, !dbg !1456
  call void @llvm.memset.p0.i64(ptr align 1 %5, i8 2, i64 8, i1 false), !dbg !1456
  %6 = load i64, ptr %_3, align 1, !dbg !1457
  store i64 %6, ptr %1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %x.i4, ptr align 8 %1, i64 8, i1 false)
  call void @llvm.dbg.declare(metadata ptr %x.i4, metadata !1458, metadata !DIExpression()), !dbg !1464
  %_4.i5 = invoke ptr @_ZN5alloc5alloc15exchange_malloc17h51676af06ad5dee8E(i64 8, i64 1)
          to label %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h995d5408991c99b4E.exit7" unwind label %cleanup.i6, !dbg !1466

cleanup.i6:                                       ; preds = %start
  %7 = landingpad { ptr, i32 }
          cleanup
  %8 = extractvalue { ptr, i32 } %7, 0
  %9 = extractvalue { ptr, i32 } %7, 1
  store ptr %8, ptr %0, align 8
  %10 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1
  store i32 %9, ptr %10, align 8
  %11 = load ptr, ptr %0, align 8, !dbg !1467, !noundef !23
  %12 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !1467
  %13 = load i32, ptr %12, align 8, !dbg !1467, !noundef !23
  %14 = insertvalue { ptr, i32 } poison, ptr %11, 0, !dbg !1467
  %15 = insertvalue { ptr, i32 } %14, i32 %13, 1, !dbg !1467
  resume { ptr, i32 } %15, !dbg !1467

"_ZN5alloc5boxed12Box$LT$T$GT$3new17h995d5408991c99b4E.exit7": ; preds = %start
  %16 = load <8 x i8>, ptr %x.i4, align 1, !dbg !1468
  store <8 x i8> %16, ptr %_4.i5, align 1, !dbg !1468
  %dst = call ptr @"_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17hd910fc57eb97a0dbE"(ptr align 1 %_4.i5), !dbg !1469
  store ptr %dst, ptr %dst.dbg.spill, align 8, !dbg !1469
  call void @llvm.dbg.declare(metadata ptr %dst.dbg.spill, metadata !1450, metadata !DIExpression()), !dbg !1470
  %17 = getelementptr inbounds [8 x i8], ptr %_5, i64 0, i64 0, !dbg !1471
  call void @llvm.memset.p0.i64(ptr align 1 %17, i8 1, i64 8, i1 false), !dbg !1471
  store i8 1, ptr %_20, align 1, !dbg !1472
  %18 = load i64, ptr %_5, align 1, !dbg !1472
  store i64 %18, ptr %3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %x.i, ptr align 8 %3, i64 8, i1 false)
  call void @llvm.dbg.declare(metadata ptr %x.i, metadata !1458, metadata !DIExpression()), !dbg !1473
  %_4.i = invoke ptr @_ZN5alloc5alloc15exchange_malloc17h51676af06ad5dee8E(i64 8, i64 1)
          to label %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h995d5408991c99b4E.exit" unwind label %cleanup.i, !dbg !1475

cleanup.i:                                        ; preds = %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h995d5408991c99b4E.exit7"
  %19 = landingpad { ptr, i32 }
          cleanup
  %20 = extractvalue { ptr, i32 } %19, 0
  %21 = extractvalue { ptr, i32 } %19, 1
  store ptr %20, ptr %2, align 8
  %22 = getelementptr inbounds { ptr, i32 }, ptr %2, i32 0, i32 1
  store i32 %21, ptr %22, align 8
  %23 = load ptr, ptr %2, align 8, !dbg !1476, !noundef !23
  %24 = getelementptr inbounds { ptr, i32 }, ptr %2, i32 0, i32 1, !dbg !1476
  %25 = load i32, ptr %24, align 8, !dbg !1476, !noundef !23
  %26 = insertvalue { ptr, i32 } poison, ptr %23, 0, !dbg !1476
  %27 = insertvalue { ptr, i32 } %26, i32 %25, 1, !dbg !1476
  resume { ptr, i32 } %27, !dbg !1476

"_ZN5alloc5boxed12Box$LT$T$GT$3new17h995d5408991c99b4E.exit": ; preds = %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h995d5408991c99b4E.exit7"
  %28 = load <8 x i8>, ptr %x.i, align 1, !dbg !1477
  store <8 x i8> %28, ptr %_4.i, align 1, !dbg !1477
  store ptr %_4.i, ptr %src, align 8, !dbg !1472
  %_7 = invoke align 1 ptr @"_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17hbfc353402e2b6842E"(ptr %dst)
          to label %bb4 unwind label %cleanup, !dbg !1478

bb15:                                             ; preds = %cleanup
  %29 = load i8, ptr %_20, align 1, !dbg !1479, !range !1480, !noundef !23
  %30 = trunc i8 %29 to i1, !dbg !1479
  br i1 %30, label %bb14, label %bb13, !dbg !1479

cleanup:                                          ; preds = %bb11, %bb10, %bb9, %bb4, %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h995d5408991c99b4E.exit"
  %31 = landingpad { ptr, i32 }
          cleanup
  %32 = extractvalue { ptr, i32 } %31, 0
  %33 = extractvalue { ptr, i32 } %31, 1
  %34 = getelementptr inbounds { ptr, i32 }, ptr %4, i32 0, i32 0
  store ptr %32, ptr %34, align 8
  %35 = getelementptr inbounds { ptr, i32 }, ptr %4, i32 0, i32 1
  store i32 %33, ptr %35, align 8
  br label %bb15

bb4:                                              ; preds = %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h995d5408991c99b4E.exit"
  invoke void @_ZN4core3mem4drop17hd615ece5a3118c95E(ptr align 1 %_7)
          to label %bb5 unwind label %cleanup, !dbg !1481

bb5:                                              ; preds = %bb4
  store ptr %dst, ptr %self.dbg.spill.i1, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill.i1, metadata !1482, metadata !DIExpression()), !dbg !1487
  br label %bb6, !dbg !1489

bb6:                                              ; preds = %bb5
  store ptr %dst, ptr %self.dbg.spill.i, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill.i, metadata !1490, metadata !DIExpression()), !dbg !1497
  br label %bb7, !dbg !1499

bb7:                                              ; preds = %bb6
  %_21 = load ptr, ptr %src, align 8, !dbg !1500, !noundef !23
  store ptr %_21, ptr %self.dbg.spill.i3, align 8
  %36 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill.i3, i32 0, i32 1
  store i64 8, ptr %36, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill.i3, metadata !1501, metadata !DIExpression()), !dbg !1513
  br label %bb8, !dbg !1515

bb8:                                              ; preds = %bb7
  store ptr %_21, ptr %self.dbg.spill.i2, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill.i2, metadata !1516, metadata !DIExpression()), !dbg !1525
  br label %bb9, !dbg !1527

bb9:                                              ; preds = %bb8
  %_10 = invoke ptr @memmove(ptr %dst, ptr %_21, i64 8)
          to label %bb10 unwind label %cleanup, !dbg !1528

bb10:                                             ; preds = %bb9
  %_9 = invoke ptr @_ZN4core4hint9black_box17hd116d9c0672cd339E(ptr %_10)
          to label %bb11 unwind label %cleanup, !dbg !1529

bb11:                                             ; preds = %bb10
  store i8 0, ptr %_20, align 1, !dbg !1530
  %_19 = load ptr, ptr %src, align 8, !dbg !1530, !nonnull !23, !align !1045, !noundef !23
  invoke void @_ZN4core3mem4drop17hd615ece5a3118c95E(ptr align 1 %_19)
          to label %bb12 unwind label %cleanup, !dbg !1531

bb12:                                             ; preds = %bb11
  store i8 0, ptr %_20, align 1, !dbg !1479
  ret void, !dbg !1532

bb13:                                             ; preds = %bb14, %bb15
  %37 = load ptr, ptr %4, align 8, !dbg !1533, !noundef !23
  %38 = getelementptr inbounds { ptr, i32 }, ptr %4, i32 0, i32 1, !dbg !1533
  %39 = load i32, ptr %38, align 8, !dbg !1533, !noundef !23
  %40 = insertvalue { ptr, i32 } poison, ptr %37, 0, !dbg !1533
  %41 = insertvalue { ptr, i32 } %40, i32 %39, 1, !dbg !1533
  resume { ptr, i32 } %41, !dbg !1533

bb14:                                             ; preds = %bb15
  invoke void @"_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17h9013e7d0dd9947a0E"(ptr align 8 %src) #13
          to label %bb13 unwind label %terminate, !dbg !1479

terminate:                                        ; preds = %bb14
  %42 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %43 = extractvalue { ptr, i32 } %42, 0
  %44 = extractvalue { ptr, i32 } %42, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #14, !dbg !1533
  unreachable, !dbg !1533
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
  %4 = call i64 @_ZN3std2rt10lang_start17hea4d12a1e0292e53E(ptr @_ZN31b45_memmove_freed_dst_uaf_write4main17h4a5f07b325797f74E, i64 %3, ptr %1, i8 0)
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
!31 = !DIFile(filename: "src/main.rs/@/1yblo90ppgeb3tnb", directory: "/tmp/project")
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
!110 = distinct !DISubprogram(name: "__rust_begin_short_backtrace<fn(), ()>", linkageName: "_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17heae59dd9f8988ec0E", scope: !112, file: !111, line: 131, type: !114, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !120, retainedNodes: !116)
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
!124 = distinct !DISubprogram(name: "black_box<()>", linkageName: "_ZN4core4hint9black_box17he29338e5a3fb54a2E", scope: !126, file: !125, line: 292, type: !127, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !130, retainedNodes: !129)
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
!137 = !{i32 337457}
!138 = !DILocation(line: 141, column: 2, scope: !110)
!139 = distinct !DISubprogram(name: "lang_start<()>", linkageName: "_ZN3std2rt10lang_start17hea4d12a1e0292e53E", scope: !16, file: !140, line: 159, type: !141, scopeLine: 159, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !130, retainedNodes: !146)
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
!162 = distinct !DISubprogram(name: "{closure#0}<()>", linkageName: "_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h0069727830f22619E", scope: !15, file: !140, line: 166, type: !163, scopeLine: 166, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !130, retainedNodes: !167)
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
!173 = distinct !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217hfd112cae2fd0cfeaE", scope: !175, file: !174, line: 1888, type: !186, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !188, retainedNodes: !189)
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
!188 = !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217hfd112cae2fd0cfeaE", scope: !175, file: !174, line: 1888, type: !186, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!189 = !{!172}
!190 = !DILocation(line: 1888, column: 19, scope: !173, inlinedAt: !191)
!191 = !DILocation(line: 166, column: 92, scope: !162)
!192 = !DILocalVariable(name: "self", scope: !193, file: !194, line: 593, type: !200, align: 8)
!193 = distinct !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217hb904bd03bc3acbc2E", scope: !179, file: !194, line: 593, type: !195, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !198, retainedNodes: !199)
!194 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys/unix/process/process_common.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc99ea2d03ef7296b61bb7763bd7a561")
!195 = !DISubroutineType(types: !196)
!196 = !{!165, !197}
!197 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::sys::unix::process::process_common::ExitCode", baseType: !179, size: 64, align: 64, dwarfAddressSpace: 0)
!198 = !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217hb904bd03bc3acbc2E", scope: !179, file: !194, line: 593, type: !195, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!199 = !{!192}
!200 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::sys::unix::process::process_common::ExitCode", baseType: !179, size: 64, align: 64, dwarfAddressSpace: 0)
!201 = !DILocation(line: 593, column: 19, scope: !193, inlinedAt: !202)
!202 = !DILocation(line: 1889, column: 16, scope: !173, inlinedAt: !191)
!203 = !DILocation(line: 594, column: 9, scope: !193, inlinedAt: !202)
!204 = !DILocation(line: 166, column: 100, scope: !162)
!205 = distinct !DISubprogram(name: "drop<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN4core3mem4drop17hd615ece5a3118c95E", scope: !207, file: !206, line: 987, type: !208, scopeLine: 987, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !216, retainedNodes: !214)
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
!221 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h67bfabc877e32df9E", scope: !223, file: !222, line: 250, type: !226, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !232, retainedNodes: !229)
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
!236 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17hccf0b057eb7222ebE", scope: !223, file: !222, line: 250, type: !237, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !232, retainedNodes: !239)
!237 = !DISubroutineType(types: !238)
!238 = !{!165, !14}
!239 = !{!240, !241}
!240 = !DILocalVariable(arg: 1, scope: !236, file: !222, line: 250, type: !14)
!241 = !DILocalVariable(arg: 2, scope: !236, file: !222, line: 250, type: !7)
!242 = !DILocation(line: 250, column: 5, scope: !236)
!243 = distinct !DISubprogram(name: "call_once<fn(), ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17hed0f590aa24c96d4E", scope: !223, file: !222, line: 250, type: !114, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !247, retainedNodes: !244)
!244 = !{!245, !246}
!245 = !DILocalVariable(arg: 1, scope: !243, file: !222, line: 250, type: !20)
!246 = !DILocalVariable(arg: 2, scope: !243, file: !222, line: 250, type: !7)
!247 = !{!248, !234}
!248 = !DITemplateTypeParameter(name: "Self", type: !20)
!249 = !DILocation(line: 250, column: 5, scope: !243)
!250 = distinct !DISubprogram(name: "drop_in_place<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17h9013e7d0dd9947a0E", scope: !42, file: !251, line: 497, type: !252, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !216, retainedNodes: !255)
!251 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "dfdd5a2e45dc68ca91fd8b633881a6d6")
!252 = !DISubroutineType(types: !253)
!253 = !{null, !254}
!254 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::boxed::Box<[u8; 8], alloc::alloc::Global>", baseType: !210, size: 64, align: 64, dwarfAddressSpace: 0)
!255 = !{!256}
!256 = !DILocalVariable(arg: 1, scope: !250, file: !251, line: 497, type: !254)
!257 = !DILocation(line: 497, column: 1, scope: !250)
!258 = distinct !DISubprogram(name: "drop_in_place<std::rt::lang_start::{closure_env#0}<()>>", linkageName: "_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h1ab0f18f817b761cE", scope: !42, file: !251, line: 497, type: !259, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !263, retainedNodes: !261)
!259 = !DISubroutineType(types: !260)
!260 = !{null, !228}
!261 = !{!262}
!262 = !DILocalVariable(arg: 1, scope: !258, file: !251, line: 497, type: !228)
!263 = !{!264}
!264 = !DITemplateTypeParameter(name: "T", type: !14)
!265 = !DILocation(line: 497, column: 1, scope: !258)
!266 = distinct !DISubprogram(name: "black_box<*mut core::ffi::c_void>", linkageName: "_ZN4core4hint9black_box17hd116d9c0672cd339E", scope: !126, file: !125, line: 292, type: !267, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !272, retainedNodes: !270)
!267 = !DISubroutineType(types: !268)
!268 = !{!269, !269}
!269 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::ffi::c_void", baseType: !33, size: 64, align: 64, dwarfAddressSpace: 0)
!270 = !{!271}
!271 = !DILocalVariable(name: "dummy", arg: 1, scope: !266, file: !125, line: 292, type: !269)
!272 = !{!273}
!273 = !DITemplateTypeParameter(name: "T", type: !269)
!274 = !DILocation(line: 292, column: 27, scope: !266)
!275 = !DILocation(line: 293, column: 5, scope: !266)
!276 = !DILocation(line: 294, column: 2, scope: !266)
!277 = distinct !DISubprogram(name: "report", linkageName: "_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17hafffb17d2e6ba083E", scope: !278, file: !174, line: 2252, type: !279, scopeLine: 2252, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !281)
!278 = !DINamespace(name: "{impl#53}", scope: !176)
!279 = !DISubroutineType(types: !280)
!280 = !{!175, !7}
!281 = !{!282, !283}
!282 = !DILocalVariable(name: "self", scope: !277, file: !174, line: 2252, type: !7, align: 1)
!283 = !DILocalVariable(arg: 1, scope: !277, file: !174, line: 2252, type: !7)
!284 = !DILocation(line: 2252, column: 15, scope: !277)
!285 = !DILocation(line: 2254, column: 6, scope: !277)
!286 = distinct !DISubprogram(name: "exchange_malloc", linkageName: "_ZN5alloc5alloc15exchange_malloc17h51676af06ad5dee8E", scope: !288, file: !287, line: 328, type: !290, scopeLine: 328, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !293)
!287 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/alloc.rs", directory: "", checksumkind: CSK_MD5, checksum: "32e6a138584dd961a3642ece9b031484")
!288 = !DINamespace(name: "alloc", scope: !289)
!289 = !DINamespace(name: "alloc", scope: null)
!290 = !DISubroutineType(types: !291)
!291 = !{!292, !9, !9}
!292 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut u8", baseType: !36, size: 64, align: 64, dwarfAddressSpace: 0)
!293 = !{!294, !295, !296, !307}
!294 = !DILocalVariable(name: "size", arg: 1, scope: !286, file: !287, line: 328, type: !9)
!295 = !DILocalVariable(name: "align", arg: 2, scope: !286, file: !287, line: 328, type: !9)
!296 = !DILocalVariable(name: "layout", scope: !297, file: !287, line: 329, type: !298, align: 8)
!297 = distinct !DILexicalBlock(scope: !286, file: !287, line: 329, column: 5)
!298 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Layout", scope: !299, file: !2, size: 128, align: 64, elements: !301, templateParams: !23, identifier: "e572e2d8e4a66b3b4c62801a14a42022")
!299 = !DINamespace(name: "layout", scope: !300)
!300 = !DINamespace(name: "alloc", scope: !35)
!301 = !{!302, !303}
!302 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !298, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!303 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !298, file: !2, baseType: !304, size: 64, align: 64)
!304 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Alignment", scope: !41, file: !2, size: 64, align: 64, elements: !305, templateParams: !23, identifier: "53e7465057f5059f4d4815ecaef0aed4")
!305 = !{!306}
!306 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !304, file: !2, baseType: !40, size: 64, align: 64)
!307 = !DILocalVariable(name: "ptr", scope: !308, file: !287, line: 331, type: !309, align: 8)
!308 = distinct !DILexicalBlock(scope: !297, file: !287, line: 331, column: 9)
!309 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<[u8]>", scope: !310, file: !2, size: 128, align: 64, elements: !311, templateParams: !318, identifier: "ea95251820f559e0bdd42ec243da4f79")
!310 = !DINamespace(name: "non_null", scope: !42)
!311 = !{!312}
!312 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !309, file: !2, baseType: !313, size: 128, align: 64)
!313 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*const [u8]", file: !2, size: 128, align: 64, elements: !314, templateParams: !23, identifier: "a329dffc2f36de2e98a77091932cf429")
!314 = !{!315, !317}
!315 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !313, file: !2, baseType: !316, size: 64, align: 64)
!316 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !36, size: 64, align: 64, dwarfAddressSpace: 0)
!317 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !313, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!318 = !{!319}
!319 = !DITemplateTypeParameter(name: "T", type: !36)
!320 = !DILocation(line: 240, column: 17, scope: !321, inlinedAt: !348)
!321 = distinct !DISubprogram(name: "allocate", linkageName: "_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$8allocate17h568149368dd64955E", scope: !322, file: !287, line: 240, type: !323, scopeLine: 240, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !345)
!322 = !DINamespace(name: "{impl#1}", scope: !288)
!323 = !DISubroutineType(types: !324)
!324 = !{!325, !343, !298}
!325 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::ptr::non_null::NonNull<[u8]>, core::alloc::AllocError>", scope: !326, file: !2, size: 128, align: 64, elements: !327, templateParams: !23, identifier: "470de7d6de9fbee3663d1e141671a6e")
!326 = !DINamespace(name: "result", scope: !35)
!327 = !{!328}
!328 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !325, file: !2, size: 128, align: 64, elements: !329, templateParams: !23, identifier: "51aed2fc79160140893dd6b7deb9b642", discriminator: !342)
!329 = !{!330, !338}
!330 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !328, file: !2, baseType: !331, size: 128, align: 64)
!331 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !325, file: !2, size: 128, align: 64, elements: !332, templateParams: !334, identifier: "5f970237e6f55a03c8a6d5e546051fe2")
!332 = !{!333}
!333 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !331, file: !2, baseType: !309, size: 128, align: 64)
!334 = !{!335, !336}
!335 = !DITemplateTypeParameter(name: "T", type: !309)
!336 = !DITemplateTypeParameter(name: "E", type: !337)
!337 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AllocError", scope: !300, file: !2, align: 8, elements: !23, identifier: "4a206373d5ca551dd28e3255f57855ed")
!338 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !328, file: !2, baseType: !339, size: 128, align: 64, extraData: i128 0)
!339 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !325, file: !2, size: 128, align: 64, elements: !340, templateParams: !334, identifier: "1daada0c240980d7c5e9605bf575cfcd")
!340 = !{!341}
!341 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !339, file: !2, baseType: !337, align: 8)
!342 = !DIDerivedType(tag: DW_TAG_member, scope: !325, file: !2, baseType: !43, size: 64, align: 64, flags: DIFlagArtificial)
!343 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::alloc::Global", baseType: !344, size: 64, align: 64, dwarfAddressSpace: 0)
!344 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Global", scope: !288, file: !2, align: 8, elements: !23, identifier: "88df75db01bbb9c13c65e01a4721ecc")
!345 = !{!346, !347}
!346 = !DILocalVariable(name: "self", scope: !321, file: !287, line: 240, type: !343, align: 8)
!347 = !DILocalVariable(name: "layout", arg: 2, scope: !321, file: !287, line: 240, type: !298)
!348 = !DILocation(line: 330, column: 18, scope: !297)
!349 = !DILocation(line: 328, column: 27, scope: !286)
!350 = !DILocalVariable(name: "size", arg: 1, scope: !351, file: !352, line: 118, type: !9)
!351 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h6adbba6917fb7837E", scope: !298, file: !352, line: 118, type: !353, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !355, retainedNodes: !356)
!352 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/alloc/layout.rs", directory: "", checksumkind: CSK_MD5, checksum: "d613bdab018a93b8c272cd9c9695c075")
!353 = !DISubroutineType(types: !354)
!354 = !{!298, !9, !9}
!355 = !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h6adbba6917fb7837E", scope: !298, file: !352, line: 118, type: !353, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!356 = !{!350, !357}
!357 = !DILocalVariable(name: "align", arg: 2, scope: !351, file: !352, line: 118, type: !9)
!358 = !DILocation(line: 118, column: 51, scope: !351, inlinedAt: !359)
!359 = !DILocation(line: 329, column: 27, scope: !286)
!360 = !DILocation(line: 328, column: 40, scope: !286)
!361 = !DILocation(line: 118, column: 64, scope: !351, inlinedAt: !359)
!362 = !DILocalVariable(name: "align", arg: 1, scope: !363, file: !364, line: 77, type: !9)
!363 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17hfa9dd5005ac85daeE", scope: !304, file: !364, line: 77, type: !365, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !367, retainedNodes: !368)
!364 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/alignment.rs", directory: "", checksumkind: CSK_MD5, checksum: "09998dabf99f2d06bc79b524351f25b6")
!365 = !DISubroutineType(types: !366)
!366 = !{!304, !9}
!367 = !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17hfa9dd5005ac85daeE", scope: !304, file: !364, line: 77, type: !365, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!368 = !{!362}
!369 = !DILocation(line: 77, column: 39, scope: !363, inlinedAt: !370)
!370 = !DILocation(line: 120, column: 40, scope: !351, inlinedAt: !359)
!371 = !DILocalVariable(name: "align", arg: 1, scope: !372, file: !364, line: 80, type: !9)
!372 = !DILexicalBlockFile(scope: !373, file: !364, discriminator: 0)
!373 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !375, file: !374, line: 2507, type: !377, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !379)
!374 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/intrinsics.rs", directory: "", checksumkind: CSK_MD5, checksum: "7539ce1ad5cc4da50c7ebea7f944cff0")
!375 = !DINamespace(name: "new_unchecked", scope: !376)
!376 = !DINamespace(name: "{impl#0}", scope: !41)
!377 = !DISubroutineType(types: !378)
!378 = !{null, !9}
!379 = !{!371}
!380 = !DILocation(line: 80, column: 13, scope: !372, inlinedAt: !381)
!381 = !DILocation(line: 2519, column: 13, scope: !382, inlinedAt: !370)
!382 = !DILexicalBlockFile(scope: !363, file: !374, discriminator: 0)
!383 = !DILocalVariable(name: "self", arg: 1, scope: !384, file: !385, line: 1267, type: !9)
!384 = !DILexicalBlockFile(scope: !386, file: !385, discriminator: 0)
!385 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "485b7f1260dde1d93a4b675baf0b06e5")
!386 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !388, file: !387, line: 2169, type: !390, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !393)
!387 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/uint_macros.rs", directory: "", checksumkind: CSK_MD5, checksum: "9f9a8c2611080e433b531f707b01187e")
!388 = !DINamespace(name: "{impl#11}", scope: !389)
!389 = !DINamespace(name: "num", scope: !35)
!390 = !DISubroutineType(types: !391)
!391 = !{!392, !9}
!392 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!393 = !{!383}
!394 = !DILocation(line: 1267, column: 5, scope: !384, inlinedAt: !395)
!395 = !DILocation(line: 82, column: 41, scope: !372, inlinedAt: !381)
!396 = !DILocalVariable(name: "self", arg: 1, scope: !397, file: !385, line: 1267, type: !9)
!397 = !DILexicalBlockFile(scope: !398, file: !385, discriminator: 0)
!398 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !388, file: !387, line: 106, type: !399, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !402)
!399 = !DISubroutineType(types: !400)
!400 = !{!401, !9}
!401 = !DIBasicType(name: "u32", size: 32, encoding: DW_ATE_unsigned)
!402 = !{!396}
!403 = !DILocation(line: 1267, column: 5, scope: !397, inlinedAt: !404)
!404 = !DILocation(line: 2170, column: 18, scope: !386, inlinedAt: !395)
!405 = !DILocation(line: 329, column: 9, scope: !297)
!406 = !DILocation(line: 240, column: 24, scope: !321, inlinedAt: !348)
!407 = !DILocalVariable(name: "self", arg: 1, scope: !408, file: !409, line: 325, type: !410)
!408 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hbd1e41902185473bE", scope: !410, file: !409, line: 325, type: !413, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !318, declaration: !415, retainedNodes: !416)
!409 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/non_null.rs", directory: "", checksumkind: CSK_MD5, checksum: "40b742b4ed978e8adca19e7a6eff23dc")
!410 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<u8>", scope: !310, file: !2, size: 64, align: 64, elements: !411, templateParams: !318, identifier: "90e58bc23055dca9c3925004006e86")
!411 = !{!412}
!412 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !410, file: !2, baseType: !145, size: 64, align: 64)
!413 = !DISubroutineType(types: !414)
!414 = !{!292, !410}
!415 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hbd1e41902185473bE", scope: !410, file: !409, line: 325, type: !413, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !318)
!416 = !{!407}
!417 = !DILocation(line: 325, column: 25, scope: !408, inlinedAt: !418)
!418 = !DILocation(line: 582, column: 32, scope: !419, inlinedAt: !425)
!419 = distinct !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$10as_mut_ptr17hedc041d6d7221b3bE", scope: !309, file: !409, line: 581, type: !420, scopeLine: 581, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !318, declaration: !422, retainedNodes: !423)
!420 = !DISubroutineType(types: !421)
!421 = !{!292, !309}
!422 = !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$10as_mut_ptr17hedc041d6d7221b3bE", scope: !309, file: !409, line: 581, type: !420, scopeLine: 581, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !318)
!423 = !{!424}
!424 = !DILocalVariable(name: "self", arg: 1, scope: !419, file: !409, line: 581, type: !309)
!425 = !DILocation(line: 331, column: 24, scope: !308)
!426 = !DILocation(line: 120, column: 18, scope: !351, inlinedAt: !359)
!427 = !DILocation(line: 241, column: 9, scope: !321, inlinedAt: !348)
!428 = !{i64 1, i64 -9223372036854775807}
!429 = !DILocation(line: 330, column: 11, scope: !297)
!430 = !DILocation(line: 330, column: 5, scope: !297)
!431 = !DILocation(line: 331, column: 12, scope: !297)
!432 = !DILocation(line: 331, column: 12, scope: !308)
!433 = !DILocation(line: 581, column: 29, scope: !419, inlinedAt: !425)
!434 = !DILocalVariable(name: "self", arg: 1, scope: !435, file: !409, line: 561, type: !309)
!435 = distinct !DISubprogram(name: "as_non_null_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$15as_non_null_ptr17h0acec8dc1895d2ffE", scope: !309, file: !409, line: 561, type: !436, scopeLine: 561, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !318, declaration: !438, retainedNodes: !439)
!436 = !DISubroutineType(types: !437)
!437 = !{!410, !309}
!438 = !DISubprogram(name: "as_non_null_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$15as_non_null_ptr17h0acec8dc1895d2ffE", scope: !309, file: !409, line: 561, type: !436, scopeLine: 561, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !318)
!439 = !{!434}
!440 = !DILocation(line: 561, column: 34, scope: !435, inlinedAt: !441)
!441 = !DILocation(line: 582, column: 14, scope: !419, inlinedAt: !425)
!442 = !DILocalVariable(name: "self", arg: 1, scope: !443, file: !409, line: 325, type: !309)
!443 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hb32906a8909496bbE", scope: !309, file: !409, line: 325, type: !444, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !318, declaration: !450, retainedNodes: !451)
!444 = !DISubroutineType(types: !445)
!445 = !{!446, !309}
!446 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*mut [u8]", file: !2, size: 128, align: 64, elements: !447, templateParams: !23, identifier: "bd558e033735f213c244d7572860f8f0")
!447 = !{!448, !449}
!448 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !446, file: !2, baseType: !316, size: 64, align: 64)
!449 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !446, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!450 = !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hb32906a8909496bbE", scope: !309, file: !409, line: 325, type: !444, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !318)
!451 = !{!442}
!452 = !DILocation(line: 325, column: 25, scope: !443, inlinedAt: !453)
!453 = !DILocation(line: 563, column: 46, scope: !435, inlinedAt: !441)
!454 = !DILocation(line: 326, column: 9, scope: !443, inlinedAt: !453)
!455 = !DILocalVariable(name: "self", arg: 1, scope: !456, file: !457, line: 2015, type: !446)
!456 = distinct !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr7mut_ptr41_$LT$impl$u20$$BP$mut$u20$$u5b$T$u5d$$GT$10as_mut_ptr17h0ff023591c1bf6daE", scope: !458, file: !457, line: 2015, type: !460, scopeLine: 2015, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !318, retainedNodes: !462)
!457 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mut_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "eda7c59918c57fd8d0dc6c8dafe7fdbe")
!458 = !DINamespace(name: "{impl#1}", scope: !459)
!459 = !DINamespace(name: "mut_ptr", scope: !42)
!460 = !DISubroutineType(types: !461)
!461 = !{!292, !446}
!462 = !{!455}
!463 = !DILocation(line: 2015, column: 29, scope: !456, inlinedAt: !464)
!464 = !DILocation(line: 563, column: 55, scope: !435, inlinedAt: !441)
!465 = !DILocation(line: 2016, column: 9, scope: !456, inlinedAt: !464)
!466 = !DILocalVariable(name: "ptr", arg: 1, scope: !467, file: !409, line: 197, type: !292)
!467 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h5a4430908161e6d0E", scope: !410, file: !409, line: 197, type: !468, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !318, declaration: !470, retainedNodes: !471)
!468 = !DISubroutineType(types: !469)
!469 = !{!410, !292}
!470 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h5a4430908161e6d0E", scope: !410, file: !409, line: 197, type: !468, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !318)
!471 = !{!466}
!472 = !DILocation(line: 197, column: 39, scope: !467, inlinedAt: !473)
!473 = !DILocation(line: 563, column: 18, scope: !435, inlinedAt: !441)
!474 = !DILocalVariable(name: "ptr", arg: 1, scope: !475, file: !409, line: 200, type: !292)
!475 = !DILexicalBlockFile(scope: !476, file: !409, discriminator: 0)
!476 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h247830fecf8e37b1E", scope: !477, file: !374, line: 2507, type: !479, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !318, retainedNodes: !481)
!477 = !DINamespace(name: "new_unchecked", scope: !478)
!478 = !DINamespace(name: "{impl#3}", scope: !310)
!479 = !DISubroutineType(types: !480)
!480 = !{null, !292}
!481 = !{!474}
!482 = !DILocation(line: 200, column: 13, scope: !475, inlinedAt: !483)
!483 = !DILocation(line: 2519, column: 13, scope: !484, inlinedAt: !473)
!484 = !DILexicalBlockFile(scope: !467, file: !374, discriminator: 0)
!485 = !DILocalVariable(name: "self", arg: 1, scope: !486, file: !457, line: 34, type: !292)
!486 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h22ee98b0de93afc5E", scope: !487, file: !457, line: 34, type: !488, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !318, retainedNodes: !490)
!487 = !DINamespace(name: "{impl#0}", scope: !459)
!488 = !DISubroutineType(types: !489)
!489 = !{!392, !292}
!490 = !{!485}
!491 = !DILocation(line: 34, column: 26, scope: !486, inlinedAt: !492)
!492 = !DILocation(line: 200, column: 138, scope: !475, inlinedAt: !483)
!493 = !DILocation(line: 201, column: 13, scope: !467, inlinedAt: !473)
!494 = !DILocation(line: 326, column: 9, scope: !408, inlinedAt: !418)
!495 = !DILocation(line: 334, column: 2, scope: !286)
!496 = !DILocation(line: 332, column: 19, scope: !297)
!497 = distinct !DISubprogram(name: "alloc_impl", linkageName: "_ZN5alloc5alloc6Global10alloc_impl17hced949ffd038af6dE", scope: !344, file: !287, line: 176, type: !498, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !500, retainedNodes: !501)
!498 = !DISubroutineType(types: !499)
!499 = !{!325, !343, !298, !392}
!500 = !DISubprogram(name: "alloc_impl", linkageName: "_ZN5alloc5alloc6Global10alloc_impl17hced949ffd038af6dE", scope: !344, file: !287, line: 176, type: !498, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!501 = !{!502, !503, !504, !505, !507, !509, !511, !531}
!502 = !DILocalVariable(name: "self", arg: 1, scope: !497, file: !287, line: 176, type: !343)
!503 = !DILocalVariable(name: "layout", arg: 2, scope: !497, file: !287, line: 176, type: !298)
!504 = !DILocalVariable(name: "zeroed", arg: 3, scope: !497, file: !287, line: 176, type: !392)
!505 = !DILocalVariable(name: "size", scope: !506, file: !287, line: 180, type: !9, align: 8)
!506 = distinct !DILexicalBlock(scope: !497, file: !287, line: 180, column: 13)
!507 = !DILocalVariable(name: "raw_ptr", scope: !508, file: !287, line: 181, type: !292, align: 8)
!508 = distinct !DILexicalBlock(scope: !506, file: !287, line: 181, column: 17)
!509 = !DILocalVariable(name: "ptr", scope: !510, file: !287, line: 182, type: !410, align: 8)
!510 = distinct !DILexicalBlock(scope: !508, file: !287, line: 182, column: 17)
!511 = !DILocalVariable(name: "residual", scope: !512, file: !287, line: 182, type: !513, align: 1)
!512 = distinct !DILexicalBlock(scope: !508, file: !287, line: 182, column: 66)
!513 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::convert::Infallible, core::alloc::AllocError>", scope: !326, file: !2, align: 8, elements: !514, templateParams: !23, identifier: "6483f73126044c05cc97441547ea288c")
!514 = !{!515}
!515 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !513, file: !2, align: 8, elements: !516, templateParams: !23, identifier: "eb2dad56da4c22ca433e9470ac3e399")
!516 = !{!517, !527}
!517 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !515, file: !2, baseType: !518, align: 8)
!518 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !513, file: !2, align: 8, elements: !519, templateParams: !525, identifier: "8aa4f10c78b59ee8dd356b443ef0272e")
!519 = !{!520}
!520 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !518, file: !2, baseType: !521, align: 8)
!521 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Infallible", scope: !522, file: !2, align: 8, elements: !523, templateParams: !23, identifier: "4b5e73032079eca1a92db1fdb16a024")
!522 = !DINamespace(name: "convert", scope: !35)
!523 = !{!524}
!524 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !521, file: !2, align: 8, elements: !23, identifier: "61f793cc911023eb491abdce4f35d471")
!525 = !{!526, !336}
!526 = !DITemplateTypeParameter(name: "T", type: !521)
!527 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !515, file: !2, baseType: !528, align: 8)
!528 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !513, file: !2, align: 8, elements: !529, templateParams: !525, identifier: "2d78e01b790a412d9e5db3ec421de039")
!529 = !{!530}
!530 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !528, file: !2, baseType: !337, align: 8)
!531 = !DILocalVariable(name: "val", scope: !532, file: !287, line: 182, type: !410, align: 8)
!532 = distinct !DILexicalBlock(scope: !508, file: !287, line: 182, column: 27)
!533 = !DILocation(line: 182, column: 66, scope: !512)
!534 = !DILocation(line: 517, column: 57, scope: !535, inlinedAt: !542)
!535 = distinct !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17h8d43173ed5fda264E", scope: !309, file: !409, line: 517, type: !536, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !318, declaration: !538, retainedNodes: !539)
!536 = !DISubroutineType(types: !537)
!537 = !{!309, !410, !9}
!538 = !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17h8d43173ed5fda264E", scope: !309, file: !409, line: 517, type: !536, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !318)
!539 = !{!540, !541}
!540 = !DILocalVariable(name: "data", arg: 1, scope: !535, file: !409, line: 517, type: !410)
!541 = !DILocalVariable(name: "len", scope: !535, file: !409, line: 517, type: !9, align: 8)
!542 = !DILocation(line: 178, column: 21, scope: !497)
!543 = !DILocation(line: 773, column: 56, scope: !544, inlinedAt: !550)
!544 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17h0041180438f3fec3E", scope: !42, file: !251, line: 773, type: !545, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !318, retainedNodes: !547)
!545 = !DISubroutineType(types: !546)
!546 = !{!446, !292, !9}
!547 = !{!548, !549}
!548 = !DILocalVariable(name: "data", arg: 1, scope: !544, file: !251, line: 773, type: !292)
!549 = !DILocalVariable(name: "len", scope: !544, file: !251, line: 773, type: !9, align: 8)
!550 = !DILocation(line: 519, column: 38, scope: !535, inlinedAt: !542)
!551 = !DILocation(line: 130, column: 5, scope: !552, inlinedAt: !561)
!552 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17h2532eb9afb6416acE", scope: !554, file: !553, line: 128, type: !555, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !318, retainedNodes: !558)
!553 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/metadata.rs", directory: "", checksumkind: CSK_MD5, checksum: "02a0aa93591cf45ea40bc18b5bf8fc0d")
!554 = !DINamespace(name: "metadata", scope: !42)
!555 = !DISubroutineType(types: !556)
!556 = !{!446, !557, !9}
!557 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut ()", baseType: !7, size: 64, align: 64, dwarfAddressSpace: 0)
!558 = !{!559, !560}
!559 = !DILocalVariable(name: "data_address", arg: 1, scope: !552, file: !553, line: 129, type: !557)
!560 = !DILocalVariable(name: "metadata", scope: !552, file: !553, line: 130, type: !9, align: 8)
!561 = !DILocation(line: 774, column: 5, scope: !544, inlinedAt: !550)
!562 = !DILocation(line: 1536, column: 32, scope: !563, inlinedAt: !568)
!563 = distinct !DISubprogram(name: "read_volatile<u8>", linkageName: "_ZN4core3ptr13read_volatile17h61bdc7e3af0bba37E", scope: !42, file: !251, line: 1536, type: !564, scopeLine: 1536, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !318, retainedNodes: !566)
!564 = !DISubroutineType(types: !565)
!565 = !{!36, !145}
!566 = !{!567}
!567 = !DILocalVariable(name: "src", scope: !563, file: !251, line: 1536, type: !145, align: 8)
!568 = !DILocation(line: 96, column: 9, scope: !569, inlinedAt: !574)
!569 = distinct !DISubprogram(name: "alloc", linkageName: "_ZN5alloc5alloc5alloc17h3237a8ee800fe459E", scope: !288, file: !287, line: 92, type: !570, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !572)
!570 = !DISubroutineType(types: !571)
!571 = !{!292, !298}
!572 = !{!573}
!573 = !DILocalVariable(name: "layout", scope: !569, file: !287, line: 92, type: !298, align: 8)
!574 = !DILocation(line: 181, column: 73, scope: !506)
!575 = !DILocalVariable(name: "err", scope: !576, file: !577, line: 1207, type: !337, align: 1)
!576 = distinct !DISubprogram(name: "ok_or<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN4core6option15Option$LT$T$GT$5ok_or17h0a9593ede3359e80E", scope: !578, file: !577, line: 1207, type: !592, scopeLine: 1207, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !602, declaration: !608, retainedNodes: !609)
!577 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/option.rs", directory: "", checksumkind: CSK_MD5, checksum: "e360d39c1fcd7b986ad585271cd47867")
!578 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<core::ptr::non_null::NonNull<u8>>", scope: !579, file: !2, size: 64, align: 64, elements: !580, templateParams: !23, identifier: "efa0cccd4852b06257c336f5346600bf")
!579 = !DINamespace(name: "option", scope: !35)
!580 = !{!581}
!581 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !578, file: !2, size: 64, align: 64, elements: !582, templateParams: !23, identifier: "254745ba4b2e3a70cd1666d9d81e3510", discriminator: !591)
!582 = !{!583, !587}
!583 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !581, file: !2, baseType: !584, size: 64, align: 64, extraData: i128 0)
!584 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !578, file: !2, size: 64, align: 64, elements: !23, templateParams: !585, identifier: "153bcace1956b6211e8959704a624e41")
!585 = !{!586}
!586 = !DITemplateTypeParameter(name: "T", type: !410)
!587 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !581, file: !2, baseType: !588, size: 64, align: 64)
!588 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !578, file: !2, size: 64, align: 64, elements: !589, templateParams: !585, identifier: "7dd11dd161ed51293720a52a1a2243b")
!589 = !{!590}
!590 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !588, file: !2, baseType: !410, size: 64, align: 64)
!591 = !DIDerivedType(tag: DW_TAG_member, scope: !578, file: !2, baseType: !43, size: 64, align: 64, flags: DIFlagArtificial)
!592 = !DISubroutineType(types: !593)
!593 = !{!594, !578, !337}
!594 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", scope: !326, file: !2, size: 64, align: 64, elements: !595, templateParams: !23, identifier: "ae4735918fc9bc935c2013fc5a42782a")
!595 = !{!596}
!596 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !594, file: !2, size: 64, align: 64, elements: !597, templateParams: !23, identifier: "cb2abf5162d6c3c2a2199a679e57ef44", discriminator: !607)
!597 = !{!598, !603}
!598 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !596, file: !2, baseType: !599, size: 64, align: 64)
!599 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !594, file: !2, size: 64, align: 64, elements: !600, templateParams: !602, identifier: "16688262f6865a0167ebcfdabcbea8f8")
!600 = !{!601}
!601 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !599, file: !2, baseType: !410, size: 64, align: 64)
!602 = !{!586, !336}
!603 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !596, file: !2, baseType: !604, size: 64, align: 64, extraData: i128 0)
!604 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !594, file: !2, size: 64, align: 64, elements: !605, templateParams: !602, identifier: "8b0c006a701159c6ebc86ff402d6fa3b")
!605 = !{!606}
!606 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !604, file: !2, baseType: !337, align: 8)
!607 = !DIDerivedType(tag: DW_TAG_member, scope: !594, file: !2, baseType: !43, size: 64, align: 64, flags: DIFlagArtificial)
!608 = !DISubprogram(name: "ok_or<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN4core6option15Option$LT$T$GT$5ok_or17h0a9593ede3359e80E", scope: !578, file: !577, line: 1207, type: !592, scopeLine: 1207, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !602)
!609 = !{!610, !575, !611}
!610 = !DILocalVariable(name: "self", arg: 1, scope: !576, file: !577, line: 1207, type: !578)
!611 = !DILocalVariable(name: "v", scope: !612, file: !577, line: 1209, type: !410, align: 8)
!612 = distinct !DILexicalBlock(scope: !576, file: !577, line: 1209, column: 13)
!613 = !DILocation(line: 1207, column: 27, scope: !576, inlinedAt: !614)
!614 = !DILocation(line: 182, column: 49, scope: !508)
!615 = !DILocalVariable(name: "e", scope: !616, file: !617, line: 1950, type: !337, align: 1)
!616 = distinct !DILexicalBlock(scope: !618, file: !617, line: 1950, column: 13)
!617 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/result.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc5a60bd854808f064598d4193434956")
!618 = distinct !DISubprogram(name: "branch<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN79_$LT$core..result..Result$LT$T$C$E$GT$$u20$as$u20$core..ops..try_trait..Try$GT$6branch17h1fb3a5e8705ede76E", scope: !619, file: !617, line: 1947, type: !620, scopeLine: 1947, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !602, retainedNodes: !639)
!619 = !DINamespace(name: "{impl#26}", scope: !326)
!620 = !DISubroutineType(types: !621)
!621 = !{!622, !594}
!622 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ControlFlow<core::result::Result<core::convert::Infallible, core::alloc::AllocError>, core::ptr::non_null::NonNull<u8>>", scope: !623, file: !2, size: 64, align: 64, elements: !624, templateParams: !23, identifier: "2b1bc1f25ca4f7899b86e2e7039c4df9")
!623 = !DINamespace(name: "control_flow", scope: !225)
!624 = !{!625}
!625 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !622, file: !2, size: 64, align: 64, elements: !626, templateParams: !23, identifier: "fd1316eb2883f5ae608cf6f1ac568676", discriminator: !638)
!626 = !{!627, !634}
!627 = !DIDerivedType(tag: DW_TAG_member, name: "Continue", scope: !625, file: !2, baseType: !628, size: 64, align: 64)
!628 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Continue", scope: !622, file: !2, size: 64, align: 64, elements: !629, templateParams: !631, identifier: "e7ebe7feacb8f42da794555eb78a7240")
!629 = !{!630}
!630 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !628, file: !2, baseType: !410, size: 64, align: 64)
!631 = !{!632, !633}
!632 = !DITemplateTypeParameter(name: "B", type: !513)
!633 = !DITemplateTypeParameter(name: "C", type: !410)
!634 = !DIDerivedType(tag: DW_TAG_member, name: "Break", scope: !625, file: !2, baseType: !635, size: 64, align: 64, extraData: i128 0)
!635 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Break", scope: !622, file: !2, size: 64, align: 64, elements: !636, templateParams: !631, identifier: "99f79ef63e652b8dfab744ac31b0a50d")
!636 = !{!637}
!637 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !635, file: !2, baseType: !513, align: 8)
!638 = !DIDerivedType(tag: DW_TAG_member, scope: !622, file: !2, baseType: !43, size: 64, align: 64, flags: DIFlagArtificial)
!639 = !{!640, !641, !615}
!640 = !DILocalVariable(name: "self", arg: 1, scope: !618, file: !617, line: 1947, type: !594)
!641 = !DILocalVariable(name: "v", scope: !642, file: !617, line: 1949, type: !410, align: 8)
!642 = distinct !DILexicalBlock(scope: !618, file: !617, line: 1949, column: 13)
!643 = !DILocation(line: 1950, column: 17, scope: !616, inlinedAt: !644)
!644 = !DILocation(line: 182, column: 27, scope: !508)
!645 = !DILocalVariable(name: "residual", scope: !646, file: !617, line: 1959, type: !513, align: 1)
!646 = distinct !DISubprogram(name: "from_residual<core::ptr::non_null::NonNull<[u8]>, core::alloc::AllocError, core::alloc::AllocError>", linkageName: "_ZN153_$LT$core..result..Result$LT$T$C$F$GT$$u20$as$u20$core..ops..try_trait..FromResidual$LT$core..result..Result$LT$core..convert..Infallible$C$E$GT$$GT$$GT$13from_residual17ha969abe9c4401eb8E", scope: !647, file: !617, line: 1959, type: !648, scopeLine: 1959, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !665, retainedNodes: !662)
!647 = !DINamespace(name: "{impl#27}", scope: !326)
!648 = !DISubroutineType(types: !649)
!649 = !{!325, !513, !650}
!650 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::panic::location::Location", baseType: !651, size: 64, align: 64, dwarfAddressSpace: 0)
!651 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Location", scope: !652, file: !2, size: 192, align: 64, elements: !654, templateParams: !23, identifier: "f862a06a515bcb95b0a2474a4028877b")
!652 = !DINamespace(name: "location", scope: !653)
!653 = !DINamespace(name: "panic", scope: !35)
!654 = !{!655, !660, !661}
!655 = !DIDerivedType(tag: DW_TAG_member, name: "file", scope: !651, file: !2, baseType: !656, size: 128, align: 64)
!656 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&str", file: !2, size: 128, align: 64, elements: !657, templateParams: !23, identifier: "857c99401054bcaa39f98e6e0c6d74b")
!657 = !{!658, !659}
!658 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !656, file: !2, baseType: !316, size: 64, align: 64)
!659 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !656, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!660 = !DIDerivedType(tag: DW_TAG_member, name: "line", scope: !651, file: !2, baseType: !401, size: 32, align: 32, offset: 128)
!661 = !DIDerivedType(tag: DW_TAG_member, name: "col", scope: !651, file: !2, baseType: !401, size: 32, align: 32, offset: 160)
!662 = !{!645, !663}
!663 = !DILocalVariable(name: "e", scope: !664, file: !617, line: 1961, type: !337, align: 1)
!664 = distinct !DILexicalBlock(scope: !646, file: !617, line: 1961, column: 13)
!665 = !{!335, !336, !666}
!666 = !DITemplateTypeParameter(name: "F", type: !337)
!667 = !DILocation(line: 1959, column: 22, scope: !646, inlinedAt: !668)
!668 = !DILocation(line: 182, column: 27, scope: !512)
!669 = !DILocation(line: 1961, column: 17, scope: !664, inlinedAt: !668)
!670 = !DILocalVariable(name: "t", scope: !671, file: !672, line: 725, type: !337, align: 1)
!671 = distinct !DISubprogram(name: "from<core::alloc::AllocError>", linkageName: "_ZN50_$LT$T$u20$as$u20$core..convert..From$LT$T$GT$$GT$4from17h0c04fa13f9d913d7E", scope: !673, file: !672, line: 725, type: !674, scopeLine: 725, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !677, retainedNodes: !676)
!672 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/convert/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "531608a51cd1b9b3916a83566b62987f")
!673 = !DINamespace(name: "{impl#4}", scope: !522)
!674 = !DISubroutineType(types: !675)
!675 = !{null, !337}
!676 = !{!670}
!677 = !{!678}
!678 = !DITemplateTypeParameter(name: "T", type: !337)
!679 = !DILocation(line: 725, column: 13, scope: !671, inlinedAt: !680)
!680 = !DILocation(line: 1961, column: 27, scope: !664, inlinedAt: !668)
!681 = !DILocation(line: 176, column: 19, scope: !497)
!682 = !DILocation(line: 176, column: 26, scope: !497)
!683 = !DILocalVariable(name: "self", arg: 1, scope: !684, file: !352, line: 128, type: !690)
!684 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hc062806a4310d972E", scope: !298, file: !352, line: 128, type: !685, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !688, retainedNodes: !689)
!685 = !DISubroutineType(types: !686)
!686 = !{!9, !687}
!687 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::alloc::layout::Layout", baseType: !298, size: 64, align: 64, dwarfAddressSpace: 0)
!688 = !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hc062806a4310d972E", scope: !298, file: !352, line: 128, type: !685, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!689 = !{!683}
!690 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::alloc::layout::Layout", baseType: !298, size: 64, align: 64, dwarfAddressSpace: 0)
!691 = !DILocation(line: 128, column: 23, scope: !684, inlinedAt: !692)
!692 = !DILocation(line: 177, column: 22, scope: !497)
!693 = !DILocalVariable(name: "self", arg: 1, scope: !694, file: !352, line: 214, type: !690)
!694 = distinct !DISubprogram(name: "dangling", linkageName: "_ZN4core5alloc6layout6Layout8dangling17h6d7b88ae111d8d15E", scope: !298, file: !352, line: 214, type: !695, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !697, retainedNodes: !698)
!695 = !DISubroutineType(types: !696)
!696 = !{!410, !687}
!697 = !DISubprogram(name: "dangling", linkageName: "_ZN4core5alloc6layout6Layout8dangling17h6d7b88ae111d8d15E", scope: !298, file: !352, line: 214, type: !695, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!698 = !{!693}
!699 = !DILocation(line: 214, column: 27, scope: !694, inlinedAt: !700)
!700 = !DILocation(line: 178, column: 58, scope: !497)
!701 = !DILocalVariable(name: "self", arg: 1, scope: !702, file: !352, line: 139, type: !690)
!702 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17hd8a0e57833a698daE", scope: !298, file: !352, line: 139, type: !685, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !703, retainedNodes: !704)
!703 = !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17hd8a0e57833a698daE", scope: !298, file: !352, line: 139, type: !685, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!704 = !{!701}
!705 = !DILocation(line: 139, column: 24, scope: !702, inlinedAt: !706)
!706 = !DILocation(line: 216, column: 76, scope: !694, inlinedAt: !700)
!707 = !DILocation(line: 176, column: 42, scope: !497)
!708 = !DILocation(line: 517, column: 39, scope: !535, inlinedAt: !542)
!709 = !DILocalVariable(name: "self", arg: 1, scope: !710, file: !409, line: 325, type: !410)
!710 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hbd1e41902185473bE", scope: !410, file: !409, line: 325, type: !413, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !318, declaration: !415, retainedNodes: !711)
!711 = !{!709}
!712 = !DILocation(line: 325, column: 25, scope: !710, inlinedAt: !713)
!713 = !DILocation(line: 519, column: 75, scope: !535, inlinedAt: !542)
!714 = !DILocation(line: 181, column: 21, scope: !508)
!715 = !DILocation(line: 1947, column: 15, scope: !618, inlinedAt: !644)
!716 = !DILocation(line: 1207, column: 21, scope: !576, inlinedAt: !614)
!717 = !DILocation(line: 129, column: 9, scope: !684, inlinedAt: !692)
!718 = !DILocation(line: 180, column: 13, scope: !506)
!719 = !DILocalVariable(name: "len", arg: 2, scope: !720, file: !409, line: 517, type: !9)
!720 = distinct !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17h8d43173ed5fda264E", scope: !309, file: !409, line: 517, type: !536, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !318, declaration: !538, retainedNodes: !721)
!721 = !{!722, !719}
!722 = !DILocalVariable(name: "data", arg: 1, scope: !720, file: !409, line: 517, type: !410)
!723 = !DILocation(line: 517, column: 57, scope: !720, inlinedAt: !724)
!724 = !DILocation(line: 183, column: 20, scope: !510)
!725 = !DILocalVariable(name: "len", arg: 2, scope: !726, file: !251, line: 773, type: !9)
!726 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17h0041180438f3fec3E", scope: !42, file: !251, line: 773, type: !545, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !318, retainedNodes: !727)
!727 = !{!728, !725}
!728 = !DILocalVariable(name: "data", arg: 1, scope: !726, file: !251, line: 773, type: !292)
!729 = !DILocation(line: 773, column: 56, scope: !726, inlinedAt: !730)
!730 = !DILocation(line: 519, column: 38, scope: !720, inlinedAt: !724)
!731 = !DILocalVariable(name: "metadata", arg: 2, scope: !732, file: !553, line: 130, type: !9)
!732 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17h2532eb9afb6416acE", scope: !554, file: !553, line: 128, type: !555, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !318, retainedNodes: !733)
!733 = !{!734, !731}
!734 = !DILocalVariable(name: "data_address", arg: 1, scope: !732, file: !553, line: 129, type: !557)
!735 = !DILocation(line: 130, column: 5, scope: !732, inlinedAt: !736)
!736 = !DILocation(line: 774, column: 5, scope: !726, inlinedAt: !730)
!737 = !DILocation(line: 177, column: 9, scope: !497)
!738 = !DILocation(line: 140, column: 9, scope: !702, inlinedAt: !706)
!739 = !DILocalVariable(name: "self", arg: 1, scope: !740, file: !364, line: 95, type: !304)
!740 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h21ffc90659680eb0E", scope: !304, file: !364, line: 95, type: !741, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !743, retainedNodes: !744)
!741 = !DISubroutineType(types: !742)
!742 = !{!9, !304}
!743 = !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h21ffc90659680eb0E", scope: !304, file: !364, line: 95, type: !741, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!744 = !{!739}
!745 = !DILocation(line: 95, column: 27, scope: !740, inlinedAt: !746)
!746 = !DILocation(line: 140, column: 20, scope: !702, inlinedAt: !706)
!747 = !DILocation(line: 96, column: 9, scope: !740, inlinedAt: !746)
!748 = !DILocalVariable(name: "addr", arg: 1, scope: !749, file: !251, line: 600, type: !9)
!749 = distinct !DISubprogram(name: "invalid_mut<u8>", linkageName: "_ZN4core3ptr11invalid_mut17h2bef362abfdea710E", scope: !42, file: !251, line: 600, type: !750, scopeLine: 600, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !318, retainedNodes: !752)
!750 = !DISubroutineType(types: !751)
!751 = !{!292, !9}
!752 = !{!748}
!753 = !DILocation(line: 600, column: 29, scope: !749, inlinedAt: !754)
!754 = !DILocation(line: 216, column: 41, scope: !694, inlinedAt: !700)
!755 = !DILocation(line: 606, column: 14, scope: !749, inlinedAt: !754)
!756 = !DILocalVariable(name: "ptr", arg: 1, scope: !757, file: !409, line: 197, type: !292)
!757 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h5a4430908161e6d0E", scope: !410, file: !409, line: 197, type: !468, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !318, declaration: !470, retainedNodes: !758)
!758 = !{!756}
!759 = !DILocation(line: 197, column: 39, scope: !757, inlinedAt: !760)
!760 = !DILocation(line: 216, column: 18, scope: !694, inlinedAt: !700)
!761 = !DILocalVariable(name: "ptr", arg: 1, scope: !762, file: !409, line: 200, type: !292)
!762 = !DILexicalBlockFile(scope: !763, file: !409, discriminator: 0)
!763 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h247830fecf8e37b1E", scope: !477, file: !374, line: 2507, type: !479, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !318, retainedNodes: !764)
!764 = !{!761}
!765 = !DILocation(line: 200, column: 13, scope: !762, inlinedAt: !766)
!766 = !DILocation(line: 2519, column: 13, scope: !767, inlinedAt: !760)
!767 = !DILexicalBlockFile(scope: !757, file: !374, discriminator: 0)
!768 = !DILocalVariable(name: "self", arg: 1, scope: !769, file: !457, line: 34, type: !292)
!769 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h22ee98b0de93afc5E", scope: !487, file: !457, line: 34, type: !488, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !318, retainedNodes: !770)
!770 = !{!768}
!771 = !DILocation(line: 34, column: 26, scope: !769, inlinedAt: !772)
!772 = !DILocation(line: 200, column: 138, scope: !762, inlinedAt: !766)
!773 = !DILocation(line: 201, column: 13, scope: !757, inlinedAt: !760)
!774 = !DILocation(line: 326, column: 9, scope: !710, inlinedAt: !713)
!775 = !DILocation(line: 773, column: 42, scope: !544, inlinedAt: !550)
!776 = !DILocalVariable(name: "self", arg: 1, scope: !777, file: !457, line: 58, type: !292)
!777 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h10038855c7908ce3E", scope: !487, file: !457, line: 58, type: !778, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !781, retainedNodes: !780)
!778 = !DISubroutineType(types: !779)
!779 = !{!557, !292}
!780 = !{!776}
!781 = !{!319, !782}
!782 = !DITemplateTypeParameter(name: "U", type: !7)
!783 = !DILocation(line: 58, column: 26, scope: !777, inlinedAt: !784)
!784 = !DILocation(line: 774, column: 29, scope: !544, inlinedAt: !550)
!785 = !DILocation(line: 59, column: 9, scope: !777, inlinedAt: !784)
!786 = !DILocation(line: 129, column: 5, scope: !552, inlinedAt: !561)
!787 = !DILocation(line: 135, column: 36, scope: !552, inlinedAt: !561)
!788 = !DILocation(line: 135, column: 14, scope: !552, inlinedAt: !561)
!789 = !DILocalVariable(name: "ptr", arg: 1, scope: !790, file: !409, line: 197, type: !446)
!790 = distinct !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h0a87097cc6a7c123E", scope: !309, file: !409, line: 197, type: !791, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !318, declaration: !793, retainedNodes: !794)
!791 = !DISubroutineType(types: !792)
!792 = !{!309, !446}
!793 = !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h0a87097cc6a7c123E", scope: !309, file: !409, line: 197, type: !791, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !318)
!794 = !{!789}
!795 = !DILocation(line: 197, column: 39, scope: !790, inlinedAt: !796)
!796 = !DILocation(line: 519, column: 18, scope: !535, inlinedAt: !542)
!797 = !DILocalVariable(name: "ptr", arg: 1, scope: !798, file: !409, line: 200, type: !446)
!798 = !DILexicalBlockFile(scope: !799, file: !409, discriminator: 0)
!799 = distinct !DISubprogram(name: "runtime<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h9957f8a390e7e0d2E", scope: !477, file: !374, line: 2507, type: !800, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !318, retainedNodes: !802)
!800 = !DISubroutineType(types: !801)
!801 = !{null, !446}
!802 = !{!797}
!803 = !DILocation(line: 200, column: 13, scope: !798, inlinedAt: !804)
!804 = !DILocation(line: 2519, column: 13, scope: !805, inlinedAt: !796)
!805 = !DILexicalBlockFile(scope: !790, file: !374, discriminator: 0)
!806 = !DILocalVariable(name: "self", arg: 1, scope: !807, file: !457, line: 34, type: !446)
!807 = distinct !DISubprogram(name: "is_null<[u8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h80a504d2cae119dbE", scope: !487, file: !457, line: 34, type: !808, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !318, retainedNodes: !810)
!808 = !DISubroutineType(types: !809)
!809 = !{!392, !446}
!810 = !{!806}
!811 = !DILocation(line: 34, column: 26, scope: !807, inlinedAt: !812)
!812 = !DILocation(line: 200, column: 138, scope: !798, inlinedAt: !804)
!813 = !DILocation(line: 201, column: 13, scope: !790, inlinedAt: !796)
!814 = !DILocation(line: 178, column: 18, scope: !497)
!815 = !DILocation(line: 178, column: 72, scope: !497)
!816 = !DILocation(line: 181, column: 34, scope: !506)
!817 = !DILocation(line: 186, column: 6, scope: !497)
!818 = !DILocation(line: 181, column: 79, scope: !506)
!819 = !DILocation(line: 92, column: 21, scope: !569, inlinedAt: !574)
!820 = !DILocalVariable(name: "self", scope: !821, file: !352, line: 128, type: !690, align: 8)
!821 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hc062806a4310d972E", scope: !298, file: !352, line: 128, type: !685, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !688, retainedNodes: !822)
!822 = !{!820}
!823 = !DILocation(line: 128, column: 23, scope: !821, inlinedAt: !824)
!824 = !DILocation(line: 98, column: 29, scope: !569, inlinedAt: !574)
!825 = !DILocalVariable(name: "self", scope: !826, file: !352, line: 139, type: !690, align: 8)
!826 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17hd8a0e57833a698daE", scope: !298, file: !352, line: 139, type: !685, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !703, retainedNodes: !827)
!827 = !{!825}
!828 = !DILocation(line: 139, column: 24, scope: !826, inlinedAt: !829)
!829 = !DILocation(line: 98, column: 44, scope: !569, inlinedAt: !574)
!830 = !DILocalVariable(name: "self", arg: 1, scope: !831, file: !364, line: 95, type: !304)
!831 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h21ffc90659680eb0E", scope: !304, file: !364, line: 95, type: !741, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !743, retainedNodes: !832)
!832 = !{!830}
!833 = !DILocation(line: 95, column: 27, scope: !831, inlinedAt: !834)
!834 = !DILocation(line: 140, column: 20, scope: !826, inlinedAt: !829)
!835 = !DILocation(line: 1543, column: 9, scope: !563, inlinedAt: !568)
!836 = !DILocation(line: 96, column: 9, scope: !831, inlinedAt: !834)
!837 = !DILocation(line: 98, column: 9, scope: !569, inlinedAt: !574)
!838 = !DILocation(line: 181, column: 31, scope: !506)
!839 = !DILocation(line: 181, column: 56, scope: !506)
!840 = !DILocalVariable(name: "layout", scope: !841, file: !287, line: 169, type: !298, align: 8)
!841 = distinct !DISubprogram(name: "alloc_zeroed", linkageName: "_ZN5alloc5alloc12alloc_zeroed17h4c34ae6821b464c4E", scope: !288, file: !287, line: 169, type: !570, scopeLine: 169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !842)
!842 = !{!840}
!843 = !DILocation(line: 169, column: 28, scope: !841, inlinedAt: !844)
!844 = !DILocation(line: 181, column: 43, scope: !506)
!845 = !DILocalVariable(name: "self", scope: !846, file: !352, line: 128, type: !690, align: 8)
!846 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hc062806a4310d972E", scope: !298, file: !352, line: 128, type: !685, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !688, retainedNodes: !847)
!847 = !{!845}
!848 = !DILocation(line: 128, column: 23, scope: !846, inlinedAt: !849)
!849 = !DILocation(line: 170, column: 41, scope: !841, inlinedAt: !844)
!850 = !DILocalVariable(name: "self", scope: !851, file: !352, line: 139, type: !690, align: 8)
!851 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17hd8a0e57833a698daE", scope: !298, file: !352, line: 139, type: !685, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !703, retainedNodes: !852)
!852 = !{!850}
!853 = !DILocation(line: 139, column: 24, scope: !851, inlinedAt: !854)
!854 = !DILocation(line: 170, column: 56, scope: !841, inlinedAt: !844)
!855 = !DILocalVariable(name: "self", arg: 1, scope: !856, file: !364, line: 95, type: !304)
!856 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h21ffc90659680eb0E", scope: !304, file: !364, line: 95, type: !741, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !743, retainedNodes: !857)
!857 = !{!855}
!858 = !DILocation(line: 95, column: 27, scope: !856, inlinedAt: !859)
!859 = !DILocation(line: 140, column: 20, scope: !851, inlinedAt: !854)
!860 = !DILocation(line: 96, column: 9, scope: !856, inlinedAt: !859)
!861 = !DILocation(line: 170, column: 14, scope: !841, inlinedAt: !844)
!862 = !DILocation(line: 182, column: 40, scope: !508)
!863 = !DILocalVariable(name: "ptr", arg: 1, scope: !864, file: !409, line: 222, type: !292)
!864 = distinct !DISubprogram(name: "new<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$3new17h239711f396bc8712E", scope: !410, file: !409, line: 222, type: !865, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !318, declaration: !867, retainedNodes: !868)
!865 = !DISubroutineType(types: !866)
!866 = !{!578, !292}
!867 = !DISubprogram(name: "new<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$3new17h239711f396bc8712E", scope: !410, file: !409, line: 222, type: !865, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !318)
!868 = !{!863}
!869 = !DILocation(line: 222, column: 22, scope: !864, inlinedAt: !644)
!870 = !DILocalVariable(name: "self", arg: 1, scope: !871, file: !457, line: 34, type: !292)
!871 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h22ee98b0de93afc5E", scope: !487, file: !457, line: 34, type: !488, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !318, retainedNodes: !872)
!872 = !{!870}
!873 = !DILocation(line: 34, column: 26, scope: !871, inlinedAt: !874)
!874 = !DILocation(line: 223, column: 17, scope: !864, inlinedAt: !644)
!875 = !DILocalVariable(name: "ptr", arg: 1, scope: !876, file: !457, line: 36, type: !292)
!876 = distinct !DISubprogram(name: "runtime_impl", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null12runtime_impl17hcf37834fdf6d45bbE", scope: !877, file: !457, line: 36, type: !488, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !878)
!877 = !DINamespace(name: "is_null", scope: !487)
!878 = !{!875}
!879 = !DILocation(line: 36, column: 25, scope: !876, inlinedAt: !880)
!880 = !DILocation(line: 51, column: 18, scope: !871, inlinedAt: !874)
!881 = !DILocalVariable(name: "self", arg: 1, scope: !882, file: !457, line: 210, type: !292)
!882 = distinct !DISubprogram(name: "addr<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4addr17h2d3da9a0f6d0d6d7E", scope: !487, file: !457, line: 210, type: !883, scopeLine: 210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !318, retainedNodes: !885)
!883 = !DISubroutineType(types: !884)
!884 = !{!9, !292}
!885 = !{!881}
!886 = !DILocation(line: 210, column: 17, scope: !882, inlinedAt: !887)
!887 = !DILocation(line: 37, column: 17, scope: !876, inlinedAt: !880)
!888 = !DILocalVariable(name: "self", arg: 1, scope: !889, file: !457, line: 58, type: !292)
!889 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h10038855c7908ce3E", scope: !487, file: !457, line: 58, type: !778, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !781, retainedNodes: !890)
!890 = !{!888}
!891 = !DILocation(line: 58, column: 26, scope: !889, inlinedAt: !892)
!892 = !DILocation(line: 214, column: 38, scope: !882, inlinedAt: !887)
!893 = !DILocalVariable(name: "ptr", arg: 1, scope: !894, file: !409, line: 197, type: !292)
!894 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h5a4430908161e6d0E", scope: !410, file: !409, line: 197, type: !468, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !318, declaration: !470, retainedNodes: !895)
!895 = !{!893}
!896 = !DILocation(line: 197, column: 39, scope: !894, inlinedAt: !897)
!897 = !DILocation(line: 225, column: 27, scope: !864, inlinedAt: !644)
!898 = !DILocalVariable(name: "ptr", arg: 1, scope: !899, file: !409, line: 200, type: !292)
!899 = !DILexicalBlockFile(scope: !900, file: !409, discriminator: 0)
!900 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h247830fecf8e37b1E", scope: !477, file: !374, line: 2507, type: !479, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !318, retainedNodes: !901)
!901 = !{!898}
!902 = !DILocation(line: 200, column: 13, scope: !899, inlinedAt: !903)
!903 = !DILocation(line: 2519, column: 13, scope: !904, inlinedAt: !897)
!904 = !DILexicalBlockFile(scope: !894, file: !374, discriminator: 0)
!905 = !DILocalVariable(name: "self", arg: 1, scope: !906, file: !457, line: 34, type: !292)
!906 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h22ee98b0de93afc5E", scope: !487, file: !457, line: 34, type: !488, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !318, retainedNodes: !907)
!907 = !{!905}
!908 = !DILocation(line: 34, column: 26, scope: !906, inlinedAt: !909)
!909 = !DILocation(line: 200, column: 138, scope: !899, inlinedAt: !903)
!910 = !DILocation(line: 214, column: 18, scope: !882, inlinedAt: !887)
!911 = !DILocation(line: 37, column: 13, scope: !876, inlinedAt: !880)
!912 = !DILocation(line: 223, column: 12, scope: !864, inlinedAt: !644)
!913 = !DILocation(line: 227, column: 13, scope: !864, inlinedAt: !644)
!914 = !DILocation(line: 223, column: 9, scope: !864, inlinedAt: !644)
!915 = !DILocation(line: 201, column: 13, scope: !894, inlinedAt: !897)
!916 = !DILocation(line: 225, column: 13, scope: !864, inlinedAt: !644)
!917 = !DILocation(line: 1208, column: 15, scope: !576, inlinedAt: !614)
!918 = !DILocation(line: 1208, column: 9, scope: !576, inlinedAt: !614)
!919 = !DILocation(line: 1210, column: 21, scope: !576, inlinedAt: !614)
!920 = !DILocation(line: 1210, column: 28, scope: !576, inlinedAt: !614)
!921 = !DILocation(line: 1209, column: 18, scope: !576, inlinedAt: !614)
!922 = !DILocation(line: 1209, column: 18, scope: !612, inlinedAt: !614)
!923 = !DILocation(line: 1209, column: 24, scope: !612, inlinedAt: !614)
!924 = !DILocation(line: 1209, column: 28, scope: !576, inlinedAt: !614)
!925 = !DILocation(line: 1948, column: 15, scope: !618, inlinedAt: !644)
!926 = !DILocation(line: 1948, column: 9, scope: !618, inlinedAt: !644)
!927 = !DILocation(line: 1949, column: 16, scope: !618, inlinedAt: !644)
!928 = !DILocation(line: 1949, column: 16, scope: !642, inlinedAt: !644)
!929 = !DILocation(line: 1949, column: 22, scope: !642, inlinedAt: !644)
!930 = !DILocation(line: 1949, column: 45, scope: !618, inlinedAt: !644)
!931 = !DILocation(line: 1950, column: 23, scope: !616, inlinedAt: !644)
!932 = !DILocation(line: 1950, column: 48, scope: !618, inlinedAt: !644)
!933 = !DILocation(line: 182, column: 21, scope: !510)
!934 = !DILocation(line: 182, column: 27, scope: !532)
!935 = !DILocation(line: 517, column: 39, scope: !720, inlinedAt: !724)
!936 = !DILocalVariable(name: "self", arg: 1, scope: !937, file: !409, line: 325, type: !410)
!937 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hbd1e41902185473bE", scope: !410, file: !409, line: 325, type: !413, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !318, declaration: !415, retainedNodes: !938)
!938 = !{!936}
!939 = !DILocation(line: 325, column: 25, scope: !937, inlinedAt: !940)
!940 = !DILocation(line: 519, column: 75, scope: !720, inlinedAt: !724)
!941 = !DILocation(line: 326, column: 9, scope: !937, inlinedAt: !940)
!942 = !DILocation(line: 773, column: 42, scope: !726, inlinedAt: !730)
!943 = !DILocalVariable(name: "self", arg: 1, scope: !944, file: !457, line: 58, type: !292)
!944 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h10038855c7908ce3E", scope: !487, file: !457, line: 58, type: !778, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !781, retainedNodes: !945)
!945 = !{!943}
!946 = !DILocation(line: 58, column: 26, scope: !944, inlinedAt: !947)
!947 = !DILocation(line: 774, column: 29, scope: !726, inlinedAt: !730)
!948 = !DILocation(line: 59, column: 9, scope: !944, inlinedAt: !947)
!949 = !DILocation(line: 129, column: 5, scope: !732, inlinedAt: !736)
!950 = !DILocation(line: 135, column: 36, scope: !732, inlinedAt: !736)
!951 = !DILocation(line: 135, column: 14, scope: !732, inlinedAt: !736)
!952 = !DILocalVariable(name: "ptr", arg: 1, scope: !953, file: !409, line: 197, type: !446)
!953 = distinct !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h0a87097cc6a7c123E", scope: !309, file: !409, line: 197, type: !791, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !318, declaration: !793, retainedNodes: !954)
!954 = !{!952}
!955 = !DILocation(line: 197, column: 39, scope: !953, inlinedAt: !956)
!956 = !DILocation(line: 519, column: 18, scope: !720, inlinedAt: !724)
!957 = !DILocalVariable(name: "ptr", arg: 1, scope: !958, file: !409, line: 200, type: !446)
!958 = !DILexicalBlockFile(scope: !959, file: !409, discriminator: 0)
!959 = distinct !DISubprogram(name: "runtime<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h9957f8a390e7e0d2E", scope: !477, file: !374, line: 2507, type: !800, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !318, retainedNodes: !960)
!960 = !{!957}
!961 = !DILocation(line: 200, column: 13, scope: !958, inlinedAt: !962)
!962 = !DILocation(line: 2519, column: 13, scope: !963, inlinedAt: !956)
!963 = !DILexicalBlockFile(scope: !953, file: !374, discriminator: 0)
!964 = !DILocalVariable(name: "self", arg: 1, scope: !965, file: !457, line: 34, type: !446)
!965 = distinct !DISubprogram(name: "is_null<[u8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h80a504d2cae119dbE", scope: !487, file: !457, line: 34, type: !808, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !318, retainedNodes: !966)
!966 = !{!964}
!967 = !DILocation(line: 34, column: 26, scope: !965, inlinedAt: !968)
!968 = !DILocation(line: 200, column: 138, scope: !958, inlinedAt: !962)
!969 = !DILocation(line: 201, column: 13, scope: !953, inlinedAt: !956)
!970 = !DILocation(line: 183, column: 17, scope: !510)
!971 = !DILocation(line: 184, column: 13, scope: !497)
!972 = !DILocation(line: 1961, column: 23, scope: !664, inlinedAt: !668)
!973 = distinct !DISubprogram(name: "from_raw<[u8; 8]>", linkageName: "_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17hbfc353402e2b6842E", scope: !975, file: !974, line: 950, type: !977, scopeLine: 950, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !982, retainedNodes: !980)
!974 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/boxed.rs", directory: "", checksumkind: CSK_MD5, checksum: "220b829ed773aa995e7e1275cc5f1b0b")
!975 = !DINamespace(name: "{impl#6}", scope: !976)
!976 = !DINamespace(name: "boxed", scope: !289)
!977 = !DISubroutineType(types: !978)
!978 = !{!210, !979}
!979 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut [u8; 8]", baseType: !211, size: 64, align: 64, dwarfAddressSpace: 0)
!980 = !{!981}
!981 = !DILocalVariable(name: "raw", arg: 1, scope: !973, file: !974, line: 950, type: !979)
!982 = !{!983}
!983 = !DITemplateTypeParameter(name: "T", type: !211)
!984 = !DILocalVariable(name: "alloc", scope: !985, file: !974, line: 1006, type: !344, align: 1)
!985 = distinct !DISubprogram(name: "from_raw_in<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$11from_raw_in17hd6e01b143aa3fc43E", scope: !986, file: !974, line: 1006, type: !987, scopeLine: 1006, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !991, retainedNodes: !989)
!986 = !DINamespace(name: "{impl#7}", scope: !976)
!987 = !DISubroutineType(types: !988)
!988 = !{!210, !979, !344}
!989 = !{!990, !984}
!990 = !DILocalVariable(name: "raw", arg: 1, scope: !985, file: !974, line: 1006, type: !979)
!991 = !{!983, !992}
!992 = !DITemplateTypeParameter(name: "A", type: !344)
!993 = !DILocation(line: 1006, column: 50, scope: !985, inlinedAt: !994)
!994 = !DILocation(line: 951, column: 18, scope: !973)
!995 = !DILocation(line: 950, column: 28, scope: !973)
!996 = !DILocation(line: 1006, column: 37, scope: !985, inlinedAt: !994)
!997 = !DILocalVariable(name: "ptr", arg: 1, scope: !998, file: !999, line: 88, type: !979)
!998 = distinct !DISubprogram(name: "new_unchecked<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h87c73b2734ef3008E", scope: !1000, file: !999, line: 88, type: !1011, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !982, declaration: !1013, retainedNodes: !1014)
!999 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/unique.rs", directory: "", checksumkind: CSK_MD5, checksum: "b03d94b280bcfecff8d78a47d618956e")
!1000 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<[u8; 8]>", scope: !1001, file: !2, size: 64, align: 64, elements: !1002, templateParams: !982, identifier: "57079f3cbe2d0cffdd47add65000cb93")
!1001 = !DINamespace(name: "unique", scope: !42)
!1002 = !{!1003, !1008}
!1003 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !1000, file: !2, baseType: !1004, size: 64, align: 64)
!1004 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<[u8; 8]>", scope: !310, file: !2, size: 64, align: 64, elements: !1005, templateParams: !982, identifier: "3f920d05121492355591a16a79cc340")
!1005 = !{!1006}
!1006 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !1004, file: !2, baseType: !1007, size: 64, align: 64)
!1007 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const [u8; 8]", baseType: !211, size: 64, align: 64, dwarfAddressSpace: 0)
!1008 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !1000, file: !2, baseType: !1009, align: 8)
!1009 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<[u8; 8]>", scope: !1010, file: !2, align: 8, elements: !23, templateParams: !982, identifier: "7fbfa8022441f38939d49c57281d5aa3")
!1010 = !DINamespace(name: "marker", scope: !35)
!1011 = !DISubroutineType(types: !1012)
!1012 = !{!1000, !979}
!1013 = !DISubprogram(name: "new_unchecked<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h87c73b2734ef3008E", scope: !1000, file: !999, line: 88, type: !1011, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !982)
!1014 = !{!997}
!1015 = !DILocation(line: 88, column: 39, scope: !998, inlinedAt: !1016)
!1016 = !DILocation(line: 1007, column: 22, scope: !985, inlinedAt: !994)
!1017 = !DILocalVariable(name: "ptr", arg: 1, scope: !1018, file: !409, line: 197, type: !979)
!1018 = distinct !DISubprogram(name: "new_unchecked<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h16d1682f42f72374E", scope: !1004, file: !409, line: 197, type: !1019, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !982, declaration: !1021, retainedNodes: !1022)
!1019 = !DISubroutineType(types: !1020)
!1020 = !{!1004, !979}
!1021 = !DISubprogram(name: "new_unchecked<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h16d1682f42f72374E", scope: !1004, file: !409, line: 197, type: !1019, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !982)
!1022 = !{!1017}
!1023 = !DILocation(line: 197, column: 39, scope: !1018, inlinedAt: !1024)
!1024 = !DILocation(line: 90, column: 36, scope: !998, inlinedAt: !1016)
!1025 = !DILocalVariable(name: "ptr", arg: 1, scope: !1026, file: !409, line: 200, type: !979)
!1026 = !DILexicalBlockFile(scope: !1027, file: !409, discriminator: 0)
!1027 = distinct !DISubprogram(name: "runtime<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17hfccbbd307c37dfe3E", scope: !477, file: !374, line: 2507, type: !1028, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !982, retainedNodes: !1030)
!1028 = !DISubroutineType(types: !1029)
!1029 = !{null, !979}
!1030 = !{!1025}
!1031 = !DILocation(line: 200, column: 13, scope: !1026, inlinedAt: !1032)
!1032 = !DILocation(line: 2519, column: 13, scope: !1033, inlinedAt: !1024)
!1033 = !DILexicalBlockFile(scope: !1018, file: !374, discriminator: 0)
!1034 = !DILocalVariable(name: "self", arg: 1, scope: !1035, file: !457, line: 34, type: !979)
!1035 = distinct !DISubprogram(name: "is_null<[u8; 8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h70a00a0154b07b2eE", scope: !487, file: !457, line: 34, type: !1036, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !982, retainedNodes: !1038)
!1036 = !DISubroutineType(types: !1037)
!1037 = !{!392, !979}
!1038 = !{!1034}
!1039 = !DILocation(line: 34, column: 26, scope: !1035, inlinedAt: !1040)
!1040 = !DILocation(line: 200, column: 138, scope: !1026, inlinedAt: !1032)
!1041 = !DILocation(line: 201, column: 13, scope: !1018, inlinedAt: !1024)
!1042 = !DILocation(line: 90, column: 18, scope: !998, inlinedAt: !1016)
!1043 = !DILocation(line: 1007, column: 9, scope: !985, inlinedAt: !994)
!1044 = !DILocation(line: 952, column: 6, scope: !973)
!1045 = !{i64 1}
!1046 = distinct !DISubprogram(name: "into_raw<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17hd910fc57eb97a0dbE", scope: !986, file: !974, line: 1051, type: !1047, scopeLine: 1051, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !991, retainedNodes: !1049)
!1047 = !DISubroutineType(types: !1048)
!1048 = !{!979, !210}
!1049 = !{!1050}
!1050 = !DILocalVariable(name: "b", arg: 1, scope: !1046, file: !974, line: 1051, type: !210)
!1051 = !DILocation(line: 1051, column: 21, scope: !1046)
!1052 = !DILocalVariable(name: "b", arg: 1, scope: !1053, file: !974, line: 1103, type: !210)
!1053 = distinct !DISubprogram(name: "into_raw_with_allocator<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$23into_raw_with_allocator17hd8f1443103eab473E", scope: !986, file: !974, line: 1103, type: !1054, scopeLine: 1103, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !991, retainedNodes: !1060)
!1054 = !DISubroutineType(types: !1055)
!1055 = !{!1056, !210}
!1056 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(*mut [u8; 8], alloc::alloc::Global)", file: !2, size: 64, align: 64, elements: !1057, templateParams: !23, identifier: "8261421c82ce2ad47773787c50fec89")
!1057 = !{!1058, !1059}
!1058 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !1056, file: !2, baseType: !979, size: 64, align: 64)
!1059 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !1056, file: !2, baseType: !344, align: 8, offset: 64)
!1060 = !{!1052, !1061, !1063}
!1061 = !DILocalVariable(name: "leaked", scope: !1062, file: !974, line: 1104, type: !1000, align: 8)
!1062 = distinct !DILexicalBlock(scope: !1053, file: !974, line: 1104, column: 9)
!1063 = !DILocalVariable(name: "alloc", scope: !1062, file: !974, line: 1104, type: !344, align: 1)
!1064 = !DILocation(line: 1103, column: 36, scope: !1053, inlinedAt: !1065)
!1065 = !DILocation(line: 1052, column: 9, scope: !1046)
!1066 = !DILocalVariable(name: "b", arg: 1, scope: !1067, file: !974, line: 1115, type: !210)
!1067 = distinct !DISubprogram(name: "into_unique<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$11into_unique17h138291b1f965ed39E", scope: !986, file: !974, line: 1115, type: !1068, scopeLine: 1115, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !991, retainedNodes: !1074)
!1068 = !DISubroutineType(types: !1069)
!1069 = !{!1070, !210}
!1070 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(core::ptr::unique::Unique<[u8; 8]>, alloc::alloc::Global)", file: !2, size: 64, align: 64, elements: !1071, templateParams: !23, identifier: "46594eee029b2bbaca745fac456633f4")
!1071 = !{!1072, !1073}
!1072 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !1070, file: !2, baseType: !1000, size: 64, align: 64)
!1073 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !1070, file: !2, baseType: !344, align: 8, offset: 64)
!1074 = !{!1066, !1075}
!1075 = !DILocalVariable(name: "alloc", scope: !1076, file: !974, line: 1121, type: !344, align: 1)
!1076 = distinct !DILexicalBlock(scope: !1067, file: !974, line: 1121, column: 9)
!1077 = !DILocation(line: 1115, column: 24, scope: !1067, inlinedAt: !1078)
!1078 = !DILocation(line: 1104, column: 31, scope: !1053, inlinedAt: !1065)
!1079 = !DILocalVariable(name: "src", scope: !1080, file: !251, line: 1146, type: !1087, align: 8)
!1080 = distinct !DISubprogram(name: "read<alloc::alloc::Global>", linkageName: "_ZN4core3ptr4read17h3eff6dddafa3928dE", scope: !42, file: !251, line: 1146, type: !1081, scopeLine: 1146, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1085, retainedNodes: !1084)
!1081 = !DISubroutineType(types: !1082)
!1082 = !{null, !1083}
!1083 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const alloc::alloc::Global", baseType: !344, size: 64, align: 64, dwarfAddressSpace: 0)
!1084 = !{!1079}
!1085 = !{!1086}
!1086 = !DITemplateTypeParameter(name: "T", type: !344)
!1087 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::alloc::Global", baseType: !344, size: 64, align: 64, dwarfAddressSpace: 0)
!1088 = !DILocation(line: 1146, column: 29, scope: !1080, inlinedAt: !1089)
!1089 = !DILocation(line: 1121, column: 30, scope: !1067, inlinedAt: !1078)
!1090 = !DILocalVariable(name: "b", arg: 1, scope: !1091, file: !974, line: 1174, type: !210)
!1091 = distinct !DISubprogram(name: "leak<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$4leak17h8d0ec9761054811eE", scope: !986, file: !974, line: 1174, type: !1092, scopeLine: 1174, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !991, retainedNodes: !1095)
!1092 = !DISubroutineType(types: !1093)
!1093 = !{!1094, !210}
!1094 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut [u8; 8]", baseType: !211, size: 64, align: 64, dwarfAddressSpace: 0)
!1095 = !{!1090}
!1096 = !DILocation(line: 1174, column: 21, scope: !1091, inlinedAt: !1097)
!1097 = !DILocation(line: 1122, column: 23, scope: !1076, inlinedAt: !1078)
!1098 = !DILocalVariable(name: "value", arg: 1, scope: !1099, file: !1100, line: 70, type: !210)
!1099 = distinct !DISubprogram(name: "new<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17h318186ca85b13a7dE", scope: !1101, file: !1100, line: 70, type: !1105, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !216, declaration: !1107, retainedNodes: !1108)
!1100 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/manually_drop.rs", directory: "", checksumkind: CSK_MD5, checksum: "757172e61d55c773a9468e6d26f74706")
!1101 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ManuallyDrop<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", scope: !1102, file: !2, size: 64, align: 64, elements: !1103, templateParams: !216, identifier: "2075b9cdf4705a4fcfe3f07d2718950f")
!1102 = !DINamespace(name: "manually_drop", scope: !207)
!1103 = !{!1104}
!1104 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !1101, file: !2, baseType: !210, size: 64, align: 64)
!1105 = !DISubroutineType(types: !1106)
!1106 = !{!1101, !210}
!1107 = !DISubprogram(name: "new<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17h318186ca85b13a7dE", scope: !1101, file: !1100, line: 70, type: !1105, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !216)
!1108 = !{!1098}
!1109 = !DILocation(line: 70, column: 22, scope: !1099, inlinedAt: !1110)
!1110 = !DILocation(line: 1178, column: 24, scope: !1091, inlinedAt: !1097)
!1111 = !DILocation(line: 1104, column: 22, scope: !1062, inlinedAt: !1065)
!1112 = !DILocation(line: 1121, column: 13, scope: !1076, inlinedAt: !1078)
!1113 = !DILocalVariable(name: "self", arg: 1, scope: !1114, file: !1100, line: 152, type: !1121)
!1114 = distinct !DISubprogram(name: "deref<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN91_$LT$core..mem..manually_drop..ManuallyDrop$LT$T$GT$$u20$as$u20$core..ops..deref..Deref$GT$5deref17h54753752e386700cE", scope: !1115, file: !1100, line: 152, type: !1116, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !216, retainedNodes: !1120)
!1115 = !DINamespace(name: "{impl#2}", scope: !1102)
!1116 = !DISubroutineType(types: !1117)
!1117 = !{!1118, !1119}
!1118 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::boxed::Box<[u8; 8], alloc::alloc::Global>", baseType: !210, size: 64, align: 64, dwarfAddressSpace: 0)
!1119 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", baseType: !1101, size: 64, align: 64, dwarfAddressSpace: 0)
!1120 = !{!1113}
!1121 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", baseType: !1101, size: 64, align: 64, dwarfAddressSpace: 0)
!1122 = !DILocation(line: 152, column: 14, scope: !1114, inlinedAt: !1110)
!1123 = !DILocalVariable(name: "self", scope: !1124, file: !999, line: 106, type: !1000, align: 8)
!1124 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h69f5ed4bdff7f596E", scope: !1000, file: !999, line: 106, type: !1125, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !982, declaration: !1127, retainedNodes: !1128)
!1125 = !DISubroutineType(types: !1126)
!1126 = !{!979, !1000}
!1127 = !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h69f5ed4bdff7f596E", scope: !1000, file: !999, line: 106, type: !1125, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !982)
!1128 = !{!1123}
!1129 = !DILocation(line: 106, column: 25, scope: !1124, inlinedAt: !1130)
!1130 = !DILocation(line: 1178, column: 52, scope: !1091, inlinedAt: !1097)
!1131 = !DILocation(line: 1104, column: 14, scope: !1062, inlinedAt: !1065)
!1132 = !DILocalVariable(name: "pointer", arg: 1, scope: !1133, file: !999, line: 194, type: !1004)
!1133 = distinct !DISubprogram(name: "from<[u8; 8]>", linkageName: "_ZN119_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..non_null..NonNull$LT$T$GT$$GT$$GT$4from17h565b4fd1233987b3E", scope: !1134, file: !999, line: 194, type: !1135, scopeLine: 194, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !982, retainedNodes: !1137)
!1134 = !DINamespace(name: "{impl#11}", scope: !1001)
!1135 = !DISubroutineType(types: !1136)
!1136 = !{!1000, !1004}
!1137 = !{!1132}
!1138 = !DILocation(line: 194, column: 13, scope: !1133, inlinedAt: !1139)
!1139 = !DILocation(line: 184, column: 9, scope: !1140, inlinedAt: !1146)
!1140 = distinct !DISubprogram(name: "from<[u8; 8]>", linkageName: "_ZN95_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17h3ca3819ec7e6f816E", scope: !1141, file: !999, line: 183, type: !1142, scopeLine: 183, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !982, retainedNodes: !1144)
!1141 = !DINamespace(name: "{impl#10}", scope: !1001)
!1142 = !DISubroutineType(types: !1143)
!1143 = !{!1000, !1094}
!1144 = !{!1145}
!1145 = !DILocalVariable(name: "reference", arg: 1, scope: !1140, file: !999, line: 183, type: !979)
!1146 = !DILocation(line: 1122, column: 10, scope: !1076, inlinedAt: !1078)
!1147 = !DILocalVariable(name: "self", scope: !1148, file: !999, line: 106, type: !1000, align: 8)
!1148 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h69f5ed4bdff7f596E", scope: !1000, file: !999, line: 106, type: !1125, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !982, declaration: !1127, retainedNodes: !1149)
!1149 = !{!1147}
!1150 = !DILocation(line: 106, column: 25, scope: !1148, inlinedAt: !1151)
!1151 = !DILocation(line: 1105, column: 17, scope: !1062, inlinedAt: !1065)
!1152 = !DILocalVariable(name: "self", arg: 1, scope: !1153, file: !409, line: 325, type: !1004)
!1153 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17haeed2ad28b2a4ffbE", scope: !1004, file: !409, line: 325, type: !1154, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !982, declaration: !1156, retainedNodes: !1157)
!1154 = !DISubroutineType(types: !1155)
!1155 = !{!979, !1004}
!1156 = !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17haeed2ad28b2a4ffbE", scope: !1004, file: !409, line: 325, type: !1154, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !982)
!1157 = !{!1152}
!1158 = !DILocation(line: 325, column: 25, scope: !1153, inlinedAt: !1159)
!1159 = !DILocation(line: 107, column: 22, scope: !1148, inlinedAt: !1151)
!1160 = !DILocation(line: 71, column: 9, scope: !1099, inlinedAt: !1110)
!1161 = !DILocalVariable(name: "self", arg: 1, scope: !1162, file: !409, line: 325, type: !1004)
!1162 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17haeed2ad28b2a4ffbE", scope: !1004, file: !409, line: 325, type: !1154, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !982, declaration: !1156, retainedNodes: !1163)
!1163 = !{!1161}
!1164 = !DILocation(line: 325, column: 25, scope: !1162, inlinedAt: !1165)
!1165 = !DILocation(line: 107, column: 22, scope: !1124, inlinedAt: !1130)
!1166 = !DILocation(line: 326, column: 9, scope: !1162, inlinedAt: !1165)
!1167 = !DILocation(line: 183, column: 13, scope: !1140, inlinedAt: !1146)
!1168 = !DILocalVariable(name: "reference", arg: 1, scope: !1169, file: !409, line: 809, type: !979)
!1169 = distinct !DISubprogram(name: "from<[u8; 8]>", linkageName: "_ZN98_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17h7bec31e64813b0adE", scope: !1170, file: !409, line: 809, type: !1171, scopeLine: 809, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !982, retainedNodes: !1173)
!1170 = !DINamespace(name: "{impl#17}", scope: !310)
!1171 = !DISubroutineType(types: !1172)
!1172 = !{!1004, !1094}
!1173 = !{!1168}
!1174 = !DILocation(line: 809, column: 13, scope: !1169, inlinedAt: !1175)
!1175 = !DILocation(line: 184, column: 20, scope: !1140, inlinedAt: !1146)
!1176 = !DILocation(line: 811, column: 18, scope: !1169, inlinedAt: !1175)
!1177 = !DILocation(line: 326, column: 9, scope: !1153, inlinedAt: !1159)
!1178 = !DILocation(line: 1105, column: 9, scope: !1062, inlinedAt: !1065)
!1179 = !DILocation(line: 1053, column: 6, scope: !1046)
!1180 = distinct !DISubprogram(name: "deallocate", linkageName: "_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h2d880b1657129b70E", scope: !322, file: !287, line: 250, type: !1181, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1183)
!1181 = !DISubroutineType(types: !1182)
!1182 = !{null, !343, !410, !298}
!1183 = !{!1184, !1185, !1186}
!1184 = !DILocalVariable(name: "self", arg: 1, scope: !1180, file: !287, line: 250, type: !343)
!1185 = !DILocalVariable(name: "ptr", arg: 2, scope: !1180, file: !287, line: 250, type: !410)
!1186 = !DILocalVariable(name: "layout", arg: 3, scope: !1180, file: !287, line: 250, type: !298)
!1187 = !DILocation(line: 250, column: 26, scope: !1180)
!1188 = !DILocation(line: 250, column: 33, scope: !1180)
!1189 = !DILocalVariable(name: "self", arg: 1, scope: !1190, file: !409, line: 325, type: !410)
!1190 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hbd1e41902185473bE", scope: !410, file: !409, line: 325, type: !413, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !318, declaration: !415, retainedNodes: !1191)
!1191 = !{!1189}
!1192 = !DILocation(line: 325, column: 25, scope: !1190, inlinedAt: !1193)
!1193 = !DILocation(line: 254, column: 34, scope: !1180)
!1194 = !DILocation(line: 250, column: 51, scope: !1180)
!1195 = !DILocalVariable(name: "self", arg: 1, scope: !1196, file: !352, line: 128, type: !690)
!1196 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hc062806a4310d972E", scope: !298, file: !352, line: 128, type: !685, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !688, retainedNodes: !1197)
!1197 = !{!1195}
!1198 = !DILocation(line: 128, column: 23, scope: !1196, inlinedAt: !1199)
!1199 = !DILocation(line: 251, column: 19, scope: !1180)
!1200 = !DILocation(line: 251, column: 12, scope: !1180)
!1201 = !DILocation(line: 251, column: 9, scope: !1180)
!1202 = !DILocation(line: 326, column: 9, scope: !1190, inlinedAt: !1193)
!1203 = !DILocalVariable(name: "ptr", arg: 1, scope: !1204, file: !287, line: 116, type: !292)
!1204 = distinct !DISubprogram(name: "dealloc", linkageName: "_ZN5alloc5alloc7dealloc17h10797178a37778ddE", scope: !288, file: !287, line: 116, type: !1205, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1207)
!1205 = !DISubroutineType(types: !1206)
!1206 = !{null, !292, !298}
!1207 = !{!1203, !1208}
!1208 = !DILocalVariable(name: "layout", scope: !1204, file: !287, line: 116, type: !298, align: 8)
!1209 = !DILocation(line: 116, column: 23, scope: !1204, inlinedAt: !1210)
!1210 = !DILocation(line: 254, column: 22, scope: !1180)
!1211 = !DILocation(line: 254, column: 44, scope: !1180)
!1212 = !DILocation(line: 116, column: 37, scope: !1204, inlinedAt: !1210)
!1213 = !DILocalVariable(name: "self", scope: !1214, file: !352, line: 128, type: !690, align: 8)
!1214 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hc062806a4310d972E", scope: !298, file: !352, line: 128, type: !685, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !688, retainedNodes: !1215)
!1215 = !{!1213}
!1216 = !DILocation(line: 128, column: 23, scope: !1214, inlinedAt: !1217)
!1217 = !DILocation(line: 117, column: 41, scope: !1204, inlinedAt: !1210)
!1218 = !DILocalVariable(name: "self", scope: !1219, file: !352, line: 139, type: !690, align: 8)
!1219 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17hd8a0e57833a698daE", scope: !298, file: !352, line: 139, type: !685, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !703, retainedNodes: !1220)
!1220 = !{!1218}
!1221 = !DILocation(line: 139, column: 24, scope: !1219, inlinedAt: !1222)
!1222 = !DILocation(line: 117, column: 56, scope: !1204, inlinedAt: !1210)
!1223 = !DILocalVariable(name: "self", arg: 1, scope: !1224, file: !364, line: 95, type: !304)
!1224 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h21ffc90659680eb0E", scope: !304, file: !364, line: 95, type: !741, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !743, retainedNodes: !1225)
!1225 = !{!1223}
!1226 = !DILocation(line: 95, column: 27, scope: !1224, inlinedAt: !1227)
!1227 = !DILocation(line: 140, column: 20, scope: !1219, inlinedAt: !1222)
!1228 = !DILocation(line: 96, column: 9, scope: !1224, inlinedAt: !1227)
!1229 = !DILocation(line: 117, column: 14, scope: !1204, inlinedAt: !1210)
!1230 = !DILocation(line: 256, column: 6, scope: !1180)
!1231 = distinct !DISubprogram(name: "drop<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hbbeef4d3b4de0362E", scope: !1232, file: !974, line: 1227, type: !1233, scopeLine: 1227, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !991, retainedNodes: !1236)
!1232 = !DINamespace(name: "{impl#8}", scope: !976)
!1233 = !DISubroutineType(types: !1234)
!1234 = !{null, !1235}
!1235 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::boxed::Box<[u8; 8], alloc::alloc::Global>", baseType: !210, size: 64, align: 64, dwarfAddressSpace: 0)
!1236 = !{!1237, !1238, !1240}
!1237 = !DILocalVariable(name: "self", arg: 1, scope: !1231, file: !974, line: 1227, type: !1235)
!1238 = !DILocalVariable(name: "ptr", scope: !1239, file: !974, line: 1230, type: !1000, align: 8)
!1239 = distinct !DILexicalBlock(scope: !1231, file: !974, line: 1230, column: 9)
!1240 = !DILocalVariable(name: "layout", scope: !1241, file: !974, line: 1233, type: !298, align: 8)
!1241 = distinct !DILexicalBlock(scope: !1239, file: !974, line: 1233, column: 13)
!1242 = !DILocation(line: 1227, column: 13, scope: !1231)
!1243 = !DILocation(line: 1233, column: 17, scope: !1241)
!1244 = !DILocalVariable(name: "self", arg: 1, scope: !1245, file: !352, line: 128, type: !690)
!1245 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hc062806a4310d972E", scope: !298, file: !352, line: 128, type: !685, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !688, retainedNodes: !1246)
!1246 = !{!1244}
!1247 = !DILocation(line: 128, column: 23, scope: !1245, inlinedAt: !1248)
!1248 = !DILocation(line: 1234, column: 23, scope: !1241)
!1249 = !DILocalVariable(name: "self", arg: 1, scope: !1250, file: !409, line: 325, type: !410)
!1250 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hbd1e41902185473bE", scope: !410, file: !409, line: 325, type: !413, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !318, declaration: !415, retainedNodes: !1251)
!1251 = !{!1249}
!1252 = !DILocation(line: 325, column: 25, scope: !1250, inlinedAt: !1253)
!1253 = !DILocation(line: 142, column: 60, scope: !1254, inlinedAt: !1267)
!1254 = distinct !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17hdd887443ccc756efE", scope: !1000, file: !999, line: 139, type: !1255, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1263, declaration: !1262, retainedNodes: !1265)
!1255 = !DISubroutineType(types: !1256)
!1256 = !{!1257, !1000}
!1257 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<u8>", scope: !1001, file: !2, size: 64, align: 64, elements: !1258, templateParams: !318, identifier: "9f4a21bc1f200edf4d7a824b1100c8dd")
!1258 = !{!1259, !1260}
!1259 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !1257, file: !2, baseType: !410, size: 64, align: 64)
!1260 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !1257, file: !2, baseType: !1261, align: 8)
!1261 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<u8>", scope: !1010, file: !2, align: 8, elements: !23, templateParams: !318, identifier: "74c925ef05305f202bb19a00dc87a715")
!1262 = !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17hdd887443ccc756efE", scope: !1000, file: !999, line: 139, type: !1255, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1263)
!1263 = !{!983, !1264}
!1264 = !DITemplateTypeParameter(name: "U", type: !36)
!1265 = !{!1266}
!1266 = !DILocalVariable(name: "self", scope: !1254, file: !999, line: 139, type: !1000, align: 8)
!1267 = !DILocation(line: 1235, column: 50, scope: !1241)
!1268 = !DILocalVariable(name: "unique", scope: !1269, file: !409, line: 796, type: !1257, align: 8)
!1269 = distinct !DISubprogram(name: "from<u8>", linkageName: "_ZN119_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..unique..Unique$LT$T$GT$$GT$$GT$4from17hddd8d8a16f811c10E", scope: !1270, file: !409, line: 796, type: !1271, scopeLine: 796, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !318, retainedNodes: !1273)
!1270 = !DINamespace(name: "{impl#16}", scope: !310)
!1271 = !DISubroutineType(types: !1272)
!1272 = !{!410, !1257}
!1273 = !{!1268}
!1274 = !DILocation(line: 796, column: 13, scope: !1269, inlinedAt: !1275)
!1275 = !DILocation(line: 1235, column: 35, scope: !1241)
!1276 = !DILocalVariable(name: "self", scope: !1277, file: !999, line: 106, type: !1257, align: 8)
!1277 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h4a362c86e315cac9E", scope: !1257, file: !999, line: 106, type: !1278, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !318, declaration: !1280, retainedNodes: !1281)
!1278 = !DISubroutineType(types: !1279)
!1279 = !{!292, !1257}
!1280 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h4a362c86e315cac9E", scope: !1257, file: !999, line: 106, type: !1278, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !318)
!1281 = !{!1276}
!1282 = !DILocation(line: 106, column: 25, scope: !1277, inlinedAt: !1283)
!1283 = !DILocation(line: 799, column: 48, scope: !1269, inlinedAt: !1275)
!1284 = !DILocalVariable(name: "self", arg: 1, scope: !1285, file: !409, line: 325, type: !410)
!1285 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hbd1e41902185473bE", scope: !410, file: !409, line: 325, type: !413, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !318, declaration: !415, retainedNodes: !1286)
!1286 = !{!1284}
!1287 = !DILocation(line: 325, column: 25, scope: !1285, inlinedAt: !1288)
!1288 = !DILocation(line: 107, column: 22, scope: !1277, inlinedAt: !1283)
!1289 = !DILocation(line: 1230, column: 13, scope: !1239)
!1290 = !DILocalVariable(name: "self", scope: !1291, file: !999, line: 106, type: !1000, align: 8)
!1291 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h69f5ed4bdff7f596E", scope: !1000, file: !999, line: 106, type: !1125, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !982, declaration: !1127, retainedNodes: !1292)
!1292 = !{!1290}
!1293 = !DILocation(line: 106, column: 25, scope: !1291, inlinedAt: !1294)
!1294 = !DILocation(line: 1233, column: 52, scope: !1239)
!1295 = !DILocation(line: 139, column: 26, scope: !1254, inlinedAt: !1267)
!1296 = !DILocation(line: 1230, column: 19, scope: !1231)
!1297 = !DILocalVariable(name: "self", arg: 1, scope: !1298, file: !409, line: 325, type: !1004)
!1298 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17haeed2ad28b2a4ffbE", scope: !1004, file: !409, line: 325, type: !1154, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !982, declaration: !1156, retainedNodes: !1299)
!1299 = !{!1297}
!1300 = !DILocation(line: 325, column: 25, scope: !1298, inlinedAt: !1301)
!1301 = !DILocation(line: 107, column: 22, scope: !1291, inlinedAt: !1294)
!1302 = !DILocalVariable(name: "self", arg: 1, scope: !1303, file: !409, line: 448, type: !1004)
!1303 = distinct !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17he2c218f5edd09435E", scope: !1004, file: !409, line: 448, type: !1304, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1263, declaration: !1306, retainedNodes: !1307)
!1304 = !DISubroutineType(types: !1305)
!1305 = !{!410, !1004}
!1306 = !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17he2c218f5edd09435E", scope: !1004, file: !409, line: 448, type: !1304, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1263)
!1307 = !{!1302}
!1308 = !DILocation(line: 448, column: 26, scope: !1303, inlinedAt: !1309)
!1309 = !DILocation(line: 142, column: 53, scope: !1254, inlinedAt: !1267)
!1310 = !DILocalVariable(name: "self", arg: 1, scope: !1311, file: !409, line: 325, type: !1004)
!1311 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17haeed2ad28b2a4ffbE", scope: !1004, file: !409, line: 325, type: !1154, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !982, declaration: !1156, retainedNodes: !1312)
!1312 = !{!1310}
!1313 = !DILocation(line: 325, column: 25, scope: !1311, inlinedAt: !1314)
!1314 = !DILocation(line: 450, column: 46, scope: !1303, inlinedAt: !1309)
!1315 = !DILocation(line: 1233, column: 48, scope: !1239)
!1316 = !DILocalVariable(name: "t", arg: 1, scope: !1317, file: !352, line: 197, type: !1007)
!1317 = distinct !DISubprogram(name: "for_value_raw<[u8; 8]>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17h35980dfa4ee86deaE", scope: !298, file: !352, line: 197, type: !1318, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !982, declaration: !1320, retainedNodes: !1321)
!1318 = !DISubroutineType(types: !1319)
!1319 = !{!298, !1007}
!1320 = !DISubprogram(name: "for_value_raw<[u8; 8]>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17h35980dfa4ee86deaE", scope: !298, file: !352, line: 197, type: !1318, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !982)
!1321 = !{!1316, !1322, !1324}
!1322 = !DILocalVariable(name: "size", scope: !1323, file: !352, line: 199, type: !9, align: 8)
!1323 = distinct !DILexicalBlock(scope: !1317, file: !352, line: 199, column: 9)
!1324 = !DILocalVariable(name: "align", scope: !1323, file: !352, line: 199, type: !9, align: 8)
!1325 = !DILocation(line: 197, column: 50, scope: !1317, inlinedAt: !1326)
!1326 = !DILocation(line: 1233, column: 26, scope: !1239)
!1327 = !DILocalVariable(name: "val", arg: 1, scope: !1328, file: !206, line: 392, type: !1007)
!1328 = distinct !DISubprogram(name: "size_of_val_raw<[u8; 8]>", linkageName: "_ZN4core3mem15size_of_val_raw17hd93c393b7c864700E", scope: !207, file: !206, line: 392, type: !1329, scopeLine: 392, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !982, retainedNodes: !1331)
!1329 = !DISubroutineType(types: !1330)
!1330 = !{!9, !1007}
!1331 = !{!1327}
!1332 = !DILocation(line: 392, column: 48, scope: !1328, inlinedAt: !1333)
!1333 = !DILocation(line: 199, column: 39, scope: !1317, inlinedAt: !1326)
!1334 = !DILocalVariable(name: "val", arg: 1, scope: !1335, file: !206, line: 534, type: !1007)
!1335 = distinct !DISubprogram(name: "align_of_val_raw<[u8; 8]>", linkageName: "_ZN4core3mem16align_of_val_raw17h8ac33b458cd2cc11E", scope: !207, file: !206, line: 534, type: !1329, scopeLine: 534, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !982, retainedNodes: !1336)
!1336 = !{!1334}
!1337 = !DILocation(line: 534, column: 49, scope: !1335, inlinedAt: !1338)
!1338 = !DILocation(line: 199, column: 64, scope: !1317, inlinedAt: !1326)
!1339 = !DILocation(line: 394, column: 14, scope: !1328, inlinedAt: !1333)
!1340 = !DILocation(line: 536, column: 14, scope: !1335, inlinedAt: !1338)
!1341 = !DILocation(line: 199, column: 38, scope: !1317, inlinedAt: !1326)
!1342 = !DILocation(line: 199, column: 14, scope: !1323, inlinedAt: !1326)
!1343 = !DILocalVariable(name: "size", arg: 1, scope: !1344, file: !352, line: 118, type: !9)
!1344 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h6adbba6917fb7837E", scope: !298, file: !352, line: 118, type: !353, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !355, retainedNodes: !1345)
!1345 = !{!1343, !1346}
!1346 = !DILocalVariable(name: "align", arg: 2, scope: !1344, file: !352, line: 118, type: !9)
!1347 = !DILocation(line: 118, column: 51, scope: !1344, inlinedAt: !1348)
!1348 = !DILocation(line: 201, column: 18, scope: !1323, inlinedAt: !1326)
!1349 = !DILocation(line: 199, column: 20, scope: !1323, inlinedAt: !1326)
!1350 = !DILocation(line: 118, column: 64, scope: !1344, inlinedAt: !1348)
!1351 = !DILocalVariable(name: "align", arg: 1, scope: !1352, file: !364, line: 77, type: !9)
!1352 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17hfa9dd5005ac85daeE", scope: !304, file: !364, line: 77, type: !365, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !367, retainedNodes: !1353)
!1353 = !{!1351}
!1354 = !DILocation(line: 77, column: 39, scope: !1352, inlinedAt: !1355)
!1355 = !DILocation(line: 120, column: 40, scope: !1344, inlinedAt: !1348)
!1356 = !DILocalVariable(name: "align", arg: 1, scope: !1357, file: !364, line: 80, type: !9)
!1357 = !DILexicalBlockFile(scope: !1358, file: !364, discriminator: 0)
!1358 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !375, file: !374, line: 2507, type: !377, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1359)
!1359 = !{!1356}
!1360 = !DILocation(line: 80, column: 13, scope: !1357, inlinedAt: !1361)
!1361 = !DILocation(line: 2519, column: 13, scope: !1362, inlinedAt: !1355)
!1362 = !DILexicalBlockFile(scope: !1352, file: !374, discriminator: 0)
!1363 = !DILocalVariable(name: "self", arg: 1, scope: !1364, file: !385, line: 1267, type: !9)
!1364 = !DILexicalBlockFile(scope: !1365, file: !385, discriminator: 0)
!1365 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !388, file: !387, line: 2169, type: !390, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1366)
!1366 = !{!1363}
!1367 = !DILocation(line: 1267, column: 5, scope: !1364, inlinedAt: !1368)
!1368 = !DILocation(line: 82, column: 41, scope: !1357, inlinedAt: !1361)
!1369 = !DILocalVariable(name: "self", arg: 1, scope: !1370, file: !385, line: 1267, type: !9)
!1370 = !DILexicalBlockFile(scope: !1371, file: !385, discriminator: 0)
!1371 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !388, file: !387, line: 106, type: !399, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1372)
!1372 = !{!1369}
!1373 = !DILocation(line: 1267, column: 5, scope: !1370, inlinedAt: !1374)
!1374 = !DILocation(line: 2170, column: 18, scope: !1365, inlinedAt: !1368)
!1375 = !DILocation(line: 120, column: 18, scope: !1344, inlinedAt: !1348)
!1376 = !DILocation(line: 129, column: 9, scope: !1245, inlinedAt: !1248)
!1377 = !DILocation(line: 1234, column: 16, scope: !1241)
!1378 = !DILocation(line: 1234, column: 13, scope: !1241)
!1379 = !DILocation(line: 450, column: 41, scope: !1303, inlinedAt: !1309)
!1380 = !DILocalVariable(name: "ptr", arg: 1, scope: !1381, file: !409, line: 197, type: !292)
!1381 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h5a4430908161e6d0E", scope: !410, file: !409, line: 197, type: !468, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !318, declaration: !470, retainedNodes: !1382)
!1382 = !{!1380}
!1383 = !DILocation(line: 197, column: 39, scope: !1381, inlinedAt: !1384)
!1384 = !DILocation(line: 450, column: 18, scope: !1303, inlinedAt: !1309)
!1385 = !DILocalVariable(name: "ptr", arg: 1, scope: !1386, file: !409, line: 200, type: !292)
!1386 = !DILexicalBlockFile(scope: !1387, file: !409, discriminator: 0)
!1387 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h247830fecf8e37b1E", scope: !477, file: !374, line: 2507, type: !479, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !318, retainedNodes: !1388)
!1388 = !{!1385}
!1389 = !DILocation(line: 200, column: 13, scope: !1386, inlinedAt: !1390)
!1390 = !DILocation(line: 2519, column: 13, scope: !1391, inlinedAt: !1384)
!1391 = !DILexicalBlockFile(scope: !1381, file: !374, discriminator: 0)
!1392 = !DILocalVariable(name: "self", arg: 1, scope: !1393, file: !457, line: 34, type: !292)
!1393 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h22ee98b0de93afc5E", scope: !487, file: !457, line: 34, type: !488, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !318, retainedNodes: !1394)
!1394 = !{!1392}
!1395 = !DILocation(line: 34, column: 26, scope: !1393, inlinedAt: !1396)
!1396 = !DILocation(line: 200, column: 138, scope: !1386, inlinedAt: !1390)
!1397 = !DILocation(line: 201, column: 13, scope: !1381, inlinedAt: !1384)
!1398 = !DILocation(line: 326, column: 9, scope: !1250, inlinedAt: !1253)
!1399 = !DILocalVariable(name: "ptr", arg: 1, scope: !1400, file: !999, line: 88, type: !292)
!1400 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h9b43bce9f1192f10E", scope: !1257, file: !999, line: 88, type: !1401, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !318, declaration: !1403, retainedNodes: !1404)
!1401 = !DISubroutineType(types: !1402)
!1402 = !{!1257, !292}
!1403 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h9b43bce9f1192f10E", scope: !1257, file: !999, line: 88, type: !1401, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !318)
!1404 = !{!1399}
!1405 = !DILocation(line: 88, column: 39, scope: !1400, inlinedAt: !1406)
!1406 = !DILocation(line: 142, column: 18, scope: !1254, inlinedAt: !1267)
!1407 = !DILocalVariable(name: "ptr", arg: 1, scope: !1408, file: !409, line: 197, type: !292)
!1408 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h5a4430908161e6d0E", scope: !410, file: !409, line: 197, type: !468, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !318, declaration: !470, retainedNodes: !1409)
!1409 = !{!1407}
!1410 = !DILocation(line: 197, column: 39, scope: !1408, inlinedAt: !1411)
!1411 = !DILocation(line: 90, column: 36, scope: !1400, inlinedAt: !1406)
!1412 = !DILocalVariable(name: "ptr", arg: 1, scope: !1413, file: !409, line: 200, type: !292)
!1413 = !DILexicalBlockFile(scope: !1414, file: !409, discriminator: 0)
!1414 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h247830fecf8e37b1E", scope: !477, file: !374, line: 2507, type: !479, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !318, retainedNodes: !1415)
!1415 = !{!1412}
!1416 = !DILocation(line: 200, column: 13, scope: !1413, inlinedAt: !1417)
!1417 = !DILocation(line: 2519, column: 13, scope: !1418, inlinedAt: !1411)
!1418 = !DILexicalBlockFile(scope: !1408, file: !374, discriminator: 0)
!1419 = !DILocalVariable(name: "self", arg: 1, scope: !1420, file: !457, line: 34, type: !292)
!1420 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h22ee98b0de93afc5E", scope: !487, file: !457, line: 34, type: !488, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !318, retainedNodes: !1421)
!1421 = !{!1419}
!1422 = !DILocation(line: 34, column: 26, scope: !1420, inlinedAt: !1423)
!1423 = !DILocation(line: 200, column: 138, scope: !1413, inlinedAt: !1417)
!1424 = !DILocation(line: 201, column: 13, scope: !1408, inlinedAt: !1411)
!1425 = !DILocation(line: 326, column: 9, scope: !1285, inlinedAt: !1288)
!1426 = !DILocalVariable(name: "ptr", arg: 1, scope: !1427, file: !409, line: 197, type: !292)
!1427 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h5a4430908161e6d0E", scope: !410, file: !409, line: 197, type: !468, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !318, declaration: !470, retainedNodes: !1428)
!1428 = !{!1426}
!1429 = !DILocation(line: 197, column: 39, scope: !1427, inlinedAt: !1430)
!1430 = !DILocation(line: 799, column: 18, scope: !1269, inlinedAt: !1275)
!1431 = !DILocalVariable(name: "ptr", arg: 1, scope: !1432, file: !409, line: 200, type: !292)
!1432 = !DILexicalBlockFile(scope: !1433, file: !409, discriminator: 0)
!1433 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h247830fecf8e37b1E", scope: !477, file: !374, line: 2507, type: !479, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !318, retainedNodes: !1434)
!1434 = !{!1431}
!1435 = !DILocation(line: 200, column: 13, scope: !1432, inlinedAt: !1436)
!1436 = !DILocation(line: 2519, column: 13, scope: !1437, inlinedAt: !1430)
!1437 = !DILexicalBlockFile(scope: !1427, file: !374, discriminator: 0)
!1438 = !DILocalVariable(name: "self", arg: 1, scope: !1439, file: !457, line: 34, type: !292)
!1439 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h22ee98b0de93afc5E", scope: !487, file: !457, line: 34, type: !488, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !318, retainedNodes: !1440)
!1440 = !{!1438}
!1441 = !DILocation(line: 34, column: 26, scope: !1439, inlinedAt: !1442)
!1442 = !DILocation(line: 200, column: 138, scope: !1432, inlinedAt: !1436)
!1443 = !DILocation(line: 201, column: 13, scope: !1427, inlinedAt: !1430)
!1444 = !DILocation(line: 1235, column: 17, scope: !1241)
!1445 = !DILocation(line: 1238, column: 6, scope: !1231)
!1446 = distinct !DISubprogram(name: "main", linkageName: "_ZN31b45_memmove_freed_dst_uaf_write4main17h4a5f07b325797f74E", scope: !1448, file: !1447, line: 9, type: !21, scopeLine: 9, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !30, templateParams: !23, retainedNodes: !1449)
!1447 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "1091f5b3ca6dc5bf138ec47b5f2fef80")
!1448 = !DINamespace(name: "b45_memmove_freed_dst_uaf_write", scope: null)
!1449 = !{!1450, !1452}
!1450 = !DILocalVariable(name: "dst", scope: !1451, file: !1447, line: 10, type: !979, align: 8)
!1451 = distinct !DILexicalBlock(scope: !1446, file: !1447, line: 10, column: 5)
!1452 = !DILocalVariable(name: "src", scope: !1453, file: !1447, line: 11, type: !210, align: 8)
!1453 = distinct !DILexicalBlock(scope: !1451, file: !1447, line: 11, column: 5)
!1454 = !DILocation(line: 11, column: 9, scope: !1453)
!1455 = !DILocation(line: 10, column: 9, scope: !1446)
!1456 = !DILocation(line: 10, column: 38, scope: !1446)
!1457 = !DILocation(line: 10, column: 29, scope: !1446)
!1458 = !DILocalVariable(name: "x", arg: 1, scope: !1459, file: !974, line: 215, type: !211)
!1459 = distinct !DISubprogram(name: "new<[u8; 8]>", linkageName: "_ZN5alloc5boxed12Box$LT$T$GT$3new17h995d5408991c99b4E", scope: !1460, file: !974, line: 215, type: !1461, scopeLine: 215, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !982, retainedNodes: !1463)
!1460 = !DINamespace(name: "{impl#0}", scope: !976)
!1461 = !DISubroutineType(types: !1462)
!1462 = !{!210, !211}
!1463 = !{!1458}
!1464 = !DILocation(line: 215, column: 16, scope: !1459, inlinedAt: !1465)
!1465 = distinct !DILocation(line: 10, column: 29, scope: !1446)
!1466 = !DILocation(line: 217, column: 9, scope: !1459, inlinedAt: !1465)
!1467 = !DILocation(line: 215, column: 5, scope: !1459, inlinedAt: !1465)
!1468 = !DILocation(line: 217, column: 18, scope: !1459, inlinedAt: !1465)
!1469 = !DILocation(line: 10, column: 15, scope: !1446)
!1470 = !DILocation(line: 10, column: 9, scope: !1451)
!1471 = !DILocation(line: 11, column: 24, scope: !1451)
!1472 = !DILocation(line: 11, column: 15, scope: !1451)
!1473 = !DILocation(line: 215, column: 16, scope: !1459, inlinedAt: !1474)
!1474 = distinct !DILocation(line: 11, column: 15, scope: !1451)
!1475 = !DILocation(line: 217, column: 9, scope: !1459, inlinedAt: !1474)
!1476 = !DILocation(line: 215, column: 5, scope: !1459, inlinedAt: !1474)
!1477 = !DILocation(line: 217, column: 18, scope: !1459, inlinedAt: !1474)
!1478 = !DILocation(line: 13, column: 14, scope: !1453)
!1479 = !DILocation(line: 21, column: 1, scope: !1451)
!1480 = !{i8 0, i8 2}
!1481 = !DILocation(line: 13, column: 9, scope: !1453)
!1482 = !DILocalVariable(name: "self", arg: 1, scope: !1483, file: !457, line: 58, type: !979)
!1483 = distinct !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h6e8716bb924b41ebE", scope: !487, file: !457, line: 58, type: !1484, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1263, retainedNodes: !1486)
!1484 = !DISubroutineType(types: !1485)
!1485 = !{!292, !979}
!1486 = !{!1482}
!1487 = !DILocation(line: 58, column: 26, scope: !1483, inlinedAt: !1488)
!1488 = distinct !DILocation(line: 15, column: 13, scope: !1453)
!1489 = !DILocation(line: 60, column: 6, scope: !1483, inlinedAt: !1488)
!1490 = !DILocalVariable(name: "self", arg: 1, scope: !1491, file: !457, line: 58, type: !292)
!1491 = distinct !DISubprogram(name: "cast<u8, core::ffi::c_void>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h12ba4198e1bdcd40E", scope: !487, file: !457, line: 58, type: !1492, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1495, retainedNodes: !1494)
!1492 = !DISubroutineType(types: !1493)
!1493 = !{!269, !292}
!1494 = !{!1490}
!1495 = !{!319, !1496}
!1496 = !DITemplateTypeParameter(name: "U", type: !33)
!1497 = !DILocation(line: 58, column: 26, scope: !1491, inlinedAt: !1498)
!1498 = distinct !DILocation(line: 15, column: 13, scope: !1453)
!1499 = !DILocation(line: 60, column: 6, scope: !1491, inlinedAt: !1498)
!1500 = !DILocation(line: 16, column: 13, scope: !1453)
!1501 = !DILocalVariable(name: "self", arg: 1, scope: !1502, file: !1503, line: 735, type: !1508)
!1502 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core5slice29_$LT$impl$u20$$u5b$T$u5d$$GT$6as_ptr17h41fd259c457daf8fE", scope: !1504, file: !1503, line: 735, type: !1506, scopeLine: 735, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !318, retainedNodes: !1512)
!1503 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/slice/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "0e4d4565deba429279dd63f12c3964fc")
!1504 = !DINamespace(name: "{impl#0}", scope: !1505)
!1505 = !DINamespace(name: "slice", scope: !35)
!1506 = !DISubroutineType(types: !1507)
!1507 = !{!145, !1508}
!1508 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[u8]", file: !2, size: 128, align: 64, elements: !1509, templateParams: !23, identifier: "4f7d759e2003ffb713a77bd933fd0146")
!1509 = !{!1510, !1511}
!1510 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !1508, file: !2, baseType: !316, size: 64, align: 64)
!1511 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !1508, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!1512 = !{!1501}
!1513 = !DILocation(line: 735, column: 25, scope: !1502, inlinedAt: !1514)
!1514 = distinct !DILocation(line: 16, column: 13, scope: !1453)
!1515 = !DILocation(line: 737, column: 6, scope: !1502, inlinedAt: !1514)
!1516 = !DILocalVariable(name: "self", arg: 1, scope: !1517, file: !1518, line: 59, type: !145)
!1517 = distinct !DISubprogram(name: "cast<u8, core::ffi::c_void>", linkageName: "_ZN4core3ptr9const_ptr33_$LT$impl$u20$$BP$const$u20$T$GT$4cast17hbec605063c8ff685E", scope: !1519, file: !1518, line: 59, type: !1521, scopeLine: 59, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1495, retainedNodes: !1524)
!1518 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/const_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "e1bff70015183f22ab04002807588cb8")
!1519 = !DINamespace(name: "{impl#0}", scope: !1520)
!1520 = !DINamespace(name: "const_ptr", scope: !42)
!1521 = !DISubroutineType(types: !1522)
!1522 = !{!1523, !145}
!1523 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const core::ffi::c_void", baseType: !33, size: 64, align: 64, dwarfAddressSpace: 0)
!1524 = !{!1516}
!1525 = !DILocation(line: 59, column: 26, scope: !1517, inlinedAt: !1526)
!1526 = distinct !DILocation(line: 16, column: 13, scope: !1453)
!1527 = !DILocation(line: 61, column: 6, scope: !1517, inlinedAt: !1526)
!1528 = !DILocation(line: 14, column: 19, scope: !1453)
!1529 = !DILocation(line: 14, column: 9, scope: !1453)
!1530 = !DILocation(line: 20, column: 10, scope: !1453)
!1531 = !DILocation(line: 20, column: 5, scope: !1453)
!1532 = !DILocation(line: 21, column: 2, scope: !1446)
!1533 = !DILocation(line: 9, column: 1, scope: !1446)
