; ModuleID = '/tmp/project/target/debug/deps/b53_memmove_return_exact_alias_uaf-3aead7d86501f298.ll'
source_filename = "1czxh1of2rz6hnvz"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::ptr::metadata::PtrRepr<[u8]>" = type { [2 x i64] }
%"core::alloc::AllocError" = type {}
%"core::result::Result<core::convert::Infallible, core::alloc::AllocError>::Err" = type { %"core::alloc::AllocError" }
%"alloc::alloc::Global" = type {}
%"core::marker::PhantomData<[u8; 8]>" = type {}
%"core::marker::PhantomData<u8>" = type {}

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h8055f737bec355c1E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hdd04c125df6fff44E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h3a7d43685cf69291E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h3a7d43685cf69291E" }>, align 8, !dbg !0
@alloc_38a9d1c1fccd92e612dd2762da060982 = private unnamed_addr constant <{}> zeroinitializer, align 1
@__rust_no_alloc_shim_is_unstable = external global i8
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: noinline nonlazybind uwtable
define internal void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h62c56d46936e6b0eE(ptr %f) unnamed_addr #0 !dbg !110 {
start:
  %result.dbg.spill = alloca {}, align 1
  %f.dbg.spill = alloca ptr, align 8
  %dummy.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !123, metadata !DIExpression()), !dbg !131
  store ptr %f, ptr %f.dbg.spill, align 8, !dbg !131
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !117, metadata !DIExpression()), !dbg !133
  call void @llvm.dbg.declare(metadata ptr %result.dbg.spill, metadata !118, metadata !DIExpression()), !dbg !134
  call void @_ZN4core3ops8function6FnOnce9call_once17h23376d06509807c6E(ptr %f), !dbg !135
  call void asm sideeffect "", "~{memory}"(), !dbg !136, !srcloc !137
  ret void, !dbg !138
}

; Function Attrs: nonlazybind uwtable
define hidden i64 @_ZN3std2rt10lang_start17h2f164b09308c4448E(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !dbg !139 {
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
define internal i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h3a7d43685cf69291E"(ptr align 8 %_1) unnamed_addr #2 !dbg !162 {
start:
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca i8, align 1
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !168, metadata !DIExpression(DW_OP_deref)), !dbg !169
  %_4 = load ptr, ptr %_1, align 8, !dbg !170, !nonnull !23, !noundef !23
  call void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h62c56d46936e6b0eE(ptr %_4), !dbg !171
  %self = call i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h0d9483e925866e62E"(), !dbg !171
  store i8 %self, ptr %self.dbg.spill, align 1, !dbg !171
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !172, metadata !DIExpression()), !dbg !190
  store ptr %self.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !171
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !192, metadata !DIExpression()), !dbg !201
  %_0 = zext i8 %self to i32, !dbg !203
  ret i32 %_0, !dbg !204
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3mem4drop17h2f63d8342c3c0e1aE(ptr align 1 %0) unnamed_addr #2 !dbg !205 {
start:
  %_x = alloca ptr, align 8
  store ptr %0, ptr %_x, align 8
  call void @llvm.dbg.declare(metadata ptr %_x, metadata !215, metadata !DIExpression()), !dbg !218
  call void @"_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17h72f2c139718141ebE"(ptr align 8 %_x), !dbg !219
  ret void, !dbg !220
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hdd04c125df6fff44E"(ptr %_1) unnamed_addr #2 !dbg !221 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !230, metadata !DIExpression()), !dbg !235
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !231, metadata !DIExpression()), !dbg !235
  %0 = load ptr, ptr %_1, align 8, !dbg !235, !nonnull !23, !noundef !23
  %_0 = call i32 @_ZN4core3ops8function6FnOnce9call_once17h84657a75b4787fe5E(ptr %0), !dbg !235
  ret i32 %_0, !dbg !235
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3ops8function6FnOnce9call_once17h23376d06509807c6E(ptr %_1) unnamed_addr #2 !dbg !236 {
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
define internal i32 @_ZN4core3ops8function6FnOnce9call_once17h84657a75b4787fe5E(ptr %0) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !243 {
start:
  %1 = alloca { ptr, i32 }, align 8
  %_2 = alloca {}, align 1
  %_1 = alloca ptr, align 8
  store ptr %0, ptr %_1, align 8
  call void @llvm.dbg.declare(metadata ptr %_1, metadata !247, metadata !DIExpression()), !dbg !249
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !248, metadata !DIExpression()), !dbg !249
  %_0 = invoke i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h3a7d43685cf69291E"(ptr align 8 %_1)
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
define internal void @"_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17h72f2c139718141ebE"(ptr align 8 %_1) unnamed_addr #1 personality ptr @rust_eh_personality !dbg !250 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !256, metadata !DIExpression()), !dbg !257
  %_6 = load ptr, ptr %_1, align 8, !dbg !257, !noundef !23
  br label %bb3, !dbg !257

bb3:                                              ; preds = %start
  call void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h63207965ce59abfbE"(ptr align 8 %_1), !dbg !257
  ret void, !dbg !257

bb4:                                              ; No predecessors!
  invoke void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h63207965ce59abfbE"(ptr align 8 %_1) #13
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
define internal void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h8055f737bec355c1E"(ptr align 8 %_1) unnamed_addr #2 !dbg !258 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !262, metadata !DIExpression()), !dbg !265
  ret void, !dbg !265
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @_ZN4core4hint9black_box17h28bda6e631c95588E(i8 %dummy) unnamed_addr #2 !dbg !266 {
start:
  %0 = alloca i8, align 1
  %dummy.dbg.spill = alloca i8, align 1
  store i8 %dummy, ptr %dummy.dbg.spill, align 1
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !270, metadata !DIExpression()), !dbg !273
  store i8 %dummy, ptr %0, align 1, !dbg !274
  call void asm sideeffect "", "r,~{memory}"(ptr %0), !dbg !274, !srcloc !137
  %_0 = load i8, ptr %0, align 1, !dbg !274, !noundef !23
  ret i8 %_0, !dbg !275
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h0d9483e925866e62E"() unnamed_addr #2 !dbg !276 {
start:
  %_1.dbg.spill = alloca {}, align 1
  %self.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !281, metadata !DIExpression()), !dbg !283
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !282, metadata !DIExpression()), !dbg !283
  ret i8 0, !dbg !284
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @_ZN5alloc5alloc15exchange_malloc17ha9167de69efc0339E(i64 %size, i64 %align) unnamed_addr #2 !dbg !285 {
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
  store ptr @alloc_38a9d1c1fccd92e612dd2762da060982, ptr %self.dbg.spill, align 8, !dbg !317
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !343, metadata !DIExpression()), !dbg !317
  store i64 %size, ptr %size.dbg.spill, align 8, !dbg !317
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !293, metadata !DIExpression()), !dbg !346
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !347, metadata !DIExpression()), !dbg !355
  store i64 %align, ptr %align.dbg.spill, align 8, !dbg !317
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !294, metadata !DIExpression()), !dbg !357
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !354, metadata !DIExpression()), !dbg !358
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !359, metadata !DIExpression()), !dbg !366
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !368, metadata !DIExpression()), !dbg !377
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !380, metadata !DIExpression()), !dbg !391
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !393, metadata !DIExpression()), !dbg !400
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !295, metadata !DIExpression()), !dbg !402
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !344, metadata !DIExpression()), !dbg !403
  call void @llvm.dbg.declare(metadata ptr %self, metadata !404, metadata !DIExpression()), !dbg !414
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !423
  store i64 %size, ptr %0, align 8, !dbg !423
  store i64 %align, ptr %layout, align 8, !dbg !423
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !424
  %2 = load i64, ptr %1, align 8, !dbg !424, !range !425, !noundef !23
  %3 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !424
  %4 = load i64, ptr %3, align 8, !dbg !424, !noundef !23
  %5 = call { ptr, i64 } @_ZN5alloc5alloc6Global10alloc_impl17h0bbf0a57e1fd8d1aE(ptr align 1 @alloc_38a9d1c1fccd92e612dd2762da060982, i64 %2, i64 %4, i1 zeroext false), !dbg !424
  store { ptr, i64 } %5, ptr %_4, align 8, !dbg !424
  %6 = load ptr, ptr %_4, align 8, !dbg !426, !noundef !23
  %7 = ptrtoint ptr %6 to i64, !dbg !426
  %8 = icmp eq i64 %7, 0, !dbg !426
  %_5 = select i1 %8, i64 1, i64 0, !dbg !426
  %9 = icmp eq i64 %_5, 0, !dbg !427
  br i1 %9, label %bb3, label %bb1, !dbg !427

bb3:                                              ; preds = %start
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_4, i32 0, i32 0, !dbg !428
  %ptr.0 = load ptr, ptr %10, align 8, !dbg !428, !nonnull !23, !noundef !23
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_4, i32 0, i32 1, !dbg !428
  %ptr.1 = load i64, ptr %11, align 8, !dbg !428, !noundef !23
  %12 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill, i32 0, i32 0, !dbg !428
  store ptr %ptr.0, ptr %12, align 8, !dbg !428
  %13 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill, i32 0, i32 1, !dbg !428
  store i64 %ptr.1, ptr %13, align 8, !dbg !428
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !306, metadata !DIExpression()), !dbg !429
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !421, metadata !DIExpression()), !dbg !430
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !431, metadata !DIExpression()), !dbg !437
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !439, metadata !DIExpression()), !dbg !449
  %14 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill1, i32 0, i32 0, !dbg !451
  store ptr %ptr.0, ptr %14, align 8, !dbg !451
  %15 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill1, i32 0, i32 1, !dbg !451
  store i64 %ptr.1, ptr %15, align 8, !dbg !451
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill1, metadata !452, metadata !DIExpression()), !dbg !460
  store ptr %ptr.0, ptr %ptr.dbg.spill2, align 8, !dbg !462
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !463, metadata !DIExpression()), !dbg !469
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !471, metadata !DIExpression()), !dbg !479
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !482, metadata !DIExpression()), !dbg !488
  store ptr %ptr.0, ptr %self, align 8, !dbg !490
  %_16 = load ptr, ptr %self, align 8, !dbg !491, !noundef !23
  ret ptr %_16, !dbg !492

bb1:                                              ; preds = %start
  %16 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !493
  %17 = load i64, ptr %16, align 8, !dbg !493, !range !425, !noundef !23
  %18 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !493
  %19 = load i64, ptr %18, align 8, !dbg !493, !noundef !23
  call void @_ZN5alloc5alloc18handle_alloc_error17h2f9582cde13fb799E(i64 %17, i64 %19) #15, !dbg !493
  unreachable, !dbg !493

bb2:                                              ; No predecessors!
  unreachable, !dbg !426
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, i64 } @_ZN5alloc5alloc6Global10alloc_impl17h0bbf0a57e1fd8d1aE(ptr align 1 %self, i64 %layout.0, i64 %layout.1, i1 zeroext %zeroed) unnamed_addr #2 !dbg !494 {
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
  call void @llvm.dbg.declare(metadata ptr %residual.dbg.spill, metadata !508, metadata !DIExpression()), !dbg !530
  store i64 0, ptr %len.dbg.spill, align 8, !dbg !531
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !538, metadata !DIExpression()), !dbg !531
  store i64 0, ptr %len.dbg.spill1, align 8, !dbg !540
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill1, metadata !546, metadata !DIExpression()), !dbg !540
  store i64 0, ptr %metadata.dbg.spill, align 8, !dbg !548
  call void @llvm.dbg.declare(metadata ptr %metadata.dbg.spill, metadata !557, metadata !DIExpression()), !dbg !548
  store ptr @__rust_no_alloc_shim_is_unstable, ptr %src.dbg.spill, align 8, !dbg !559
  call void @llvm.dbg.declare(metadata ptr %src.dbg.spill, metadata !564, metadata !DIExpression()), !dbg !559
  call void @llvm.dbg.declare(metadata ptr %err.dbg.spill, metadata !572, metadata !DIExpression()), !dbg !610
  call void @llvm.dbg.declare(metadata ptr %e.dbg.spill, metadata !612, metadata !DIExpression()), !dbg !640
  call void @llvm.dbg.declare(metadata ptr %residual.dbg.spill2, metadata !642, metadata !DIExpression()), !dbg !664
  call void @llvm.dbg.declare(metadata ptr %e.dbg.spill3, metadata !660, metadata !DIExpression()), !dbg !666
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !667, metadata !DIExpression()), !dbg !676
  store ptr %self, ptr %self.dbg.spill, align 8, !dbg !676
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !499, metadata !DIExpression()), !dbg !678
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0, !dbg !676
  store i64 %layout.0, ptr %1, align 8, !dbg !676
  %2 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1, !dbg !676
  store i64 %layout.1, ptr %2, align 8, !dbg !676
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !500, metadata !DIExpression()), !dbg !679
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !676
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !680, metadata !DIExpression()), !dbg !688
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill4, align 8, !dbg !676
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill4, metadata !690, metadata !DIExpression()), !dbg !696
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill5, align 8, !dbg !676
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill5, metadata !698, metadata !DIExpression()), !dbg !702
  %3 = zext i1 %zeroed to i8, !dbg !676
  store i8 %3, ptr %zeroed.dbg.spill, align 1, !dbg !676
  call void @llvm.dbg.declare(metadata ptr %zeroed.dbg.spill, metadata !501, metadata !DIExpression()), !dbg !704
  call void @llvm.dbg.declare(metadata ptr %data, metadata !537, metadata !DIExpression()), !dbg !705
  call void @llvm.dbg.declare(metadata ptr %data, metadata !706, metadata !DIExpression()), !dbg !709
  call void @llvm.dbg.declare(metadata ptr %raw_ptr, metadata !504, metadata !DIExpression()), !dbg !711
  call void @llvm.dbg.declare(metadata ptr %self6, metadata !637, metadata !DIExpression()), !dbg !712
  call void @llvm.dbg.declare(metadata ptr %self7, metadata !607, metadata !DIExpression()), !dbg !713
  store i64 %layout.1, ptr %size.dbg.spill, align 8, !dbg !714
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !502, metadata !DIExpression()), !dbg !715
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !716, metadata !DIExpression()), !dbg !720
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !722, metadata !DIExpression()), !dbg !726
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !728, metadata !DIExpression()), !dbg !732
  %4 = icmp eq i64 %layout.1, 0, !dbg !734
  br i1 %4, label %bb2, label %bb1, !dbg !734

bb2:                                              ; preds = %start
  store i64 %layout.0, ptr %self.dbg.spill8, align 8, !dbg !735
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !736, metadata !DIExpression()), !dbg !742
  store i64 %layout.0, ptr %_18, align 8, !dbg !744
  %_19 = load i64, ptr %_18, align 8, !dbg !744, !range !425, !noundef !23
  %_20 = icmp uge i64 %_19, 1, !dbg !744
  %_21 = icmp ule i64 %_19, -9223372036854775808, !dbg !744
  %_22 = and i1 %_20, %_21, !dbg !744
  call void @llvm.assume(i1 %_22), !dbg !744
  store i64 %_19, ptr %addr.dbg.spill, align 8, !dbg !744
  call void @llvm.dbg.declare(metadata ptr %addr.dbg.spill, metadata !745, metadata !DIExpression()), !dbg !750
  %ptr = inttoptr i64 %_19 to ptr, !dbg !752
  store ptr %ptr, ptr %ptr.dbg.spill, align 8, !dbg !752
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !753, metadata !DIExpression()), !dbg !756
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !758, metadata !DIExpression()), !dbg !762
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !765, metadata !DIExpression()), !dbg !768
  store ptr %ptr, ptr %data, align 8, !dbg !770
  %_27 = load ptr, ptr %data, align 8, !dbg !771, !noundef !23
  store ptr %_27, ptr %data.dbg.spill, align 8, !dbg !771
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !545, metadata !DIExpression()), !dbg !772
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !773, metadata !DIExpression()), !dbg !780
  store ptr %_27, ptr %data_address.dbg.spill, align 8, !dbg !782
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill, metadata !556, metadata !DIExpression()), !dbg !783
  store ptr %_27, ptr %_30, align 8, !dbg !784
  %5 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 1, !dbg !784
  store i64 0, ptr %5, align 8, !dbg !784
  %6 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 0, !dbg !785
  %7 = load ptr, ptr %6, align 8, !dbg !785, !noundef !23
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 1, !dbg !785
  %9 = load i64, ptr %8, align 8, !dbg !785, !noundef !23
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 0, !dbg !785
  store ptr %7, ptr %10, align 8, !dbg !785
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 1, !dbg !785
  store i64 %9, ptr %11, align 8, !dbg !785
  %12 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 0, !dbg !785
  %ptr.0 = load ptr, ptr %12, align 8, !dbg !785, !noundef !23
  %13 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 1, !dbg !785
  %ptr.1 = load i64, ptr %13, align 8, !dbg !785, !noundef !23
  %14 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill9, i32 0, i32 0, !dbg !785
  store ptr %ptr.0, ptr %14, align 8, !dbg !785
  %15 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill9, i32 0, i32 1, !dbg !785
  store i64 %ptr.1, ptr %15, align 8, !dbg !785
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !786, metadata !DIExpression()), !dbg !792
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !794, metadata !DIExpression()), !dbg !800
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !803, metadata !DIExpression()), !dbg !808
  %16 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 0, !dbg !810
  store ptr %ptr.0, ptr %16, align 8, !dbg !810
  %17 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 1, !dbg !810
  store i64 %ptr.1, ptr %17, align 8, !dbg !810
  %18 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 0, !dbg !811
  %19 = load ptr, ptr %18, align 8, !dbg !811, !nonnull !23, !noundef !23
  %20 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 1, !dbg !811
  %21 = load i64, ptr %20, align 8, !dbg !811, !noundef !23
  %22 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !811
  store ptr %19, ptr %22, align 8, !dbg !811
  %23 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !811
  store i64 %21, ptr %23, align 8, !dbg !811
  br label %bb10, !dbg !812

bb1:                                              ; preds = %start
  br i1 %zeroed, label %bb3, label %bb4, !dbg !813

bb10:                                             ; preds = %bb9, %bb7, %bb2
  %24 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !814
  %25 = load ptr, ptr %24, align 8, !dbg !814, !noundef !23
  %26 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !814
  %27 = load i64, ptr %26, align 8, !dbg !814
  %28 = insertvalue { ptr, i64 } poison, ptr %25, 0, !dbg !814
  %29 = insertvalue { ptr, i64 } %28, i64 %27, 1, !dbg !814
  ret { ptr, i64 } %29, !dbg !814

bb4:                                              ; preds = %bb1
  store i64 %layout.1, ptr %layout.dbg.spill10, align 8, !dbg !815
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill10, metadata !570, metadata !DIExpression()), !dbg !816
  store ptr %layout.dbg.spill10, ptr %self.ref0.dbg.spill11, align 8, !dbg !815
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill11, metadata !817, metadata !DIExpression()), !dbg !820
  store ptr %layout.dbg.spill10, ptr %self.ref0.dbg.spill12, align 8, !dbg !815
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill12, metadata !822, metadata !DIExpression()), !dbg !825
  store i64 %layout.0, ptr %layout.dbg.spill13, align 8, !dbg !815
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill13, metadata !570, metadata !DIExpression()), !dbg !816
  store ptr %layout.dbg.spill13, ptr %self.ref0.dbg.spill14, align 8, !dbg !815
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill14, metadata !817, metadata !DIExpression()), !dbg !820
  store ptr %layout.dbg.spill13, ptr %self.ref0.dbg.spill15, align 8, !dbg !815
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill15, metadata !822, metadata !DIExpression()), !dbg !825
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill13, metadata !827, metadata !DIExpression()), !dbg !830
  %30 = load volatile i8, ptr @__rust_no_alloc_shim_is_unstable, align 1, !dbg !832
  store i8 %30, ptr %0, align 1, !dbg !832
  %_40 = load i8, ptr %0, align 1, !dbg !832, !noundef !23
  store i64 %layout.0, ptr %_44, align 8, !dbg !833
  %_45 = load i64, ptr %_44, align 8, !dbg !833, !range !425, !noundef !23
  %_46 = icmp uge i64 %_45, 1, !dbg !833
  %_47 = icmp ule i64 %_45, -9223372036854775808, !dbg !833
  %_48 = and i1 %_46, %_47, !dbg !833
  call void @llvm.assume(i1 %_48), !dbg !833
  %31 = call ptr @__rust_alloc(i64 %layout.1, i64 %_45) #16, !dbg !834
  store ptr %31, ptr %raw_ptr, align 8, !dbg !834
  br label %bb5, !dbg !835

