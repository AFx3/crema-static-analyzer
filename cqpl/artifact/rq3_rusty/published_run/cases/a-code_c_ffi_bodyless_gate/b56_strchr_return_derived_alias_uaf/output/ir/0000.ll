; ModuleID = '/tmp/project/target/debug/deps/b56_strchr_return_derived_alias_uaf-f08f310a3899f258.ll'
source_filename = "2sseji7u5mifsce0"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::ptr::metadata::PtrRepr<[u8]>" = type { [2 x i64] }
%"core::alloc::AllocError" = type {}
%"core::result::Result<core::convert::Infallible, core::alloc::AllocError>::Err" = type { %"core::alloc::AllocError" }
%"alloc::alloc::Global" = type {}
%"core::marker::PhantomData<[u8; 8]>" = type {}
%"core::marker::PhantomData<u8>" = type {}

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17head839f49299a49dE", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h496699afb7d52b86E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hfbc2859c0bb49d31E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hfbc2859c0bb49d31E" }>, align 8, !dbg !0
@alloc_38a9d1c1fccd92e612dd2762da060982 = private unnamed_addr constant <{}> zeroinitializer, align 1
@__rust_no_alloc_shim_is_unstable = external global i8
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: noinline nonlazybind uwtable
define internal void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h32f3491b63cb2eabE(ptr %f) unnamed_addr #0 !dbg !104 {
start:
  %result.dbg.spill = alloca {}, align 1
  %f.dbg.spill = alloca ptr, align 8
  %dummy.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !117, metadata !DIExpression()), !dbg !125
  store ptr %f, ptr %f.dbg.spill, align 8, !dbg !125
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !111, metadata !DIExpression()), !dbg !127
  call void @llvm.dbg.declare(metadata ptr %result.dbg.spill, metadata !112, metadata !DIExpression()), !dbg !128
  call void @_ZN4core3ops8function6FnOnce9call_once17head4d8d33c8d8aceE(ptr %f), !dbg !129
  call void asm sideeffect "", "~{memory}"(), !dbg !130, !srcloc !131
  ret void, !dbg !132
}

; Function Attrs: nonlazybind uwtable
define hidden i64 @_ZN3std2rt10lang_start17h9a2e0ed2eba744acE(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !dbg !133 {
start:
  %v.dbg.spill = alloca i64, align 8
  %sigpipe.dbg.spill = alloca i8, align 1
  %argv.dbg.spill = alloca ptr, align 8
  %argc.dbg.spill = alloca i64, align 8
  %main.dbg.spill = alloca ptr, align 8
  %_8 = alloca ptr, align 8
  %_5 = alloca i64, align 8
  store ptr %main, ptr %main.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %main.dbg.spill, metadata !142, metadata !DIExpression()), !dbg !148
  store i64 %argc, ptr %argc.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %argc.dbg.spill, metadata !143, metadata !DIExpression()), !dbg !149
  store ptr %argv, ptr %argv.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %argv.dbg.spill, metadata !144, metadata !DIExpression()), !dbg !150
  store i8 %sigpipe, ptr %sigpipe.dbg.spill, align 1
  call void @llvm.dbg.declare(metadata ptr %sigpipe.dbg.spill, metadata !145, metadata !DIExpression()), !dbg !151
  store ptr %main, ptr %_8, align 8, !dbg !152
  %0 = call i64 @_ZN3std2rt19lang_start_internal17h7a7eedd630d50e0eE(ptr align 1 %_8, ptr align 8 @vtable.0, i64 %argc, ptr %argv, i8 %sigpipe), !dbg !153
  store i64 %0, ptr %_5, align 8, !dbg !153
  %v = load i64, ptr %_5, align 8, !dbg !154, !noundef !23
  store i64 %v, ptr %v.dbg.spill, align 8, !dbg !154
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill, metadata !146, metadata !DIExpression()), !dbg !155
  ret i64 %v, !dbg !156
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hfbc2859c0bb49d31E"(ptr align 8 %_1) unnamed_addr #2 !dbg !157 {
start:
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca i8, align 1
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !163, metadata !DIExpression(DW_OP_deref)), !dbg !164
  %_4 = load ptr, ptr %_1, align 8, !dbg !165, !nonnull !23, !noundef !23
  call void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h32f3491b63cb2eabE(ptr %_4), !dbg !166
  %self = call i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17hd69ef56c8f1250d6E"(), !dbg !166
  store i8 %self, ptr %self.dbg.spill, align 1, !dbg !166
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !167, metadata !DIExpression()), !dbg !185
  store ptr %self.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !166
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !187, metadata !DIExpression()), !dbg !196
  %_0 = zext i8 %self to i32, !dbg !198
  ret i32 %_0, !dbg !199
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3mem4drop17hf62daf170aeacbd3E(ptr align 1 %0) unnamed_addr #2 !dbg !200 {
start:
  %_x = alloca ptr, align 8
  store ptr %0, ptr %_x, align 8
  call void @llvm.dbg.declare(metadata ptr %_x, metadata !210, metadata !DIExpression()), !dbg !213
  call void @"_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17h9207835d6224e2e2E"(ptr align 8 %_x), !dbg !214
  ret void, !dbg !215
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h496699afb7d52b86E"(ptr %_1) unnamed_addr #2 !dbg !216 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !225, metadata !DIExpression()), !dbg !230
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !226, metadata !DIExpression()), !dbg !230
  %0 = load ptr, ptr %_1, align 8, !dbg !230, !nonnull !23, !noundef !23
  %_0 = call i32 @_ZN4core3ops8function6FnOnce9call_once17h0b184b04e2a60fedE(ptr %0), !dbg !230
  ret i32 %_0, !dbg !230
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_ZN4core3ops8function6FnOnce9call_once17h0b184b04e2a60fedE(ptr %0) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !231 {
start:
  %1 = alloca { ptr, i32 }, align 8
  %_2 = alloca {}, align 1
  %_1 = alloca ptr, align 8
  store ptr %0, ptr %_1, align 8
  call void @llvm.dbg.declare(metadata ptr %_1, metadata !235, metadata !DIExpression()), !dbg !237
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !236, metadata !DIExpression()), !dbg !237
  %_0 = invoke i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hfbc2859c0bb49d31E"(ptr align 8 %_1)
          to label %bb1 unwind label %cleanup, !dbg !237

bb3:                                              ; preds = %cleanup
  %2 = load ptr, ptr %1, align 8, !dbg !237, !noundef !23
  %3 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1, !dbg !237
  %4 = load i32, ptr %3, align 8, !dbg !237, !noundef !23
  %5 = insertvalue { ptr, i32 } poison, ptr %2, 0, !dbg !237
  %6 = insertvalue { ptr, i32 } %5, i32 %4, 1, !dbg !237
  resume { ptr, i32 } %6, !dbg !237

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
  ret i32 %_0, !dbg !237
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3ops8function6FnOnce9call_once17head4d8d33c8d8aceE(ptr %_1) unnamed_addr #2 !dbg !238 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !240, metadata !DIExpression()), !dbg !244
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !241, metadata !DIExpression()), !dbg !244
  call void %_1(), !dbg !244
  ret void, !dbg !244
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17h9207835d6224e2e2E"(ptr align 8 %_1) unnamed_addr #1 personality ptr @rust_eh_personality !dbg !245 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !251, metadata !DIExpression()), !dbg !252
  %_6 = load ptr, ptr %_1, align 8, !dbg !252, !noundef !23
  br label %bb3, !dbg !252

bb3:                                              ; preds = %start
  call void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h4bf56f552e32bb63E"(ptr align 8 %_1), !dbg !252
  ret void, !dbg !252

bb4:                                              ; No predecessors!
  invoke void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h4bf56f552e32bb63E"(ptr align 8 %_1) #12
          to label %bb1 unwind label %terminate, !dbg !252

terminate:                                        ; preds = %bb4
  %1 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %2 = extractvalue { ptr, i32 } %1, 0
  %3 = extractvalue { ptr, i32 } %1, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #13, !dbg !252
  unreachable, !dbg !252

bb1:                                              ; preds = %bb4
  %4 = load ptr, ptr %0, align 8, !dbg !252, !noundef !23
  %5 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !252
  %6 = load i32, ptr %5, align 8, !dbg !252, !noundef !23
  %7 = insertvalue { ptr, i32 } poison, ptr %4, 0, !dbg !252
  %8 = insertvalue { ptr, i32 } %7, i32 %6, 1, !dbg !252
  resume { ptr, i32 } %8, !dbg !252
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @"_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hb2dfb40c399f83a0E"(ptr %self) unnamed_addr #2 !dbg !253 {
start:
  %ptr.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !263, metadata !DIExpression()), !dbg !266
  store ptr %self, ptr %ptr.dbg.spill, align 8, !dbg !267
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !268, metadata !DIExpression()), !dbg !275
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !277, metadata !DIExpression()), !dbg !284
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !286, metadata !DIExpression()), !dbg !294
  %_3 = ptrtoint ptr %self to i64, !dbg !296
  %_0 = icmp eq i64 %_3, 0, !dbg !297
  ret i1 %_0, !dbg !298
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17head839f49299a49dE"(ptr align 8 %_1) unnamed_addr #2 !dbg !299 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !303, metadata !DIExpression()), !dbg !306
  ret void, !dbg !306
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @_ZN4core4hint9black_box17h41a288f3d72148f3E(i8 %dummy) unnamed_addr #2 !dbg !307 {
start:
  %0 = alloca i8, align 1
  %dummy.dbg.spill = alloca i8, align 1
  store i8 %dummy, ptr %dummy.dbg.spill, align 1
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !311, metadata !DIExpression()), !dbg !312
  store i8 %dummy, ptr %0, align 1, !dbg !313
  call void asm sideeffect "", "r,~{memory}"(ptr %0), !dbg !313, !srcloc !131
  %_0 = load i8, ptr %0, align 1, !dbg !313, !noundef !23
  ret i8 %_0, !dbg !314
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17hd69ef56c8f1250d6E"() unnamed_addr #2 !dbg !315 {
start:
  %_1.dbg.spill = alloca {}, align 1
  %self.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !320, metadata !DIExpression()), !dbg !322
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !321, metadata !DIExpression()), !dbg !322
  ret i8 0, !dbg !323
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @_ZN5alloc5alloc15exchange_malloc17h2a9e30c2c1b8ecefE(i64 %size, i64 %align) unnamed_addr #2 !dbg !324 {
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
  store ptr @alloc_38a9d1c1fccd92e612dd2762da060982, ptr %self.dbg.spill, align 8, !dbg !355
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !381, metadata !DIExpression()), !dbg !355
  store i64 %size, ptr %size.dbg.spill, align 8, !dbg !355
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !331, metadata !DIExpression()), !dbg !384
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !385, metadata !DIExpression()), !dbg !393
  store i64 %align, ptr %align.dbg.spill, align 8, !dbg !355
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !332, metadata !DIExpression()), !dbg !395
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !392, metadata !DIExpression()), !dbg !396
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !397, metadata !DIExpression()), !dbg !404
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !406, metadata !DIExpression()), !dbg !415
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !418, metadata !DIExpression()), !dbg !428
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !430, metadata !DIExpression()), !dbg !437
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !333, metadata !DIExpression()), !dbg !439
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !382, metadata !DIExpression()), !dbg !440
  call void @llvm.dbg.declare(metadata ptr %self, metadata !441, metadata !DIExpression()), !dbg !451
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !460
  store i64 %size, ptr %0, align 8, !dbg !460
  store i64 %align, ptr %layout, align 8, !dbg !460
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !461
  %2 = load i64, ptr %1, align 8, !dbg !461, !range !462, !noundef !23
  %3 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !461
  %4 = load i64, ptr %3, align 8, !dbg !461, !noundef !23
  %5 = call { ptr, i64 } @_ZN5alloc5alloc6Global10alloc_impl17hf02f998cb1d56b88E(ptr align 1 @alloc_38a9d1c1fccd92e612dd2762da060982, i64 %2, i64 %4, i1 zeroext false), !dbg !461
  store { ptr, i64 } %5, ptr %_4, align 8, !dbg !461
  %6 = load ptr, ptr %_4, align 8, !dbg !463, !noundef !23
  %7 = ptrtoint ptr %6 to i64, !dbg !463
  %8 = icmp eq i64 %7, 0, !dbg !463
  %_5 = select i1 %8, i64 1, i64 0, !dbg !463
  %9 = icmp eq i64 %_5, 0, !dbg !464
  br i1 %9, label %bb3, label %bb1, !dbg !464

bb3:                                              ; preds = %start
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_4, i32 0, i32 0, !dbg !465
  %ptr.0 = load ptr, ptr %10, align 8, !dbg !465, !nonnull !23, !noundef !23
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_4, i32 0, i32 1, !dbg !465
  %ptr.1 = load i64, ptr %11, align 8, !dbg !465, !noundef !23
  %12 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill, i32 0, i32 0, !dbg !465
  store ptr %ptr.0, ptr %12, align 8, !dbg !465
  %13 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill, i32 0, i32 1, !dbg !465
  store i64 %ptr.1, ptr %13, align 8, !dbg !465
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !344, metadata !DIExpression()), !dbg !466
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !458, metadata !DIExpression()), !dbg !467
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !468, metadata !DIExpression()), !dbg !474
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !476, metadata !DIExpression()), !dbg !486
  %14 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill1, i32 0, i32 0, !dbg !488
  store ptr %ptr.0, ptr %14, align 8, !dbg !488
  %15 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill1, i32 0, i32 1, !dbg !488
  store i64 %ptr.1, ptr %15, align 8, !dbg !488
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill1, metadata !489, metadata !DIExpression()), !dbg !495
  store ptr %ptr.0, ptr %ptr.dbg.spill2, align 8, !dbg !497
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !498, metadata !DIExpression()), !dbg !504
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !506, metadata !DIExpression()), !dbg !514
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !517, metadata !DIExpression()), !dbg !520
  store ptr %ptr.0, ptr %self, align 8, !dbg !522
  %_16 = load ptr, ptr %self, align 8, !dbg !523, !noundef !23
  ret ptr %_16, !dbg !524

bb1:                                              ; preds = %start
  %16 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !525
  %17 = load i64, ptr %16, align 8, !dbg !525, !range !462, !noundef !23
  %18 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !525
  %19 = load i64, ptr %18, align 8, !dbg !525, !noundef !23
  call void @_ZN5alloc5alloc18handle_alloc_error17h2f9582cde13fb799E(i64 %17, i64 %19) #14, !dbg !525
  unreachable, !dbg !525

bb2:                                              ; No predecessors!
  unreachable, !dbg !463
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, i64 } @_ZN5alloc5alloc6Global10alloc_impl17hf02f998cb1d56b88E(ptr align 1 %self, i64 %layout.0, i64 %layout.1, i1 zeroext %zeroed) unnamed_addr #2 !dbg !526 {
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
  call void @llvm.dbg.declare(metadata ptr %residual.dbg.spill, metadata !540, metadata !DIExpression()), !dbg !562
  store i64 0, ptr %len.dbg.spill, align 8, !dbg !563
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !570, metadata !DIExpression()), !dbg !563
  store i64 0, ptr %len.dbg.spill1, align 8, !dbg !572
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill1, metadata !578, metadata !DIExpression()), !dbg !572
  store i64 0, ptr %metadata.dbg.spill, align 8, !dbg !580
  call void @llvm.dbg.declare(metadata ptr %metadata.dbg.spill, metadata !588, metadata !DIExpression()), !dbg !580
  store ptr @__rust_no_alloc_shim_is_unstable, ptr %src.dbg.spill, align 8, !dbg !590
  call void @llvm.dbg.declare(metadata ptr %src.dbg.spill, metadata !595, metadata !DIExpression()), !dbg !590
  call void @llvm.dbg.declare(metadata ptr %err.dbg.spill, metadata !603, metadata !DIExpression()), !dbg !641
  call void @llvm.dbg.declare(metadata ptr %e.dbg.spill, metadata !643, metadata !DIExpression()), !dbg !671
  call void @llvm.dbg.declare(metadata ptr %residual.dbg.spill2, metadata !673, metadata !DIExpression()), !dbg !695
  call void @llvm.dbg.declare(metadata ptr %e.dbg.spill3, metadata !691, metadata !DIExpression()), !dbg !697
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !698, metadata !DIExpression()), !dbg !707
  store ptr %self, ptr %self.dbg.spill, align 8, !dbg !707
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !531, metadata !DIExpression()), !dbg !709
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0, !dbg !707
  store i64 %layout.0, ptr %1, align 8, !dbg !707
  %2 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1, !dbg !707
  store i64 %layout.1, ptr %2, align 8, !dbg !707
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !532, metadata !DIExpression()), !dbg !710
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !707
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !711, metadata !DIExpression()), !dbg !719
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill4, align 8, !dbg !707
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill4, metadata !721, metadata !DIExpression()), !dbg !727
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill5, align 8, !dbg !707
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill5, metadata !729, metadata !DIExpression()), !dbg !733
  %3 = zext i1 %zeroed to i8, !dbg !707
  store i8 %3, ptr %zeroed.dbg.spill, align 1, !dbg !707
  call void @llvm.dbg.declare(metadata ptr %zeroed.dbg.spill, metadata !533, metadata !DIExpression()), !dbg !735
  call void @llvm.dbg.declare(metadata ptr %data, metadata !569, metadata !DIExpression()), !dbg !736
  call void @llvm.dbg.declare(metadata ptr %data, metadata !737, metadata !DIExpression()), !dbg !740
  call void @llvm.dbg.declare(metadata ptr %raw_ptr, metadata !536, metadata !DIExpression()), !dbg !742
  call void @llvm.dbg.declare(metadata ptr %self6, metadata !668, metadata !DIExpression()), !dbg !743
  call void @llvm.dbg.declare(metadata ptr %self7, metadata !638, metadata !DIExpression()), !dbg !744
  store i64 %layout.1, ptr %size.dbg.spill, align 8, !dbg !745
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !534, metadata !DIExpression()), !dbg !746
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !747, metadata !DIExpression()), !dbg !751
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !753, metadata !DIExpression()), !dbg !757
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !759, metadata !DIExpression()), !dbg !763
  %4 = icmp eq i64 %layout.1, 0, !dbg !765
  br i1 %4, label %bb2, label %bb1, !dbg !765

bb2:                                              ; preds = %start
  store i64 %layout.0, ptr %self.dbg.spill8, align 8, !dbg !766
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !767, metadata !DIExpression()), !dbg !773
  store i64 %layout.0, ptr %_18, align 8, !dbg !775
  %_19 = load i64, ptr %_18, align 8, !dbg !775, !range !462, !noundef !23
  %_20 = icmp uge i64 %_19, 1, !dbg !775
  %_21 = icmp ule i64 %_19, -9223372036854775808, !dbg !775
  %_22 = and i1 %_20, %_21, !dbg !775
  call void @llvm.assume(i1 %_22), !dbg !775
  store i64 %_19, ptr %addr.dbg.spill, align 8, !dbg !775
  call void @llvm.dbg.declare(metadata ptr %addr.dbg.spill, metadata !776, metadata !DIExpression()), !dbg !781
  %ptr = inttoptr i64 %_19 to ptr, !dbg !783
  store ptr %ptr, ptr %ptr.dbg.spill, align 8, !dbg !783
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !784, metadata !DIExpression()), !dbg !787
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !789, metadata !DIExpression()), !dbg !793
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !796, metadata !DIExpression()), !dbg !799
  store ptr %ptr, ptr %data, align 8, !dbg !801
  %_27 = load ptr, ptr %data, align 8, !dbg !802, !noundef !23
  store ptr %_27, ptr %data.dbg.spill, align 8, !dbg !802
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !577, metadata !DIExpression()), !dbg !803
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !804, metadata !DIExpression()), !dbg !807
  store ptr %_27, ptr %data_address.dbg.spill, align 8, !dbg !809
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill, metadata !587, metadata !DIExpression()), !dbg !810
  store ptr %_27, ptr %_30, align 8, !dbg !811
  %5 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 1, !dbg !811
  store i64 0, ptr %5, align 8, !dbg !811
  %6 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 0, !dbg !812
  %7 = load ptr, ptr %6, align 8, !dbg !812, !noundef !23
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 1, !dbg !812
  %9 = load i64, ptr %8, align 8, !dbg !812, !noundef !23
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 0, !dbg !812
  store ptr %7, ptr %10, align 8, !dbg !812
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 1, !dbg !812
  store i64 %9, ptr %11, align 8, !dbg !812
  %12 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 0, !dbg !812
  %ptr.0 = load ptr, ptr %12, align 8, !dbg !812, !noundef !23
  %13 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 1, !dbg !812
  %ptr.1 = load i64, ptr %13, align 8, !dbg !812, !noundef !23
  %14 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill9, i32 0, i32 0, !dbg !812
  store ptr %ptr.0, ptr %14, align 8, !dbg !812
  %15 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill9, i32 0, i32 1, !dbg !812
  store i64 %ptr.1, ptr %15, align 8, !dbg !812
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !813, metadata !DIExpression()), !dbg !819
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !821, metadata !DIExpression()), !dbg !827
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !830, metadata !DIExpression()), !dbg !835
  %16 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 0, !dbg !837
  store ptr %ptr.0, ptr %16, align 8, !dbg !837
  %17 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 1, !dbg !837
  store i64 %ptr.1, ptr %17, align 8, !dbg !837
  %18 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 0, !dbg !838
  %19 = load ptr, ptr %18, align 8, !dbg !838, !nonnull !23, !noundef !23
  %20 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 1, !dbg !838
  %21 = load i64, ptr %20, align 8, !dbg !838, !noundef !23
  %22 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !838
  store ptr %19, ptr %22, align 8, !dbg !838
  %23 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !838
  store i64 %21, ptr %23, align 8, !dbg !838
  br label %bb10, !dbg !839

bb1:                                              ; preds = %start
  br i1 %zeroed, label %bb3, label %bb4, !dbg !840

bb10:                                             ; preds = %bb9, %bb7, %bb2
  %24 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !841
  %25 = load ptr, ptr %24, align 8, !dbg !841, !noundef !23
  %26 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !841
  %27 = load i64, ptr %26, align 8, !dbg !841
  %28 = insertvalue { ptr, i64 } poison, ptr %25, 0, !dbg !841
  %29 = insertvalue { ptr, i64 } %28, i64 %27, 1, !dbg !841
  ret { ptr, i64 } %29, !dbg !841

