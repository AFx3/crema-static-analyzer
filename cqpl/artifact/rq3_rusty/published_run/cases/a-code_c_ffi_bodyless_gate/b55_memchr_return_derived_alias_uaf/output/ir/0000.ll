; ModuleID = '/tmp/project/target/debug/deps/b55_memchr_return_derived_alias_uaf-52c4d0e5b1d6c2b5.ll'
source_filename = "5b5s479t2glhcjgs"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::ptr::metadata::PtrRepr<[u8]>" = type { [2 x i64] }
%"core::alloc::AllocError" = type {}
%"core::result::Result<core::convert::Infallible, core::alloc::AllocError>::Err" = type { %"core::alloc::AllocError" }
%"alloc::alloc::Global" = type {}
%"core::marker::PhantomData<[u8; 8]>" = type {}
%"core::marker::PhantomData<u8>" = type {}

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hba270c2e1abf1107E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h462e535f367d20a9E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hfe496c17ae9f23d7E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hfe496c17ae9f23d7E" }>, align 8, !dbg !0
@alloc_38a9d1c1fccd92e612dd2762da060982 = private unnamed_addr constant <{}> zeroinitializer, align 1
@__rust_no_alloc_shim_is_unstable = external global i8
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: noinline nonlazybind uwtable
define internal void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h1953cb01a41960b2E(ptr %f) unnamed_addr #0 !dbg !110 {
start:
  %result.dbg.spill = alloca {}, align 1
  %f.dbg.spill = alloca ptr, align 8
  %dummy.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !123, metadata !DIExpression()), !dbg !131
  store ptr %f, ptr %f.dbg.spill, align 8, !dbg !131
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !117, metadata !DIExpression()), !dbg !133
  call void @llvm.dbg.declare(metadata ptr %result.dbg.spill, metadata !118, metadata !DIExpression()), !dbg !134
  call void @_ZN4core3ops8function6FnOnce9call_once17h6d2c8a4da6a2d838E(ptr %f), !dbg !135
  call void asm sideeffect "", "~{memory}"(), !dbg !136, !srcloc !137
  ret void, !dbg !138
}

; Function Attrs: nonlazybind uwtable
define hidden i64 @_ZN3std2rt10lang_start17h6b63ff88c43ad09aE(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !dbg !139 {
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
define internal i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hfe496c17ae9f23d7E"(ptr align 8 %_1) unnamed_addr #2 !dbg !162 {
start:
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca i8, align 1
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !168, metadata !DIExpression(DW_OP_deref)), !dbg !169
  %_4 = load ptr, ptr %_1, align 8, !dbg !170, !nonnull !23, !noundef !23
  call void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h1953cb01a41960b2E(ptr %_4), !dbg !171
  %self = call i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h024c566c10275286E"(), !dbg !171
  store i8 %self, ptr %self.dbg.spill, align 1, !dbg !171
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !172, metadata !DIExpression()), !dbg !190
  store ptr %self.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !171
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !192, metadata !DIExpression()), !dbg !201
  %_0 = zext i8 %self to i32, !dbg !203
  ret i32 %_0, !dbg !204
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3mem4drop17h80068122fe2dd293E(ptr align 1 %0) unnamed_addr #2 !dbg !205 {
start:
  %_x = alloca ptr, align 8
  store ptr %0, ptr %_x, align 8
  call void @llvm.dbg.declare(metadata ptr %_x, metadata !215, metadata !DIExpression()), !dbg !218
  call void @"_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17h66323999402f87b1E"(ptr align 8 %_x), !dbg !219
  ret void, !dbg !220
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h462e535f367d20a9E"(ptr %_1) unnamed_addr #2 !dbg !221 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !230, metadata !DIExpression()), !dbg !235
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !231, metadata !DIExpression()), !dbg !235
  %0 = load ptr, ptr %_1, align 8, !dbg !235, !nonnull !23, !noundef !23
  %_0 = call i32 @_ZN4core3ops8function6FnOnce9call_once17hc67a96e69b81dea3E(ptr %0), !dbg !235
  ret i32 %_0, !dbg !235
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3ops8function6FnOnce9call_once17h6d2c8a4da6a2d838E(ptr %_1) unnamed_addr #2 !dbg !236 {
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
define internal i32 @_ZN4core3ops8function6FnOnce9call_once17hc67a96e69b81dea3E(ptr %0) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !243 {
start:
  %1 = alloca { ptr, i32 }, align 8
  %_2 = alloca {}, align 1
  %_1 = alloca ptr, align 8
  store ptr %0, ptr %_1, align 8
  call void @llvm.dbg.declare(metadata ptr %_1, metadata !247, metadata !DIExpression()), !dbg !249
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !248, metadata !DIExpression()), !dbg !249
  %_0 = invoke i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hfe496c17ae9f23d7E"(ptr align 8 %_1)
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
define internal void @"_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17h66323999402f87b1E"(ptr align 8 %_1) unnamed_addr #1 personality ptr @rust_eh_personality !dbg !250 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !256, metadata !DIExpression()), !dbg !257
  %_6 = load ptr, ptr %_1, align 8, !dbg !257, !noundef !23
  br label %bb3, !dbg !257

bb3:                                              ; preds = %start
  call void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h987f88a667d86f24E"(ptr align 8 %_1), !dbg !257
  ret void, !dbg !257

bb4:                                              ; No predecessors!
  invoke void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h987f88a667d86f24E"(ptr align 8 %_1) #12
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
define internal zeroext i1 @"_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h292a37209d466147E"(ptr %self) unnamed_addr #2 !dbg !258 {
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
define internal void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hba270c2e1abf1107E"(ptr align 8 %_1) unnamed_addr #2 !dbg !303 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !307, metadata !DIExpression()), !dbg !310
  ret void, !dbg !310
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @_ZN4core4hint9black_box17h064d441445e7b64eE(i8 %dummy) unnamed_addr #2 !dbg !311 {
start:
  %0 = alloca i8, align 1
  %dummy.dbg.spill = alloca i8, align 1
  store i8 %dummy, ptr %dummy.dbg.spill, align 1
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !315, metadata !DIExpression()), !dbg !316
  store i8 %dummy, ptr %0, align 1, !dbg !317
  call void asm sideeffect "", "r,~{memory}"(ptr %0), !dbg !317, !srcloc !137
  %_0 = load i8, ptr %0, align 1, !dbg !317, !noundef !23
  ret i8 %_0, !dbg !318
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h024c566c10275286E"() unnamed_addr #2 !dbg !319 {
start:
  %_1.dbg.spill = alloca {}, align 1
  %self.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !324, metadata !DIExpression()), !dbg !326
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !325, metadata !DIExpression()), !dbg !326
  ret i8 0, !dbg !327
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @_ZN5alloc5alloc15exchange_malloc17h8c43d54e6fd71b2dE(i64 %size, i64 %align) unnamed_addr #2 !dbg !328 {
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
  store ptr @alloc_38a9d1c1fccd92e612dd2762da060982, ptr %self.dbg.spill, align 8, !dbg !359
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !385, metadata !DIExpression()), !dbg !359
  store i64 %size, ptr %size.dbg.spill, align 8, !dbg !359
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !335, metadata !DIExpression()), !dbg !388
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !389, metadata !DIExpression()), !dbg !397
  store i64 %align, ptr %align.dbg.spill, align 8, !dbg !359
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !336, metadata !DIExpression()), !dbg !399
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !396, metadata !DIExpression()), !dbg !400
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !401, metadata !DIExpression()), !dbg !408
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !410, metadata !DIExpression()), !dbg !419
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !422, metadata !DIExpression()), !dbg !432
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !434, metadata !DIExpression()), !dbg !441
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !337, metadata !DIExpression()), !dbg !443
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !386, metadata !DIExpression()), !dbg !444
  call void @llvm.dbg.declare(metadata ptr %self, metadata !445, metadata !DIExpression()), !dbg !455
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !464
  store i64 %size, ptr %0, align 8, !dbg !464
  store i64 %align, ptr %layout, align 8, !dbg !464
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !465
  %2 = load i64, ptr %1, align 8, !dbg !465, !range !466, !noundef !23
  %3 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !465
  %4 = load i64, ptr %3, align 8, !dbg !465, !noundef !23
  %5 = call { ptr, i64 } @_ZN5alloc5alloc6Global10alloc_impl17h2086d9369adc2c68E(ptr align 1 @alloc_38a9d1c1fccd92e612dd2762da060982, i64 %2, i64 %4, i1 zeroext false), !dbg !465
  store { ptr, i64 } %5, ptr %_4, align 8, !dbg !465
  %6 = load ptr, ptr %_4, align 8, !dbg !467, !noundef !23
  %7 = ptrtoint ptr %6 to i64, !dbg !467
  %8 = icmp eq i64 %7, 0, !dbg !467
  %_5 = select i1 %8, i64 1, i64 0, !dbg !467
  %9 = icmp eq i64 %_5, 0, !dbg !468
  br i1 %9, label %bb3, label %bb1, !dbg !468

bb3:                                              ; preds = %start
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_4, i32 0, i32 0, !dbg !469
  %ptr.0 = load ptr, ptr %10, align 8, !dbg !469, !nonnull !23, !noundef !23
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_4, i32 0, i32 1, !dbg !469
  %ptr.1 = load i64, ptr %11, align 8, !dbg !469, !noundef !23
  %12 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill, i32 0, i32 0, !dbg !469
  store ptr %ptr.0, ptr %12, align 8, !dbg !469
  %13 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill, i32 0, i32 1, !dbg !469
  store i64 %ptr.1, ptr %13, align 8, !dbg !469
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !348, metadata !DIExpression()), !dbg !470
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !462, metadata !DIExpression()), !dbg !471
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !472, metadata !DIExpression()), !dbg !478
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !480, metadata !DIExpression()), !dbg !490
  %14 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill1, i32 0, i32 0, !dbg !492
  store ptr %ptr.0, ptr %14, align 8, !dbg !492
  %15 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill1, i32 0, i32 1, !dbg !492
  store i64 %ptr.1, ptr %15, align 8, !dbg !492
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill1, metadata !493, metadata !DIExpression()), !dbg !499
  store ptr %ptr.0, ptr %ptr.dbg.spill2, align 8, !dbg !501
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !502, metadata !DIExpression()), !dbg !508
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !510, metadata !DIExpression()), !dbg !518
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !521, metadata !DIExpression()), !dbg !524
  store ptr %ptr.0, ptr %self, align 8, !dbg !526
  %_16 = load ptr, ptr %self, align 8, !dbg !527, !noundef !23
  ret ptr %_16, !dbg !528

bb1:                                              ; preds = %start
  %16 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !529
  %17 = load i64, ptr %16, align 8, !dbg !529, !range !466, !noundef !23
  %18 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !529
  %19 = load i64, ptr %18, align 8, !dbg !529, !noundef !23
  call void @_ZN5alloc5alloc18handle_alloc_error17h2f9582cde13fb799E(i64 %17, i64 %19) #14, !dbg !529
  unreachable, !dbg !529

bb2:                                              ; No predecessors!
  unreachable, !dbg !467
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, i64 } @_ZN5alloc5alloc6Global10alloc_impl17h2086d9369adc2c68E(ptr align 1 %self, i64 %layout.0, i64 %layout.1, i1 zeroext %zeroed) unnamed_addr #2 !dbg !530 {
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
  call void @llvm.dbg.declare(metadata ptr %residual.dbg.spill, metadata !544, metadata !DIExpression()), !dbg !566
  store i64 0, ptr %len.dbg.spill, align 8, !dbg !567
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !574, metadata !DIExpression()), !dbg !567
  store i64 0, ptr %len.dbg.spill1, align 8, !dbg !576
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill1, metadata !582, metadata !DIExpression()), !dbg !576
  store i64 0, ptr %metadata.dbg.spill, align 8, !dbg !584
  call void @llvm.dbg.declare(metadata ptr %metadata.dbg.spill, metadata !592, metadata !DIExpression()), !dbg !584
  store ptr @__rust_no_alloc_shim_is_unstable, ptr %src.dbg.spill, align 8, !dbg !594
  call void @llvm.dbg.declare(metadata ptr %src.dbg.spill, metadata !599, metadata !DIExpression()), !dbg !594
  call void @llvm.dbg.declare(metadata ptr %err.dbg.spill, metadata !607, metadata !DIExpression()), !dbg !645
  call void @llvm.dbg.declare(metadata ptr %e.dbg.spill, metadata !647, metadata !DIExpression()), !dbg !675
  call void @llvm.dbg.declare(metadata ptr %residual.dbg.spill2, metadata !677, metadata !DIExpression()), !dbg !699
  call void @llvm.dbg.declare(metadata ptr %e.dbg.spill3, metadata !695, metadata !DIExpression()), !dbg !701
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !702, metadata !DIExpression()), !dbg !711
  store ptr %self, ptr %self.dbg.spill, align 8, !dbg !711
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !535, metadata !DIExpression()), !dbg !713
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0, !dbg !711
  store i64 %layout.0, ptr %1, align 8, !dbg !711
  %2 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1, !dbg !711
  store i64 %layout.1, ptr %2, align 8, !dbg !711
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !536, metadata !DIExpression()), !dbg !714
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !711
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !715, metadata !DIExpression()), !dbg !723
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill4, align 8, !dbg !711
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill4, metadata !725, metadata !DIExpression()), !dbg !731
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill5, align 8, !dbg !711
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill5, metadata !733, metadata !DIExpression()), !dbg !737
  %3 = zext i1 %zeroed to i8, !dbg !711
  store i8 %3, ptr %zeroed.dbg.spill, align 1, !dbg !711
  call void @llvm.dbg.declare(metadata ptr %zeroed.dbg.spill, metadata !537, metadata !DIExpression()), !dbg !739
  call void @llvm.dbg.declare(metadata ptr %data, metadata !573, metadata !DIExpression()), !dbg !740
  call void @llvm.dbg.declare(metadata ptr %data, metadata !741, metadata !DIExpression()), !dbg !744
  call void @llvm.dbg.declare(metadata ptr %raw_ptr, metadata !540, metadata !DIExpression()), !dbg !746
  call void @llvm.dbg.declare(metadata ptr %self6, metadata !672, metadata !DIExpression()), !dbg !747
  call void @llvm.dbg.declare(metadata ptr %self7, metadata !642, metadata !DIExpression()), !dbg !748
  store i64 %layout.1, ptr %size.dbg.spill, align 8, !dbg !749
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !538, metadata !DIExpression()), !dbg !750
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !751, metadata !DIExpression()), !dbg !755
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !757, metadata !DIExpression()), !dbg !761
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !763, metadata !DIExpression()), !dbg !767
  %4 = icmp eq i64 %layout.1, 0, !dbg !769
  br i1 %4, label %bb2, label %bb1, !dbg !769

bb2:                                              ; preds = %start
  store i64 %layout.0, ptr %self.dbg.spill8, align 8, !dbg !770
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !771, metadata !DIExpression()), !dbg !777
  store i64 %layout.0, ptr %_18, align 8, !dbg !779
  %_19 = load i64, ptr %_18, align 8, !dbg !779, !range !466, !noundef !23
  %_20 = icmp uge i64 %_19, 1, !dbg !779
  %_21 = icmp ule i64 %_19, -9223372036854775808, !dbg !779
  %_22 = and i1 %_20, %_21, !dbg !779
  call void @llvm.assume(i1 %_22), !dbg !779
  store i64 %_19, ptr %addr.dbg.spill, align 8, !dbg !779
  call void @llvm.dbg.declare(metadata ptr %addr.dbg.spill, metadata !780, metadata !DIExpression()), !dbg !785
  %ptr = inttoptr i64 %_19 to ptr, !dbg !787
  store ptr %ptr, ptr %ptr.dbg.spill, align 8, !dbg !787
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !788, metadata !DIExpression()), !dbg !791
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !793, metadata !DIExpression()), !dbg !797
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !800, metadata !DIExpression()), !dbg !803
  store ptr %ptr, ptr %data, align 8, !dbg !805
  %_27 = load ptr, ptr %data, align 8, !dbg !806, !noundef !23
  store ptr %_27, ptr %data.dbg.spill, align 8, !dbg !806
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !581, metadata !DIExpression()), !dbg !807
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !808, metadata !DIExpression()), !dbg !811
  store ptr %_27, ptr %data_address.dbg.spill, align 8, !dbg !813
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill, metadata !591, metadata !DIExpression()), !dbg !814
  store ptr %_27, ptr %_30, align 8, !dbg !815
  %5 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 1, !dbg !815
  store i64 0, ptr %5, align 8, !dbg !815
  %6 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 0, !dbg !816
  %7 = load ptr, ptr %6, align 8, !dbg !816, !noundef !23
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 1, !dbg !816
  %9 = load i64, ptr %8, align 8, !dbg !816, !noundef !23
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 0, !dbg !816
  store ptr %7, ptr %10, align 8, !dbg !816
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 1, !dbg !816
  store i64 %9, ptr %11, align 8, !dbg !816
  %12 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 0, !dbg !816
  %ptr.0 = load ptr, ptr %12, align 8, !dbg !816, !noundef !23
  %13 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 1, !dbg !816
  %ptr.1 = load i64, ptr %13, align 8, !dbg !816, !noundef !23
  %14 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill9, i32 0, i32 0, !dbg !816
  store ptr %ptr.0, ptr %14, align 8, !dbg !816
  %15 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill9, i32 0, i32 1, !dbg !816
  store i64 %ptr.1, ptr %15, align 8, !dbg !816
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !817, metadata !DIExpression()), !dbg !823
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !825, metadata !DIExpression()), !dbg !831
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !834, metadata !DIExpression()), !dbg !839
  %16 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 0, !dbg !841
  store ptr %ptr.0, ptr %16, align 8, !dbg !841
  %17 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 1, !dbg !841
  store i64 %ptr.1, ptr %17, align 8, !dbg !841
  %18 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 0, !dbg !842
  %19 = load ptr, ptr %18, align 8, !dbg !842, !nonnull !23, !noundef !23
  %20 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 1, !dbg !842
  %21 = load i64, ptr %20, align 8, !dbg !842, !noundef !23
  %22 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !842
  store ptr %19, ptr %22, align 8, !dbg !842
  %23 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !842
  store i64 %21, ptr %23, align 8, !dbg !842
  br label %bb10, !dbg !843

bb1:                                              ; preds = %start
  br i1 %zeroed, label %bb3, label %bb4, !dbg !844

bb10:                                             ; preds = %bb9, %bb7, %bb2
  %24 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !845
  %25 = load ptr, ptr %24, align 8, !dbg !845, !noundef !23
  %26 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !845
  %27 = load i64, ptr %26, align 8, !dbg !845
  %28 = insertvalue { ptr, i64 } poison, ptr %25, 0, !dbg !845
  %29 = insertvalue { ptr, i64 } %28, i64 %27, 1, !dbg !845
  ret { ptr, i64 } %29, !dbg !845

bb4:                                              ; preds = %bb1
  store i64 %layout.1, ptr %layout.dbg.spill10, align 8, !dbg !846
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill10, metadata !605, metadata !DIExpression()), !dbg !847
  store ptr %layout.dbg.spill10, ptr %self.ref0.dbg.spill11, align 8, !dbg !846
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill11, metadata !848, metadata !DIExpression()), !dbg !851
  store ptr %layout.dbg.spill10, ptr %self.ref0.dbg.spill12, align 8, !dbg !846
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill12, metadata !853, metadata !DIExpression()), !dbg !856
  store i64 %layout.0, ptr %layout.dbg.spill13, align 8, !dbg !846
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill13, metadata !605, metadata !DIExpression()), !dbg !847
  store ptr %layout.dbg.spill13, ptr %self.ref0.dbg.spill14, align 8, !dbg !846
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill14, metadata !848, metadata !DIExpression()), !dbg !851
  store ptr %layout.dbg.spill13, ptr %self.ref0.dbg.spill15, align 8, !dbg !846
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill15, metadata !853, metadata !DIExpression()), !dbg !856
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill13, metadata !858, metadata !DIExpression()), !dbg !861
  %30 = load volatile i8, ptr @__rust_no_alloc_shim_is_unstable, align 1, !dbg !863
  store i8 %30, ptr %0, align 1, !dbg !863
  %_40 = load i8, ptr %0, align 1, !dbg !863, !noundef !23
  store i64 %layout.0, ptr %_44, align 8, !dbg !864
  %_45 = load i64, ptr %_44, align 8, !dbg !864, !range !466, !noundef !23
  %_46 = icmp uge i64 %_45, 1, !dbg !864
  %_47 = icmp ule i64 %_45, -9223372036854775808, !dbg !864
  %_48 = and i1 %_46, %_47, !dbg !864
  call void @llvm.assume(i1 %_48), !dbg !864
  %31 = call ptr @__rust_alloc(i64 %layout.1, i64 %_45) #15, !dbg !865
  store ptr %31, ptr %raw_ptr, align 8, !dbg !865
  br label %bb5, !dbg !866