bb3:                                              ; preds = %bb1
  store i64 %layout.1, ptr %layout.dbg.spill16, align 8, !dbg !836
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill16, metadata !837, metadata !DIExpression()), !dbg !840
  store ptr %layout.dbg.spill16, ptr %self.ref0.dbg.spill17, align 8, !dbg !836
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill17, metadata !842, metadata !DIExpression()), !dbg !845
  store ptr %layout.dbg.spill16, ptr %self.ref0.dbg.spill18, align 8, !dbg !836
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill18, metadata !847, metadata !DIExpression()), !dbg !850
  store i64 %layout.0, ptr %layout.dbg.spill19, align 8, !dbg !836
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill19, metadata !837, metadata !DIExpression()), !dbg !840
  store ptr %layout.dbg.spill19, ptr %self.ref0.dbg.spill20, align 8, !dbg !836
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill20, metadata !842, metadata !DIExpression()), !dbg !845
  store ptr %layout.dbg.spill19, ptr %self.ref0.dbg.spill21, align 8, !dbg !836
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill21, metadata !847, metadata !DIExpression()), !dbg !850
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill19, metadata !852, metadata !DIExpression()), !dbg !855
  store i64 %layout.0, ptr %_35, align 8, !dbg !857
  %_36 = load i64, ptr %_35, align 8, !dbg !857, !range !425, !noundef !23
  %_37 = icmp uge i64 %_36, 1, !dbg !857
  %_38 = icmp ule i64 %_36, -9223372036854775808, !dbg !857
  %_39 = and i1 %_37, %_38, !dbg !857
  call void @llvm.assume(i1 %_39), !dbg !857
  %32 = call ptr @__rust_alloc_zeroed(i64 %layout.1, i64 %_36) #16, !dbg !858
  store ptr %32, ptr %raw_ptr, align 8, !dbg !858
  br label %bb5, !dbg !835

bb5:                                              ; preds = %bb3, %bb4
  %ptr22 = load ptr, ptr %raw_ptr, align 8, !dbg !859, !noundef !23
  store ptr %ptr22, ptr %ptr.dbg.spill23, align 8, !dbg !859
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !860, metadata !DIExpression()), !dbg !866
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !867, metadata !DIExpression()), !dbg !870
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !872, metadata !DIExpression()), !dbg !876
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !878, metadata !DIExpression()), !dbg !883
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !885, metadata !DIExpression()), !dbg !888
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !890, metadata !DIExpression()), !dbg !893
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !895, metadata !DIExpression()), !dbg !899
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !902, metadata !DIExpression()), !dbg !905
  %_52 = ptrtoint ptr %ptr22 to i64, !dbg !907
  %_50 = icmp eq i64 %_52, 0, !dbg !908
  %_49 = xor i1 %_50, true, !dbg !909
  br i1 %_49, label %bb14, label %bb15, !dbg !909

bb15:                                             ; preds = %bb5
  store ptr null, ptr %self7, align 8, !dbg !910
  br label %bb16, !dbg !911

bb14:                                             ; preds = %bb5
  store ptr %ptr22, ptr %_51, align 8, !dbg !912
  %33 = load ptr, ptr %_51, align 8, !dbg !913, !nonnull !23, !noundef !23
  store ptr %33, ptr %self7, align 8, !dbg !913
  br label %bb16, !dbg !911

bb16:                                             ; preds = %bb14, %bb15
  %34 = load ptr, ptr %self7, align 8, !dbg !914, !noundef !23
  %35 = ptrtoint ptr %34 to i64, !dbg !914
  %36 = icmp eq i64 %35, 0, !dbg !914
  %_56 = select i1 %36, i64 0, i64 1, !dbg !914
  %37 = icmp eq i64 %_56, 0, !dbg !915
  br i1 %37, label %bb17, label %bb18, !dbg !915

bb17:                                             ; preds = %bb16
  store ptr null, ptr %self6, align 8, !dbg !916
  br label %bb19, !dbg !917

bb18:                                             ; preds = %bb16
  %v = load ptr, ptr %self7, align 8, !dbg !918, !nonnull !23, !noundef !23
  store ptr %v, ptr %v.dbg.spill, align 8, !dbg !918
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill, metadata !608, metadata !DIExpression()), !dbg !919
  store ptr %v, ptr %self6, align 8, !dbg !920
  br label %bb19, !dbg !921

bb19:                                             ; preds = %bb18, %bb17
  %38 = load ptr, ptr %self6, align 8, !dbg !922, !noundef !23
  %39 = ptrtoint ptr %38 to i64, !dbg !922
  %40 = icmp eq i64 %39, 0, !dbg !922
  %_58 = select i1 %40, i64 1, i64 0, !dbg !922
  %41 = icmp eq i64 %_58, 0, !dbg !923
  br i1 %41, label %bb21, label %bb20, !dbg !923

bb21:                                             ; preds = %bb19
  %v24 = load ptr, ptr %self6, align 8, !dbg !924, !nonnull !23, !noundef !23
  store ptr %v24, ptr %v.dbg.spill25, align 8, !dbg !924
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill25, metadata !638, metadata !DIExpression()), !dbg !925
  store ptr %v24, ptr %_8, align 8, !dbg !926
  br label %bb6, !dbg !927

bb20:                                             ; preds = %bb19
  store ptr null, ptr %_8, align 8, !dbg !928
  br label %bb6, !dbg !929

bb6:                                              ; preds = %bb20, %bb21
  %42 = load ptr, ptr %_8, align 8, !dbg !641, !noundef !23
  %43 = ptrtoint ptr %42 to i64, !dbg !641
  %44 = icmp eq i64 %43, 0, !dbg !641
  %_12 = select i1 %44, i64 1, i64 0, !dbg !641
  %45 = icmp eq i64 %_12, 0, !dbg !641
  br i1 %45, label %bb7, label %bb9, !dbg !641

bb7:                                              ; preds = %bb6
  %ptr26 = load ptr, ptr %_8, align 8, !dbg !641, !nonnull !23, !noundef !23
  store ptr %ptr26, ptr %ptr.dbg.spill27, align 8, !dbg !641
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !506, metadata !DIExpression()), !dbg !930
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !528, metadata !DIExpression()), !dbg !931
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !719, metadata !DIExpression()), !dbg !932
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !933, metadata !DIExpression()), !dbg !936
  store ptr %ptr26, ptr %data.dbg.spill28, align 8, !dbg !938
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill28, metadata !725, metadata !DIExpression()), !dbg !939
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill28, metadata !940, metadata !DIExpression()), !dbg !943
  store ptr %ptr26, ptr %data_address.dbg.spill29, align 8, !dbg !945
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill29, metadata !731, metadata !DIExpression()), !dbg !946
  store ptr %ptr26, ptr %_65, align 8, !dbg !947
  %46 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 1, !dbg !947
  store i64 %layout.1, ptr %46, align 8, !dbg !947
  %47 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 0, !dbg !948
  %48 = load ptr, ptr %47, align 8, !dbg !948, !noundef !23
  %49 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 1, !dbg !948
  %50 = load i64, ptr %49, align 8, !dbg !948, !noundef !23
  %51 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 0, !dbg !948
  store ptr %48, ptr %51, align 8, !dbg !948
  %52 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 1, !dbg !948
  store i64 %50, ptr %52, align 8, !dbg !948
  %53 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 0, !dbg !948
  %ptr.030 = load ptr, ptr %53, align 8, !dbg !948, !noundef !23
  %54 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 1, !dbg !948
  %ptr.131 = load i64, ptr %54, align 8, !dbg !948, !noundef !23
  %55 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill32, i32 0, i32 0, !dbg !948
  store ptr %ptr.030, ptr %55, align 8, !dbg !948
  %56 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill32, i32 0, i32 1, !dbg !948
  store i64 %ptr.131, ptr %56, align 8, !dbg !948
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !949, metadata !DIExpression()), !dbg !952
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !954, metadata !DIExpression()), !dbg !958
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !961, metadata !DIExpression()), !dbg !964
  %57 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !966
  store ptr %ptr.030, ptr %57, align 8, !dbg !966
  %58 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !966
  store i64 %ptr.131, ptr %58, align 8, !dbg !966
  %59 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !967
  %60 = load ptr, ptr %59, align 8, !dbg !967, !nonnull !23, !noundef !23
  %61 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !967
  %62 = load i64, ptr %61, align 8, !dbg !967, !noundef !23
  %63 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !967
  store ptr %60, ptr %63, align 8, !dbg !967
  %64 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !967
  store i64 %62, ptr %64, align 8, !dbg !967
  br label %bb10, !dbg !968

bb9:                                              ; preds = %bb6
  store ptr null, ptr %_0, align 8, !dbg !969
  br label %bb10, !dbg !814

bb8:                                              ; No predecessors!
  unreachable, !dbg !641
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal align 1 ptr @"_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17hd815ffd15031129bE"(ptr %raw) unnamed_addr #2 !dbg !970 {
start:
  %raw.dbg.spill = alloca ptr, align 8
  %_3 = alloca ptr, align 8
  %_2 = alloca ptr, align 8
  %_0 = alloca ptr, align 8
  %alloc.dbg.spill = alloca %"alloc::alloc::Global", align 1
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !981, metadata !DIExpression()), !dbg !990
  store ptr %raw, ptr %raw.dbg.spill, align 8, !dbg !990
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !978, metadata !DIExpression()), !dbg !992
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !987, metadata !DIExpression()), !dbg !993
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !994, metadata !DIExpression()), !dbg !1012
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !1014, metadata !DIExpression()), !dbg !1020
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !1022, metadata !DIExpression()), !dbg !1028
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !1031, metadata !DIExpression()), !dbg !1036
  store ptr %raw, ptr %_3, align 8, !dbg !1038
  %0 = load ptr, ptr %_3, align 8, !dbg !1039, !nonnull !23, !noundef !23
  store ptr %0, ptr %_2, align 8, !dbg !1039
  %1 = load ptr, ptr %_2, align 8, !dbg !1040, !nonnull !23, !noundef !23
  store ptr %1, ptr %_0, align 8, !dbg !1040
  %2 = load ptr, ptr %_0, align 8, !dbg !1041, !nonnull !23, !align !1042, !noundef !23
  ret ptr %2, !dbg !1041
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @"_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17ha09a5c1db139dec1E"(ptr align 1 %b) unnamed_addr #2 !dbg !1043 {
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
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1047, metadata !DIExpression()), !dbg !1048
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1049, metadata !DIExpression()), !dbg !1061
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1063, metadata !DIExpression()), !dbg !1074
  store ptr %b.dbg.spill, ptr %src.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %src.ref0.dbg.spill, metadata !1076, metadata !DIExpression()), !dbg !1085
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1087, metadata !DIExpression()), !dbg !1093
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1095, metadata !DIExpression()), !dbg !1106
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !1060, metadata !DIExpression()), !dbg !1108
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !1072, metadata !DIExpression()), !dbg !1109
  store ptr %self, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1110, metadata !DIExpression()), !dbg !1119
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1120, metadata !DIExpression()), !dbg !1126
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1058, metadata !DIExpression()), !dbg !1128
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1129, metadata !DIExpression()), !dbg !1135
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1144, metadata !DIExpression()), !dbg !1147
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1149, metadata !DIExpression()), !dbg !1155
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !1058, metadata !DIExpression()), !dbg !1128
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !1144, metadata !DIExpression()), !dbg !1147
  store ptr %b, ptr %self, align 8, !dbg !1157
  %self1 = load ptr, ptr %self, align 8, !dbg !1107, !nonnull !23, !noundef !23
  store ptr %self1, ptr %self.dbg.spill2, align 8, !dbg !1107
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1120, metadata !DIExpression()), !dbg !1126
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1158, metadata !DIExpression()), !dbg !1161
  store ptr %self1, ptr %reference.dbg.spill, align 8, !dbg !1163
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !1142, metadata !DIExpression()), !dbg !1164
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !1165, metadata !DIExpression()), !dbg !1171
  store ptr %self1, ptr %leaked, align 8, !dbg !1173
  %_13 = load ptr, ptr %leaked, align 8, !dbg !1174, !noundef !23
  store ptr %_13, ptr %_2, align 8, !dbg !1175
  %_0 = load ptr, ptr %_2, align 8, !dbg !1062, !noundef !23
  ret ptr %_0, !dbg !1176
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17hea25389abef28e78E"(ptr align 1 %self, ptr %ptr, i64 %layout.0, i64 %layout.1) unnamed_addr #2 !dbg !1177 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1181, metadata !DIExpression()), !dbg !1184
  store ptr %ptr, ptr %ptr.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1182, metadata !DIExpression()), !dbg !1185
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1186, metadata !DIExpression()), !dbg !1189
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0
  store i64 %layout.0, ptr %0, align 8
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1
  store i64 %layout.1, ptr %1, align 8
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !1183, metadata !DIExpression()), !dbg !1191
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1192, metadata !DIExpression()), !dbg !1195
  %2 = icmp eq i64 %layout.1, 0, !dbg !1197
  br i1 %2, label %bb2, label %bb1, !dbg !1197

bb2:                                              ; preds = %start
  br label %bb3, !dbg !1198

bb1:                                              ; preds = %start
  store ptr %ptr, ptr %ptr.dbg.spill1, align 8, !dbg !1199
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill1, metadata !1200, metadata !DIExpression()), !dbg !1206
  store i64 %layout.1, ptr %layout.dbg.spill2, align 8, !dbg !1208
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill2, metadata !1205, metadata !DIExpression()), !dbg !1209
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill3, align 8, !dbg !1208
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill3, metadata !1210, metadata !DIExpression()), !dbg !1213
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill4, align 8, !dbg !1208
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill4, metadata !1215, metadata !DIExpression()), !dbg !1218
  store i64 %layout.0, ptr %layout.dbg.spill5, align 8, !dbg !1208
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !1205, metadata !DIExpression()), !dbg !1209
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill6, align 8, !dbg !1208
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill6, metadata !1210, metadata !DIExpression()), !dbg !1213
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill7, align 8, !dbg !1208
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill7, metadata !1215, metadata !DIExpression()), !dbg !1218
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !1220, metadata !DIExpression()), !dbg !1223
  store i64 %layout.0, ptr %_8, align 8, !dbg !1225
  %_9 = load i64, ptr %_8, align 8, !dbg !1225, !range !425, !noundef !23
  %_10 = icmp uge i64 %_9, 1, !dbg !1225
  %_11 = icmp ule i64 %_9, -9223372036854775808, !dbg !1225
  %_12 = and i1 %_10, %_11, !dbg !1225
  call void @llvm.assume(i1 %_12), !dbg !1225
  call void @__rust_dealloc(ptr %ptr, i64 %layout.1, i64 %_9) #16, !dbg !1226
  br label %bb3, !dbg !1198

bb3:                                              ; preds = %bb1, %bb2
  ret void, !dbg !1227
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h63207965ce59abfbE"(ptr align 8 %self) unnamed_addr #2 !dbg !1228 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1234, metadata !DIExpression()), !dbg !1239
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !1237, metadata !DIExpression()), !dbg !1240
  store ptr %layout, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1241, metadata !DIExpression()), !dbg !1244
  call void @llvm.dbg.declare(metadata ptr %self1, metadata !1246, metadata !DIExpression()), !dbg !1249
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1265, metadata !DIExpression()), !dbg !1271
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1273, metadata !DIExpression()), !dbg !1279
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1281, metadata !DIExpression()), !dbg !1284
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1273, metadata !DIExpression()), !dbg !1279
  call void @llvm.dbg.declare(metadata ptr %unique.dbg.spill, metadata !1265, metadata !DIExpression()), !dbg !1271
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1235, metadata !DIExpression()), !dbg !1286
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1287, metadata !DIExpression()), !dbg !1290
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1263, metadata !DIExpression()), !dbg !1292
  %ptr = load ptr, ptr %self, align 8, !dbg !1293, !nonnull !23, !noundef !23
  store ptr %ptr, ptr %ptr.dbg.spill3, align 8, !dbg !1293
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1235, metadata !DIExpression()), !dbg !1286
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1287, metadata !DIExpression()), !dbg !1290
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1294, metadata !DIExpression()), !dbg !1297
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1263, metadata !DIExpression()), !dbg !1292
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1299, metadata !DIExpression()), !dbg !1305
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1307, metadata !DIExpression()), !dbg !1310
  store ptr %ptr, ptr %t.dbg.spill, align 8, !dbg !1312
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1313, metadata !DIExpression()), !dbg !1322
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1324, metadata !DIExpression()), !dbg !1329
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1331, metadata !DIExpression()), !dbg !1334
  store i64 8, ptr %1, align 8, !dbg !1336
  %_10 = load i64, ptr %1, align 8, !dbg !1336, !noundef !23
  store i64 1, ptr %0, align 8, !dbg !1337
  %_11 = load i64, ptr %0, align 8, !dbg !1337, !noundef !23
  store i64 %_10, ptr %size.dbg.spill, align 8, !dbg !1338
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1319, metadata !DIExpression()), !dbg !1339
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1340, metadata !DIExpression()), !dbg !1344
  store i64 %_11, ptr %align.dbg.spill, align 8, !dbg !1338
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1321, metadata !DIExpression()), !dbg !1346
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1343, metadata !DIExpression()), !dbg !1347
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1348, metadata !DIExpression()), !dbg !1351
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1353, metadata !DIExpression()), !dbg !1357
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1360, metadata !DIExpression()), !dbg !1364
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1366, metadata !DIExpression()), !dbg !1370
  %2 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1372
  store i64 %_10, ptr %2, align 8, !dbg !1372
  store i64 %_11, ptr %layout, align 8, !dbg !1372
  %3 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1373
  %_5 = load i64, ptr %3, align 8, !dbg !1373, !noundef !23
  %4 = icmp eq i64 %_5, 0, !dbg !1374
  br i1 %4, label %bb3, label %bb1, !dbg !1374

bb3:                                              ; preds = %start
  br label %bb4, !dbg !1375

bb1:                                              ; preds = %start
  store ptr %ptr, ptr %ptr.dbg.spill4, align 8, !dbg !1376
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1377, metadata !DIExpression()), !dbg !1380
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1382, metadata !DIExpression()), !dbg !1386
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1389, metadata !DIExpression()), !dbg !1392
  store ptr %ptr, ptr %self1, align 8, !dbg !1394
  %_22 = load ptr, ptr %self1, align 8, !dbg !1395, !noundef !23
  store ptr %_22, ptr %ptr.dbg.spill5, align 8, !dbg !1395
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1396, metadata !DIExpression()), !dbg !1402
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1404, metadata !DIExpression()), !dbg !1407
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1409, metadata !DIExpression()), !dbg !1413
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1416, metadata !DIExpression()), !dbg !1419
  store ptr %_22, ptr %unique, align 8, !dbg !1421
  %_27 = load ptr, ptr %unique, align 8, !dbg !1422, !noundef !23
  store ptr %_27, ptr %ptr.dbg.spill6, align 8, !dbg !1422
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1423, metadata !DIExpression()), !dbg !1426
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1428, metadata !DIExpression()), !dbg !1432
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1435, metadata !DIExpression()), !dbg !1438
  store ptr %_27, ptr %_8, align 8, !dbg !1440
  %5 = load ptr, ptr %_8, align 8, !dbg !1441, !nonnull !23, !noundef !23
  %6 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !1441
  %7 = load i64, ptr %6, align 8, !dbg !1441, !range !425, !noundef !23
  %8 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1441
  %9 = load i64, ptr %8, align 8, !dbg !1441, !noundef !23
  call void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17hea25389abef28e78E"(ptr align 1 %self, ptr %5, i64 %7, i64 %9), !dbg !1441
  br label %bb4, !dbg !1375

bb4:                                              ; preds = %bb1, %bb3
  ret void, !dbg !1442
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN34b53_memmove_return_exact_alias_uaf4main17hdbc2cc9d201e9ca2E() unnamed_addr #1 personality ptr @rust_eh_personality !dbg !1443 {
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
  call void @llvm.dbg.declare(metadata ptr %src, metadata !1449, metadata !DIExpression()), !dbg !1454
  %5 = getelementptr inbounds [8 x i8], ptr %_3, i64 0, i64 0, !dbg !1455
  store i8 65, ptr %5, align 1, !dbg !1455
  %6 = getelementptr inbounds [8 x i8], ptr %_3, i64 0, i64 1, !dbg !1455
  store i8 66, ptr %6, align 1, !dbg !1455
  %7 = getelementptr inbounds [8 x i8], ptr %_3, i64 0, i64 2, !dbg !1455
  store i8 67, ptr %7, align 1, !dbg !1455
  %8 = getelementptr inbounds [8 x i8], ptr %_3, i64 0, i64 3, !dbg !1455
  store i8 0, ptr %8, align 1, !dbg !1455
  %9 = getelementptr inbounds [8 x i8], ptr %_3, i64 0, i64 4, !dbg !1455
  store i8 1, ptr %9, align 1, !dbg !1455
  %10 = getelementptr inbounds [8 x i8], ptr %_3, i64 0, i64 5, !dbg !1455
  store i8 2, ptr %10, align 1, !dbg !1455
  %11 = getelementptr inbounds [8 x i8], ptr %_3, i64 0, i64 6, !dbg !1455
  store i8 3, ptr %11, align 1, !dbg !1455
  %12 = getelementptr inbounds [8 x i8], ptr %_3, i64 0, i64 7, !dbg !1455
  store i8 4, ptr %12, align 1, !dbg !1455
  %13 = load i64, ptr %_3, align 1, !dbg !1456
  store i64 %13, ptr %1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %x.i3, ptr align 8 %1, i64 8, i1 false)
  call void @llvm.dbg.declare(metadata ptr %x.i3, metadata !1457, metadata !DIExpression()), !dbg !1463
  %_4.i4 = invoke ptr @_ZN5alloc5alloc15exchange_malloc17ha9167de69efc0339E(i64 8, i64 1)
          to label %"_ZN5alloc5boxed12Box$LT$T$GT$3new17haa44620df5ff8aefE.exit6" unwind label %cleanup.i5, !dbg !1465