bb4:                                              ; preds = %bb1
  store i64 %layout.1, ptr %layout.dbg.spill10, align 8, !dbg !842
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill10, metadata !601, metadata !DIExpression()), !dbg !843
  store ptr %layout.dbg.spill10, ptr %self.ref0.dbg.spill11, align 8, !dbg !842
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill11, metadata !844, metadata !DIExpression()), !dbg !847
  store ptr %layout.dbg.spill10, ptr %self.ref0.dbg.spill12, align 8, !dbg !842
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill12, metadata !849, metadata !DIExpression()), !dbg !852
  store i64 %layout.0, ptr %layout.dbg.spill13, align 8, !dbg !842
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill13, metadata !601, metadata !DIExpression()), !dbg !843
  store ptr %layout.dbg.spill13, ptr %self.ref0.dbg.spill14, align 8, !dbg !842
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill14, metadata !844, metadata !DIExpression()), !dbg !847
  store ptr %layout.dbg.spill13, ptr %self.ref0.dbg.spill15, align 8, !dbg !842
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill15, metadata !849, metadata !DIExpression()), !dbg !852
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill13, metadata !854, metadata !DIExpression()), !dbg !857
  %30 = load volatile i8, ptr @__rust_no_alloc_shim_is_unstable, align 1, !dbg !859
  store i8 %30, ptr %0, align 1, !dbg !859
  %_40 = load i8, ptr %0, align 1, !dbg !859, !noundef !23
  store i64 %layout.0, ptr %_44, align 8, !dbg !860
  %_45 = load i64, ptr %_44, align 8, !dbg !860, !range !462, !noundef !23
  %_46 = icmp uge i64 %_45, 1, !dbg !860
  %_47 = icmp ule i64 %_45, -9223372036854775808, !dbg !860
  %_48 = and i1 %_46, %_47, !dbg !860
  call void @llvm.assume(i1 %_48), !dbg !860
  %31 = call ptr @__rust_alloc(i64 %layout.1, i64 %_45) #15, !dbg !861
  store ptr %31, ptr %raw_ptr, align 8, !dbg !861
  br label %bb5, !dbg !862

bb3:                                              ; preds = %bb1
  store i64 %layout.1, ptr %layout.dbg.spill16, align 8, !dbg !863
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill16, metadata !864, metadata !DIExpression()), !dbg !867
  store ptr %layout.dbg.spill16, ptr %self.ref0.dbg.spill17, align 8, !dbg !863
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill17, metadata !869, metadata !DIExpression()), !dbg !872
  store ptr %layout.dbg.spill16, ptr %self.ref0.dbg.spill18, align 8, !dbg !863
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill18, metadata !874, metadata !DIExpression()), !dbg !877
  store i64 %layout.0, ptr %layout.dbg.spill19, align 8, !dbg !863
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill19, metadata !864, metadata !DIExpression()), !dbg !867
  store ptr %layout.dbg.spill19, ptr %self.ref0.dbg.spill20, align 8, !dbg !863
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill20, metadata !869, metadata !DIExpression()), !dbg !872
  store ptr %layout.dbg.spill19, ptr %self.ref0.dbg.spill21, align 8, !dbg !863
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill21, metadata !874, metadata !DIExpression()), !dbg !877
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill19, metadata !879, metadata !DIExpression()), !dbg !882
  store i64 %layout.0, ptr %_35, align 8, !dbg !884
  %_36 = load i64, ptr %_35, align 8, !dbg !884, !range !462, !noundef !23
  %_37 = icmp uge i64 %_36, 1, !dbg !884
  %_38 = icmp ule i64 %_36, -9223372036854775808, !dbg !884
  %_39 = and i1 %_37, %_38, !dbg !884
  call void @llvm.assume(i1 %_39), !dbg !884
  %32 = call ptr @__rust_alloc_zeroed(i64 %layout.1, i64 %_36) #15, !dbg !885
  store ptr %32, ptr %raw_ptr, align 8, !dbg !885
  br label %bb5, !dbg !862

bb5:                                              ; preds = %bb3, %bb4
  %ptr22 = load ptr, ptr %raw_ptr, align 8, !dbg !886, !noundef !23
  store ptr %ptr22, ptr %ptr.dbg.spill23, align 8, !dbg !886
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !887, metadata !DIExpression()), !dbg !893
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !894, metadata !DIExpression()), !dbg !897
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !899, metadata !DIExpression()), !dbg !902
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !904, metadata !DIExpression()), !dbg !907
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !909, metadata !DIExpression()), !dbg !912
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !914, metadata !DIExpression()), !dbg !917
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !919, metadata !DIExpression()), !dbg !923
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !926, metadata !DIExpression()), !dbg !929
  %_52 = ptrtoint ptr %ptr22 to i64, !dbg !931
  %_50 = icmp eq i64 %_52, 0, !dbg !932
  %_49 = xor i1 %_50, true, !dbg !933
  br i1 %_49, label %bb14, label %bb15, !dbg !933

bb15:                                             ; preds = %bb5
  store ptr null, ptr %self7, align 8, !dbg !934
  br label %bb16, !dbg !935

bb14:                                             ; preds = %bb5
  store ptr %ptr22, ptr %_51, align 8, !dbg !936
  %33 = load ptr, ptr %_51, align 8, !dbg !937, !nonnull !23, !noundef !23
  store ptr %33, ptr %self7, align 8, !dbg !937
  br label %bb16, !dbg !935

bb16:                                             ; preds = %bb14, %bb15
  %34 = load ptr, ptr %self7, align 8, !dbg !938, !noundef !23
  %35 = ptrtoint ptr %34 to i64, !dbg !938
  %36 = icmp eq i64 %35, 0, !dbg !938
  %_56 = select i1 %36, i64 0, i64 1, !dbg !938
  %37 = icmp eq i64 %_56, 0, !dbg !939
  br i1 %37, label %bb17, label %bb18, !dbg !939

bb17:                                             ; preds = %bb16
  store ptr null, ptr %self6, align 8, !dbg !940
  br label %bb19, !dbg !941

bb18:                                             ; preds = %bb16
  %v = load ptr, ptr %self7, align 8, !dbg !942, !nonnull !23, !noundef !23
  store ptr %v, ptr %v.dbg.spill, align 8, !dbg !942
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill, metadata !639, metadata !DIExpression()), !dbg !943
  store ptr %v, ptr %self6, align 8, !dbg !944
  br label %bb19, !dbg !945

bb19:                                             ; preds = %bb18, %bb17
  %38 = load ptr, ptr %self6, align 8, !dbg !946, !noundef !23
  %39 = ptrtoint ptr %38 to i64, !dbg !946
  %40 = icmp eq i64 %39, 0, !dbg !946
  %_58 = select i1 %40, i64 1, i64 0, !dbg !946
  %41 = icmp eq i64 %_58, 0, !dbg !947
  br i1 %41, label %bb21, label %bb20, !dbg !947

bb21:                                             ; preds = %bb19
  %v24 = load ptr, ptr %self6, align 8, !dbg !948, !nonnull !23, !noundef !23
  store ptr %v24, ptr %v.dbg.spill25, align 8, !dbg !948
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill25, metadata !669, metadata !DIExpression()), !dbg !949
  store ptr %v24, ptr %_8, align 8, !dbg !950
  br label %bb6, !dbg !951

bb20:                                             ; preds = %bb19
  store ptr null, ptr %_8, align 8, !dbg !952
  br label %bb6, !dbg !953

bb6:                                              ; preds = %bb20, %bb21
  %42 = load ptr, ptr %_8, align 8, !dbg !672, !noundef !23
  %43 = ptrtoint ptr %42 to i64, !dbg !672
  %44 = icmp eq i64 %43, 0, !dbg !672
  %_12 = select i1 %44, i64 1, i64 0, !dbg !672
  %45 = icmp eq i64 %_12, 0, !dbg !672
  br i1 %45, label %bb7, label %bb9, !dbg !672

bb7:                                              ; preds = %bb6
  %ptr26 = load ptr, ptr %_8, align 8, !dbg !672, !nonnull !23, !noundef !23
  store ptr %ptr26, ptr %ptr.dbg.spill27, align 8, !dbg !672
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !538, metadata !DIExpression()), !dbg !954
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !560, metadata !DIExpression()), !dbg !955
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !750, metadata !DIExpression()), !dbg !956
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !957, metadata !DIExpression()), !dbg !960
  store ptr %ptr26, ptr %data.dbg.spill28, align 8, !dbg !962
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill28, metadata !756, metadata !DIExpression()), !dbg !963
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill28, metadata !964, metadata !DIExpression()), !dbg !967
  store ptr %ptr26, ptr %data_address.dbg.spill29, align 8, !dbg !969
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill29, metadata !762, metadata !DIExpression()), !dbg !970
  store ptr %ptr26, ptr %_65, align 8, !dbg !971
  %46 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 1, !dbg !971
  store i64 %layout.1, ptr %46, align 8, !dbg !971
  %47 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 0, !dbg !972
  %48 = load ptr, ptr %47, align 8, !dbg !972, !noundef !23
  %49 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 1, !dbg !972
  %50 = load i64, ptr %49, align 8, !dbg !972, !noundef !23
  %51 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 0, !dbg !972
  store ptr %48, ptr %51, align 8, !dbg !972
  %52 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 1, !dbg !972
  store i64 %50, ptr %52, align 8, !dbg !972
  %53 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 0, !dbg !972
  %ptr.030 = load ptr, ptr %53, align 8, !dbg !972, !noundef !23
  %54 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 1, !dbg !972
  %ptr.131 = load i64, ptr %54, align 8, !dbg !972, !noundef !23
  %55 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill32, i32 0, i32 0, !dbg !972
  store ptr %ptr.030, ptr %55, align 8, !dbg !972
  %56 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill32, i32 0, i32 1, !dbg !972
  store i64 %ptr.131, ptr %56, align 8, !dbg !972
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !973, metadata !DIExpression()), !dbg !976
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !978, metadata !DIExpression()), !dbg !982
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !985, metadata !DIExpression()), !dbg !988
  %57 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !990
  store ptr %ptr.030, ptr %57, align 8, !dbg !990
  %58 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !990
  store i64 %ptr.131, ptr %58, align 8, !dbg !990
  %59 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !991
  %60 = load ptr, ptr %59, align 8, !dbg !991, !nonnull !23, !noundef !23
  %61 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !991
  %62 = load i64, ptr %61, align 8, !dbg !991, !noundef !23
  %63 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !991
  store ptr %60, ptr %63, align 8, !dbg !991
  %64 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !991
  store i64 %62, ptr %64, align 8, !dbg !991
  br label %bb10, !dbg !992

bb9:                                              ; preds = %bb6
  store ptr null, ptr %_0, align 8, !dbg !993
  br label %bb10, !dbg !841

bb8:                                              ; No predecessors!
  unreachable, !dbg !672
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal align 1 ptr @"_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17ha320c87f93ad27c4E"(ptr %raw) unnamed_addr #2 !dbg !994 {
start:
  %raw.dbg.spill = alloca ptr, align 8
  %_3 = alloca ptr, align 8
  %_2 = alloca ptr, align 8
  %_0 = alloca ptr, align 8
  %alloc.dbg.spill = alloca %"alloc::alloc::Global", align 1
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !1005, metadata !DIExpression()), !dbg !1014
  store ptr %raw, ptr %raw.dbg.spill, align 8, !dbg !1014
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !1002, metadata !DIExpression()), !dbg !1016
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !1011, metadata !DIExpression()), !dbg !1017
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !1018, metadata !DIExpression()), !dbg !1036
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !1038, metadata !DIExpression()), !dbg !1044
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !1046, metadata !DIExpression()), !dbg !1052
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !1055, metadata !DIExpression()), !dbg !1060
  store ptr %raw, ptr %_3, align 8, !dbg !1062
  %0 = load ptr, ptr %_3, align 8, !dbg !1063, !nonnull !23, !noundef !23
  store ptr %0, ptr %_2, align 8, !dbg !1063
  %1 = load ptr, ptr %_2, align 8, !dbg !1064, !nonnull !23, !noundef !23
  store ptr %1, ptr %_0, align 8, !dbg !1064
  %2 = load ptr, ptr %_0, align 8, !dbg !1065, !nonnull !23, !align !1066, !noundef !23
  ret ptr %2, !dbg !1065
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @"_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17hbb09889f8ccebcc9E"(ptr align 1 %b) unnamed_addr #2 !dbg !1067 {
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
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1071, metadata !DIExpression()), !dbg !1072
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1073, metadata !DIExpression()), !dbg !1085
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1087, metadata !DIExpression()), !dbg !1098
  store ptr %b.dbg.spill, ptr %src.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %src.ref0.dbg.spill, metadata !1100, metadata !DIExpression()), !dbg !1109
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1111, metadata !DIExpression()), !dbg !1117
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1119, metadata !DIExpression()), !dbg !1130
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !1084, metadata !DIExpression()), !dbg !1132
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !1096, metadata !DIExpression()), !dbg !1133
  store ptr %self, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1134, metadata !DIExpression()), !dbg !1143
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1144, metadata !DIExpression()), !dbg !1150
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1082, metadata !DIExpression()), !dbg !1152
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1153, metadata !DIExpression()), !dbg !1159
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1168, metadata !DIExpression()), !dbg !1171
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1173, metadata !DIExpression()), !dbg !1179
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !1082, metadata !DIExpression()), !dbg !1152
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !1168, metadata !DIExpression()), !dbg !1171
  store ptr %b, ptr %self, align 8, !dbg !1181
  %self1 = load ptr, ptr %self, align 8, !dbg !1131, !nonnull !23, !noundef !23
  store ptr %self1, ptr %self.dbg.spill2, align 8, !dbg !1131
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1144, metadata !DIExpression()), !dbg !1150
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1182, metadata !DIExpression()), !dbg !1185
  store ptr %self1, ptr %reference.dbg.spill, align 8, !dbg !1187
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !1166, metadata !DIExpression()), !dbg !1188
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !1189, metadata !DIExpression()), !dbg !1195
  store ptr %self1, ptr %leaked, align 8, !dbg !1197
  %_13 = load ptr, ptr %leaked, align 8, !dbg !1198, !noundef !23
  store ptr %_13, ptr %_2, align 8, !dbg !1199
  %_0 = load ptr, ptr %_2, align 8, !dbg !1086, !noundef !23
  ret ptr %_0, !dbg !1200
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h0db473d0562383b3E"(ptr align 1 %self, ptr %ptr, i64 %layout.0, i64 %layout.1) unnamed_addr #2 !dbg !1201 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1205, metadata !DIExpression()), !dbg !1208
  store ptr %ptr, ptr %ptr.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1206, metadata !DIExpression()), !dbg !1209
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1210, metadata !DIExpression()), !dbg !1213
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0
  store i64 %layout.0, ptr %0, align 8
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1
  store i64 %layout.1, ptr %1, align 8
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !1207, metadata !DIExpression()), !dbg !1215
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1216, metadata !DIExpression()), !dbg !1219
  %2 = icmp eq i64 %layout.1, 0, !dbg !1221
  br i1 %2, label %bb2, label %bb1, !dbg !1221

bb2:                                              ; preds = %start
  br label %bb3, !dbg !1222

bb1:                                              ; preds = %start
  store ptr %ptr, ptr %ptr.dbg.spill1, align 8, !dbg !1223
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill1, metadata !1224, metadata !DIExpression()), !dbg !1230
  store i64 %layout.1, ptr %layout.dbg.spill2, align 8, !dbg !1232
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill2, metadata !1229, metadata !DIExpression()), !dbg !1233
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill3, align 8, !dbg !1232
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill3, metadata !1234, metadata !DIExpression()), !dbg !1237
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill4, align 8, !dbg !1232
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill4, metadata !1239, metadata !DIExpression()), !dbg !1242
  store i64 %layout.0, ptr %layout.dbg.spill5, align 8, !dbg !1232
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !1229, metadata !DIExpression()), !dbg !1233
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill6, align 8, !dbg !1232
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill6, metadata !1234, metadata !DIExpression()), !dbg !1237
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill7, align 8, !dbg !1232
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill7, metadata !1239, metadata !DIExpression()), !dbg !1242
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !1244, metadata !DIExpression()), !dbg !1247
  store i64 %layout.0, ptr %_8, align 8, !dbg !1249
  %_9 = load i64, ptr %_8, align 8, !dbg !1249, !range !462, !noundef !23
  %_10 = icmp uge i64 %_9, 1, !dbg !1249
  %_11 = icmp ule i64 %_9, -9223372036854775808, !dbg !1249
  %_12 = and i1 %_10, %_11, !dbg !1249
  call void @llvm.assume(i1 %_12), !dbg !1249
  call void @__rust_dealloc(ptr %ptr, i64 %layout.1, i64 %_9) #15, !dbg !1250
  br label %bb3, !dbg !1222

bb3:                                              ; preds = %bb1, %bb2
  ret void, !dbg !1251
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h4bf56f552e32bb63E"(ptr align 8 %self) unnamed_addr #2 !dbg !1252 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1258, metadata !DIExpression()), !dbg !1263
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !1261, metadata !DIExpression()), !dbg !1264
  store ptr %layout, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1265, metadata !DIExpression()), !dbg !1268
  call void @llvm.dbg.declare(metadata ptr %self1, metadata !1270, metadata !DIExpression()), !dbg !1273
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1289, metadata !DIExpression()), !dbg !1295
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1297, metadata !DIExpression()), !dbg !1303
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1305, metadata !DIExpression()), !dbg !1308
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1297, metadata !DIExpression()), !dbg !1303
  call void @llvm.dbg.declare(metadata ptr %unique.dbg.spill, metadata !1289, metadata !DIExpression()), !dbg !1295
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1259, metadata !DIExpression()), !dbg !1310
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1311, metadata !DIExpression()), !dbg !1314
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1287, metadata !DIExpression()), !dbg !1316
  %ptr = load ptr, ptr %self, align 8, !dbg !1317, !nonnull !23, !noundef !23
  store ptr %ptr, ptr %ptr.dbg.spill3, align 8, !dbg !1317
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1259, metadata !DIExpression()), !dbg !1310
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1311, metadata !DIExpression()), !dbg !1314
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1318, metadata !DIExpression()), !dbg !1321
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1287, metadata !DIExpression()), !dbg !1316
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1323, metadata !DIExpression()), !dbg !1329
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1331, metadata !DIExpression()), !dbg !1334
  store ptr %ptr, ptr %t.dbg.spill, align 8, !dbg !1336
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1337, metadata !DIExpression()), !dbg !1346
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1348, metadata !DIExpression()), !dbg !1353
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1355, metadata !DIExpression()), !dbg !1358
  store i64 8, ptr %1, align 8, !dbg !1360
  %_10 = load i64, ptr %1, align 8, !dbg !1360, !noundef !23
  store i64 1, ptr %0, align 8, !dbg !1361
  %_11 = load i64, ptr %0, align 8, !dbg !1361, !noundef !23
  store i64 %_10, ptr %size.dbg.spill, align 8, !dbg !1362
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1343, metadata !DIExpression()), !dbg !1363
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1364, metadata !DIExpression()), !dbg !1368
  store i64 %_11, ptr %align.dbg.spill, align 8, !dbg !1362
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1345, metadata !DIExpression()), !dbg !1370
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1367, metadata !DIExpression()), !dbg !1371
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1372, metadata !DIExpression()), !dbg !1375
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1377, metadata !DIExpression()), !dbg !1381
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1384, metadata !DIExpression()), !dbg !1388
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1390, metadata !DIExpression()), !dbg !1394
  %2 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1396
  store i64 %_10, ptr %2, align 8, !dbg !1396
  store i64 %_11, ptr %layout, align 8, !dbg !1396
  %3 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1397
  %_5 = load i64, ptr %3, align 8, !dbg !1397, !noundef !23
  %4 = icmp eq i64 %_5, 0, !dbg !1398
  br i1 %4, label %bb3, label %bb1, !dbg !1398

bb3:                                              ; preds = %start
  br label %bb4, !dbg !1399

bb1:                                              ; preds = %start
  store ptr %ptr, ptr %ptr.dbg.spill4, align 8, !dbg !1400
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1401, metadata !DIExpression()), !dbg !1404
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1406, metadata !DIExpression()), !dbg !1410
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1413, metadata !DIExpression()), !dbg !1416
  store ptr %ptr, ptr %self1, align 8, !dbg !1418
  %_22 = load ptr, ptr %self1, align 8, !dbg !1419, !noundef !23
  store ptr %_22, ptr %ptr.dbg.spill5, align 8, !dbg !1419
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1420, metadata !DIExpression()), !dbg !1426
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1428, metadata !DIExpression()), !dbg !1431
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1433, metadata !DIExpression()), !dbg !1437
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1440, metadata !DIExpression()), !dbg !1443
  store ptr %_22, ptr %unique, align 8, !dbg !1445
  %_27 = load ptr, ptr %unique, align 8, !dbg !1446, !noundef !23
  store ptr %_27, ptr %ptr.dbg.spill6, align 8, !dbg !1446
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1447, metadata !DIExpression()), !dbg !1450
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1452, metadata !DIExpression()), !dbg !1456
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1459, metadata !DIExpression()), !dbg !1462
  store ptr %_27, ptr %_8, align 8, !dbg !1464
  %5 = load ptr, ptr %_8, align 8, !dbg !1465, !nonnull !23, !noundef !23
  %6 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !1465
  %7 = load i64, ptr %6, align 8, !dbg !1465, !range !462, !noundef !23
  %8 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1465
  %9 = load i64, ptr %8, align 8, !dbg !1465, !noundef !23
  call void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h0db473d0562383b3E"(ptr align 1 %self, ptr %5, i64 %7, i64 %9), !dbg !1465
  br label %bb4, !dbg !1399

bb4:                                              ; preds = %bb1, %bb3
  ret void, !dbg !1466
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN35b56_strchr_return_derived_alias_uaf4main17hc2faa606465da79bE() unnamed_addr #1 personality ptr @rust_eh_personality !dbg !1467 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %1 = alloca i64, align 8
  %x.i = alloca [8 x i8], align 1
  %self.dbg.spill.i = alloca ptr, align 8
  %returned.dbg.spill = alloca ptr, align 8
  %base.dbg.spill = alloca ptr, align 8
  %_3 = alloca [8 x i8], align 1
  %2 = getelementptr inbounds [8 x i8], ptr %_3, i64 0, i64 0, !dbg !1475
  store i8 65, ptr %2, align 1, !dbg !1475
  %3 = getelementptr inbounds [8 x i8], ptr %_3, i64 0, i64 1, !dbg !1475
  store i8 66, ptr %3, align 1, !dbg !1475
  %4 = getelementptr inbounds [8 x i8], ptr %_3, i64 0, i64 2, !dbg !1475
  store i8 67, ptr %4, align 1, !dbg !1475
  %5 = getelementptr inbounds [8 x i8], ptr %_3, i64 0, i64 3, !dbg !1475
  store i8 0, ptr %5, align 1, !dbg !1475
  %6 = getelementptr inbounds [8 x i8], ptr %_3, i64 0, i64 4, !dbg !1475
  store i8 1, ptr %6, align 1, !dbg !1475
  %7 = getelementptr inbounds [8 x i8], ptr %_3, i64 0, i64 5, !dbg !1475
  store i8 2, ptr %7, align 1, !dbg !1475
  %8 = getelementptr inbounds [8 x i8], ptr %_3, i64 0, i64 6, !dbg !1475
  store i8 3, ptr %8, align 1, !dbg !1475
  %9 = getelementptr inbounds [8 x i8], ptr %_3, i64 0, i64 7, !dbg !1475
  store i8 4, ptr %9, align 1, !dbg !1475
  %10 = load i64, ptr %_3, align 1, !dbg !1476
  store i64 %10, ptr %1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %x.i, ptr align 8 %1, i64 8, i1 false)
  call void @llvm.dbg.declare(metadata ptr %x.i, metadata !1477, metadata !DIExpression()), !dbg !1483
  %_4.i = invoke ptr @_ZN5alloc5alloc15exchange_malloc17h2a9e30c2c1b8ecefE(i64 8, i64 1)
          to label %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h75060b3db9984053E.exit" unwind label %cleanup.i, !dbg !1485