bb3:                                              ; preds = %bb1
  store i64 %layout.1, ptr %layout.dbg.spill16, align 8, !dbg !867
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill16, metadata !868, metadata !DIExpression()), !dbg !871
  store ptr %layout.dbg.spill16, ptr %self.ref0.dbg.spill17, align 8, !dbg !867
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill17, metadata !873, metadata !DIExpression()), !dbg !876
  store ptr %layout.dbg.spill16, ptr %self.ref0.dbg.spill18, align 8, !dbg !867
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill18, metadata !878, metadata !DIExpression()), !dbg !881
  store i64 %layout.0, ptr %layout.dbg.spill19, align 8, !dbg !867
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill19, metadata !868, metadata !DIExpression()), !dbg !871
  store ptr %layout.dbg.spill19, ptr %self.ref0.dbg.spill20, align 8, !dbg !867
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill20, metadata !873, metadata !DIExpression()), !dbg !876
  store ptr %layout.dbg.spill19, ptr %self.ref0.dbg.spill21, align 8, !dbg !867
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill21, metadata !878, metadata !DIExpression()), !dbg !881
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill19, metadata !883, metadata !DIExpression()), !dbg !886
  store i64 %layout.0, ptr %_35, align 8, !dbg !888
  %_36 = load i64, ptr %_35, align 8, !dbg !888, !range !466, !noundef !23
  %_37 = icmp uge i64 %_36, 1, !dbg !888
  %_38 = icmp ule i64 %_36, -9223372036854775808, !dbg !888
  %_39 = and i1 %_37, %_38, !dbg !888
  call void @llvm.assume(i1 %_39), !dbg !888
  %32 = call ptr @__rust_alloc_zeroed(i64 %layout.1, i64 %_36) #15, !dbg !889
  store ptr %32, ptr %raw_ptr, align 8, !dbg !889
  br label %bb5, !dbg !866

bb5:                                              ; preds = %bb3, %bb4
  %ptr22 = load ptr, ptr %raw_ptr, align 8, !dbg !890, !noundef !23
  store ptr %ptr22, ptr %ptr.dbg.spill23, align 8, !dbg !890
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !891, metadata !DIExpression()), !dbg !897
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !898, metadata !DIExpression()), !dbg !901
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !903, metadata !DIExpression()), !dbg !906
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !908, metadata !DIExpression()), !dbg !911
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !913, metadata !DIExpression()), !dbg !916
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !918, metadata !DIExpression()), !dbg !921
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !923, metadata !DIExpression()), !dbg !927
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !930, metadata !DIExpression()), !dbg !933
  %_52 = ptrtoint ptr %ptr22 to i64, !dbg !935
  %_50 = icmp eq i64 %_52, 0, !dbg !936
  %_49 = xor i1 %_50, true, !dbg !937
  br i1 %_49, label %bb14, label %bb15, !dbg !937

bb15:                                             ; preds = %bb5
  store ptr null, ptr %self7, align 8, !dbg !938
  br label %bb16, !dbg !939

bb14:                                             ; preds = %bb5
  store ptr %ptr22, ptr %_51, align 8, !dbg !940
  %33 = load ptr, ptr %_51, align 8, !dbg !941, !nonnull !23, !noundef !23
  store ptr %33, ptr %self7, align 8, !dbg !941
  br label %bb16, !dbg !939

bb16:                                             ; preds = %bb14, %bb15
  %34 = load ptr, ptr %self7, align 8, !dbg !942, !noundef !23
  %35 = ptrtoint ptr %34 to i64, !dbg !942
  %36 = icmp eq i64 %35, 0, !dbg !942
  %_56 = select i1 %36, i64 0, i64 1, !dbg !942
  %37 = icmp eq i64 %_56, 0, !dbg !943
  br i1 %37, label %bb17, label %bb18, !dbg !943

bb17:                                             ; preds = %bb16
  store ptr null, ptr %self6, align 8, !dbg !944
  br label %bb19, !dbg !945

bb18:                                             ; preds = %bb16
  %v = load ptr, ptr %self7, align 8, !dbg !946, !nonnull !23, !noundef !23
  store ptr %v, ptr %v.dbg.spill, align 8, !dbg !946
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill, metadata !643, metadata !DIExpression()), !dbg !947
  store ptr %v, ptr %self6, align 8, !dbg !948
  br label %bb19, !dbg !949

bb19:                                             ; preds = %bb18, %bb17
  %38 = load ptr, ptr %self6, align 8, !dbg !950, !noundef !23
  %39 = ptrtoint ptr %38 to i64, !dbg !950
  %40 = icmp eq i64 %39, 0, !dbg !950
  %_58 = select i1 %40, i64 1, i64 0, !dbg !950
  %41 = icmp eq i64 %_58, 0, !dbg !951
  br i1 %41, label %bb21, label %bb20, !dbg !951

bb21:                                             ; preds = %bb19
  %v24 = load ptr, ptr %self6, align 8, !dbg !952, !nonnull !23, !noundef !23
  store ptr %v24, ptr %v.dbg.spill25, align 8, !dbg !952
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill25, metadata !673, metadata !DIExpression()), !dbg !953
  store ptr %v24, ptr %_8, align 8, !dbg !954
  br label %bb6, !dbg !955

bb20:                                             ; preds = %bb19
  store ptr null, ptr %_8, align 8, !dbg !956
  br label %bb6, !dbg !957

bb6:                                              ; preds = %bb20, %bb21
  %42 = load ptr, ptr %_8, align 8, !dbg !676, !noundef !23
  %43 = ptrtoint ptr %42 to i64, !dbg !676
  %44 = icmp eq i64 %43, 0, !dbg !676
  %_12 = select i1 %44, i64 1, i64 0, !dbg !676
  %45 = icmp eq i64 %_12, 0, !dbg !676
  br i1 %45, label %bb7, label %bb9, !dbg !676

bb7:                                              ; preds = %bb6
  %ptr26 = load ptr, ptr %_8, align 8, !dbg !676, !nonnull !23, !noundef !23
  store ptr %ptr26, ptr %ptr.dbg.spill27, align 8, !dbg !676
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !542, metadata !DIExpression()), !dbg !958
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !564, metadata !DIExpression()), !dbg !959
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !754, metadata !DIExpression()), !dbg !960
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !961, metadata !DIExpression()), !dbg !964
  store ptr %ptr26, ptr %data.dbg.spill28, align 8, !dbg !966
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill28, metadata !760, metadata !DIExpression()), !dbg !967
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill28, metadata !968, metadata !DIExpression()), !dbg !971
  store ptr %ptr26, ptr %data_address.dbg.spill29, align 8, !dbg !973
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill29, metadata !766, metadata !DIExpression()), !dbg !974
  store ptr %ptr26, ptr %_65, align 8, !dbg !975
  %46 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 1, !dbg !975
  store i64 %layout.1, ptr %46, align 8, !dbg !975
  %47 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 0, !dbg !976
  %48 = load ptr, ptr %47, align 8, !dbg !976, !noundef !23
  %49 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 1, !dbg !976
  %50 = load i64, ptr %49, align 8, !dbg !976, !noundef !23
  %51 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 0, !dbg !976
  store ptr %48, ptr %51, align 8, !dbg !976
  %52 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 1, !dbg !976
  store i64 %50, ptr %52, align 8, !dbg !976
  %53 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 0, !dbg !976
  %ptr.030 = load ptr, ptr %53, align 8, !dbg !976, !noundef !23
  %54 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 1, !dbg !976
  %ptr.131 = load i64, ptr %54, align 8, !dbg !976, !noundef !23
  %55 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill32, i32 0, i32 0, !dbg !976
  store ptr %ptr.030, ptr %55, align 8, !dbg !976
  %56 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill32, i32 0, i32 1, !dbg !976
  store i64 %ptr.131, ptr %56, align 8, !dbg !976
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !977, metadata !DIExpression()), !dbg !980
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !982, metadata !DIExpression()), !dbg !986
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !989, metadata !DIExpression()), !dbg !992
  %57 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !994
  store ptr %ptr.030, ptr %57, align 8, !dbg !994
  %58 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !994
  store i64 %ptr.131, ptr %58, align 8, !dbg !994
  %59 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !995
  %60 = load ptr, ptr %59, align 8, !dbg !995, !nonnull !23, !noundef !23
  %61 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !995
  %62 = load i64, ptr %61, align 8, !dbg !995, !noundef !23
  %63 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !995
  store ptr %60, ptr %63, align 8, !dbg !995
  %64 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !995
  store i64 %62, ptr %64, align 8, !dbg !995
  br label %bb10, !dbg !996

bb9:                                              ; preds = %bb6
  store ptr null, ptr %_0, align 8, !dbg !997
  br label %bb10, !dbg !845

bb8:                                              ; No predecessors!
  unreachable, !dbg !676
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal align 1 ptr @"_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17h29a555ee34f5452fE"(ptr %raw) unnamed_addr #2 !dbg !998 {
start:
  %raw.dbg.spill = alloca ptr, align 8
  %_3 = alloca ptr, align 8
  %_2 = alloca ptr, align 8
  %_0 = alloca ptr, align 8
  %alloc.dbg.spill = alloca %"alloc::alloc::Global", align 1
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !1009, metadata !DIExpression()), !dbg !1018
  store ptr %raw, ptr %raw.dbg.spill, align 8, !dbg !1018
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !1006, metadata !DIExpression()), !dbg !1020
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !1015, metadata !DIExpression()), !dbg !1021
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !1022, metadata !DIExpression()), !dbg !1040
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !1042, metadata !DIExpression()), !dbg !1048
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !1050, metadata !DIExpression()), !dbg !1056
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !1059, metadata !DIExpression()), !dbg !1064
  store ptr %raw, ptr %_3, align 8, !dbg !1066
  %0 = load ptr, ptr %_3, align 8, !dbg !1067, !nonnull !23, !noundef !23
  store ptr %0, ptr %_2, align 8, !dbg !1067
  %1 = load ptr, ptr %_2, align 8, !dbg !1068, !nonnull !23, !noundef !23
  store ptr %1, ptr %_0, align 8, !dbg !1068
  %2 = load ptr, ptr %_0, align 8, !dbg !1069, !nonnull !23, !align !1070, !noundef !23
  ret ptr %2, !dbg !1069
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @"_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17hbcf440556c90edd3E"(ptr align 1 %b) unnamed_addr #2 !dbg !1071 {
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
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1075, metadata !DIExpression()), !dbg !1076
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1077, metadata !DIExpression()), !dbg !1089
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1091, metadata !DIExpression()), !dbg !1102
  store ptr %b.dbg.spill, ptr %src.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %src.ref0.dbg.spill, metadata !1104, metadata !DIExpression()), !dbg !1113
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1115, metadata !DIExpression()), !dbg !1121
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1123, metadata !DIExpression()), !dbg !1134
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !1088, metadata !DIExpression()), !dbg !1136
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !1100, metadata !DIExpression()), !dbg !1137
  store ptr %self, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1138, metadata !DIExpression()), !dbg !1147
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1148, metadata !DIExpression()), !dbg !1154
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1086, metadata !DIExpression()), !dbg !1156
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1157, metadata !DIExpression()), !dbg !1163
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1172, metadata !DIExpression()), !dbg !1175
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1177, metadata !DIExpression()), !dbg !1183
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !1086, metadata !DIExpression()), !dbg !1156
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !1172, metadata !DIExpression()), !dbg !1175
  store ptr %b, ptr %self, align 8, !dbg !1185
  %self1 = load ptr, ptr %self, align 8, !dbg !1135, !nonnull !23, !noundef !23
  store ptr %self1, ptr %self.dbg.spill2, align 8, !dbg !1135
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1148, metadata !DIExpression()), !dbg !1154
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1186, metadata !DIExpression()), !dbg !1189
  store ptr %self1, ptr %reference.dbg.spill, align 8, !dbg !1191
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !1170, metadata !DIExpression()), !dbg !1192
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !1193, metadata !DIExpression()), !dbg !1199
  store ptr %self1, ptr %leaked, align 8, !dbg !1201
  %_13 = load ptr, ptr %leaked, align 8, !dbg !1202, !noundef !23
  store ptr %_13, ptr %_2, align 8, !dbg !1203
  %_0 = load ptr, ptr %_2, align 8, !dbg !1090, !noundef !23
  ret ptr %_0, !dbg !1204
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17hcc0a9afab85c690cE"(ptr align 1 %self, ptr %ptr, i64 %layout.0, i64 %layout.1) unnamed_addr #2 !dbg !1205 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1209, metadata !DIExpression()), !dbg !1212
  store ptr %ptr, ptr %ptr.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1210, metadata !DIExpression()), !dbg !1213
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1214, metadata !DIExpression()), !dbg !1217
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0
  store i64 %layout.0, ptr %0, align 8
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1
  store i64 %layout.1, ptr %1, align 8
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !1211, metadata !DIExpression()), !dbg !1219
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1220, metadata !DIExpression()), !dbg !1223
  %2 = icmp eq i64 %layout.1, 0, !dbg !1225
  br i1 %2, label %bb2, label %bb1, !dbg !1225

bb2:                                              ; preds = %start
  br label %bb3, !dbg !1226

bb1:                                              ; preds = %start
  store ptr %ptr, ptr %ptr.dbg.spill1, align 8, !dbg !1227
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill1, metadata !1228, metadata !DIExpression()), !dbg !1234
  store i64 %layout.1, ptr %layout.dbg.spill2, align 8, !dbg !1236
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill2, metadata !1233, metadata !DIExpression()), !dbg !1237
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill3, align 8, !dbg !1236
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill3, metadata !1238, metadata !DIExpression()), !dbg !1241
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill4, align 8, !dbg !1236
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill4, metadata !1243, metadata !DIExpression()), !dbg !1246
  store i64 %layout.0, ptr %layout.dbg.spill5, align 8, !dbg !1236
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !1233, metadata !DIExpression()), !dbg !1237
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill6, align 8, !dbg !1236
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill6, metadata !1238, metadata !DIExpression()), !dbg !1241
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill7, align 8, !dbg !1236
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill7, metadata !1243, metadata !DIExpression()), !dbg !1246
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !1248, metadata !DIExpression()), !dbg !1251
  store i64 %layout.0, ptr %_8, align 8, !dbg !1253
  %_9 = load i64, ptr %_8, align 8, !dbg !1253, !range !466, !noundef !23
  %_10 = icmp uge i64 %_9, 1, !dbg !1253
  %_11 = icmp ule i64 %_9, -9223372036854775808, !dbg !1253
  %_12 = and i1 %_10, %_11, !dbg !1253
  call void @llvm.assume(i1 %_12), !dbg !1253
  call void @__rust_dealloc(ptr %ptr, i64 %layout.1, i64 %_9) #15, !dbg !1254
  br label %bb3, !dbg !1226

bb3:                                              ; preds = %bb1, %bb2
  ret void, !dbg !1255
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h987f88a667d86f24E"(ptr align 8 %self) unnamed_addr #2 !dbg !1256 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1262, metadata !DIExpression()), !dbg !1267
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !1265, metadata !DIExpression()), !dbg !1268
  store ptr %layout, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1269, metadata !DIExpression()), !dbg !1272
  call void @llvm.dbg.declare(metadata ptr %self1, metadata !1274, metadata !DIExpression()), !dbg !1277
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1293, metadata !DIExpression()), !dbg !1299
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1301, metadata !DIExpression()), !dbg !1307
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1309, metadata !DIExpression()), !dbg !1312
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1301, metadata !DIExpression()), !dbg !1307
  call void @llvm.dbg.declare(metadata ptr %unique.dbg.spill, metadata !1293, metadata !DIExpression()), !dbg !1299
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1263, metadata !DIExpression()), !dbg !1314
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1315, metadata !DIExpression()), !dbg !1318
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1291, metadata !DIExpression()), !dbg !1320
  %ptr = load ptr, ptr %self, align 8, !dbg !1321, !nonnull !23, !noundef !23
  store ptr %ptr, ptr %ptr.dbg.spill3, align 8, !dbg !1321
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1263, metadata !DIExpression()), !dbg !1314
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1315, metadata !DIExpression()), !dbg !1318
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1322, metadata !DIExpression()), !dbg !1325
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1291, metadata !DIExpression()), !dbg !1320
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1327, metadata !DIExpression()), !dbg !1333
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1335, metadata !DIExpression()), !dbg !1338
  store ptr %ptr, ptr %t.dbg.spill, align 8, !dbg !1340
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1341, metadata !DIExpression()), !dbg !1350
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1352, metadata !DIExpression()), !dbg !1357
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1359, metadata !DIExpression()), !dbg !1362
  store i64 8, ptr %1, align 8, !dbg !1364
  %_10 = load i64, ptr %1, align 8, !dbg !1364, !noundef !23
  store i64 1, ptr %0, align 8, !dbg !1365
  %_11 = load i64, ptr %0, align 8, !dbg !1365, !noundef !23
  store i64 %_10, ptr %size.dbg.spill, align 8, !dbg !1366
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1347, metadata !DIExpression()), !dbg !1367
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1368, metadata !DIExpression()), !dbg !1372
  store i64 %_11, ptr %align.dbg.spill, align 8, !dbg !1366
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1349, metadata !DIExpression()), !dbg !1374
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1371, metadata !DIExpression()), !dbg !1375
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1376, metadata !DIExpression()), !dbg !1379
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1381, metadata !DIExpression()), !dbg !1385
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1388, metadata !DIExpression()), !dbg !1392
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1394, metadata !DIExpression()), !dbg !1398
  %2 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1400
  store i64 %_10, ptr %2, align 8, !dbg !1400
  store i64 %_11, ptr %layout, align 8, !dbg !1400
  %3 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1401
  %_5 = load i64, ptr %3, align 8, !dbg !1401, !noundef !23
  %4 = icmp eq i64 %_5, 0, !dbg !1402
  br i1 %4, label %bb3, label %bb1, !dbg !1402

bb3:                                              ; preds = %start
  br label %bb4, !dbg !1403

bb1:                                              ; preds = %start
  store ptr %ptr, ptr %ptr.dbg.spill4, align 8, !dbg !1404
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1405, metadata !DIExpression()), !dbg !1408
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1410, metadata !DIExpression()), !dbg !1414
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1417, metadata !DIExpression()), !dbg !1420
  store ptr %ptr, ptr %self1, align 8, !dbg !1422
  %_22 = load ptr, ptr %self1, align 8, !dbg !1423, !noundef !23
  store ptr %_22, ptr %ptr.dbg.spill5, align 8, !dbg !1423
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1424, metadata !DIExpression()), !dbg !1430
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1432, metadata !DIExpression()), !dbg !1435
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1437, metadata !DIExpression()), !dbg !1441
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1444, metadata !DIExpression()), !dbg !1447
  store ptr %_22, ptr %unique, align 8, !dbg !1449
  %_27 = load ptr, ptr %unique, align 8, !dbg !1450, !noundef !23
  store ptr %_27, ptr %ptr.dbg.spill6, align 8, !dbg !1450
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1451, metadata !DIExpression()), !dbg !1454
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1456, metadata !DIExpression()), !dbg !1460
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1463, metadata !DIExpression()), !dbg !1466
  store ptr %_27, ptr %_8, align 8, !dbg !1468
  %5 = load ptr, ptr %_8, align 8, !dbg !1469, !nonnull !23, !noundef !23
  %6 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !1469
  %7 = load i64, ptr %6, align 8, !dbg !1469, !range !466, !noundef !23
  %8 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1469
  %9 = load i64, ptr %8, align 8, !dbg !1469, !noundef !23
  call void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17hcc0a9afab85c690cE"(ptr align 1 %self, ptr %5, i64 %7, i64 %9), !dbg !1469
  br label %bb4, !dbg !1403