cleanup.i5:                                       ; preds = %start
  %14 = landingpad { ptr, i32 }
          cleanup
  %15 = extractvalue { ptr, i32 } %14, 0
  %16 = extractvalue { ptr, i32 } %14, 1
  store ptr %15, ptr %0, align 8
  %17 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1
  store i32 %16, ptr %17, align 8
  %18 = load ptr, ptr %0, align 8, !dbg !1466, !noundef !23
  %19 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !1466
  %20 = load i32, ptr %19, align 8, !dbg !1466, !noundef !23
  %21 = insertvalue { ptr, i32 } poison, ptr %18, 0, !dbg !1466
  %22 = insertvalue { ptr, i32 } %21, i32 %20, 1, !dbg !1466
  resume { ptr, i32 } %22, !dbg !1466

"_ZN5alloc5boxed12Box$LT$T$GT$3new17haa44620df5ff8aefE.exit6": ; preds = %start
  %23 = load <8 x i8>, ptr %x.i3, align 1, !dbg !1467
  store <8 x i8> %23, ptr %_4.i4, align 1, !dbg !1467
  %base = call ptr @"_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17ha09a5c1db139dec1E"(ptr align 1 %_4.i4), !dbg !1468
  store ptr %base, ptr %base.dbg.spill, align 8, !dbg !1468
  call void @llvm.dbg.declare(metadata ptr %base.dbg.spill, metadata !1447, metadata !DIExpression()), !dbg !1469
  %24 = getelementptr inbounds [8 x i8], ptr %_5, i64 0, i64 0, !dbg !1470
  call void @llvm.memset.p0.i64(ptr align 1 %24, i8 1, i64 8, i1 false), !dbg !1470
  %25 = load i64, ptr %_5, align 1, !dbg !1471
  store i64 %25, ptr %3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %x.i, ptr align 8 %3, i64 8, i1 false)
  call void @llvm.dbg.declare(metadata ptr %x.i, metadata !1457, metadata !DIExpression()), !dbg !1472
  %_4.i = invoke ptr @_ZN5alloc5alloc15exchange_malloc17ha9167de69efc0339E(i64 8, i64 1)
          to label %"_ZN5alloc5boxed12Box$LT$T$GT$3new17haa44620df5ff8aefE.exit" unwind label %cleanup.i, !dbg !1474

cleanup.i:                                        ; preds = %"_ZN5alloc5boxed12Box$LT$T$GT$3new17haa44620df5ff8aefE.exit6"
  %26 = landingpad { ptr, i32 }
          cleanup
  %27 = extractvalue { ptr, i32 } %26, 0
  %28 = extractvalue { ptr, i32 } %26, 1
  store ptr %27, ptr %2, align 8
  %29 = getelementptr inbounds { ptr, i32 }, ptr %2, i32 0, i32 1
  store i32 %28, ptr %29, align 8
  %30 = load ptr, ptr %2, align 8, !dbg !1475, !noundef !23
  %31 = getelementptr inbounds { ptr, i32 }, ptr %2, i32 0, i32 1, !dbg !1475
  %32 = load i32, ptr %31, align 8, !dbg !1475, !noundef !23
  %33 = insertvalue { ptr, i32 } poison, ptr %30, 0, !dbg !1475
  %34 = insertvalue { ptr, i32 } %33, i32 %32, 1, !dbg !1475
  resume { ptr, i32 } %34, !dbg !1475

"_ZN5alloc5boxed12Box$LT$T$GT$3new17haa44620df5ff8aefE.exit": ; preds = %"_ZN5alloc5boxed12Box$LT$T$GT$3new17haa44620df5ff8aefE.exit6"
  %35 = load <8 x i8>, ptr %x.i, align 1, !dbg !1476
  store <8 x i8> %35, ptr %_4.i, align 1, !dbg !1476
  store ptr %_4.i, ptr %src, align 8, !dbg !1471
  store ptr %base, ptr %self.dbg.spill.i, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill.i, metadata !1477, metadata !DIExpression()), !dbg !1484
  br label %bb4, !dbg !1486

bb12:                                             ; preds = %cleanup
  invoke void @"_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17h72f2c139718141ebE"(ptr align 8 %src) #13
          to label %bb13 unwind label %terminate, !dbg !1487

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

bb4:                                              ; preds = %"_ZN5alloc5boxed12Box$LT$T$GT$3new17haa44620df5ff8aefE.exit"
  %_20 = load ptr, ptr %src, align 8, !dbg !1488, !noundef !23
  store ptr %_20, ptr %self.dbg.spill.i2, align 8
  %41 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill.i2, i32 0, i32 1
  store i64 8, ptr %41, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill.i2, metadata !1489, metadata !DIExpression()), !dbg !1501
  br label %bb5, !dbg !1503

bb5:                                              ; preds = %bb4
  store ptr %_20, ptr %self.dbg.spill.i1, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill.i1, metadata !1504, metadata !DIExpression()), !dbg !1514
  br label %bb6, !dbg !1516

bb6:                                              ; preds = %bb5
  %returned = invoke ptr @memmove(ptr %base, ptr %_20, i64 8)
          to label %bb7 unwind label %cleanup, !dbg !1517

bb7:                                              ; preds = %bb6
  store ptr %returned, ptr %returned.dbg.spill, align 8, !dbg !1517
  call void @llvm.dbg.declare(metadata ptr %returned.dbg.spill, metadata !1451, metadata !DIExpression()), !dbg !1518
  %_14 = invoke align 1 ptr @"_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17hd815ffd15031129bE"(ptr %base)
          to label %bb8 unwind label %cleanup, !dbg !1519

bb8:                                              ; preds = %bb7
  invoke void @_ZN4core3mem4drop17h2f63d8342c3c0e1aE(ptr align 1 %_14)
          to label %bb9 unwind label %cleanup, !dbg !1520

bb9:                                              ; preds = %bb8
  %_17 = load i8, ptr %returned, align 1, !dbg !1521, !noundef !23
  %_16 = invoke i8 @_ZN4core4hint9black_box17h28bda6e631c95588E(i8 %_17)
          to label %bb10 unwind label %cleanup, !dbg !1522

bb10:                                             ; preds = %bb9
  call void @"_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17h72f2c139718141ebE"(ptr align 8 %src), !dbg !1487
  ret void, !dbg !1523

terminate:                                        ; preds = %bb12
  %42 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %43 = extractvalue { ptr, i32 } %42, 0
  %44 = extractvalue { ptr, i32 } %42, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #14, !dbg !1524
  unreachable, !dbg !1524