cleanup.i:                                        ; preds = %start
  %11 = landingpad { ptr, i32 }
          cleanup
  %12 = extractvalue { ptr, i32 } %11, 0
  %13 = extractvalue { ptr, i32 } %11, 1
  store ptr %12, ptr %0, align 8
  %14 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1
  store i32 %13, ptr %14, align 8
  %15 = load ptr, ptr %0, align 8, !dbg !1486, !noundef !23
  %16 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !1486
  %17 = load i32, ptr %16, align 8, !dbg !1486, !noundef !23
  %18 = insertvalue { ptr, i32 } poison, ptr %15, 0, !dbg !1486
  %19 = insertvalue { ptr, i32 } %18, i32 %17, 1, !dbg !1486
  resume { ptr, i32 } %19, !dbg !1486

"_ZN5alloc5boxed12Box$LT$T$GT$3new17h75060b3db9984053E.exit": ; preds = %start
  %20 = load <8 x i8>, ptr %x.i, align 1, !dbg !1487
  store <8 x i8> %20, ptr %_4.i, align 1, !dbg !1487
  %base = call ptr @"_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17hbb09889f8ccebcc9E"(ptr align 1 %_4.i), !dbg !1488
  store ptr %base, ptr %base.dbg.spill, align 8, !dbg !1488
  call void @llvm.dbg.declare(metadata ptr %base.dbg.spill, metadata !1471, metadata !DIExpression()), !dbg !1489
  store ptr %base, ptr %self.dbg.spill.i, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill.i, metadata !1490, metadata !DIExpression()), !dbg !1497
  %returned = call ptr @strchr(ptr %base, i32 66), !dbg !1499
  store ptr %returned, ptr %returned.dbg.spill, align 8, !dbg !1499
  call void @llvm.dbg.declare(metadata ptr %returned.dbg.spill, metadata !1473, metadata !DIExpression()), !dbg !1500
  %_10 = call zeroext i1 @"_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hb2dfb40c399f83a0E"(ptr %returned), !dbg !1501
  %_9 = xor i1 %_10, true, !dbg !1502
  br i1 %_9, label %bb6, label %bb9, !dbg !1502

bb9:                                              ; preds = %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h75060b3db9984053E.exit"
  %_20 = call align 1 ptr @"_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17ha320c87f93ad27c4E"(ptr %base), !dbg !1503
  call void @_ZN4core3mem4drop17hf62daf170aeacbd3E(ptr align 1 %_20), !dbg !1504
  br label %bb11, !dbg !1504

bb6:                                              ; preds = %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h75060b3db9984053E.exit"
  %_13 = call align 1 ptr @"_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17ha320c87f93ad27c4E"(ptr %base), !dbg !1505
  call void @_ZN4core3mem4drop17hf62daf170aeacbd3E(ptr align 1 %_13), !dbg !1506
  %_16 = load i8, ptr %returned, align 1, !dbg !1507, !noundef !23
  %_15 = call i8 @_ZN4core4hint9black_box17h41a288f3d72148f3E(i8 %_16), !dbg !1508
  br label %bb11, !dbg !1508