bb4:                                              ; preds = %bb1, %bb3
  ret void, !dbg !1470
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN35b55_memchr_return_derived_alias_uaf4main17h6a80b32883bb9120E() unnamed_addr #1 personality ptr @rust_eh_personality !dbg !1471 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %1 = alloca i64, align 8
  %x.i = alloca [8 x i8], align 1
  %self.dbg.spill.i = alloca ptr, align 8
  %returned.dbg.spill = alloca ptr, align 8
  %base.dbg.spill = alloca ptr, align 8
  %_3 = alloca [8 x i8], align 1
  %2 = getelementptr inbounds [8 x i8], ptr %_3, i64 0, i64 0, !dbg !1479
  store i8 65, ptr %2, align 1, !dbg !1479
  %3 = getelementptr inbounds [8 x i8], ptr %_3, i64 0, i64 1, !dbg !1479
  store i8 66, ptr %3, align 1, !dbg !1479
  %4 = getelementptr inbounds [8 x i8], ptr %_3, i64 0, i64 2, !dbg !1479
  store i8 67, ptr %4, align 1, !dbg !1479
  %5 = getelementptr inbounds [8 x i8], ptr %_3, i64 0, i64 3, !dbg !1479
  store i8 0, ptr %5, align 1, !dbg !1479
  %6 = getelementptr inbounds [8 x i8], ptr %_3, i64 0, i64 4, !dbg !1479
  store i8 1, ptr %6, align 1, !dbg !1479
  %7 = getelementptr inbounds [8 x i8], ptr %_3, i64 0, i64 5, !dbg !1479
  store i8 2, ptr %7, align 1, !dbg !1479
  %8 = getelementptr inbounds [8 x i8], ptr %_3, i64 0, i64 6, !dbg !1479
  store i8 3, ptr %8, align 1, !dbg !1479
  %9 = getelementptr inbounds [8 x i8], ptr %_3, i64 0, i64 7, !dbg !1479
  store i8 4, ptr %9, align 1, !dbg !1479
  %10 = load i64, ptr %_3, align 1, !dbg !1480
  store i64 %10, ptr %1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %x.i, ptr align 8 %1, i64 8, i1 false)
  call void @llvm.dbg.declare(metadata ptr %x.i, metadata !1481, metadata !DIExpression()), !dbg !1487
  %_4.i = invoke ptr @_ZN5alloc5alloc15exchange_malloc17h8c43d54e6fd71b2dE(i64 8, i64 1)
          to label %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h4c0bae588791376dE.exit" unwind label %cleanup.i, !dbg !1489

cleanup.i:                                        ; preds = %start
  %11 = landingpad { ptr, i32 }
          cleanup
  %12 = extractvalue { ptr, i32 } %11, 0
  %13 = extractvalue { ptr, i32 } %11, 1
  store ptr %12, ptr %0, align 8
  %14 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1
  store i32 %13, ptr %14, align 8
  %15 = load ptr, ptr %0, align 8, !dbg !1490, !noundef !23
  %16 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !1490
  %17 = load i32, ptr %16, align 8, !dbg !1490, !noundef !23
  %18 = insertvalue { ptr, i32 } poison, ptr %15, 0, !dbg !1490
  %19 = insertvalue { ptr, i32 } %18, i32 %17, 1, !dbg !1490
  resume { ptr, i32 } %19, !dbg !1490

"_ZN5alloc5boxed12Box$LT$T$GT$3new17h4c0bae588791376dE.exit": ; preds = %start
  %20 = load <8 x i8>, ptr %x.i, align 1, !dbg !1491
  store <8 x i8> %20, ptr %_4.i, align 1, !dbg !1491
  %base = call ptr @"_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17hbcf440556c90edd3E"(ptr align 1 %_4.i), !dbg !1492
  store ptr %base, ptr %base.dbg.spill, align 8, !dbg !1492
  call void @llvm.dbg.declare(metadata ptr %base.dbg.spill, metadata !1475, metadata !DIExpression()), !dbg !1493
  store ptr %base, ptr %self.dbg.spill.i, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill.i, metadata !1494, metadata !DIExpression()), !dbg !1501
  %returned = call ptr @memchr(ptr %base, i32 66, i64 8), !dbg !1503
  store ptr %returned, ptr %returned.dbg.spill, align 8, !dbg !1503
  call void @llvm.dbg.declare(metadata ptr %returned.dbg.spill, metadata !1477, metadata !DIExpression()), !dbg !1504
  %_10 = call zeroext i1 @"_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h292a37209d466147E"(ptr %returned), !dbg !1505
  %_9 = xor i1 %_10, true, !dbg !1506
  br i1 %_9, label %bb6, label %bb9, !dbg !1506

bb9:                                              ; preds = %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h4c0bae588791376dE.exit"
  %_20 = call align 1 ptr @"_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17h29a555ee34f5452fE"(ptr %base), !dbg !1507
  call void @_ZN4core3mem4drop17h80068122fe2dd293E(ptr align 1 %_20), !dbg !1508
  br label %bb11, !dbg !1508

bb6:                                              ; preds = %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h4c0bae588791376dE.exit"
  %_13 = call align 1 ptr @"_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17h29a555ee34f5452fE"(ptr %base), !dbg !1509
  call void @_ZN4core3mem4drop17h80068122fe2dd293E(ptr align 1 %_13), !dbg !1510
  %_16 = load i8, ptr %returned, align 1, !dbg !1511, !noundef !23
  %_15 = call i8 @_ZN4core4hint9black_box17h064d441445e7b64eE(i8 %_16), !dbg !1512
  br label %bb11, !dbg !1512

bb11:                                             ; preds = %bb6, %bb9
  ret void, !dbg !1513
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