bb13:                                             ; preds = %bb12
  %45 = load ptr, ptr %4, align 8, !dbg !1524, !noundef !23
  %46 = getelementptr inbounds { ptr, i32 }, ptr %4, i32 0, i32 1, !dbg !1524
  %47 = load i32, ptr %46, align 8, !dbg !1524, !noundef !23
  %48 = insertvalue { ptr, i32 } poison, ptr %45, 0, !dbg !1524
  %49 = insertvalue { ptr, i32 } %48, i32 %47, 1, !dbg !1524
  resume { ptr, i32 } %49, !dbg !1524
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
  %4 = call i64 @_ZN3std2rt10lang_start17h2f164b09308c4448E(ptr @_ZN34b53_memmove_return_exact_alias_uaf4main17hdbc2cc9d201e9ca2E, i64 %3, ptr %1, i8 0)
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
!31 = !DIFile(filename: "src/main.rs/@/1czxh1of2rz6hnvz", directory: "/tmp/project")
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
!110 = distinct !DISubprogram(name: "__rust_begin_short_backtrace<fn(), ()>", linkageName: "_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h62c56d46936e6b0eE", scope: !112, file: !111, line: 131, type: !114, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !120, retainedNodes: !116)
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
!124 = distinct !DISubprogram(name: "black_box<()>", linkageName: "_ZN4core4hint9black_box17h59e9017188397ce1E", scope: !126, file: !125, line: 292, type: !127, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !130, retainedNodes: !129)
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
!137 = !{i32 337439}
!138 = !DILocation(line: 141, column: 2, scope: !110)
!139 = distinct !DISubprogram(name: "lang_start<()>", linkageName: "_ZN3std2rt10lang_start17h2f164b09308c4448E", scope: !16, file: !140, line: 159, type: !141, scopeLine: 159, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !130, retainedNodes: !146)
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
!162 = distinct !DISubprogram(name: "{closure#0}<()>", linkageName: "_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h3a7d43685cf69291E", scope: !15, file: !140, line: 166, type: !163, scopeLine: 166, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !130, retainedNodes: !167)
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
!173 = distinct !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217ha15d11ca8cec507fE", scope: !175, file: !174, line: 1888, type: !186, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !188, retainedNodes: !189)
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
!188 = !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217ha15d11ca8cec507fE", scope: !175, file: !174, line: 1888, type: !186, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!189 = !{!172}
!190 = !DILocation(line: 1888, column: 19, scope: !173, inlinedAt: !191)
!191 = !DILocation(line: 166, column: 92, scope: !162)
!192 = !DILocalVariable(name: "self", scope: !193, file: !194, line: 593, type: !200, align: 8)
!193 = distinct !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217ha045ae8c0daf51cfE", scope: !179, file: !194, line: 593, type: !195, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !198, retainedNodes: !199)
!194 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys/unix/process/process_common.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc99ea2d03ef7296b61bb7763bd7a561")
!195 = !DISubroutineType(types: !196)
!196 = !{!165, !197}
!197 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::sys::unix::process::process_common::ExitCode", baseType: !179, size: 64, align: 64, dwarfAddressSpace: 0)
!198 = !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217ha045ae8c0daf51cfE", scope: !179, file: !194, line: 593, type: !195, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!199 = !{!192}
!200 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::sys::unix::process::process_common::ExitCode", baseType: !179, size: 64, align: 64, dwarfAddressSpace: 0)
!201 = !DILocation(line: 593, column: 19, scope: !193, inlinedAt: !202)
!202 = !DILocation(line: 1889, column: 16, scope: !173, inlinedAt: !191)
!203 = !DILocation(line: 594, column: 9, scope: !193, inlinedAt: !202)
!204 = !DILocation(line: 166, column: 100, scope: !162)
!205 = distinct !DISubprogram(name: "drop<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN4core3mem4drop17h2f63d8342c3c0e1aE", scope: !207, file: !206, line: 987, type: !208, scopeLine: 987, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !216, retainedNodes: !214)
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
!221 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hdd04c125df6fff44E", scope: !223, file: !222, line: 250, type: !226, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !232, retainedNodes: !229)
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
!236 = distinct !DISubprogram(name: "call_once<fn(), ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17h23376d06509807c6E", scope: !223, file: !222, line: 250, type: !114, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !240, retainedNodes: !237)
!237 = !{!238, !239}
!238 = !DILocalVariable(arg: 1, scope: !236, file: !222, line: 250, type: !20)
!239 = !DILocalVariable(arg: 2, scope: !236, file: !222, line: 250, type: !7)
!240 = !{!241, !234}
!241 = !DITemplateTypeParameter(name: "Self", type: !20)
!242 = !DILocation(line: 250, column: 5, scope: !236)
!243 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17h84657a75b4787fe5E", scope: !223, file: !222, line: 250, type: !244, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !232, retainedNodes: !246)
!244 = !DISubroutineType(types: !245)
!245 = !{!165, !14}
!246 = !{!247, !248}
!247 = !DILocalVariable(arg: 1, scope: !243, file: !222, line: 250, type: !14)
!248 = !DILocalVariable(arg: 2, scope: !243, file: !222, line: 250, type: !7)
!249 = !DILocation(line: 250, column: 5, scope: !243)
!250 = distinct !DISubprogram(name: "drop_in_place<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17h72f2c139718141ebE", scope: !42, file: !251, line: 497, type: !252, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !216, retainedNodes: !255)
!251 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "dfdd5a2e45dc68ca91fd8b633881a6d6")
!252 = !DISubroutineType(types: !253)
!253 = !{null, !254}
!254 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::boxed::Box<[u8; 8], alloc::alloc::Global>", baseType: !210, size: 64, align: 64, dwarfAddressSpace: 0)
!255 = !{!256}
!256 = !DILocalVariable(arg: 1, scope: !250, file: !251, line: 497, type: !254)
!257 = !DILocation(line: 497, column: 1, scope: !250)
!258 = distinct !DISubprogram(name: "drop_in_place<std::rt::lang_start::{closure_env#0}<()>>", linkageName: "_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h8055f737bec355c1E", scope: !42, file: !251, line: 497, type: !259, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !263, retainedNodes: !261)
!259 = !DISubroutineType(types: !260)
!260 = !{null, !228}
!261 = !{!262}
!262 = !DILocalVariable(arg: 1, scope: !258, file: !251, line: 497, type: !228)
!263 = !{!264}
!264 = !DITemplateTypeParameter(name: "T", type: !14)
!265 = !DILocation(line: 497, column: 1, scope: !258)
!266 = distinct !DISubprogram(name: "black_box<u8>", linkageName: "_ZN4core4hint9black_box17h28bda6e631c95588E", scope: !126, file: !125, line: 292, type: !267, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !271, retainedNodes: !269)
!267 = !DISubroutineType(types: !268)
!268 = !{!36, !36}
!269 = !{!270}
!270 = !DILocalVariable(name: "dummy", arg: 1, scope: !266, file: !125, line: 292, type: !36)
!271 = !{!272}
!272 = !DITemplateTypeParameter(name: "T", type: !36)
!273 = !DILocation(line: 292, column: 27, scope: !266)
!274 = !DILocation(line: 293, column: 5, scope: !266)
!275 = !DILocation(line: 294, column: 2, scope: !266)
!276 = distinct !DISubprogram(name: "report", linkageName: "_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h0d9483e925866e62E", scope: !277, file: !174, line: 2252, type: !278, scopeLine: 2252, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !280)
!277 = !DINamespace(name: "{impl#53}", scope: !176)
!278 = !DISubroutineType(types: !279)
!279 = !{!175, !7}
!280 = !{!281, !282}
!281 = !DILocalVariable(name: "self", scope: !276, file: !174, line: 2252, type: !7, align: 1)
!282 = !DILocalVariable(arg: 1, scope: !276, file: !174, line: 2252, type: !7)
!283 = !DILocation(line: 2252, column: 15, scope: !276)
!284 = !DILocation(line: 2254, column: 6, scope: !276)
!285 = distinct !DISubprogram(name: "exchange_malloc", linkageName: "_ZN5alloc5alloc15exchange_malloc17ha9167de69efc0339E", scope: !287, file: !286, line: 328, type: !289, scopeLine: 328, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !292)
!286 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/alloc.rs", directory: "", checksumkind: CSK_MD5, checksum: "32e6a138584dd961a3642ece9b031484")
!287 = !DINamespace(name: "alloc", scope: !288)
!288 = !DINamespace(name: "alloc", scope: null)
!289 = !DISubroutineType(types: !290)
!290 = !{!291, !9, !9}
!291 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut u8", baseType: !36, size: 64, align: 64, dwarfAddressSpace: 0)
!292 = !{!293, !294, !295, !306}
!293 = !DILocalVariable(name: "size", arg: 1, scope: !285, file: !286, line: 328, type: !9)
!294 = !DILocalVariable(name: "align", arg: 2, scope: !285, file: !286, line: 328, type: !9)
!295 = !DILocalVariable(name: "layout", scope: !296, file: !286, line: 329, type: !297, align: 8)
!296 = distinct !DILexicalBlock(scope: !285, file: !286, line: 329, column: 5)
!297 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Layout", scope: !298, file: !2, size: 128, align: 64, elements: !300, templateParams: !23, identifier: "e572e2d8e4a66b3b4c62801a14a42022")
!298 = !DINamespace(name: "layout", scope: !299)
!299 = !DINamespace(name: "alloc", scope: !35)
!300 = !{!301, !302}
!301 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !297, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!302 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !297, file: !2, baseType: !303, size: 64, align: 64)
!303 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Alignment", scope: !41, file: !2, size: 64, align: 64, elements: !304, templateParams: !23, identifier: "53e7465057f5059f4d4815ecaef0aed4")
!304 = !{!305}
!305 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !303, file: !2, baseType: !40, size: 64, align: 64)
!306 = !DILocalVariable(name: "ptr", scope: !307, file: !286, line: 331, type: !308, align: 8)
!307 = distinct !DILexicalBlock(scope: !296, file: !286, line: 331, column: 9)
!308 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<[u8]>", scope: !309, file: !2, size: 128, align: 64, elements: !310, templateParams: !271, identifier: "ea95251820f559e0bdd42ec243da4f79")
!309 = !DINamespace(name: "non_null", scope: !42)
!310 = !{!311}
!311 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !308, file: !2, baseType: !312, size: 128, align: 64)
!312 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*const [u8]", file: !2, size: 128, align: 64, elements: !313, templateParams: !23, identifier: "a329dffc2f36de2e98a77091932cf429")
!313 = !{!314, !316}
!314 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !312, file: !2, baseType: !315, size: 64, align: 64)
!315 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !36, size: 64, align: 64, dwarfAddressSpace: 0)
!316 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !312, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!317 = !DILocation(line: 240, column: 17, scope: !318, inlinedAt: !345)
!318 = distinct !DISubprogram(name: "allocate", linkageName: "_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$8allocate17h962d07da0174b84aE", scope: !319, file: !286, line: 240, type: !320, scopeLine: 240, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !342)
!319 = !DINamespace(name: "{impl#1}", scope: !287)
!320 = !DISubroutineType(types: !321)
!321 = !{!322, !340, !297}
!322 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::ptr::non_null::NonNull<[u8]>, core::alloc::AllocError>", scope: !323, file: !2, size: 128, align: 64, elements: !324, templateParams: !23, identifier: "470de7d6de9fbee3663d1e141671a6e")
!323 = !DINamespace(name: "result", scope: !35)
!324 = !{!325}
!325 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !322, file: !2, size: 128, align: 64, elements: !326, templateParams: !23, identifier: "51aed2fc79160140893dd6b7deb9b642", discriminator: !339)
!326 = !{!327, !335}
!327 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !325, file: !2, baseType: !328, size: 128, align: 64)
!328 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !322, file: !2, size: 128, align: 64, elements: !329, templateParams: !331, identifier: "5f970237e6f55a03c8a6d5e546051fe2")
!329 = !{!330}
!330 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !328, file: !2, baseType: !308, size: 128, align: 64)
!331 = !{!332, !333}
!332 = !DITemplateTypeParameter(name: "T", type: !308)
!333 = !DITemplateTypeParameter(name: "E", type: !334)
!334 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AllocError", scope: !299, file: !2, align: 8, elements: !23, identifier: "4a206373d5ca551dd28e3255f57855ed")
!335 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !325, file: !2, baseType: !336, size: 128, align: 64, extraData: i128 0)
!336 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !322, file: !2, size: 128, align: 64, elements: !337, templateParams: !331, identifier: "1daada0c240980d7c5e9605bf575cfcd")
!337 = !{!338}
!338 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !336, file: !2, baseType: !334, align: 8)
!339 = !DIDerivedType(tag: DW_TAG_member, scope: !322, file: !2, baseType: !43, size: 64, align: 64, flags: DIFlagArtificial)
!340 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::alloc::Global", baseType: !341, size: 64, align: 64, dwarfAddressSpace: 0)
!341 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Global", scope: !287, file: !2, align: 8, elements: !23, identifier: "88df75db01bbb9c13c65e01a4721ecc")
!342 = !{!343, !344}
!343 = !DILocalVariable(name: "self", scope: !318, file: !286, line: 240, type: !340, align: 8)
!344 = !DILocalVariable(name: "layout", arg: 2, scope: !318, file: !286, line: 240, type: !297)
!345 = !DILocation(line: 330, column: 18, scope: !296)
!346 = !DILocation(line: 328, column: 27, scope: !285)
!347 = !DILocalVariable(name: "size", arg: 1, scope: !348, file: !349, line: 118, type: !9)
!348 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17ha69f2df0187dcb5eE", scope: !297, file: !349, line: 118, type: !350, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !352, retainedNodes: !353)
!349 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/alloc/layout.rs", directory: "", checksumkind: CSK_MD5, checksum: "d613bdab018a93b8c272cd9c9695c075")
!350 = !DISubroutineType(types: !351)
!351 = !{!297, !9, !9}
!352 = !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17ha69f2df0187dcb5eE", scope: !297, file: !349, line: 118, type: !350, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!353 = !{!347, !354}
!354 = !DILocalVariable(name: "align", arg: 2, scope: !348, file: !349, line: 118, type: !9)
!355 = !DILocation(line: 118, column: 51, scope: !348, inlinedAt: !356)
!356 = !DILocation(line: 329, column: 27, scope: !285)
!357 = !DILocation(line: 328, column: 40, scope: !285)
!358 = !DILocation(line: 118, column: 64, scope: !348, inlinedAt: !356)
!359 = !DILocalVariable(name: "align", arg: 1, scope: !360, file: !361, line: 77, type: !9)
!360 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h2408be17efd2c2dfE", scope: !303, file: !361, line: 77, type: !362, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !364, retainedNodes: !365)
!361 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/alignment.rs", directory: "", checksumkind: CSK_MD5, checksum: "09998dabf99f2d06bc79b524351f25b6")
!362 = !DISubroutineType(types: !363)
!363 = !{!303, !9}
!364 = !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h2408be17efd2c2dfE", scope: !303, file: !361, line: 77, type: !362, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!365 = !{!359}
!366 = !DILocation(line: 77, column: 39, scope: !360, inlinedAt: !367)
!367 = !DILocation(line: 120, column: 40, scope: !348, inlinedAt: !356)
!368 = !DILocalVariable(name: "align", arg: 1, scope: !369, file: !361, line: 80, type: !9)
!369 = !DILexicalBlockFile(scope: !370, file: !361, discriminator: 0)
!370 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !372, file: !371, line: 2507, type: !374, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !376)
!371 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/intrinsics.rs", directory: "", checksumkind: CSK_MD5, checksum: "7539ce1ad5cc4da50c7ebea7f944cff0")
!372 = !DINamespace(name: "new_unchecked", scope: !373)
!373 = !DINamespace(name: "{impl#0}", scope: !41)
!374 = !DISubroutineType(types: !375)
!375 = !{null, !9}
!376 = !{!368}
!377 = !DILocation(line: 80, column: 13, scope: !369, inlinedAt: !378)
!378 = !DILocation(line: 2519, column: 13, scope: !379, inlinedAt: !367)
!379 = !DILexicalBlockFile(scope: !360, file: !371, discriminator: 0)
!380 = !DILocalVariable(name: "self", arg: 1, scope: !381, file: !382, line: 1267, type: !9)
!381 = !DILexicalBlockFile(scope: !383, file: !382, discriminator: 0)
!382 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "485b7f1260dde1d93a4b675baf0b06e5")
!383 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !385, file: !384, line: 2169, type: !387, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !390)
!384 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/uint_macros.rs", directory: "", checksumkind: CSK_MD5, checksum: "9f9a8c2611080e433b531f707b01187e")
!385 = !DINamespace(name: "{impl#11}", scope: !386)
!386 = !DINamespace(name: "num", scope: !35)
!387 = !DISubroutineType(types: !388)
!388 = !{!389, !9}
!389 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!390 = !{!380}
!391 = !DILocation(line: 1267, column: 5, scope: !381, inlinedAt: !392)
!392 = !DILocation(line: 82, column: 41, scope: !369, inlinedAt: !378)
!393 = !DILocalVariable(name: "self", arg: 1, scope: !394, file: !382, line: 1267, type: !9)
!394 = !DILexicalBlockFile(scope: !395, file: !382, discriminator: 0)
!395 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !385, file: !384, line: 106, type: !396, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !399)
!396 = !DISubroutineType(types: !397)
!397 = !{!398, !9}
!398 = !DIBasicType(name: "u32", size: 32, encoding: DW_ATE_unsigned)
!399 = !{!393}
!400 = !DILocation(line: 1267, column: 5, scope: !394, inlinedAt: !401)
!401 = !DILocation(line: 2170, column: 18, scope: !383, inlinedAt: !392)
!402 = !DILocation(line: 329, column: 9, scope: !296)
!403 = !DILocation(line: 240, column: 24, scope: !318, inlinedAt: !345)
!404 = !DILocalVariable(name: "self", arg: 1, scope: !405, file: !406, line: 325, type: !407)
!405 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hac6aff13ceaac284E", scope: !407, file: !406, line: 325, type: !410, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !271, declaration: !412, retainedNodes: !413)
!406 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/non_null.rs", directory: "", checksumkind: CSK_MD5, checksum: "40b742b4ed978e8adca19e7a6eff23dc")
!407 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<u8>", scope: !309, file: !2, size: 64, align: 64, elements: !408, templateParams: !271, identifier: "90e58bc23055dca9c3925004006e86")
!408 = !{!409}
!409 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !407, file: !2, baseType: !145, size: 64, align: 64)
!410 = !DISubroutineType(types: !411)
!411 = !{!291, !407}
!412 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hac6aff13ceaac284E", scope: !407, file: !406, line: 325, type: !410, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !271)
!413 = !{!404}
!414 = !DILocation(line: 325, column: 25, scope: !405, inlinedAt: !415)
!415 = !DILocation(line: 582, column: 32, scope: !416, inlinedAt: !422)
!416 = distinct !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$10as_mut_ptr17hdcaf3e888ed55ba3E", scope: !308, file: !406, line: 581, type: !417, scopeLine: 581, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !271, declaration: !419, retainedNodes: !420)
!417 = !DISubroutineType(types: !418)
!418 = !{!291, !308}
!419 = !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$10as_mut_ptr17hdcaf3e888ed55ba3E", scope: !308, file: !406, line: 581, type: !417, scopeLine: 581, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !271)
!420 = !{!421}
!421 = !DILocalVariable(name: "self", arg: 1, scope: !416, file: !406, line: 581, type: !308)
!422 = !DILocation(line: 331, column: 24, scope: !307)
!423 = !DILocation(line: 120, column: 18, scope: !348, inlinedAt: !356)
!424 = !DILocation(line: 241, column: 9, scope: !318, inlinedAt: !345)
!425 = !{i64 1, i64 -9223372036854775807}
!426 = !DILocation(line: 330, column: 11, scope: !296)
!427 = !DILocation(line: 330, column: 5, scope: !296)
!428 = !DILocation(line: 331, column: 12, scope: !296)
!429 = !DILocation(line: 331, column: 12, scope: !307)
!430 = !DILocation(line: 581, column: 29, scope: !416, inlinedAt: !422)
!431 = !DILocalVariable(name: "self", arg: 1, scope: !432, file: !406, line: 561, type: !308)
!432 = distinct !DISubprogram(name: "as_non_null_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$15as_non_null_ptr17h172a34cf8802bbc2E", scope: !308, file: !406, line: 561, type: !433, scopeLine: 561, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !271, declaration: !435, retainedNodes: !436)
!433 = !DISubroutineType(types: !434)
!434 = !{!407, !308}
!435 = !DISubprogram(name: "as_non_null_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$15as_non_null_ptr17h172a34cf8802bbc2E", scope: !308, file: !406, line: 561, type: !433, scopeLine: 561, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !271)
!436 = !{!431}
!437 = !DILocation(line: 561, column: 34, scope: !432, inlinedAt: !438)
!438 = !DILocation(line: 582, column: 14, scope: !416, inlinedAt: !422)
!439 = !DILocalVariable(name: "self", arg: 1, scope: !440, file: !406, line: 325, type: !308)
!440 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h90cab972c4bfa0f4E", scope: !308, file: !406, line: 325, type: !441, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !271, declaration: !447, retainedNodes: !448)
!441 = !DISubroutineType(types: !442)
!442 = !{!443, !308}
!443 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*mut [u8]", file: !2, size: 128, align: 64, elements: !444, templateParams: !23, identifier: "bd558e033735f213c244d7572860f8f0")
!444 = !{!445, !446}
!445 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !443, file: !2, baseType: !315, size: 64, align: 64)
!446 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !443, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!447 = !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h90cab972c4bfa0f4E", scope: !308, file: !406, line: 325, type: !441, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !271)
!448 = !{!439}
!449 = !DILocation(line: 325, column: 25, scope: !440, inlinedAt: !450)
!450 = !DILocation(line: 563, column: 46, scope: !432, inlinedAt: !438)
!451 = !DILocation(line: 326, column: 9, scope: !440, inlinedAt: !450)
!452 = !DILocalVariable(name: "self", arg: 1, scope: !453, file: !454, line: 2015, type: !443)
!453 = distinct !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr7mut_ptr41_$LT$impl$u20$$BP$mut$u20$$u5b$T$u5d$$GT$10as_mut_ptr17hba83a256c6c6416dE", scope: !455, file: !454, line: 2015, type: !457, scopeLine: 2015, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !271, retainedNodes: !459)
!454 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mut_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "eda7c59918c57fd8d0dc6c8dafe7fdbe")
!455 = !DINamespace(name: "{impl#1}", scope: !456)
!456 = !DINamespace(name: "mut_ptr", scope: !42)
!457 = !DISubroutineType(types: !458)
!458 = !{!291, !443}
!459 = !{!452}
!460 = !DILocation(line: 2015, column: 29, scope: !453, inlinedAt: !461)
!461 = !DILocation(line: 563, column: 55, scope: !432, inlinedAt: !438)
!462 = !DILocation(line: 2016, column: 9, scope: !453, inlinedAt: !461)
!463 = !DILocalVariable(name: "ptr", arg: 1, scope: !464, file: !406, line: 197, type: !291)
!464 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h96d90589ac43a4ecE", scope: !407, file: !406, line: 197, type: !465, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !271, declaration: !467, retainedNodes: !468)
!465 = !DISubroutineType(types: !466)
!466 = !{!407, !291}
!467 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h96d90589ac43a4ecE", scope: !407, file: !406, line: 197, type: !465, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !271)
!468 = !{!463}
!469 = !DILocation(line: 197, column: 39, scope: !464, inlinedAt: !470)
!470 = !DILocation(line: 563, column: 18, scope: !432, inlinedAt: !438)
!471 = !DILocalVariable(name: "ptr", arg: 1, scope: !472, file: !406, line: 200, type: !291)
!472 = !DILexicalBlockFile(scope: !473, file: !406, discriminator: 0)
!473 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h836e984f33da263fE", scope: !474, file: !371, line: 2507, type: !476, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !271, retainedNodes: !478)
!474 = !DINamespace(name: "new_unchecked", scope: !475)
!475 = !DINamespace(name: "{impl#3}", scope: !309)
!476 = !DISubroutineType(types: !477)
!477 = !{null, !291}
!478 = !{!471}
!479 = !DILocation(line: 200, column: 13, scope: !472, inlinedAt: !480)
!480 = !DILocation(line: 2519, column: 13, scope: !481, inlinedAt: !470)
!481 = !DILexicalBlockFile(scope: !464, file: !371, discriminator: 0)
!482 = !DILocalVariable(name: "self", arg: 1, scope: !483, file: !454, line: 34, type: !291)
!483 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h6b229d529ec609c2E", scope: !484, file: !454, line: 34, type: !485, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !271, retainedNodes: !487)
!484 = !DINamespace(name: "{impl#0}", scope: !456)
!485 = !DISubroutineType(types: !486)
!486 = !{!389, !291}
!487 = !{!482}
!488 = !DILocation(line: 34, column: 26, scope: !483, inlinedAt: !489)
!489 = !DILocation(line: 200, column: 138, scope: !472, inlinedAt: !480)
!490 = !DILocation(line: 201, column: 13, scope: !464, inlinedAt: !470)
!491 = !DILocation(line: 326, column: 9, scope: !405, inlinedAt: !415)
!492 = !DILocation(line: 334, column: 2, scope: !285)
!493 = !DILocation(line: 332, column: 19, scope: !296)
!494 = distinct !DISubprogram(name: "alloc_impl", linkageName: "_ZN5alloc5alloc6Global10alloc_impl17h0bbf0a57e1fd8d1aE", scope: !341, file: !286, line: 176, type: !495, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !497, retainedNodes: !498)
!495 = !DISubroutineType(types: !496)
!496 = !{!322, !340, !297, !389}
!497 = !DISubprogram(name: "alloc_impl", linkageName: "_ZN5alloc5alloc6Global10alloc_impl17h0bbf0a57e1fd8d1aE", scope: !341, file: !286, line: 176, type: !495, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!498 = !{!499, !500, !501, !502, !504, !506, !508, !528}
!499 = !DILocalVariable(name: "self", arg: 1, scope: !494, file: !286, line: 176, type: !340)
!500 = !DILocalVariable(name: "layout", arg: 2, scope: !494, file: !286, line: 176, type: !297)
!501 = !DILocalVariable(name: "zeroed", arg: 3, scope: !494, file: !286, line: 176, type: !389)
!502 = !DILocalVariable(name: "size", scope: !503, file: !286, line: 180, type: !9, align: 8)
!503 = distinct !DILexicalBlock(scope: !494, file: !286, line: 180, column: 13)
!504 = !DILocalVariable(name: "raw_ptr", scope: !505, file: !286, line: 181, type: !291, align: 8)
!505 = distinct !DILexicalBlock(scope: !503, file: !286, line: 181, column: 17)
!506 = !DILocalVariable(name: "ptr", scope: !507, file: !286, line: 182, type: !407, align: 8)
!507 = distinct !DILexicalBlock(scope: !505, file: !286, line: 182, column: 17)
!508 = !DILocalVariable(name: "residual", scope: !509, file: !286, line: 182, type: !510, align: 1)
!509 = distinct !DILexicalBlock(scope: !505, file: !286, line: 182, column: 66)
!510 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::convert::Infallible, core::alloc::AllocError>", scope: !323, file: !2, align: 8, elements: !511, templateParams: !23, identifier: "6483f73126044c05cc97441547ea288c")
!511 = !{!512}
!512 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !510, file: !2, align: 8, elements: !513, templateParams: !23, identifier: "eb2dad56da4c22ca433e9470ac3e399")
!513 = !{!514, !524}
!514 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !512, file: !2, baseType: !515, align: 8)
!515 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !510, file: !2, align: 8, elements: !516, templateParams: !522, identifier: "8aa4f10c78b59ee8dd356b443ef0272e")
!516 = !{!517}
!517 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !515, file: !2, baseType: !518, align: 8)
!518 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Infallible", scope: !519, file: !2, align: 8, elements: !520, templateParams: !23, identifier: "4b5e73032079eca1a92db1fdb16a024")
!519 = !DINamespace(name: "convert", scope: !35)
!520 = !{!521}
!521 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !518, file: !2, align: 8, elements: !23, identifier: "61f793cc911023eb491abdce4f35d471")
!522 = !{!523, !333}
!523 = !DITemplateTypeParameter(name: "T", type: !518)
!524 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !512, file: !2, baseType: !525, align: 8)
!525 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !510, file: !2, align: 8, elements: !526, templateParams: !522, identifier: "2d78e01b790a412d9e5db3ec421de039")
!526 = !{!527}
!527 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !525, file: !2, baseType: !334, align: 8)
!528 = !DILocalVariable(name: "val", scope: !529, file: !286, line: 182, type: !407, align: 8)
!529 = distinct !DILexicalBlock(scope: !505, file: !286, line: 182, column: 27)
!530 = !DILocation(line: 182, column: 66, scope: !509)
!531 = !DILocation(line: 517, column: 57, scope: !532, inlinedAt: !539)
!532 = distinct !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17h5e64fbe44a1fb540E", scope: !308, file: !406, line: 517, type: !533, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !271, declaration: !535, retainedNodes: !536)
!533 = !DISubroutineType(types: !534)
!534 = !{!308, !407, !9}
!535 = !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17h5e64fbe44a1fb540E", scope: !308, file: !406, line: 517, type: !533, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !271)
!536 = !{!537, !538}
!537 = !DILocalVariable(name: "data", arg: 1, scope: !532, file: !406, line: 517, type: !407)
!538 = !DILocalVariable(name: "len", scope: !532, file: !406, line: 517, type: !9, align: 8)
!539 = !DILocation(line: 178, column: 21, scope: !494)
!540 = !DILocation(line: 773, column: 56, scope: !541, inlinedAt: !547)
!541 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17hea45c050ab8a9a8cE", scope: !42, file: !251, line: 773, type: !542, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !271, retainedNodes: !544)
!542 = !DISubroutineType(types: !543)
!543 = !{!443, !291, !9}
!544 = !{!545, !546}
!545 = !DILocalVariable(name: "data", arg: 1, scope: !541, file: !251, line: 773, type: !291)
!546 = !DILocalVariable(name: "len", scope: !541, file: !251, line: 773, type: !9, align: 8)
!547 = !DILocation(line: 519, column: 38, scope: !532, inlinedAt: !539)
!548 = !DILocation(line: 130, column: 5, scope: !549, inlinedAt: !558)
!549 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17hf8306350adda2651E", scope: !551, file: !550, line: 128, type: !552, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !271, retainedNodes: !555)
!550 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/metadata.rs", directory: "", checksumkind: CSK_MD5, checksum: "02a0aa93591cf45ea40bc18b5bf8fc0d")
!551 = !DINamespace(name: "metadata", scope: !42)
!552 = !DISubroutineType(types: !553)
!553 = !{!443, !554, !9}
!554 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut ()", baseType: !7, size: 64, align: 64, dwarfAddressSpace: 0)
!555 = !{!556, !557}
!556 = !DILocalVariable(name: "data_address", arg: 1, scope: !549, file: !550, line: 129, type: !554)
!557 = !DILocalVariable(name: "metadata", scope: !549, file: !550, line: 130, type: !9, align: 8)
!558 = !DILocation(line: 774, column: 5, scope: !541, inlinedAt: !547)
!559 = !DILocation(line: 1536, column: 32, scope: !560, inlinedAt: !565)
!560 = distinct !DISubprogram(name: "read_volatile<u8>", linkageName: "_ZN4core3ptr13read_volatile17h6b619573abdb8a74E", scope: !42, file: !251, line: 1536, type: !561, scopeLine: 1536, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !271, retainedNodes: !563)
!561 = !DISubroutineType(types: !562)
!562 = !{!36, !145}
!563 = !{!564}
!564 = !DILocalVariable(name: "src", scope: !560, file: !251, line: 1536, type: !145, align: 8)
!565 = !DILocation(line: 96, column: 9, scope: !566, inlinedAt: !571)
!566 = distinct !DISubprogram(name: "alloc", linkageName: "_ZN5alloc5alloc5alloc17h1e14e4e5b0df919bE", scope: !287, file: !286, line: 92, type: !567, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !569)
!567 = !DISubroutineType(types: !568)
!568 = !{!291, !297}
!569 = !{!570}
!570 = !DILocalVariable(name: "layout", scope: !566, file: !286, line: 92, type: !297, align: 8)
!571 = !DILocation(line: 181, column: 73, scope: !503)
!572 = !DILocalVariable(name: "err", scope: !573, file: !574, line: 1207, type: !334, align: 1)
!573 = distinct !DISubprogram(name: "ok_or<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN4core6option15Option$LT$T$GT$5ok_or17hdbf2614965054bf9E", scope: !575, file: !574, line: 1207, type: !589, scopeLine: 1207, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !599, declaration: !605, retainedNodes: !606)
!574 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/option.rs", directory: "", checksumkind: CSK_MD5, checksum: "e360d39c1fcd7b986ad585271cd47867")
!575 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<core::ptr::non_null::NonNull<u8>>", scope: !576, file: !2, size: 64, align: 64, elements: !577, templateParams: !23, identifier: "efa0cccd4852b06257c336f5346600bf")
!576 = !DINamespace(name: "option", scope: !35)
!577 = !{!578}
!578 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !575, file: !2, size: 64, align: 64, elements: !579, templateParams: !23, identifier: "254745ba4b2e3a70cd1666d9d81e3510", discriminator: !588)
!579 = !{!580, !584}
!580 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !578, file: !2, baseType: !581, size: 64, align: 64, extraData: i128 0)
!581 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !575, file: !2, size: 64, align: 64, elements: !23, templateParams: !582, identifier: "153bcace1956b6211e8959704a624e41")
!582 = !{!583}
!583 = !DITemplateTypeParameter(name: "T", type: !407)
!584 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !578, file: !2, baseType: !585, size: 64, align: 64)
!585 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !575, file: !2, size: 64, align: 64, elements: !586, templateParams: !582, identifier: "7dd11dd161ed51293720a52a1a2243b")
!586 = !{!587}
!587 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !585, file: !2, baseType: !407, size: 64, align: 64)
!588 = !DIDerivedType(tag: DW_TAG_member, scope: !575, file: !2, baseType: !43, size: 64, align: 64, flags: DIFlagArtificial)
!589 = !DISubroutineType(types: !590)
!590 = !{!591, !575, !334}
!591 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", scope: !323, file: !2, size: 64, align: 64, elements: !592, templateParams: !23, identifier: "ae4735918fc9bc935c2013fc5a42782a")
!592 = !{!593}
!593 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !591, file: !2, size: 64, align: 64, elements: !594, templateParams: !23, identifier: "cb2abf5162d6c3c2a2199a679e57ef44", discriminator: !604)
!594 = !{!595, !600}
!595 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !593, file: !2, baseType: !596, size: 64, align: 64)
!596 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !591, file: !2, size: 64, align: 64, elements: !597, templateParams: !599, identifier: "16688262f6865a0167ebcfdabcbea8f8")
!597 = !{!598}
!598 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !596, file: !2, baseType: !407, size: 64, align: 64)
!599 = !{!583, !333}
!600 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !593, file: !2, baseType: !601, size: 64, align: 64, extraData: i128 0)
!601 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !591, file: !2, size: 64, align: 64, elements: !602, templateParams: !599, identifier: "8b0c006a701159c6ebc86ff402d6fa3b")
!602 = !{!603}
!603 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !601, file: !2, baseType: !334, align: 8)
!604 = !DIDerivedType(tag: DW_TAG_member, scope: !591, file: !2, baseType: !43, size: 64, align: 64, flags: DIFlagArtificial)
!605 = !DISubprogram(name: "ok_or<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN4core6option15Option$LT$T$GT$5ok_or17hdbf2614965054bf9E", scope: !575, file: !574, line: 1207, type: !589, scopeLine: 1207, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !599)
!606 = !{!607, !572, !608}
!607 = !DILocalVariable(name: "self", arg: 1, scope: !573, file: !574, line: 1207, type: !575)
!608 = !DILocalVariable(name: "v", scope: !609, file: !574, line: 1209, type: !407, align: 8)
!609 = distinct !DILexicalBlock(scope: !573, file: !574, line: 1209, column: 13)
!610 = !DILocation(line: 1207, column: 27, scope: !573, inlinedAt: !611)
!611 = !DILocation(line: 182, column: 49, scope: !505)
!612 = !DILocalVariable(name: "e", scope: !613, file: !614, line: 1950, type: !334, align: 1)
!613 = distinct !DILexicalBlock(scope: !615, file: !614, line: 1950, column: 13)
!614 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/result.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc5a60bd854808f064598d4193434956")
!615 = distinct !DISubprogram(name: "branch<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN79_$LT$core..result..Result$LT$T$C$E$GT$$u20$as$u20$core..ops..try_trait..Try$GT$6branch17h9e4f582500e5f959E", scope: !616, file: !614, line: 1947, type: !617, scopeLine: 1947, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !599, retainedNodes: !636)
!616 = !DINamespace(name: "{impl#26}", scope: !323)
!617 = !DISubroutineType(types: !618)
!618 = !{!619, !591}
!619 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ControlFlow<core::result::Result<core::convert::Infallible, core::alloc::AllocError>, core::ptr::non_null::NonNull<u8>>", scope: !620, file: !2, size: 64, align: 64, elements: !621, templateParams: !23, identifier: "2b1bc1f25ca4f7899b86e2e7039c4df9")
!620 = !DINamespace(name: "control_flow", scope: !225)
!621 = !{!622}
!622 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !619, file: !2, size: 64, align: 64, elements: !623, templateParams: !23, identifier: "fd1316eb2883f5ae608cf6f1ac568676", discriminator: !635)
!623 = !{!624, !631}
!624 = !DIDerivedType(tag: DW_TAG_member, name: "Continue", scope: !622, file: !2, baseType: !625, size: 64, align: 64)
!625 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Continue", scope: !619, file: !2, size: 64, align: 64, elements: !626, templateParams: !628, identifier: "e7ebe7feacb8f42da794555eb78a7240")
!626 = !{!627}
!627 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !625, file: !2, baseType: !407, size: 64, align: 64)
!628 = !{!629, !630}
!629 = !DITemplateTypeParameter(name: "B", type: !510)
!630 = !DITemplateTypeParameter(name: "C", type: !407)
!631 = !DIDerivedType(tag: DW_TAG_member, name: "Break", scope: !622, file: !2, baseType: !632, size: 64, align: 64, extraData: i128 0)
!632 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Break", scope: !619, file: !2, size: 64, align: 64, elements: !633, templateParams: !628, identifier: "99f79ef63e652b8dfab744ac31b0a50d")
!633 = !{!634}
!634 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !632, file: !2, baseType: !510, align: 8)
!635 = !DIDerivedType(tag: DW_TAG_member, scope: !619, file: !2, baseType: !43, size: 64, align: 64, flags: DIFlagArtificial)
!636 = !{!637, !638, !612}
!637 = !DILocalVariable(name: "self", arg: 1, scope: !615, file: !614, line: 1947, type: !591)
!638 = !DILocalVariable(name: "v", scope: !639, file: !614, line: 1949, type: !407, align: 8)
!639 = distinct !DILexicalBlock(scope: !615, file: !614, line: 1949, column: 13)
!640 = !DILocation(line: 1950, column: 17, scope: !613, inlinedAt: !641)
!641 = !DILocation(line: 182, column: 27, scope: !505)
!642 = !DILocalVariable(name: "residual", scope: !643, file: !614, line: 1959, type: !510, align: 1)
!643 = distinct !DISubprogram(name: "from_residual<core::ptr::non_null::NonNull<[u8]>, core::alloc::AllocError, core::alloc::AllocError>", linkageName: "_ZN153_$LT$core..result..Result$LT$T$C$F$GT$$u20$as$u20$core..ops..try_trait..FromResidual$LT$core..result..Result$LT$core..convert..Infallible$C$E$GT$$GT$$GT$13from_residual17hea97dbe241bfa640E", scope: !644, file: !614, line: 1959, type: !645, scopeLine: 1959, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !662, retainedNodes: !659)
!644 = !DINamespace(name: "{impl#27}", scope: !323)
!645 = !DISubroutineType(types: !646)
!646 = !{!322, !510, !647}
!647 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::panic::location::Location", baseType: !648, size: 64, align: 64, dwarfAddressSpace: 0)
!648 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Location", scope: !649, file: !2, size: 192, align: 64, elements: !651, templateParams: !23, identifier: "f862a06a515bcb95b0a2474a4028877b")
!649 = !DINamespace(name: "location", scope: !650)
!650 = !DINamespace(name: "panic", scope: !35)
!651 = !{!652, !657, !658}
!652 = !DIDerivedType(tag: DW_TAG_member, name: "file", scope: !648, file: !2, baseType: !653, size: 128, align: 64)
!653 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&str", file: !2, size: 128, align: 64, elements: !654, templateParams: !23, identifier: "857c99401054bcaa39f98e6e0c6d74b")
!654 = !{!655, !656}
!655 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !653, file: !2, baseType: !315, size: 64, align: 64)
!656 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !653, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!657 = !DIDerivedType(tag: DW_TAG_member, name: "line", scope: !648, file: !2, baseType: !398, size: 32, align: 32, offset: 128)
!658 = !DIDerivedType(tag: DW_TAG_member, name: "col", scope: !648, file: !2, baseType: !398, size: 32, align: 32, offset: 160)
!659 = !{!642, !660}
!660 = !DILocalVariable(name: "e", scope: !661, file: !614, line: 1961, type: !334, align: 1)
!661 = distinct !DILexicalBlock(scope: !643, file: !614, line: 1961, column: 13)
!662 = !{!332, !333, !663}
!663 = !DITemplateTypeParameter(name: "F", type: !334)
!664 = !DILocation(line: 1959, column: 22, scope: !643, inlinedAt: !665)
!665 = !DILocation(line: 182, column: 27, scope: !509)
!666 = !DILocation(line: 1961, column: 17, scope: !661, inlinedAt: !665)
!667 = !DILocalVariable(name: "t", scope: !668, file: !669, line: 725, type: !334, align: 1)
!668 = distinct !DISubprogram(name: "from<core::alloc::AllocError>", linkageName: "_ZN50_$LT$T$u20$as$u20$core..convert..From$LT$T$GT$$GT$4from17h36f256698319a73fE", scope: !670, file: !669, line: 725, type: !671, scopeLine: 725, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !674, retainedNodes: !673)
!669 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/convert/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "531608a51cd1b9b3916a83566b62987f")
!670 = !DINamespace(name: "{impl#4}", scope: !519)
!671 = !DISubroutineType(types: !672)
!672 = !{null, !334}
!673 = !{!667}
!674 = !{!675}
!675 = !DITemplateTypeParameter(name: "T", type: !334)
!676 = !DILocation(line: 725, column: 13, scope: !668, inlinedAt: !677)
!677 = !DILocation(line: 1961, column: 27, scope: !661, inlinedAt: !665)
!678 = !DILocation(line: 176, column: 19, scope: !494)
!679 = !DILocation(line: 176, column: 26, scope: !494)
!680 = !DILocalVariable(name: "self", arg: 1, scope: !681, file: !349, line: 128, type: !687)
!681 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h722334610a427ab6E", scope: !297, file: !349, line: 128, type: !682, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !685, retainedNodes: !686)
!682 = !DISubroutineType(types: !683)
!683 = !{!9, !684}
!684 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::alloc::layout::Layout", baseType: !297, size: 64, align: 64, dwarfAddressSpace: 0)
!685 = !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h722334610a427ab6E", scope: !297, file: !349, line: 128, type: !682, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!686 = !{!680}
!687 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::alloc::layout::Layout", baseType: !297, size: 64, align: 64, dwarfAddressSpace: 0)
!688 = !DILocation(line: 128, column: 23, scope: !681, inlinedAt: !689)
!689 = !DILocation(line: 177, column: 22, scope: !494)
!690 = !DILocalVariable(name: "self", arg: 1, scope: !691, file: !349, line: 214, type: !687)
!691 = distinct !DISubprogram(name: "dangling", linkageName: "_ZN4core5alloc6layout6Layout8dangling17h6b3729321939b1e4E", scope: !297, file: !349, line: 214, type: !692, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !694, retainedNodes: !695)
!692 = !DISubroutineType(types: !693)
!693 = !{!407, !684}
!694 = !DISubprogram(name: "dangling", linkageName: "_ZN4core5alloc6layout6Layout8dangling17h6b3729321939b1e4E", scope: !297, file: !349, line: 214, type: !692, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!695 = !{!690}
!696 = !DILocation(line: 214, column: 27, scope: !691, inlinedAt: !697)
!697 = !DILocation(line: 178, column: 58, scope: !494)
!698 = !DILocalVariable(name: "self", arg: 1, scope: !699, file: !349, line: 139, type: !687)
!699 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h8c1a3cd5a3efe40fE", scope: !297, file: !349, line: 139, type: !682, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !700, retainedNodes: !701)
!700 = !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h8c1a3cd5a3efe40fE", scope: !297, file: !349, line: 139, type: !682, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!701 = !{!698}
!702 = !DILocation(line: 139, column: 24, scope: !699, inlinedAt: !703)
!703 = !DILocation(line: 216, column: 76, scope: !691, inlinedAt: !697)
!704 = !DILocation(line: 176, column: 42, scope: !494)
!705 = !DILocation(line: 517, column: 39, scope: !532, inlinedAt: !539)
!706 = !DILocalVariable(name: "self", arg: 1, scope: !707, file: !406, line: 325, type: !407)
!707 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hac6aff13ceaac284E", scope: !407, file: !406, line: 325, type: !410, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !271, declaration: !412, retainedNodes: !708)
!708 = !{!706}
!709 = !DILocation(line: 325, column: 25, scope: !707, inlinedAt: !710)
!710 = !DILocation(line: 519, column: 75, scope: !532, inlinedAt: !539)
!711 = !DILocation(line: 181, column: 21, scope: !505)
!712 = !DILocation(line: 1947, column: 15, scope: !615, inlinedAt: !641)
!713 = !DILocation(line: 1207, column: 21, scope: !573, inlinedAt: !611)
!714 = !DILocation(line: 129, column: 9, scope: !681, inlinedAt: !689)
!715 = !DILocation(line: 180, column: 13, scope: !503)
!716 = !DILocalVariable(name: "len", arg: 2, scope: !717, file: !406, line: 517, type: !9)
!717 = distinct !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17h5e64fbe44a1fb540E", scope: !308, file: !406, line: 517, type: !533, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !271, declaration: !535, retainedNodes: !718)
!718 = !{!719, !716}
!719 = !DILocalVariable(name: "data", arg: 1, scope: !717, file: !406, line: 517, type: !407)
!720 = !DILocation(line: 517, column: 57, scope: !717, inlinedAt: !721)
!721 = !DILocation(line: 183, column: 20, scope: !507)
!722 = !DILocalVariable(name: "len", arg: 2, scope: !723, file: !251, line: 773, type: !9)
!723 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17hea45c050ab8a9a8cE", scope: !42, file: !251, line: 773, type: !542, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !271, retainedNodes: !724)
!724 = !{!725, !722}
!725 = !DILocalVariable(name: "data", arg: 1, scope: !723, file: !251, line: 773, type: !291)
!726 = !DILocation(line: 773, column: 56, scope: !723, inlinedAt: !727)
!727 = !DILocation(line: 519, column: 38, scope: !717, inlinedAt: !721)
!728 = !DILocalVariable(name: "metadata", arg: 2, scope: !729, file: !550, line: 130, type: !9)
!729 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17hf8306350adda2651E", scope: !551, file: !550, line: 128, type: !552, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !271, retainedNodes: !730)
!730 = !{!731, !728}
!731 = !DILocalVariable(name: "data_address", arg: 1, scope: !729, file: !550, line: 129, type: !554)
!732 = !DILocation(line: 130, column: 5, scope: !729, inlinedAt: !733)
!733 = !DILocation(line: 774, column: 5, scope: !723, inlinedAt: !727)
!734 = !DILocation(line: 177, column: 9, scope: !494)
!735 = !DILocation(line: 140, column: 9, scope: !699, inlinedAt: !703)
!736 = !DILocalVariable(name: "self", arg: 1, scope: !737, file: !361, line: 95, type: !303)
!737 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h8c8d5f5ebf695f68E", scope: !303, file: !361, line: 95, type: !738, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !740, retainedNodes: !741)
!738 = !DISubroutineType(types: !739)
!739 = !{!9, !303}
!740 = !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h8c8d5f5ebf695f68E", scope: !303, file: !361, line: 95, type: !738, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!741 = !{!736}
!742 = !DILocation(line: 95, column: 27, scope: !737, inlinedAt: !743)
!743 = !DILocation(line: 140, column: 20, scope: !699, inlinedAt: !703)
!744 = !DILocation(line: 96, column: 9, scope: !737, inlinedAt: !743)
!745 = !DILocalVariable(name: "addr", arg: 1, scope: !746, file: !251, line: 600, type: !9)
!746 = distinct !DISubprogram(name: "invalid_mut<u8>", linkageName: "_ZN4core3ptr11invalid_mut17hc267fea26b73eeaeE", scope: !42, file: !251, line: 600, type: !747, scopeLine: 600, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !271, retainedNodes: !749)
!747 = !DISubroutineType(types: !748)
!748 = !{!291, !9}
!749 = !{!745}
!750 = !DILocation(line: 600, column: 29, scope: !746, inlinedAt: !751)
!751 = !DILocation(line: 216, column: 41, scope: !691, inlinedAt: !697)
!752 = !DILocation(line: 606, column: 14, scope: !746, inlinedAt: !751)
!753 = !DILocalVariable(name: "ptr", arg: 1, scope: !754, file: !406, line: 197, type: !291)
!754 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h96d90589ac43a4ecE", scope: !407, file: !406, line: 197, type: !465, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !271, declaration: !467, retainedNodes: !755)
!755 = !{!753}
!756 = !DILocation(line: 197, column: 39, scope: !754, inlinedAt: !757)
!757 = !DILocation(line: 216, column: 18, scope: !691, inlinedAt: !697)
!758 = !DILocalVariable(name: "ptr", arg: 1, scope: !759, file: !406, line: 200, type: !291)
!759 = !DILexicalBlockFile(scope: !760, file: !406, discriminator: 0)
!760 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h836e984f33da263fE", scope: !474, file: !371, line: 2507, type: !476, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !271, retainedNodes: !761)
!761 = !{!758}
!762 = !DILocation(line: 200, column: 13, scope: !759, inlinedAt: !763)
!763 = !DILocation(line: 2519, column: 13, scope: !764, inlinedAt: !757)
!764 = !DILexicalBlockFile(scope: !754, file: !371, discriminator: 0)
!765 = !DILocalVariable(name: "self", arg: 1, scope: !766, file: !454, line: 34, type: !291)
!766 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h6b229d529ec609c2E", scope: !484, file: !454, line: 34, type: !485, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !271, retainedNodes: !767)
!767 = !{!765}
!768 = !DILocation(line: 34, column: 26, scope: !766, inlinedAt: !769)
!769 = !DILocation(line: 200, column: 138, scope: !759, inlinedAt: !763)
!770 = !DILocation(line: 201, column: 13, scope: !754, inlinedAt: !757)
!771 = !DILocation(line: 326, column: 9, scope: !707, inlinedAt: !710)
!772 = !DILocation(line: 773, column: 42, scope: !541, inlinedAt: !547)
!773 = !DILocalVariable(name: "self", arg: 1, scope: !774, file: !454, line: 58, type: !291)
!774 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h514c7f1fdfad2c46E", scope: !484, file: !454, line: 58, type: !775, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !778, retainedNodes: !777)
!775 = !DISubroutineType(types: !776)
!776 = !{!554, !291}
!777 = !{!773}
!778 = !{!272, !779}
!779 = !DITemplateTypeParameter(name: "U", type: !7)
!780 = !DILocation(line: 58, column: 26, scope: !774, inlinedAt: !781)
!781 = !DILocation(line: 774, column: 29, scope: !541, inlinedAt: !547)
!782 = !DILocation(line: 59, column: 9, scope: !774, inlinedAt: !781)
!783 = !DILocation(line: 129, column: 5, scope: !549, inlinedAt: !558)
!784 = !DILocation(line: 135, column: 36, scope: !549, inlinedAt: !558)
!785 = !DILocation(line: 135, column: 14, scope: !549, inlinedAt: !558)
!786 = !DILocalVariable(name: "ptr", arg: 1, scope: !787, file: !406, line: 197, type: !443)
!787 = distinct !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h4e57cba346e52e8aE", scope: !308, file: !406, line: 197, type: !788, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !271, declaration: !790, retainedNodes: !791)
!788 = !DISubroutineType(types: !789)
!789 = !{!308, !443}
!790 = !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h4e57cba346e52e8aE", scope: !308, file: !406, line: 197, type: !788, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !271)
!791 = !{!786}
!792 = !DILocation(line: 197, column: 39, scope: !787, inlinedAt: !793)
!793 = !DILocation(line: 519, column: 18, scope: !532, inlinedAt: !539)
!794 = !DILocalVariable(name: "ptr", arg: 1, scope: !795, file: !406, line: 200, type: !443)
!795 = !DILexicalBlockFile(scope: !796, file: !406, discriminator: 0)
!796 = distinct !DISubprogram(name: "runtime<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h01e85eec153e0bafE", scope: !474, file: !371, line: 2507, type: !797, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !271, retainedNodes: !799)
!797 = !DISubroutineType(types: !798)
!798 = !{null, !443}
!799 = !{!794}
!800 = !DILocation(line: 200, column: 13, scope: !795, inlinedAt: !801)
!801 = !DILocation(line: 2519, column: 13, scope: !802, inlinedAt: !793)
!802 = !DILexicalBlockFile(scope: !787, file: !371, discriminator: 0)
!803 = !DILocalVariable(name: "self", arg: 1, scope: !804, file: !454, line: 34, type: !443)
!804 = distinct !DISubprogram(name: "is_null<[u8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h196c82c946c82aaeE", scope: !484, file: !454, line: 34, type: !805, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !271, retainedNodes: !807)
!805 = !DISubroutineType(types: !806)
!806 = !{!389, !443}
!807 = !{!803}
!808 = !DILocation(line: 34, column: 26, scope: !804, inlinedAt: !809)
!809 = !DILocation(line: 200, column: 138, scope: !795, inlinedAt: !801)
!810 = !DILocation(line: 201, column: 13, scope: !787, inlinedAt: !793)
!811 = !DILocation(line: 178, column: 18, scope: !494)
!812 = !DILocation(line: 178, column: 72, scope: !494)
!813 = !DILocation(line: 181, column: 34, scope: !503)
!814 = !DILocation(line: 186, column: 6, scope: !494)
!815 = !DILocation(line: 181, column: 79, scope: !503)
!816 = !DILocation(line: 92, column: 21, scope: !566, inlinedAt: !571)
!817 = !DILocalVariable(name: "self", scope: !818, file: !349, line: 128, type: !687, align: 8)
!818 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h722334610a427ab6E", scope: !297, file: !349, line: 128, type: !682, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !685, retainedNodes: !819)
!819 = !{!817}
!820 = !DILocation(line: 128, column: 23, scope: !818, inlinedAt: !821)
!821 = !DILocation(line: 98, column: 29, scope: !566, inlinedAt: !571)
!822 = !DILocalVariable(name: "self", scope: !823, file: !349, line: 139, type: !687, align: 8)
!823 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h8c1a3cd5a3efe40fE", scope: !297, file: !349, line: 139, type: !682, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !700, retainedNodes: !824)
!824 = !{!822}
!825 = !DILocation(line: 139, column: 24, scope: !823, inlinedAt: !826)
!826 = !DILocation(line: 98, column: 44, scope: !566, inlinedAt: !571)
!827 = !DILocalVariable(name: "self", arg: 1, scope: !828, file: !361, line: 95, type: !303)
!828 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h8c8d5f5ebf695f68E", scope: !303, file: !361, line: 95, type: !738, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !740, retainedNodes: !829)
!829 = !{!827}
!830 = !DILocation(line: 95, column: 27, scope: !828, inlinedAt: !831)
!831 = !DILocation(line: 140, column: 20, scope: !823, inlinedAt: !826)
!832 = !DILocation(line: 1543, column: 9, scope: !560, inlinedAt: !565)
!833 = !DILocation(line: 96, column: 9, scope: !828, inlinedAt: !831)
!834 = !DILocation(line: 98, column: 9, scope: !566, inlinedAt: !571)
!835 = !DILocation(line: 181, column: 31, scope: !503)
!836 = !DILocation(line: 181, column: 56, scope: !503)
!837 = !DILocalVariable(name: "layout", scope: !838, file: !286, line: 169, type: !297, align: 8)
!838 = distinct !DISubprogram(name: "alloc_zeroed", linkageName: "_ZN5alloc5alloc12alloc_zeroed17h031df065126c97a7E", scope: !287, file: !286, line: 169, type: !567, scopeLine: 169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !839)
!839 = !{!837}
!840 = !DILocation(line: 169, column: 28, scope: !838, inlinedAt: !841)
!841 = !DILocation(line: 181, column: 43, scope: !503)
!842 = !DILocalVariable(name: "self", scope: !843, file: !349, line: 128, type: !687, align: 8)
!843 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h722334610a427ab6E", scope: !297, file: !349, line: 128, type: !682, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !685, retainedNodes: !844)
!844 = !{!842}
!845 = !DILocation(line: 128, column: 23, scope: !843, inlinedAt: !846)
!846 = !DILocation(line: 170, column: 41, scope: !838, inlinedAt: !841)
!847 = !DILocalVariable(name: "self", scope: !848, file: !349, line: 139, type: !687, align: 8)
!848 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h8c1a3cd5a3efe40fE", scope: !297, file: !349, line: 139, type: !682, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !700, retainedNodes: !849)
!849 = !{!847}
!850 = !DILocation(line: 139, column: 24, scope: !848, inlinedAt: !851)
!851 = !DILocation(line: 170, column: 56, scope: !838, inlinedAt: !841)
!852 = !DILocalVariable(name: "self", arg: 1, scope: !853, file: !361, line: 95, type: !303)
!853 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h8c8d5f5ebf695f68E", scope: !303, file: !361, line: 95, type: !738, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !740, retainedNodes: !854)
!854 = !{!852}
!855 = !DILocation(line: 95, column: 27, scope: !853, inlinedAt: !856)
!856 = !DILocation(line: 140, column: 20, scope: !848, inlinedAt: !851)
!857 = !DILocation(line: 96, column: 9, scope: !853, inlinedAt: !856)
!858 = !DILocation(line: 170, column: 14, scope: !838, inlinedAt: !841)
!859 = !DILocation(line: 182, column: 40, scope: !505)
!860 = !DILocalVariable(name: "ptr", arg: 1, scope: !861, file: !406, line: 222, type: !291)
!861 = distinct !DISubprogram(name: "new<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$3new17h529063f918ed6a96E", scope: !407, file: !406, line: 222, type: !862, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !271, declaration: !864, retainedNodes: !865)
!862 = !DISubroutineType(types: !863)
!863 = !{!575, !291}
!864 = !DISubprogram(name: "new<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$3new17h529063f918ed6a96E", scope: !407, file: !406, line: 222, type: !862, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !271)
!865 = !{!860}
!866 = !DILocation(line: 222, column: 22, scope: !861, inlinedAt: !641)
!867 = !DILocalVariable(name: "self", arg: 1, scope: !868, file: !454, line: 34, type: !291)
!868 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h6b229d529ec609c2E", scope: !484, file: !454, line: 34, type: !485, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !271, retainedNodes: !869)
!869 = !{!867}
!870 = !DILocation(line: 34, column: 26, scope: !868, inlinedAt: !871)
!871 = !DILocation(line: 223, column: 17, scope: !861, inlinedAt: !641)
!872 = !DILocalVariable(name: "ptr", arg: 1, scope: !873, file: !454, line: 36, type: !291)
!873 = distinct !DISubprogram(name: "runtime_impl", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null12runtime_impl17h2df8a5c9a588cfa3E", scope: !874, file: !454, line: 36, type: !485, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !875)
!874 = !DINamespace(name: "is_null", scope: !484)
!875 = !{!872}
!876 = !DILocation(line: 36, column: 25, scope: !873, inlinedAt: !877)
!877 = !DILocation(line: 51, column: 18, scope: !868, inlinedAt: !871)
!878 = !DILocalVariable(name: "self", arg: 1, scope: !879, file: !454, line: 210, type: !291)
!879 = distinct !DISubprogram(name: "addr<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4addr17ha1d22ec04875bdbcE", scope: !484, file: !454, line: 210, type: !880, scopeLine: 210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !271, retainedNodes: !882)
!880 = !DISubroutineType(types: !881)
!881 = !{!9, !291}
!882 = !{!878}
!883 = !DILocation(line: 210, column: 17, scope: !879, inlinedAt: !884)
!884 = !DILocation(line: 37, column: 17, scope: !873, inlinedAt: !877)
!885 = !DILocalVariable(name: "self", arg: 1, scope: !886, file: !454, line: 58, type: !291)
!886 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h514c7f1fdfad2c46E", scope: !484, file: !454, line: 58, type: !775, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !778, retainedNodes: !887)
!887 = !{!885}
!888 = !DILocation(line: 58, column: 26, scope: !886, inlinedAt: !889)
!889 = !DILocation(line: 214, column: 38, scope: !879, inlinedAt: !884)
!890 = !DILocalVariable(name: "ptr", arg: 1, scope: !891, file: !406, line: 197, type: !291)
!891 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h96d90589ac43a4ecE", scope: !407, file: !406, line: 197, type: !465, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !271, declaration: !467, retainedNodes: !892)
!892 = !{!890}
!893 = !DILocation(line: 197, column: 39, scope: !891, inlinedAt: !894)
!894 = !DILocation(line: 225, column: 27, scope: !861, inlinedAt: !641)
!895 = !DILocalVariable(name: "ptr", arg: 1, scope: !896, file: !406, line: 200, type: !291)
!896 = !DILexicalBlockFile(scope: !897, file: !406, discriminator: 0)
!897 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h836e984f33da263fE", scope: !474, file: !371, line: 2507, type: !476, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !271, retainedNodes: !898)
!898 = !{!895}
!899 = !DILocation(line: 200, column: 13, scope: !896, inlinedAt: !900)
!900 = !DILocation(line: 2519, column: 13, scope: !901, inlinedAt: !894)
!901 = !DILexicalBlockFile(scope: !891, file: !371, discriminator: 0)
!902 = !DILocalVariable(name: "self", arg: 1, scope: !903, file: !454, line: 34, type: !291)
!903 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h6b229d529ec609c2E", scope: !484, file: !454, line: 34, type: !485, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !271, retainedNodes: !904)
!904 = !{!902}
!905 = !DILocation(line: 34, column: 26, scope: !903, inlinedAt: !906)
!906 = !DILocation(line: 200, column: 138, scope: !896, inlinedAt: !900)
!907 = !DILocation(line: 214, column: 18, scope: !879, inlinedAt: !884)
!908 = !DILocation(line: 37, column: 13, scope: !873, inlinedAt: !877)
!909 = !DILocation(line: 223, column: 12, scope: !861, inlinedAt: !641)
!910 = !DILocation(line: 227, column: 13, scope: !861, inlinedAt: !641)
!911 = !DILocation(line: 223, column: 9, scope: !861, inlinedAt: !641)
!912 = !DILocation(line: 201, column: 13, scope: !891, inlinedAt: !894)
!913 = !DILocation(line: 225, column: 13, scope: !861, inlinedAt: !641)
!914 = !DILocation(line: 1208, column: 15, scope: !573, inlinedAt: !611)
!915 = !DILocation(line: 1208, column: 9, scope: !573, inlinedAt: !611)
!916 = !DILocation(line: 1210, column: 21, scope: !573, inlinedAt: !611)
!917 = !DILocation(line: 1210, column: 28, scope: !573, inlinedAt: !611)
!918 = !DILocation(line: 1209, column: 18, scope: !573, inlinedAt: !611)
!919 = !DILocation(line: 1209, column: 18, scope: !609, inlinedAt: !611)
!920 = !DILocation(line: 1209, column: 24, scope: !609, inlinedAt: !611)
!921 = !DILocation(line: 1209, column: 28, scope: !573, inlinedAt: !611)
!922 = !DILocation(line: 1948, column: 15, scope: !615, inlinedAt: !641)
!923 = !DILocation(line: 1948, column: 9, scope: !615, inlinedAt: !641)
!924 = !DILocation(line: 1949, column: 16, scope: !615, inlinedAt: !641)
!925 = !DILocation(line: 1949, column: 16, scope: !639, inlinedAt: !641)
!926 = !DILocation(line: 1949, column: 22, scope: !639, inlinedAt: !641)
!927 = !DILocation(line: 1949, column: 45, scope: !615, inlinedAt: !641)
!928 = !DILocation(line: 1950, column: 23, scope: !613, inlinedAt: !641)
!929 = !DILocation(line: 1950, column: 48, scope: !615, inlinedAt: !641)
!930 = !DILocation(line: 182, column: 21, scope: !507)
!931 = !DILocation(line: 182, column: 27, scope: !529)
!932 = !DILocation(line: 517, column: 39, scope: !717, inlinedAt: !721)
!933 = !DILocalVariable(name: "self", arg: 1, scope: !934, file: !406, line: 325, type: !407)
!934 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hac6aff13ceaac284E", scope: !407, file: !406, line: 325, type: !410, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !271, declaration: !412, retainedNodes: !935)
!935 = !{!933}
!936 = !DILocation(line: 325, column: 25, scope: !934, inlinedAt: !937)
!937 = !DILocation(line: 519, column: 75, scope: !717, inlinedAt: !721)
!938 = !DILocation(line: 326, column: 9, scope: !934, inlinedAt: !937)
!939 = !DILocation(line: 773, column: 42, scope: !723, inlinedAt: !727)
!940 = !DILocalVariable(name: "self", arg: 1, scope: !941, file: !454, line: 58, type: !291)
!941 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h514c7f1fdfad2c46E", scope: !484, file: !454, line: 58, type: !775, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !778, retainedNodes: !942)
!942 = !{!940}
!943 = !DILocation(line: 58, column: 26, scope: !941, inlinedAt: !944)
!944 = !DILocation(line: 774, column: 29, scope: !723, inlinedAt: !727)
!945 = !DILocation(line: 59, column: 9, scope: !941, inlinedAt: !944)
!946 = !DILocation(line: 129, column: 5, scope: !729, inlinedAt: !733)
!947 = !DILocation(line: 135, column: 36, scope: !729, inlinedAt: !733)
!948 = !DILocation(line: 135, column: 14, scope: !729, inlinedAt: !733)
!949 = !DILocalVariable(name: "ptr", arg: 1, scope: !950, file: !406, line: 197, type: !443)
!950 = distinct !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h4e57cba346e52e8aE", scope: !308, file: !406, line: 197, type: !788, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !271, declaration: !790, retainedNodes: !951)
!951 = !{!949}
!952 = !DILocation(line: 197, column: 39, scope: !950, inlinedAt: !953)
!953 = !DILocation(line: 519, column: 18, scope: !717, inlinedAt: !721)
!954 = !DILocalVariable(name: "ptr", arg: 1, scope: !955, file: !406, line: 200, type: !443)
!955 = !DILexicalBlockFile(scope: !956, file: !406, discriminator: 0)
!956 = distinct !DISubprogram(name: "runtime<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h01e85eec153e0bafE", scope: !474, file: !371, line: 2507, type: !797, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !271, retainedNodes: !957)
!957 = !{!954}
!958 = !DILocation(line: 200, column: 13, scope: !955, inlinedAt: !959)
!959 = !DILocation(line: 2519, column: 13, scope: !960, inlinedAt: !953)
!960 = !DILexicalBlockFile(scope: !950, file: !371, discriminator: 0)
!961 = !DILocalVariable(name: "self", arg: 1, scope: !962, file: !454, line: 34, type: !443)
!962 = distinct !DISubprogram(name: "is_null<[u8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h196c82c946c82aaeE", scope: !484, file: !454, line: 34, type: !805, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !271, retainedNodes: !963)
!963 = !{!961}
!964 = !DILocation(line: 34, column: 26, scope: !962, inlinedAt: !965)
!965 = !DILocation(line: 200, column: 138, scope: !955, inlinedAt: !959)
!966 = !DILocation(line: 201, column: 13, scope: !950, inlinedAt: !953)
!967 = !DILocation(line: 183, column: 17, scope: !507)
!968 = !DILocation(line: 184, column: 13, scope: !494)
!969 = !DILocation(line: 1961, column: 23, scope: !661, inlinedAt: !665)
!970 = distinct !DISubprogram(name: "from_raw<[u8; 8]>", linkageName: "_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17hd815ffd15031129bE", scope: !972, file: !971, line: 950, type: !974, scopeLine: 950, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !979, retainedNodes: !977)
!971 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/boxed.rs", directory: "", checksumkind: CSK_MD5, checksum: "220b829ed773aa995e7e1275cc5f1b0b")
!972 = !DINamespace(name: "{impl#6}", scope: !973)
!973 = !DINamespace(name: "boxed", scope: !288)
!974 = !DISubroutineType(types: !975)
!975 = !{!210, !976}
!976 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut [u8; 8]", baseType: !211, size: 64, align: 64, dwarfAddressSpace: 0)
!977 = !{!978}
!978 = !DILocalVariable(name: "raw", arg: 1, scope: !970, file: !971, line: 950, type: !976)
!979 = !{!980}
!980 = !DITemplateTypeParameter(name: "T", type: !211)
!981 = !DILocalVariable(name: "alloc", scope: !982, file: !971, line: 1006, type: !341, align: 1)
!982 = distinct !DISubprogram(name: "from_raw_in<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$11from_raw_in17h2921dde40714b55fE", scope: !983, file: !971, line: 1006, type: !984, scopeLine: 1006, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !988, retainedNodes: !986)
!983 = !DINamespace(name: "{impl#7}", scope: !973)
!984 = !DISubroutineType(types: !985)
!985 = !{!210, !976, !341}
!986 = !{!987, !981}
!987 = !DILocalVariable(name: "raw", arg: 1, scope: !982, file: !971, line: 1006, type: !976)
!988 = !{!980, !989}
!989 = !DITemplateTypeParameter(name: "A", type: !341)
!990 = !DILocation(line: 1006, column: 50, scope: !982, inlinedAt: !991)
!991 = !DILocation(line: 951, column: 18, scope: !970)
!992 = !DILocation(line: 950, column: 28, scope: !970)
!993 = !DILocation(line: 1006, column: 37, scope: !982, inlinedAt: !991)
!994 = !DILocalVariable(name: "ptr", arg: 1, scope: !995, file: !996, line: 88, type: !976)
!995 = distinct !DISubprogram(name: "new_unchecked<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h10cdf4846bff23deE", scope: !997, file: !996, line: 88, type: !1008, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !979, declaration: !1010, retainedNodes: !1011)
!996 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/unique.rs", directory: "", checksumkind: CSK_MD5, checksum: "b03d94b280bcfecff8d78a47d618956e")
!997 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<[u8; 8]>", scope: !998, file: !2, size: 64, align: 64, elements: !999, templateParams: !979, identifier: "57079f3cbe2d0cffdd47add65000cb93")
!998 = !DINamespace(name: "unique", scope: !42)
!999 = !{!1000, !1005}
!1000 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !997, file: !2, baseType: !1001, size: 64, align: 64)
!1001 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<[u8; 8]>", scope: !309, file: !2, size: 64, align: 64, elements: !1002, templateParams: !979, identifier: "3f920d05121492355591a16a79cc340")
!1002 = !{!1003}
!1003 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !1001, file: !2, baseType: !1004, size: 64, align: 64)
!1004 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const [u8; 8]", baseType: !211, size: 64, align: 64, dwarfAddressSpace: 0)
!1005 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !997, file: !2, baseType: !1006, align: 8)
!1006 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<[u8; 8]>", scope: !1007, file: !2, align: 8, elements: !23, templateParams: !979, identifier: "7fbfa8022441f38939d49c57281d5aa3")
!1007 = !DINamespace(name: "marker", scope: !35)
!1008 = !DISubroutineType(types: !1009)
!1009 = !{!997, !976}
!1010 = !DISubprogram(name: "new_unchecked<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h10cdf4846bff23deE", scope: !997, file: !996, line: 88, type: !1008, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !979)
!1011 = !{!994}
!1012 = !DILocation(line: 88, column: 39, scope: !995, inlinedAt: !1013)
!1013 = !DILocation(line: 1007, column: 22, scope: !982, inlinedAt: !991)
!1014 = !DILocalVariable(name: "ptr", arg: 1, scope: !1015, file: !406, line: 197, type: !976)
!1015 = distinct !DISubprogram(name: "new_unchecked<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h34f19b627d30c313E", scope: !1001, file: !406, line: 197, type: !1016, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !979, declaration: !1018, retainedNodes: !1019)
!1016 = !DISubroutineType(types: !1017)
!1017 = !{!1001, !976}
!1018 = !DISubprogram(name: "new_unchecked<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h34f19b627d30c313E", scope: !1001, file: !406, line: 197, type: !1016, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !979)
!1019 = !{!1014}
!1020 = !DILocation(line: 197, column: 39, scope: !1015, inlinedAt: !1021)
!1021 = !DILocation(line: 90, column: 36, scope: !995, inlinedAt: !1013)
!1022 = !DILocalVariable(name: "ptr", arg: 1, scope: !1023, file: !406, line: 200, type: !976)
!1023 = !DILexicalBlockFile(scope: !1024, file: !406, discriminator: 0)
!1024 = distinct !DISubprogram(name: "runtime<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h6ddf91f6028120b9E", scope: !474, file: !371, line: 2507, type: !1025, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !979, retainedNodes: !1027)
!1025 = !DISubroutineType(types: !1026)
!1026 = !{null, !976}
!1027 = !{!1022}
!1028 = !DILocation(line: 200, column: 13, scope: !1023, inlinedAt: !1029)
!1029 = !DILocation(line: 2519, column: 13, scope: !1030, inlinedAt: !1021)
!1030 = !DILexicalBlockFile(scope: !1015, file: !371, discriminator: 0)
!1031 = !DILocalVariable(name: "self", arg: 1, scope: !1032, file: !454, line: 34, type: !976)
!1032 = distinct !DISubprogram(name: "is_null<[u8; 8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17he812dbe8792db7d7E", scope: !484, file: !454, line: 34, type: !1033, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !979, retainedNodes: !1035)
!1033 = !DISubroutineType(types: !1034)
!1034 = !{!389, !976}
!1035 = !{!1031}
!1036 = !DILocation(line: 34, column: 26, scope: !1032, inlinedAt: !1037)
!1037 = !DILocation(line: 200, column: 138, scope: !1023, inlinedAt: !1029)
!1038 = !DILocation(line: 201, column: 13, scope: !1015, inlinedAt: !1021)
!1039 = !DILocation(line: 90, column: 18, scope: !995, inlinedAt: !1013)
!1040 = !DILocation(line: 1007, column: 9, scope: !982, inlinedAt: !991)
!1041 = !DILocation(line: 952, column: 6, scope: !970)
!1042 = !{i64 1}
!1043 = distinct !DISubprogram(name: "into_raw<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17ha09a5c1db139dec1E", scope: !983, file: !971, line: 1051, type: !1044, scopeLine: 1051, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !988, retainedNodes: !1046)
!1044 = !DISubroutineType(types: !1045)
!1045 = !{!976, !210}
!1046 = !{!1047}
!1047 = !DILocalVariable(name: "b", arg: 1, scope: !1043, file: !971, line: 1051, type: !210)
!1048 = !DILocation(line: 1051, column: 21, scope: !1043)
!1049 = !DILocalVariable(name: "b", arg: 1, scope: !1050, file: !971, line: 1103, type: !210)
!1050 = distinct !DISubprogram(name: "into_raw_with_allocator<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$23into_raw_with_allocator17hae967555934c995cE", scope: !983, file: !971, line: 1103, type: !1051, scopeLine: 1103, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !988, retainedNodes: !1057)
!1051 = !DISubroutineType(types: !1052)
!1052 = !{!1053, !210}
!1053 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(*mut [u8; 8], alloc::alloc::Global)", file: !2, size: 64, align: 64, elements: !1054, templateParams: !23, identifier: "8261421c82ce2ad47773787c50fec89")
!1054 = !{!1055, !1056}
!1055 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !1053, file: !2, baseType: !976, size: 64, align: 64)
!1056 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !1053, file: !2, baseType: !341, align: 8, offset: 64)
!1057 = !{!1049, !1058, !1060}
!1058 = !DILocalVariable(name: "leaked", scope: !1059, file: !971, line: 1104, type: !997, align: 8)
!1059 = distinct !DILexicalBlock(scope: !1050, file: !971, line: 1104, column: 9)
!1060 = !DILocalVariable(name: "alloc", scope: !1059, file: !971, line: 1104, type: !341, align: 1)
!1061 = !DILocation(line: 1103, column: 36, scope: !1050, inlinedAt: !1062)
!1062 = !DILocation(line: 1052, column: 9, scope: !1043)
!1063 = !DILocalVariable(name: "b", arg: 1, scope: !1064, file: !971, line: 1115, type: !210)
!1064 = distinct !DISubprogram(name: "into_unique<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$11into_unique17h8aece6ee668db353E", scope: !983, file: !971, line: 1115, type: !1065, scopeLine: 1115, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !988, retainedNodes: !1071)
!1065 = !DISubroutineType(types: !1066)
!1066 = !{!1067, !210}
!1067 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(core::ptr::unique::Unique<[u8; 8]>, alloc::alloc::Global)", file: !2, size: 64, align: 64, elements: !1068, templateParams: !23, identifier: "46594eee029b2bbaca745fac456633f4")
!1068 = !{!1069, !1070}
!1069 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !1067, file: !2, baseType: !997, size: 64, align: 64)
!1070 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !1067, file: !2, baseType: !341, align: 8, offset: 64)
!1071 = !{!1063, !1072}
!1072 = !DILocalVariable(name: "alloc", scope: !1073, file: !971, line: 1121, type: !341, align: 1)
!1073 = distinct !DILexicalBlock(scope: !1064, file: !971, line: 1121, column: 9)
!1074 = !DILocation(line: 1115, column: 24, scope: !1064, inlinedAt: !1075)
!1075 = !DILocation(line: 1104, column: 31, scope: !1050, inlinedAt: !1062)
!1076 = !DILocalVariable(name: "src", scope: !1077, file: !251, line: 1146, type: !1084, align: 8)
!1077 = distinct !DISubprogram(name: "read<alloc::alloc::Global>", linkageName: "_ZN4core3ptr4read17h5a322fffca8caa2dE", scope: !42, file: !251, line: 1146, type: !1078, scopeLine: 1146, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1082, retainedNodes: !1081)
!1078 = !DISubroutineType(types: !1079)
!1079 = !{null, !1080}
!1080 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const alloc::alloc::Global", baseType: !341, size: 64, align: 64, dwarfAddressSpace: 0)
!1081 = !{!1076}
!1082 = !{!1083}
!1083 = !DITemplateTypeParameter(name: "T", type: !341)
!1084 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::alloc::Global", baseType: !341, size: 64, align: 64, dwarfAddressSpace: 0)
!1085 = !DILocation(line: 1146, column: 29, scope: !1077, inlinedAt: !1086)
!1086 = !DILocation(line: 1121, column: 30, scope: !1064, inlinedAt: !1075)
!1087 = !DILocalVariable(name: "b", arg: 1, scope: !1088, file: !971, line: 1174, type: !210)
!1088 = distinct !DISubprogram(name: "leak<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$4leak17h467dd934bd900eb0E", scope: !983, file: !971, line: 1174, type: !1089, scopeLine: 1174, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !988, retainedNodes: !1092)
!1089 = !DISubroutineType(types: !1090)
!1090 = !{!1091, !210}
!1091 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut [u8; 8]", baseType: !211, size: 64, align: 64, dwarfAddressSpace: 0)
!1092 = !{!1087}
!1093 = !DILocation(line: 1174, column: 21, scope: !1088, inlinedAt: !1094)
!1094 = !DILocation(line: 1122, column: 23, scope: !1073, inlinedAt: !1075)
!1095 = !DILocalVariable(name: "value", arg: 1, scope: !1096, file: !1097, line: 70, type: !210)
!1096 = distinct !DISubprogram(name: "new<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17h3a83bca154e327bfE", scope: !1098, file: !1097, line: 70, type: !1102, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !216, declaration: !1104, retainedNodes: !1105)
!1097 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/manually_drop.rs", directory: "", checksumkind: CSK_MD5, checksum: "757172e61d55c773a9468e6d26f74706")
!1098 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ManuallyDrop<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", scope: !1099, file: !2, size: 64, align: 64, elements: !1100, templateParams: !216, identifier: "2075b9cdf4705a4fcfe3f07d2718950f")
!1099 = !DINamespace(name: "manually_drop", scope: !207)
!1100 = !{!1101}
!1101 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !1098, file: !2, baseType: !210, size: 64, align: 64)
!1102 = !DISubroutineType(types: !1103)
!1103 = !{!1098, !210}
!1104 = !DISubprogram(name: "new<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17h3a83bca154e327bfE", scope: !1098, file: !1097, line: 70, type: !1102, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !216)
!1105 = !{!1095}
!1106 = !DILocation(line: 70, column: 22, scope: !1096, inlinedAt: !1107)
!1107 = !DILocation(line: 1178, column: 24, scope: !1088, inlinedAt: !1094)
!1108 = !DILocation(line: 1104, column: 22, scope: !1059, inlinedAt: !1062)
!1109 = !DILocation(line: 1121, column: 13, scope: !1073, inlinedAt: !1075)
!1110 = !DILocalVariable(name: "self", arg: 1, scope: !1111, file: !1097, line: 152, type: !1118)
!1111 = distinct !DISubprogram(name: "deref<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN91_$LT$core..mem..manually_drop..ManuallyDrop$LT$T$GT$$u20$as$u20$core..ops..deref..Deref$GT$5deref17h33a23423b6e96a42E", scope: !1112, file: !1097, line: 152, type: !1113, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !216, retainedNodes: !1117)
!1112 = !DINamespace(name: "{impl#2}", scope: !1099)
!1113 = !DISubroutineType(types: !1114)
!1114 = !{!1115, !1116}
!1115 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::boxed::Box<[u8; 8], alloc::alloc::Global>", baseType: !210, size: 64, align: 64, dwarfAddressSpace: 0)
!1116 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", baseType: !1098, size: 64, align: 64, dwarfAddressSpace: 0)
!1117 = !{!1110}
!1118 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", baseType: !1098, size: 64, align: 64, dwarfAddressSpace: 0)
!1119 = !DILocation(line: 152, column: 14, scope: !1111, inlinedAt: !1107)
!1120 = !DILocalVariable(name: "self", scope: !1121, file: !996, line: 106, type: !997, align: 8)
!1121 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h7a9eb2d27060adb7E", scope: !997, file: !996, line: 106, type: !1122, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !979, declaration: !1124, retainedNodes: !1125)
!1122 = !DISubroutineType(types: !1123)
!1123 = !{!976, !997}
!1124 = !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h7a9eb2d27060adb7E", scope: !997, file: !996, line: 106, type: !1122, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !979)
!1125 = !{!1120}
!1126 = !DILocation(line: 106, column: 25, scope: !1121, inlinedAt: !1127)
!1127 = !DILocation(line: 1178, column: 52, scope: !1088, inlinedAt: !1094)
!1128 = !DILocation(line: 1104, column: 14, scope: !1059, inlinedAt: !1062)
!1129 = !DILocalVariable(name: "pointer", arg: 1, scope: !1130, file: !996, line: 194, type: !1001)
!1130 = distinct !DISubprogram(name: "from<[u8; 8]>", linkageName: "_ZN119_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..non_null..NonNull$LT$T$GT$$GT$$GT$4from17h3a9ddd38a48bb54fE", scope: !1131, file: !996, line: 194, type: !1132, scopeLine: 194, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !979, retainedNodes: !1134)
!1131 = !DINamespace(name: "{impl#11}", scope: !998)
!1132 = !DISubroutineType(types: !1133)
!1133 = !{!997, !1001}
!1134 = !{!1129}
!1135 = !DILocation(line: 194, column: 13, scope: !1130, inlinedAt: !1136)
!1136 = !DILocation(line: 184, column: 9, scope: !1137, inlinedAt: !1143)
!1137 = distinct !DISubprogram(name: "from<[u8; 8]>", linkageName: "_ZN95_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17he9509c498192186eE", scope: !1138, file: !996, line: 183, type: !1139, scopeLine: 183, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !979, retainedNodes: !1141)
!1138 = !DINamespace(name: "{impl#10}", scope: !998)
!1139 = !DISubroutineType(types: !1140)
!1140 = !{!997, !1091}
!1141 = !{!1142}
!1142 = !DILocalVariable(name: "reference", arg: 1, scope: !1137, file: !996, line: 183, type: !976)
!1143 = !DILocation(line: 1122, column: 10, scope: !1073, inlinedAt: !1075)
!1144 = !DILocalVariable(name: "self", scope: !1145, file: !996, line: 106, type: !997, align: 8)
!1145 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h7a9eb2d27060adb7E", scope: !997, file: !996, line: 106, type: !1122, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !979, declaration: !1124, retainedNodes: !1146)
!1146 = !{!1144}
!1147 = !DILocation(line: 106, column: 25, scope: !1145, inlinedAt: !1148)
!1148 = !DILocation(line: 1105, column: 17, scope: !1059, inlinedAt: !1062)
!1149 = !DILocalVariable(name: "self", arg: 1, scope: !1150, file: !406, line: 325, type: !1001)
!1150 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hc2fa54e570ff8c47E", scope: !1001, file: !406, line: 325, type: !1151, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !979, declaration: !1153, retainedNodes: !1154)
!1151 = !DISubroutineType(types: !1152)
!1152 = !{!976, !1001}
!1153 = !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hc2fa54e570ff8c47E", scope: !1001, file: !406, line: 325, type: !1151, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !979)
!1154 = !{!1149}
!1155 = !DILocation(line: 325, column: 25, scope: !1150, inlinedAt: !1156)
!1156 = !DILocation(line: 107, column: 22, scope: !1145, inlinedAt: !1148)
!1157 = !DILocation(line: 71, column: 9, scope: !1096, inlinedAt: !1107)
!1158 = !DILocalVariable(name: "self", arg: 1, scope: !1159, file: !406, line: 325, type: !1001)
!1159 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hc2fa54e570ff8c47E", scope: !1001, file: !406, line: 325, type: !1151, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !979, declaration: !1153, retainedNodes: !1160)
!1160 = !{!1158}
!1161 = !DILocation(line: 325, column: 25, scope: !1159, inlinedAt: !1162)
!1162 = !DILocation(line: 107, column: 22, scope: !1121, inlinedAt: !1127)
!1163 = !DILocation(line: 326, column: 9, scope: !1159, inlinedAt: !1162)
!1164 = !DILocation(line: 183, column: 13, scope: !1137, inlinedAt: !1143)
!1165 = !DILocalVariable(name: "reference", arg: 1, scope: !1166, file: !406, line: 809, type: !976)
!1166 = distinct !DISubprogram(name: "from<[u8; 8]>", linkageName: "_ZN98_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17hdc08e4e10552f885E", scope: !1167, file: !406, line: 809, type: !1168, scopeLine: 809, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !979, retainedNodes: !1170)
!1167 = !DINamespace(name: "{impl#17}", scope: !309)
!1168 = !DISubroutineType(types: !1169)
!1169 = !{!1001, !1091}
!1170 = !{!1165}
!1171 = !DILocation(line: 809, column: 13, scope: !1166, inlinedAt: !1172)
!1172 = !DILocation(line: 184, column: 20, scope: !1137, inlinedAt: !1143)
!1173 = !DILocation(line: 811, column: 18, scope: !1166, inlinedAt: !1172)
!1174 = !DILocation(line: 326, column: 9, scope: !1150, inlinedAt: !1156)
!1175 = !DILocation(line: 1105, column: 9, scope: !1059, inlinedAt: !1062)
!1176 = !DILocation(line: 1053, column: 6, scope: !1043)
!1177 = distinct !DISubprogram(name: "deallocate", linkageName: "_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17hea25389abef28e78E", scope: !319, file: !286, line: 250, type: !1178, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1180)
!1178 = !DISubroutineType(types: !1179)
!1179 = !{null, !340, !407, !297}
!1180 = !{!1181, !1182, !1183}
!1181 = !DILocalVariable(name: "self", arg: 1, scope: !1177, file: !286, line: 250, type: !340)
!1182 = !DILocalVariable(name: "ptr", arg: 2, scope: !1177, file: !286, line: 250, type: !407)
!1183 = !DILocalVariable(name: "layout", arg: 3, scope: !1177, file: !286, line: 250, type: !297)
!1184 = !DILocation(line: 250, column: 26, scope: !1177)
!1185 = !DILocation(line: 250, column: 33, scope: !1177)
!1186 = !DILocalVariable(name: "self", arg: 1, scope: !1187, file: !406, line: 325, type: !407)
!1187 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hac6aff13ceaac284E", scope: !407, file: !406, line: 325, type: !410, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !271, declaration: !412, retainedNodes: !1188)
!1188 = !{!1186}
!1189 = !DILocation(line: 325, column: 25, scope: !1187, inlinedAt: !1190)
!1190 = !DILocation(line: 254, column: 34, scope: !1177)
!1191 = !DILocation(line: 250, column: 51, scope: !1177)
!1192 = !DILocalVariable(name: "self", arg: 1, scope: !1193, file: !349, line: 128, type: !687)
!1193 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h722334610a427ab6E", scope: !297, file: !349, line: 128, type: !682, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !685, retainedNodes: !1194)
!1194 = !{!1192}
!1195 = !DILocation(line: 128, column: 23, scope: !1193, inlinedAt: !1196)
!1196 = !DILocation(line: 251, column: 19, scope: !1177)
!1197 = !DILocation(line: 251, column: 12, scope: !1177)
!1198 = !DILocation(line: 251, column: 9, scope: !1177)
!1199 = !DILocation(line: 326, column: 9, scope: !1187, inlinedAt: !1190)
!1200 = !DILocalVariable(name: "ptr", arg: 1, scope: !1201, file: !286, line: 116, type: !291)
!1201 = distinct !DISubprogram(name: "dealloc", linkageName: "_ZN5alloc5alloc7dealloc17h71e7b926a5317651E", scope: !287, file: !286, line: 116, type: !1202, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1204)
!1202 = !DISubroutineType(types: !1203)
!1203 = !{null, !291, !297}
!1204 = !{!1200, !1205}
!1205 = !DILocalVariable(name: "layout", scope: !1201, file: !286, line: 116, type: !297, align: 8)
!1206 = !DILocation(line: 116, column: 23, scope: !1201, inlinedAt: !1207)
!1207 = !DILocation(line: 254, column: 22, scope: !1177)
!1208 = !DILocation(line: 254, column: 44, scope: !1177)
!1209 = !DILocation(line: 116, column: 37, scope: !1201, inlinedAt: !1207)
!1210 = !DILocalVariable(name: "self", scope: !1211, file: !349, line: 128, type: !687, align: 8)
!1211 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h722334610a427ab6E", scope: !297, file: !349, line: 128, type: !682, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !685, retainedNodes: !1212)
!1212 = !{!1210}
!1213 = !DILocation(line: 128, column: 23, scope: !1211, inlinedAt: !1214)
!1214 = !DILocation(line: 117, column: 41, scope: !1201, inlinedAt: !1207)
!1215 = !DILocalVariable(name: "self", scope: !1216, file: !349, line: 139, type: !687, align: 8)
!1216 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h8c1a3cd5a3efe40fE", scope: !297, file: !349, line: 139, type: !682, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !700, retainedNodes: !1217)
!1217 = !{!1215}
!1218 = !DILocation(line: 139, column: 24, scope: !1216, inlinedAt: !1219)
!1219 = !DILocation(line: 117, column: 56, scope: !1201, inlinedAt: !1207)
!1220 = !DILocalVariable(name: "self", arg: 1, scope: !1221, file: !361, line: 95, type: !303)
!1221 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h8c8d5f5ebf695f68E", scope: !303, file: !361, line: 95, type: !738, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !740, retainedNodes: !1222)
!1222 = !{!1220}
!1223 = !DILocation(line: 95, column: 27, scope: !1221, inlinedAt: !1224)
!1224 = !DILocation(line: 140, column: 20, scope: !1216, inlinedAt: !1219)
!1225 = !DILocation(line: 96, column: 9, scope: !1221, inlinedAt: !1224)
!1226 = !DILocation(line: 117, column: 14, scope: !1201, inlinedAt: !1207)
!1227 = !DILocation(line: 256, column: 6, scope: !1177)
!1228 = distinct !DISubprogram(name: "drop<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h63207965ce59abfbE", scope: !1229, file: !971, line: 1227, type: !1230, scopeLine: 1227, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !988, retainedNodes: !1233)
!1229 = !DINamespace(name: "{impl#8}", scope: !973)
!1230 = !DISubroutineType(types: !1231)
!1231 = !{null, !1232}
!1232 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::boxed::Box<[u8; 8], alloc::alloc::Global>", baseType: !210, size: 64, align: 64, dwarfAddressSpace: 0)
!1233 = !{!1234, !1235, !1237}
!1234 = !DILocalVariable(name: "self", arg: 1, scope: !1228, file: !971, line: 1227, type: !1232)
!1235 = !DILocalVariable(name: "ptr", scope: !1236, file: !971, line: 1230, type: !997, align: 8)
!1236 = distinct !DILexicalBlock(scope: !1228, file: !971, line: 1230, column: 9)
!1237 = !DILocalVariable(name: "layout", scope: !1238, file: !971, line: 1233, type: !297, align: 8)
!1238 = distinct !DILexicalBlock(scope: !1236, file: !971, line: 1233, column: 13)
!1239 = !DILocation(line: 1227, column: 13, scope: !1228)
!1240 = !DILocation(line: 1233, column: 17, scope: !1238)
!1241 = !DILocalVariable(name: "self", arg: 1, scope: !1242, file: !349, line: 128, type: !687)
!1242 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h722334610a427ab6E", scope: !297, file: !349, line: 128, type: !682, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !685, retainedNodes: !1243)
!1243 = !{!1241}
!1244 = !DILocation(line: 128, column: 23, scope: !1242, inlinedAt: !1245)
!1245 = !DILocation(line: 1234, column: 23, scope: !1238)
!1246 = !DILocalVariable(name: "self", arg: 1, scope: !1247, file: !406, line: 325, type: !407)
!1247 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hac6aff13ceaac284E", scope: !407, file: !406, line: 325, type: !410, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !271, declaration: !412, retainedNodes: !1248)
!1248 = !{!1246}
!1249 = !DILocation(line: 325, column: 25, scope: !1247, inlinedAt: !1250)
!1250 = !DILocation(line: 142, column: 60, scope: !1251, inlinedAt: !1264)
!1251 = distinct !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17hff5e55d5b2caf4a6E", scope: !997, file: !996, line: 139, type: !1252, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1260, declaration: !1259, retainedNodes: !1262)
!1252 = !DISubroutineType(types: !1253)
!1253 = !{!1254, !997}
!1254 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<u8>", scope: !998, file: !2, size: 64, align: 64, elements: !1255, templateParams: !271, identifier: "9f4a21bc1f200edf4d7a824b1100c8dd")
!1255 = !{!1256, !1257}
!1256 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !1254, file: !2, baseType: !407, size: 64, align: 64)
!1257 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !1254, file: !2, baseType: !1258, align: 8)
!1258 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<u8>", scope: !1007, file: !2, align: 8, elements: !23, templateParams: !271, identifier: "74c925ef05305f202bb19a00dc87a715")
!1259 = !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17hff5e55d5b2caf4a6E", scope: !997, file: !996, line: 139, type: !1252, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1260)
!1260 = !{!980, !1261}
!1261 = !DITemplateTypeParameter(name: "U", type: !36)
!1262 = !{!1263}
!1263 = !DILocalVariable(name: "self", scope: !1251, file: !996, line: 139, type: !997, align: 8)
!1264 = !DILocation(line: 1235, column: 50, scope: !1238)
!1265 = !DILocalVariable(name: "unique", scope: !1266, file: !406, line: 796, type: !1254, align: 8)
!1266 = distinct !DISubprogram(name: "from<u8>", linkageName: "_ZN119_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..unique..Unique$LT$T$GT$$GT$$GT$4from17hce7ee58beb05b8d7E", scope: !1267, file: !406, line: 796, type: !1268, scopeLine: 796, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !271, retainedNodes: !1270)
!1267 = !DINamespace(name: "{impl#16}", scope: !309)
!1268 = !DISubroutineType(types: !1269)
!1269 = !{!407, !1254}
!1270 = !{!1265}
!1271 = !DILocation(line: 796, column: 13, scope: !1266, inlinedAt: !1272)
!1272 = !DILocation(line: 1235, column: 35, scope: !1238)
!1273 = !DILocalVariable(name: "self", scope: !1274, file: !996, line: 106, type: !1254, align: 8)
!1274 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h9b7cbbe361ae9edfE", scope: !1254, file: !996, line: 106, type: !1275, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !271, declaration: !1277, retainedNodes: !1278)
!1275 = !DISubroutineType(types: !1276)
!1276 = !{!291, !1254}
!1277 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h9b7cbbe361ae9edfE", scope: !1254, file: !996, line: 106, type: !1275, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !271)
!1278 = !{!1273}
!1279 = !DILocation(line: 106, column: 25, scope: !1274, inlinedAt: !1280)
!1280 = !DILocation(line: 799, column: 48, scope: !1266, inlinedAt: !1272)
!1281 = !DILocalVariable(name: "self", arg: 1, scope: !1282, file: !406, line: 325, type: !407)
!1282 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hac6aff13ceaac284E", scope: !407, file: !406, line: 325, type: !410, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !271, declaration: !412, retainedNodes: !1283)
!1283 = !{!1281}
!1284 = !DILocation(line: 325, column: 25, scope: !1282, inlinedAt: !1285)
!1285 = !DILocation(line: 107, column: 22, scope: !1274, inlinedAt: !1280)
!1286 = !DILocation(line: 1230, column: 13, scope: !1236)
!1287 = !DILocalVariable(name: "self", scope: !1288, file: !996, line: 106, type: !997, align: 8)
!1288 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h7a9eb2d27060adb7E", scope: !997, file: !996, line: 106, type: !1122, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !979, declaration: !1124, retainedNodes: !1289)
!1289 = !{!1287}
!1290 = !DILocation(line: 106, column: 25, scope: !1288, inlinedAt: !1291)
!1291 = !DILocation(line: 1233, column: 52, scope: !1236)
!1292 = !DILocation(line: 139, column: 26, scope: !1251, inlinedAt: !1264)
!1293 = !DILocation(line: 1230, column: 19, scope: !1228)
!1294 = !DILocalVariable(name: "self", arg: 1, scope: !1295, file: !406, line: 325, type: !1001)
!1295 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hc2fa54e570ff8c47E", scope: !1001, file: !406, line: 325, type: !1151, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !979, declaration: !1153, retainedNodes: !1296)
!1296 = !{!1294}
!1297 = !DILocation(line: 325, column: 25, scope: !1295, inlinedAt: !1298)
!1298 = !DILocation(line: 107, column: 22, scope: !1288, inlinedAt: !1291)
!1299 = !DILocalVariable(name: "self", arg: 1, scope: !1300, file: !406, line: 448, type: !1001)
!1300 = distinct !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h596dfcf91237593cE", scope: !1001, file: !406, line: 448, type: !1301, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1260, declaration: !1303, retainedNodes: !1304)
!1301 = !DISubroutineType(types: !1302)
!1302 = !{!407, !1001}
!1303 = !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h596dfcf91237593cE", scope: !1001, file: !406, line: 448, type: !1301, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1260)
!1304 = !{!1299}
!1305 = !DILocation(line: 448, column: 26, scope: !1300, inlinedAt: !1306)
!1306 = !DILocation(line: 142, column: 53, scope: !1251, inlinedAt: !1264)
!1307 = !DILocalVariable(name: "self", arg: 1, scope: !1308, file: !406, line: 325, type: !1001)
!1308 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hc2fa54e570ff8c47E", scope: !1001, file: !406, line: 325, type: !1151, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !979, declaration: !1153, retainedNodes: !1309)
!1309 = !{!1307}
!1310 = !DILocation(line: 325, column: 25, scope: !1308, inlinedAt: !1311)
!1311 = !DILocation(line: 450, column: 46, scope: !1300, inlinedAt: !1306)
!1312 = !DILocation(line: 1233, column: 48, scope: !1236)
!1313 = !DILocalVariable(name: "t", arg: 1, scope: !1314, file: !349, line: 197, type: !1004)
!1314 = distinct !DISubprogram(name: "for_value_raw<[u8; 8]>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17h6d9c8ac0dd25faf1E", scope: !297, file: !349, line: 197, type: !1315, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !979, declaration: !1317, retainedNodes: !1318)
!1315 = !DISubroutineType(types: !1316)
!1316 = !{!297, !1004}
!1317 = !DISubprogram(name: "for_value_raw<[u8; 8]>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17h6d9c8ac0dd25faf1E", scope: !297, file: !349, line: 197, type: !1315, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !979)
!1318 = !{!1313, !1319, !1321}
!1319 = !DILocalVariable(name: "size", scope: !1320, file: !349, line: 199, type: !9, align: 8)
!1320 = distinct !DILexicalBlock(scope: !1314, file: !349, line: 199, column: 9)
!1321 = !DILocalVariable(name: "align", scope: !1320, file: !349, line: 199, type: !9, align: 8)
!1322 = !DILocation(line: 197, column: 50, scope: !1314, inlinedAt: !1323)
!1323 = !DILocation(line: 1233, column: 26, scope: !1236)
!1324 = !DILocalVariable(name: "val", arg: 1, scope: !1325, file: !206, line: 392, type: !1004)
!1325 = distinct !DISubprogram(name: "size_of_val_raw<[u8; 8]>", linkageName: "_ZN4core3mem15size_of_val_raw17h62f3f0e92b15e874E", scope: !207, file: !206, line: 392, type: !1326, scopeLine: 392, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !979, retainedNodes: !1328)
!1326 = !DISubroutineType(types: !1327)
!1327 = !{!9, !1004}
!1328 = !{!1324}
!1329 = !DILocation(line: 392, column: 48, scope: !1325, inlinedAt: !1330)
!1330 = !DILocation(line: 199, column: 39, scope: !1314, inlinedAt: !1323)
!1331 = !DILocalVariable(name: "val", arg: 1, scope: !1332, file: !206, line: 534, type: !1004)
!1332 = distinct !DISubprogram(name: "align_of_val_raw<[u8; 8]>", linkageName: "_ZN4core3mem16align_of_val_raw17h571d648e5c7970e2E", scope: !207, file: !206, line: 534, type: !1326, scopeLine: 534, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !979, retainedNodes: !1333)
!1333 = !{!1331}
!1334 = !DILocation(line: 534, column: 49, scope: !1332, inlinedAt: !1335)
!1335 = !DILocation(line: 199, column: 64, scope: !1314, inlinedAt: !1323)
!1336 = !DILocation(line: 394, column: 14, scope: !1325, inlinedAt: !1330)
!1337 = !DILocation(line: 536, column: 14, scope: !1332, inlinedAt: !1335)
!1338 = !DILocation(line: 199, column: 38, scope: !1314, inlinedAt: !1323)
!1339 = !DILocation(line: 199, column: 14, scope: !1320, inlinedAt: !1323)
!1340 = !DILocalVariable(name: "size", arg: 1, scope: !1341, file: !349, line: 118, type: !9)
!1341 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17ha69f2df0187dcb5eE", scope: !297, file: !349, line: 118, type: !350, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !352, retainedNodes: !1342)
!1342 = !{!1340, !1343}
!1343 = !DILocalVariable(name: "align", arg: 2, scope: !1341, file: !349, line: 118, type: !9)
!1344 = !DILocation(line: 118, column: 51, scope: !1341, inlinedAt: !1345)
!1345 = !DILocation(line: 201, column: 18, scope: !1320, inlinedAt: !1323)
!1346 = !DILocation(line: 199, column: 20, scope: !1320, inlinedAt: !1323)
!1347 = !DILocation(line: 118, column: 64, scope: !1341, inlinedAt: !1345)
!1348 = !DILocalVariable(name: "align", arg: 1, scope: !1349, file: !361, line: 77, type: !9)
!1349 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h2408be17efd2c2dfE", scope: !303, file: !361, line: 77, type: !362, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !364, retainedNodes: !1350)
!1350 = !{!1348}
!1351 = !DILocation(line: 77, column: 39, scope: !1349, inlinedAt: !1352)
!1352 = !DILocation(line: 120, column: 40, scope: !1341, inlinedAt: !1345)
!1353 = !DILocalVariable(name: "align", arg: 1, scope: !1354, file: !361, line: 80, type: !9)
!1354 = !DILexicalBlockFile(scope: !1355, file: !361, discriminator: 0)
!1355 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !372, file: !371, line: 2507, type: !374, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1356)
!1356 = !{!1353}
!1357 = !DILocation(line: 80, column: 13, scope: !1354, inlinedAt: !1358)
!1358 = !DILocation(line: 2519, column: 13, scope: !1359, inlinedAt: !1352)
!1359 = !DILexicalBlockFile(scope: !1349, file: !371, discriminator: 0)
!1360 = !DILocalVariable(name: "self", arg: 1, scope: !1361, file: !382, line: 1267, type: !9)
!1361 = !DILexicalBlockFile(scope: !1362, file: !382, discriminator: 0)
!1362 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !385, file: !384, line: 2169, type: !387, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1363)
!1363 = !{!1360}
!1364 = !DILocation(line: 1267, column: 5, scope: !1361, inlinedAt: !1365)
!1365 = !DILocation(line: 82, column: 41, scope: !1354, inlinedAt: !1358)
!1366 = !DILocalVariable(name: "self", arg: 1, scope: !1367, file: !382, line: 1267, type: !9)
!1367 = !DILexicalBlockFile(scope: !1368, file: !382, discriminator: 0)
!1368 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !385, file: !384, line: 106, type: !396, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1369)
!1369 = !{!1366}
!1370 = !DILocation(line: 1267, column: 5, scope: !1367, inlinedAt: !1371)
!1371 = !DILocation(line: 2170, column: 18, scope: !1362, inlinedAt: !1365)
!1372 = !DILocation(line: 120, column: 18, scope: !1341, inlinedAt: !1345)
!1373 = !DILocation(line: 129, column: 9, scope: !1242, inlinedAt: !1245)
!1374 = !DILocation(line: 1234, column: 16, scope: !1238)
!1375 = !DILocation(line: 1234, column: 13, scope: !1238)
!1376 = !DILocation(line: 450, column: 41, scope: !1300, inlinedAt: !1306)
!1377 = !DILocalVariable(name: "ptr", arg: 1, scope: !1378, file: !406, line: 197, type: !291)
!1378 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h96d90589ac43a4ecE", scope: !407, file: !406, line: 197, type: !465, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !271, declaration: !467, retainedNodes: !1379)
!1379 = !{!1377}
!1380 = !DILocation(line: 197, column: 39, scope: !1378, inlinedAt: !1381)
!1381 = !DILocation(line: 450, column: 18, scope: !1300, inlinedAt: !1306)
!1382 = !DILocalVariable(name: "ptr", arg: 1, scope: !1383, file: !406, line: 200, type: !291)
!1383 = !DILexicalBlockFile(scope: !1384, file: !406, discriminator: 0)
!1384 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h836e984f33da263fE", scope: !474, file: !371, line: 2507, type: !476, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !271, retainedNodes: !1385)
!1385 = !{!1382}
!1386 = !DILocation(line: 200, column: 13, scope: !1383, inlinedAt: !1387)
!1387 = !DILocation(line: 2519, column: 13, scope: !1388, inlinedAt: !1381)
!1388 = !DILexicalBlockFile(scope: !1378, file: !371, discriminator: 0)
!1389 = !DILocalVariable(name: "self", arg: 1, scope: !1390, file: !454, line: 34, type: !291)
!1390 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h6b229d529ec609c2E", scope: !484, file: !454, line: 34, type: !485, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !271, retainedNodes: !1391)
!1391 = !{!1389}
!1392 = !DILocation(line: 34, column: 26, scope: !1390, inlinedAt: !1393)
!1393 = !DILocation(line: 200, column: 138, scope: !1383, inlinedAt: !1387)
!1394 = !DILocation(line: 201, column: 13, scope: !1378, inlinedAt: !1381)
!1395 = !DILocation(line: 326, column: 9, scope: !1247, inlinedAt: !1250)
!1396 = !DILocalVariable(name: "ptr", arg: 1, scope: !1397, file: !996, line: 88, type: !291)
!1397 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h2376be397664c076E", scope: !1254, file: !996, line: 88, type: !1398, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !271, declaration: !1400, retainedNodes: !1401)
!1398 = !DISubroutineType(types: !1399)
!1399 = !{!1254, !291}
!1400 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h2376be397664c076E", scope: !1254, file: !996, line: 88, type: !1398, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !271)
!1401 = !{!1396}
!1402 = !DILocation(line: 88, column: 39, scope: !1397, inlinedAt: !1403)
!1403 = !DILocation(line: 142, column: 18, scope: !1251, inlinedAt: !1264)
!1404 = !DILocalVariable(name: "ptr", arg: 1, scope: !1405, file: !406, line: 197, type: !291)
!1405 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h96d90589ac43a4ecE", scope: !407, file: !406, line: 197, type: !465, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !271, declaration: !467, retainedNodes: !1406)
!1406 = !{!1404}
!1407 = !DILocation(line: 197, column: 39, scope: !1405, inlinedAt: !1408)
!1408 = !DILocation(line: 90, column: 36, scope: !1397, inlinedAt: !1403)
!1409 = !DILocalVariable(name: "ptr", arg: 1, scope: !1410, file: !406, line: 200, type: !291)
!1410 = !DILexicalBlockFile(scope: !1411, file: !406, discriminator: 0)
!1411 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h836e984f33da263fE", scope: !474, file: !371, line: 2507, type: !476, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !271, retainedNodes: !1412)
!1412 = !{!1409}
!1413 = !DILocation(line: 200, column: 13, scope: !1410, inlinedAt: !1414)
!1414 = !DILocation(line: 2519, column: 13, scope: !1415, inlinedAt: !1408)
!1415 = !DILexicalBlockFile(scope: !1405, file: !371, discriminator: 0)
!1416 = !DILocalVariable(name: "self", arg: 1, scope: !1417, file: !454, line: 34, type: !291)
!1417 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h6b229d529ec609c2E", scope: !484, file: !454, line: 34, type: !485, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !271, retainedNodes: !1418)
!1418 = !{!1416}
!1419 = !DILocation(line: 34, column: 26, scope: !1417, inlinedAt: !1420)
!1420 = !DILocation(line: 200, column: 138, scope: !1410, inlinedAt: !1414)
!1421 = !DILocation(line: 201, column: 13, scope: !1405, inlinedAt: !1408)
!1422 = !DILocation(line: 326, column: 9, scope: !1282, inlinedAt: !1285)
!1423 = !DILocalVariable(name: "ptr", arg: 1, scope: !1424, file: !406, line: 197, type: !291)
!1424 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h96d90589ac43a4ecE", scope: !407, file: !406, line: 197, type: !465, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !271, declaration: !467, retainedNodes: !1425)
!1425 = !{!1423}
!1426 = !DILocation(line: 197, column: 39, scope: !1424, inlinedAt: !1427)
!1427 = !DILocation(line: 799, column: 18, scope: !1266, inlinedAt: !1272)
!1428 = !DILocalVariable(name: "ptr", arg: 1, scope: !1429, file: !406, line: 200, type: !291)
!1429 = !DILexicalBlockFile(scope: !1430, file: !406, discriminator: 0)
!1430 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h836e984f33da263fE", scope: !474, file: !371, line: 2507, type: !476, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !271, retainedNodes: !1431)
!1431 = !{!1428}
!1432 = !DILocation(line: 200, column: 13, scope: !1429, inlinedAt: !1433)
!1433 = !DILocation(line: 2519, column: 13, scope: !1434, inlinedAt: !1427)
!1434 = !DILexicalBlockFile(scope: !1424, file: !371, discriminator: 0)
!1435 = !DILocalVariable(name: "self", arg: 1, scope: !1436, file: !454, line: 34, type: !291)
!1436 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h6b229d529ec609c2E", scope: !484, file: !454, line: 34, type: !485, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !271, retainedNodes: !1437)
!1437 = !{!1435}
!1438 = !DILocation(line: 34, column: 26, scope: !1436, inlinedAt: !1439)
!1439 = !DILocation(line: 200, column: 138, scope: !1429, inlinedAt: !1433)
!1440 = !DILocation(line: 201, column: 13, scope: !1424, inlinedAt: !1427)
!1441 = !DILocation(line: 1235, column: 17, scope: !1238)
!1442 = !DILocation(line: 1238, column: 6, scope: !1228)
!1443 = distinct !DISubprogram(name: "main", linkageName: "_ZN34b53_memmove_return_exact_alias_uaf4main17hdbc2cc9d201e9ca2E", scope: !1445, file: !1444, line: 5, type: !21, scopeLine: 5, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !30, templateParams: !23, retainedNodes: !1446)
!1444 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "081ed44df4d3762eeb1920264ed71c07")
!1445 = !DINamespace(name: "b53_memmove_return_exact_alias_uaf", scope: null)
!1446 = !{!1447, !1449, !1451}
!1447 = !DILocalVariable(name: "base", scope: !1448, file: !1444, line: 6, type: !976, align: 8)
!1448 = distinct !DILexicalBlock(scope: !1443, file: !1444, line: 6, column: 5)
!1449 = !DILocalVariable(name: "src", scope: !1450, file: !1444, line: 7, type: !210, align: 8)
!1450 = distinct !DILexicalBlock(scope: !1448, file: !1444, line: 7, column: 5)
!1451 = !DILocalVariable(name: "returned", scope: !1452, file: !1444, line: 9, type: !1453, align: 8)
!1452 = distinct !DILexicalBlock(scope: !1450, file: !1444, line: 9, column: 9)
!1453 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::ffi::c_void", baseType: !33, size: 64, align: 64, dwarfAddressSpace: 0)
!1454 = !DILocation(line: 7, column: 9, scope: !1450)
!1455 = !DILocation(line: 6, column: 39, scope: !1443)
!1456 = !DILocation(line: 6, column: 30, scope: !1443)
!1457 = !DILocalVariable(name: "x", arg: 1, scope: !1458, file: !971, line: 215, type: !211)
!1458 = distinct !DISubprogram(name: "new<[u8; 8]>", linkageName: "_ZN5alloc5boxed12Box$LT$T$GT$3new17haa44620df5ff8aefE", scope: !1459, file: !971, line: 215, type: !1460, scopeLine: 215, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !979, retainedNodes: !1462)
!1459 = !DINamespace(name: "{impl#0}", scope: !973)
!1460 = !DISubroutineType(types: !1461)
!1461 = !{!210, !211}
!1462 = !{!1457}
!1463 = !DILocation(line: 215, column: 16, scope: !1458, inlinedAt: !1464)
!1464 = distinct !DILocation(line: 6, column: 30, scope: !1443)
!1465 = !DILocation(line: 217, column: 9, scope: !1458, inlinedAt: !1464)
!1466 = !DILocation(line: 215, column: 5, scope: !1458, inlinedAt: !1464)
!1467 = !DILocation(line: 217, column: 18, scope: !1458, inlinedAt: !1464)
!1468 = !DILocation(line: 6, column: 16, scope: !1443)
!1469 = !DILocation(line: 6, column: 9, scope: !1448)
!1470 = !DILocation(line: 7, column: 24, scope: !1448)
!1471 = !DILocation(line: 7, column: 15, scope: !1448)
!1472 = !DILocation(line: 215, column: 16, scope: !1458, inlinedAt: !1473)
!1473 = distinct !DILocation(line: 7, column: 15, scope: !1448)
!1474 = !DILocation(line: 217, column: 9, scope: !1458, inlinedAt: !1473)
!1475 = !DILocation(line: 215, column: 5, scope: !1458, inlinedAt: !1473)
!1476 = !DILocation(line: 217, column: 18, scope: !1458, inlinedAt: !1473)
!1477 = !DILocalVariable(name: "self", arg: 1, scope: !1478, file: !454, line: 58, type: !976)
!1478 = distinct !DISubprogram(name: "cast<[u8; 8], core::ffi::c_void>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h8e4b5a514ecfa54dE", scope: !484, file: !454, line: 58, type: !1479, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1482, retainedNodes: !1481)
!1479 = !DISubroutineType(types: !1480)
!1480 = !{!1453, !976}
!1481 = !{!1477}
!1482 = !{!980, !1483}
!1483 = !DITemplateTypeParameter(name: "U", type: !33)
!1484 = !DILocation(line: 58, column: 26, scope: !1478, inlinedAt: !1485)
!1485 = distinct !DILocation(line: 9, column: 32, scope: !1450)
!1486 = !DILocation(line: 60, column: 6, scope: !1478, inlinedAt: !1485)
!1487 = !DILocation(line: 13, column: 1, scope: !1448)
!1488 = !DILocation(line: 9, column: 45, scope: !1450)
!1489 = !DILocalVariable(name: "self", arg: 1, scope: !1490, file: !1491, line: 735, type: !1496)
!1490 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core5slice29_$LT$impl$u20$$u5b$T$u5d$$GT$6as_ptr17h39f22fad31f4adaaE", scope: !1492, file: !1491, line: 735, type: !1494, scopeLine: 735, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !271, retainedNodes: !1500)
!1491 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/slice/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "0e4d4565deba429279dd63f12c3964fc")
!1492 = !DINamespace(name: "{impl#0}", scope: !1493)
!1493 = !DINamespace(name: "slice", scope: !35)
!1494 = !DISubroutineType(types: !1495)
!1495 = !{!145, !1496}
!1496 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[u8]", file: !2, size: 128, align: 64, elements: !1497, templateParams: !23, identifier: "4f7d759e2003ffb713a77bd933fd0146")
!1497 = !{!1498, !1499}
!1498 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !1496, file: !2, baseType: !315, size: 64, align: 64)
!1499 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !1496, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!1500 = !{!1489}
!1501 = !DILocation(line: 735, column: 25, scope: !1490, inlinedAt: !1502)
!1502 = distinct !DILocation(line: 9, column: 45, scope: !1450)
!1503 = !DILocation(line: 737, column: 6, scope: !1490, inlinedAt: !1502)
!1504 = !DILocalVariable(name: "self", arg: 1, scope: !1505, file: !1506, line: 59, type: !145)
!1505 = distinct !DISubprogram(name: "cast<u8, core::ffi::c_void>", linkageName: "_ZN4core3ptr9const_ptr33_$LT$impl$u20$$BP$const$u20$T$GT$4cast17h41cc2d40b18c4ce0E", scope: !1507, file: !1506, line: 59, type: !1509, scopeLine: 59, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1513, retainedNodes: !1512)
!1506 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/const_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "e1bff70015183f22ab04002807588cb8")
!1507 = !DINamespace(name: "{impl#0}", scope: !1508)
!1508 = !DINamespace(name: "const_ptr", scope: !42)
!1509 = !DISubroutineType(types: !1510)
!1510 = !{!1511, !145}
!1511 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const core::ffi::c_void", baseType: !33, size: 64, align: 64, dwarfAddressSpace: 0)
!1512 = !{!1504}
!1513 = !{!272, !1483}
!1514 = !DILocation(line: 59, column: 26, scope: !1505, inlinedAt: !1515)
!1515 = distinct !DILocation(line: 9, column: 45, scope: !1450)
!1516 = !DILocation(line: 61, column: 6, scope: !1505, inlinedAt: !1515)
!1517 = !DILocation(line: 9, column: 24, scope: !1450)
!1518 = !DILocation(line: 9, column: 13, scope: !1452)
!1519 = !DILocation(line: 10, column: 14, scope: !1452)
!1520 = !DILocation(line: 10, column: 9, scope: !1452)
!1521 = !DILocation(line: 11, column: 23, scope: !1452)
!1522 = !DILocation(line: 11, column: 13, scope: !1452)
!1523 = !DILocation(line: 13, column: 2, scope: !1443)
!1524 = !DILocation(line: 5, column: 1, scope: !1443)