bb11:                                             ; preds = %bb6, %bb9
  ret void, !dbg !1509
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
declare ptr @strchr(ptr, i32) unnamed_addr #1

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #11 {
top:
  %2 = load volatile i8, ptr @__rustc_debug_gdb_scripts_section__, align 1
  %3 = sext i32 %0 to i64
  %4 = call i64 @_ZN3std2rt10lang_start17h9a2e0ed2eba744acE(ptr @_ZN35b56_strchr_return_derived_alias_uaf4main17hc2faa606465da79bE, i64 %3, ptr %1, i8 0)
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
!30 = distinct !DICompileUnit(language: DW_LANG_Rust, file: !31, producer: "clang LLVM (rustc version 1.73.0-nightly (0d95f9132 2023-07-26))", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !32, globals: !103, splitDebugInlining: false)
!31 = !DIFile(filename: "src/main.rs/@/2sseji7u5mifsce0", directory: "/tmp/project")
!32 = !{!33}
!33 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "AlignmentEnum64", scope: !34, file: !2, baseType: !37, size: 64, align: 64, flags: DIFlagEnumClass, elements: !38)
!34 = !DINamespace(name: "alignment", scope: !35)
!35 = !DINamespace(name: "ptr", scope: !36)
!36 = !DINamespace(name: "core", scope: null)
!37 = !DIBasicType(name: "u64", size: 64, encoding: DW_ATE_unsigned)
!38 = !{!39, !40, !41, !42, !43, !44, !45, !46, !47, !48, !49, !50, !51, !52, !53, !54, !55, !56, !57, !58, !59, !60, !61, !62, !63, !64, !65, !66, !67, !68, !69, !70, !71, !72, !73, !74, !75, !76, !77, !78, !79, !80, !81, !82, !83, !84, !85, !86, !87, !88, !89, !90, !91, !92, !93, !94, !95, !96, !97, !98, !99, !100, !101, !102}
!39 = !DIEnumerator(name: "_Align1Shl0", value: 1, isUnsigned: true)
!40 = !DIEnumerator(name: "_Align1Shl1", value: 2, isUnsigned: true)
!41 = !DIEnumerator(name: "_Align1Shl2", value: 4, isUnsigned: true)
!42 = !DIEnumerator(name: "_Align1Shl3", value: 8, isUnsigned: true)
!43 = !DIEnumerator(name: "_Align1Shl4", value: 16, isUnsigned: true)
!44 = !DIEnumerator(name: "_Align1Shl5", value: 32, isUnsigned: true)
!45 = !DIEnumerator(name: "_Align1Shl6", value: 64, isUnsigned: true)
!46 = !DIEnumerator(name: "_Align1Shl7", value: 128, isUnsigned: true)
!47 = !DIEnumerator(name: "_Align1Shl8", value: 256, isUnsigned: true)
!48 = !DIEnumerator(name: "_Align1Shl9", value: 512, isUnsigned: true)
!49 = !DIEnumerator(name: "_Align1Shl10", value: 1024, isUnsigned: true)
!50 = !DIEnumerator(name: "_Align1Shl11", value: 2048, isUnsigned: true)
!51 = !DIEnumerator(name: "_Align1Shl12", value: 4096, isUnsigned: true)
!52 = !DIEnumerator(name: "_Align1Shl13", value: 8192, isUnsigned: true)
!53 = !DIEnumerator(name: "_Align1Shl14", value: 16384, isUnsigned: true)
!54 = !DIEnumerator(name: "_Align1Shl15", value: 32768, isUnsigned: true)
!55 = !DIEnumerator(name: "_Align1Shl16", value: 65536, isUnsigned: true)
!56 = !DIEnumerator(name: "_Align1Shl17", value: 131072, isUnsigned: true)
!57 = !DIEnumerator(name: "_Align1Shl18", value: 262144, isUnsigned: true)
!58 = !DIEnumerator(name: "_Align1Shl19", value: 524288, isUnsigned: true)
!59 = !DIEnumerator(name: "_Align1Shl20", value: 1048576, isUnsigned: true)
!60 = !DIEnumerator(name: "_Align1Shl21", value: 2097152, isUnsigned: true)
!61 = !DIEnumerator(name: "_Align1Shl22", value: 4194304, isUnsigned: true)
!62 = !DIEnumerator(name: "_Align1Shl23", value: 8388608, isUnsigned: true)
!63 = !DIEnumerator(name: "_Align1Shl24", value: 16777216, isUnsigned: true)
!64 = !DIEnumerator(name: "_Align1Shl25", value: 33554432, isUnsigned: true)
!65 = !DIEnumerator(name: "_Align1Shl26", value: 67108864, isUnsigned: true)
!66 = !DIEnumerator(name: "_Align1Shl27", value: 134217728, isUnsigned: true)
!67 = !DIEnumerator(name: "_Align1Shl28", value: 268435456, isUnsigned: true)
!68 = !DIEnumerator(name: "_Align1Shl29", value: 536870912, isUnsigned: true)
!69 = !DIEnumerator(name: "_Align1Shl30", value: 1073741824, isUnsigned: true)
!70 = !DIEnumerator(name: "_Align1Shl31", value: 2147483648, isUnsigned: true)
!71 = !DIEnumerator(name: "_Align1Shl32", value: 4294967296, isUnsigned: true)
!72 = !DIEnumerator(name: "_Align1Shl33", value: 8589934592, isUnsigned: true)
!73 = !DIEnumerator(name: "_Align1Shl34", value: 17179869184, isUnsigned: true)
!74 = !DIEnumerator(name: "_Align1Shl35", value: 34359738368, isUnsigned: true)
!75 = !DIEnumerator(name: "_Align1Shl36", value: 68719476736, isUnsigned: true)
!76 = !DIEnumerator(name: "_Align1Shl37", value: 137438953472, isUnsigned: true)
!77 = !DIEnumerator(name: "_Align1Shl38", value: 274877906944, isUnsigned: true)
!78 = !DIEnumerator(name: "_Align1Shl39", value: 549755813888, isUnsigned: true)
!79 = !DIEnumerator(name: "_Align1Shl40", value: 1099511627776, isUnsigned: true)
!80 = !DIEnumerator(name: "_Align1Shl41", value: 2199023255552, isUnsigned: true)
!81 = !DIEnumerator(name: "_Align1Shl42", value: 4398046511104, isUnsigned: true)
!82 = !DIEnumerator(name: "_Align1Shl43", value: 8796093022208, isUnsigned: true)
!83 = !DIEnumerator(name: "_Align1Shl44", value: 17592186044416, isUnsigned: true)
!84 = !DIEnumerator(name: "_Align1Shl45", value: 35184372088832, isUnsigned: true)
!85 = !DIEnumerator(name: "_Align1Shl46", value: 70368744177664, isUnsigned: true)
!86 = !DIEnumerator(name: "_Align1Shl47", value: 140737488355328, isUnsigned: true)
!87 = !DIEnumerator(name: "_Align1Shl48", value: 281474976710656, isUnsigned: true)
!88 = !DIEnumerator(name: "_Align1Shl49", value: 562949953421312, isUnsigned: true)
!89 = !DIEnumerator(name: "_Align1Shl50", value: 1125899906842624, isUnsigned: true)
!90 = !DIEnumerator(name: "_Align1Shl51", value: 2251799813685248, isUnsigned: true)
!91 = !DIEnumerator(name: "_Align1Shl52", value: 4503599627370496, isUnsigned: true)
!92 = !DIEnumerator(name: "_Align1Shl53", value: 9007199254740992, isUnsigned: true)
!93 = !DIEnumerator(name: "_Align1Shl54", value: 18014398509481984, isUnsigned: true)
!94 = !DIEnumerator(name: "_Align1Shl55", value: 36028797018963968, isUnsigned: true)
!95 = !DIEnumerator(name: "_Align1Shl56", value: 72057594037927936, isUnsigned: true)
!96 = !DIEnumerator(name: "_Align1Shl57", value: 144115188075855872, isUnsigned: true)
!97 = !DIEnumerator(name: "_Align1Shl58", value: 288230376151711744, isUnsigned: true)
!98 = !DIEnumerator(name: "_Align1Shl59", value: 576460752303423488, isUnsigned: true)
!99 = !DIEnumerator(name: "_Align1Shl60", value: 1152921504606846976, isUnsigned: true)
!100 = !DIEnumerator(name: "_Align1Shl61", value: 2305843009213693952, isUnsigned: true)
!101 = !DIEnumerator(name: "_Align1Shl62", value: 4611686018427387904, isUnsigned: true)
!102 = !DIEnumerator(name: "_Align1Shl63", value: 9223372036854775808, isUnsigned: true)
!103 = !{!0}
!104 = distinct !DISubprogram(name: "__rust_begin_short_backtrace<fn(), ()>", linkageName: "_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h32f3491b63cb2eabE", scope: !106, file: !105, line: 131, type: !108, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !114, retainedNodes: !110)
!105 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys_common/backtrace.rs", directory: "", checksumkind: CSK_MD5, checksum: "0553836ccb1e2c5bcd0b50f9a33399f2")
!106 = !DINamespace(name: "backtrace", scope: !107)
!107 = !DINamespace(name: "sys_common", scope: !17)
!108 = !DISubroutineType(types: !109)
!109 = !{null, !20}
!110 = !{!111, !112}
!111 = !DILocalVariable(name: "f", arg: 1, scope: !104, file: !105, line: 131, type: !20)
!112 = !DILocalVariable(name: "result", scope: !113, file: !105, line: 135, type: !7, align: 1)
!113 = distinct !DILexicalBlock(scope: !104, file: !105, line: 135, column: 5)
!114 = !{!115, !116}
!115 = !DITemplateTypeParameter(name: "F", type: !20)
!116 = !DITemplateTypeParameter(name: "T", type: !7)
!117 = !DILocalVariable(name: "dummy", scope: !118, file: !119, line: 292, type: !7, align: 1)
!118 = distinct !DISubprogram(name: "black_box<()>", linkageName: "_ZN4core4hint9black_box17h9cf69ace4e3eaeebE", scope: !120, file: !119, line: 292, type: !121, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !124, retainedNodes: !123)
!119 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/hint.rs", directory: "", checksumkind: CSK_MD5, checksum: "abfb30215b829e2044a72c49db9551bc")
!120 = !DINamespace(name: "hint", scope: !36)
!121 = !DISubroutineType(types: !122)
!122 = !{null, !7}
!123 = !{!117}
!124 = !{!116}
!125 = !DILocation(line: 292, column: 27, scope: !118, inlinedAt: !126)
!126 = !DILocation(line: 138, column: 5, scope: !113)
!127 = !DILocation(line: 131, column: 43, scope: !104)
!128 = !DILocation(line: 135, column: 9, scope: !113)
!129 = !DILocation(line: 135, column: 18, scope: !104)
!130 = !DILocation(line: 293, column: 5, scope: !118, inlinedAt: !126)
!131 = !{i32 311564}
!132 = !DILocation(line: 141, column: 2, scope: !104)
!133 = distinct !DISubprogram(name: "lang_start<()>", linkageName: "_ZN3std2rt10lang_start17h9a2e0ed2eba744acE", scope: !16, file: !134, line: 159, type: !135, scopeLine: 159, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !124, retainedNodes: !141)
!134 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/rt.rs", directory: "", checksumkind: CSK_MD5, checksum: "cc84fb732e98226bd431c2a38372d049")
!135 = !DISubroutineType(types: !136)
!136 = !{!137, !20, !137, !138, !140}
!137 = !DIBasicType(name: "isize", size: 64, encoding: DW_ATE_signed)
!138 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const *const u8", baseType: !139, size: 64, align: 64, dwarfAddressSpace: 0)
!139 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const u8", baseType: !140, size: 64, align: 64, dwarfAddressSpace: 0)
!140 = !DIBasicType(name: "u8", size: 8, encoding: DW_ATE_unsigned)
!141 = !{!142, !143, !144, !145, !146}
!142 = !DILocalVariable(name: "main", arg: 1, scope: !133, file: !134, line: 160, type: !20)
!143 = !DILocalVariable(name: "argc", arg: 2, scope: !133, file: !134, line: 161, type: !137)
!144 = !DILocalVariable(name: "argv", arg: 3, scope: !133, file: !134, line: 162, type: !138)
!145 = !DILocalVariable(name: "sigpipe", arg: 4, scope: !133, file: !134, line: 163, type: !140)
!146 = !DILocalVariable(name: "v", scope: !147, file: !134, line: 165, type: !137, align: 8)
!147 = distinct !DILexicalBlock(scope: !133, file: !134, line: 165, column: 5)
!148 = !DILocation(line: 160, column: 5, scope: !133)
!149 = !DILocation(line: 161, column: 5, scope: !133)
!150 = !DILocation(line: 162, column: 5, scope: !133)
!151 = !DILocation(line: 163, column: 5, scope: !133)
!152 = !DILocation(line: 166, column: 10, scope: !133)
!153 = !DILocation(line: 165, column: 17, scope: !133)
!154 = !DILocation(line: 165, column: 12, scope: !133)
!155 = !DILocation(line: 165, column: 12, scope: !147)
!156 = !DILocation(line: 172, column: 2, scope: !133)
!157 = distinct !DISubprogram(name: "{closure#0}<()>", linkageName: "_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hfbc2859c0bb49d31E", scope: !15, file: !134, line: 166, type: !158, scopeLine: 166, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !124, retainedNodes: !162)
!158 = !DISubroutineType(types: !159)
!159 = !{!160, !161}
!160 = !DIBasicType(name: "i32", size: 32, encoding: DW_ATE_signed)
!161 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::rt::lang_start::{closure_env#0}<()>", baseType: !14, size: 64, align: 64, dwarfAddressSpace: 0)
!162 = !{!163}
!163 = !DILocalVariable(name: "main", scope: !157, file: !134, line: 160, type: !20, align: 8)
!164 = !DILocation(line: 160, column: 5, scope: !157)
!165 = !DILocation(line: 166, column: 77, scope: !157)
!166 = !DILocation(line: 166, column: 18, scope: !157)
!167 = !DILocalVariable(name: "self", arg: 1, scope: !168, file: !169, line: 1888, type: !170)
!168 = distinct !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217h803534fc63f5e9f4E", scope: !170, file: !169, line: 1888, type: !181, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !183, retainedNodes: !184)
!169 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/process.rs", directory: "", checksumkind: CSK_MD5, checksum: "a3ab41e1c7072c6722e8fac9d4b59562")
!170 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ExitCode", scope: !171, file: !2, size: 8, align: 8, elements: !172, templateParams: !23, identifier: "8536e64df2e8277ae58e7b5ed6b0a094")
!171 = !DINamespace(name: "process", scope: !17)
!172 = !{!173}
!173 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !170, file: !2, baseType: !174, size: 8, align: 8)
!174 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ExitCode", scope: !175, file: !2, size: 8, align: 8, elements: !179, templateParams: !23, identifier: "66c6440b7a4854b9e0d43b251526d08f")
!175 = !DINamespace(name: "process_common", scope: !176)
!176 = !DINamespace(name: "process", scope: !177)
!177 = !DINamespace(name: "unix", scope: !178)
!178 = !DINamespace(name: "sys", scope: !17)
!179 = !{!180}
!180 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !174, file: !2, baseType: !140, size: 8, align: 8)
!181 = !DISubroutineType(types: !182)
!182 = !{!160, !170}
!183 = !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217h803534fc63f5e9f4E", scope: !170, file: !169, line: 1888, type: !181, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!184 = !{!167}
!185 = !DILocation(line: 1888, column: 19, scope: !168, inlinedAt: !186)
!186 = !DILocation(line: 166, column: 92, scope: !157)
!187 = !DILocalVariable(name: "self", scope: !188, file: !189, line: 593, type: !195, align: 8)
!188 = distinct !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217h2add128ef36c9084E", scope: !174, file: !189, line: 593, type: !190, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !193, retainedNodes: !194)
!189 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys/unix/process/process_common.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc99ea2d03ef7296b61bb7763bd7a561")
!190 = !DISubroutineType(types: !191)
!191 = !{!160, !192}
!192 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::sys::unix::process::process_common::ExitCode", baseType: !174, size: 64, align: 64, dwarfAddressSpace: 0)
!193 = !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217h2add128ef36c9084E", scope: !174, file: !189, line: 593, type: !190, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!194 = !{!187}
!195 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::sys::unix::process::process_common::ExitCode", baseType: !174, size: 64, align: 64, dwarfAddressSpace: 0)
!196 = !DILocation(line: 593, column: 19, scope: !188, inlinedAt: !197)
!197 = !DILocation(line: 1889, column: 16, scope: !168, inlinedAt: !186)
!198 = !DILocation(line: 594, column: 9, scope: !188, inlinedAt: !197)
!199 = !DILocation(line: 166, column: 100, scope: !157)
!200 = distinct !DISubprogram(name: "drop<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN4core3mem4drop17hf62daf170aeacbd3E", scope: !202, file: !201, line: 987, type: !203, scopeLine: 987, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !211, retainedNodes: !209)
!201 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "649b5410b75659e664abe347c740dcc3")
!202 = !DINamespace(name: "mem", scope: !36)
!203 = !DISubroutineType(types: !204)
!204 = !{null, !205}
!205 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "alloc::boxed::Box<[u8; 8], alloc::alloc::Global>", baseType: !206, size: 64, align: 64, dwarfAddressSpace: 0)
!206 = !DICompositeType(tag: DW_TAG_array_type, baseType: !140, size: 64, align: 8, elements: !207)
!207 = !{!208}
!208 = !DISubrange(count: 8, lowerBound: 0)
!209 = !{!210}
!210 = !DILocalVariable(name: "_x", arg: 1, scope: !200, file: !201, line: 987, type: !205)
!211 = !{!212}
!212 = !DITemplateTypeParameter(name: "T", type: !205)
!213 = !DILocation(line: 987, column: 16, scope: !200)
!214 = !DILocation(line: 987, column: 24, scope: !200)
!215 = !DILocation(line: 987, column: 25, scope: !200)
!216 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h496699afb7d52b86E", scope: !218, file: !217, line: 250, type: !221, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !227, retainedNodes: !224)
!217 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ops/function.rs", directory: "", checksumkind: CSK_MD5, checksum: "cfb73adf0f4bb6df3856d6eaf613e707")
!218 = !DINamespace(name: "FnOnce", scope: !219)
!219 = !DINamespace(name: "function", scope: !220)
!220 = !DINamespace(name: "ops", scope: !36)
!221 = !DISubroutineType(types: !222)
!222 = !{!160, !223}
!223 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::rt::lang_start::{closure_env#0}<()>", baseType: !14, size: 64, align: 64, dwarfAddressSpace: 0)
!224 = !{!225, !226}
!225 = !DILocalVariable(arg: 1, scope: !216, file: !217, line: 250, type: !223)
!226 = !DILocalVariable(arg: 2, scope: !216, file: !217, line: 250, type: !7)
!227 = !{!228, !229}
!228 = !DITemplateTypeParameter(name: "Self", type: !14)
!229 = !DITemplateTypeParameter(name: "Args", type: !7)
!230 = !DILocation(line: 250, column: 5, scope: !216)
!231 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17h0b184b04e2a60fedE", scope: !218, file: !217, line: 250, type: !232, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !227, retainedNodes: !234)
!232 = !DISubroutineType(types: !233)
!233 = !{!160, !14}
!234 = !{!235, !236}
!235 = !DILocalVariable(arg: 1, scope: !231, file: !217, line: 250, type: !14)
!236 = !DILocalVariable(arg: 2, scope: !231, file: !217, line: 250, type: !7)
!237 = !DILocation(line: 250, column: 5, scope: !231)
!238 = distinct !DISubprogram(name: "call_once<fn(), ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17head4d8d33c8d8aceE", scope: !218, file: !217, line: 250, type: !108, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !242, retainedNodes: !239)
!239 = !{!240, !241}
!240 = !DILocalVariable(arg: 1, scope: !238, file: !217, line: 250, type: !20)
!241 = !DILocalVariable(arg: 2, scope: !238, file: !217, line: 250, type: !7)
!242 = !{!243, !229}
!243 = !DITemplateTypeParameter(name: "Self", type: !20)
!244 = !DILocation(line: 250, column: 5, scope: !238)
!245 = distinct !DISubprogram(name: "drop_in_place<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17h9207835d6224e2e2E", scope: !35, file: !246, line: 497, type: !247, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !211, retainedNodes: !250)
!246 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "dfdd5a2e45dc68ca91fd8b633881a6d6")
!247 = !DISubroutineType(types: !248)
!248 = !{null, !249}
!249 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::boxed::Box<[u8; 8], alloc::alloc::Global>", baseType: !205, size: 64, align: 64, dwarfAddressSpace: 0)
!250 = !{!251}
!251 = !DILocalVariable(arg: 1, scope: !245, file: !246, line: 497, type: !249)
!252 = !DILocation(line: 497, column: 1, scope: !245)
!253 = distinct !DISubprogram(name: "is_null<i8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hb2dfb40c399f83a0E", scope: !255, file: !254, line: 34, type: !257, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !264, retainedNodes: !262)
!254 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mut_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "eda7c59918c57fd8d0dc6c8dafe7fdbe")
!255 = !DINamespace(name: "{impl#0}", scope: !256)
!256 = !DINamespace(name: "mut_ptr", scope: !35)
!257 = !DISubroutineType(types: !258)
!258 = !{!259, !260}
!259 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!260 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut i8", baseType: !261, size: 64, align: 64, dwarfAddressSpace: 0)
!261 = !DIBasicType(name: "i8", size: 8, encoding: DW_ATE_signed)
!262 = !{!263}
!263 = !DILocalVariable(name: "self", arg: 1, scope: !253, file: !254, line: 34, type: !260)
!264 = !{!265}
!265 = !DITemplateTypeParameter(name: "T", type: !261)
!266 = !DILocation(line: 34, column: 26, scope: !253)
!267 = !DILocation(line: 51, column: 37, scope: !253)
!268 = !DILocalVariable(name: "ptr", arg: 1, scope: !269, file: !254, line: 36, type: !273)
!269 = distinct !DISubprogram(name: "runtime_impl", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null12runtime_impl17h051134578ffc7e69E", scope: !270, file: !254, line: 36, type: !271, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !274)
!270 = !DINamespace(name: "is_null", scope: !255)
!271 = !DISubroutineType(types: !272)
!272 = !{!259, !273}
!273 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut u8", baseType: !140, size: 64, align: 64, dwarfAddressSpace: 0)
!274 = !{!268}
!275 = !DILocation(line: 36, column: 25, scope: !269, inlinedAt: !276)
!276 = !DILocation(line: 51, column: 18, scope: !253)
!277 = !DILocalVariable(name: "self", arg: 1, scope: !278, file: !254, line: 210, type: !273)
!278 = distinct !DISubprogram(name: "addr<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4addr17h7e94066f8e0b2bbbE", scope: !255, file: !254, line: 210, type: !279, scopeLine: 210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, retainedNodes: !281)
!279 = !DISubroutineType(types: !280)
!280 = !{!9, !273}
!281 = !{!277}
!282 = !{!283}
!283 = !DITemplateTypeParameter(name: "T", type: !140)
!284 = !DILocation(line: 210, column: 17, scope: !278, inlinedAt: !285)
!285 = !DILocation(line: 37, column: 17, scope: !269, inlinedAt: !276)
!286 = !DILocalVariable(name: "self", arg: 1, scope: !287, file: !254, line: 58, type: !273)
!287 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h44626715ec1f023eE", scope: !255, file: !254, line: 58, type: !288, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !292, retainedNodes: !291)
!288 = !DISubroutineType(types: !289)
!289 = !{!290, !273}
!290 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut ()", baseType: !7, size: 64, align: 64, dwarfAddressSpace: 0)
!291 = !{!286}
!292 = !{!283, !293}
!293 = !DITemplateTypeParameter(name: "U", type: !7)
!294 = !DILocation(line: 58, column: 26, scope: !287, inlinedAt: !295)
!295 = !DILocation(line: 214, column: 38, scope: !278, inlinedAt: !285)
!296 = !DILocation(line: 214, column: 18, scope: !278, inlinedAt: !285)
!297 = !DILocation(line: 37, column: 13, scope: !269, inlinedAt: !276)
!298 = !DILocation(line: 52, column: 6, scope: !253)
!299 = distinct !DISubprogram(name: "drop_in_place<std::rt::lang_start::{closure_env#0}<()>>", linkageName: "_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17head839f49299a49dE", scope: !35, file: !246, line: 497, type: !300, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !304, retainedNodes: !302)
!300 = !DISubroutineType(types: !301)
!301 = !{null, !223}
!302 = !{!303}
!303 = !DILocalVariable(arg: 1, scope: !299, file: !246, line: 497, type: !223)
!304 = !{!305}
!305 = !DITemplateTypeParameter(name: "T", type: !14)
!306 = !DILocation(line: 497, column: 1, scope: !299)
!307 = distinct !DISubprogram(name: "black_box<u8>", linkageName: "_ZN4core4hint9black_box17h41a288f3d72148f3E", scope: !120, file: !119, line: 292, type: !308, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, retainedNodes: !310)
!308 = !DISubroutineType(types: !309)
!309 = !{!140, !140}
!310 = !{!311}
!311 = !DILocalVariable(name: "dummy", arg: 1, scope: !307, file: !119, line: 292, type: !140)
!312 = !DILocation(line: 292, column: 27, scope: !307)
!313 = !DILocation(line: 293, column: 5, scope: !307)
!314 = !DILocation(line: 294, column: 2, scope: !307)
!315 = distinct !DISubprogram(name: "report", linkageName: "_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17hd69ef56c8f1250d6E", scope: !316, file: !169, line: 2252, type: !317, scopeLine: 2252, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !319)
!316 = !DINamespace(name: "{impl#53}", scope: !171)
!317 = !DISubroutineType(types: !318)
!318 = !{!170, !7}
!319 = !{!320, !321}
!320 = !DILocalVariable(name: "self", scope: !315, file: !169, line: 2252, type: !7, align: 1)
!321 = !DILocalVariable(arg: 1, scope: !315, file: !169, line: 2252, type: !7)
!322 = !DILocation(line: 2252, column: 15, scope: !315)
!323 = !DILocation(line: 2254, column: 6, scope: !315)
!324 = distinct !DISubprogram(name: "exchange_malloc", linkageName: "_ZN5alloc5alloc15exchange_malloc17h2a9e30c2c1b8ecefE", scope: !326, file: !325, line: 328, type: !328, scopeLine: 328, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !330)
!325 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/alloc.rs", directory: "", checksumkind: CSK_MD5, checksum: "32e6a138584dd961a3642ece9b031484")
!326 = !DINamespace(name: "alloc", scope: !327)
!327 = !DINamespace(name: "alloc", scope: null)
!328 = !DISubroutineType(types: !329)
!329 = !{!273, !9, !9}
!330 = !{!331, !332, !333, !344}
!331 = !DILocalVariable(name: "size", arg: 1, scope: !324, file: !325, line: 328, type: !9)
!332 = !DILocalVariable(name: "align", arg: 2, scope: !324, file: !325, line: 328, type: !9)
!333 = !DILocalVariable(name: "layout", scope: !334, file: !325, line: 329, type: !335, align: 8)
!334 = distinct !DILexicalBlock(scope: !324, file: !325, line: 329, column: 5)
!335 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Layout", scope: !336, file: !2, size: 128, align: 64, elements: !338, templateParams: !23, identifier: "e572e2d8e4a66b3b4c62801a14a42022")
!336 = !DINamespace(name: "layout", scope: !337)
!337 = !DINamespace(name: "alloc", scope: !36)
!338 = !{!339, !340}
!339 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !335, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!340 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !335, file: !2, baseType: !341, size: 64, align: 64)
!341 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Alignment", scope: !34, file: !2, size: 64, align: 64, elements: !342, templateParams: !23, identifier: "53e7465057f5059f4d4815ecaef0aed4")
!342 = !{!343}
!343 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !341, file: !2, baseType: !33, size: 64, align: 64)
!344 = !DILocalVariable(name: "ptr", scope: !345, file: !325, line: 331, type: !346, align: 8)
!345 = distinct !DILexicalBlock(scope: !334, file: !325, line: 331, column: 9)
!346 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<[u8]>", scope: !347, file: !2, size: 128, align: 64, elements: !348, templateParams: !282, identifier: "ea95251820f559e0bdd42ec243da4f79")
!347 = !DINamespace(name: "non_null", scope: !35)
!348 = !{!349}
!349 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !346, file: !2, baseType: !350, size: 128, align: 64)
!350 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*const [u8]", file: !2, size: 128, align: 64, elements: !351, templateParams: !23, identifier: "a329dffc2f36de2e98a77091932cf429")
!351 = !{!352, !354}
!352 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !350, file: !2, baseType: !353, size: 64, align: 64)
!353 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !140, size: 64, align: 64, dwarfAddressSpace: 0)
!354 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !350, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!355 = !DILocation(line: 240, column: 17, scope: !356, inlinedAt: !383)
!356 = distinct !DISubprogram(name: "allocate", linkageName: "_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$8allocate17h907b3f4a004d0866E", scope: !357, file: !325, line: 240, type: !358, scopeLine: 240, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !380)
!357 = !DINamespace(name: "{impl#1}", scope: !326)
!358 = !DISubroutineType(types: !359)
!359 = !{!360, !378, !335}
!360 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::ptr::non_null::NonNull<[u8]>, core::alloc::AllocError>", scope: !361, file: !2, size: 128, align: 64, elements: !362, templateParams: !23, identifier: "470de7d6de9fbee3663d1e141671a6e")
!361 = !DINamespace(name: "result", scope: !36)
!362 = !{!363}
!363 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !360, file: !2, size: 128, align: 64, elements: !364, templateParams: !23, identifier: "51aed2fc79160140893dd6b7deb9b642", discriminator: !377)
!364 = !{!365, !373}
!365 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !363, file: !2, baseType: !366, size: 128, align: 64)
!366 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !360, file: !2, size: 128, align: 64, elements: !367, templateParams: !369, identifier: "5f970237e6f55a03c8a6d5e546051fe2")
!367 = !{!368}
!368 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !366, file: !2, baseType: !346, size: 128, align: 64)
!369 = !{!370, !371}
!370 = !DITemplateTypeParameter(name: "T", type: !346)
!371 = !DITemplateTypeParameter(name: "E", type: !372)
!372 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AllocError", scope: !337, file: !2, align: 8, elements: !23, identifier: "4a206373d5ca551dd28e3255f57855ed")
!373 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !363, file: !2, baseType: !374, size: 128, align: 64, extraData: i128 0)
!374 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !360, file: !2, size: 128, align: 64, elements: !375, templateParams: !369, identifier: "1daada0c240980d7c5e9605bf575cfcd")
!375 = !{!376}
!376 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !374, file: !2, baseType: !372, align: 8)
!377 = !DIDerivedType(tag: DW_TAG_member, scope: !360, file: !2, baseType: !37, size: 64, align: 64, flags: DIFlagArtificial)
!378 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::alloc::Global", baseType: !379, size: 64, align: 64, dwarfAddressSpace: 0)
!379 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Global", scope: !326, file: !2, align: 8, elements: !23, identifier: "88df75db01bbb9c13c65e01a4721ecc")
!380 = !{!381, !382}
!381 = !DILocalVariable(name: "self", scope: !356, file: !325, line: 240, type: !378, align: 8)
!382 = !DILocalVariable(name: "layout", arg: 2, scope: !356, file: !325, line: 240, type: !335)
!383 = !DILocation(line: 330, column: 18, scope: !334)
!384 = !DILocation(line: 328, column: 27, scope: !324)
!385 = !DILocalVariable(name: "size", arg: 1, scope: !386, file: !387, line: 118, type: !9)
!386 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h7f8546b281f93a2fE", scope: !335, file: !387, line: 118, type: !388, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !390, retainedNodes: !391)
!387 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/alloc/layout.rs", directory: "", checksumkind: CSK_MD5, checksum: "d613bdab018a93b8c272cd9c9695c075")
!388 = !DISubroutineType(types: !389)
!389 = !{!335, !9, !9}
!390 = !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h7f8546b281f93a2fE", scope: !335, file: !387, line: 118, type: !388, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!391 = !{!385, !392}
!392 = !DILocalVariable(name: "align", arg: 2, scope: !386, file: !387, line: 118, type: !9)
!393 = !DILocation(line: 118, column: 51, scope: !386, inlinedAt: !394)
!394 = !DILocation(line: 329, column: 27, scope: !324)
!395 = !DILocation(line: 328, column: 40, scope: !324)
!396 = !DILocation(line: 118, column: 64, scope: !386, inlinedAt: !394)
!397 = !DILocalVariable(name: "align", arg: 1, scope: !398, file: !399, line: 77, type: !9)
!398 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h604575e81ab78e08E", scope: !341, file: !399, line: 77, type: !400, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !402, retainedNodes: !403)
!399 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/alignment.rs", directory: "", checksumkind: CSK_MD5, checksum: "09998dabf99f2d06bc79b524351f25b6")
!400 = !DISubroutineType(types: !401)
!401 = !{!341, !9}
!402 = !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h604575e81ab78e08E", scope: !341, file: !399, line: 77, type: !400, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!403 = !{!397}
!404 = !DILocation(line: 77, column: 39, scope: !398, inlinedAt: !405)
!405 = !DILocation(line: 120, column: 40, scope: !386, inlinedAt: !394)
!406 = !DILocalVariable(name: "align", arg: 1, scope: !407, file: !399, line: 80, type: !9)
!407 = !DILexicalBlockFile(scope: !408, file: !399, discriminator: 0)
!408 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !410, file: !409, line: 2507, type: !412, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !414)
!409 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/intrinsics.rs", directory: "", checksumkind: CSK_MD5, checksum: "7539ce1ad5cc4da50c7ebea7f944cff0")
!410 = !DINamespace(name: "new_unchecked", scope: !411)
!411 = !DINamespace(name: "{impl#0}", scope: !34)
!412 = !DISubroutineType(types: !413)
!413 = !{null, !9}
!414 = !{!406}
!415 = !DILocation(line: 80, column: 13, scope: !407, inlinedAt: !416)
!416 = !DILocation(line: 2519, column: 13, scope: !417, inlinedAt: !405)
!417 = !DILexicalBlockFile(scope: !398, file: !409, discriminator: 0)
!418 = !DILocalVariable(name: "self", arg: 1, scope: !419, file: !420, line: 1267, type: !9)
!419 = !DILexicalBlockFile(scope: !421, file: !420, discriminator: 0)
!420 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "485b7f1260dde1d93a4b675baf0b06e5")
!421 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !423, file: !422, line: 2169, type: !425, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !427)
!422 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/uint_macros.rs", directory: "", checksumkind: CSK_MD5, checksum: "9f9a8c2611080e433b531f707b01187e")
!423 = !DINamespace(name: "{impl#11}", scope: !424)
!424 = !DINamespace(name: "num", scope: !36)
!425 = !DISubroutineType(types: !426)
!426 = !{!259, !9}
!427 = !{!418}
!428 = !DILocation(line: 1267, column: 5, scope: !419, inlinedAt: !429)
!429 = !DILocation(line: 82, column: 41, scope: !407, inlinedAt: !416)
!430 = !DILocalVariable(name: "self", arg: 1, scope: !431, file: !420, line: 1267, type: !9)
!431 = !DILexicalBlockFile(scope: !432, file: !420, discriminator: 0)
!432 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !423, file: !422, line: 106, type: !433, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !436)
!433 = !DISubroutineType(types: !434)
!434 = !{!435, !9}
!435 = !DIBasicType(name: "u32", size: 32, encoding: DW_ATE_unsigned)
!436 = !{!430}
!437 = !DILocation(line: 1267, column: 5, scope: !431, inlinedAt: !438)
!438 = !DILocation(line: 2170, column: 18, scope: !421, inlinedAt: !429)
!439 = !DILocation(line: 329, column: 9, scope: !334)
!440 = !DILocation(line: 240, column: 24, scope: !356, inlinedAt: !383)
!441 = !DILocalVariable(name: "self", arg: 1, scope: !442, file: !443, line: 325, type: !444)
!442 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h08ac5d6550dab49aE", scope: !444, file: !443, line: 325, type: !447, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, declaration: !449, retainedNodes: !450)
!443 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/non_null.rs", directory: "", checksumkind: CSK_MD5, checksum: "40b742b4ed978e8adca19e7a6eff23dc")
!444 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<u8>", scope: !347, file: !2, size: 64, align: 64, elements: !445, templateParams: !282, identifier: "90e58bc23055dca9c3925004006e86")
!445 = !{!446}
!446 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !444, file: !2, baseType: !139, size: 64, align: 64)
!447 = !DISubroutineType(types: !448)
!448 = !{!273, !444}
!449 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h08ac5d6550dab49aE", scope: !444, file: !443, line: 325, type: !447, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !282)
!450 = !{!441}
!451 = !DILocation(line: 325, column: 25, scope: !442, inlinedAt: !452)
!452 = !DILocation(line: 582, column: 32, scope: !453, inlinedAt: !459)
!453 = distinct !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$10as_mut_ptr17h7b9ef4b0bf44365aE", scope: !346, file: !443, line: 581, type: !454, scopeLine: 581, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, declaration: !456, retainedNodes: !457)
!454 = !DISubroutineType(types: !455)
!455 = !{!273, !346}
!456 = !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$10as_mut_ptr17h7b9ef4b0bf44365aE", scope: !346, file: !443, line: 581, type: !454, scopeLine: 581, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !282)
!457 = !{!458}
!458 = !DILocalVariable(name: "self", arg: 1, scope: !453, file: !443, line: 581, type: !346)
!459 = !DILocation(line: 331, column: 24, scope: !345)
!460 = !DILocation(line: 120, column: 18, scope: !386, inlinedAt: !394)
!461 = !DILocation(line: 241, column: 9, scope: !356, inlinedAt: !383)
!462 = !{i64 1, i64 -9223372036854775807}
!463 = !DILocation(line: 330, column: 11, scope: !334)
!464 = !DILocation(line: 330, column: 5, scope: !334)
!465 = !DILocation(line: 331, column: 12, scope: !334)
!466 = !DILocation(line: 331, column: 12, scope: !345)
!467 = !DILocation(line: 581, column: 29, scope: !453, inlinedAt: !459)
!468 = !DILocalVariable(name: "self", arg: 1, scope: !469, file: !443, line: 561, type: !346)
!469 = distinct !DISubprogram(name: "as_non_null_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$15as_non_null_ptr17h1fc2d9c85aa83a89E", scope: !346, file: !443, line: 561, type: !470, scopeLine: 561, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, declaration: !472, retainedNodes: !473)
!470 = !DISubroutineType(types: !471)
!471 = !{!444, !346}
!472 = !DISubprogram(name: "as_non_null_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$15as_non_null_ptr17h1fc2d9c85aa83a89E", scope: !346, file: !443, line: 561, type: !470, scopeLine: 561, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !282)
!473 = !{!468}
!474 = !DILocation(line: 561, column: 34, scope: !469, inlinedAt: !475)
!475 = !DILocation(line: 582, column: 14, scope: !453, inlinedAt: !459)
!476 = !DILocalVariable(name: "self", arg: 1, scope: !477, file: !443, line: 325, type: !346)
!477 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h77c126aa9344f7eaE", scope: !346, file: !443, line: 325, type: !478, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, declaration: !484, retainedNodes: !485)
!478 = !DISubroutineType(types: !479)
!479 = !{!480, !346}
!480 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*mut [u8]", file: !2, size: 128, align: 64, elements: !481, templateParams: !23, identifier: "bd558e033735f213c244d7572860f8f0")
!481 = !{!482, !483}
!482 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !480, file: !2, baseType: !353, size: 64, align: 64)
!483 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !480, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!484 = !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h77c126aa9344f7eaE", scope: !346, file: !443, line: 325, type: !478, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !282)
!485 = !{!476}
!486 = !DILocation(line: 325, column: 25, scope: !477, inlinedAt: !487)
!487 = !DILocation(line: 563, column: 46, scope: !469, inlinedAt: !475)
!488 = !DILocation(line: 326, column: 9, scope: !477, inlinedAt: !487)
!489 = !DILocalVariable(name: "self", arg: 1, scope: !490, file: !254, line: 2015, type: !480)
!490 = distinct !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr7mut_ptr41_$LT$impl$u20$$BP$mut$u20$$u5b$T$u5d$$GT$10as_mut_ptr17h594010153e94e33fE", scope: !491, file: !254, line: 2015, type: !492, scopeLine: 2015, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, retainedNodes: !494)
!491 = !DINamespace(name: "{impl#1}", scope: !256)
!492 = !DISubroutineType(types: !493)
!493 = !{!273, !480}
!494 = !{!489}
!495 = !DILocation(line: 2015, column: 29, scope: !490, inlinedAt: !496)
!496 = !DILocation(line: 563, column: 55, scope: !469, inlinedAt: !475)
!497 = !DILocation(line: 2016, column: 9, scope: !490, inlinedAt: !496)
!498 = !DILocalVariable(name: "ptr", arg: 1, scope: !499, file: !443, line: 197, type: !273)
!499 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hfb6bf55586d64c09E", scope: !444, file: !443, line: 197, type: !500, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, declaration: !502, retainedNodes: !503)
!500 = !DISubroutineType(types: !501)
!501 = !{!444, !273}
!502 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hfb6bf55586d64c09E", scope: !444, file: !443, line: 197, type: !500, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !282)
!503 = !{!498}
!504 = !DILocation(line: 197, column: 39, scope: !499, inlinedAt: !505)
!505 = !DILocation(line: 563, column: 18, scope: !469, inlinedAt: !475)
!506 = !DILocalVariable(name: "ptr", arg: 1, scope: !507, file: !443, line: 200, type: !273)
!507 = !DILexicalBlockFile(scope: !508, file: !443, discriminator: 0)
!508 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h310bf900fe0bb971E", scope: !509, file: !409, line: 2507, type: !511, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, retainedNodes: !513)
!509 = !DINamespace(name: "new_unchecked", scope: !510)
!510 = !DINamespace(name: "{impl#3}", scope: !347)
!511 = !DISubroutineType(types: !512)
!512 = !{null, !273}
!513 = !{!506}
!514 = !DILocation(line: 200, column: 13, scope: !507, inlinedAt: !515)
!515 = !DILocation(line: 2519, column: 13, scope: !516, inlinedAt: !505)
!516 = !DILexicalBlockFile(scope: !499, file: !409, discriminator: 0)
!517 = !DILocalVariable(name: "self", arg: 1, scope: !518, file: !254, line: 34, type: !273)
!518 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h267dd8cca746e08fE", scope: !255, file: !254, line: 34, type: !271, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, retainedNodes: !519)
!519 = !{!517}
!520 = !DILocation(line: 34, column: 26, scope: !518, inlinedAt: !521)
!521 = !DILocation(line: 200, column: 138, scope: !507, inlinedAt: !515)
!522 = !DILocation(line: 201, column: 13, scope: !499, inlinedAt: !505)
!523 = !DILocation(line: 326, column: 9, scope: !442, inlinedAt: !452)
!524 = !DILocation(line: 334, column: 2, scope: !324)
!525 = !DILocation(line: 332, column: 19, scope: !334)
!526 = distinct !DISubprogram(name: "alloc_impl", linkageName: "_ZN5alloc5alloc6Global10alloc_impl17hf02f998cb1d56b88E", scope: !379, file: !325, line: 176, type: !527, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !529, retainedNodes: !530)
!527 = !DISubroutineType(types: !528)
!528 = !{!360, !378, !335, !259}
!529 = !DISubprogram(name: "alloc_impl", linkageName: "_ZN5alloc5alloc6Global10alloc_impl17hf02f998cb1d56b88E", scope: !379, file: !325, line: 176, type: !527, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!530 = !{!531, !532, !533, !534, !536, !538, !540, !560}
!531 = !DILocalVariable(name: "self", arg: 1, scope: !526, file: !325, line: 176, type: !378)
!532 = !DILocalVariable(name: "layout", arg: 2, scope: !526, file: !325, line: 176, type: !335)
!533 = !DILocalVariable(name: "zeroed", arg: 3, scope: !526, file: !325, line: 176, type: !259)
!534 = !DILocalVariable(name: "size", scope: !535, file: !325, line: 180, type: !9, align: 8)
!535 = distinct !DILexicalBlock(scope: !526, file: !325, line: 180, column: 13)
!536 = !DILocalVariable(name: "raw_ptr", scope: !537, file: !325, line: 181, type: !273, align: 8)
!537 = distinct !DILexicalBlock(scope: !535, file: !325, line: 181, column: 17)
!538 = !DILocalVariable(name: "ptr", scope: !539, file: !325, line: 182, type: !444, align: 8)
!539 = distinct !DILexicalBlock(scope: !537, file: !325, line: 182, column: 17)
!540 = !DILocalVariable(name: "residual", scope: !541, file: !325, line: 182, type: !542, align: 1)
!541 = distinct !DILexicalBlock(scope: !537, file: !325, line: 182, column: 66)
!542 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::convert::Infallible, core::alloc::AllocError>", scope: !361, file: !2, align: 8, elements: !543, templateParams: !23, identifier: "6483f73126044c05cc97441547ea288c")
!543 = !{!544}
!544 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !542, file: !2, align: 8, elements: !545, templateParams: !23, identifier: "eb2dad56da4c22ca433e9470ac3e399")
!545 = !{!546, !556}
!546 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !544, file: !2, baseType: !547, align: 8)
!547 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !542, file: !2, align: 8, elements: !548, templateParams: !554, identifier: "8aa4f10c78b59ee8dd356b443ef0272e")
!548 = !{!549}
!549 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !547, file: !2, baseType: !550, align: 8)
!550 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Infallible", scope: !551, file: !2, align: 8, elements: !552, templateParams: !23, identifier: "4b5e73032079eca1a92db1fdb16a024")
!551 = !DINamespace(name: "convert", scope: !36)
!552 = !{!553}
!553 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !550, file: !2, align: 8, elements: !23, identifier: "61f793cc911023eb491abdce4f35d471")
!554 = !{!555, !371}
!555 = !DITemplateTypeParameter(name: "T", type: !550)
!556 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !544, file: !2, baseType: !557, align: 8)
!557 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !542, file: !2, align: 8, elements: !558, templateParams: !554, identifier: "2d78e01b790a412d9e5db3ec421de039")
!558 = !{!559}
!559 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !557, file: !2, baseType: !372, align: 8)
!560 = !DILocalVariable(name: "val", scope: !561, file: !325, line: 182, type: !444, align: 8)
!561 = distinct !DILexicalBlock(scope: !537, file: !325, line: 182, column: 27)
!562 = !DILocation(line: 182, column: 66, scope: !541)
!563 = !DILocation(line: 517, column: 57, scope: !564, inlinedAt: !571)
!564 = distinct !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17h599b0ebb918400c3E", scope: !346, file: !443, line: 517, type: !565, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, declaration: !567, retainedNodes: !568)
!565 = !DISubroutineType(types: !566)
!566 = !{!346, !444, !9}
!567 = !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17h599b0ebb918400c3E", scope: !346, file: !443, line: 517, type: !565, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !282)
!568 = !{!569, !570}
!569 = !DILocalVariable(name: "data", arg: 1, scope: !564, file: !443, line: 517, type: !444)
!570 = !DILocalVariable(name: "len", scope: !564, file: !443, line: 517, type: !9, align: 8)
!571 = !DILocation(line: 178, column: 21, scope: !526)
!572 = !DILocation(line: 773, column: 56, scope: !573, inlinedAt: !579)
!573 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17h546481a3d3842372E", scope: !35, file: !246, line: 773, type: !574, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, retainedNodes: !576)
!574 = !DISubroutineType(types: !575)
!575 = !{!480, !273, !9}
!576 = !{!577, !578}
!577 = !DILocalVariable(name: "data", arg: 1, scope: !573, file: !246, line: 773, type: !273)
!578 = !DILocalVariable(name: "len", scope: !573, file: !246, line: 773, type: !9, align: 8)
!579 = !DILocation(line: 519, column: 38, scope: !564, inlinedAt: !571)
!580 = !DILocation(line: 130, column: 5, scope: !581, inlinedAt: !589)
!581 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17hf45cb91e76f529e5E", scope: !583, file: !582, line: 128, type: !584, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, retainedNodes: !586)
!582 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/metadata.rs", directory: "", checksumkind: CSK_MD5, checksum: "02a0aa93591cf45ea40bc18b5bf8fc0d")
!583 = !DINamespace(name: "metadata", scope: !35)
!584 = !DISubroutineType(types: !585)
!585 = !{!480, !290, !9}
!586 = !{!587, !588}
!587 = !DILocalVariable(name: "data_address", arg: 1, scope: !581, file: !582, line: 129, type: !290)
!588 = !DILocalVariable(name: "metadata", scope: !581, file: !582, line: 130, type: !9, align: 8)
!589 = !DILocation(line: 774, column: 5, scope: !573, inlinedAt: !579)
!590 = !DILocation(line: 1536, column: 32, scope: !591, inlinedAt: !596)
!591 = distinct !DISubprogram(name: "read_volatile<u8>", linkageName: "_ZN4core3ptr13read_volatile17h6db27192157811c7E", scope: !35, file: !246, line: 1536, type: !592, scopeLine: 1536, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, retainedNodes: !594)
!592 = !DISubroutineType(types: !593)
!593 = !{!140, !139}
!594 = !{!595}
!595 = !DILocalVariable(name: "src", scope: !591, file: !246, line: 1536, type: !139, align: 8)
!596 = !DILocation(line: 96, column: 9, scope: !597, inlinedAt: !602)
!597 = distinct !DISubprogram(name: "alloc", linkageName: "_ZN5alloc5alloc5alloc17hc36ed38e5c4d4a1cE", scope: !326, file: !325, line: 92, type: !598, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !600)
!598 = !DISubroutineType(types: !599)
!599 = !{!273, !335}
!600 = !{!601}
!601 = !DILocalVariable(name: "layout", scope: !597, file: !325, line: 92, type: !335, align: 8)
!602 = !DILocation(line: 181, column: 73, scope: !535)
!603 = !DILocalVariable(name: "err", scope: !604, file: !605, line: 1207, type: !372, align: 1)
!604 = distinct !DISubprogram(name: "ok_or<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN4core6option15Option$LT$T$GT$5ok_or17h43ec09efd05ac9efE", scope: !606, file: !605, line: 1207, type: !620, scopeLine: 1207, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !630, declaration: !636, retainedNodes: !637)
!605 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/option.rs", directory: "", checksumkind: CSK_MD5, checksum: "e360d39c1fcd7b986ad585271cd47867")
!606 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<core::ptr::non_null::NonNull<u8>>", scope: !607, file: !2, size: 64, align: 64, elements: !608, templateParams: !23, identifier: "efa0cccd4852b06257c336f5346600bf")
!607 = !DINamespace(name: "option", scope: !36)
!608 = !{!609}
!609 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !606, file: !2, size: 64, align: 64, elements: !610, templateParams: !23, identifier: "254745ba4b2e3a70cd1666d9d81e3510", discriminator: !619)
!610 = !{!611, !615}
!611 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !609, file: !2, baseType: !612, size: 64, align: 64, extraData: i128 0)
!612 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !606, file: !2, size: 64, align: 64, elements: !23, templateParams: !613, identifier: "153bcace1956b6211e8959704a624e41")
!613 = !{!614}
!614 = !DITemplateTypeParameter(name: "T", type: !444)
!615 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !609, file: !2, baseType: !616, size: 64, align: 64)
!616 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !606, file: !2, size: 64, align: 64, elements: !617, templateParams: !613, identifier: "7dd11dd161ed51293720a52a1a2243b")
!617 = !{!618}
!618 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !616, file: !2, baseType: !444, size: 64, align: 64)
!619 = !DIDerivedType(tag: DW_TAG_member, scope: !606, file: !2, baseType: !37, size: 64, align: 64, flags: DIFlagArtificial)
!620 = !DISubroutineType(types: !621)
!621 = !{!622, !606, !372}
!622 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", scope: !361, file: !2, size: 64, align: 64, elements: !623, templateParams: !23, identifier: "ae4735918fc9bc935c2013fc5a42782a")
!623 = !{!624}
!624 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !622, file: !2, size: 64, align: 64, elements: !625, templateParams: !23, identifier: "cb2abf5162d6c3c2a2199a679e57ef44", discriminator: !635)
!625 = !{!626, !631}
!626 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !624, file: !2, baseType: !627, size: 64, align: 64)
!627 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !622, file: !2, size: 64, align: 64, elements: !628, templateParams: !630, identifier: "16688262f6865a0167ebcfdabcbea8f8")
!628 = !{!629}
!629 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !627, file: !2, baseType: !444, size: 64, align: 64)
!630 = !{!614, !371}
!631 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !624, file: !2, baseType: !632, size: 64, align: 64, extraData: i128 0)
!632 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !622, file: !2, size: 64, align: 64, elements: !633, templateParams: !630, identifier: "8b0c006a701159c6ebc86ff402d6fa3b")
!633 = !{!634}
!634 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !632, file: !2, baseType: !372, align: 8)
!635 = !DIDerivedType(tag: DW_TAG_member, scope: !622, file: !2, baseType: !37, size: 64, align: 64, flags: DIFlagArtificial)
!636 = !DISubprogram(name: "ok_or<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN4core6option15Option$LT$T$GT$5ok_or17h43ec09efd05ac9efE", scope: !606, file: !605, line: 1207, type: !620, scopeLine: 1207, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !630)
!637 = !{!638, !603, !639}
!638 = !DILocalVariable(name: "self", arg: 1, scope: !604, file: !605, line: 1207, type: !606)
!639 = !DILocalVariable(name: "v", scope: !640, file: !605, line: 1209, type: !444, align: 8)
!640 = distinct !DILexicalBlock(scope: !604, file: !605, line: 1209, column: 13)
!641 = !DILocation(line: 1207, column: 27, scope: !604, inlinedAt: !642)
!642 = !DILocation(line: 182, column: 49, scope: !537)
!643 = !DILocalVariable(name: "e", scope: !644, file: !645, line: 1950, type: !372, align: 1)
!644 = distinct !DILexicalBlock(scope: !646, file: !645, line: 1950, column: 13)
!645 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/result.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc5a60bd854808f064598d4193434956")
!646 = distinct !DISubprogram(name: "branch<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN79_$LT$core..result..Result$LT$T$C$E$GT$$u20$as$u20$core..ops..try_trait..Try$GT$6branch17h5259ccd62d97bf33E", scope: !647, file: !645, line: 1947, type: !648, scopeLine: 1947, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !630, retainedNodes: !667)
!647 = !DINamespace(name: "{impl#26}", scope: !361)
!648 = !DISubroutineType(types: !649)
!649 = !{!650, !622}
!650 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ControlFlow<core::result::Result<core::convert::Infallible, core::alloc::AllocError>, core::ptr::non_null::NonNull<u8>>", scope: !651, file: !2, size: 64, align: 64, elements: !652, templateParams: !23, identifier: "2b1bc1f25ca4f7899b86e2e7039c4df9")
!651 = !DINamespace(name: "control_flow", scope: !220)
!652 = !{!653}
!653 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !650, file: !2, size: 64, align: 64, elements: !654, templateParams: !23, identifier: "fd1316eb2883f5ae608cf6f1ac568676", discriminator: !666)
!654 = !{!655, !662}
!655 = !DIDerivedType(tag: DW_TAG_member, name: "Continue", scope: !653, file: !2, baseType: !656, size: 64, align: 64)
!656 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Continue", scope: !650, file: !2, size: 64, align: 64, elements: !657, templateParams: !659, identifier: "e7ebe7feacb8f42da794555eb78a7240")
!657 = !{!658}
!658 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !656, file: !2, baseType: !444, size: 64, align: 64)
!659 = !{!660, !661}
!660 = !DITemplateTypeParameter(name: "B", type: !542)
!661 = !DITemplateTypeParameter(name: "C", type: !444)
!662 = !DIDerivedType(tag: DW_TAG_member, name: "Break", scope: !653, file: !2, baseType: !663, size: 64, align: 64, extraData: i128 0)
!663 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Break", scope: !650, file: !2, size: 64, align: 64, elements: !664, templateParams: !659, identifier: "99f79ef63e652b8dfab744ac31b0a50d")
!664 = !{!665}
!665 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !663, file: !2, baseType: !542, align: 8)
!666 = !DIDerivedType(tag: DW_TAG_member, scope: !650, file: !2, baseType: !37, size: 64, align: 64, flags: DIFlagArtificial)
!667 = !{!668, !669, !643}
!668 = !DILocalVariable(name: "self", arg: 1, scope: !646, file: !645, line: 1947, type: !622)
!669 = !DILocalVariable(name: "v", scope: !670, file: !645, line: 1949, type: !444, align: 8)
!670 = distinct !DILexicalBlock(scope: !646, file: !645, line: 1949, column: 13)
!671 = !DILocation(line: 1950, column: 17, scope: !644, inlinedAt: !672)
!672 = !DILocation(line: 182, column: 27, scope: !537)
!673 = !DILocalVariable(name: "residual", scope: !674, file: !645, line: 1959, type: !542, align: 1)
!674 = distinct !DISubprogram(name: "from_residual<core::ptr::non_null::NonNull<[u8]>, core::alloc::AllocError, core::alloc::AllocError>", linkageName: "_ZN153_$LT$core..result..Result$LT$T$C$F$GT$$u20$as$u20$core..ops..try_trait..FromResidual$LT$core..result..Result$LT$core..convert..Infallible$C$E$GT$$GT$$GT$13from_residual17hdc79124a67827e1bE", scope: !675, file: !645, line: 1959, type: !676, scopeLine: 1959, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !693, retainedNodes: !690)
!675 = !DINamespace(name: "{impl#27}", scope: !361)
!676 = !DISubroutineType(types: !677)
!677 = !{!360, !542, !678}
!678 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::panic::location::Location", baseType: !679, size: 64, align: 64, dwarfAddressSpace: 0)
!679 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Location", scope: !680, file: !2, size: 192, align: 64, elements: !682, templateParams: !23, identifier: "f862a06a515bcb95b0a2474a4028877b")
!680 = !DINamespace(name: "location", scope: !681)
!681 = !DINamespace(name: "panic", scope: !36)
!682 = !{!683, !688, !689}
!683 = !DIDerivedType(tag: DW_TAG_member, name: "file", scope: !679, file: !2, baseType: !684, size: 128, align: 64)
!684 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&str", file: !2, size: 128, align: 64, elements: !685, templateParams: !23, identifier: "857c99401054bcaa39f98e6e0c6d74b")
!685 = !{!686, !687}
!686 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !684, file: !2, baseType: !353, size: 64, align: 64)
!687 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !684, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!688 = !DIDerivedType(tag: DW_TAG_member, name: "line", scope: !679, file: !2, baseType: !435, size: 32, align: 32, offset: 128)
!689 = !DIDerivedType(tag: DW_TAG_member, name: "col", scope: !679, file: !2, baseType: !435, size: 32, align: 32, offset: 160)
!690 = !{!673, !691}
!691 = !DILocalVariable(name: "e", scope: !692, file: !645, line: 1961, type: !372, align: 1)
!692 = distinct !DILexicalBlock(scope: !674, file: !645, line: 1961, column: 13)
!693 = !{!370, !371, !694}
!694 = !DITemplateTypeParameter(name: "F", type: !372)
!695 = !DILocation(line: 1959, column: 22, scope: !674, inlinedAt: !696)
!696 = !DILocation(line: 182, column: 27, scope: !541)
!697 = !DILocation(line: 1961, column: 17, scope: !692, inlinedAt: !696)
!698 = !DILocalVariable(name: "t", scope: !699, file: !700, line: 725, type: !372, align: 1)
!699 = distinct !DISubprogram(name: "from<core::alloc::AllocError>", linkageName: "_ZN50_$LT$T$u20$as$u20$core..convert..From$LT$T$GT$$GT$4from17h5f69f16498db0466E", scope: !701, file: !700, line: 725, type: !702, scopeLine: 725, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !705, retainedNodes: !704)
!700 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/convert/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "531608a51cd1b9b3916a83566b62987f")
!701 = !DINamespace(name: "{impl#4}", scope: !551)
!702 = !DISubroutineType(types: !703)
!703 = !{null, !372}
!704 = !{!698}
!705 = !{!706}
!706 = !DITemplateTypeParameter(name: "T", type: !372)
!707 = !DILocation(line: 725, column: 13, scope: !699, inlinedAt: !708)
!708 = !DILocation(line: 1961, column: 27, scope: !692, inlinedAt: !696)
!709 = !DILocation(line: 176, column: 19, scope: !526)
!710 = !DILocation(line: 176, column: 26, scope: !526)
!711 = !DILocalVariable(name: "self", arg: 1, scope: !712, file: !387, line: 128, type: !718)
!712 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h55d2e3f8004cd6f7E", scope: !335, file: !387, line: 128, type: !713, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !716, retainedNodes: !717)
!713 = !DISubroutineType(types: !714)
!714 = !{!9, !715}
!715 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::alloc::layout::Layout", baseType: !335, size: 64, align: 64, dwarfAddressSpace: 0)
!716 = !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h55d2e3f8004cd6f7E", scope: !335, file: !387, line: 128, type: !713, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!717 = !{!711}
!718 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::alloc::layout::Layout", baseType: !335, size: 64, align: 64, dwarfAddressSpace: 0)
!719 = !DILocation(line: 128, column: 23, scope: !712, inlinedAt: !720)
!720 = !DILocation(line: 177, column: 22, scope: !526)
!721 = !DILocalVariable(name: "self", arg: 1, scope: !722, file: !387, line: 214, type: !718)
!722 = distinct !DISubprogram(name: "dangling", linkageName: "_ZN4core5alloc6layout6Layout8dangling17hbf8e172150ce07eeE", scope: !335, file: !387, line: 214, type: !723, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !725, retainedNodes: !726)
!723 = !DISubroutineType(types: !724)
!724 = !{!444, !715}
!725 = !DISubprogram(name: "dangling", linkageName: "_ZN4core5alloc6layout6Layout8dangling17hbf8e172150ce07eeE", scope: !335, file: !387, line: 214, type: !723, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!726 = !{!721}
!727 = !DILocation(line: 214, column: 27, scope: !722, inlinedAt: !728)
!728 = !DILocation(line: 178, column: 58, scope: !526)
!729 = !DILocalVariable(name: "self", arg: 1, scope: !730, file: !387, line: 139, type: !718)
!730 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h0dce5aaedf6de701E", scope: !335, file: !387, line: 139, type: !713, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !731, retainedNodes: !732)
!731 = !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h0dce5aaedf6de701E", scope: !335, file: !387, line: 139, type: !713, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!732 = !{!729}
!733 = !DILocation(line: 139, column: 24, scope: !730, inlinedAt: !734)
!734 = !DILocation(line: 216, column: 76, scope: !722, inlinedAt: !728)
!735 = !DILocation(line: 176, column: 42, scope: !526)
!736 = !DILocation(line: 517, column: 39, scope: !564, inlinedAt: !571)
!737 = !DILocalVariable(name: "self", arg: 1, scope: !738, file: !443, line: 325, type: !444)
!738 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h08ac5d6550dab49aE", scope: !444, file: !443, line: 325, type: !447, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, declaration: !449, retainedNodes: !739)
!739 = !{!737}
!740 = !DILocation(line: 325, column: 25, scope: !738, inlinedAt: !741)
!741 = !DILocation(line: 519, column: 75, scope: !564, inlinedAt: !571)
!742 = !DILocation(line: 181, column: 21, scope: !537)
!743 = !DILocation(line: 1947, column: 15, scope: !646, inlinedAt: !672)
!744 = !DILocation(line: 1207, column: 21, scope: !604, inlinedAt: !642)
!745 = !DILocation(line: 129, column: 9, scope: !712, inlinedAt: !720)
!746 = !DILocation(line: 180, column: 13, scope: !535)
!747 = !DILocalVariable(name: "len", arg: 2, scope: !748, file: !443, line: 517, type: !9)
!748 = distinct !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17h599b0ebb918400c3E", scope: !346, file: !443, line: 517, type: !565, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, declaration: !567, retainedNodes: !749)
!749 = !{!750, !747}
!750 = !DILocalVariable(name: "data", arg: 1, scope: !748, file: !443, line: 517, type: !444)
!751 = !DILocation(line: 517, column: 57, scope: !748, inlinedAt: !752)
!752 = !DILocation(line: 183, column: 20, scope: !539)
!753 = !DILocalVariable(name: "len", arg: 2, scope: !754, file: !246, line: 773, type: !9)
!754 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17h546481a3d3842372E", scope: !35, file: !246, line: 773, type: !574, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, retainedNodes: !755)
!755 = !{!756, !753}
!756 = !DILocalVariable(name: "data", arg: 1, scope: !754, file: !246, line: 773, type: !273)
!757 = !DILocation(line: 773, column: 56, scope: !754, inlinedAt: !758)
!758 = !DILocation(line: 519, column: 38, scope: !748, inlinedAt: !752)
!759 = !DILocalVariable(name: "metadata", arg: 2, scope: !760, file: !582, line: 130, type: !9)
!760 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17hf45cb91e76f529e5E", scope: !583, file: !582, line: 128, type: !584, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, retainedNodes: !761)
!761 = !{!762, !759}
!762 = !DILocalVariable(name: "data_address", arg: 1, scope: !760, file: !582, line: 129, type: !290)
!763 = !DILocation(line: 130, column: 5, scope: !760, inlinedAt: !764)
!764 = !DILocation(line: 774, column: 5, scope: !754, inlinedAt: !758)
!765 = !DILocation(line: 177, column: 9, scope: !526)
!766 = !DILocation(line: 140, column: 9, scope: !730, inlinedAt: !734)
!767 = !DILocalVariable(name: "self", arg: 1, scope: !768, file: !399, line: 95, type: !341)
!768 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h80a21a288df80015E", scope: !341, file: !399, line: 95, type: !769, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !771, retainedNodes: !772)
!769 = !DISubroutineType(types: !770)
!770 = !{!9, !341}
!771 = !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h80a21a288df80015E", scope: !341, file: !399, line: 95, type: !769, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!772 = !{!767}
!773 = !DILocation(line: 95, column: 27, scope: !768, inlinedAt: !774)
!774 = !DILocation(line: 140, column: 20, scope: !730, inlinedAt: !734)
!775 = !DILocation(line: 96, column: 9, scope: !768, inlinedAt: !774)
!776 = !DILocalVariable(name: "addr", arg: 1, scope: !777, file: !246, line: 600, type: !9)
!777 = distinct !DISubprogram(name: "invalid_mut<u8>", linkageName: "_ZN4core3ptr11invalid_mut17hcddfdbefc8481ee3E", scope: !35, file: !246, line: 600, type: !778, scopeLine: 600, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, retainedNodes: !780)
!778 = !DISubroutineType(types: !779)
!779 = !{!273, !9}
!780 = !{!776}
!781 = !DILocation(line: 600, column: 29, scope: !777, inlinedAt: !782)
!782 = !DILocation(line: 216, column: 41, scope: !722, inlinedAt: !728)
!783 = !DILocation(line: 606, column: 14, scope: !777, inlinedAt: !782)
!784 = !DILocalVariable(name: "ptr", arg: 1, scope: !785, file: !443, line: 197, type: !273)
!785 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hfb6bf55586d64c09E", scope: !444, file: !443, line: 197, type: !500, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, declaration: !502, retainedNodes: !786)
!786 = !{!784}
!787 = !DILocation(line: 197, column: 39, scope: !785, inlinedAt: !788)
!788 = !DILocation(line: 216, column: 18, scope: !722, inlinedAt: !728)
!789 = !DILocalVariable(name: "ptr", arg: 1, scope: !790, file: !443, line: 200, type: !273)
!790 = !DILexicalBlockFile(scope: !791, file: !443, discriminator: 0)
!791 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h310bf900fe0bb971E", scope: !509, file: !409, line: 2507, type: !511, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, retainedNodes: !792)
!792 = !{!789}
!793 = !DILocation(line: 200, column: 13, scope: !790, inlinedAt: !794)
!794 = !DILocation(line: 2519, column: 13, scope: !795, inlinedAt: !788)
!795 = !DILexicalBlockFile(scope: !785, file: !409, discriminator: 0)
!796 = !DILocalVariable(name: "self", arg: 1, scope: !797, file: !254, line: 34, type: !273)
!797 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h267dd8cca746e08fE", scope: !255, file: !254, line: 34, type: !271, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, retainedNodes: !798)
!798 = !{!796}
!799 = !DILocation(line: 34, column: 26, scope: !797, inlinedAt: !800)
!800 = !DILocation(line: 200, column: 138, scope: !790, inlinedAt: !794)
!801 = !DILocation(line: 201, column: 13, scope: !785, inlinedAt: !788)
!802 = !DILocation(line: 326, column: 9, scope: !738, inlinedAt: !741)
!803 = !DILocation(line: 773, column: 42, scope: !573, inlinedAt: !579)
!804 = !DILocalVariable(name: "self", arg: 1, scope: !805, file: !254, line: 58, type: !273)
!805 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h44626715ec1f023eE", scope: !255, file: !254, line: 58, type: !288, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !292, retainedNodes: !806)
!806 = !{!804}
!807 = !DILocation(line: 58, column: 26, scope: !805, inlinedAt: !808)
!808 = !DILocation(line: 774, column: 29, scope: !573, inlinedAt: !579)
!809 = !DILocation(line: 59, column: 9, scope: !805, inlinedAt: !808)
!810 = !DILocation(line: 129, column: 5, scope: !581, inlinedAt: !589)
!811 = !DILocation(line: 135, column: 36, scope: !581, inlinedAt: !589)
!812 = !DILocation(line: 135, column: 14, scope: !581, inlinedAt: !589)
!813 = !DILocalVariable(name: "ptr", arg: 1, scope: !814, file: !443, line: 197, type: !480)
!814 = distinct !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h55cc4c0f5b1d9e90E", scope: !346, file: !443, line: 197, type: !815, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, declaration: !817, retainedNodes: !818)
!815 = !DISubroutineType(types: !816)
!816 = !{!346, !480}
!817 = !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h55cc4c0f5b1d9e90E", scope: !346, file: !443, line: 197, type: !815, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !282)
!818 = !{!813}
!819 = !DILocation(line: 197, column: 39, scope: !814, inlinedAt: !820)
!820 = !DILocation(line: 519, column: 18, scope: !564, inlinedAt: !571)
!821 = !DILocalVariable(name: "ptr", arg: 1, scope: !822, file: !443, line: 200, type: !480)
!822 = !DILexicalBlockFile(scope: !823, file: !443, discriminator: 0)
!823 = distinct !DISubprogram(name: "runtime<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17hf021002dce71b6a6E", scope: !509, file: !409, line: 2507, type: !824, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, retainedNodes: !826)
!824 = !DISubroutineType(types: !825)
!825 = !{null, !480}
!826 = !{!821}
!827 = !DILocation(line: 200, column: 13, scope: !822, inlinedAt: !828)
!828 = !DILocation(line: 2519, column: 13, scope: !829, inlinedAt: !820)
!829 = !DILexicalBlockFile(scope: !814, file: !409, discriminator: 0)
!830 = !DILocalVariable(name: "self", arg: 1, scope: !831, file: !254, line: 34, type: !480)
!831 = distinct !DISubprogram(name: "is_null<[u8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h46f2e4b7b28c004cE", scope: !255, file: !254, line: 34, type: !832, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, retainedNodes: !834)
!832 = !DISubroutineType(types: !833)
!833 = !{!259, !480}
!834 = !{!830}
!835 = !DILocation(line: 34, column: 26, scope: !831, inlinedAt: !836)
!836 = !DILocation(line: 200, column: 138, scope: !822, inlinedAt: !828)
!837 = !DILocation(line: 201, column: 13, scope: !814, inlinedAt: !820)
!838 = !DILocation(line: 178, column: 18, scope: !526)
!839 = !DILocation(line: 178, column: 72, scope: !526)
!840 = !DILocation(line: 181, column: 34, scope: !535)
!841 = !DILocation(line: 186, column: 6, scope: !526)
!842 = !DILocation(line: 181, column: 79, scope: !535)
!843 = !DILocation(line: 92, column: 21, scope: !597, inlinedAt: !602)
!844 = !DILocalVariable(name: "self", scope: !845, file: !387, line: 128, type: !718, align: 8)
!845 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h55d2e3f8004cd6f7E", scope: !335, file: !387, line: 128, type: !713, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !716, retainedNodes: !846)
!846 = !{!844}
!847 = !DILocation(line: 128, column: 23, scope: !845, inlinedAt: !848)
!848 = !DILocation(line: 98, column: 29, scope: !597, inlinedAt: !602)
!849 = !DILocalVariable(name: "self", scope: !850, file: !387, line: 139, type: !718, align: 8)
!850 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h0dce5aaedf6de701E", scope: !335, file: !387, line: 139, type: !713, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !731, retainedNodes: !851)
!851 = !{!849}
!852 = !DILocation(line: 139, column: 24, scope: !850, inlinedAt: !853)
!853 = !DILocation(line: 98, column: 44, scope: !597, inlinedAt: !602)
!854 = !DILocalVariable(name: "self", arg: 1, scope: !855, file: !399, line: 95, type: !341)
!855 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h80a21a288df80015E", scope: !341, file: !399, line: 95, type: !769, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !771, retainedNodes: !856)
!856 = !{!854}
!857 = !DILocation(line: 95, column: 27, scope: !855, inlinedAt: !858)
!858 = !DILocation(line: 140, column: 20, scope: !850, inlinedAt: !853)
!859 = !DILocation(line: 1543, column: 9, scope: !591, inlinedAt: !596)
!860 = !DILocation(line: 96, column: 9, scope: !855, inlinedAt: !858)
!861 = !DILocation(line: 98, column: 9, scope: !597, inlinedAt: !602)
!862 = !DILocation(line: 181, column: 31, scope: !535)
!863 = !DILocation(line: 181, column: 56, scope: !535)
!864 = !DILocalVariable(name: "layout", scope: !865, file: !325, line: 169, type: !335, align: 8)
!865 = distinct !DISubprogram(name: "alloc_zeroed", linkageName: "_ZN5alloc5alloc12alloc_zeroed17hd1844e72c5727b4eE", scope: !326, file: !325, line: 169, type: !598, scopeLine: 169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !866)
!866 = !{!864}
!867 = !DILocation(line: 169, column: 28, scope: !865, inlinedAt: !868)
!868 = !DILocation(line: 181, column: 43, scope: !535)
!869 = !DILocalVariable(name: "self", scope: !870, file: !387, line: 128, type: !718, align: 8)
!870 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h55d2e3f8004cd6f7E", scope: !335, file: !387, line: 128, type: !713, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !716, retainedNodes: !871)
!871 = !{!869}
!872 = !DILocation(line: 128, column: 23, scope: !870, inlinedAt: !873)
!873 = !DILocation(line: 170, column: 41, scope: !865, inlinedAt: !868)
!874 = !DILocalVariable(name: "self", scope: !875, file: !387, line: 139, type: !718, align: 8)
!875 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h0dce5aaedf6de701E", scope: !335, file: !387, line: 139, type: !713, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !731, retainedNodes: !876)
!876 = !{!874}
!877 = !DILocation(line: 139, column: 24, scope: !875, inlinedAt: !878)
!878 = !DILocation(line: 170, column: 56, scope: !865, inlinedAt: !868)
!879 = !DILocalVariable(name: "self", arg: 1, scope: !880, file: !399, line: 95, type: !341)
!880 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h80a21a288df80015E", scope: !341, file: !399, line: 95, type: !769, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !771, retainedNodes: !881)
!881 = !{!879}
!882 = !DILocation(line: 95, column: 27, scope: !880, inlinedAt: !883)
!883 = !DILocation(line: 140, column: 20, scope: !875, inlinedAt: !878)
!884 = !DILocation(line: 96, column: 9, scope: !880, inlinedAt: !883)
!885 = !DILocation(line: 170, column: 14, scope: !865, inlinedAt: !868)
!886 = !DILocation(line: 182, column: 40, scope: !537)
!887 = !DILocalVariable(name: "ptr", arg: 1, scope: !888, file: !443, line: 222, type: !273)
!888 = distinct !DISubprogram(name: "new<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$3new17h8a18fdff35c28e3bE", scope: !444, file: !443, line: 222, type: !889, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, declaration: !891, retainedNodes: !892)
!889 = !DISubroutineType(types: !890)
!890 = !{!606, !273}
!891 = !DISubprogram(name: "new<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$3new17h8a18fdff35c28e3bE", scope: !444, file: !443, line: 222, type: !889, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !282)
!892 = !{!887}
!893 = !DILocation(line: 222, column: 22, scope: !888, inlinedAt: !672)
!894 = !DILocalVariable(name: "self", arg: 1, scope: !895, file: !254, line: 34, type: !273)
!895 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h267dd8cca746e08fE", scope: !255, file: !254, line: 34, type: !271, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, retainedNodes: !896)
!896 = !{!894}
!897 = !DILocation(line: 34, column: 26, scope: !895, inlinedAt: !898)
!898 = !DILocation(line: 223, column: 17, scope: !888, inlinedAt: !672)
!899 = !DILocalVariable(name: "ptr", arg: 1, scope: !900, file: !254, line: 36, type: !273)
!900 = distinct !DISubprogram(name: "runtime_impl", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null12runtime_impl17h051134578ffc7e69E", scope: !270, file: !254, line: 36, type: !271, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !901)
!901 = !{!899}
!902 = !DILocation(line: 36, column: 25, scope: !900, inlinedAt: !903)
!903 = !DILocation(line: 51, column: 18, scope: !895, inlinedAt: !898)
!904 = !DILocalVariable(name: "self", arg: 1, scope: !905, file: !254, line: 210, type: !273)
!905 = distinct !DISubprogram(name: "addr<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4addr17h7e94066f8e0b2bbbE", scope: !255, file: !254, line: 210, type: !279, scopeLine: 210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, retainedNodes: !906)
!906 = !{!904}
!907 = !DILocation(line: 210, column: 17, scope: !905, inlinedAt: !908)
!908 = !DILocation(line: 37, column: 17, scope: !900, inlinedAt: !903)
!909 = !DILocalVariable(name: "self", arg: 1, scope: !910, file: !254, line: 58, type: !273)
!910 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h44626715ec1f023eE", scope: !255, file: !254, line: 58, type: !288, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !292, retainedNodes: !911)
!911 = !{!909}
!912 = !DILocation(line: 58, column: 26, scope: !910, inlinedAt: !913)
!913 = !DILocation(line: 214, column: 38, scope: !905, inlinedAt: !908)
!914 = !DILocalVariable(name: "ptr", arg: 1, scope: !915, file: !443, line: 197, type: !273)
!915 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hfb6bf55586d64c09E", scope: !444, file: !443, line: 197, type: !500, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, declaration: !502, retainedNodes: !916)
!916 = !{!914}
!917 = !DILocation(line: 197, column: 39, scope: !915, inlinedAt: !918)
!918 = !DILocation(line: 225, column: 27, scope: !888, inlinedAt: !672)
!919 = !DILocalVariable(name: "ptr", arg: 1, scope: !920, file: !443, line: 200, type: !273)
!920 = !DILexicalBlockFile(scope: !921, file: !443, discriminator: 0)
!921 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h310bf900fe0bb971E", scope: !509, file: !409, line: 2507, type: !511, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, retainedNodes: !922)
!922 = !{!919}
!923 = !DILocation(line: 200, column: 13, scope: !920, inlinedAt: !924)
!924 = !DILocation(line: 2519, column: 13, scope: !925, inlinedAt: !918)
!925 = !DILexicalBlockFile(scope: !915, file: !409, discriminator: 0)
!926 = !DILocalVariable(name: "self", arg: 1, scope: !927, file: !254, line: 34, type: !273)
!927 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h267dd8cca746e08fE", scope: !255, file: !254, line: 34, type: !271, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, retainedNodes: !928)
!928 = !{!926}
!929 = !DILocation(line: 34, column: 26, scope: !927, inlinedAt: !930)
!930 = !DILocation(line: 200, column: 138, scope: !920, inlinedAt: !924)
!931 = !DILocation(line: 214, column: 18, scope: !905, inlinedAt: !908)
!932 = !DILocation(line: 37, column: 13, scope: !900, inlinedAt: !903)
!933 = !DILocation(line: 223, column: 12, scope: !888, inlinedAt: !672)
!934 = !DILocation(line: 227, column: 13, scope: !888, inlinedAt: !672)
!935 = !DILocation(line: 223, column: 9, scope: !888, inlinedAt: !672)
!936 = !DILocation(line: 201, column: 13, scope: !915, inlinedAt: !918)
!937 = !DILocation(line: 225, column: 13, scope: !888, inlinedAt: !672)
!938 = !DILocation(line: 1208, column: 15, scope: !604, inlinedAt: !642)
!939 = !DILocation(line: 1208, column: 9, scope: !604, inlinedAt: !642)
!940 = !DILocation(line: 1210, column: 21, scope: !604, inlinedAt: !642)
!941 = !DILocation(line: 1210, column: 28, scope: !604, inlinedAt: !642)
!942 = !DILocation(line: 1209, column: 18, scope: !604, inlinedAt: !642)
!943 = !DILocation(line: 1209, column: 18, scope: !640, inlinedAt: !642)
!944 = !DILocation(line: 1209, column: 24, scope: !640, inlinedAt: !642)
!945 = !DILocation(line: 1209, column: 28, scope: !604, inlinedAt: !642)
!946 = !DILocation(line: 1948, column: 15, scope: !646, inlinedAt: !672)
!947 = !DILocation(line: 1948, column: 9, scope: !646, inlinedAt: !672)
!948 = !DILocation(line: 1949, column: 16, scope: !646, inlinedAt: !672)
!949 = !DILocation(line: 1949, column: 16, scope: !670, inlinedAt: !672)
!950 = !DILocation(line: 1949, column: 22, scope: !670, inlinedAt: !672)
!951 = !DILocation(line: 1949, column: 45, scope: !646, inlinedAt: !672)
!952 = !DILocation(line: 1950, column: 23, scope: !644, inlinedAt: !672)
!953 = !DILocation(line: 1950, column: 48, scope: !646, inlinedAt: !672)
!954 = !DILocation(line: 182, column: 21, scope: !539)
!955 = !DILocation(line: 182, column: 27, scope: !561)
!956 = !DILocation(line: 517, column: 39, scope: !748, inlinedAt: !752)
!957 = !DILocalVariable(name: "self", arg: 1, scope: !958, file: !443, line: 325, type: !444)
!958 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h08ac5d6550dab49aE", scope: !444, file: !443, line: 325, type: !447, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, declaration: !449, retainedNodes: !959)
!959 = !{!957}
!960 = !DILocation(line: 325, column: 25, scope: !958, inlinedAt: !961)
!961 = !DILocation(line: 519, column: 75, scope: !748, inlinedAt: !752)
!962 = !DILocation(line: 326, column: 9, scope: !958, inlinedAt: !961)
!963 = !DILocation(line: 773, column: 42, scope: !754, inlinedAt: !758)
!964 = !DILocalVariable(name: "self", arg: 1, scope: !965, file: !254, line: 58, type: !273)
!965 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h44626715ec1f023eE", scope: !255, file: !254, line: 58, type: !288, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !292, retainedNodes: !966)
!966 = !{!964}
!967 = !DILocation(line: 58, column: 26, scope: !965, inlinedAt: !968)
!968 = !DILocation(line: 774, column: 29, scope: !754, inlinedAt: !758)
!969 = !DILocation(line: 59, column: 9, scope: !965, inlinedAt: !968)
!970 = !DILocation(line: 129, column: 5, scope: !760, inlinedAt: !764)
!971 = !DILocation(line: 135, column: 36, scope: !760, inlinedAt: !764)
!972 = !DILocation(line: 135, column: 14, scope: !760, inlinedAt: !764)
!973 = !DILocalVariable(name: "ptr", arg: 1, scope: !974, file: !443, line: 197, type: !480)
!974 = distinct !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h55cc4c0f5b1d9e90E", scope: !346, file: !443, line: 197, type: !815, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, declaration: !817, retainedNodes: !975)
!975 = !{!973}
!976 = !DILocation(line: 197, column: 39, scope: !974, inlinedAt: !977)
!977 = !DILocation(line: 519, column: 18, scope: !748, inlinedAt: !752)
!978 = !DILocalVariable(name: "ptr", arg: 1, scope: !979, file: !443, line: 200, type: !480)
!979 = !DILexicalBlockFile(scope: !980, file: !443, discriminator: 0)
!980 = distinct !DISubprogram(name: "runtime<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17hf021002dce71b6a6E", scope: !509, file: !409, line: 2507, type: !824, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, retainedNodes: !981)
!981 = !{!978}
!982 = !DILocation(line: 200, column: 13, scope: !979, inlinedAt: !983)
!983 = !DILocation(line: 2519, column: 13, scope: !984, inlinedAt: !977)
!984 = !DILexicalBlockFile(scope: !974, file: !409, discriminator: 0)
!985 = !DILocalVariable(name: "self", arg: 1, scope: !986, file: !254, line: 34, type: !480)
!986 = distinct !DISubprogram(name: "is_null<[u8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h46f2e4b7b28c004cE", scope: !255, file: !254, line: 34, type: !832, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, retainedNodes: !987)
!987 = !{!985}
!988 = !DILocation(line: 34, column: 26, scope: !986, inlinedAt: !989)
!989 = !DILocation(line: 200, column: 138, scope: !979, inlinedAt: !983)
!990 = !DILocation(line: 201, column: 13, scope: !974, inlinedAt: !977)
!991 = !DILocation(line: 183, column: 17, scope: !539)
!992 = !DILocation(line: 184, column: 13, scope: !526)
!993 = !DILocation(line: 1961, column: 23, scope: !692, inlinedAt: !696)
!994 = distinct !DISubprogram(name: "from_raw<[u8; 8]>", linkageName: "_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17ha320c87f93ad27c4E", scope: !996, file: !995, line: 950, type: !998, scopeLine: 950, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1003, retainedNodes: !1001)
!995 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/boxed.rs", directory: "", checksumkind: CSK_MD5, checksum: "220b829ed773aa995e7e1275cc5f1b0b")
!996 = !DINamespace(name: "{impl#6}", scope: !997)
!997 = !DINamespace(name: "boxed", scope: !327)
!998 = !DISubroutineType(types: !999)
!999 = !{!205, !1000}
!1000 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut [u8; 8]", baseType: !206, size: 64, align: 64, dwarfAddressSpace: 0)
!1001 = !{!1002}
!1002 = !DILocalVariable(name: "raw", arg: 1, scope: !994, file: !995, line: 950, type: !1000)
!1003 = !{!1004}
!1004 = !DITemplateTypeParameter(name: "T", type: !206)
!1005 = !DILocalVariable(name: "alloc", scope: !1006, file: !995, line: 1006, type: !379, align: 1)
!1006 = distinct !DISubprogram(name: "from_raw_in<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$11from_raw_in17hd1f655d882c1fac1E", scope: !1007, file: !995, line: 1006, type: !1008, scopeLine: 1006, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1012, retainedNodes: !1010)
!1007 = !DINamespace(name: "{impl#7}", scope: !997)
!1008 = !DISubroutineType(types: !1009)
!1009 = !{!205, !1000, !379}
!1010 = !{!1011, !1005}
!1011 = !DILocalVariable(name: "raw", arg: 1, scope: !1006, file: !995, line: 1006, type: !1000)
!1012 = !{!1004, !1013}
!1013 = !DITemplateTypeParameter(name: "A", type: !379)
!1014 = !DILocation(line: 1006, column: 50, scope: !1006, inlinedAt: !1015)
!1015 = !DILocation(line: 951, column: 18, scope: !994)
!1016 = !DILocation(line: 950, column: 28, scope: !994)
!1017 = !DILocation(line: 1006, column: 37, scope: !1006, inlinedAt: !1015)
!1018 = !DILocalVariable(name: "ptr", arg: 1, scope: !1019, file: !1020, line: 88, type: !1000)
!1019 = distinct !DISubprogram(name: "new_unchecked<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17hfc343ebb2f793584E", scope: !1021, file: !1020, line: 88, type: !1032, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1003, declaration: !1034, retainedNodes: !1035)
!1020 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/unique.rs", directory: "", checksumkind: CSK_MD5, checksum: "b03d94b280bcfecff8d78a47d618956e")
!1021 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<[u8; 8]>", scope: !1022, file: !2, size: 64, align: 64, elements: !1023, templateParams: !1003, identifier: "57079f3cbe2d0cffdd47add65000cb93")
!1022 = !DINamespace(name: "unique", scope: !35)
!1023 = !{!1024, !1029}
!1024 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !1021, file: !2, baseType: !1025, size: 64, align: 64)
!1025 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<[u8; 8]>", scope: !347, file: !2, size: 64, align: 64, elements: !1026, templateParams: !1003, identifier: "3f920d05121492355591a16a79cc340")
!1026 = !{!1027}
!1027 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !1025, file: !2, baseType: !1028, size: 64, align: 64)
!1028 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const [u8; 8]", baseType: !206, size: 64, align: 64, dwarfAddressSpace: 0)
!1029 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !1021, file: !2, baseType: !1030, align: 8)
!1030 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<[u8; 8]>", scope: !1031, file: !2, align: 8, elements: !23, templateParams: !1003, identifier: "7fbfa8022441f38939d49c57281d5aa3")
!1031 = !DINamespace(name: "marker", scope: !36)
!1032 = !DISubroutineType(types: !1033)
!1033 = !{!1021, !1000}
!1034 = !DISubprogram(name: "new_unchecked<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17hfc343ebb2f793584E", scope: !1021, file: !1020, line: 88, type: !1032, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1003)
!1035 = !{!1018}
!1036 = !DILocation(line: 88, column: 39, scope: !1019, inlinedAt: !1037)
!1037 = !DILocation(line: 1007, column: 22, scope: !1006, inlinedAt: !1015)
!1038 = !DILocalVariable(name: "ptr", arg: 1, scope: !1039, file: !443, line: 197, type: !1000)
!1039 = distinct !DISubprogram(name: "new_unchecked<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17he6ad1d2a1ee7348dE", scope: !1025, file: !443, line: 197, type: !1040, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1003, declaration: !1042, retainedNodes: !1043)
!1040 = !DISubroutineType(types: !1041)
!1041 = !{!1025, !1000}
!1042 = !DISubprogram(name: "new_unchecked<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17he6ad1d2a1ee7348dE", scope: !1025, file: !443, line: 197, type: !1040, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1003)
!1043 = !{!1038}
!1044 = !DILocation(line: 197, column: 39, scope: !1039, inlinedAt: !1045)
!1045 = !DILocation(line: 90, column: 36, scope: !1019, inlinedAt: !1037)
!1046 = !DILocalVariable(name: "ptr", arg: 1, scope: !1047, file: !443, line: 200, type: !1000)
!1047 = !DILexicalBlockFile(scope: !1048, file: !443, discriminator: 0)
!1048 = distinct !DISubprogram(name: "runtime<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h6d3782e24ae733feE", scope: !509, file: !409, line: 2507, type: !1049, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1003, retainedNodes: !1051)
!1049 = !DISubroutineType(types: !1050)
!1050 = !{null, !1000}
!1051 = !{!1046}
!1052 = !DILocation(line: 200, column: 13, scope: !1047, inlinedAt: !1053)
!1053 = !DILocation(line: 2519, column: 13, scope: !1054, inlinedAt: !1045)
!1054 = !DILexicalBlockFile(scope: !1039, file: !409, discriminator: 0)
!1055 = !DILocalVariable(name: "self", arg: 1, scope: !1056, file: !254, line: 34, type: !1000)
!1056 = distinct !DISubprogram(name: "is_null<[u8; 8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h3c46599b5bb70e1bE", scope: !255, file: !254, line: 34, type: !1057, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1003, retainedNodes: !1059)
!1057 = !DISubroutineType(types: !1058)
!1058 = !{!259, !1000}
!1059 = !{!1055}
!1060 = !DILocation(line: 34, column: 26, scope: !1056, inlinedAt: !1061)
!1061 = !DILocation(line: 200, column: 138, scope: !1047, inlinedAt: !1053)
!1062 = !DILocation(line: 201, column: 13, scope: !1039, inlinedAt: !1045)
!1063 = !DILocation(line: 90, column: 18, scope: !1019, inlinedAt: !1037)
!1064 = !DILocation(line: 1007, column: 9, scope: !1006, inlinedAt: !1015)
!1065 = !DILocation(line: 952, column: 6, scope: !994)
!1066 = !{i64 1}
!1067 = distinct !DISubprogram(name: "into_raw<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17hbb09889f8ccebcc9E", scope: !1007, file: !995, line: 1051, type: !1068, scopeLine: 1051, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1012, retainedNodes: !1070)
!1068 = !DISubroutineType(types: !1069)
!1069 = !{!1000, !205}
!1070 = !{!1071}
!1071 = !DILocalVariable(name: "b", arg: 1, scope: !1067, file: !995, line: 1051, type: !205)
!1072 = !DILocation(line: 1051, column: 21, scope: !1067)
!1073 = !DILocalVariable(name: "b", arg: 1, scope: !1074, file: !995, line: 1103, type: !205)
!1074 = distinct !DISubprogram(name: "into_raw_with_allocator<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$23into_raw_with_allocator17h096cbc4b8c4e5734E", scope: !1007, file: !995, line: 1103, type: !1075, scopeLine: 1103, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1012, retainedNodes: !1081)
!1075 = !DISubroutineType(types: !1076)
!1076 = !{!1077, !205}
!1077 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(*mut [u8; 8], alloc::alloc::Global)", file: !2, size: 64, align: 64, elements: !1078, templateParams: !23, identifier: "8261421c82ce2ad47773787c50fec89")
!1078 = !{!1079, !1080}
!1079 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !1077, file: !2, baseType: !1000, size: 64, align: 64)
!1080 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !1077, file: !2, baseType: !379, align: 8, offset: 64)
!1081 = !{!1073, !1082, !1084}
!1082 = !DILocalVariable(name: "leaked", scope: !1083, file: !995, line: 1104, type: !1021, align: 8)
!1083 = distinct !DILexicalBlock(scope: !1074, file: !995, line: 1104, column: 9)
!1084 = !DILocalVariable(name: "alloc", scope: !1083, file: !995, line: 1104, type: !379, align: 1)
!1085 = !DILocation(line: 1103, column: 36, scope: !1074, inlinedAt: !1086)
!1086 = !DILocation(line: 1052, column: 9, scope: !1067)
!1087 = !DILocalVariable(name: "b", arg: 1, scope: !1088, file: !995, line: 1115, type: !205)
!1088 = distinct !DISubprogram(name: "into_unique<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$11into_unique17h9a3053da30e65cc1E", scope: !1007, file: !995, line: 1115, type: !1089, scopeLine: 1115, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1012, retainedNodes: !1095)
!1089 = !DISubroutineType(types: !1090)
!1090 = !{!1091, !205}
!1091 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(core::ptr::unique::Unique<[u8; 8]>, alloc::alloc::Global)", file: !2, size: 64, align: 64, elements: !1092, templateParams: !23, identifier: "46594eee029b2bbaca745fac456633f4")
!1092 = !{!1093, !1094}
!1093 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !1091, file: !2, baseType: !1021, size: 64, align: 64)
!1094 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !1091, file: !2, baseType: !379, align: 8, offset: 64)
!1095 = !{!1087, !1096}
!1096 = !DILocalVariable(name: "alloc", scope: !1097, file: !995, line: 1121, type: !379, align: 1)
!1097 = distinct !DILexicalBlock(scope: !1088, file: !995, line: 1121, column: 9)
!1098 = !DILocation(line: 1115, column: 24, scope: !1088, inlinedAt: !1099)
!1099 = !DILocation(line: 1104, column: 31, scope: !1074, inlinedAt: !1086)
!1100 = !DILocalVariable(name: "src", scope: !1101, file: !246, line: 1146, type: !1108, align: 8)
!1101 = distinct !DISubprogram(name: "read<alloc::alloc::Global>", linkageName: "_ZN4core3ptr4read17hc786aceffd1c09a8E", scope: !35, file: !246, line: 1146, type: !1102, scopeLine: 1146, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1106, retainedNodes: !1105)
!1102 = !DISubroutineType(types: !1103)
!1103 = !{null, !1104}
!1104 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const alloc::alloc::Global", baseType: !379, size: 64, align: 64, dwarfAddressSpace: 0)
!1105 = !{!1100}
!1106 = !{!1107}
!1107 = !DITemplateTypeParameter(name: "T", type: !379)
!1108 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::alloc::Global", baseType: !379, size: 64, align: 64, dwarfAddressSpace: 0)
!1109 = !DILocation(line: 1146, column: 29, scope: !1101, inlinedAt: !1110)
!1110 = !DILocation(line: 1121, column: 30, scope: !1088, inlinedAt: !1099)
!1111 = !DILocalVariable(name: "b", arg: 1, scope: !1112, file: !995, line: 1174, type: !205)
!1112 = distinct !DISubprogram(name: "leak<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$4leak17hc6e77d1cd75ec942E", scope: !1007, file: !995, line: 1174, type: !1113, scopeLine: 1174, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1012, retainedNodes: !1116)
!1113 = !DISubroutineType(types: !1114)
!1114 = !{!1115, !205}
!1115 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut [u8; 8]", baseType: !206, size: 64, align: 64, dwarfAddressSpace: 0)
!1116 = !{!1111}
!1117 = !DILocation(line: 1174, column: 21, scope: !1112, inlinedAt: !1118)
!1118 = !DILocation(line: 1122, column: 23, scope: !1097, inlinedAt: !1099)
!1119 = !DILocalVariable(name: "value", arg: 1, scope: !1120, file: !1121, line: 70, type: !205)
!1120 = distinct !DISubprogram(name: "new<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17h3aec69f1d377ee18E", scope: !1122, file: !1121, line: 70, type: !1126, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !211, declaration: !1128, retainedNodes: !1129)
!1121 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/manually_drop.rs", directory: "", checksumkind: CSK_MD5, checksum: "757172e61d55c773a9468e6d26f74706")
!1122 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ManuallyDrop<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", scope: !1123, file: !2, size: 64, align: 64, elements: !1124, templateParams: !211, identifier: "2075b9cdf4705a4fcfe3f07d2718950f")
!1123 = !DINamespace(name: "manually_drop", scope: !202)
!1124 = !{!1125}
!1125 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !1122, file: !2, baseType: !205, size: 64, align: 64)
!1126 = !DISubroutineType(types: !1127)
!1127 = !{!1122, !205}
!1128 = !DISubprogram(name: "new<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17h3aec69f1d377ee18E", scope: !1122, file: !1121, line: 70, type: !1126, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !211)
!1129 = !{!1119}
!1130 = !DILocation(line: 70, column: 22, scope: !1120, inlinedAt: !1131)
!1131 = !DILocation(line: 1178, column: 24, scope: !1112, inlinedAt: !1118)
!1132 = !DILocation(line: 1104, column: 22, scope: !1083, inlinedAt: !1086)
!1133 = !DILocation(line: 1121, column: 13, scope: !1097, inlinedAt: !1099)
!1134 = !DILocalVariable(name: "self", arg: 1, scope: !1135, file: !1121, line: 152, type: !1142)
!1135 = distinct !DISubprogram(name: "deref<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN91_$LT$core..mem..manually_drop..ManuallyDrop$LT$T$GT$$u20$as$u20$core..ops..deref..Deref$GT$5deref17h8086b5822c627c76E", scope: !1136, file: !1121, line: 152, type: !1137, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !211, retainedNodes: !1141)
!1136 = !DINamespace(name: "{impl#2}", scope: !1123)
!1137 = !DISubroutineType(types: !1138)
!1138 = !{!1139, !1140}
!1139 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::boxed::Box<[u8; 8], alloc::alloc::Global>", baseType: !205, size: 64, align: 64, dwarfAddressSpace: 0)
!1140 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", baseType: !1122, size: 64, align: 64, dwarfAddressSpace: 0)
!1141 = !{!1134}
!1142 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", baseType: !1122, size: 64, align: 64, dwarfAddressSpace: 0)
!1143 = !DILocation(line: 152, column: 14, scope: !1135, inlinedAt: !1131)
!1144 = !DILocalVariable(name: "self", scope: !1145, file: !1020, line: 106, type: !1021, align: 8)
!1145 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h709d806d961189b2E", scope: !1021, file: !1020, line: 106, type: !1146, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1003, declaration: !1148, retainedNodes: !1149)
!1146 = !DISubroutineType(types: !1147)
!1147 = !{!1000, !1021}
!1148 = !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h709d806d961189b2E", scope: !1021, file: !1020, line: 106, type: !1146, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1003)
!1149 = !{!1144}
!1150 = !DILocation(line: 106, column: 25, scope: !1145, inlinedAt: !1151)
!1151 = !DILocation(line: 1178, column: 52, scope: !1112, inlinedAt: !1118)
!1152 = !DILocation(line: 1104, column: 14, scope: !1083, inlinedAt: !1086)
!1153 = !DILocalVariable(name: "pointer", arg: 1, scope: !1154, file: !1020, line: 194, type: !1025)
!1154 = distinct !DISubprogram(name: "from<[u8; 8]>", linkageName: "_ZN119_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..non_null..NonNull$LT$T$GT$$GT$$GT$4from17hcfe99703c06cca79E", scope: !1155, file: !1020, line: 194, type: !1156, scopeLine: 194, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1003, retainedNodes: !1158)
!1155 = !DINamespace(name: "{impl#11}", scope: !1022)
!1156 = !DISubroutineType(types: !1157)
!1157 = !{!1021, !1025}
!1158 = !{!1153}
!1159 = !DILocation(line: 194, column: 13, scope: !1154, inlinedAt: !1160)
!1160 = !DILocation(line: 184, column: 9, scope: !1161, inlinedAt: !1167)
!1161 = distinct !DISubprogram(name: "from<[u8; 8]>", linkageName: "_ZN95_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17h7e8d90b237c07aa5E", scope: !1162, file: !1020, line: 183, type: !1163, scopeLine: 183, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1003, retainedNodes: !1165)
!1162 = !DINamespace(name: "{impl#10}", scope: !1022)
!1163 = !DISubroutineType(types: !1164)
!1164 = !{!1021, !1115}
!1165 = !{!1166}
!1166 = !DILocalVariable(name: "reference", arg: 1, scope: !1161, file: !1020, line: 183, type: !1000)
!1167 = !DILocation(line: 1122, column: 10, scope: !1097, inlinedAt: !1099)
!1168 = !DILocalVariable(name: "self", scope: !1169, file: !1020, line: 106, type: !1021, align: 8)
!1169 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h709d806d961189b2E", scope: !1021, file: !1020, line: 106, type: !1146, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1003, declaration: !1148, retainedNodes: !1170)
!1170 = !{!1168}
!1171 = !DILocation(line: 106, column: 25, scope: !1169, inlinedAt: !1172)
!1172 = !DILocation(line: 1105, column: 17, scope: !1083, inlinedAt: !1086)
!1173 = !DILocalVariable(name: "self", arg: 1, scope: !1174, file: !443, line: 325, type: !1025)
!1174 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h3941f9b00ae46f88E", scope: !1025, file: !443, line: 325, type: !1175, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1003, declaration: !1177, retainedNodes: !1178)
!1175 = !DISubroutineType(types: !1176)
!1176 = !{!1000, !1025}
!1177 = !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h3941f9b00ae46f88E", scope: !1025, file: !443, line: 325, type: !1175, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1003)
!1178 = !{!1173}
!1179 = !DILocation(line: 325, column: 25, scope: !1174, inlinedAt: !1180)
!1180 = !DILocation(line: 107, column: 22, scope: !1169, inlinedAt: !1172)
!1181 = !DILocation(line: 71, column: 9, scope: !1120, inlinedAt: !1131)
!1182 = !DILocalVariable(name: "self", arg: 1, scope: !1183, file: !443, line: 325, type: !1025)
!1183 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h3941f9b00ae46f88E", scope: !1025, file: !443, line: 325, type: !1175, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1003, declaration: !1177, retainedNodes: !1184)
!1184 = !{!1182}
!1185 = !DILocation(line: 325, column: 25, scope: !1183, inlinedAt: !1186)
!1186 = !DILocation(line: 107, column: 22, scope: !1145, inlinedAt: !1151)
!1187 = !DILocation(line: 326, column: 9, scope: !1183, inlinedAt: !1186)
!1188 = !DILocation(line: 183, column: 13, scope: !1161, inlinedAt: !1167)
!1189 = !DILocalVariable(name: "reference", arg: 1, scope: !1190, file: !443, line: 809, type: !1000)
!1190 = distinct !DISubprogram(name: "from<[u8; 8]>", linkageName: "_ZN98_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17hbff36f7c16b43d6eE", scope: !1191, file: !443, line: 809, type: !1192, scopeLine: 809, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1003, retainedNodes: !1194)
!1191 = !DINamespace(name: "{impl#17}", scope: !347)
!1192 = !DISubroutineType(types: !1193)
!1193 = !{!1025, !1115}
!1194 = !{!1189}
!1195 = !DILocation(line: 809, column: 13, scope: !1190, inlinedAt: !1196)
!1196 = !DILocation(line: 184, column: 20, scope: !1161, inlinedAt: !1167)
!1197 = !DILocation(line: 811, column: 18, scope: !1190, inlinedAt: !1196)
!1198 = !DILocation(line: 326, column: 9, scope: !1174, inlinedAt: !1180)
!1199 = !DILocation(line: 1105, column: 9, scope: !1083, inlinedAt: !1086)
!1200 = !DILocation(line: 1053, column: 6, scope: !1067)
!1201 = distinct !DISubprogram(name: "deallocate", linkageName: "_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h0db473d0562383b3E", scope: !357, file: !325, line: 250, type: !1202, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1204)
!1202 = !DISubroutineType(types: !1203)
!1203 = !{null, !378, !444, !335}
!1204 = !{!1205, !1206, !1207}
!1205 = !DILocalVariable(name: "self", arg: 1, scope: !1201, file: !325, line: 250, type: !378)
!1206 = !DILocalVariable(name: "ptr", arg: 2, scope: !1201, file: !325, line: 250, type: !444)
!1207 = !DILocalVariable(name: "layout", arg: 3, scope: !1201, file: !325, line: 250, type: !335)
!1208 = !DILocation(line: 250, column: 26, scope: !1201)
!1209 = !DILocation(line: 250, column: 33, scope: !1201)
!1210 = !DILocalVariable(name: "self", arg: 1, scope: !1211, file: !443, line: 325, type: !444)
!1211 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h08ac5d6550dab49aE", scope: !444, file: !443, line: 325, type: !447, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, declaration: !449, retainedNodes: !1212)
!1212 = !{!1210}
!1213 = !DILocation(line: 325, column: 25, scope: !1211, inlinedAt: !1214)
!1214 = !DILocation(line: 254, column: 34, scope: !1201)
!1215 = !DILocation(line: 250, column: 51, scope: !1201)
!1216 = !DILocalVariable(name: "self", arg: 1, scope: !1217, file: !387, line: 128, type: !718)
!1217 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h55d2e3f8004cd6f7E", scope: !335, file: !387, line: 128, type: !713, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !716, retainedNodes: !1218)
!1218 = !{!1216}
!1219 = !DILocation(line: 128, column: 23, scope: !1217, inlinedAt: !1220)
!1220 = !DILocation(line: 251, column: 19, scope: !1201)
!1221 = !DILocation(line: 251, column: 12, scope: !1201)
!1222 = !DILocation(line: 251, column: 9, scope: !1201)
!1223 = !DILocation(line: 326, column: 9, scope: !1211, inlinedAt: !1214)
!1224 = !DILocalVariable(name: "ptr", arg: 1, scope: !1225, file: !325, line: 116, type: !273)
!1225 = distinct !DISubprogram(name: "dealloc", linkageName: "_ZN5alloc5alloc7dealloc17h8042a09da82a5fceE", scope: !326, file: !325, line: 116, type: !1226, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1228)
!1226 = !DISubroutineType(types: !1227)
!1227 = !{null, !273, !335}
!1228 = !{!1224, !1229}
!1229 = !DILocalVariable(name: "layout", scope: !1225, file: !325, line: 116, type: !335, align: 8)
!1230 = !DILocation(line: 116, column: 23, scope: !1225, inlinedAt: !1231)
!1231 = !DILocation(line: 254, column: 22, scope: !1201)
!1232 = !DILocation(line: 254, column: 44, scope: !1201)
!1233 = !DILocation(line: 116, column: 37, scope: !1225, inlinedAt: !1231)
!1234 = !DILocalVariable(name: "self", scope: !1235, file: !387, line: 128, type: !718, align: 8)
!1235 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h55d2e3f8004cd6f7E", scope: !335, file: !387, line: 128, type: !713, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !716, retainedNodes: !1236)
!1236 = !{!1234}
!1237 = !DILocation(line: 128, column: 23, scope: !1235, inlinedAt: !1238)
!1238 = !DILocation(line: 117, column: 41, scope: !1225, inlinedAt: !1231)
!1239 = !DILocalVariable(name: "self", scope: !1240, file: !387, line: 139, type: !718, align: 8)
!1240 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h0dce5aaedf6de701E", scope: !335, file: !387, line: 139, type: !713, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !731, retainedNodes: !1241)
!1241 = !{!1239}
!1242 = !DILocation(line: 139, column: 24, scope: !1240, inlinedAt: !1243)
!1243 = !DILocation(line: 117, column: 56, scope: !1225, inlinedAt: !1231)
!1244 = !DILocalVariable(name: "self", arg: 1, scope: !1245, file: !399, line: 95, type: !341)
!1245 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h80a21a288df80015E", scope: !341, file: !399, line: 95, type: !769, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !771, retainedNodes: !1246)
!1246 = !{!1244}
!1247 = !DILocation(line: 95, column: 27, scope: !1245, inlinedAt: !1248)
!1248 = !DILocation(line: 140, column: 20, scope: !1240, inlinedAt: !1243)
!1249 = !DILocation(line: 96, column: 9, scope: !1245, inlinedAt: !1248)
!1250 = !DILocation(line: 117, column: 14, scope: !1225, inlinedAt: !1231)
!1251 = !DILocation(line: 256, column: 6, scope: !1201)
!1252 = distinct !DISubprogram(name: "drop<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h4bf56f552e32bb63E", scope: !1253, file: !995, line: 1227, type: !1254, scopeLine: 1227, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1012, retainedNodes: !1257)
!1253 = !DINamespace(name: "{impl#8}", scope: !997)
!1254 = !DISubroutineType(types: !1255)
!1255 = !{null, !1256}
!1256 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::boxed::Box<[u8; 8], alloc::alloc::Global>", baseType: !205, size: 64, align: 64, dwarfAddressSpace: 0)
!1257 = !{!1258, !1259, !1261}
!1258 = !DILocalVariable(name: "self", arg: 1, scope: !1252, file: !995, line: 1227, type: !1256)
!1259 = !DILocalVariable(name: "ptr", scope: !1260, file: !995, line: 1230, type: !1021, align: 8)
!1260 = distinct !DILexicalBlock(scope: !1252, file: !995, line: 1230, column: 9)
!1261 = !DILocalVariable(name: "layout", scope: !1262, file: !995, line: 1233, type: !335, align: 8)
!1262 = distinct !DILexicalBlock(scope: !1260, file: !995, line: 1233, column: 13)
!1263 = !DILocation(line: 1227, column: 13, scope: !1252)
!1264 = !DILocation(line: 1233, column: 17, scope: !1262)
!1265 = !DILocalVariable(name: "self", arg: 1, scope: !1266, file: !387, line: 128, type: !718)
!1266 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h55d2e3f8004cd6f7E", scope: !335, file: !387, line: 128, type: !713, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !716, retainedNodes: !1267)
!1267 = !{!1265}
!1268 = !DILocation(line: 128, column: 23, scope: !1266, inlinedAt: !1269)
!1269 = !DILocation(line: 1234, column: 23, scope: !1262)
!1270 = !DILocalVariable(name: "self", arg: 1, scope: !1271, file: !443, line: 325, type: !444)
!1271 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h08ac5d6550dab49aE", scope: !444, file: !443, line: 325, type: !447, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, declaration: !449, retainedNodes: !1272)
!1272 = !{!1270}
!1273 = !DILocation(line: 325, column: 25, scope: !1271, inlinedAt: !1274)
!1274 = !DILocation(line: 142, column: 60, scope: !1275, inlinedAt: !1288)
!1275 = distinct !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17h21269c46585ad4a8E", scope: !1021, file: !1020, line: 139, type: !1276, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1284, declaration: !1283, retainedNodes: !1286)
!1276 = !DISubroutineType(types: !1277)
!1277 = !{!1278, !1021}
!1278 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<u8>", scope: !1022, file: !2, size: 64, align: 64, elements: !1279, templateParams: !282, identifier: "9f4a21bc1f200edf4d7a824b1100c8dd")
!1279 = !{!1280, !1281}
!1280 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !1278, file: !2, baseType: !444, size: 64, align: 64)
!1281 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !1278, file: !2, baseType: !1282, align: 8)
!1282 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<u8>", scope: !1031, file: !2, align: 8, elements: !23, templateParams: !282, identifier: "74c925ef05305f202bb19a00dc87a715")
!1283 = !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17h21269c46585ad4a8E", scope: !1021, file: !1020, line: 139, type: !1276, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1284)
!1284 = !{!1004, !1285}
!1285 = !DITemplateTypeParameter(name: "U", type: !140)
!1286 = !{!1287}
!1287 = !DILocalVariable(name: "self", scope: !1275, file: !1020, line: 139, type: !1021, align: 8)
!1288 = !DILocation(line: 1235, column: 50, scope: !1262)
!1289 = !DILocalVariable(name: "unique", scope: !1290, file: !443, line: 796, type: !1278, align: 8)
!1290 = distinct !DISubprogram(name: "from<u8>", linkageName: "_ZN119_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..unique..Unique$LT$T$GT$$GT$$GT$4from17hba22d73211493a7fE", scope: !1291, file: !443, line: 796, type: !1292, scopeLine: 796, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, retainedNodes: !1294)
!1291 = !DINamespace(name: "{impl#16}", scope: !347)
!1292 = !DISubroutineType(types: !1293)
!1293 = !{!444, !1278}
!1294 = !{!1289}
!1295 = !DILocation(line: 796, column: 13, scope: !1290, inlinedAt: !1296)
!1296 = !DILocation(line: 1235, column: 35, scope: !1262)
!1297 = !DILocalVariable(name: "self", scope: !1298, file: !1020, line: 106, type: !1278, align: 8)
!1298 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hc22d2f3d7e88ef02E", scope: !1278, file: !1020, line: 106, type: !1299, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, declaration: !1301, retainedNodes: !1302)
!1299 = !DISubroutineType(types: !1300)
!1300 = !{!273, !1278}
!1301 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hc22d2f3d7e88ef02E", scope: !1278, file: !1020, line: 106, type: !1299, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !282)
!1302 = !{!1297}
!1303 = !DILocation(line: 106, column: 25, scope: !1298, inlinedAt: !1304)
!1304 = !DILocation(line: 799, column: 48, scope: !1290, inlinedAt: !1296)
!1305 = !DILocalVariable(name: "self", arg: 1, scope: !1306, file: !443, line: 325, type: !444)
!1306 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h08ac5d6550dab49aE", scope: !444, file: !443, line: 325, type: !447, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, declaration: !449, retainedNodes: !1307)
!1307 = !{!1305}
!1308 = !DILocation(line: 325, column: 25, scope: !1306, inlinedAt: !1309)
!1309 = !DILocation(line: 107, column: 22, scope: !1298, inlinedAt: !1304)
!1310 = !DILocation(line: 1230, column: 13, scope: !1260)
!1311 = !DILocalVariable(name: "self", scope: !1312, file: !1020, line: 106, type: !1021, align: 8)
!1312 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h709d806d961189b2E", scope: !1021, file: !1020, line: 106, type: !1146, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1003, declaration: !1148, retainedNodes: !1313)
!1313 = !{!1311}
!1314 = !DILocation(line: 106, column: 25, scope: !1312, inlinedAt: !1315)
!1315 = !DILocation(line: 1233, column: 52, scope: !1260)
!1316 = !DILocation(line: 139, column: 26, scope: !1275, inlinedAt: !1288)
!1317 = !DILocation(line: 1230, column: 19, scope: !1252)
!1318 = !DILocalVariable(name: "self", arg: 1, scope: !1319, file: !443, line: 325, type: !1025)
!1319 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h3941f9b00ae46f88E", scope: !1025, file: !443, line: 325, type: !1175, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1003, declaration: !1177, retainedNodes: !1320)
!1320 = !{!1318}
!1321 = !DILocation(line: 325, column: 25, scope: !1319, inlinedAt: !1322)
!1322 = !DILocation(line: 107, column: 22, scope: !1312, inlinedAt: !1315)
!1323 = !DILocalVariable(name: "self", arg: 1, scope: !1324, file: !443, line: 448, type: !1025)
!1324 = distinct !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h1a89e8ddd0d34555E", scope: !1025, file: !443, line: 448, type: !1325, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1284, declaration: !1327, retainedNodes: !1328)
!1325 = !DISubroutineType(types: !1326)
!1326 = !{!444, !1025}
!1327 = !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h1a89e8ddd0d34555E", scope: !1025, file: !443, line: 448, type: !1325, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1284)
!1328 = !{!1323}
!1329 = !DILocation(line: 448, column: 26, scope: !1324, inlinedAt: !1330)
!1330 = !DILocation(line: 142, column: 53, scope: !1275, inlinedAt: !1288)
!1331 = !DILocalVariable(name: "self", arg: 1, scope: !1332, file: !443, line: 325, type: !1025)
!1332 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h3941f9b00ae46f88E", scope: !1025, file: !443, line: 325, type: !1175, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1003, declaration: !1177, retainedNodes: !1333)
!1333 = !{!1331}
!1334 = !DILocation(line: 325, column: 25, scope: !1332, inlinedAt: !1335)
!1335 = !DILocation(line: 450, column: 46, scope: !1324, inlinedAt: !1330)
!1336 = !DILocation(line: 1233, column: 48, scope: !1260)
!1337 = !DILocalVariable(name: "t", arg: 1, scope: !1338, file: !387, line: 197, type: !1028)
!1338 = distinct !DISubprogram(name: "for_value_raw<[u8; 8]>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17hb3588c638f0c1a5fE", scope: !335, file: !387, line: 197, type: !1339, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1003, declaration: !1341, retainedNodes: !1342)
!1339 = !DISubroutineType(types: !1340)
!1340 = !{!335, !1028}
!1341 = !DISubprogram(name: "for_value_raw<[u8; 8]>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17hb3588c638f0c1a5fE", scope: !335, file: !387, line: 197, type: !1339, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1003)
!1342 = !{!1337, !1343, !1345}
!1343 = !DILocalVariable(name: "size", scope: !1344, file: !387, line: 199, type: !9, align: 8)
!1344 = distinct !DILexicalBlock(scope: !1338, file: !387, line: 199, column: 9)
!1345 = !DILocalVariable(name: "align", scope: !1344, file: !387, line: 199, type: !9, align: 8)
!1346 = !DILocation(line: 197, column: 50, scope: !1338, inlinedAt: !1347)
!1347 = !DILocation(line: 1233, column: 26, scope: !1260)
!1348 = !DILocalVariable(name: "val", arg: 1, scope: !1349, file: !201, line: 392, type: !1028)
!1349 = distinct !DISubprogram(name: "size_of_val_raw<[u8; 8]>", linkageName: "_ZN4core3mem15size_of_val_raw17h69456c53b1e505c2E", scope: !202, file: !201, line: 392, type: !1350, scopeLine: 392, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1003, retainedNodes: !1352)
!1350 = !DISubroutineType(types: !1351)
!1351 = !{!9, !1028}
!1352 = !{!1348}
!1353 = !DILocation(line: 392, column: 48, scope: !1349, inlinedAt: !1354)
!1354 = !DILocation(line: 199, column: 39, scope: !1338, inlinedAt: !1347)
!1355 = !DILocalVariable(name: "val", arg: 1, scope: !1356, file: !201, line: 534, type: !1028)
!1356 = distinct !DISubprogram(name: "align_of_val_raw<[u8; 8]>", linkageName: "_ZN4core3mem16align_of_val_raw17he8e8f14382fef4a4E", scope: !202, file: !201, line: 534, type: !1350, scopeLine: 534, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1003, retainedNodes: !1357)
!1357 = !{!1355}
!1358 = !DILocation(line: 534, column: 49, scope: !1356, inlinedAt: !1359)
!1359 = !DILocation(line: 199, column: 64, scope: !1338, inlinedAt: !1347)
!1360 = !DILocation(line: 394, column: 14, scope: !1349, inlinedAt: !1354)
!1361 = !DILocation(line: 536, column: 14, scope: !1356, inlinedAt: !1359)
!1362 = !DILocation(line: 199, column: 38, scope: !1338, inlinedAt: !1347)
!1363 = !DILocation(line: 199, column: 14, scope: !1344, inlinedAt: !1347)
!1364 = !DILocalVariable(name: "size", arg: 1, scope: !1365, file: !387, line: 118, type: !9)
!1365 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h7f8546b281f93a2fE", scope: !335, file: !387, line: 118, type: !388, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !390, retainedNodes: !1366)
!1366 = !{!1364, !1367}
!1367 = !DILocalVariable(name: "align", arg: 2, scope: !1365, file: !387, line: 118, type: !9)
!1368 = !DILocation(line: 118, column: 51, scope: !1365, inlinedAt: !1369)
!1369 = !DILocation(line: 201, column: 18, scope: !1344, inlinedAt: !1347)
!1370 = !DILocation(line: 199, column: 20, scope: !1344, inlinedAt: !1347)
!1371 = !DILocation(line: 118, column: 64, scope: !1365, inlinedAt: !1369)
!1372 = !DILocalVariable(name: "align", arg: 1, scope: !1373, file: !399, line: 77, type: !9)
!1373 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h604575e81ab78e08E", scope: !341, file: !399, line: 77, type: !400, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !402, retainedNodes: !1374)
!1374 = !{!1372}
!1375 = !DILocation(line: 77, column: 39, scope: !1373, inlinedAt: !1376)
!1376 = !DILocation(line: 120, column: 40, scope: !1365, inlinedAt: !1369)
!1377 = !DILocalVariable(name: "align", arg: 1, scope: !1378, file: !399, line: 80, type: !9)
!1378 = !DILexicalBlockFile(scope: !1379, file: !399, discriminator: 0)
!1379 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !410, file: !409, line: 2507, type: !412, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1380)
!1380 = !{!1377}
!1381 = !DILocation(line: 80, column: 13, scope: !1378, inlinedAt: !1382)
!1382 = !DILocation(line: 2519, column: 13, scope: !1383, inlinedAt: !1376)
!1383 = !DILexicalBlockFile(scope: !1373, file: !409, discriminator: 0)
!1384 = !DILocalVariable(name: "self", arg: 1, scope: !1385, file: !420, line: 1267, type: !9)
!1385 = !DILexicalBlockFile(scope: !1386, file: !420, discriminator: 0)
!1386 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !423, file: !422, line: 2169, type: !425, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1387)
!1387 = !{!1384}
!1388 = !DILocation(line: 1267, column: 5, scope: !1385, inlinedAt: !1389)
!1389 = !DILocation(line: 82, column: 41, scope: !1378, inlinedAt: !1382)
!1390 = !DILocalVariable(name: "self", arg: 1, scope: !1391, file: !420, line: 1267, type: !9)
!1391 = !DILexicalBlockFile(scope: !1392, file: !420, discriminator: 0)
!1392 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !423, file: !422, line: 106, type: !433, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1393)
!1393 = !{!1390}
!1394 = !DILocation(line: 1267, column: 5, scope: !1391, inlinedAt: !1395)
!1395 = !DILocation(line: 2170, column: 18, scope: !1386, inlinedAt: !1389)
!1396 = !DILocation(line: 120, column: 18, scope: !1365, inlinedAt: !1369)
!1397 = !DILocation(line: 129, column: 9, scope: !1266, inlinedAt: !1269)
!1398 = !DILocation(line: 1234, column: 16, scope: !1262)
!1399 = !DILocation(line: 1234, column: 13, scope: !1262)
!1400 = !DILocation(line: 450, column: 41, scope: !1324, inlinedAt: !1330)
!1401 = !DILocalVariable(name: "ptr", arg: 1, scope: !1402, file: !443, line: 197, type: !273)
!1402 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hfb6bf55586d64c09E", scope: !444, file: !443, line: 197, type: !500, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, declaration: !502, retainedNodes: !1403)
!1403 = !{!1401}
!1404 = !DILocation(line: 197, column: 39, scope: !1402, inlinedAt: !1405)
!1405 = !DILocation(line: 450, column: 18, scope: !1324, inlinedAt: !1330)
!1406 = !DILocalVariable(name: "ptr", arg: 1, scope: !1407, file: !443, line: 200, type: !273)
!1407 = !DILexicalBlockFile(scope: !1408, file: !443, discriminator: 0)
!1408 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h310bf900fe0bb971E", scope: !509, file: !409, line: 2507, type: !511, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, retainedNodes: !1409)
!1409 = !{!1406}
!1410 = !DILocation(line: 200, column: 13, scope: !1407, inlinedAt: !1411)
!1411 = !DILocation(line: 2519, column: 13, scope: !1412, inlinedAt: !1405)
!1412 = !DILexicalBlockFile(scope: !1402, file: !409, discriminator: 0)
!1413 = !DILocalVariable(name: "self", arg: 1, scope: !1414, file: !254, line: 34, type: !273)
!1414 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h267dd8cca746e08fE", scope: !255, file: !254, line: 34, type: !271, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, retainedNodes: !1415)
!1415 = !{!1413}
!1416 = !DILocation(line: 34, column: 26, scope: !1414, inlinedAt: !1417)
!1417 = !DILocation(line: 200, column: 138, scope: !1407, inlinedAt: !1411)
!1418 = !DILocation(line: 201, column: 13, scope: !1402, inlinedAt: !1405)
!1419 = !DILocation(line: 326, column: 9, scope: !1271, inlinedAt: !1274)
!1420 = !DILocalVariable(name: "ptr", arg: 1, scope: !1421, file: !1020, line: 88, type: !273)
!1421 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h1a2044bca9093d30E", scope: !1278, file: !1020, line: 88, type: !1422, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, declaration: !1424, retainedNodes: !1425)
!1422 = !DISubroutineType(types: !1423)
!1423 = !{!1278, !273}
!1424 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h1a2044bca9093d30E", scope: !1278, file: !1020, line: 88, type: !1422, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !282)
!1425 = !{!1420}
!1426 = !DILocation(line: 88, column: 39, scope: !1421, inlinedAt: !1427)
!1427 = !DILocation(line: 142, column: 18, scope: !1275, inlinedAt: !1288)
!1428 = !DILocalVariable(name: "ptr", arg: 1, scope: !1429, file: !443, line: 197, type: !273)
!1429 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hfb6bf55586d64c09E", scope: !444, file: !443, line: 197, type: !500, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, declaration: !502, retainedNodes: !1430)
!1430 = !{!1428}
!1431 = !DILocation(line: 197, column: 39, scope: !1429, inlinedAt: !1432)
!1432 = !DILocation(line: 90, column: 36, scope: !1421, inlinedAt: !1427)
!1433 = !DILocalVariable(name: "ptr", arg: 1, scope: !1434, file: !443, line: 200, type: !273)
!1434 = !DILexicalBlockFile(scope: !1435, file: !443, discriminator: 0)
!1435 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h310bf900fe0bb971E", scope: !509, file: !409, line: 2507, type: !511, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, retainedNodes: !1436)
!1436 = !{!1433}
!1437 = !DILocation(line: 200, column: 13, scope: !1434, inlinedAt: !1438)
!1438 = !DILocation(line: 2519, column: 13, scope: !1439, inlinedAt: !1432)
!1439 = !DILexicalBlockFile(scope: !1429, file: !409, discriminator: 0)
!1440 = !DILocalVariable(name: "self", arg: 1, scope: !1441, file: !254, line: 34, type: !273)
!1441 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h267dd8cca746e08fE", scope: !255, file: !254, line: 34, type: !271, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, retainedNodes: !1442)
!1442 = !{!1440}
!1443 = !DILocation(line: 34, column: 26, scope: !1441, inlinedAt: !1444)
!1444 = !DILocation(line: 200, column: 138, scope: !1434, inlinedAt: !1438)
!1445 = !DILocation(line: 201, column: 13, scope: !1429, inlinedAt: !1432)
!1446 = !DILocation(line: 326, column: 9, scope: !1306, inlinedAt: !1309)
!1447 = !DILocalVariable(name: "ptr", arg: 1, scope: !1448, file: !443, line: 197, type: !273)
!1448 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hfb6bf55586d64c09E", scope: !444, file: !443, line: 197, type: !500, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, declaration: !502, retainedNodes: !1449)
!1449 = !{!1447}
!1450 = !DILocation(line: 197, column: 39, scope: !1448, inlinedAt: !1451)
!1451 = !DILocation(line: 799, column: 18, scope: !1290, inlinedAt: !1296)
!1452 = !DILocalVariable(name: "ptr", arg: 1, scope: !1453, file: !443, line: 200, type: !273)
!1453 = !DILexicalBlockFile(scope: !1454, file: !443, discriminator: 0)
!1454 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h310bf900fe0bb971E", scope: !509, file: !409, line: 2507, type: !511, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, retainedNodes: !1455)
!1455 = !{!1452}
!1456 = !DILocation(line: 200, column: 13, scope: !1453, inlinedAt: !1457)
!1457 = !DILocation(line: 2519, column: 13, scope: !1458, inlinedAt: !1451)
!1458 = !DILexicalBlockFile(scope: !1448, file: !409, discriminator: 0)
!1459 = !DILocalVariable(name: "self", arg: 1, scope: !1460, file: !254, line: 34, type: !273)
!1460 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h267dd8cca746e08fE", scope: !255, file: !254, line: 34, type: !271, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, retainedNodes: !1461)
!1461 = !{!1459}
!1462 = !DILocation(line: 34, column: 26, scope: !1460, inlinedAt: !1463)
!1463 = !DILocation(line: 200, column: 138, scope: !1453, inlinedAt: !1457)
!1464 = !DILocation(line: 201, column: 13, scope: !1448, inlinedAt: !1451)
!1465 = !DILocation(line: 1235, column: 17, scope: !1262)
!1466 = !DILocation(line: 1238, column: 6, scope: !1252)
!1467 = distinct !DISubprogram(name: "main", linkageName: "_ZN35b56_strchr_return_derived_alias_uaf4main17hc2faa606465da79bE", scope: !1469, file: !1468, line: 5, type: !21, scopeLine: 5, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !30, templateParams: !23, retainedNodes: !1470)
!1468 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "083dc893c19cb3cfc920d9a4f49dcd34")
!1469 = !DINamespace(name: "b56_strchr_return_derived_alias_uaf", scope: null)
!1470 = !{!1471, !1473}
!1471 = !DILocalVariable(name: "base", scope: !1472, file: !1468, line: 6, type: !1000, align: 8)
!1472 = distinct !DILexicalBlock(scope: !1467, file: !1468, line: 6, column: 5)
!1473 = !DILocalVariable(name: "returned", scope: !1474, file: !1468, line: 8, type: !260, align: 8)
!1474 = distinct !DILexicalBlock(scope: !1472, file: !1468, line: 8, column: 9)
!1475 = !DILocation(line: 6, column: 39, scope: !1467)
!1476 = !DILocation(line: 6, column: 30, scope: !1467)
!1477 = !DILocalVariable(name: "x", arg: 1, scope: !1478, file: !995, line: 215, type: !206)
!1478 = distinct !DISubprogram(name: "new<[u8; 8]>", linkageName: "_ZN5alloc5boxed12Box$LT$T$GT$3new17h75060b3db9984053E", scope: !1479, file: !995, line: 215, type: !1480, scopeLine: 215, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1003, retainedNodes: !1482)
!1479 = !DINamespace(name: "{impl#0}", scope: !997)
!1480 = !DISubroutineType(types: !1481)
!1481 = !{!205, !206}
!1482 = !{!1477}
!1483 = !DILocation(line: 215, column: 16, scope: !1478, inlinedAt: !1484)
!1484 = distinct !DILocation(line: 6, column: 30, scope: !1467)
!1485 = !DILocation(line: 217, column: 9, scope: !1478, inlinedAt: !1484)
!1486 = !DILocation(line: 215, column: 5, scope: !1478, inlinedAt: !1484)
!1487 = !DILocation(line: 217, column: 18, scope: !1478, inlinedAt: !1484)
!1488 = !DILocation(line: 6, column: 16, scope: !1467)
!1489 = !DILocation(line: 6, column: 9, scope: !1472)
!1490 = !DILocalVariable(name: "self", arg: 1, scope: !1491, file: !254, line: 58, type: !1000)
!1491 = distinct !DISubprogram(name: "cast<[u8; 8], i8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h005d828011ae9492E", scope: !255, file: !254, line: 58, type: !1492, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1495, retainedNodes: !1494)
!1492 = !DISubroutineType(types: !1493)
!1493 = !{!260, !1000}
!1494 = !{!1490}
!1495 = !{!1004, !1496}
!1496 = !DITemplateTypeParameter(name: "U", type: !261)
!1497 = !DILocation(line: 58, column: 26, scope: !1491, inlinedAt: !1498)
!1498 = distinct !DILocation(line: 8, column: 31, scope: !1472)
!1499 = !DILocation(line: 8, column: 24, scope: !1472)
!1500 = !DILocation(line: 8, column: 13, scope: !1474)
!1501 = !DILocation(line: 9, column: 13, scope: !1474)
!1502 = !DILocation(line: 9, column: 12, scope: !1474)
!1503 = !DILocation(line: 12, column: 23, scope: !1474)
!1504 = !DILocation(line: 12, column: 18, scope: !1474)
!1505 = !DILocation(line: 10, column: 18, scope: !1474)
!1506 = !DILocation(line: 10, column: 13, scope: !1474)
!1507 = !DILocation(line: 11, column: 23, scope: !1474)
!1508 = !DILocation(line: 11, column: 13, scope: !1474)
!1509 = !DILocation(line: 14, column: 2, scope: !1467)