; Function Attrs: nonlazybind uwtable
declare ptr @memchr(ptr, i32, i64) unnamed_addr #1

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #11 {
top:
  %2 = load volatile i8, ptr @__rustc_debug_gdb_scripts_section__, align 1
  %3 = sext i32 %0 to i64
  %4 = call i64 @_ZN3std2rt10lang_start17h6b63ff88c43ad09aE(ptr @_ZN35b55_memchr_return_derived_alias_uaf4main17h6a80b32883bb9120E, i64 %3, ptr %1, i8 0)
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
!31 = !DIFile(filename: "src/main.rs/@/5b5s479t2glhcjgs", directory: "/tmp/project")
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
!110 = distinct !DISubprogram(name: "__rust_begin_short_backtrace<fn(), ()>", linkageName: "_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h1953cb01a41960b2E", scope: !112, file: !111, line: 131, type: !114, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !120, retainedNodes: !116)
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
!124 = distinct !DISubprogram(name: "black_box<()>", linkageName: "_ZN4core4hint9black_box17hc2cdf0ccf39fae3bE", scope: !126, file: !125, line: 292, type: !127, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !130, retainedNodes: !129)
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
!137 = !{i32 342030}
!138 = !DILocation(line: 141, column: 2, scope: !110)
!139 = distinct !DISubprogram(name: "lang_start<()>", linkageName: "_ZN3std2rt10lang_start17h6b63ff88c43ad09aE", scope: !16, file: !140, line: 159, type: !141, scopeLine: 159, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !130, retainedNodes: !146)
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
!162 = distinct !DISubprogram(name: "{closure#0}<()>", linkageName: "_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hfe496c17ae9f23d7E", scope: !15, file: !140, line: 166, type: !163, scopeLine: 166, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !130, retainedNodes: !167)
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
!173 = distinct !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217h9530851626f70838E", scope: !175, file: !174, line: 1888, type: !186, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !188, retainedNodes: !189)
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
!188 = !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217h9530851626f70838E", scope: !175, file: !174, line: 1888, type: !186, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!189 = !{!172}
!190 = !DILocation(line: 1888, column: 19, scope: !173, inlinedAt: !191)
!191 = !DILocation(line: 166, column: 92, scope: !162)
!192 = !DILocalVariable(name: "self", scope: !193, file: !194, line: 593, type: !200, align: 8)
!193 = distinct !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217h22e44f0b5f0e382cE", scope: !179, file: !194, line: 593, type: !195, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !198, retainedNodes: !199)
!194 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys/unix/process/process_common.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc99ea2d03ef7296b61bb7763bd7a561")
!195 = !DISubroutineType(types: !196)
!196 = !{!165, !197}
!197 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::sys::unix::process::process_common::ExitCode", baseType: !179, size: 64, align: 64, dwarfAddressSpace: 0)
!198 = !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217h22e44f0b5f0e382cE", scope: !179, file: !194, line: 593, type: !195, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!199 = !{!192}
!200 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::sys::unix::process::process_common::ExitCode", baseType: !179, size: 64, align: 64, dwarfAddressSpace: 0)
!201 = !DILocation(line: 593, column: 19, scope: !193, inlinedAt: !202)
!202 = !DILocation(line: 1889, column: 16, scope: !173, inlinedAt: !191)
!203 = !DILocation(line: 594, column: 9, scope: !193, inlinedAt: !202)
!204 = !DILocation(line: 166, column: 100, scope: !162)
!205 = distinct !DISubprogram(name: "drop<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN4core3mem4drop17h80068122fe2dd293E", scope: !207, file: !206, line: 987, type: !208, scopeLine: 987, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !216, retainedNodes: !214)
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
!221 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h462e535f367d20a9E", scope: !223, file: !222, line: 250, type: !226, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !232, retainedNodes: !229)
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
!236 = distinct !DISubprogram(name: "call_once<fn(), ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17h6d2c8a4da6a2d838E", scope: !223, file: !222, line: 250, type: !114, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !240, retainedNodes: !237)
!237 = !{!238, !239}
!238 = !DILocalVariable(arg: 1, scope: !236, file: !222, line: 250, type: !20)
!239 = !DILocalVariable(arg: 2, scope: !236, file: !222, line: 250, type: !7)
!240 = !{!241, !234}
!241 = !DITemplateTypeParameter(name: "Self", type: !20)
!242 = !DILocation(line: 250, column: 5, scope: !236)
!243 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17hc67a96e69b81dea3E", scope: !223, file: !222, line: 250, type: !244, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !232, retainedNodes: !246)
!244 = !DISubroutineType(types: !245)
!245 = !{!165, !14}
!246 = !{!247, !248}
!247 = !DILocalVariable(arg: 1, scope: !243, file: !222, line: 250, type: !14)
!248 = !DILocalVariable(arg: 2, scope: !243, file: !222, line: 250, type: !7)
!249 = !DILocation(line: 250, column: 5, scope: !243)
!250 = distinct !DISubprogram(name: "drop_in_place<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17h66323999402f87b1E", scope: !42, file: !251, line: 497, type: !252, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !216, retainedNodes: !255)
!251 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "dfdd5a2e45dc68ca91fd8b633881a6d6")
!252 = !DISubroutineType(types: !253)
!253 = !{null, !254}
!254 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::boxed::Box<[u8; 8], alloc::alloc::Global>", baseType: !210, size: 64, align: 64, dwarfAddressSpace: 0)
!255 = !{!256}
!256 = !DILocalVariable(arg: 1, scope: !250, file: !251, line: 497, type: !254)
!257 = !DILocation(line: 497, column: 1, scope: !250)
!258 = distinct !DISubprogram(name: "is_null<core::ffi::c_void>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h292a37209d466147E", scope: !260, file: !259, line: 34, type: !262, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !268, retainedNodes: !266)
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
!273 = distinct !DISubprogram(name: "runtime_impl", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null12runtime_impl17h02646704a85e1779E", scope: !274, file: !259, line: 36, type: !275, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !278)
!274 = !DINamespace(name: "is_null", scope: !260)
!275 = !DISubroutineType(types: !276)
!276 = !{!264, !277}
!277 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut u8", baseType: !36, size: 64, align: 64, dwarfAddressSpace: 0)
!278 = !{!272}
!279 = !DILocation(line: 36, column: 25, scope: !273, inlinedAt: !280)
!280 = !DILocation(line: 51, column: 18, scope: !258)
!281 = !DILocalVariable(name: "self", arg: 1, scope: !282, file: !259, line: 210, type: !277)
!282 = distinct !DISubprogram(name: "addr<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4addr17ha15a6f4d15ada367E", scope: !260, file: !259, line: 210, type: !283, scopeLine: 210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !285)
!283 = !DISubroutineType(types: !284)
!284 = !{!9, !277}
!285 = !{!281}
!286 = !{!287}
!287 = !DITemplateTypeParameter(name: "T", type: !36)
!288 = !DILocation(line: 210, column: 17, scope: !282, inlinedAt: !289)
!289 = !DILocation(line: 37, column: 17, scope: !273, inlinedAt: !280)
!290 = !DILocalVariable(name: "self", arg: 1, scope: !291, file: !259, line: 58, type: !277)
!291 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17hcad3affa512eb987E", scope: !260, file: !259, line: 58, type: !292, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !296, retainedNodes: !295)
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
!303 = distinct !DISubprogram(name: "drop_in_place<std::rt::lang_start::{closure_env#0}<()>>", linkageName: "_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hba270c2e1abf1107E", scope: !42, file: !251, line: 497, type: !304, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !308, retainedNodes: !306)
!304 = !DISubroutineType(types: !305)
!305 = !{null, !228}
!306 = !{!307}
!307 = !DILocalVariable(arg: 1, scope: !303, file: !251, line: 497, type: !228)
!308 = !{!309}
!309 = !DITemplateTypeParameter(name: "T", type: !14)
!310 = !DILocation(line: 497, column: 1, scope: !303)
!311 = distinct !DISubprogram(name: "black_box<u8>", linkageName: "_ZN4core4hint9black_box17h064d441445e7b64eE", scope: !126, file: !125, line: 292, type: !312, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !314)
!312 = !DISubroutineType(types: !313)
!313 = !{!36, !36}
!314 = !{!315}
!315 = !DILocalVariable(name: "dummy", arg: 1, scope: !311, file: !125, line: 292, type: !36)
!316 = !DILocation(line: 292, column: 27, scope: !311)
!317 = !DILocation(line: 293, column: 5, scope: !311)
!318 = !DILocation(line: 294, column: 2, scope: !311)
!319 = distinct !DISubprogram(name: "report", linkageName: "_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h024c566c10275286E", scope: !320, file: !174, line: 2252, type: !321, scopeLine: 2252, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !323)
!320 = !DINamespace(name: "{impl#53}", scope: !176)
!321 = !DISubroutineType(types: !322)
!322 = !{!175, !7}
!323 = !{!324, !325}
!324 = !DILocalVariable(name: "self", scope: !319, file: !174, line: 2252, type: !7, align: 1)
!325 = !DILocalVariable(arg: 1, scope: !319, file: !174, line: 2252, type: !7)
!326 = !DILocation(line: 2252, column: 15, scope: !319)
!327 = !DILocation(line: 2254, column: 6, scope: !319)
!328 = distinct !DISubprogram(name: "exchange_malloc", linkageName: "_ZN5alloc5alloc15exchange_malloc17h8c43d54e6fd71b2dE", scope: !330, file: !329, line: 328, type: !332, scopeLine: 328, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !334)
!329 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/alloc.rs", directory: "", checksumkind: CSK_MD5, checksum: "32e6a138584dd961a3642ece9b031484")
!330 = !DINamespace(name: "alloc", scope: !331)
!331 = !DINamespace(name: "alloc", scope: null)
!332 = !DISubroutineType(types: !333)
!333 = !{!277, !9, !9}
!334 = !{!335, !336, !337, !348}
!335 = !DILocalVariable(name: "size", arg: 1, scope: !328, file: !329, line: 328, type: !9)
!336 = !DILocalVariable(name: "align", arg: 2, scope: !328, file: !329, line: 328, type: !9)
!337 = !DILocalVariable(name: "layout", scope: !338, file: !329, line: 329, type: !339, align: 8)
!338 = distinct !DILexicalBlock(scope: !328, file: !329, line: 329, column: 5)
!339 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Layout", scope: !340, file: !2, size: 128, align: 64, elements: !342, templateParams: !23, identifier: "e572e2d8e4a66b3b4c62801a14a42022")
!340 = !DINamespace(name: "layout", scope: !341)
!341 = !DINamespace(name: "alloc", scope: !35)
!342 = !{!343, !344}
!343 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !339, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!344 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !339, file: !2, baseType: !345, size: 64, align: 64)
!345 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Alignment", scope: !41, file: !2, size: 64, align: 64, elements: !346, templateParams: !23, identifier: "53e7465057f5059f4d4815ecaef0aed4")
!346 = !{!347}
!347 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !345, file: !2, baseType: !40, size: 64, align: 64)
!348 = !DILocalVariable(name: "ptr", scope: !349, file: !329, line: 331, type: !350, align: 8)
!349 = distinct !DILexicalBlock(scope: !338, file: !329, line: 331, column: 9)
!350 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<[u8]>", scope: !351, file: !2, size: 128, align: 64, elements: !352, templateParams: !286, identifier: "ea95251820f559e0bdd42ec243da4f79")
!351 = !DINamespace(name: "non_null", scope: !42)
!352 = !{!353}
!353 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !350, file: !2, baseType: !354, size: 128, align: 64)
!354 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*const [u8]", file: !2, size: 128, align: 64, elements: !355, templateParams: !23, identifier: "a329dffc2f36de2e98a77091932cf429")
!355 = !{!356, !358}
!356 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !354, file: !2, baseType: !357, size: 64, align: 64)
!357 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !36, size: 64, align: 64, dwarfAddressSpace: 0)
!358 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !354, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!359 = !DILocation(line: 240, column: 17, scope: !360, inlinedAt: !387)
!360 = distinct !DISubprogram(name: "allocate", linkageName: "_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$8allocate17h3ce8fedc4810317eE", scope: !361, file: !329, line: 240, type: !362, scopeLine: 240, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !384)
!361 = !DINamespace(name: "{impl#1}", scope: !330)
!362 = !DISubroutineType(types: !363)
!363 = !{!364, !382, !339}
!364 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::ptr::non_null::NonNull<[u8]>, core::alloc::AllocError>", scope: !365, file: !2, size: 128, align: 64, elements: !366, templateParams: !23, identifier: "470de7d6de9fbee3663d1e141671a6e")
!365 = !DINamespace(name: "result", scope: !35)
!366 = !{!367}
!367 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !364, file: !2, size: 128, align: 64, elements: !368, templateParams: !23, identifier: "51aed2fc79160140893dd6b7deb9b642", discriminator: !381)
!368 = !{!369, !377}
!369 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !367, file: !2, baseType: !370, size: 128, align: 64)
!370 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !364, file: !2, size: 128, align: 64, elements: !371, templateParams: !373, identifier: "5f970237e6f55a03c8a6d5e546051fe2")
!371 = !{!372}
!372 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !370, file: !2, baseType: !350, size: 128, align: 64)
!373 = !{!374, !375}
!374 = !DITemplateTypeParameter(name: "T", type: !350)
!375 = !DITemplateTypeParameter(name: "E", type: !376)
!376 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AllocError", scope: !341, file: !2, align: 8, elements: !23, identifier: "4a206373d5ca551dd28e3255f57855ed")
!377 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !367, file: !2, baseType: !378, size: 128, align: 64, extraData: i128 0)
!378 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !364, file: !2, size: 128, align: 64, elements: !379, templateParams: !373, identifier: "1daada0c240980d7c5e9605bf575cfcd")
!379 = !{!380}
!380 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !378, file: !2, baseType: !376, align: 8)
!381 = !DIDerivedType(tag: DW_TAG_member, scope: !364, file: !2, baseType: !43, size: 64, align: 64, flags: DIFlagArtificial)
!382 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::alloc::Global", baseType: !383, size: 64, align: 64, dwarfAddressSpace: 0)
!383 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Global", scope: !330, file: !2, align: 8, elements: !23, identifier: "88df75db01bbb9c13c65e01a4721ecc")
!384 = !{!385, !386}
!385 = !DILocalVariable(name: "self", scope: !360, file: !329, line: 240, type: !382, align: 8)
!386 = !DILocalVariable(name: "layout", arg: 2, scope: !360, file: !329, line: 240, type: !339)
!387 = !DILocation(line: 330, column: 18, scope: !338)
!388 = !DILocation(line: 328, column: 27, scope: !328)
!389 = !DILocalVariable(name: "size", arg: 1, scope: !390, file: !391, line: 118, type: !9)
!390 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h628379f31bcedfe2E", scope: !339, file: !391, line: 118, type: !392, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !394, retainedNodes: !395)
!391 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/alloc/layout.rs", directory: "", checksumkind: CSK_MD5, checksum: "d613bdab018a93b8c272cd9c9695c075")
!392 = !DISubroutineType(types: !393)
!393 = !{!339, !9, !9}
!394 = !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h628379f31bcedfe2E", scope: !339, file: !391, line: 118, type: !392, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!395 = !{!389, !396}
!396 = !DILocalVariable(name: "align", arg: 2, scope: !390, file: !391, line: 118, type: !9)
!397 = !DILocation(line: 118, column: 51, scope: !390, inlinedAt: !398)
!398 = !DILocation(line: 329, column: 27, scope: !328)
!399 = !DILocation(line: 328, column: 40, scope: !328)
!400 = !DILocation(line: 118, column: 64, scope: !390, inlinedAt: !398)
!401 = !DILocalVariable(name: "align", arg: 1, scope: !402, file: !403, line: 77, type: !9)
!402 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h499a64ef351c6841E", scope: !345, file: !403, line: 77, type: !404, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !406, retainedNodes: !407)
!403 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/alignment.rs", directory: "", checksumkind: CSK_MD5, checksum: "09998dabf99f2d06bc79b524351f25b6")
!404 = !DISubroutineType(types: !405)
!405 = !{!345, !9}
!406 = !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h499a64ef351c6841E", scope: !345, file: !403, line: 77, type: !404, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!407 = !{!401}
!408 = !DILocation(line: 77, column: 39, scope: !402, inlinedAt: !409)
!409 = !DILocation(line: 120, column: 40, scope: !390, inlinedAt: !398)
!410 = !DILocalVariable(name: "align", arg: 1, scope: !411, file: !403, line: 80, type: !9)
!411 = !DILexicalBlockFile(scope: !412, file: !403, discriminator: 0)
!412 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !414, file: !413, line: 2507, type: !416, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !418)
!413 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/intrinsics.rs", directory: "", checksumkind: CSK_MD5, checksum: "7539ce1ad5cc4da50c7ebea7f944cff0")
!414 = !DINamespace(name: "new_unchecked", scope: !415)
!415 = !DINamespace(name: "{impl#0}", scope: !41)
!416 = !DISubroutineType(types: !417)
!417 = !{null, !9}
!418 = !{!410}
!419 = !DILocation(line: 80, column: 13, scope: !411, inlinedAt: !420)
!420 = !DILocation(line: 2519, column: 13, scope: !421, inlinedAt: !409)
!421 = !DILexicalBlockFile(scope: !402, file: !413, discriminator: 0)
!422 = !DILocalVariable(name: "self", arg: 1, scope: !423, file: !424, line: 1267, type: !9)
!423 = !DILexicalBlockFile(scope: !425, file: !424, discriminator: 0)
!424 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "485b7f1260dde1d93a4b675baf0b06e5")
!425 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !427, file: !426, line: 2169, type: !429, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !431)
!426 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/uint_macros.rs", directory: "", checksumkind: CSK_MD5, checksum: "9f9a8c2611080e433b531f707b01187e")
!427 = !DINamespace(name: "{impl#11}", scope: !428)
!428 = !DINamespace(name: "num", scope: !35)
!429 = !DISubroutineType(types: !430)
!430 = !{!264, !9}
!431 = !{!422}
!432 = !DILocation(line: 1267, column: 5, scope: !423, inlinedAt: !433)
!433 = !DILocation(line: 82, column: 41, scope: !411, inlinedAt: !420)
!434 = !DILocalVariable(name: "self", arg: 1, scope: !435, file: !424, line: 1267, type: !9)
!435 = !DILexicalBlockFile(scope: !436, file: !424, discriminator: 0)
!436 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !427, file: !426, line: 106, type: !437, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !440)
!437 = !DISubroutineType(types: !438)
!438 = !{!439, !9}
!439 = !DIBasicType(name: "u32", size: 32, encoding: DW_ATE_unsigned)
!440 = !{!434}
!441 = !DILocation(line: 1267, column: 5, scope: !435, inlinedAt: !442)
!442 = !DILocation(line: 2170, column: 18, scope: !425, inlinedAt: !433)
!443 = !DILocation(line: 329, column: 9, scope: !338)
!444 = !DILocation(line: 240, column: 24, scope: !360, inlinedAt: !387)
!445 = !DILocalVariable(name: "self", arg: 1, scope: !446, file: !447, line: 325, type: !448)
!446 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h579035b218fd126bE", scope: !448, file: !447, line: 325, type: !451, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, declaration: !453, retainedNodes: !454)
!447 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/non_null.rs", directory: "", checksumkind: CSK_MD5, checksum: "40b742b4ed978e8adca19e7a6eff23dc")
!448 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<u8>", scope: !351, file: !2, size: 64, align: 64, elements: !449, templateParams: !286, identifier: "90e58bc23055dca9c3925004006e86")
!449 = !{!450}
!450 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !448, file: !2, baseType: !145, size: 64, align: 64)
!451 = !DISubroutineType(types: !452)
!452 = !{!277, !448}
!453 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h579035b218fd126bE", scope: !448, file: !447, line: 325, type: !451, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !286)
!454 = !{!445}
!455 = !DILocation(line: 325, column: 25, scope: !446, inlinedAt: !456)
!456 = !DILocation(line: 582, column: 32, scope: !457, inlinedAt: !463)
!457 = distinct !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$10as_mut_ptr17h6c4a54003e997f4cE", scope: !350, file: !447, line: 581, type: !458, scopeLine: 581, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, declaration: !460, retainedNodes: !461)
!458 = !DISubroutineType(types: !459)
!459 = !{!277, !350}
!460 = !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$10as_mut_ptr17h6c4a54003e997f4cE", scope: !350, file: !447, line: 581, type: !458, scopeLine: 581, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !286)
!461 = !{!462}
!462 = !DILocalVariable(name: "self", arg: 1, scope: !457, file: !447, line: 581, type: !350)
!463 = !DILocation(line: 331, column: 24, scope: !349)
!464 = !DILocation(line: 120, column: 18, scope: !390, inlinedAt: !398)
!465 = !DILocation(line: 241, column: 9, scope: !360, inlinedAt: !387)
!466 = !{i64 1, i64 -9223372036854775807}
!467 = !DILocation(line: 330, column: 11, scope: !338)
!468 = !DILocation(line: 330, column: 5, scope: !338)
!469 = !DILocation(line: 331, column: 12, scope: !338)
!470 = !DILocation(line: 331, column: 12, scope: !349)
!471 = !DILocation(line: 581, column: 29, scope: !457, inlinedAt: !463)
!472 = !DILocalVariable(name: "self", arg: 1, scope: !473, file: !447, line: 561, type: !350)
!473 = distinct !DISubprogram(name: "as_non_null_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$15as_non_null_ptr17h8f66cf3e3f6ab209E", scope: !350, file: !447, line: 561, type: !474, scopeLine: 561, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, declaration: !476, retainedNodes: !477)
!474 = !DISubroutineType(types: !475)
!475 = !{!448, !350}
!476 = !DISubprogram(name: "as_non_null_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$15as_non_null_ptr17h8f66cf3e3f6ab209E", scope: !350, file: !447, line: 561, type: !474, scopeLine: 561, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !286)
!477 = !{!472}
!478 = !DILocation(line: 561, column: 34, scope: !473, inlinedAt: !479)
!479 = !DILocation(line: 582, column: 14, scope: !457, inlinedAt: !463)
!480 = !DILocalVariable(name: "self", arg: 1, scope: !481, file: !447, line: 325, type: !350)
!481 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17ha3baed9964767b90E", scope: !350, file: !447, line: 325, type: !482, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, declaration: !488, retainedNodes: !489)
!482 = !DISubroutineType(types: !483)
!483 = !{!484, !350}
!484 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*mut [u8]", file: !2, size: 128, align: 64, elements: !485, templateParams: !23, identifier: "bd558e033735f213c244d7572860f8f0")
!485 = !{!486, !487}
!486 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !484, file: !2, baseType: !357, size: 64, align: 64)
!487 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !484, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!488 = !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17ha3baed9964767b90E", scope: !350, file: !447, line: 325, type: !482, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !286)
!489 = !{!480}
!490 = !DILocation(line: 325, column: 25, scope: !481, inlinedAt: !491)
!491 = !DILocation(line: 563, column: 46, scope: !473, inlinedAt: !479)
!492 = !DILocation(line: 326, column: 9, scope: !481, inlinedAt: !491)
!493 = !DILocalVariable(name: "self", arg: 1, scope: !494, file: !259, line: 2015, type: !484)
!494 = distinct !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr7mut_ptr41_$LT$impl$u20$$BP$mut$u20$$u5b$T$u5d$$GT$10as_mut_ptr17h7bf5c8553324dde2E", scope: !495, file: !259, line: 2015, type: !496, scopeLine: 2015, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !498)
!495 = !DINamespace(name: "{impl#1}", scope: !261)
!496 = !DISubroutineType(types: !497)
!497 = !{!277, !484}
!498 = !{!493}
!499 = !DILocation(line: 2015, column: 29, scope: !494, inlinedAt: !500)
!500 = !DILocation(line: 563, column: 55, scope: !473, inlinedAt: !479)
!501 = !DILocation(line: 2016, column: 9, scope: !494, inlinedAt: !500)
!502 = !DILocalVariable(name: "ptr", arg: 1, scope: !503, file: !447, line: 197, type: !277)
!503 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hc558ea45af1dea7fE", scope: !448, file: !447, line: 197, type: !504, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, declaration: !506, retainedNodes: !507)
!504 = !DISubroutineType(types: !505)
!505 = !{!448, !277}
!506 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hc558ea45af1dea7fE", scope: !448, file: !447, line: 197, type: !504, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !286)
!507 = !{!502}
!508 = !DILocation(line: 197, column: 39, scope: !503, inlinedAt: !509)
!509 = !DILocation(line: 563, column: 18, scope: !473, inlinedAt: !479)
!510 = !DILocalVariable(name: "ptr", arg: 1, scope: !511, file: !447, line: 200, type: !277)
!511 = !DILexicalBlockFile(scope: !512, file: !447, discriminator: 0)
!512 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17hfe16f3ab6fe9592eE", scope: !513, file: !413, line: 2507, type: !515, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !517)
!513 = !DINamespace(name: "new_unchecked", scope: !514)
!514 = !DINamespace(name: "{impl#3}", scope: !351)
!515 = !DISubroutineType(types: !516)
!516 = !{null, !277}
!517 = !{!510}
!518 = !DILocation(line: 200, column: 13, scope: !511, inlinedAt: !519)
!519 = !DILocation(line: 2519, column: 13, scope: !520, inlinedAt: !509)
!520 = !DILexicalBlockFile(scope: !503, file: !413, discriminator: 0)
!521 = !DILocalVariable(name: "self", arg: 1, scope: !522, file: !259, line: 34, type: !277)
!522 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h555d56a2567c4255E", scope: !260, file: !259, line: 34, type: !275, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !523)
!523 = !{!521}
!524 = !DILocation(line: 34, column: 26, scope: !522, inlinedAt: !525)
!525 = !DILocation(line: 200, column: 138, scope: !511, inlinedAt: !519)
!526 = !DILocation(line: 201, column: 13, scope: !503, inlinedAt: !509)
!527 = !DILocation(line: 326, column: 9, scope: !446, inlinedAt: !456)
!528 = !DILocation(line: 334, column: 2, scope: !328)
!529 = !DILocation(line: 332, column: 19, scope: !338)
!530 = distinct !DISubprogram(name: "alloc_impl", linkageName: "_ZN5alloc5alloc6Global10alloc_impl17h2086d9369adc2c68E", scope: !383, file: !329, line: 176, type: !531, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !533, retainedNodes: !534)
!531 = !DISubroutineType(types: !532)
!532 = !{!364, !382, !339, !264}
!533 = !DISubprogram(name: "alloc_impl", linkageName: "_ZN5alloc5alloc6Global10alloc_impl17h2086d9369adc2c68E", scope: !383, file: !329, line: 176, type: !531, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!534 = !{!535, !536, !537, !538, !540, !542, !544, !564}
!535 = !DILocalVariable(name: "self", arg: 1, scope: !530, file: !329, line: 176, type: !382)
!536 = !DILocalVariable(name: "layout", arg: 2, scope: !530, file: !329, line: 176, type: !339)
!537 = !DILocalVariable(name: "zeroed", arg: 3, scope: !530, file: !329, line: 176, type: !264)
!538 = !DILocalVariable(name: "size", scope: !539, file: !329, line: 180, type: !9, align: 8)
!539 = distinct !DILexicalBlock(scope: !530, file: !329, line: 180, column: 13)
!540 = !DILocalVariable(name: "raw_ptr", scope: !541, file: !329, line: 181, type: !277, align: 8)
!541 = distinct !DILexicalBlock(scope: !539, file: !329, line: 181, column: 17)
!542 = !DILocalVariable(name: "ptr", scope: !543, file: !329, line: 182, type: !448, align: 8)
!543 = distinct !DILexicalBlock(scope: !541, file: !329, line: 182, column: 17)
!544 = !DILocalVariable(name: "residual", scope: !545, file: !329, line: 182, type: !546, align: 1)
!545 = distinct !DILexicalBlock(scope: !541, file: !329, line: 182, column: 66)
!546 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::convert::Infallible, core::alloc::AllocError>", scope: !365, file: !2, align: 8, elements: !547, templateParams: !23, identifier: "6483f73126044c05cc97441547ea288c")
!547 = !{!548}
!548 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !546, file: !2, align: 8, elements: !549, templateParams: !23, identifier: "eb2dad56da4c22ca433e9470ac3e399")
!549 = !{!550, !560}
!550 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !548, file: !2, baseType: !551, align: 8)
!551 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !546, file: !2, align: 8, elements: !552, templateParams: !558, identifier: "8aa4f10c78b59ee8dd356b443ef0272e")
!552 = !{!553}
!553 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !551, file: !2, baseType: !554, align: 8)
!554 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Infallible", scope: !555, file: !2, align: 8, elements: !556, templateParams: !23, identifier: "4b5e73032079eca1a92db1fdb16a024")
!555 = !DINamespace(name: "convert", scope: !35)
!556 = !{!557}
!557 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !554, file: !2, align: 8, elements: !23, identifier: "61f793cc911023eb491abdce4f35d471")
!558 = !{!559, !375}
!559 = !DITemplateTypeParameter(name: "T", type: !554)
!560 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !548, file: !2, baseType: !561, align: 8)
!561 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !546, file: !2, align: 8, elements: !562, templateParams: !558, identifier: "2d78e01b790a412d9e5db3ec421de039")
!562 = !{!563}
!563 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !561, file: !2, baseType: !376, align: 8)
!564 = !DILocalVariable(name: "val", scope: !565, file: !329, line: 182, type: !448, align: 8)
!565 = distinct !DILexicalBlock(scope: !541, file: !329, line: 182, column: 27)
!566 = !DILocation(line: 182, column: 66, scope: !545)
!567 = !DILocation(line: 517, column: 57, scope: !568, inlinedAt: !575)
!568 = distinct !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17h60d1b9eb7b3b63a6E", scope: !350, file: !447, line: 517, type: !569, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, declaration: !571, retainedNodes: !572)
!569 = !DISubroutineType(types: !570)
!570 = !{!350, !448, !9}
!571 = !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17h60d1b9eb7b3b63a6E", scope: !350, file: !447, line: 517, type: !569, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !286)
!572 = !{!573, !574}
!573 = !DILocalVariable(name: "data", arg: 1, scope: !568, file: !447, line: 517, type: !448)
!574 = !DILocalVariable(name: "len", scope: !568, file: !447, line: 517, type: !9, align: 8)
!575 = !DILocation(line: 178, column: 21, scope: !530)
!576 = !DILocation(line: 773, column: 56, scope: !577, inlinedAt: !583)
!577 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17h7ed7c4e294f4e869E", scope: !42, file: !251, line: 773, type: !578, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !580)
!578 = !DISubroutineType(types: !579)
!579 = !{!484, !277, !9}
!580 = !{!581, !582}
!581 = !DILocalVariable(name: "data", arg: 1, scope: !577, file: !251, line: 773, type: !277)
!582 = !DILocalVariable(name: "len", scope: !577, file: !251, line: 773, type: !9, align: 8)
!583 = !DILocation(line: 519, column: 38, scope: !568, inlinedAt: !575)
!584 = !DILocation(line: 130, column: 5, scope: !585, inlinedAt: !593)
!585 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17h865fe79251f00f9fE", scope: !587, file: !586, line: 128, type: !588, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !590)
!586 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/metadata.rs", directory: "", checksumkind: CSK_MD5, checksum: "02a0aa93591cf45ea40bc18b5bf8fc0d")
!587 = !DINamespace(name: "metadata", scope: !42)
!588 = !DISubroutineType(types: !589)
!589 = !{!484, !294, !9}
!590 = !{!591, !592}
!591 = !DILocalVariable(name: "data_address", arg: 1, scope: !585, file: !586, line: 129, type: !294)
!592 = !DILocalVariable(name: "metadata", scope: !585, file: !586, line: 130, type: !9, align: 8)
!593 = !DILocation(line: 774, column: 5, scope: !577, inlinedAt: !583)
!594 = !DILocation(line: 1536, column: 32, scope: !595, inlinedAt: !600)
!595 = distinct !DISubprogram(name: "read_volatile<u8>", linkageName: "_ZN4core3ptr13read_volatile17h2e56e6b4c6e36341E", scope: !42, file: !251, line: 1536, type: !596, scopeLine: 1536, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !598)
!596 = !DISubroutineType(types: !597)
!597 = !{!36, !145}
!598 = !{!599}
!599 = !DILocalVariable(name: "src", scope: !595, file: !251, line: 1536, type: !145, align: 8)
!600 = !DILocation(line: 96, column: 9, scope: !601, inlinedAt: !606)
!601 = distinct !DISubprogram(name: "alloc", linkageName: "_ZN5alloc5alloc5alloc17h93d02e5856dda4efE", scope: !330, file: !329, line: 92, type: !602, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !604)
!602 = !DISubroutineType(types: !603)
!603 = !{!277, !339}
!604 = !{!605}
!605 = !DILocalVariable(name: "layout", scope: !601, file: !329, line: 92, type: !339, align: 8)
!606 = !DILocation(line: 181, column: 73, scope: !539)
!607 = !DILocalVariable(name: "err", scope: !608, file: !609, line: 1207, type: !376, align: 1)
!608 = distinct !DISubprogram(name: "ok_or<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN4core6option15Option$LT$T$GT$5ok_or17h8220926ef7f2aca5E", scope: !610, file: !609, line: 1207, type: !624, scopeLine: 1207, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !634, declaration: !640, retainedNodes: !641)
!609 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/option.rs", directory: "", checksumkind: CSK_MD5, checksum: "e360d39c1fcd7b986ad585271cd47867")
!610 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<core::ptr::non_null::NonNull<u8>>", scope: !611, file: !2, size: 64, align: 64, elements: !612, templateParams: !23, identifier: "efa0cccd4852b06257c336f5346600bf")
!611 = !DINamespace(name: "option", scope: !35)
!612 = !{!613}
!613 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !610, file: !2, size: 64, align: 64, elements: !614, templateParams: !23, identifier: "254745ba4b2e3a70cd1666d9d81e3510", discriminator: !623)
!614 = !{!615, !619}
!615 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !613, file: !2, baseType: !616, size: 64, align: 64, extraData: i128 0)
!616 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !610, file: !2, size: 64, align: 64, elements: !23, templateParams: !617, identifier: "153bcace1956b6211e8959704a624e41")
!617 = !{!618}
!618 = !DITemplateTypeParameter(name: "T", type: !448)
!619 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !613, file: !2, baseType: !620, size: 64, align: 64)
!620 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !610, file: !2, size: 64, align: 64, elements: !621, templateParams: !617, identifier: "7dd11dd161ed51293720a52a1a2243b")
!621 = !{!622}
!622 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !620, file: !2, baseType: !448, size: 64, align: 64)
!623 = !DIDerivedType(tag: DW_TAG_member, scope: !610, file: !2, baseType: !43, size: 64, align: 64, flags: DIFlagArtificial)
!624 = !DISubroutineType(types: !625)
!625 = !{!626, !610, !376}
!626 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", scope: !365, file: !2, size: 64, align: 64, elements: !627, templateParams: !23, identifier: "ae4735918fc9bc935c2013fc5a42782a")
!627 = !{!628}
!628 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !626, file: !2, size: 64, align: 64, elements: !629, templateParams: !23, identifier: "cb2abf5162d6c3c2a2199a679e57ef44", discriminator: !639)
!629 = !{!630, !635}
!630 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !628, file: !2, baseType: !631, size: 64, align: 64)
!631 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !626, file: !2, size: 64, align: 64, elements: !632, templateParams: !634, identifier: "16688262f6865a0167ebcfdabcbea8f8")
!632 = !{!633}
!633 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !631, file: !2, baseType: !448, size: 64, align: 64)
!634 = !{!618, !375}
!635 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !628, file: !2, baseType: !636, size: 64, align: 64, extraData: i128 0)
!636 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !626, file: !2, size: 64, align: 64, elements: !637, templateParams: !634, identifier: "8b0c006a701159c6ebc86ff402d6fa3b")
!637 = !{!638}
!638 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !636, file: !2, baseType: !376, align: 8)
!639 = !DIDerivedType(tag: DW_TAG_member, scope: !626, file: !2, baseType: !43, size: 64, align: 64, flags: DIFlagArtificial)
!640 = !DISubprogram(name: "ok_or<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN4core6option15Option$LT$T$GT$5ok_or17h8220926ef7f2aca5E", scope: !610, file: !609, line: 1207, type: !624, scopeLine: 1207, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !634)
!641 = !{!642, !607, !643}
!642 = !DILocalVariable(name: "self", arg: 1, scope: !608, file: !609, line: 1207, type: !610)
!643 = !DILocalVariable(name: "v", scope: !644, file: !609, line: 1209, type: !448, align: 8)
!644 = distinct !DILexicalBlock(scope: !608, file: !609, line: 1209, column: 13)
!645 = !DILocation(line: 1207, column: 27, scope: !608, inlinedAt: !646)
!646 = !DILocation(line: 182, column: 49, scope: !541)
!647 = !DILocalVariable(name: "e", scope: !648, file: !649, line: 1950, type: !376, align: 1)
!648 = distinct !DILexicalBlock(scope: !650, file: !649, line: 1950, column: 13)
!649 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/result.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc5a60bd854808f064598d4193434956")
!650 = distinct !DISubprogram(name: "branch<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN79_$LT$core..result..Result$LT$T$C$E$GT$$u20$as$u20$core..ops..try_trait..Try$GT$6branch17h5276e16ec8392717E", scope: !651, file: !649, line: 1947, type: !652, scopeLine: 1947, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !634, retainedNodes: !671)
!651 = !DINamespace(name: "{impl#26}", scope: !365)
!652 = !DISubroutineType(types: !653)
!653 = !{!654, !626}
!654 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ControlFlow<core::result::Result<core::convert::Infallible, core::alloc::AllocError>, core::ptr::non_null::NonNull<u8>>", scope: !655, file: !2, size: 64, align: 64, elements: !656, templateParams: !23, identifier: "2b1bc1f25ca4f7899b86e2e7039c4df9")
!655 = !DINamespace(name: "control_flow", scope: !225)
!656 = !{!657}
!657 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !654, file: !2, size: 64, align: 64, elements: !658, templateParams: !23, identifier: "fd1316eb2883f5ae608cf6f1ac568676", discriminator: !670)
!658 = !{!659, !666}
!659 = !DIDerivedType(tag: DW_TAG_member, name: "Continue", scope: !657, file: !2, baseType: !660, size: 64, align: 64)
!660 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Continue", scope: !654, file: !2, size: 64, align: 64, elements: !661, templateParams: !663, identifier: "e7ebe7feacb8f42da794555eb78a7240")
!661 = !{!662}
!662 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !660, file: !2, baseType: !448, size: 64, align: 64)
!663 = !{!664, !665}
!664 = !DITemplateTypeParameter(name: "B", type: !546)
!665 = !DITemplateTypeParameter(name: "C", type: !448)
!666 = !DIDerivedType(tag: DW_TAG_member, name: "Break", scope: !657, file: !2, baseType: !667, size: 64, align: 64, extraData: i128 0)
!667 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Break", scope: !654, file: !2, size: 64, align: 64, elements: !668, templateParams: !663, identifier: "99f79ef63e652b8dfab744ac31b0a50d")
!668 = !{!669}
!669 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !667, file: !2, baseType: !546, align: 8)
!670 = !DIDerivedType(tag: DW_TAG_member, scope: !654, file: !2, baseType: !43, size: 64, align: 64, flags: DIFlagArtificial)
!671 = !{!672, !673, !647}
!672 = !DILocalVariable(name: "self", arg: 1, scope: !650, file: !649, line: 1947, type: !626)
!673 = !DILocalVariable(name: "v", scope: !674, file: !649, line: 1949, type: !448, align: 8)
!674 = distinct !DILexicalBlock(scope: !650, file: !649, line: 1949, column: 13)
!675 = !DILocation(line: 1950, column: 17, scope: !648, inlinedAt: !676)
!676 = !DILocation(line: 182, column: 27, scope: !541)
!677 = !DILocalVariable(name: "residual", scope: !678, file: !649, line: 1959, type: !546, align: 1)
!678 = distinct !DISubprogram(name: "from_residual<core::ptr::non_null::NonNull<[u8]>, core::alloc::AllocError, core::alloc::AllocError>", linkageName: "_ZN153_$LT$core..result..Result$LT$T$C$F$GT$$u20$as$u20$core..ops..try_trait..FromResidual$LT$core..result..Result$LT$core..convert..Infallible$C$E$GT$$GT$$GT$13from_residual17h9e44416f73f9a915E", scope: !679, file: !649, line: 1959, type: !680, scopeLine: 1959, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !697, retainedNodes: !694)
!679 = !DINamespace(name: "{impl#27}", scope: !365)
!680 = !DISubroutineType(types: !681)
!681 = !{!364, !546, !682}
!682 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::panic::location::Location", baseType: !683, size: 64, align: 64, dwarfAddressSpace: 0)
!683 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Location", scope: !684, file: !2, size: 192, align: 64, elements: !686, templateParams: !23, identifier: "f862a06a515bcb95b0a2474a4028877b")
!684 = !DINamespace(name: "location", scope: !685)
!685 = !DINamespace(name: "panic", scope: !35)
!686 = !{!687, !692, !693}
!687 = !DIDerivedType(tag: DW_TAG_member, name: "file", scope: !683, file: !2, baseType: !688, size: 128, align: 64)
!688 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&str", file: !2, size: 128, align: 64, elements: !689, templateParams: !23, identifier: "857c99401054bcaa39f98e6e0c6d74b")
!689 = !{!690, !691}
!690 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !688, file: !2, baseType: !357, size: 64, align: 64)
!691 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !688, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!692 = !DIDerivedType(tag: DW_TAG_member, name: "line", scope: !683, file: !2, baseType: !439, size: 32, align: 32, offset: 128)
!693 = !DIDerivedType(tag: DW_TAG_member, name: "col", scope: !683, file: !2, baseType: !439, size: 32, align: 32, offset: 160)
!694 = !{!677, !695}
!695 = !DILocalVariable(name: "e", scope: !696, file: !649, line: 1961, type: !376, align: 1)
!696 = distinct !DILexicalBlock(scope: !678, file: !649, line: 1961, column: 13)
!697 = !{!374, !375, !698}
!698 = !DITemplateTypeParameter(name: "F", type: !376)
!699 = !DILocation(line: 1959, column: 22, scope: !678, inlinedAt: !700)
!700 = !DILocation(line: 182, column: 27, scope: !545)
!701 = !DILocation(line: 1961, column: 17, scope: !696, inlinedAt: !700)
!702 = !DILocalVariable(name: "t", scope: !703, file: !704, line: 725, type: !376, align: 1)
!703 = distinct !DISubprogram(name: "from<core::alloc::AllocError>", linkageName: "_ZN50_$LT$T$u20$as$u20$core..convert..From$LT$T$GT$$GT$4from17hf5f06297ef39f77fE", scope: !705, file: !704, line: 725, type: !706, scopeLine: 725, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !709, retainedNodes: !708)
!704 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/convert/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "531608a51cd1b9b3916a83566b62987f")
!705 = !DINamespace(name: "{impl#4}", scope: !555)
!706 = !DISubroutineType(types: !707)
!707 = !{null, !376}
!708 = !{!702}
!709 = !{!710}
!710 = !DITemplateTypeParameter(name: "T", type: !376)
!711 = !DILocation(line: 725, column: 13, scope: !703, inlinedAt: !712)
!712 = !DILocation(line: 1961, column: 27, scope: !696, inlinedAt: !700)
!713 = !DILocation(line: 176, column: 19, scope: !530)
!714 = !DILocation(line: 176, column: 26, scope: !530)
!715 = !DILocalVariable(name: "self", arg: 1, scope: !716, file: !391, line: 128, type: !722)
!716 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h2c43e85f2e3165d0E", scope: !339, file: !391, line: 128, type: !717, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !720, retainedNodes: !721)
!717 = !DISubroutineType(types: !718)
!718 = !{!9, !719}
!719 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::alloc::layout::Layout", baseType: !339, size: 64, align: 64, dwarfAddressSpace: 0)
!720 = !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h2c43e85f2e3165d0E", scope: !339, file: !391, line: 128, type: !717, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!721 = !{!715}
!722 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::alloc::layout::Layout", baseType: !339, size: 64, align: 64, dwarfAddressSpace: 0)
!723 = !DILocation(line: 128, column: 23, scope: !716, inlinedAt: !724)
!724 = !DILocation(line: 177, column: 22, scope: !530)
!725 = !DILocalVariable(name: "self", arg: 1, scope: !726, file: !391, line: 214, type: !722)
!726 = distinct !DISubprogram(name: "dangling", linkageName: "_ZN4core5alloc6layout6Layout8dangling17ha48df96e26e56abeE", scope: !339, file: !391, line: 214, type: !727, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !729, retainedNodes: !730)
!727 = !DISubroutineType(types: !728)
!728 = !{!448, !719}
!729 = !DISubprogram(name: "dangling", linkageName: "_ZN4core5alloc6layout6Layout8dangling17ha48df96e26e56abeE", scope: !339, file: !391, line: 214, type: !727, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!730 = !{!725}
!731 = !DILocation(line: 214, column: 27, scope: !726, inlinedAt: !732)
!732 = !DILocation(line: 178, column: 58, scope: !530)
!733 = !DILocalVariable(name: "self", arg: 1, scope: !734, file: !391, line: 139, type: !722)
!734 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h2acf9e0bd269f6baE", scope: !339, file: !391, line: 139, type: !717, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !735, retainedNodes: !736)
!735 = !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h2acf9e0bd269f6baE", scope: !339, file: !391, line: 139, type: !717, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!736 = !{!733}
!737 = !DILocation(line: 139, column: 24, scope: !734, inlinedAt: !738)
!738 = !DILocation(line: 216, column: 76, scope: !726, inlinedAt: !732)
!739 = !DILocation(line: 176, column: 42, scope: !530)
!740 = !DILocation(line: 517, column: 39, scope: !568, inlinedAt: !575)
!741 = !DILocalVariable(name: "self", arg: 1, scope: !742, file: !447, line: 325, type: !448)
!742 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h579035b218fd126bE", scope: !448, file: !447, line: 325, type: !451, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, declaration: !453, retainedNodes: !743)
!743 = !{!741}
!744 = !DILocation(line: 325, column: 25, scope: !742, inlinedAt: !745)
!745 = !DILocation(line: 519, column: 75, scope: !568, inlinedAt: !575)
!746 = !DILocation(line: 181, column: 21, scope: !541)
!747 = !DILocation(line: 1947, column: 15, scope: !650, inlinedAt: !676)
!748 = !DILocation(line: 1207, column: 21, scope: !608, inlinedAt: !646)
!749 = !DILocation(line: 129, column: 9, scope: !716, inlinedAt: !724)
!750 = !DILocation(line: 180, column: 13, scope: !539)
!751 = !DILocalVariable(name: "len", arg: 2, scope: !752, file: !447, line: 517, type: !9)
!752 = distinct !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17h60d1b9eb7b3b63a6E", scope: !350, file: !447, line: 517, type: !569, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, declaration: !571, retainedNodes: !753)
!753 = !{!754, !751}
!754 = !DILocalVariable(name: "data", arg: 1, scope: !752, file: !447, line: 517, type: !448)
!755 = !DILocation(line: 517, column: 57, scope: !752, inlinedAt: !756)
!756 = !DILocation(line: 183, column: 20, scope: !543)
!757 = !DILocalVariable(name: "len", arg: 2, scope: !758, file: !251, line: 773, type: !9)
!758 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17h7ed7c4e294f4e869E", scope: !42, file: !251, line: 773, type: !578, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !759)
!759 = !{!760, !757}
!760 = !DILocalVariable(name: "data", arg: 1, scope: !758, file: !251, line: 773, type: !277)
!761 = !DILocation(line: 773, column: 56, scope: !758, inlinedAt: !762)
!762 = !DILocation(line: 519, column: 38, scope: !752, inlinedAt: !756)
!763 = !DILocalVariable(name: "metadata", arg: 2, scope: !764, file: !586, line: 130, type: !9)
!764 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17h865fe79251f00f9fE", scope: !587, file: !586, line: 128, type: !588, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !765)
!765 = !{!766, !763}
!766 = !DILocalVariable(name: "data_address", arg: 1, scope: !764, file: !586, line: 129, type: !294)
!767 = !DILocation(line: 130, column: 5, scope: !764, inlinedAt: !768)
!768 = !DILocation(line: 774, column: 5, scope: !758, inlinedAt: !762)
!769 = !DILocation(line: 177, column: 9, scope: !530)
!770 = !DILocation(line: 140, column: 9, scope: !734, inlinedAt: !738)
!771 = !DILocalVariable(name: "self", arg: 1, scope: !772, file: !403, line: 95, type: !345)
!772 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h55822f4eaa8007efE", scope: !345, file: !403, line: 95, type: !773, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !775, retainedNodes: !776)
!773 = !DISubroutineType(types: !774)
!774 = !{!9, !345}
!775 = !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h55822f4eaa8007efE", scope: !345, file: !403, line: 95, type: !773, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!776 = !{!771}
!777 = !DILocation(line: 95, column: 27, scope: !772, inlinedAt: !778)
!778 = !DILocation(line: 140, column: 20, scope: !734, inlinedAt: !738)
!779 = !DILocation(line: 96, column: 9, scope: !772, inlinedAt: !778)
!780 = !DILocalVariable(name: "addr", arg: 1, scope: !781, file: !251, line: 600, type: !9)
!781 = distinct !DISubprogram(name: "invalid_mut<u8>", linkageName: "_ZN4core3ptr11invalid_mut17hc69d773c7aa8a22fE", scope: !42, file: !251, line: 600, type: !782, scopeLine: 600, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !784)
!782 = !DISubroutineType(types: !783)
!783 = !{!277, !9}
!784 = !{!780}
!785 = !DILocation(line: 600, column: 29, scope: !781, inlinedAt: !786)
!786 = !DILocation(line: 216, column: 41, scope: !726, inlinedAt: !732)
!787 = !DILocation(line: 606, column: 14, scope: !781, inlinedAt: !786)
!788 = !DILocalVariable(name: "ptr", arg: 1, scope: !789, file: !447, line: 197, type: !277)
!789 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hc558ea45af1dea7fE", scope: !448, file: !447, line: 197, type: !504, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, declaration: !506, retainedNodes: !790)
!790 = !{!788}
!791 = !DILocation(line: 197, column: 39, scope: !789, inlinedAt: !792)
!792 = !DILocation(line: 216, column: 18, scope: !726, inlinedAt: !732)
!793 = !DILocalVariable(name: "ptr", arg: 1, scope: !794, file: !447, line: 200, type: !277)
!794 = !DILexicalBlockFile(scope: !795, file: !447, discriminator: 0)
!795 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17hfe16f3ab6fe9592eE", scope: !513, file: !413, line: 2507, type: !515, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !796)
!796 = !{!793}
!797 = !DILocation(line: 200, column: 13, scope: !794, inlinedAt: !798)
!798 = !DILocation(line: 2519, column: 13, scope: !799, inlinedAt: !792)
!799 = !DILexicalBlockFile(scope: !789, file: !413, discriminator: 0)
!800 = !DILocalVariable(name: "self", arg: 1, scope: !801, file: !259, line: 34, type: !277)
!801 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h555d56a2567c4255E", scope: !260, file: !259, line: 34, type: !275, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !802)
!802 = !{!800}
!803 = !DILocation(line: 34, column: 26, scope: !801, inlinedAt: !804)
!804 = !DILocation(line: 200, column: 138, scope: !794, inlinedAt: !798)
!805 = !DILocation(line: 201, column: 13, scope: !789, inlinedAt: !792)
!806 = !DILocation(line: 326, column: 9, scope: !742, inlinedAt: !745)
!807 = !DILocation(line: 773, column: 42, scope: !577, inlinedAt: !583)
!808 = !DILocalVariable(name: "self", arg: 1, scope: !809, file: !259, line: 58, type: !277)
!809 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17hcad3affa512eb987E", scope: !260, file: !259, line: 58, type: !292, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !296, retainedNodes: !810)
!810 = !{!808}
!811 = !DILocation(line: 58, column: 26, scope: !809, inlinedAt: !812)
!812 = !DILocation(line: 774, column: 29, scope: !577, inlinedAt: !583)
!813 = !DILocation(line: 59, column: 9, scope: !809, inlinedAt: !812)
!814 = !DILocation(line: 129, column: 5, scope: !585, inlinedAt: !593)
!815 = !DILocation(line: 135, column: 36, scope: !585, inlinedAt: !593)
!816 = !DILocation(line: 135, column: 14, scope: !585, inlinedAt: !593)
!817 = !DILocalVariable(name: "ptr", arg: 1, scope: !818, file: !447, line: 197, type: !484)
!818 = distinct !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h4a34e74e1607c2bdE", scope: !350, file: !447, line: 197, type: !819, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, declaration: !821, retainedNodes: !822)
!819 = !DISubroutineType(types: !820)
!820 = !{!350, !484}
!821 = !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h4a34e74e1607c2bdE", scope: !350, file: !447, line: 197, type: !819, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !286)
!822 = !{!817}
!823 = !DILocation(line: 197, column: 39, scope: !818, inlinedAt: !824)
!824 = !DILocation(line: 519, column: 18, scope: !568, inlinedAt: !575)
!825 = !DILocalVariable(name: "ptr", arg: 1, scope: !826, file: !447, line: 200, type: !484)
!826 = !DILexicalBlockFile(scope: !827, file: !447, discriminator: 0)
!827 = distinct !DISubprogram(name: "runtime<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17ha61754843c9fc8b1E", scope: !513, file: !413, line: 2507, type: !828, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !830)
!828 = !DISubroutineType(types: !829)
!829 = !{null, !484}
!830 = !{!825}
!831 = !DILocation(line: 200, column: 13, scope: !826, inlinedAt: !832)
!832 = !DILocation(line: 2519, column: 13, scope: !833, inlinedAt: !824)
!833 = !DILexicalBlockFile(scope: !818, file: !413, discriminator: 0)
!834 = !DILocalVariable(name: "self", arg: 1, scope: !835, file: !259, line: 34, type: !484)
!835 = distinct !DISubprogram(name: "is_null<[u8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h649d074549c01e13E", scope: !260, file: !259, line: 34, type: !836, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !838)
!836 = !DISubroutineType(types: !837)
!837 = !{!264, !484}
!838 = !{!834}
!839 = !DILocation(line: 34, column: 26, scope: !835, inlinedAt: !840)
!840 = !DILocation(line: 200, column: 138, scope: !826, inlinedAt: !832)
!841 = !DILocation(line: 201, column: 13, scope: !818, inlinedAt: !824)
!842 = !DILocation(line: 178, column: 18, scope: !530)
!843 = !DILocation(line: 178, column: 72, scope: !530)
!844 = !DILocation(line: 181, column: 34, scope: !539)
!845 = !DILocation(line: 186, column: 6, scope: !530)
!846 = !DILocation(line: 181, column: 79, scope: !539)
!847 = !DILocation(line: 92, column: 21, scope: !601, inlinedAt: !606)
!848 = !DILocalVariable(name: "self", scope: !849, file: !391, line: 128, type: !722, align: 8)
!849 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h2c43e85f2e3165d0E", scope: !339, file: !391, line: 128, type: !717, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !720, retainedNodes: !850)
!850 = !{!848}
!851 = !DILocation(line: 128, column: 23, scope: !849, inlinedAt: !852)
!852 = !DILocation(line: 98, column: 29, scope: !601, inlinedAt: !606)
!853 = !DILocalVariable(name: "self", scope: !854, file: !391, line: 139, type: !722, align: 8)
!854 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h2acf9e0bd269f6baE", scope: !339, file: !391, line: 139, type: !717, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !735, retainedNodes: !855)
!855 = !{!853}
!856 = !DILocation(line: 139, column: 24, scope: !854, inlinedAt: !857)
!857 = !DILocation(line: 98, column: 44, scope: !601, inlinedAt: !606)
!858 = !DILocalVariable(name: "self", arg: 1, scope: !859, file: !403, line: 95, type: !345)
!859 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h55822f4eaa8007efE", scope: !345, file: !403, line: 95, type: !773, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !775, retainedNodes: !860)
!860 = !{!858}
!861 = !DILocation(line: 95, column: 27, scope: !859, inlinedAt: !862)
!862 = !DILocation(line: 140, column: 20, scope: !854, inlinedAt: !857)
!863 = !DILocation(line: 1543, column: 9, scope: !595, inlinedAt: !600)
!864 = !DILocation(line: 96, column: 9, scope: !859, inlinedAt: !862)
!865 = !DILocation(line: 98, column: 9, scope: !601, inlinedAt: !606)
!866 = !DILocation(line: 181, column: 31, scope: !539)
!867 = !DILocation(line: 181, column: 56, scope: !539)
!868 = !DILocalVariable(name: "layout", scope: !869, file: !329, line: 169, type: !339, align: 8)
!869 = distinct !DISubprogram(name: "alloc_zeroed", linkageName: "_ZN5alloc5alloc12alloc_zeroed17h767092a0772a01f5E", scope: !330, file: !329, line: 169, type: !602, scopeLine: 169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !870)
!870 = !{!868}
!871 = !DILocation(line: 169, column: 28, scope: !869, inlinedAt: !872)
!872 = !DILocation(line: 181, column: 43, scope: !539)
!873 = !DILocalVariable(name: "self", scope: !874, file: !391, line: 128, type: !722, align: 8)
!874 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h2c43e85f2e3165d0E", scope: !339, file: !391, line: 128, type: !717, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !720, retainedNodes: !875)
!875 = !{!873}
!876 = !DILocation(line: 128, column: 23, scope: !874, inlinedAt: !877)
!877 = !DILocation(line: 170, column: 41, scope: !869, inlinedAt: !872)
!878 = !DILocalVariable(name: "self", scope: !879, file: !391, line: 139, type: !722, align: 8)
!879 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h2acf9e0bd269f6baE", scope: !339, file: !391, line: 139, type: !717, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !735, retainedNodes: !880)
!880 = !{!878}
!881 = !DILocation(line: 139, column: 24, scope: !879, inlinedAt: !882)
!882 = !DILocation(line: 170, column: 56, scope: !869, inlinedAt: !872)
!883 = !DILocalVariable(name: "self", arg: 1, scope: !884, file: !403, line: 95, type: !345)
!884 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h55822f4eaa8007efE", scope: !345, file: !403, line: 95, type: !773, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !775, retainedNodes: !885)
!885 = !{!883}
!886 = !DILocation(line: 95, column: 27, scope: !884, inlinedAt: !887)
!887 = !DILocation(line: 140, column: 20, scope: !879, inlinedAt: !882)
!888 = !DILocation(line: 96, column: 9, scope: !884, inlinedAt: !887)
!889 = !DILocation(line: 170, column: 14, scope: !869, inlinedAt: !872)
!890 = !DILocation(line: 182, column: 40, scope: !541)
!891 = !DILocalVariable(name: "ptr", arg: 1, scope: !892, file: !447, line: 222, type: !277)
!892 = distinct !DISubprogram(name: "new<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$3new17h27582247594ab582E", scope: !448, file: !447, line: 222, type: !893, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, declaration: !895, retainedNodes: !896)
!893 = !DISubroutineType(types: !894)
!894 = !{!610, !277}
!895 = !DISubprogram(name: "new<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$3new17h27582247594ab582E", scope: !448, file: !447, line: 222, type: !893, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !286)
!896 = !{!891}
!897 = !DILocation(line: 222, column: 22, scope: !892, inlinedAt: !676)
!898 = !DILocalVariable(name: "self", arg: 1, scope: !899, file: !259, line: 34, type: !277)
!899 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h555d56a2567c4255E", scope: !260, file: !259, line: 34, type: !275, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !900)
!900 = !{!898}
!901 = !DILocation(line: 34, column: 26, scope: !899, inlinedAt: !902)
!902 = !DILocation(line: 223, column: 17, scope: !892, inlinedAt: !676)
!903 = !DILocalVariable(name: "ptr", arg: 1, scope: !904, file: !259, line: 36, type: !277)
!904 = distinct !DISubprogram(name: "runtime_impl", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null12runtime_impl17h02646704a85e1779E", scope: !274, file: !259, line: 36, type: !275, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !905)
!905 = !{!903}
!906 = !DILocation(line: 36, column: 25, scope: !904, inlinedAt: !907)
!907 = !DILocation(line: 51, column: 18, scope: !899, inlinedAt: !902)
!908 = !DILocalVariable(name: "self", arg: 1, scope: !909, file: !259, line: 210, type: !277)
!909 = distinct !DISubprogram(name: "addr<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4addr17ha15a6f4d15ada367E", scope: !260, file: !259, line: 210, type: !283, scopeLine: 210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !910)
!910 = !{!908}
!911 = !DILocation(line: 210, column: 17, scope: !909, inlinedAt: !912)
!912 = !DILocation(line: 37, column: 17, scope: !904, inlinedAt: !907)
!913 = !DILocalVariable(name: "self", arg: 1, scope: !914, file: !259, line: 58, type: !277)
!914 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17hcad3affa512eb987E", scope: !260, file: !259, line: 58, type: !292, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !296, retainedNodes: !915)
!915 = !{!913}
!916 = !DILocation(line: 58, column: 26, scope: !914, inlinedAt: !917)
!917 = !DILocation(line: 214, column: 38, scope: !909, inlinedAt: !912)
!918 = !DILocalVariable(name: "ptr", arg: 1, scope: !919, file: !447, line: 197, type: !277)
!919 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hc558ea45af1dea7fE", scope: !448, file: !447, line: 197, type: !504, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, declaration: !506, retainedNodes: !920)
!920 = !{!918}
!921 = !DILocation(line: 197, column: 39, scope: !919, inlinedAt: !922)
!922 = !DILocation(line: 225, column: 27, scope: !892, inlinedAt: !676)
!923 = !DILocalVariable(name: "ptr", arg: 1, scope: !924, file: !447, line: 200, type: !277)
!924 = !DILexicalBlockFile(scope: !925, file: !447, discriminator: 0)
!925 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17hfe16f3ab6fe9592eE", scope: !513, file: !413, line: 2507, type: !515, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !926)
!926 = !{!923}
!927 = !DILocation(line: 200, column: 13, scope: !924, inlinedAt: !928)
!928 = !DILocation(line: 2519, column: 13, scope: !929, inlinedAt: !922)
!929 = !DILexicalBlockFile(scope: !919, file: !413, discriminator: 0)
!930 = !DILocalVariable(name: "self", arg: 1, scope: !931, file: !259, line: 34, type: !277)
!931 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h555d56a2567c4255E", scope: !260, file: !259, line: 34, type: !275, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !932)
!932 = !{!930}
!933 = !DILocation(line: 34, column: 26, scope: !931, inlinedAt: !934)
!934 = !DILocation(line: 200, column: 138, scope: !924, inlinedAt: !928)
!935 = !DILocation(line: 214, column: 18, scope: !909, inlinedAt: !912)
!936 = !DILocation(line: 37, column: 13, scope: !904, inlinedAt: !907)
!937 = !DILocation(line: 223, column: 12, scope: !892, inlinedAt: !676)
!938 = !DILocation(line: 227, column: 13, scope: !892, inlinedAt: !676)
!939 = !DILocation(line: 223, column: 9, scope: !892, inlinedAt: !676)
!940 = !DILocation(line: 201, column: 13, scope: !919, inlinedAt: !922)
!941 = !DILocation(line: 225, column: 13, scope: !892, inlinedAt: !676)
!942 = !DILocation(line: 1208, column: 15, scope: !608, inlinedAt: !646)
!943 = !DILocation(line: 1208, column: 9, scope: !608, inlinedAt: !646)
!944 = !DILocation(line: 1210, column: 21, scope: !608, inlinedAt: !646)
!945 = !DILocation(line: 1210, column: 28, scope: !608, inlinedAt: !646)
!946 = !DILocation(line: 1209, column: 18, scope: !608, inlinedAt: !646)
!947 = !DILocation(line: 1209, column: 18, scope: !644, inlinedAt: !646)
!948 = !DILocation(line: 1209, column: 24, scope: !644, inlinedAt: !646)
!949 = !DILocation(line: 1209, column: 28, scope: !608, inlinedAt: !646)
!950 = !DILocation(line: 1948, column: 15, scope: !650, inlinedAt: !676)
!951 = !DILocation(line: 1948, column: 9, scope: !650, inlinedAt: !676)
!952 = !DILocation(line: 1949, column: 16, scope: !650, inlinedAt: !676)
!953 = !DILocation(line: 1949, column: 16, scope: !674, inlinedAt: !676)
!954 = !DILocation(line: 1949, column: 22, scope: !674, inlinedAt: !676)
!955 = !DILocation(line: 1949, column: 45, scope: !650, inlinedAt: !676)
!956 = !DILocation(line: 1950, column: 23, scope: !648, inlinedAt: !676)
!957 = !DILocation(line: 1950, column: 48, scope: !650, inlinedAt: !676)
!958 = !DILocation(line: 182, column: 21, scope: !543)
!959 = !DILocation(line: 182, column: 27, scope: !565)
!960 = !DILocation(line: 517, column: 39, scope: !752, inlinedAt: !756)
!961 = !DILocalVariable(name: "self", arg: 1, scope: !962, file: !447, line: 325, type: !448)
!962 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h579035b218fd126bE", scope: !448, file: !447, line: 325, type: !451, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, declaration: !453, retainedNodes: !963)
!963 = !{!961}
!964 = !DILocation(line: 325, column: 25, scope: !962, inlinedAt: !965)
!965 = !DILocation(line: 519, column: 75, scope: !752, inlinedAt: !756)
!966 = !DILocation(line: 326, column: 9, scope: !962, inlinedAt: !965)
!967 = !DILocation(line: 773, column: 42, scope: !758, inlinedAt: !762)
!968 = !DILocalVariable(name: "self", arg: 1, scope: !969, file: !259, line: 58, type: !277)
!969 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17hcad3affa512eb987E", scope: !260, file: !259, line: 58, type: !292, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !296, retainedNodes: !970)
!970 = !{!968}
!971 = !DILocation(line: 58, column: 26, scope: !969, inlinedAt: !972)
!972 = !DILocation(line: 774, column: 29, scope: !758, inlinedAt: !762)
!973 = !DILocation(line: 59, column: 9, scope: !969, inlinedAt: !972)
!974 = !DILocation(line: 129, column: 5, scope: !764, inlinedAt: !768)
!975 = !DILocation(line: 135, column: 36, scope: !764, inlinedAt: !768)
!976 = !DILocation(line: 135, column: 14, scope: !764, inlinedAt: !768)
!977 = !DILocalVariable(name: "ptr", arg: 1, scope: !978, file: !447, line: 197, type: !484)
!978 = distinct !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h4a34e74e1607c2bdE", scope: !350, file: !447, line: 197, type: !819, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, declaration: !821, retainedNodes: !979)
!979 = !{!977}
!980 = !DILocation(line: 197, column: 39, scope: !978, inlinedAt: !981)
!981 = !DILocation(line: 519, column: 18, scope: !752, inlinedAt: !756)
!982 = !DILocalVariable(name: "ptr", arg: 1, scope: !983, file: !447, line: 200, type: !484)
!983 = !DILexicalBlockFile(scope: !984, file: !447, discriminator: 0)
!984 = distinct !DISubprogram(name: "runtime<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17ha61754843c9fc8b1E", scope: !513, file: !413, line: 2507, type: !828, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !985)
!985 = !{!982}
!986 = !DILocation(line: 200, column: 13, scope: !983, inlinedAt: !987)
!987 = !DILocation(line: 2519, column: 13, scope: !988, inlinedAt: !981)
!988 = !DILexicalBlockFile(scope: !978, file: !413, discriminator: 0)
!989 = !DILocalVariable(name: "self", arg: 1, scope: !990, file: !259, line: 34, type: !484)
!990 = distinct !DISubprogram(name: "is_null<[u8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h649d074549c01e13E", scope: !260, file: !259, line: 34, type: !836, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !991)
!991 = !{!989}
!992 = !DILocation(line: 34, column: 26, scope: !990, inlinedAt: !993)
!993 = !DILocation(line: 200, column: 138, scope: !983, inlinedAt: !987)
!994 = !DILocation(line: 201, column: 13, scope: !978, inlinedAt: !981)
!995 = !DILocation(line: 183, column: 17, scope: !543)
!996 = !DILocation(line: 184, column: 13, scope: !530)
!997 = !DILocation(line: 1961, column: 23, scope: !696, inlinedAt: !700)
!998 = distinct !DISubprogram(name: "from_raw<[u8; 8]>", linkageName: "_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17h29a555ee34f5452fE", scope: !1000, file: !999, line: 950, type: !1002, scopeLine: 950, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1007, retainedNodes: !1005)
!999 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/boxed.rs", directory: "", checksumkind: CSK_MD5, checksum: "220b829ed773aa995e7e1275cc5f1b0b")
!1000 = !DINamespace(name: "{impl#6}", scope: !1001)
!1001 = !DINamespace(name: "boxed", scope: !331)
!1002 = !DISubroutineType(types: !1003)
!1003 = !{!210, !1004}
!1004 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut [u8; 8]", baseType: !211, size: 64, align: 64, dwarfAddressSpace: 0)
!1005 = !{!1006}
!1006 = !DILocalVariable(name: "raw", arg: 1, scope: !998, file: !999, line: 950, type: !1004)
!1007 = !{!1008}
!1008 = !DITemplateTypeParameter(name: "T", type: !211)
!1009 = !DILocalVariable(name: "alloc", scope: !1010, file: !999, line: 1006, type: !383, align: 1)
!1010 = distinct !DISubprogram(name: "from_raw_in<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$11from_raw_in17h92ad9b5ba29fe828E", scope: !1011, file: !999, line: 1006, type: !1012, scopeLine: 1006, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1016, retainedNodes: !1014)
!1011 = !DINamespace(name: "{impl#7}", scope: !1001)
!1012 = !DISubroutineType(types: !1013)
!1013 = !{!210, !1004, !383}
!1014 = !{!1015, !1009}
!1015 = !DILocalVariable(name: "raw", arg: 1, scope: !1010, file: !999, line: 1006, type: !1004)
!1016 = !{!1008, !1017}
!1017 = !DITemplateTypeParameter(name: "A", type: !383)
!1018 = !DILocation(line: 1006, column: 50, scope: !1010, inlinedAt: !1019)
!1019 = !DILocation(line: 951, column: 18, scope: !998)
!1020 = !DILocation(line: 950, column: 28, scope: !998)
!1021 = !DILocation(line: 1006, column: 37, scope: !1010, inlinedAt: !1019)
!1022 = !DILocalVariable(name: "ptr", arg: 1, scope: !1023, file: !1024, line: 88, type: !1004)
!1023 = distinct !DISubprogram(name: "new_unchecked<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h55949b755e7b9a0aE", scope: !1025, file: !1024, line: 88, type: !1036, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1007, declaration: !1038, retainedNodes: !1039)
!1024 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/unique.rs", directory: "", checksumkind: CSK_MD5, checksum: "b03d94b280bcfecff8d78a47d618956e")
!1025 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<[u8; 8]>", scope: !1026, file: !2, size: 64, align: 64, elements: !1027, templateParams: !1007, identifier: "57079f3cbe2d0cffdd47add65000cb93")
!1026 = !DINamespace(name: "unique", scope: !42)
!1027 = !{!1028, !1033}
!1028 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !1025, file: !2, baseType: !1029, size: 64, align: 64)
!1029 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<[u8; 8]>", scope: !351, file: !2, size: 64, align: 64, elements: !1030, templateParams: !1007, identifier: "3f920d05121492355591a16a79cc340")
!1030 = !{!1031}
!1031 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !1029, file: !2, baseType: !1032, size: 64, align: 64)
!1032 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const [u8; 8]", baseType: !211, size: 64, align: 64, dwarfAddressSpace: 0)
!1033 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !1025, file: !2, baseType: !1034, align: 8)
!1034 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<[u8; 8]>", scope: !1035, file: !2, align: 8, elements: !23, templateParams: !1007, identifier: "7fbfa8022441f38939d49c57281d5aa3")
!1035 = !DINamespace(name: "marker", scope: !35)
!1036 = !DISubroutineType(types: !1037)
!1037 = !{!1025, !1004}
!1038 = !DISubprogram(name: "new_unchecked<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h55949b755e7b9a0aE", scope: !1025, file: !1024, line: 88, type: !1036, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1007)
!1039 = !{!1022}
!1040 = !DILocation(line: 88, column: 39, scope: !1023, inlinedAt: !1041)
!1041 = !DILocation(line: 1007, column: 22, scope: !1010, inlinedAt: !1019)
!1042 = !DILocalVariable(name: "ptr", arg: 1, scope: !1043, file: !447, line: 197, type: !1004)
!1043 = distinct !DISubprogram(name: "new_unchecked<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hdf4e0374b60b5352E", scope: !1029, file: !447, line: 197, type: !1044, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1007, declaration: !1046, retainedNodes: !1047)
!1044 = !DISubroutineType(types: !1045)
!1045 = !{!1029, !1004}
!1046 = !DISubprogram(name: "new_unchecked<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hdf4e0374b60b5352E", scope: !1029, file: !447, line: 197, type: !1044, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1007)
!1047 = !{!1042}
!1048 = !DILocation(line: 197, column: 39, scope: !1043, inlinedAt: !1049)
!1049 = !DILocation(line: 90, column: 36, scope: !1023, inlinedAt: !1041)
!1050 = !DILocalVariable(name: "ptr", arg: 1, scope: !1051, file: !447, line: 200, type: !1004)
!1051 = !DILexicalBlockFile(scope: !1052, file: !447, discriminator: 0)
!1052 = distinct !DISubprogram(name: "runtime<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h516701fdceeba350E", scope: !513, file: !413, line: 2507, type: !1053, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1007, retainedNodes: !1055)
!1053 = !DISubroutineType(types: !1054)
!1054 = !{null, !1004}
!1055 = !{!1050}
!1056 = !DILocation(line: 200, column: 13, scope: !1051, inlinedAt: !1057)
!1057 = !DILocation(line: 2519, column: 13, scope: !1058, inlinedAt: !1049)
!1058 = !DILexicalBlockFile(scope: !1043, file: !413, discriminator: 0)
!1059 = !DILocalVariable(name: "self", arg: 1, scope: !1060, file: !259, line: 34, type: !1004)
!1060 = distinct !DISubprogram(name: "is_null<[u8; 8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h4db80cea00ab4335E", scope: !260, file: !259, line: 34, type: !1061, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1007, retainedNodes: !1063)
!1061 = !DISubroutineType(types: !1062)
!1062 = !{!264, !1004}
!1063 = !{!1059}
!1064 = !DILocation(line: 34, column: 26, scope: !1060, inlinedAt: !1065)
!1065 = !DILocation(line: 200, column: 138, scope: !1051, inlinedAt: !1057)
!1066 = !DILocation(line: 201, column: 13, scope: !1043, inlinedAt: !1049)
!1067 = !DILocation(line: 90, column: 18, scope: !1023, inlinedAt: !1041)
!1068 = !DILocation(line: 1007, column: 9, scope: !1010, inlinedAt: !1019)
!1069 = !DILocation(line: 952, column: 6, scope: !998)
!1070 = !{i64 1}
!1071 = distinct !DISubprogram(name: "into_raw<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17hbcf440556c90edd3E", scope: !1011, file: !999, line: 1051, type: !1072, scopeLine: 1051, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1016, retainedNodes: !1074)
!1072 = !DISubroutineType(types: !1073)
!1073 = !{!1004, !210}
!1074 = !{!1075}
!1075 = !DILocalVariable(name: "b", arg: 1, scope: !1071, file: !999, line: 1051, type: !210)
!1076 = !DILocation(line: 1051, column: 21, scope: !1071)
!1077 = !DILocalVariable(name: "b", arg: 1, scope: !1078, file: !999, line: 1103, type: !210)
!1078 = distinct !DISubprogram(name: "into_raw_with_allocator<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$23into_raw_with_allocator17hb63a3019b4f68305E", scope: !1011, file: !999, line: 1103, type: !1079, scopeLine: 1103, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1016, retainedNodes: !1085)
!1079 = !DISubroutineType(types: !1080)
!1080 = !{!1081, !210}
!1081 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(*mut [u8; 8], alloc::alloc::Global)", file: !2, size: 64, align: 64, elements: !1082, templateParams: !23, identifier: "8261421c82ce2ad47773787c50fec89")
!1082 = !{!1083, !1084}
!1083 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !1081, file: !2, baseType: !1004, size: 64, align: 64)
!1084 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !1081, file: !2, baseType: !383, align: 8, offset: 64)
!1085 = !{!1077, !1086, !1088}
!1086 = !DILocalVariable(name: "leaked", scope: !1087, file: !999, line: 1104, type: !1025, align: 8)
!1087 = distinct !DILexicalBlock(scope: !1078, file: !999, line: 1104, column: 9)
!1088 = !DILocalVariable(name: "alloc", scope: !1087, file: !999, line: 1104, type: !383, align: 1)
!1089 = !DILocation(line: 1103, column: 36, scope: !1078, inlinedAt: !1090)
!1090 = !DILocation(line: 1052, column: 9, scope: !1071)
!1091 = !DILocalVariable(name: "b", arg: 1, scope: !1092, file: !999, line: 1115, type: !210)
!1092 = distinct !DISubprogram(name: "into_unique<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$11into_unique17he57e8f9fbad44d4aE", scope: !1011, file: !999, line: 1115, type: !1093, scopeLine: 1115, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1016, retainedNodes: !1099)
!1093 = !DISubroutineType(types: !1094)
!1094 = !{!1095, !210}
!1095 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(core::ptr::unique::Unique<[u8; 8]>, alloc::alloc::Global)", file: !2, size: 64, align: 64, elements: !1096, templateParams: !23, identifier: "46594eee029b2bbaca745fac456633f4")
!1096 = !{!1097, !1098}
!1097 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !1095, file: !2, baseType: !1025, size: 64, align: 64)
!1098 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !1095, file: !2, baseType: !383, align: 8, offset: 64)
!1099 = !{!1091, !1100}
!1100 = !DILocalVariable(name: "alloc", scope: !1101, file: !999, line: 1121, type: !383, align: 1)
!1101 = distinct !DILexicalBlock(scope: !1092, file: !999, line: 1121, column: 9)
!1102 = !DILocation(line: 1115, column: 24, scope: !1092, inlinedAt: !1103)
!1103 = !DILocation(line: 1104, column: 31, scope: !1078, inlinedAt: !1090)
!1104 = !DILocalVariable(name: "src", scope: !1105, file: !251, line: 1146, type: !1112, align: 8)
!1105 = distinct !DISubprogram(name: "read<alloc::alloc::Global>", linkageName: "_ZN4core3ptr4read17h3343e2bfc9dd85d9E", scope: !42, file: !251, line: 1146, type: !1106, scopeLine: 1146, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1110, retainedNodes: !1109)
!1106 = !DISubroutineType(types: !1107)
!1107 = !{null, !1108}
!1108 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const alloc::alloc::Global", baseType: !383, size: 64, align: 64, dwarfAddressSpace: 0)
!1109 = !{!1104}
!1110 = !{!1111}
!1111 = !DITemplateTypeParameter(name: "T", type: !383)
!1112 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::alloc::Global", baseType: !383, size: 64, align: 64, dwarfAddressSpace: 0)
!1113 = !DILocation(line: 1146, column: 29, scope: !1105, inlinedAt: !1114)
!1114 = !DILocation(line: 1121, column: 30, scope: !1092, inlinedAt: !1103)
!1115 = !DILocalVariable(name: "b", arg: 1, scope: !1116, file: !999, line: 1174, type: !210)
!1116 = distinct !DISubprogram(name: "leak<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$4leak17h242f06ed988d7509E", scope: !1011, file: !999, line: 1174, type: !1117, scopeLine: 1174, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1016, retainedNodes: !1120)
!1117 = !DISubroutineType(types: !1118)
!1118 = !{!1119, !210}
!1119 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut [u8; 8]", baseType: !211, size: 64, align: 64, dwarfAddressSpace: 0)
!1120 = !{!1115}
!1121 = !DILocation(line: 1174, column: 21, scope: !1116, inlinedAt: !1122)
!1122 = !DILocation(line: 1122, column: 23, scope: !1101, inlinedAt: !1103)
!1123 = !DILocalVariable(name: "value", arg: 1, scope: !1124, file: !1125, line: 70, type: !210)
!1124 = distinct !DISubprogram(name: "new<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17h65a530d581ed0255E", scope: !1126, file: !1125, line: 70, type: !1130, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !216, declaration: !1132, retainedNodes: !1133)
!1125 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/manually_drop.rs", directory: "", checksumkind: CSK_MD5, checksum: "757172e61d55c773a9468e6d26f74706")
!1126 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ManuallyDrop<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", scope: !1127, file: !2, size: 64, align: 64, elements: !1128, templateParams: !216, identifier: "2075b9cdf4705a4fcfe3f07d2718950f")
!1127 = !DINamespace(name: "manually_drop", scope: !207)
!1128 = !{!1129}
!1129 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !1126, file: !2, baseType: !210, size: 64, align: 64)
!1130 = !DISubroutineType(types: !1131)
!1131 = !{!1126, !210}
!1132 = !DISubprogram(name: "new<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17h65a530d581ed0255E", scope: !1126, file: !1125, line: 70, type: !1130, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !216)
!1133 = !{!1123}
!1134 = !DILocation(line: 70, column: 22, scope: !1124, inlinedAt: !1135)
!1135 = !DILocation(line: 1178, column: 24, scope: !1116, inlinedAt: !1122)
!1136 = !DILocation(line: 1104, column: 22, scope: !1087, inlinedAt: !1090)
!1137 = !DILocation(line: 1121, column: 13, scope: !1101, inlinedAt: !1103)
!1138 = !DILocalVariable(name: "self", arg: 1, scope: !1139, file: !1125, line: 152, type: !1146)
!1139 = distinct !DISubprogram(name: "deref<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN91_$LT$core..mem..manually_drop..ManuallyDrop$LT$T$GT$$u20$as$u20$core..ops..deref..Deref$GT$5deref17h22435c374561a1f5E", scope: !1140, file: !1125, line: 152, type: !1141, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !216, retainedNodes: !1145)
!1140 = !DINamespace(name: "{impl#2}", scope: !1127)
!1141 = !DISubroutineType(types: !1142)
!1142 = !{!1143, !1144}
!1143 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::boxed::Box<[u8; 8], alloc::alloc::Global>", baseType: !210, size: 64, align: 64, dwarfAddressSpace: 0)
!1144 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", baseType: !1126, size: 64, align: 64, dwarfAddressSpace: 0)
!1145 = !{!1138}
!1146 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", baseType: !1126, size: 64, align: 64, dwarfAddressSpace: 0)
!1147 = !DILocation(line: 152, column: 14, scope: !1139, inlinedAt: !1135)
!1148 = !DILocalVariable(name: "self", scope: !1149, file: !1024, line: 106, type: !1025, align: 8)
!1149 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h3c0feeafd4536826E", scope: !1025, file: !1024, line: 106, type: !1150, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1007, declaration: !1152, retainedNodes: !1153)
!1150 = !DISubroutineType(types: !1151)
!1151 = !{!1004, !1025}
!1152 = !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h3c0feeafd4536826E", scope: !1025, file: !1024, line: 106, type: !1150, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1007)
!1153 = !{!1148}
!1154 = !DILocation(line: 106, column: 25, scope: !1149, inlinedAt: !1155)
!1155 = !DILocation(line: 1178, column: 52, scope: !1116, inlinedAt: !1122)
!1156 = !DILocation(line: 1104, column: 14, scope: !1087, inlinedAt: !1090)
!1157 = !DILocalVariable(name: "pointer", arg: 1, scope: !1158, file: !1024, line: 194, type: !1029)
!1158 = distinct !DISubprogram(name: "from<[u8; 8]>", linkageName: "_ZN119_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..non_null..NonNull$LT$T$GT$$GT$$GT$4from17h0f3fc557ebe94b17E", scope: !1159, file: !1024, line: 194, type: !1160, scopeLine: 194, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1007, retainedNodes: !1162)
!1159 = !DINamespace(name: "{impl#11}", scope: !1026)
!1160 = !DISubroutineType(types: !1161)
!1161 = !{!1025, !1029}
!1162 = !{!1157}
!1163 = !DILocation(line: 194, column: 13, scope: !1158, inlinedAt: !1164)
!1164 = !DILocation(line: 184, column: 9, scope: !1165, inlinedAt: !1171)
!1165 = distinct !DISubprogram(name: "from<[u8; 8]>", linkageName: "_ZN95_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17h7c9cf0b9e7bf66eaE", scope: !1166, file: !1024, line: 183, type: !1167, scopeLine: 183, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1007, retainedNodes: !1169)
!1166 = !DINamespace(name: "{impl#10}", scope: !1026)
!1167 = !DISubroutineType(types: !1168)
!1168 = !{!1025, !1119}
!1169 = !{!1170}
!1170 = !DILocalVariable(name: "reference", arg: 1, scope: !1165, file: !1024, line: 183, type: !1004)
!1171 = !DILocation(line: 1122, column: 10, scope: !1101, inlinedAt: !1103)
!1172 = !DILocalVariable(name: "self", scope: !1173, file: !1024, line: 106, type: !1025, align: 8)
!1173 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h3c0feeafd4536826E", scope: !1025, file: !1024, line: 106, type: !1150, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1007, declaration: !1152, retainedNodes: !1174)
!1174 = !{!1172}
!1175 = !DILocation(line: 106, column: 25, scope: !1173, inlinedAt: !1176)
!1176 = !DILocation(line: 1105, column: 17, scope: !1087, inlinedAt: !1090)
!1177 = !DILocalVariable(name: "self", arg: 1, scope: !1178, file: !447, line: 325, type: !1029)
!1178 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h08799208196caa31E", scope: !1029, file: !447, line: 325, type: !1179, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1007, declaration: !1181, retainedNodes: !1182)
!1179 = !DISubroutineType(types: !1180)
!1180 = !{!1004, !1029}
!1181 = !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h08799208196caa31E", scope: !1029, file: !447, line: 325, type: !1179, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1007)
!1182 = !{!1177}
!1183 = !DILocation(line: 325, column: 25, scope: !1178, inlinedAt: !1184)
!1184 = !DILocation(line: 107, column: 22, scope: !1173, inlinedAt: !1176)
!1185 = !DILocation(line: 71, column: 9, scope: !1124, inlinedAt: !1135)
!1186 = !DILocalVariable(name: "self", arg: 1, scope: !1187, file: !447, line: 325, type: !1029)
!1187 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h08799208196caa31E", scope: !1029, file: !447, line: 325, type: !1179, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1007, declaration: !1181, retainedNodes: !1188)
!1188 = !{!1186}
!1189 = !DILocation(line: 325, column: 25, scope: !1187, inlinedAt: !1190)
!1190 = !DILocation(line: 107, column: 22, scope: !1149, inlinedAt: !1155)
!1191 = !DILocation(line: 326, column: 9, scope: !1187, inlinedAt: !1190)
!1192 = !DILocation(line: 183, column: 13, scope: !1165, inlinedAt: !1171)
!1193 = !DILocalVariable(name: "reference", arg: 1, scope: !1194, file: !447, line: 809, type: !1004)
!1194 = distinct !DISubprogram(name: "from<[u8; 8]>", linkageName: "_ZN98_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17h7c091f623d169e07E", scope: !1195, file: !447, line: 809, type: !1196, scopeLine: 809, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1007, retainedNodes: !1198)
!1195 = !DINamespace(name: "{impl#17}", scope: !351)
!1196 = !DISubroutineType(types: !1197)
!1197 = !{!1029, !1119}
!1198 = !{!1193}
!1199 = !DILocation(line: 809, column: 13, scope: !1194, inlinedAt: !1200)
!1200 = !DILocation(line: 184, column: 20, scope: !1165, inlinedAt: !1171)
!1201 = !DILocation(line: 811, column: 18, scope: !1194, inlinedAt: !1200)
!1202 = !DILocation(line: 326, column: 9, scope: !1178, inlinedAt: !1184)
!1203 = !DILocation(line: 1105, column: 9, scope: !1087, inlinedAt: !1090)
!1204 = !DILocation(line: 1053, column: 6, scope: !1071)
!1205 = distinct !DISubprogram(name: "deallocate", linkageName: "_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17hcc0a9afab85c690cE", scope: !361, file: !329, line: 250, type: !1206, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1208)
!1206 = !DISubroutineType(types: !1207)
!1207 = !{null, !382, !448, !339}
!1208 = !{!1209, !1210, !1211}
!1209 = !DILocalVariable(name: "self", arg: 1, scope: !1205, file: !329, line: 250, type: !382)
!1210 = !DILocalVariable(name: "ptr", arg: 2, scope: !1205, file: !329, line: 250, type: !448)
!1211 = !DILocalVariable(name: "layout", arg: 3, scope: !1205, file: !329, line: 250, type: !339)
!1212 = !DILocation(line: 250, column: 26, scope: !1205)
!1213 = !DILocation(line: 250, column: 33, scope: !1205)
!1214 = !DILocalVariable(name: "self", arg: 1, scope: !1215, file: !447, line: 325, type: !448)
!1215 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h579035b218fd126bE", scope: !448, file: !447, line: 325, type: !451, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, declaration: !453, retainedNodes: !1216)
!1216 = !{!1214}
!1217 = !DILocation(line: 325, column: 25, scope: !1215, inlinedAt: !1218)
!1218 = !DILocation(line: 254, column: 34, scope: !1205)
!1219 = !DILocation(line: 250, column: 51, scope: !1205)
!1220 = !DILocalVariable(name: "self", arg: 1, scope: !1221, file: !391, line: 128, type: !722)
!1221 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h2c43e85f2e3165d0E", scope: !339, file: !391, line: 128, type: !717, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !720, retainedNodes: !1222)
!1222 = !{!1220}
!1223 = !DILocation(line: 128, column: 23, scope: !1221, inlinedAt: !1224)
!1224 = !DILocation(line: 251, column: 19, scope: !1205)
!1225 = !DILocation(line: 251, column: 12, scope: !1205)
!1226 = !DILocation(line: 251, column: 9, scope: !1205)
!1227 = !DILocation(line: 326, column: 9, scope: !1215, inlinedAt: !1218)
!1228 = !DILocalVariable(name: "ptr", arg: 1, scope: !1229, file: !329, line: 116, type: !277)
!1229 = distinct !DISubprogram(name: "dealloc", linkageName: "_ZN5alloc5alloc7dealloc17h10a23b10dc09bec6E", scope: !330, file: !329, line: 116, type: !1230, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1232)
!1230 = !DISubroutineType(types: !1231)
!1231 = !{null, !277, !339}
!1232 = !{!1228, !1233}
!1233 = !DILocalVariable(name: "layout", scope: !1229, file: !329, line: 116, type: !339, align: 8)
!1234 = !DILocation(line: 116, column: 23, scope: !1229, inlinedAt: !1235)
!1235 = !DILocation(line: 254, column: 22, scope: !1205)
!1236 = !DILocation(line: 254, column: 44, scope: !1205)
!1237 = !DILocation(line: 116, column: 37, scope: !1229, inlinedAt: !1235)
!1238 = !DILocalVariable(name: "self", scope: !1239, file: !391, line: 128, type: !722, align: 8)
!1239 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h2c43e85f2e3165d0E", scope: !339, file: !391, line: 128, type: !717, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !720, retainedNodes: !1240)
!1240 = !{!1238}
!1241 = !DILocation(line: 128, column: 23, scope: !1239, inlinedAt: !1242)
!1242 = !DILocation(line: 117, column: 41, scope: !1229, inlinedAt: !1235)
!1243 = !DILocalVariable(name: "self", scope: !1244, file: !391, line: 139, type: !722, align: 8)
!1244 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h2acf9e0bd269f6baE", scope: !339, file: !391, line: 139, type: !717, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !735, retainedNodes: !1245)
!1245 = !{!1243}
!1246 = !DILocation(line: 139, column: 24, scope: !1244, inlinedAt: !1247)
!1247 = !DILocation(line: 117, column: 56, scope: !1229, inlinedAt: !1235)
!1248 = !DILocalVariable(name: "self", arg: 1, scope: !1249, file: !403, line: 95, type: !345)
!1249 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h55822f4eaa8007efE", scope: !345, file: !403, line: 95, type: !773, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !775, retainedNodes: !1250)
!1250 = !{!1248}
!1251 = !DILocation(line: 95, column: 27, scope: !1249, inlinedAt: !1252)
!1252 = !DILocation(line: 140, column: 20, scope: !1244, inlinedAt: !1247)
!1253 = !DILocation(line: 96, column: 9, scope: !1249, inlinedAt: !1252)
!1254 = !DILocation(line: 117, column: 14, scope: !1229, inlinedAt: !1235)
!1255 = !DILocation(line: 256, column: 6, scope: !1205)
!1256 = distinct !DISubprogram(name: "drop<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h987f88a667d86f24E", scope: !1257, file: !999, line: 1227, type: !1258, scopeLine: 1227, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1016, retainedNodes: !1261)
!1257 = !DINamespace(name: "{impl#8}", scope: !1001)
!1258 = !DISubroutineType(types: !1259)
!1259 = !{null, !1260}
!1260 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::boxed::Box<[u8; 8], alloc::alloc::Global>", baseType: !210, size: 64, align: 64, dwarfAddressSpace: 0)
!1261 = !{!1262, !1263, !1265}
!1262 = !DILocalVariable(name: "self", arg: 1, scope: !1256, file: !999, line: 1227, type: !1260)
!1263 = !DILocalVariable(name: "ptr", scope: !1264, file: !999, line: 1230, type: !1025, align: 8)
!1264 = distinct !DILexicalBlock(scope: !1256, file: !999, line: 1230, column: 9)
!1265 = !DILocalVariable(name: "layout", scope: !1266, file: !999, line: 1233, type: !339, align: 8)
!1266 = distinct !DILexicalBlock(scope: !1264, file: !999, line: 1233, column: 13)
!1267 = !DILocation(line: 1227, column: 13, scope: !1256)
!1268 = !DILocation(line: 1233, column: 17, scope: !1266)
!1269 = !DILocalVariable(name: "self", arg: 1, scope: !1270, file: !391, line: 128, type: !722)
!1270 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h2c43e85f2e3165d0E", scope: !339, file: !391, line: 128, type: !717, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !720, retainedNodes: !1271)
!1271 = !{!1269}
!1272 = !DILocation(line: 128, column: 23, scope: !1270, inlinedAt: !1273)
!1273 = !DILocation(line: 1234, column: 23, scope: !1266)
!1274 = !DILocalVariable(name: "self", arg: 1, scope: !1275, file: !447, line: 325, type: !448)
!1275 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h579035b218fd126bE", scope: !448, file: !447, line: 325, type: !451, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, declaration: !453, retainedNodes: !1276)
!1276 = !{!1274}
!1277 = !DILocation(line: 325, column: 25, scope: !1275, inlinedAt: !1278)
!1278 = !DILocation(line: 142, column: 60, scope: !1279, inlinedAt: !1292)
!1279 = distinct !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17ha852f2e3a1c551cbE", scope: !1025, file: !1024, line: 139, type: !1280, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1288, declaration: !1287, retainedNodes: !1290)
!1280 = !DISubroutineType(types: !1281)
!1281 = !{!1282, !1025}
!1282 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<u8>", scope: !1026, file: !2, size: 64, align: 64, elements: !1283, templateParams: !286, identifier: "9f4a21bc1f200edf4d7a824b1100c8dd")
!1283 = !{!1284, !1285}
!1284 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !1282, file: !2, baseType: !448, size: 64, align: 64)
!1285 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !1282, file: !2, baseType: !1286, align: 8)
!1286 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<u8>", scope: !1035, file: !2, align: 8, elements: !23, templateParams: !286, identifier: "74c925ef05305f202bb19a00dc87a715")
!1287 = !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17ha852f2e3a1c551cbE", scope: !1025, file: !1024, line: 139, type: !1280, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1288)
!1288 = !{!1008, !1289}
!1289 = !DITemplateTypeParameter(name: "U", type: !36)
!1290 = !{!1291}
!1291 = !DILocalVariable(name: "self", scope: !1279, file: !1024, line: 139, type: !1025, align: 8)
!1292 = !DILocation(line: 1235, column: 50, scope: !1266)
!1293 = !DILocalVariable(name: "unique", scope: !1294, file: !447, line: 796, type: !1282, align: 8)
!1294 = distinct !DISubprogram(name: "from<u8>", linkageName: "_ZN119_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..unique..Unique$LT$T$GT$$GT$$GT$4from17hf9748f863c1f8610E", scope: !1295, file: !447, line: 796, type: !1296, scopeLine: 796, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !1298)
!1295 = !DINamespace(name: "{impl#16}", scope: !351)
!1296 = !DISubroutineType(types: !1297)
!1297 = !{!448, !1282}
!1298 = !{!1293}
!1299 = !DILocation(line: 796, column: 13, scope: !1294, inlinedAt: !1300)
!1300 = !DILocation(line: 1235, column: 35, scope: !1266)
!1301 = !DILocalVariable(name: "self", scope: !1302, file: !1024, line: 106, type: !1282, align: 8)
!1302 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h11b42e00cb324caeE", scope: !1282, file: !1024, line: 106, type: !1303, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, declaration: !1305, retainedNodes: !1306)
!1303 = !DISubroutineType(types: !1304)
!1304 = !{!277, !1282}
!1305 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h11b42e00cb324caeE", scope: !1282, file: !1024, line: 106, type: !1303, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !286)
!1306 = !{!1301}
!1307 = !DILocation(line: 106, column: 25, scope: !1302, inlinedAt: !1308)
!1308 = !DILocation(line: 799, column: 48, scope: !1294, inlinedAt: !1300)
!1309 = !DILocalVariable(name: "self", arg: 1, scope: !1310, file: !447, line: 325, type: !448)
!1310 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h579035b218fd126bE", scope: !448, file: !447, line: 325, type: !451, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, declaration: !453, retainedNodes: !1311)
!1311 = !{!1309}
!1312 = !DILocation(line: 325, column: 25, scope: !1310, inlinedAt: !1313)
!1313 = !DILocation(line: 107, column: 22, scope: !1302, inlinedAt: !1308)
!1314 = !DILocation(line: 1230, column: 13, scope: !1264)
!1315 = !DILocalVariable(name: "self", scope: !1316, file: !1024, line: 106, type: !1025, align: 8)
!1316 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h3c0feeafd4536826E", scope: !1025, file: !1024, line: 106, type: !1150, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1007, declaration: !1152, retainedNodes: !1317)
!1317 = !{!1315}
!1318 = !DILocation(line: 106, column: 25, scope: !1316, inlinedAt: !1319)
!1319 = !DILocation(line: 1233, column: 52, scope: !1264)
!1320 = !DILocation(line: 139, column: 26, scope: !1279, inlinedAt: !1292)
!1321 = !DILocation(line: 1230, column: 19, scope: !1256)
!1322 = !DILocalVariable(name: "self", arg: 1, scope: !1323, file: !447, line: 325, type: !1029)
!1323 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h08799208196caa31E", scope: !1029, file: !447, line: 325, type: !1179, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1007, declaration: !1181, retainedNodes: !1324)
!1324 = !{!1322}
!1325 = !DILocation(line: 325, column: 25, scope: !1323, inlinedAt: !1326)
!1326 = !DILocation(line: 107, column: 22, scope: !1316, inlinedAt: !1319)
!1327 = !DILocalVariable(name: "self", arg: 1, scope: !1328, file: !447, line: 448, type: !1029)
!1328 = distinct !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h7ac19fbc37c6a981E", scope: !1029, file: !447, line: 448, type: !1329, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1288, declaration: !1331, retainedNodes: !1332)
!1329 = !DISubroutineType(types: !1330)
!1330 = !{!448, !1029}
!1331 = !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h7ac19fbc37c6a981E", scope: !1029, file: !447, line: 448, type: !1329, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1288)
!1332 = !{!1327}
!1333 = !DILocation(line: 448, column: 26, scope: !1328, inlinedAt: !1334)
!1334 = !DILocation(line: 142, column: 53, scope: !1279, inlinedAt: !1292)
!1335 = !DILocalVariable(name: "self", arg: 1, scope: !1336, file: !447, line: 325, type: !1029)
!1336 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h08799208196caa31E", scope: !1029, file: !447, line: 325, type: !1179, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1007, declaration: !1181, retainedNodes: !1337)
!1337 = !{!1335}
!1338 = !DILocation(line: 325, column: 25, scope: !1336, inlinedAt: !1339)
!1339 = !DILocation(line: 450, column: 46, scope: !1328, inlinedAt: !1334)
!1340 = !DILocation(line: 1233, column: 48, scope: !1264)
!1341 = !DILocalVariable(name: "t", arg: 1, scope: !1342, file: !391, line: 197, type: !1032)
!1342 = distinct !DISubprogram(name: "for_value_raw<[u8; 8]>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17hdaff655eda515f12E", scope: !339, file: !391, line: 197, type: !1343, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1007, declaration: !1345, retainedNodes: !1346)
!1343 = !DISubroutineType(types: !1344)
!1344 = !{!339, !1032}
!1345 = !DISubprogram(name: "for_value_raw<[u8; 8]>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17hdaff655eda515f12E", scope: !339, file: !391, line: 197, type: !1343, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1007)
!1346 = !{!1341, !1347, !1349}
!1347 = !DILocalVariable(name: "size", scope: !1348, file: !391, line: 199, type: !9, align: 8)
!1348 = distinct !DILexicalBlock(scope: !1342, file: !391, line: 199, column: 9)
!1349 = !DILocalVariable(name: "align", scope: !1348, file: !391, line: 199, type: !9, align: 8)
!1350 = !DILocation(line: 197, column: 50, scope: !1342, inlinedAt: !1351)
!1351 = !DILocation(line: 1233, column: 26, scope: !1264)
!1352 = !DILocalVariable(name: "val", arg: 1, scope: !1353, file: !206, line: 392, type: !1032)
!1353 = distinct !DISubprogram(name: "size_of_val_raw<[u8; 8]>", linkageName: "_ZN4core3mem15size_of_val_raw17hfc909d4054f2d680E", scope: !207, file: !206, line: 392, type: !1354, scopeLine: 392, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1007, retainedNodes: !1356)
!1354 = !DISubroutineType(types: !1355)
!1355 = !{!9, !1032}
!1356 = !{!1352}
!1357 = !DILocation(line: 392, column: 48, scope: !1353, inlinedAt: !1358)
!1358 = !DILocation(line: 199, column: 39, scope: !1342, inlinedAt: !1351)
!1359 = !DILocalVariable(name: "val", arg: 1, scope: !1360, file: !206, line: 534, type: !1032)
!1360 = distinct !DISubprogram(name: "align_of_val_raw<[u8; 8]>", linkageName: "_ZN4core3mem16align_of_val_raw17hc299c1e2be368a00E", scope: !207, file: !206, line: 534, type: !1354, scopeLine: 534, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1007, retainedNodes: !1361)
!1361 = !{!1359}
!1362 = !DILocation(line: 534, column: 49, scope: !1360, inlinedAt: !1363)
!1363 = !DILocation(line: 199, column: 64, scope: !1342, inlinedAt: !1351)
!1364 = !DILocation(line: 394, column: 14, scope: !1353, inlinedAt: !1358)
!1365 = !DILocation(line: 536, column: 14, scope: !1360, inlinedAt: !1363)
!1366 = !DILocation(line: 199, column: 38, scope: !1342, inlinedAt: !1351)
!1367 = !DILocation(line: 199, column: 14, scope: !1348, inlinedAt: !1351)
!1368 = !DILocalVariable(name: "size", arg: 1, scope: !1369, file: !391, line: 118, type: !9)
!1369 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h628379f31bcedfe2E", scope: !339, file: !391, line: 118, type: !392, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !394, retainedNodes: !1370)
!1370 = !{!1368, !1371}
!1371 = !DILocalVariable(name: "align", arg: 2, scope: !1369, file: !391, line: 118, type: !9)
!1372 = !DILocation(line: 118, column: 51, scope: !1369, inlinedAt: !1373)
!1373 = !DILocation(line: 201, column: 18, scope: !1348, inlinedAt: !1351)
!1374 = !DILocation(line: 199, column: 20, scope: !1348, inlinedAt: !1351)
!1375 = !DILocation(line: 118, column: 64, scope: !1369, inlinedAt: !1373)
!1376 = !DILocalVariable(name: "align", arg: 1, scope: !1377, file: !403, line: 77, type: !9)
!1377 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h499a64ef351c6841E", scope: !345, file: !403, line: 77, type: !404, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !406, retainedNodes: !1378)
!1378 = !{!1376}
!1379 = !DILocation(line: 77, column: 39, scope: !1377, inlinedAt: !1380)
!1380 = !DILocation(line: 120, column: 40, scope: !1369, inlinedAt: !1373)
!1381 = !DILocalVariable(name: "align", arg: 1, scope: !1382, file: !403, line: 80, type: !9)
!1382 = !DILexicalBlockFile(scope: !1383, file: !403, discriminator: 0)
!1383 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !414, file: !413, line: 2507, type: !416, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1384)
!1384 = !{!1381}
!1385 = !DILocation(line: 80, column: 13, scope: !1382, inlinedAt: !1386)
!1386 = !DILocation(line: 2519, column: 13, scope: !1387, inlinedAt: !1380)
!1387 = !DILexicalBlockFile(scope: !1377, file: !413, discriminator: 0)
!1388 = !DILocalVariable(name: "self", arg: 1, scope: !1389, file: !424, line: 1267, type: !9)
!1389 = !DILexicalBlockFile(scope: !1390, file: !424, discriminator: 0)
!1390 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !427, file: !426, line: 2169, type: !429, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1391)
!1391 = !{!1388}
!1392 = !DILocation(line: 1267, column: 5, scope: !1389, inlinedAt: !1393)
!1393 = !DILocation(line: 82, column: 41, scope: !1382, inlinedAt: !1386)
!1394 = !DILocalVariable(name: "self", arg: 1, scope: !1395, file: !424, line: 1267, type: !9)
!1395 = !DILexicalBlockFile(scope: !1396, file: !424, discriminator: 0)
!1396 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !427, file: !426, line: 106, type: !437, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1397)
!1397 = !{!1394}
!1398 = !DILocation(line: 1267, column: 5, scope: !1395, inlinedAt: !1399)
!1399 = !DILocation(line: 2170, column: 18, scope: !1390, inlinedAt: !1393)
!1400 = !DILocation(line: 120, column: 18, scope: !1369, inlinedAt: !1373)
!1401 = !DILocation(line: 129, column: 9, scope: !1270, inlinedAt: !1273)
!1402 = !DILocation(line: 1234, column: 16, scope: !1266)
!1403 = !DILocation(line: 1234, column: 13, scope: !1266)
!1404 = !DILocation(line: 450, column: 41, scope: !1328, inlinedAt: !1334)
!1405 = !DILocalVariable(name: "ptr", arg: 1, scope: !1406, file: !447, line: 197, type: !277)
!1406 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hc558ea45af1dea7fE", scope: !448, file: !447, line: 197, type: !504, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, declaration: !506, retainedNodes: !1407)
!1407 = !{!1405}
!1408 = !DILocation(line: 197, column: 39, scope: !1406, inlinedAt: !1409)
!1409 = !DILocation(line: 450, column: 18, scope: !1328, inlinedAt: !1334)
!1410 = !DILocalVariable(name: "ptr", arg: 1, scope: !1411, file: !447, line: 200, type: !277)
!1411 = !DILexicalBlockFile(scope: !1412, file: !447, discriminator: 0)
!1412 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17hfe16f3ab6fe9592eE", scope: !513, file: !413, line: 2507, type: !515, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !1413)
!1413 = !{!1410}
!1414 = !DILocation(line: 200, column: 13, scope: !1411, inlinedAt: !1415)
!1415 = !DILocation(line: 2519, column: 13, scope: !1416, inlinedAt: !1409)
!1416 = !DILexicalBlockFile(scope: !1406, file: !413, discriminator: 0)
!1417 = !DILocalVariable(name: "self", arg: 1, scope: !1418, file: !259, line: 34, type: !277)
!1418 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h555d56a2567c4255E", scope: !260, file: !259, line: 34, type: !275, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !1419)
!1419 = !{!1417}
!1420 = !DILocation(line: 34, column: 26, scope: !1418, inlinedAt: !1421)
!1421 = !DILocation(line: 200, column: 138, scope: !1411, inlinedAt: !1415)
!1422 = !DILocation(line: 201, column: 13, scope: !1406, inlinedAt: !1409)
!1423 = !DILocation(line: 326, column: 9, scope: !1275, inlinedAt: !1278)
!1424 = !DILocalVariable(name: "ptr", arg: 1, scope: !1425, file: !1024, line: 88, type: !277)
!1425 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h49298bcae89e7656E", scope: !1282, file: !1024, line: 88, type: !1426, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, declaration: !1428, retainedNodes: !1429)
!1426 = !DISubroutineType(types: !1427)
!1427 = !{!1282, !277}
!1428 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h49298bcae89e7656E", scope: !1282, file: !1024, line: 88, type: !1426, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !286)
!1429 = !{!1424}
!1430 = !DILocation(line: 88, column: 39, scope: !1425, inlinedAt: !1431)
!1431 = !DILocation(line: 142, column: 18, scope: !1279, inlinedAt: !1292)
!1432 = !DILocalVariable(name: "ptr", arg: 1, scope: !1433, file: !447, line: 197, type: !277)
!1433 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hc558ea45af1dea7fE", scope: !448, file: !447, line: 197, type: !504, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, declaration: !506, retainedNodes: !1434)
!1434 = !{!1432}
!1435 = !DILocation(line: 197, column: 39, scope: !1433, inlinedAt: !1436)
!1436 = !DILocation(line: 90, column: 36, scope: !1425, inlinedAt: !1431)
!1437 = !DILocalVariable(name: "ptr", arg: 1, scope: !1438, file: !447, line: 200, type: !277)
!1438 = !DILexicalBlockFile(scope: !1439, file: !447, discriminator: 0)
!1439 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17hfe16f3ab6fe9592eE", scope: !513, file: !413, line: 2507, type: !515, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !1440)
!1440 = !{!1437}
!1441 = !DILocation(line: 200, column: 13, scope: !1438, inlinedAt: !1442)
!1442 = !DILocation(line: 2519, column: 13, scope: !1443, inlinedAt: !1436)
!1443 = !DILexicalBlockFile(scope: !1433, file: !413, discriminator: 0)
!1444 = !DILocalVariable(name: "self", arg: 1, scope: !1445, file: !259, line: 34, type: !277)
!1445 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h555d56a2567c4255E", scope: !260, file: !259, line: 34, type: !275, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !1446)
!1446 = !{!1444}
!1447 = !DILocation(line: 34, column: 26, scope: !1445, inlinedAt: !1448)
!1448 = !DILocation(line: 200, column: 138, scope: !1438, inlinedAt: !1442)
!1449 = !DILocation(line: 201, column: 13, scope: !1433, inlinedAt: !1436)
!1450 = !DILocation(line: 326, column: 9, scope: !1310, inlinedAt: !1313)
!1451 = !DILocalVariable(name: "ptr", arg: 1, scope: !1452, file: !447, line: 197, type: !277)
!1452 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hc558ea45af1dea7fE", scope: !448, file: !447, line: 197, type: !504, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, declaration: !506, retainedNodes: !1453)
!1453 = !{!1451}
!1454 = !DILocation(line: 197, column: 39, scope: !1452, inlinedAt: !1455)
!1455 = !DILocation(line: 799, column: 18, scope: !1294, inlinedAt: !1300)
!1456 = !DILocalVariable(name: "ptr", arg: 1, scope: !1457, file: !447, line: 200, type: !277)
!1457 = !DILexicalBlockFile(scope: !1458, file: !447, discriminator: 0)
!1458 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17hfe16f3ab6fe9592eE", scope: !513, file: !413, line: 2507, type: !515, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !1459)
!1459 = !{!1456}
!1460 = !DILocation(line: 200, column: 13, scope: !1457, inlinedAt: !1461)
!1461 = !DILocation(line: 2519, column: 13, scope: !1462, inlinedAt: !1455)
!1462 = !DILexicalBlockFile(scope: !1452, file: !413, discriminator: 0)
!1463 = !DILocalVariable(name: "self", arg: 1, scope: !1464, file: !259, line: 34, type: !277)
!1464 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h555d56a2567c4255E", scope: !260, file: !259, line: 34, type: !275, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !1465)
!1465 = !{!1463}
!1466 = !DILocation(line: 34, column: 26, scope: !1464, inlinedAt: !1467)
!1467 = !DILocation(line: 200, column: 138, scope: !1457, inlinedAt: !1461)
!1468 = !DILocation(line: 201, column: 13, scope: !1452, inlinedAt: !1455)
!1469 = !DILocation(line: 1235, column: 17, scope: !1266)
!1470 = !DILocation(line: 1238, column: 6, scope: !1256)
!1471 = distinct !DISubprogram(name: "main", linkageName: "_ZN35b55_memchr_return_derived_alias_uaf4main17h6a80b32883bb9120E", scope: !1473, file: !1472, line: 5, type: !21, scopeLine: 5, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !30, templateParams: !23, retainedNodes: !1474)
!1472 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "12f1e1464fa2f0ca4a1efef7d3abfb75")
!1473 = !DINamespace(name: "b55_memchr_return_derived_alias_uaf", scope: null)
!1474 = !{!1475, !1477}
!1475 = !DILocalVariable(name: "base", scope: !1476, file: !1472, line: 6, type: !1004, align: 8)
!1476 = distinct !DILexicalBlock(scope: !1471, file: !1472, line: 6, column: 5)
!1477 = !DILocalVariable(name: "returned", scope: !1478, file: !1472, line: 8, type: !265, align: 8)
!1478 = distinct !DILexicalBlock(scope: !1476, file: !1472, line: 8, column: 9)
!1479 = !DILocation(line: 6, column: 39, scope: !1471)
!1480 = !DILocation(line: 6, column: 30, scope: !1471)
!1481 = !DILocalVariable(name: "x", arg: 1, scope: !1482, file: !999, line: 215, type: !211)
!1482 = distinct !DISubprogram(name: "new<[u8; 8]>", linkageName: "_ZN5alloc5boxed12Box$LT$T$GT$3new17h4c0bae588791376dE", scope: !1483, file: !999, line: 215, type: !1484, scopeLine: 215, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1007, retainedNodes: !1486)
!1483 = !DINamespace(name: "{impl#0}", scope: !1001)
!1484 = !DISubroutineType(types: !1485)
!1485 = !{!210, !211}
!1486 = !{!1481}
!1487 = !DILocation(line: 215, column: 16, scope: !1482, inlinedAt: !1488)
!1488 = distinct !DILocation(line: 6, column: 30, scope: !1471)
!1489 = !DILocation(line: 217, column: 9, scope: !1482, inlinedAt: !1488)
!1490 = !DILocation(line: 215, column: 5, scope: !1482, inlinedAt: !1488)
!1491 = !DILocation(line: 217, column: 18, scope: !1482, inlinedAt: !1488)
!1492 = !DILocation(line: 6, column: 16, scope: !1471)
!1493 = !DILocation(line: 6, column: 9, scope: !1476)
!1494 = !DILocalVariable(name: "self", arg: 1, scope: !1495, file: !259, line: 58, type: !1004)
!1495 = distinct !DISubprogram(name: "cast<[u8; 8], core::ffi::c_void>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h46c10e6f8ca2d193E", scope: !260, file: !259, line: 58, type: !1496, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1499, retainedNodes: !1498)
!1496 = !DISubroutineType(types: !1497)
!1497 = !{!265, !1004}
!1498 = !{!1494}
!1499 = !{!1008, !1500}
!1500 = !DITemplateTypeParameter(name: "U", type: !33)
!1501 = !DILocation(line: 58, column: 26, scope: !1495, inlinedAt: !1502)
!1502 = distinct !DILocation(line: 8, column: 31, scope: !1476)
!1503 = !DILocation(line: 8, column: 24, scope: !1476)
!1504 = !DILocation(line: 8, column: 13, scope: !1478)
!1505 = !DILocation(line: 9, column: 13, scope: !1478)
!1506 = !DILocation(line: 9, column: 12, scope: !1478)
!1507 = !DILocation(line: 12, column: 23, scope: !1478)
!1508 = !DILocation(line: 12, column: 18, scope: !1478)
!1509 = !DILocation(line: 10, column: 18, scope: !1478)
!1510 = !DILocation(line: 10, column: 13, scope: !1478)
!1511 = !DILocation(line: 11, column: 23, scope: !1478)
!1512 = !DILocation(line: 11, column: 13, scope: !1478)
!1513 = !DILocation(line: 14, column: 2, scope: !1471)
