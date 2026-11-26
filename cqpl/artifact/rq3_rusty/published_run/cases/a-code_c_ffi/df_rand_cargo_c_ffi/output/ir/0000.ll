; ModuleID = '/tmp/project/target/debug/deps/df_rand_cargo-8306a8de607acdc5.ll'
source_filename = "5e3anxf6657e8zh4"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::fmt::Arguments<'_>" = type { { ptr, i64 }, { ptr, i64 }, { ptr, i64 } }
%"core::ptr::metadata::PtrRepr<[u8]>" = type { [2 x i64] }
%"core::alloc::AllocError" = type {}
%"core::result::Result<core::convert::Infallible, core::alloc::AllocError>::Err" = type { %"core::alloc::AllocError" }
%"alloc::alloc::Global" = type {}
%"core::marker::PhantomData<i32>" = type {}
%"core::marker::PhantomData<u8>" = type {}

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h77433f0fa67136e0E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h5ba107b1b0c401f3E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hb6df5df667f1b294E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hb6df5df667f1b294E" }>, align 8, !dbg !0
@alloc_91c7fa63c3cfeaa3c795652d5cf060e4 = private unnamed_addr constant <{ [12 x i8] }> <{ [12 x i8] c"invalid args" }>, align 1
@alloc_560206a49c61adca6f3f0639a12632eb = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_91c7fa63c3cfeaa3c795652d5cf060e4, [8 x i8] c"\0C\00\00\00\00\00\00\00" }>, align 8
@alloc_513570631223a12912d85da2bec3b15a = private unnamed_addr constant <{}> zeroinitializer, align 8
@alloc_33f8616dbd09cdbee3a04bcce5733bbd = private unnamed_addr constant <{ [75 x i8] }> <{ [75 x i8] c"/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/fmt/mod.rs" }>, align 1
@alloc_9045ad2aab67df252f84709a62d3063f = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_33f8616dbd09cdbee3a04bcce5733bbd, [16 x i8] c"K\00\00\00\00\00\00\005\01\00\00\0D\00\00\00" }>, align 8
@__rust_no_alloc_shim_is_unstable = external global i8
@alloc_3ba7eeeabd3d9c4a56f56d0cfe62277d = private unnamed_addr constant <{ [11 x i8] }> <{ [11 x i8] c"src/main.rs" }>, align 1
@alloc_dfa959c290d21345ec9966d3b151c455 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_3ba7eeeabd3d9c4a56f56d0cfe62277d, [16 x i8] c"\0B\00\00\00\00\00\00\00\15\00\00\00\13\00\00\00" }>, align 8
@str.1 = internal constant [48 x i8] c"attempt to calculate the remainder with overflow"
@alloc_49a1e817e911805af64bbc7efb390101 = private unnamed_addr constant <{ [1 x i8] }> <{ [1 x i8] c"\0A" }>, align 1
@alloc_4ed11f17954caf7854f80f02ae34907e = private unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_513570631223a12912d85da2bec3b15a, [8 x i8] zeroinitializer, ptr @alloc_49a1e817e911805af64bbc7efb390101, [8 x i8] c"\01\00\00\00\00\00\00\00" }>, align 8
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: noinline nonlazybind uwtable
define internal void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h163d59cedc1c2da8E(ptr %f) unnamed_addr #0 !dbg !118 {
start:
  %result.dbg.spill = alloca {}, align 1
  %f.dbg.spill = alloca ptr, align 8
  %dummy.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !131, metadata !DIExpression()), !dbg !139
  store ptr %f, ptr %f.dbg.spill, align 8, !dbg !139
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !125, metadata !DIExpression()), !dbg !141
  call void @llvm.dbg.declare(metadata ptr %result.dbg.spill, metadata !126, metadata !DIExpression()), !dbg !142
  call void @_ZN4core3ops8function6FnOnce9call_once17h4be82d35efb15529E(ptr %f), !dbg !143
  call void asm sideeffect "", "~{memory}"(), !dbg !144, !srcloc !145
  ret void, !dbg !146
}

; Function Attrs: nonlazybind uwtable
define hidden i64 @_ZN3std2rt10lang_start17h0bfe1f10f3865d91E(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !dbg !147 {
start:
  %v.dbg.spill = alloca i64, align 8
  %sigpipe.dbg.spill = alloca i8, align 1
  %argv.dbg.spill = alloca ptr, align 8
  %argc.dbg.spill = alloca i64, align 8
  %main.dbg.spill = alloca ptr, align 8
  %_8 = alloca ptr, align 8
  %_5 = alloca i64, align 8
  store ptr %main, ptr %main.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %main.dbg.spill, metadata !155, metadata !DIExpression()), !dbg !161
  store i64 %argc, ptr %argc.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %argc.dbg.spill, metadata !156, metadata !DIExpression()), !dbg !162
  store ptr %argv, ptr %argv.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %argv.dbg.spill, metadata !157, metadata !DIExpression()), !dbg !163
  store i8 %sigpipe, ptr %sigpipe.dbg.spill, align 1
  call void @llvm.dbg.declare(metadata ptr %sigpipe.dbg.spill, metadata !158, metadata !DIExpression()), !dbg !164
  store ptr %main, ptr %_8, align 8, !dbg !165
  %0 = call i64 @_ZN3std2rt19lang_start_internal17h7a7eedd630d50e0eE(ptr align 1 %_8, ptr align 8 @vtable.0, i64 %argc, ptr %argv, i8 %sigpipe), !dbg !166
  store i64 %0, ptr %_5, align 8, !dbg !166
  %v = load i64, ptr %_5, align 8, !dbg !167, !noundef !23
  store i64 %v, ptr %v.dbg.spill, align 8, !dbg !167
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill, metadata !159, metadata !DIExpression()), !dbg !168
  ret i64 %v, !dbg !169
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hb6df5df667f1b294E"(ptr align 8 %_1) unnamed_addr #2 !dbg !170 {
start:
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca i8, align 1
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !176, metadata !DIExpression(DW_OP_deref)), !dbg !177
  %_4 = load ptr, ptr %_1, align 8, !dbg !178, !nonnull !23, !noundef !23
  call void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h163d59cedc1c2da8E(ptr %_4), !dbg !179
  %self = call i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h001c07025abede19E"(), !dbg !179
  store i8 %self, ptr %self.dbg.spill, align 1, !dbg !179
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !180, metadata !DIExpression()), !dbg !198
  store ptr %self.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !179
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !200, metadata !DIExpression()), !dbg !209
  %_0 = zext i8 %self to i32, !dbg !211
  ret i32 %_0, !dbg !212
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3fmt9Arguments6new_v117h997f800f61ef2b13E(ptr sret(%"core::fmt::Arguments<'_>") align 8 %_0, ptr align 8 %pieces.0, i64 %pieces.1, ptr align 8 %args.0, i64 %args.1) unnamed_addr #2 !dbg !213 {
start:
  %pieces.dbg.spill1 = alloca { ptr, i64 }, align 8
  %args.dbg.spill = alloca { ptr, i64 }, align 8
  %pieces.dbg.spill = alloca { ptr, i64 }, align 8
  %_16 = alloca { ptr, i64 }, align 8
  %_14 = alloca { ptr, i64 }, align 8
  %_12 = alloca %"core::fmt::Arguments<'_>", align 8
  %_3 = alloca i8, align 1
  %0 = getelementptr inbounds { ptr, i64 }, ptr %pieces.dbg.spill, i32 0, i32 0
  store ptr %pieces.0, ptr %0, align 8
  %1 = getelementptr inbounds { ptr, i64 }, ptr %pieces.dbg.spill, i32 0, i32 1
  store i64 %pieces.1, ptr %1, align 8
  call void @llvm.dbg.declare(metadata ptr %pieces.dbg.spill, metadata !342, metadata !DIExpression()), !dbg !344
  %2 = getelementptr inbounds { ptr, i64 }, ptr %args.dbg.spill, i32 0, i32 0
  store ptr %args.0, ptr %2, align 8
  %3 = getelementptr inbounds { ptr, i64 }, ptr %args.dbg.spill, i32 0, i32 1
  store i64 %args.1, ptr %3, align 8
  call void @llvm.dbg.declare(metadata ptr %args.dbg.spill, metadata !343, metadata !DIExpression()), !dbg !345
  %_4 = icmp ult i64 %pieces.1, %args.1, !dbg !346
  br i1 %_4, label %bb1, label %bb2, !dbg !346

bb2:                                              ; preds = %start
  %_9 = add i64 %args.1, 1, !dbg !347
  %_7 = icmp ugt i64 %pieces.1, %_9, !dbg !348
  %4 = zext i1 %_7 to i8, !dbg !346
  store i8 %4, ptr %_3, align 1, !dbg !346
  br label %bb3, !dbg !346

bb1:                                              ; preds = %start
  store i8 1, ptr %_3, align 1, !dbg !346
  br label %bb3, !dbg !346

bb3:                                              ; preds = %bb1, %bb2
  %5 = load i8, ptr %_3, align 1, !dbg !346, !range !349, !noundef !23
  %6 = trunc i8 %5 to i1, !dbg !346
  br i1 %6, label %bb4, label %bb5, !dbg !346

bb5:                                              ; preds = %bb3
  store ptr null, ptr %_14, align 8, !dbg !350
  %7 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !351
  store ptr %pieces.0, ptr %7, align 8, !dbg !351
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !351
  store i64 %pieces.1, ptr %8, align 8, !dbg !351
  %9 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !351
  %10 = load ptr, ptr %9, align 8, !dbg !351, !align !352, !noundef !23
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !351
  %12 = load i64, ptr %11, align 8, !dbg !351
  %13 = getelementptr inbounds %"core::fmt::Arguments<'_>", ptr %_0, i32 0, i32 2, !dbg !351
  %14 = getelementptr inbounds { ptr, i64 }, ptr %13, i32 0, i32 0, !dbg !351
  store ptr %10, ptr %14, align 8, !dbg !351
  %15 = getelementptr inbounds { ptr, i64 }, ptr %13, i32 0, i32 1, !dbg !351
  store i64 %12, ptr %15, align 8, !dbg !351
  %16 = getelementptr inbounds %"core::fmt::Arguments<'_>", ptr %_0, i32 0, i32 1, !dbg !351
  %17 = getelementptr inbounds { ptr, i64 }, ptr %16, i32 0, i32 0, !dbg !351
  store ptr %args.0, ptr %17, align 8, !dbg !351
  %18 = getelementptr inbounds { ptr, i64 }, ptr %16, i32 0, i32 1, !dbg !351
  store i64 %args.1, ptr %18, align 8, !dbg !351
  ret void, !dbg !353

bb4:                                              ; preds = %bb3
  %19 = getelementptr inbounds { ptr, i64 }, ptr %pieces.dbg.spill1, i32 0, i32 0, !dbg !354
  store ptr @alloc_560206a49c61adca6f3f0639a12632eb, ptr %19, align 8, !dbg !354
  %20 = getelementptr inbounds { ptr, i64 }, ptr %pieces.dbg.spill1, i32 0, i32 1, !dbg !354
  store i64 1, ptr %20, align 8, !dbg !354
  call void @llvm.dbg.declare(metadata ptr %pieces.dbg.spill1, metadata !355, metadata !DIExpression()), !dbg !361
  store ptr null, ptr %_16, align 8, !dbg !365
  %21 = getelementptr inbounds { ptr, i64 }, ptr %_12, i32 0, i32 0, !dbg !366
  store ptr @alloc_560206a49c61adca6f3f0639a12632eb, ptr %21, align 8, !dbg !366
  %22 = getelementptr inbounds { ptr, i64 }, ptr %_12, i32 0, i32 1, !dbg !366
  store i64 1, ptr %22, align 8, !dbg !366
  %23 = getelementptr inbounds { ptr, i64 }, ptr %_16, i32 0, i32 0, !dbg !366
  %24 = load ptr, ptr %23, align 8, !dbg !366, !align !352, !noundef !23
  %25 = getelementptr inbounds { ptr, i64 }, ptr %_16, i32 0, i32 1, !dbg !366
  %26 = load i64, ptr %25, align 8, !dbg !366
  %27 = getelementptr inbounds %"core::fmt::Arguments<'_>", ptr %_12, i32 0, i32 2, !dbg !366
  %28 = getelementptr inbounds { ptr, i64 }, ptr %27, i32 0, i32 0, !dbg !366
  store ptr %24, ptr %28, align 8, !dbg !366
  %29 = getelementptr inbounds { ptr, i64 }, ptr %27, i32 0, i32 1, !dbg !366
  store i64 %26, ptr %29, align 8, !dbg !366
  %30 = getelementptr inbounds %"core::fmt::Arguments<'_>", ptr %_12, i32 0, i32 1, !dbg !366
  %31 = getelementptr inbounds { ptr, i64 }, ptr %30, i32 0, i32 0, !dbg !366
  store ptr @alloc_513570631223a12912d85da2bec3b15a, ptr %31, align 8, !dbg !366
  %32 = getelementptr inbounds { ptr, i64 }, ptr %30, i32 0, i32 1, !dbg !366
  store i64 0, ptr %32, align 8, !dbg !366
  call void @_ZN4core9panicking9panic_fmt17he18bda85bf9a5cefE(ptr align 8 %_12, ptr align 8 @alloc_9045ad2aab67df252f84709a62d3063f) #13, !dbg !367
  unreachable, !dbg !367
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h5ba107b1b0c401f3E"(ptr %_1) unnamed_addr #2 !dbg !368 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !377, metadata !DIExpression()), !dbg !382
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !378, metadata !DIExpression()), !dbg !382
  %0 = load ptr, ptr %_1, align 8, !dbg !382, !nonnull !23, !noundef !23
  %_0 = call i32 @_ZN4core3ops8function6FnOnce9call_once17h6ef1f59e18aba47cE(ptr %0), !dbg !382
  ret i32 %_0, !dbg !382
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3ops8function6FnOnce9call_once17h4be82d35efb15529E(ptr %_1) unnamed_addr #2 !dbg !383 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !385, metadata !DIExpression()), !dbg !389
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !386, metadata !DIExpression()), !dbg !389
  call void %_1(), !dbg !389
  ret void, !dbg !389
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_ZN4core3ops8function6FnOnce9call_once17h6ef1f59e18aba47cE(ptr %0) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !390 {
start:
  %1 = alloca { ptr, i32 }, align 8
  %_2 = alloca {}, align 1
  %_1 = alloca ptr, align 8
  store ptr %0, ptr %_1, align 8
  call void @llvm.dbg.declare(metadata ptr %_1, metadata !394, metadata !DIExpression()), !dbg !396
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !395, metadata !DIExpression()), !dbg !396
  %_0 = invoke i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hb6df5df667f1b294E"(ptr align 8 %_1)
          to label %bb1 unwind label %cleanup, !dbg !396

bb3:                                              ; preds = %cleanup
  %2 = load ptr, ptr %1, align 8, !dbg !396, !noundef !23
  %3 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1, !dbg !396
  %4 = load i32, ptr %3, align 8, !dbg !396, !noundef !23
  %5 = insertvalue { ptr, i32 } poison, ptr %2, 0, !dbg !396
  %6 = insertvalue { ptr, i32 } %5, i32 %4, 1, !dbg !396
  resume { ptr, i32 } %6, !dbg !396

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
  ret i32 %_0, !dbg !396
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr49drop_in_place$LT$alloc..boxed..Box$LT$i32$GT$$GT$17h4f37e5cc95bdf990E"(ptr align 8 %_1) unnamed_addr #1 personality ptr @rust_eh_personality !dbg !397 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !404, metadata !DIExpression()), !dbg !407
  %_6 = load ptr, ptr %_1, align 8, !dbg !407, !noundef !23
  br label %bb3, !dbg !407

bb3:                                              ; preds = %start
  call void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h416908a0579f086cE"(ptr align 8 %_1), !dbg !407
  ret void, !dbg !407

bb4:                                              ; No predecessors!
  invoke void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h416908a0579f086cE"(ptr align 8 %_1) #14
          to label %bb1 unwind label %terminate, !dbg !407

terminate:                                        ; preds = %bb4
  %1 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %2 = extractvalue { ptr, i32 } %1, 0
  %3 = extractvalue { ptr, i32 } %1, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #15, !dbg !407
  unreachable, !dbg !407

bb1:                                              ; preds = %bb4
  %4 = load ptr, ptr %0, align 8, !dbg !407, !noundef !23
  %5 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !407
  %6 = load i32, ptr %5, align 8, !dbg !407, !noundef !23
  %7 = insertvalue { ptr, i32 } poison, ptr %4, 0, !dbg !407
  %8 = insertvalue { ptr, i32 } %7, i32 %6, 1, !dbg !407
  resume { ptr, i32 } %8, !dbg !407
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h77433f0fa67136e0E"(ptr align 8 %_1) unnamed_addr #2 !dbg !408 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !412, metadata !DIExpression()), !dbg !415
  ret void, !dbg !415
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h001c07025abede19E"() unnamed_addr #2 !dbg !416 {
start:
  %_1.dbg.spill = alloca {}, align 1
  %self.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !421, metadata !DIExpression()), !dbg !423
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !422, metadata !DIExpression()), !dbg !423
  ret i8 0, !dbg !424
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @_ZN5alloc5alloc15exchange_malloc17hbdf60a65bac026eaE(i64 %size, i64 %align) unnamed_addr #2 !dbg !425 {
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
  store ptr @alloc_513570631223a12912d85da2bec3b15a, ptr %self.dbg.spill, align 8, !dbg !458
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !483, metadata !DIExpression()), !dbg !458
  store i64 %size, ptr %size.dbg.spill, align 8, !dbg !458
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !433, metadata !DIExpression()), !dbg !486
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !487, metadata !DIExpression()), !dbg !495
  store i64 %align, ptr %align.dbg.spill, align 8, !dbg !458
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !434, metadata !DIExpression()), !dbg !497
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !494, metadata !DIExpression()), !dbg !498
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !499, metadata !DIExpression()), !dbg !506
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !508, metadata !DIExpression()), !dbg !517
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !520, metadata !DIExpression()), !dbg !531
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !533, metadata !DIExpression()), !dbg !539
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !435, metadata !DIExpression()), !dbg !541
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !484, metadata !DIExpression()), !dbg !542
  call void @llvm.dbg.declare(metadata ptr %self, metadata !543, metadata !DIExpression()), !dbg !553
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !562
  store i64 %size, ptr %0, align 8, !dbg !562
  store i64 %align, ptr %layout, align 8, !dbg !562
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !563
  %2 = load i64, ptr %1, align 8, !dbg !563, !range !564, !noundef !23
  %3 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !563
  %4 = load i64, ptr %3, align 8, !dbg !563, !noundef !23
  %5 = call { ptr, i64 } @_ZN5alloc5alloc6Global10alloc_impl17h84d23f5659828c4dE(ptr align 1 @alloc_513570631223a12912d85da2bec3b15a, i64 %2, i64 %4, i1 zeroext false), !dbg !563
  store { ptr, i64 } %5, ptr %_4, align 8, !dbg !563
  %6 = load ptr, ptr %_4, align 8, !dbg !565, !noundef !23
  %7 = ptrtoint ptr %6 to i64, !dbg !565
  %8 = icmp eq i64 %7, 0, !dbg !565
  %_5 = select i1 %8, i64 1, i64 0, !dbg !565
  %9 = icmp eq i64 %_5, 0, !dbg !566
  br i1 %9, label %bb3, label %bb1, !dbg !566

bb3:                                              ; preds = %start
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_4, i32 0, i32 0, !dbg !567
  %ptr.0 = load ptr, ptr %10, align 8, !dbg !567, !nonnull !23, !noundef !23
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_4, i32 0, i32 1, !dbg !567
  %ptr.1 = load i64, ptr %11, align 8, !dbg !567, !noundef !23
  %12 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill, i32 0, i32 0, !dbg !567
  store ptr %ptr.0, ptr %12, align 8, !dbg !567
  %13 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill, i32 0, i32 1, !dbg !567
  store i64 %ptr.1, ptr %13, align 8, !dbg !567
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !446, metadata !DIExpression()), !dbg !568
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !560, metadata !DIExpression()), !dbg !569
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !570, metadata !DIExpression()), !dbg !576
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !578, metadata !DIExpression()), !dbg !588
  %14 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill1, i32 0, i32 0, !dbg !590
  store ptr %ptr.0, ptr %14, align 8, !dbg !590
  %15 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill1, i32 0, i32 1, !dbg !590
  store i64 %ptr.1, ptr %15, align 8, !dbg !590
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill1, metadata !591, metadata !DIExpression()), !dbg !599
  store ptr %ptr.0, ptr %ptr.dbg.spill2, align 8, !dbg !601
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !602, metadata !DIExpression()), !dbg !608
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !610, metadata !DIExpression()), !dbg !618
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !621, metadata !DIExpression()), !dbg !627
  store ptr %ptr.0, ptr %self, align 8, !dbg !629
  %_16 = load ptr, ptr %self, align 8, !dbg !630, !noundef !23
  ret ptr %_16, !dbg !631

bb1:                                              ; preds = %start
  %16 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !632
  %17 = load i64, ptr %16, align 8, !dbg !632, !range !564, !noundef !23
  %18 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !632
  %19 = load i64, ptr %18, align 8, !dbg !632, !noundef !23
  call void @_ZN5alloc5alloc18handle_alloc_error17h2f9582cde13fb799E(i64 %17, i64 %19) #13, !dbg !632
  unreachable, !dbg !632

bb2:                                              ; No predecessors!
  unreachable, !dbg !565
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, i64 } @_ZN5alloc5alloc6Global10alloc_impl17h84d23f5659828c4dE(ptr align 1 %self, i64 %layout.0, i64 %layout.1, i1 zeroext %zeroed) unnamed_addr #2 !dbg !633 {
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
  call void @llvm.dbg.declare(metadata ptr %residual.dbg.spill, metadata !647, metadata !DIExpression()), !dbg !669
  store i64 0, ptr %len.dbg.spill, align 8, !dbg !670
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !677, metadata !DIExpression()), !dbg !670
  store i64 0, ptr %len.dbg.spill1, align 8, !dbg !679
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill1, metadata !685, metadata !DIExpression()), !dbg !679
  store i64 0, ptr %metadata.dbg.spill, align 8, !dbg !687
  call void @llvm.dbg.declare(metadata ptr %metadata.dbg.spill, metadata !696, metadata !DIExpression()), !dbg !687
  store ptr @__rust_no_alloc_shim_is_unstable, ptr %src.dbg.spill, align 8, !dbg !698
  call void @llvm.dbg.declare(metadata ptr %src.dbg.spill, metadata !703, metadata !DIExpression()), !dbg !698
  call void @llvm.dbg.declare(metadata ptr %err.dbg.spill, metadata !711, metadata !DIExpression()), !dbg !748
  call void @llvm.dbg.declare(metadata ptr %e.dbg.spill, metadata !750, metadata !DIExpression()), !dbg !778
  call void @llvm.dbg.declare(metadata ptr %residual.dbg.spill2, metadata !780, metadata !DIExpression()), !dbg !798
  call void @llvm.dbg.declare(metadata ptr %e.dbg.spill3, metadata !794, metadata !DIExpression()), !dbg !800
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !801, metadata !DIExpression()), !dbg !810
  store ptr %self, ptr %self.dbg.spill, align 8, !dbg !810
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !638, metadata !DIExpression()), !dbg !812
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0, !dbg !810
  store i64 %layout.0, ptr %1, align 8, !dbg !810
  %2 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1, !dbg !810
  store i64 %layout.1, ptr %2, align 8, !dbg !810
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !639, metadata !DIExpression()), !dbg !813
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !810
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !814, metadata !DIExpression()), !dbg !822
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill4, align 8, !dbg !810
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill4, metadata !824, metadata !DIExpression()), !dbg !830
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill5, align 8, !dbg !810
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill5, metadata !832, metadata !DIExpression()), !dbg !836
  %3 = zext i1 %zeroed to i8, !dbg !810
  store i8 %3, ptr %zeroed.dbg.spill, align 1, !dbg !810
  call void @llvm.dbg.declare(metadata ptr %zeroed.dbg.spill, metadata !640, metadata !DIExpression()), !dbg !838
  call void @llvm.dbg.declare(metadata ptr %data, metadata !676, metadata !DIExpression()), !dbg !839
  call void @llvm.dbg.declare(metadata ptr %data, metadata !840, metadata !DIExpression()), !dbg !843
  call void @llvm.dbg.declare(metadata ptr %raw_ptr, metadata !643, metadata !DIExpression()), !dbg !845
  call void @llvm.dbg.declare(metadata ptr %self6, metadata !775, metadata !DIExpression()), !dbg !846
  call void @llvm.dbg.declare(metadata ptr %self7, metadata !745, metadata !DIExpression()), !dbg !847
  store i64 %layout.1, ptr %size.dbg.spill, align 8, !dbg !848
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !641, metadata !DIExpression()), !dbg !849
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !850, metadata !DIExpression()), !dbg !854
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !856, metadata !DIExpression()), !dbg !860
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !862, metadata !DIExpression()), !dbg !866
  %4 = icmp eq i64 %layout.1, 0, !dbg !868
  br i1 %4, label %bb2, label %bb1, !dbg !868

bb2:                                              ; preds = %start
  store i64 %layout.0, ptr %self.dbg.spill8, align 8, !dbg !869
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !870, metadata !DIExpression()), !dbg !876
  store i64 %layout.0, ptr %_18, align 8, !dbg !878
  %_19 = load i64, ptr %_18, align 8, !dbg !878, !range !564, !noundef !23
  %_20 = icmp uge i64 %_19, 1, !dbg !878
  %_21 = icmp ule i64 %_19, -9223372036854775808, !dbg !878
  %_22 = and i1 %_20, %_21, !dbg !878
  call void @llvm.assume(i1 %_22), !dbg !878
  store i64 %_19, ptr %addr.dbg.spill, align 8, !dbg !878
  call void @llvm.dbg.declare(metadata ptr %addr.dbg.spill, metadata !879, metadata !DIExpression()), !dbg !884
  %ptr = inttoptr i64 %_19 to ptr, !dbg !886
  store ptr %ptr, ptr %ptr.dbg.spill, align 8, !dbg !886
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !887, metadata !DIExpression()), !dbg !890
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !892, metadata !DIExpression()), !dbg !896
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !899, metadata !DIExpression()), !dbg !902
  store ptr %ptr, ptr %data, align 8, !dbg !904
  %_27 = load ptr, ptr %data, align 8, !dbg !905, !noundef !23
  store ptr %_27, ptr %data.dbg.spill, align 8, !dbg !905
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !684, metadata !DIExpression()), !dbg !906
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !907, metadata !DIExpression()), !dbg !914
  store ptr %_27, ptr %data_address.dbg.spill, align 8, !dbg !916
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill, metadata !695, metadata !DIExpression()), !dbg !917
  store ptr %_27, ptr %_30, align 8, !dbg !918
  %5 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 1, !dbg !918
  store i64 0, ptr %5, align 8, !dbg !918
  %6 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 0, !dbg !919
  %7 = load ptr, ptr %6, align 8, !dbg !919, !noundef !23
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 1, !dbg !919
  %9 = load i64, ptr %8, align 8, !dbg !919, !noundef !23
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 0, !dbg !919
  store ptr %7, ptr %10, align 8, !dbg !919
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 1, !dbg !919
  store i64 %9, ptr %11, align 8, !dbg !919
  %12 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 0, !dbg !919
  %ptr.0 = load ptr, ptr %12, align 8, !dbg !919, !noundef !23
  %13 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 1, !dbg !919
  %ptr.1 = load i64, ptr %13, align 8, !dbg !919, !noundef !23
  %14 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill9, i32 0, i32 0, !dbg !919
  store ptr %ptr.0, ptr %14, align 8, !dbg !919
  %15 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill9, i32 0, i32 1, !dbg !919
  store i64 %ptr.1, ptr %15, align 8, !dbg !919
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !920, metadata !DIExpression()), !dbg !926
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !928, metadata !DIExpression()), !dbg !934
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !937, metadata !DIExpression()), !dbg !942
  %16 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 0, !dbg !944
  store ptr %ptr.0, ptr %16, align 8, !dbg !944
  %17 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 1, !dbg !944
  store i64 %ptr.1, ptr %17, align 8, !dbg !944
  %18 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 0, !dbg !945
  %19 = load ptr, ptr %18, align 8, !dbg !945, !nonnull !23, !noundef !23
  %20 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 1, !dbg !945
  %21 = load i64, ptr %20, align 8, !dbg !945, !noundef !23
  %22 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !945
  store ptr %19, ptr %22, align 8, !dbg !945
  %23 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !945
  store i64 %21, ptr %23, align 8, !dbg !945
  br label %bb10, !dbg !946

bb1:                                              ; preds = %start
  br i1 %zeroed, label %bb3, label %bb4, !dbg !947

bb10:                                             ; preds = %bb9, %bb7, %bb2
  %24 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !948
  %25 = load ptr, ptr %24, align 8, !dbg !948, !noundef !23
  %26 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !948
  %27 = load i64, ptr %26, align 8, !dbg !948
  %28 = insertvalue { ptr, i64 } poison, ptr %25, 0, !dbg !948
  %29 = insertvalue { ptr, i64 } %28, i64 %27, 1, !dbg !948
  ret { ptr, i64 } %29, !dbg !948

bb4:                                              ; preds = %bb1
  store i64 %layout.1, ptr %layout.dbg.spill10, align 8, !dbg !949
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill10, metadata !709, metadata !DIExpression()), !dbg !950
  store ptr %layout.dbg.spill10, ptr %self.ref0.dbg.spill11, align 8, !dbg !949
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill11, metadata !951, metadata !DIExpression()), !dbg !954
  store ptr %layout.dbg.spill10, ptr %self.ref0.dbg.spill12, align 8, !dbg !949
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill12, metadata !956, metadata !DIExpression()), !dbg !959
  store i64 %layout.0, ptr %layout.dbg.spill13, align 8, !dbg !949
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill13, metadata !709, metadata !DIExpression()), !dbg !950
  store ptr %layout.dbg.spill13, ptr %self.ref0.dbg.spill14, align 8, !dbg !949
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill14, metadata !951, metadata !DIExpression()), !dbg !954
  store ptr %layout.dbg.spill13, ptr %self.ref0.dbg.spill15, align 8, !dbg !949
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill15, metadata !956, metadata !DIExpression()), !dbg !959
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill13, metadata !961, metadata !DIExpression()), !dbg !964
  %30 = load volatile i8, ptr @__rust_no_alloc_shim_is_unstable, align 1, !dbg !966
  store i8 %30, ptr %0, align 1, !dbg !966
  %_40 = load i8, ptr %0, align 1, !dbg !966, !noundef !23
  store i64 %layout.0, ptr %_44, align 8, !dbg !967
  %_45 = load i64, ptr %_44, align 8, !dbg !967, !range !564, !noundef !23
  %_46 = icmp uge i64 %_45, 1, !dbg !967
  %_47 = icmp ule i64 %_45, -9223372036854775808, !dbg !967
  %_48 = and i1 %_46, %_47, !dbg !967
  call void @llvm.assume(i1 %_48), !dbg !967
  %31 = call ptr @__rust_alloc(i64 %layout.1, i64 %_45) #16, !dbg !968
  store ptr %31, ptr %raw_ptr, align 8, !dbg !968
  br label %bb5, !dbg !969

bb3:                                              ; preds = %bb1
  store i64 %layout.1, ptr %layout.dbg.spill16, align 8, !dbg !970
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill16, metadata !971, metadata !DIExpression()), !dbg !974
  store ptr %layout.dbg.spill16, ptr %self.ref0.dbg.spill17, align 8, !dbg !970
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill17, metadata !976, metadata !DIExpression()), !dbg !979
  store ptr %layout.dbg.spill16, ptr %self.ref0.dbg.spill18, align 8, !dbg !970
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill18, metadata !981, metadata !DIExpression()), !dbg !984
  store i64 %layout.0, ptr %layout.dbg.spill19, align 8, !dbg !970
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill19, metadata !971, metadata !DIExpression()), !dbg !974
  store ptr %layout.dbg.spill19, ptr %self.ref0.dbg.spill20, align 8, !dbg !970
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill20, metadata !976, metadata !DIExpression()), !dbg !979
  store ptr %layout.dbg.spill19, ptr %self.ref0.dbg.spill21, align 8, !dbg !970
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill21, metadata !981, metadata !DIExpression()), !dbg !984
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill19, metadata !986, metadata !DIExpression()), !dbg !989
  store i64 %layout.0, ptr %_35, align 8, !dbg !991
  %_36 = load i64, ptr %_35, align 8, !dbg !991, !range !564, !noundef !23
  %_37 = icmp uge i64 %_36, 1, !dbg !991
  %_38 = icmp ule i64 %_36, -9223372036854775808, !dbg !991
  %_39 = and i1 %_37, %_38, !dbg !991
  call void @llvm.assume(i1 %_39), !dbg !991
  %32 = call ptr @__rust_alloc_zeroed(i64 %layout.1, i64 %_36) #16, !dbg !992
  store ptr %32, ptr %raw_ptr, align 8, !dbg !992
  br label %bb5, !dbg !969

bb5:                                              ; preds = %bb3, %bb4
  %ptr22 = load ptr, ptr %raw_ptr, align 8, !dbg !993, !noundef !23
  store ptr %ptr22, ptr %ptr.dbg.spill23, align 8, !dbg !993
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !994, metadata !DIExpression()), !dbg !1000
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !1001, metadata !DIExpression()), !dbg !1004
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !1006, metadata !DIExpression()), !dbg !1010
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !1012, metadata !DIExpression()), !dbg !1017
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !1019, metadata !DIExpression()), !dbg !1022
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !1024, metadata !DIExpression()), !dbg !1027
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !1029, metadata !DIExpression()), !dbg !1033
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !1036, metadata !DIExpression()), !dbg !1039
  %_52 = ptrtoint ptr %ptr22 to i64, !dbg !1041
  %_50 = icmp eq i64 %_52, 0, !dbg !1042
  %_49 = xor i1 %_50, true, !dbg !1043
  br i1 %_49, label %bb14, label %bb15, !dbg !1043

bb15:                                             ; preds = %bb5
  store ptr null, ptr %self7, align 8, !dbg !1044
  br label %bb16, !dbg !1045

bb14:                                             ; preds = %bb5
  store ptr %ptr22, ptr %_51, align 8, !dbg !1046
  %33 = load ptr, ptr %_51, align 8, !dbg !1047, !nonnull !23, !noundef !23
  store ptr %33, ptr %self7, align 8, !dbg !1047
  br label %bb16, !dbg !1045

bb16:                                             ; preds = %bb14, %bb15
  %34 = load ptr, ptr %self7, align 8, !dbg !1048, !noundef !23
  %35 = ptrtoint ptr %34 to i64, !dbg !1048
  %36 = icmp eq i64 %35, 0, !dbg !1048
  %_56 = select i1 %36, i64 0, i64 1, !dbg !1048
  %37 = icmp eq i64 %_56, 0, !dbg !1049
  br i1 %37, label %bb17, label %bb18, !dbg !1049

bb17:                                             ; preds = %bb16
  store ptr null, ptr %self6, align 8, !dbg !1050
  br label %bb19, !dbg !1051

bb18:                                             ; preds = %bb16
  %v = load ptr, ptr %self7, align 8, !dbg !1052, !nonnull !23, !noundef !23
  store ptr %v, ptr %v.dbg.spill, align 8, !dbg !1052
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill, metadata !746, metadata !DIExpression()), !dbg !1053
  store ptr %v, ptr %self6, align 8, !dbg !1054
  br label %bb19, !dbg !1055

bb19:                                             ; preds = %bb18, %bb17
  %38 = load ptr, ptr %self6, align 8, !dbg !1056, !noundef !23
  %39 = ptrtoint ptr %38 to i64, !dbg !1056
  %40 = icmp eq i64 %39, 0, !dbg !1056
  %_58 = select i1 %40, i64 1, i64 0, !dbg !1056
  %41 = icmp eq i64 %_58, 0, !dbg !1057
  br i1 %41, label %bb21, label %bb20, !dbg !1057

bb21:                                             ; preds = %bb19
  %v24 = load ptr, ptr %self6, align 8, !dbg !1058, !nonnull !23, !noundef !23
  store ptr %v24, ptr %v.dbg.spill25, align 8, !dbg !1058
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill25, metadata !776, metadata !DIExpression()), !dbg !1059
  store ptr %v24, ptr %_8, align 8, !dbg !1060
  br label %bb6, !dbg !1061

bb20:                                             ; preds = %bb19
  store ptr null, ptr %_8, align 8, !dbg !1062
  br label %bb6, !dbg !1063

bb6:                                              ; preds = %bb20, %bb21
  %42 = load ptr, ptr %_8, align 8, !dbg !779, !noundef !23
  %43 = ptrtoint ptr %42 to i64, !dbg !779
  %44 = icmp eq i64 %43, 0, !dbg !779
  %_12 = select i1 %44, i64 1, i64 0, !dbg !779
  %45 = icmp eq i64 %_12, 0, !dbg !779
  br i1 %45, label %bb7, label %bb9, !dbg !779

bb7:                                              ; preds = %bb6
  %ptr26 = load ptr, ptr %_8, align 8, !dbg !779, !nonnull !23, !noundef !23
  store ptr %ptr26, ptr %ptr.dbg.spill27, align 8, !dbg !779
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !645, metadata !DIExpression()), !dbg !1064
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !667, metadata !DIExpression()), !dbg !1065
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !853, metadata !DIExpression()), !dbg !1066
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !1067, metadata !DIExpression()), !dbg !1070
  store ptr %ptr26, ptr %data.dbg.spill28, align 8, !dbg !1072
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill28, metadata !859, metadata !DIExpression()), !dbg !1073
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill28, metadata !1074, metadata !DIExpression()), !dbg !1077
  store ptr %ptr26, ptr %data_address.dbg.spill29, align 8, !dbg !1079
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill29, metadata !865, metadata !DIExpression()), !dbg !1080
  store ptr %ptr26, ptr %_65, align 8, !dbg !1081
  %46 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 1, !dbg !1081
  store i64 %layout.1, ptr %46, align 8, !dbg !1081
  %47 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 0, !dbg !1082
  %48 = load ptr, ptr %47, align 8, !dbg !1082, !noundef !23
  %49 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 1, !dbg !1082
  %50 = load i64, ptr %49, align 8, !dbg !1082, !noundef !23
  %51 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 0, !dbg !1082
  store ptr %48, ptr %51, align 8, !dbg !1082
  %52 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 1, !dbg !1082
  store i64 %50, ptr %52, align 8, !dbg !1082
  %53 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 0, !dbg !1082
  %ptr.030 = load ptr, ptr %53, align 8, !dbg !1082, !noundef !23
  %54 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 1, !dbg !1082
  %ptr.131 = load i64, ptr %54, align 8, !dbg !1082, !noundef !23
  %55 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill32, i32 0, i32 0, !dbg !1082
  store ptr %ptr.030, ptr %55, align 8, !dbg !1082
  %56 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill32, i32 0, i32 1, !dbg !1082
  store i64 %ptr.131, ptr %56, align 8, !dbg !1082
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !1083, metadata !DIExpression()), !dbg !1086
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !1088, metadata !DIExpression()), !dbg !1092
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !1095, metadata !DIExpression()), !dbg !1098
  %57 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !1100
  store ptr %ptr.030, ptr %57, align 8, !dbg !1100
  %58 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !1100
  store i64 %ptr.131, ptr %58, align 8, !dbg !1100
  %59 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !1101
  %60 = load ptr, ptr %59, align 8, !dbg !1101, !nonnull !23, !noundef !23
  %61 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !1101
  %62 = load i64, ptr %61, align 8, !dbg !1101, !noundef !23
  %63 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !1101
  store ptr %60, ptr %63, align 8, !dbg !1101
  %64 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !1101
  store i64 %62, ptr %64, align 8, !dbg !1101
  br label %bb10, !dbg !1102

bb9:                                              ; preds = %bb6
  store ptr null, ptr %_0, align 8, !dbg !1103
  br label %bb10, !dbg !948

bb8:                                              ; No predecessors!
  unreachable, !dbg !779
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal align 4 ptr @"_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17hd613a3af1f7719b5E"(ptr %raw) unnamed_addr #2 !dbg !1104 {
start:
  %raw.dbg.spill = alloca ptr, align 8
  %_3 = alloca ptr, align 8
  %_2 = alloca ptr, align 8
  %_0 = alloca ptr, align 8
  %alloc.dbg.spill = alloca %"alloc::alloc::Global", align 1
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !1115, metadata !DIExpression()), !dbg !1124
  store ptr %raw, ptr %raw.dbg.spill, align 8, !dbg !1124
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !1112, metadata !DIExpression()), !dbg !1126
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !1121, metadata !DIExpression()), !dbg !1127
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !1128, metadata !DIExpression()), !dbg !1146
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !1148, metadata !DIExpression()), !dbg !1154
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !1156, metadata !DIExpression()), !dbg !1162
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !1165, metadata !DIExpression()), !dbg !1170
  store ptr %raw, ptr %_3, align 8, !dbg !1172
  %0 = load ptr, ptr %_3, align 8, !dbg !1173, !nonnull !23, !noundef !23
  store ptr %0, ptr %_2, align 8, !dbg !1173
  %1 = load ptr, ptr %_2, align 8, !dbg !1174, !nonnull !23, !noundef !23
  store ptr %1, ptr %_0, align 8, !dbg !1174
  %2 = load ptr, ptr %_0, align 8, !dbg !1175, !nonnull !23, !align !1176, !noundef !23
  ret ptr %2, !dbg !1175
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @"_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17h23b0bc9232f3c0dfE"(ptr align 4 %b) unnamed_addr #2 !dbg !1177 {
start:
  %reference.dbg.spill = alloca ptr, align 8
  %self.dbg.spill2 = alloca ptr, align 8
  %leaked.dbg.spill = alloca %"core::marker::PhantomData<i32>", align 1
  %self.dbg.spill = alloca %"core::marker::PhantomData<i32>", align 1
  %self.ref0.dbg.spill = alloca ptr, align 8
  %alloc.dbg.spill = alloca %"alloc::alloc::Global", align 1
  %src.ref0.dbg.spill = alloca ptr, align 8
  %b.dbg.spill = alloca ptr, align 8
  %leaked = alloca ptr, align 8
  %self = alloca ptr, align 8
  %_2 = alloca ptr, align 8
  store ptr %b, ptr %b.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1181, metadata !DIExpression()), !dbg !1182
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1183, metadata !DIExpression()), !dbg !1195
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1197, metadata !DIExpression()), !dbg !1208
  store ptr %b.dbg.spill, ptr %src.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %src.ref0.dbg.spill, metadata !1210, metadata !DIExpression()), !dbg !1219
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1221, metadata !DIExpression()), !dbg !1227
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1229, metadata !DIExpression()), !dbg !1241
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !1194, metadata !DIExpression()), !dbg !1243
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !1206, metadata !DIExpression()), !dbg !1244
  store ptr %self, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1245, metadata !DIExpression()), !dbg !1254
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1255, metadata !DIExpression()), !dbg !1261
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1192, metadata !DIExpression()), !dbg !1263
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1264, metadata !DIExpression()), !dbg !1270
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1279, metadata !DIExpression()), !dbg !1282
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1284, metadata !DIExpression()), !dbg !1290
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !1192, metadata !DIExpression()), !dbg !1263
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !1279, metadata !DIExpression()), !dbg !1282
  store ptr %b, ptr %self, align 8, !dbg !1292
  %self1 = load ptr, ptr %self, align 8, !dbg !1242, !nonnull !23, !noundef !23
  store ptr %self1, ptr %self.dbg.spill2, align 8, !dbg !1242
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1255, metadata !DIExpression()), !dbg !1261
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1293, metadata !DIExpression()), !dbg !1296
  store ptr %self1, ptr %reference.dbg.spill, align 8, !dbg !1298
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !1277, metadata !DIExpression()), !dbg !1299
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !1300, metadata !DIExpression()), !dbg !1306
  store ptr %self1, ptr %leaked, align 8, !dbg !1308
  %_13 = load ptr, ptr %leaked, align 8, !dbg !1309, !noundef !23
  store ptr %_13, ptr %_2, align 8, !dbg !1310
  %_0 = load ptr, ptr %_2, align 8, !dbg !1196, !noundef !23
  ret ptr %_0, !dbg !1311
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17ha84c0695b5d9248dE"(ptr align 1 %self, ptr %ptr, i64 %layout.0, i64 %layout.1) unnamed_addr #2 !dbg !1312 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1316, metadata !DIExpression()), !dbg !1319
  store ptr %ptr, ptr %ptr.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1317, metadata !DIExpression()), !dbg !1320
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1321, metadata !DIExpression()), !dbg !1324
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0
  store i64 %layout.0, ptr %0, align 8
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1
  store i64 %layout.1, ptr %1, align 8
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !1318, metadata !DIExpression()), !dbg !1326
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1327, metadata !DIExpression()), !dbg !1330
  %2 = icmp eq i64 %layout.1, 0, !dbg !1332
  br i1 %2, label %bb2, label %bb1, !dbg !1332

bb2:                                              ; preds = %start
  br label %bb3, !dbg !1333

bb1:                                              ; preds = %start
  store ptr %ptr, ptr %ptr.dbg.spill1, align 8, !dbg !1334
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill1, metadata !1335, metadata !DIExpression()), !dbg !1341
  store i64 %layout.1, ptr %layout.dbg.spill2, align 8, !dbg !1343
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill2, metadata !1340, metadata !DIExpression()), !dbg !1344
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill3, align 8, !dbg !1343
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill3, metadata !1345, metadata !DIExpression()), !dbg !1348
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill4, align 8, !dbg !1343
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill4, metadata !1350, metadata !DIExpression()), !dbg !1353
  store i64 %layout.0, ptr %layout.dbg.spill5, align 8, !dbg !1343
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !1340, metadata !DIExpression()), !dbg !1344
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill6, align 8, !dbg !1343
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill6, metadata !1345, metadata !DIExpression()), !dbg !1348
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill7, align 8, !dbg !1343
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill7, metadata !1350, metadata !DIExpression()), !dbg !1353
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !1355, metadata !DIExpression()), !dbg !1358
  store i64 %layout.0, ptr %_8, align 8, !dbg !1360
  %_9 = load i64, ptr %_8, align 8, !dbg !1360, !range !564, !noundef !23
  %_10 = icmp uge i64 %_9, 1, !dbg !1360
  %_11 = icmp ule i64 %_9, -9223372036854775808, !dbg !1360
  %_12 = and i1 %_10, %_11, !dbg !1360
  call void @llvm.assume(i1 %_12), !dbg !1360
  call void @__rust_dealloc(ptr %ptr, i64 %layout.1, i64 %_9) #16, !dbg !1361
  br label %bb3, !dbg !1333

bb3:                                              ; preds = %bb1, %bb2
  ret void, !dbg !1362
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h416908a0579f086cE"(ptr align 8 %self) unnamed_addr #2 !dbg !1363 {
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
  %ptr.dbg.spill = alloca %"core::marker::PhantomData<i32>", align 1
  %unique.dbg.spill = alloca %"core::marker::PhantomData<u8>", align 1
  %self.dbg.spill2 = alloca %"core::marker::PhantomData<u8>", align 1
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  %unique = alloca ptr, align 8
  %self1 = alloca ptr, align 8
  %_8 = alloca ptr, align 8
  %layout = alloca { i64, i64 }, align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1369, metadata !DIExpression()), !dbg !1374
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !1372, metadata !DIExpression()), !dbg !1375
  store ptr %layout, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1376, metadata !DIExpression()), !dbg !1379
  call void @llvm.dbg.declare(metadata ptr %self1, metadata !1381, metadata !DIExpression()), !dbg !1384
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1400, metadata !DIExpression()), !dbg !1406
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1408, metadata !DIExpression()), !dbg !1414
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1416, metadata !DIExpression()), !dbg !1419
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1408, metadata !DIExpression()), !dbg !1414
  call void @llvm.dbg.declare(metadata ptr %unique.dbg.spill, metadata !1400, metadata !DIExpression()), !dbg !1406
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1370, metadata !DIExpression()), !dbg !1421
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1422, metadata !DIExpression()), !dbg !1425
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1398, metadata !DIExpression()), !dbg !1427
  %ptr = load ptr, ptr %self, align 8, !dbg !1428, !nonnull !23, !noundef !23
  store ptr %ptr, ptr %ptr.dbg.spill3, align 8, !dbg !1428
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1370, metadata !DIExpression()), !dbg !1421
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1422, metadata !DIExpression()), !dbg !1425
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1429, metadata !DIExpression()), !dbg !1432
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1398, metadata !DIExpression()), !dbg !1427
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1434, metadata !DIExpression()), !dbg !1440
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1442, metadata !DIExpression()), !dbg !1445
  store ptr %ptr, ptr %t.dbg.spill, align 8, !dbg !1447
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1448, metadata !DIExpression()), !dbg !1457
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1459, metadata !DIExpression()), !dbg !1465
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1467, metadata !DIExpression()), !dbg !1470
  store i64 4, ptr %1, align 8, !dbg !1472
  %_10 = load i64, ptr %1, align 8, !dbg !1472, !noundef !23
  store i64 4, ptr %0, align 8, !dbg !1473
  %_11 = load i64, ptr %0, align 8, !dbg !1473, !noundef !23
  store i64 %_10, ptr %size.dbg.spill, align 8, !dbg !1474
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1454, metadata !DIExpression()), !dbg !1475
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1476, metadata !DIExpression()), !dbg !1480
  store i64 %_11, ptr %align.dbg.spill, align 8, !dbg !1474
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1456, metadata !DIExpression()), !dbg !1482
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1479, metadata !DIExpression()), !dbg !1483
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1484, metadata !DIExpression()), !dbg !1487
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1489, metadata !DIExpression()), !dbg !1493
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1496, metadata !DIExpression()), !dbg !1500
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1502, metadata !DIExpression()), !dbg !1506
  %2 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1508
  store i64 %_10, ptr %2, align 8, !dbg !1508
  store i64 %_11, ptr %layout, align 8, !dbg !1508
  %3 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1509
  %_5 = load i64, ptr %3, align 8, !dbg !1509, !noundef !23
  %4 = icmp eq i64 %_5, 0, !dbg !1510
  br i1 %4, label %bb3, label %bb1, !dbg !1510

bb3:                                              ; preds = %start
  br label %bb4, !dbg !1511

bb1:                                              ; preds = %start
  store ptr %ptr, ptr %ptr.dbg.spill4, align 8, !dbg !1512
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1513, metadata !DIExpression()), !dbg !1516
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1518, metadata !DIExpression()), !dbg !1522
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1525, metadata !DIExpression()), !dbg !1528
  store ptr %ptr, ptr %self1, align 8, !dbg !1530
  %_22 = load ptr, ptr %self1, align 8, !dbg !1531, !noundef !23
  store ptr %_22, ptr %ptr.dbg.spill5, align 8, !dbg !1531
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1532, metadata !DIExpression()), !dbg !1538
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1540, metadata !DIExpression()), !dbg !1543
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1545, metadata !DIExpression()), !dbg !1549
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1552, metadata !DIExpression()), !dbg !1555
  store ptr %_22, ptr %unique, align 8, !dbg !1557
  %_27 = load ptr, ptr %unique, align 8, !dbg !1558, !noundef !23
  store ptr %_27, ptr %ptr.dbg.spill6, align 8, !dbg !1558
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1559, metadata !DIExpression()), !dbg !1562
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1564, metadata !DIExpression()), !dbg !1568
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1571, metadata !DIExpression()), !dbg !1574
  store ptr %_27, ptr %_8, align 8, !dbg !1576
  %5 = load ptr, ptr %_8, align 8, !dbg !1577, !nonnull !23, !noundef !23
  %6 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !1577
  %7 = load i64, ptr %6, align 8, !dbg !1577, !range !564, !noundef !23
  %8 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1577
  %9 = load i64, ptr %8, align 8, !dbg !1577, !noundef !23
  call void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17ha84c0695b5d9248dE"(ptr align 1 %self, ptr %5, i64 %7, i64 %9), !dbg !1577
  br label %bb4, !dbg !1511

bb4:                                              ; preds = %bb1, %bb3
  ret void, !dbg !1578
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN13df_rand_cargo4main17h3595548dc31eacf2E() unnamed_addr #1 personality ptr @rust_eh_personality !dbg !1579 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %x.dbg.spill.i1 = alloca i32, align 4
  %f.dbg.spill.i = alloca ptr, align 8
  %x.dbg.spill.i = alloca ptr, align 8
  %_0.i = alloca { ptr, ptr }, align 8
  %z_raw.dbg.spill = alloca ptr, align 8
  %z.dbg.spill = alloca ptr, align 8
  %_z_box = alloca ptr, align 8
  %_17 = alloca [1 x { ptr, ptr }], align 8
  %_13 = alloca %"core::fmt::Arguments<'_>", align 8
  %num = alloca i32, align 4
  call void @llvm.dbg.declare(metadata ptr %num, metadata !1588, metadata !DIExpression()), !dbg !1592
  call void @llvm.dbg.declare(metadata ptr %_z_box, metadata !1590, metadata !DIExpression()), !dbg !1593
  store i32 90, ptr %x.dbg.spill.i1, align 4
  call void @llvm.dbg.declare(metadata ptr %x.dbg.spill.i1, metadata !1594, metadata !DIExpression()), !dbg !1600
  %_4.i = invoke ptr @_ZN5alloc5alloc15exchange_malloc17hbdf60a65bac026eaE(i64 4, i64 4)
          to label %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h47985e142d8c3b0eE.exit" unwind label %cleanup.i, !dbg !1602

cleanup.i:                                        ; preds = %start
  %1 = landingpad { ptr, i32 }
          cleanup
  %2 = extractvalue { ptr, i32 } %1, 0
  %3 = extractvalue { ptr, i32 } %1, 1
  store ptr %2, ptr %0, align 8
  %4 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1
  store i32 %3, ptr %4, align 8
  %5 = load ptr, ptr %0, align 8, !dbg !1603, !noundef !23
  %6 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !1603
  %7 = load i32, ptr %6, align 8, !dbg !1603, !noundef !23
  %8 = insertvalue { ptr, i32 } poison, ptr %5, 0, !dbg !1603
  %9 = insertvalue { ptr, i32 } %8, i32 %7, 1, !dbg !1603
  resume { ptr, i32 } %9, !dbg !1603

"_ZN5alloc5boxed12Box$LT$T$GT$3new17h47985e142d8c3b0eE.exit": ; preds = %start
  store i32 90, ptr %_4.i, align 4, !dbg !1604
  store ptr %_4.i, ptr %z.dbg.spill, align 8, !dbg !1605
  call void @llvm.dbg.declare(metadata ptr %z.dbg.spill, metadata !1583, metadata !DIExpression()), !dbg !1606
  %_3 = call ptr @"_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17h23b0bc9232f3c0dfE"(ptr align 4 %_4.i), !dbg !1607
  store ptr %_3, ptr %z_raw.dbg.spill, align 8, !dbg !1607
  call void @llvm.dbg.declare(metadata ptr %z_raw.dbg.spill, metadata !1585, metadata !DIExpression()), !dbg !1608
  call void @cast(ptr %_3), !dbg !1609
  %_7 = call i32 @rand(), !dbg !1610
  %_10 = icmp eq i32 %_7, -2147483648, !dbg !1610
  %_11 = and i1 false, %_10, !dbg !1610
  %10 = call i1 @llvm.expect.i1(i1 %_11, i1 false), !dbg !1610
  br i1 %10, label %panic, label %bb6, !dbg !1610

bb6:                                              ; preds = %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h47985e142d8c3b0eE.exit"
  %11 = srem i32 %_7, 5, !dbg !1610
  store i32 %11, ptr %num, align 4, !dbg !1610
  store ptr %num, ptr %x.dbg.spill.i, align 8
  call void @llvm.dbg.declare(metadata ptr %x.dbg.spill.i, metadata !1611, metadata !DIExpression()), !dbg !1619
  call void @llvm.dbg.declare(metadata ptr %x.dbg.spill.i, metadata !1621, metadata !DIExpression()), !dbg !1631
  store ptr @"_ZN4core3fmt3num3imp52_$LT$impl$u20$core..fmt..Display$u20$for$u20$i32$GT$3fmt17h0f19bf440c123f6dE", ptr %f.dbg.spill.i, align 8, !dbg !1633
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill.i, metadata !1630, metadata !DIExpression()), !dbg !1634
  store ptr %num, ptr %_0.i, align 8, !dbg !1635
  %12 = getelementptr inbounds { ptr, ptr }, ptr %_0.i, i32 0, i32 1, !dbg !1635
  store ptr @"_ZN4core3fmt3num3imp52_$LT$impl$u20$core..fmt..Display$u20$for$u20$i32$GT$3fmt17h0f19bf440c123f6dE", ptr %12, align 8, !dbg !1635
  %13 = load ptr, ptr %_0.i, align 8, !dbg !1636, !nonnull !23, !align !1637, !noundef !23
  %14 = getelementptr inbounds { ptr, ptr }, ptr %_0.i, i32 0, i32 1, !dbg !1636
  %15 = load ptr, ptr %14, align 8, !dbg !1636, !nonnull !23, !noundef !23
  %16 = insertvalue { ptr, ptr } poison, ptr %13, 0, !dbg !1636
  %17 = insertvalue { ptr, ptr } %16, ptr %15, 1, !dbg !1636
  %_18.0 = extractvalue { ptr, ptr } %17, 0, !dbg !1638
  %_18.1 = extractvalue { ptr, ptr } %17, 1, !dbg !1638
  %18 = getelementptr inbounds [1 x { ptr, ptr }], ptr %_17, i64 0, i64 0, !dbg !1638
  %19 = getelementptr inbounds { ptr, ptr }, ptr %18, i32 0, i32 0, !dbg !1638
  store ptr %_18.0, ptr %19, align 8, !dbg !1638
  %20 = getelementptr inbounds { ptr, ptr }, ptr %18, i32 0, i32 1, !dbg !1638
  store ptr %_18.1, ptr %20, align 8, !dbg !1638
  call void @_ZN4core3fmt9Arguments6new_v117h997f800f61ef2b13E(ptr sret(%"core::fmt::Arguments<'_>") align 8 %_13, ptr align 8 @alloc_4ed11f17954caf7854f80f02ae34907e, i64 2, ptr align 8 %_17, i64 1), !dbg !1638
  call void @_ZN3std2io5stdio6_print17hf964adb1e4cac88cE(ptr align 8 %_13), !dbg !1638
  %_21 = load i32, ptr %num, align 4, !dbg !1639, !noundef !23
  %_20 = icmp sge i32 %_21, 3, !dbg !1639
  br i1 %_20, label %bb10, label %bb12, !dbg !1639

panic:                                            ; preds = %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h47985e142d8c3b0eE.exit"
  call void @_ZN4core9panicking5panic17h5977d9ec1ea21d91E(ptr align 1 @str.1, i64 48, ptr align 8 @alloc_dfa959c290d21345ec9966d3b151c455) #13, !dbg !1610
  unreachable, !dbg !1610

bb12:                                             ; preds = %bb10, %bb6
  ret void, !dbg !1640

bb10:                                             ; preds = %bb6
  %21 = call align 4 ptr @"_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17hd613a3af1f7719b5E"(ptr %_3), !dbg !1641
  store ptr %21, ptr %_z_box, align 8, !dbg !1641
  call void @"_ZN4core3ptr49drop_in_place$LT$alloc..boxed..Box$LT$i32$GT$$GT$17h4f37e5cc95bdf990E"(ptr align 8 %_z_box), !dbg !1642
  br label %bb12, !dbg !1642
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #3

; Function Attrs: nonlazybind uwtable
declare i64 @_ZN3std2rt19lang_start_internal17h7a7eedd630d50e0eE(ptr align 1, ptr align 8, i64, ptr, i8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN4core3fmt3num3imp52_$LT$impl$u20$core..fmt..Display$u20$for$u20$i32$GT$3fmt17h0f19bf440c123f6dE"(ptr align 4, ptr align 8) unnamed_addr #1

; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_ZN4core9panicking9panic_fmt17he18bda85bf9a5cefE(ptr align 8, ptr align 8) unnamed_addr #4

; Function Attrs: nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #1

; Function Attrs: cold noinline noreturn nounwind nonlazybind uwtable
declare void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() unnamed_addr #5

; Function Attrs: cold noreturn nonlazybind uwtable
declare void @_ZN5alloc5alloc18handle_alloc_error17h2f9582cde13fb799E(i64, i64) unnamed_addr #6

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite)
declare void @llvm.assume(i1 noundef) #7

; Function Attrs: nounwind nonlazybind allockind("alloc,uninitialized,aligned") allocsize(0) uwtable
declare noalias ptr @__rust_alloc(i64, i64 allocalign) unnamed_addr #8

; Function Attrs: nounwind nonlazybind allockind("alloc,zeroed,aligned") allocsize(0) uwtable
declare noalias ptr @__rust_alloc_zeroed(i64, i64 allocalign) unnamed_addr #9

; Function Attrs: nounwind nonlazybind allockind("free") uwtable
declare void @__rust_dealloc(ptr allocptr, i64, i64) unnamed_addr #10

; Function Attrs: nonlazybind uwtable
declare void @cast(ptr) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare i32 @rand() unnamed_addr #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare i1 @llvm.expect.i1(i1, i1) #11

; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_ZN4core9panicking5panic17h5977d9ec1ea21d91E(ptr align 1, i64, ptr align 8) unnamed_addr #4

; Function Attrs: nonlazybind uwtable
declare void @_ZN3std2io5stdio6_print17hf964adb1e4cac88cE(ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #12 {
top:
  %2 = load volatile i8, ptr @__rustc_debug_gdb_scripts_section__, align 1
  %3 = sext i32 %0 to i64
  %4 = call i64 @_ZN3std2rt10lang_start17h0bfe1f10f3865d91E(ptr @_ZN13df_rand_cargo4main17h3595548dc31eacf2E, i64 %3, ptr %1, i8 0)
  %5 = trunc i64 %4 to i32
  ret i32 %5
}

attributes #0 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { cold noinline noreturn nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #5 = { cold noinline noreturn nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #6 = { cold noreturn nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #7 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite) }
attributes #8 = { nounwind nonlazybind allockind("alloc,uninitialized,aligned") allocsize(0) uwtable "alloc-family"="__rust_alloc" "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #9 = { nounwind nonlazybind allockind("alloc,zeroed,aligned") allocsize(0) uwtable "alloc-family"="__rust_alloc" "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #10 = { nounwind nonlazybind allockind("free") uwtable "alloc-family"="__rust_alloc" "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #11 = { nocallback nofree nosync nounwind willreturn memory(none) }
attributes #12 = { nonlazybind "target-cpu"="x86-64" }
attributes #13 = { noreturn }
attributes #14 = { noinline }
attributes #15 = { noinline noreturn nounwind }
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
!30 = distinct !DICompileUnit(language: DW_LANG_Rust, file: !31, producer: "clang LLVM (rustc version 1.73.0-nightly (0d95f9132 2023-07-26))", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !32, globals: !117, splitDebugInlining: false)
!31 = !DIFile(filename: "src/main.rs/@/5e3anxf6657e8zh4", directory: "/tmp/project")
!32 = !{!33, !43, !112}
!33 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "Alignment", scope: !34, file: !2, baseType: !37, size: 8, align: 8, flags: DIFlagEnumClass, elements: !38)
!34 = !DINamespace(name: "rt", scope: !35)
!35 = !DINamespace(name: "fmt", scope: !36)
!36 = !DINamespace(name: "core", scope: null)
!37 = !DIBasicType(name: "u8", size: 8, encoding: DW_ATE_unsigned)
!38 = !{!39, !40, !41, !42}
!39 = !DIEnumerator(name: "Left", value: 0, isUnsigned: true)
!40 = !DIEnumerator(name: "Right", value: 1, isUnsigned: true)
!41 = !DIEnumerator(name: "Center", value: 2, isUnsigned: true)
!42 = !DIEnumerator(name: "Unknown", value: 3, isUnsigned: true)
!43 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "AlignmentEnum64", scope: !44, file: !2, baseType: !46, size: 64, align: 64, flags: DIFlagEnumClass, elements: !47)
!44 = !DINamespace(name: "alignment", scope: !45)
!45 = !DINamespace(name: "ptr", scope: !36)
!46 = !DIBasicType(name: "u64", size: 64, encoding: DW_ATE_unsigned)
!47 = !{!48, !49, !50, !51, !52, !53, !54, !55, !56, !57, !58, !59, !60, !61, !62, !63, !64, !65, !66, !67, !68, !69, !70, !71, !72, !73, !74, !75, !76, !77, !78, !79, !80, !81, !82, !83, !84, !85, !86, !87, !88, !89, !90, !91, !92, !93, !94, !95, !96, !97, !98, !99, !100, !101, !102, !103, !104, !105, !106, !107, !108, !109, !110, !111}
!48 = !DIEnumerator(name: "_Align1Shl0", value: 1, isUnsigned: true)
!49 = !DIEnumerator(name: "_Align1Shl1", value: 2, isUnsigned: true)
!50 = !DIEnumerator(name: "_Align1Shl2", value: 4, isUnsigned: true)
!51 = !DIEnumerator(name: "_Align1Shl3", value: 8, isUnsigned: true)
!52 = !DIEnumerator(name: "_Align1Shl4", value: 16, isUnsigned: true)
!53 = !DIEnumerator(name: "_Align1Shl5", value: 32, isUnsigned: true)
!54 = !DIEnumerator(name: "_Align1Shl6", value: 64, isUnsigned: true)
!55 = !DIEnumerator(name: "_Align1Shl7", value: 128, isUnsigned: true)
!56 = !DIEnumerator(name: "_Align1Shl8", value: 256, isUnsigned: true)
!57 = !DIEnumerator(name: "_Align1Shl9", value: 512, isUnsigned: true)
!58 = !DIEnumerator(name: "_Align1Shl10", value: 1024, isUnsigned: true)
!59 = !DIEnumerator(name: "_Align1Shl11", value: 2048, isUnsigned: true)
!60 = !DIEnumerator(name: "_Align1Shl12", value: 4096, isUnsigned: true)
!61 = !DIEnumerator(name: "_Align1Shl13", value: 8192, isUnsigned: true)
!62 = !DIEnumerator(name: "_Align1Shl14", value: 16384, isUnsigned: true)
!63 = !DIEnumerator(name: "_Align1Shl15", value: 32768, isUnsigned: true)
!64 = !DIEnumerator(name: "_Align1Shl16", value: 65536, isUnsigned: true)
!65 = !DIEnumerator(name: "_Align1Shl17", value: 131072, isUnsigned: true)
!66 = !DIEnumerator(name: "_Align1Shl18", value: 262144, isUnsigned: true)
!67 = !DIEnumerator(name: "_Align1Shl19", value: 524288, isUnsigned: true)
!68 = !DIEnumerator(name: "_Align1Shl20", value: 1048576, isUnsigned: true)
!69 = !DIEnumerator(name: "_Align1Shl21", value: 2097152, isUnsigned: true)
!70 = !DIEnumerator(name: "_Align1Shl22", value: 4194304, isUnsigned: true)
!71 = !DIEnumerator(name: "_Align1Shl23", value: 8388608, isUnsigned: true)
!72 = !DIEnumerator(name: "_Align1Shl24", value: 16777216, isUnsigned: true)
!73 = !DIEnumerator(name: "_Align1Shl25", value: 33554432, isUnsigned: true)
!74 = !DIEnumerator(name: "_Align1Shl26", value: 67108864, isUnsigned: true)
!75 = !DIEnumerator(name: "_Align1Shl27", value: 134217728, isUnsigned: true)
!76 = !DIEnumerator(name: "_Align1Shl28", value: 268435456, isUnsigned: true)
!77 = !DIEnumerator(name: "_Align1Shl29", value: 536870912, isUnsigned: true)
!78 = !DIEnumerator(name: "_Align1Shl30", value: 1073741824, isUnsigned: true)
!79 = !DIEnumerator(name: "_Align1Shl31", value: 2147483648, isUnsigned: true)
!80 = !DIEnumerator(name: "_Align1Shl32", value: 4294967296, isUnsigned: true)
!81 = !DIEnumerator(name: "_Align1Shl33", value: 8589934592, isUnsigned: true)
!82 = !DIEnumerator(name: "_Align1Shl34", value: 17179869184, isUnsigned: true)
!83 = !DIEnumerator(name: "_Align1Shl35", value: 34359738368, isUnsigned: true)
!84 = !DIEnumerator(name: "_Align1Shl36", value: 68719476736, isUnsigned: true)
!85 = !DIEnumerator(name: "_Align1Shl37", value: 137438953472, isUnsigned: true)
!86 = !DIEnumerator(name: "_Align1Shl38", value: 274877906944, isUnsigned: true)
!87 = !DIEnumerator(name: "_Align1Shl39", value: 549755813888, isUnsigned: true)
!88 = !DIEnumerator(name: "_Align1Shl40", value: 1099511627776, isUnsigned: true)
!89 = !DIEnumerator(name: "_Align1Shl41", value: 2199023255552, isUnsigned: true)
!90 = !DIEnumerator(name: "_Align1Shl42", value: 4398046511104, isUnsigned: true)
!91 = !DIEnumerator(name: "_Align1Shl43", value: 8796093022208, isUnsigned: true)
!92 = !DIEnumerator(name: "_Align1Shl44", value: 17592186044416, isUnsigned: true)
!93 = !DIEnumerator(name: "_Align1Shl45", value: 35184372088832, isUnsigned: true)
!94 = !DIEnumerator(name: "_Align1Shl46", value: 70368744177664, isUnsigned: true)
!95 = !DIEnumerator(name: "_Align1Shl47", value: 140737488355328, isUnsigned: true)
!96 = !DIEnumerator(name: "_Align1Shl48", value: 281474976710656, isUnsigned: true)
!97 = !DIEnumerator(name: "_Align1Shl49", value: 562949953421312, isUnsigned: true)
!98 = !DIEnumerator(name: "_Align1Shl50", value: 1125899906842624, isUnsigned: true)
!99 = !DIEnumerator(name: "_Align1Shl51", value: 2251799813685248, isUnsigned: true)
!100 = !DIEnumerator(name: "_Align1Shl52", value: 4503599627370496, isUnsigned: true)
!101 = !DIEnumerator(name: "_Align1Shl53", value: 9007199254740992, isUnsigned: true)
!102 = !DIEnumerator(name: "_Align1Shl54", value: 18014398509481984, isUnsigned: true)
!103 = !DIEnumerator(name: "_Align1Shl55", value: 36028797018963968, isUnsigned: true)
!104 = !DIEnumerator(name: "_Align1Shl56", value: 72057594037927936, isUnsigned: true)
!105 = !DIEnumerator(name: "_Align1Shl57", value: 144115188075855872, isUnsigned: true)
!106 = !DIEnumerator(name: "_Align1Shl58", value: 288230376151711744, isUnsigned: true)
!107 = !DIEnumerator(name: "_Align1Shl59", value: 576460752303423488, isUnsigned: true)
!108 = !DIEnumerator(name: "_Align1Shl60", value: 1152921504606846976, isUnsigned: true)
!109 = !DIEnumerator(name: "_Align1Shl61", value: 2305843009213693952, isUnsigned: true)
!110 = !DIEnumerator(name: "_Align1Shl62", value: 4611686018427387904, isUnsigned: true)
!111 = !DIEnumerator(name: "_Align1Shl63", value: 9223372036854775808, isUnsigned: true)
!112 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "c_void", scope: !113, file: !2, baseType: !37, size: 8, align: 8, flags: DIFlagEnumClass, elements: !114)
!113 = !DINamespace(name: "ffi", scope: !36)
!114 = !{!115, !116}
!115 = !DIEnumerator(name: "__variant1", value: 0, isUnsigned: true)
!116 = !DIEnumerator(name: "__variant2", value: 1, isUnsigned: true)
!117 = !{!0}
!118 = distinct !DISubprogram(name: "__rust_begin_short_backtrace<fn(), ()>", linkageName: "_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h163d59cedc1c2da8E", scope: !120, file: !119, line: 131, type: !122, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !128, retainedNodes: !124)
!119 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys_common/backtrace.rs", directory: "", checksumkind: CSK_MD5, checksum: "0553836ccb1e2c5bcd0b50f9a33399f2")
!120 = !DINamespace(name: "backtrace", scope: !121)
!121 = !DINamespace(name: "sys_common", scope: !17)
!122 = !DISubroutineType(types: !123)
!123 = !{null, !20}
!124 = !{!125, !126}
!125 = !DILocalVariable(name: "f", arg: 1, scope: !118, file: !119, line: 131, type: !20)
!126 = !DILocalVariable(name: "result", scope: !127, file: !119, line: 135, type: !7, align: 1)
!127 = distinct !DILexicalBlock(scope: !118, file: !119, line: 135, column: 5)
!128 = !{!129, !130}
!129 = !DITemplateTypeParameter(name: "F", type: !20)
!130 = !DITemplateTypeParameter(name: "T", type: !7)
!131 = !DILocalVariable(name: "dummy", scope: !132, file: !133, line: 292, type: !7, align: 1)
!132 = distinct !DISubprogram(name: "black_box<()>", linkageName: "_ZN4core4hint9black_box17h2869b27e55fe7837E", scope: !134, file: !133, line: 292, type: !135, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !138, retainedNodes: !137)
!133 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/hint.rs", directory: "", checksumkind: CSK_MD5, checksum: "abfb30215b829e2044a72c49db9551bc")
!134 = !DINamespace(name: "hint", scope: !36)
!135 = !DISubroutineType(types: !136)
!136 = !{null, !7}
!137 = !{!131}
!138 = !{!130}
!139 = !DILocation(line: 292, column: 27, scope: !132, inlinedAt: !140)
!140 = !DILocation(line: 138, column: 5, scope: !127)
!141 = !DILocation(line: 131, column: 43, scope: !118)
!142 = !DILocation(line: 135, column: 9, scope: !127)
!143 = !DILocation(line: 135, column: 18, scope: !118)
!144 = !DILocation(line: 293, column: 5, scope: !132, inlinedAt: !140)
!145 = !{i32 2086162}
!146 = !DILocation(line: 141, column: 2, scope: !118)
!147 = distinct !DISubprogram(name: "lang_start<()>", linkageName: "_ZN3std2rt10lang_start17h0bfe1f10f3865d91E", scope: !16, file: !148, line: 159, type: !149, scopeLine: 159, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !138, retainedNodes: !154)
!148 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/rt.rs", directory: "", checksumkind: CSK_MD5, checksum: "cc84fb732e98226bd431c2a38372d049")
!149 = !DISubroutineType(types: !150)
!150 = !{!151, !20, !151, !152, !37}
!151 = !DIBasicType(name: "isize", size: 64, encoding: DW_ATE_signed)
!152 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const *const u8", baseType: !153, size: 64, align: 64, dwarfAddressSpace: 0)
!153 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const u8", baseType: !37, size: 64, align: 64, dwarfAddressSpace: 0)
!154 = !{!155, !156, !157, !158, !159}
!155 = !DILocalVariable(name: "main", arg: 1, scope: !147, file: !148, line: 160, type: !20)
!156 = !DILocalVariable(name: "argc", arg: 2, scope: !147, file: !148, line: 161, type: !151)
!157 = !DILocalVariable(name: "argv", arg: 3, scope: !147, file: !148, line: 162, type: !152)
!158 = !DILocalVariable(name: "sigpipe", arg: 4, scope: !147, file: !148, line: 163, type: !37)
!159 = !DILocalVariable(name: "v", scope: !160, file: !148, line: 165, type: !151, align: 8)
!160 = distinct !DILexicalBlock(scope: !147, file: !148, line: 165, column: 5)
!161 = !DILocation(line: 160, column: 5, scope: !147)
!162 = !DILocation(line: 161, column: 5, scope: !147)
!163 = !DILocation(line: 162, column: 5, scope: !147)
!164 = !DILocation(line: 163, column: 5, scope: !147)
!165 = !DILocation(line: 166, column: 10, scope: !147)
!166 = !DILocation(line: 165, column: 17, scope: !147)
!167 = !DILocation(line: 165, column: 12, scope: !147)
!168 = !DILocation(line: 165, column: 12, scope: !160)
!169 = !DILocation(line: 172, column: 2, scope: !147)
!170 = distinct !DISubprogram(name: "{closure#0}<()>", linkageName: "_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hb6df5df667f1b294E", scope: !15, file: !148, line: 166, type: !171, scopeLine: 166, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !138, retainedNodes: !175)
!171 = !DISubroutineType(types: !172)
!172 = !{!173, !174}
!173 = !DIBasicType(name: "i32", size: 32, encoding: DW_ATE_signed)
!174 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::rt::lang_start::{closure_env#0}<()>", baseType: !14, size: 64, align: 64, dwarfAddressSpace: 0)
!175 = !{!176}
!176 = !DILocalVariable(name: "main", scope: !170, file: !148, line: 160, type: !20, align: 8)
!177 = !DILocation(line: 160, column: 5, scope: !170)
!178 = !DILocation(line: 166, column: 77, scope: !170)
!179 = !DILocation(line: 166, column: 18, scope: !170)
!180 = !DILocalVariable(name: "self", arg: 1, scope: !181, file: !182, line: 1888, type: !183)
!181 = distinct !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217h3838ad77d528fcf0E", scope: !183, file: !182, line: 1888, type: !194, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !196, retainedNodes: !197)
!182 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/process.rs", directory: "", checksumkind: CSK_MD5, checksum: "a3ab41e1c7072c6722e8fac9d4b59562")
!183 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ExitCode", scope: !184, file: !2, size: 8, align: 8, elements: !185, templateParams: !23, identifier: "8536e64df2e8277ae58e7b5ed6b0a094")
!184 = !DINamespace(name: "process", scope: !17)
!185 = !{!186}
!186 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !183, file: !2, baseType: !187, size: 8, align: 8)
!187 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ExitCode", scope: !188, file: !2, size: 8, align: 8, elements: !192, templateParams: !23, identifier: "66c6440b7a4854b9e0d43b251526d08f")
!188 = !DINamespace(name: "process_common", scope: !189)
!189 = !DINamespace(name: "process", scope: !190)
!190 = !DINamespace(name: "unix", scope: !191)
!191 = !DINamespace(name: "sys", scope: !17)
!192 = !{!193}
!193 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !187, file: !2, baseType: !37, size: 8, align: 8)
!194 = !DISubroutineType(types: !195)
!195 = !{!173, !183}
!196 = !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217h3838ad77d528fcf0E", scope: !183, file: !182, line: 1888, type: !194, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!197 = !{!180}
!198 = !DILocation(line: 1888, column: 19, scope: !181, inlinedAt: !199)
!199 = !DILocation(line: 166, column: 92, scope: !170)
!200 = !DILocalVariable(name: "self", scope: !201, file: !202, line: 593, type: !208, align: 8)
!201 = distinct !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217h7625ea9540188b87E", scope: !187, file: !202, line: 593, type: !203, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !206, retainedNodes: !207)
!202 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys/unix/process/process_common.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc99ea2d03ef7296b61bb7763bd7a561")
!203 = !DISubroutineType(types: !204)
!204 = !{!173, !205}
!205 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::sys::unix::process::process_common::ExitCode", baseType: !187, size: 64, align: 64, dwarfAddressSpace: 0)
!206 = !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217h7625ea9540188b87E", scope: !187, file: !202, line: 593, type: !203, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!207 = !{!200}
!208 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::sys::unix::process::process_common::ExitCode", baseType: !187, size: 64, align: 64, dwarfAddressSpace: 0)
!209 = !DILocation(line: 593, column: 19, scope: !201, inlinedAt: !210)
!210 = !DILocation(line: 1889, column: 16, scope: !181, inlinedAt: !199)
!211 = !DILocation(line: 594, column: 9, scope: !201, inlinedAt: !210)
!212 = !DILocation(line: 166, column: 100, scope: !170)
!213 = distinct !DISubprogram(name: "new_v1", linkageName: "_ZN4core3fmt9Arguments6new_v117h997f800f61ef2b13E", scope: !215, file: !214, line: 307, type: !338, scopeLine: 307, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !340, retainedNodes: !341)
!214 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/fmt/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "1a732c99c57cb2d76a548fb6f43c5e00")
!215 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Arguments", scope: !35, file: !2, size: 384, align: 64, elements: !216, templateParams: !23, identifier: "97b9a7f61519717934f2a78eac135a00")
!216 = !{!217, !228, !273}
!217 = !DIDerivedType(tag: DW_TAG_member, name: "pieces", scope: !215, file: !2, baseType: !218, size: 128, align: 64)
!218 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[&str]", file: !2, size: 128, align: 64, elements: !219, templateParams: !23, identifier: "d76b83877ddcb5cca61caf6bdca727ac")
!219 = !{!220, !227}
!220 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !218, file: !2, baseType: !221, size: 64, align: 64)
!221 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !222, size: 64, align: 64, dwarfAddressSpace: 0)
!222 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&str", file: !2, size: 128, align: 64, elements: !223, templateParams: !23, identifier: "857c99401054bcaa39f98e6e0c6d74b")
!223 = !{!224, !226}
!224 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !222, file: !2, baseType: !225, size: 64, align: 64)
!225 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !37, size: 64, align: 64, dwarfAddressSpace: 0)
!226 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !222, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!227 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !218, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!228 = !DIDerivedType(tag: DW_TAG_member, name: "fmt", scope: !215, file: !2, baseType: !229, size: 128, align: 64, offset: 256)
!229 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<&[core::fmt::rt::Placeholder]>", scope: !230, file: !2, size: 128, align: 64, elements: !231, templateParams: !23, identifier: "e8e6609f47c1871a21c322ffde95a37")
!230 = !DINamespace(name: "option", scope: !36)
!231 = !{!232}
!232 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !229, file: !2, size: 128, align: 64, elements: !233, templateParams: !23, identifier: "37b3b7146198c84b29d3a1b4abdd20a2", discriminator: !272)
!233 = !{!234, !268}
!234 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !232, file: !2, baseType: !235, size: 128, align: 64, extraData: i128 0)
!235 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !229, file: !2, size: 128, align: 64, elements: !23, templateParams: !236, identifier: "af362d272fbf41cd531991b2065d863d")
!236 = !{!237}
!237 = !DITemplateTypeParameter(name: "T", type: !238)
!238 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[core::fmt::rt::Placeholder]", file: !2, size: 128, align: 64, elements: !239, templateParams: !23, identifier: "47fdf0c9a6c2dc8fccd0ffdf39b17f7f")
!239 = !{!240, !267}
!240 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !238, file: !2, baseType: !241, size: 64, align: 64)
!241 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !242, size: 64, align: 64, dwarfAddressSpace: 0)
!242 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Placeholder", scope: !34, file: !2, size: 448, align: 64, elements: !243, templateParams: !23, identifier: "f9e912545d29dfae6e1488e45c7f9b5f")
!243 = !{!244, !245, !247, !248, !250, !266}
!244 = !DIDerivedType(tag: DW_TAG_member, name: "position", scope: !242, file: !2, baseType: !9, size: 64, align: 64, offset: 256)
!245 = !DIDerivedType(tag: DW_TAG_member, name: "fill", scope: !242, file: !2, baseType: !246, size: 32, align: 32, offset: 320)
!246 = !DIBasicType(name: "char", size: 32, encoding: DW_ATE_UTF)
!247 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !242, file: !2, baseType: !33, size: 8, align: 8, offset: 384)
!248 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !242, file: !2, baseType: !249, size: 32, align: 32, offset: 352)
!249 = !DIBasicType(name: "u32", size: 32, encoding: DW_ATE_unsigned)
!250 = !DIDerivedType(tag: DW_TAG_member, name: "precision", scope: !242, file: !2, baseType: !251, size: 128, align: 64)
!251 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Count", scope: !34, file: !2, size: 128, align: 64, elements: !252, templateParams: !23, identifier: "3a9fb453b56e3f0161eaa2682fd5358")
!252 = !{!253}
!253 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !251, file: !2, size: 128, align: 64, elements: !254, templateParams: !23, identifier: "e94ed686e8e2b4d13253476cf17f01cf", discriminator: !265)
!254 = !{!255, !259, !263}
!255 = !DIDerivedType(tag: DW_TAG_member, name: "Is", scope: !253, file: !2, baseType: !256, size: 128, align: 64, extraData: i128 0)
!256 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Is", scope: !251, file: !2, size: 128, align: 64, elements: !257, templateParams: !23, identifier: "b7b8f5e9950d62d71f6841c76dc5d207")
!257 = !{!258}
!258 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !256, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!259 = !DIDerivedType(tag: DW_TAG_member, name: "Param", scope: !253, file: !2, baseType: !260, size: 128, align: 64, extraData: i128 1)
!260 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Param", scope: !251, file: !2, size: 128, align: 64, elements: !261, templateParams: !23, identifier: "72f32259ed65964d4422c58c671182e6")
!261 = !{!262}
!262 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !260, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!263 = !DIDerivedType(tag: DW_TAG_member, name: "Implied", scope: !253, file: !2, baseType: !264, size: 128, align: 64, extraData: i128 2)
!264 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Implied", scope: !251, file: !2, size: 128, align: 64, elements: !23, identifier: "9a8531e399a9185924d7ae905de3eaa5")
!265 = !DIDerivedType(tag: DW_TAG_member, scope: !251, file: !2, baseType: !46, size: 64, align: 64, flags: DIFlagArtificial)
!266 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !242, file: !2, baseType: !251, size: 128, align: 64, offset: 128)
!267 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !238, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!268 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !232, file: !2, baseType: !269, size: 128, align: 64)
!269 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !229, file: !2, size: 128, align: 64, elements: !270, templateParams: !236, identifier: "f7261d75e4e26656401509bb19c411a")
!270 = !{!271}
!271 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !269, file: !2, baseType: !238, size: 128, align: 64)
!272 = !DIDerivedType(tag: DW_TAG_member, scope: !229, file: !2, baseType: !46, size: 64, align: 64, flags: DIFlagArtificial)
!273 = !DIDerivedType(tag: DW_TAG_member, name: "args", scope: !215, file: !2, baseType: !274, size: 128, align: 64, offset: 128)
!274 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[core::fmt::rt::Argument]", file: !2, size: 128, align: 64, elements: !275, templateParams: !23, identifier: "bda6d359ceffb286718417715532258f")
!275 = !{!276, !337}
!276 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !274, file: !2, baseType: !277, size: 64, align: 64)
!277 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !278, size: 64, align: 64, dwarfAddressSpace: 0)
!278 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Argument", scope: !34, file: !2, size: 128, align: 64, elements: !279, templateParams: !23, identifier: "8d158269e4a7bd386dd968e9159c9787")
!279 = !{!280, !284}
!280 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !278, file: !2, baseType: !281, size: 64, align: 64)
!281 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::fmt::rt::{extern#0}::Opaque", baseType: !282, size: 64, align: 64, dwarfAddressSpace: 0)
!282 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Opaque", scope: !283, file: !2, align: 8, elements: !23, identifier: "8a9c2db0a12a902ebdcb0dbeb6c24f71")
!283 = !DINamespace(name: "{extern#0}", scope: !34)
!284 = !DIDerivedType(tag: DW_TAG_member, name: "formatter", scope: !278, file: !2, baseType: !285, size: 64, align: 64, offset: 64)
!285 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "fn(&core::fmt::rt::{extern#0}::Opaque, &mut core::fmt::Formatter) -> core::result::Result<(), core::fmt::Error>", baseType: !286, size: 64, align: 64, dwarfAddressSpace: 0)
!286 = !DISubroutineType(types: !287)
!287 = !{!288, !281, !305}
!288 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<(), core::fmt::Error>", scope: !289, file: !2, size: 8, align: 8, elements: !290, templateParams: !23, identifier: "c16cd1ddb2cfd6554219dea51577a2e8")
!289 = !DINamespace(name: "result", scope: !36)
!290 = !{!291}
!291 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !288, file: !2, size: 8, align: 8, elements: !292, templateParams: !23, identifier: "a4ecf398778c2e848e3c1220a4a76b61", discriminator: !304)
!292 = !{!293, !300}
!293 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !291, file: !2, baseType: !294, size: 8, align: 8, extraData: i128 0)
!294 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !288, file: !2, size: 8, align: 8, elements: !295, templateParams: !297, identifier: "3ffb1052c90972388064fd146e2f8322")
!295 = !{!296}
!296 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !294, file: !2, baseType: !7, align: 8, offset: 8)
!297 = !{!130, !298}
!298 = !DITemplateTypeParameter(name: "E", type: !299)
!299 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Error", scope: !35, file: !2, align: 8, elements: !23, identifier: "fabf462d593cb7323bab87c5ccae99e5")
!300 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !291, file: !2, baseType: !301, size: 8, align: 8, extraData: i128 1)
!301 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !288, file: !2, size: 8, align: 8, elements: !302, templateParams: !297, identifier: "31eded78ee8f6405b3f6b25230fcb7f2")
!302 = !{!303}
!303 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !301, file: !2, baseType: !299, align: 8, offset: 8)
!304 = !DIDerivedType(tag: DW_TAG_member, scope: !288, file: !2, baseType: !37, size: 8, align: 8, flags: DIFlagArtificial)
!305 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut core::fmt::Formatter", baseType: !306, size: 64, align: 64, dwarfAddressSpace: 0)
!306 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Formatter", scope: !35, file: !2, size: 512, align: 64, elements: !307, templateParams: !23, identifier: "24db6a957babfa7ad21e87b629d084b9")
!307 = !{!308, !309, !310, !311, !325, !326}
!308 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !306, file: !2, baseType: !249, size: 32, align: 32, offset: 416)
!309 = !DIDerivedType(tag: DW_TAG_member, name: "fill", scope: !306, file: !2, baseType: !246, size: 32, align: 32, offset: 384)
!310 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !306, file: !2, baseType: !33, size: 8, align: 8, offset: 448)
!311 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !306, file: !2, baseType: !312, size: 128, align: 64)
!312 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<usize>", scope: !230, file: !2, size: 128, align: 64, elements: !313, templateParams: !23, identifier: "373286e49741ea7212c919f559823729")
!313 = !{!314}
!314 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !312, file: !2, size: 128, align: 64, elements: !315, templateParams: !23, identifier: "27282f56e5ac35eac4208dca9d3e9750", discriminator: !324)
!315 = !{!316, !320}
!316 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !314, file: !2, baseType: !317, size: 128, align: 64, extraData: i128 0)
!317 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !312, file: !2, size: 128, align: 64, elements: !23, templateParams: !318, identifier: "940c2d1a2bf03f4fa2ded9c6cfa4dfdb")
!318 = !{!319}
!319 = !DITemplateTypeParameter(name: "T", type: !9)
!320 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !314, file: !2, baseType: !321, size: 128, align: 64, extraData: i128 1)
!321 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !312, file: !2, size: 128, align: 64, elements: !322, templateParams: !318, identifier: "2d2e55d78e19b5a1a3da181652619641")
!322 = !{!323}
!323 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !321, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!324 = !DIDerivedType(tag: DW_TAG_member, scope: !312, file: !2, baseType: !46, size: 64, align: 64, flags: DIFlagArtificial)
!325 = !DIDerivedType(tag: DW_TAG_member, name: "precision", scope: !306, file: !2, baseType: !312, size: 128, align: 64, offset: 128)
!326 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !306, file: !2, baseType: !327, size: 128, align: 64, offset: 256)
!327 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&mut dyn core::fmt::Write", file: !2, size: 128, align: 64, elements: !328, templateParams: !23, identifier: "2bb765ae47838f245a33dd12f32f1c80")
!328 = !{!329, !332}
!329 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !327, file: !2, baseType: !330, size: 64, align: 64)
!330 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !331, size: 64, align: 64, dwarfAddressSpace: 0)
!331 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "dyn core::fmt::Write", file: !2, align: 8, elements: !23, identifier: "14b68421bcc4d310326cdecd9e8b251b")
!332 = !DIDerivedType(tag: DW_TAG_member, name: "vtable", scope: !327, file: !2, baseType: !333, size: 64, align: 64, offset: 64)
!333 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&[usize; 3]", baseType: !334, size: 64, align: 64, dwarfAddressSpace: 0)
!334 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 192, align: 64, elements: !335)
!335 = !{!336}
!336 = !DISubrange(count: 3, lowerBound: 0)
!337 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !274, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!338 = !DISubroutineType(types: !339)
!339 = !{!215, !218, !274}
!340 = !DISubprogram(name: "new_v1", linkageName: "_ZN4core3fmt9Arguments6new_v117h997f800f61ef2b13E", scope: !215, file: !214, line: 307, type: !338, scopeLine: 307, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!341 = !{!342, !343}
!342 = !DILocalVariable(name: "pieces", arg: 1, scope: !213, file: !214, line: 307, type: !218)
!343 = !DILocalVariable(name: "args", arg: 2, scope: !213, file: !214, line: 307, type: !274)
!344 = !DILocation(line: 307, column: 19, scope: !213)
!345 = !DILocation(line: 307, column: 47, scope: !213)
!346 = !DILocation(line: 308, column: 12, scope: !213)
!347 = !DILocation(line: 308, column: 56, scope: !213)
!348 = !DILocation(line: 308, column: 41, scope: !213)
!349 = !{i8 0, i8 2}
!350 = !DILocation(line: 311, column: 34, scope: !213)
!351 = !DILocation(line: 311, column: 9, scope: !213)
!352 = !{i64 8}
!353 = !DILocation(line: 312, column: 6, scope: !213)
!354 = !DILocation(line: 309, column: 20, scope: !213)
!355 = !DILocalVariable(name: "pieces", arg: 1, scope: !356, file: !214, line: 297, type: !218)
!356 = distinct !DISubprogram(name: "new_const", linkageName: "_ZN4core3fmt9Arguments9new_const17hc9a014ff1eb0ec3bE", scope: !215, file: !214, line: 297, type: !357, scopeLine: 297, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !359, retainedNodes: !360)
!357 = !DISubroutineType(types: !358)
!358 = !{!215, !218}
!359 = !DISubprogram(name: "new_const", linkageName: "_ZN4core3fmt9Arguments9new_const17hc9a014ff1eb0ec3bE", scope: !215, file: !214, line: 297, type: !357, scopeLine: 297, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!360 = !{!355}
!361 = !DILocation(line: 297, column: 28, scope: !356, inlinedAt: !362)
!362 = !DILocation(line: 61, column: 38, scope: !363)
!363 = !DILexicalBlockFile(scope: !213, file: !364, discriminator: 0)
!364 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/panic.rs", directory: "", checksumkind: CSK_MD5, checksum: "0e4b0a839cf76d301cd91e0b8d8296bd")
!365 = !DILocation(line: 301, column: 34, scope: !356, inlinedAt: !362)
!366 = !DILocation(line: 301, column: 9, scope: !356, inlinedAt: !362)
!367 = !DILocation(line: 309, column: 13, scope: !213)
!368 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h5ba107b1b0c401f3E", scope: !370, file: !369, line: 250, type: !373, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !379, retainedNodes: !376)
!369 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ops/function.rs", directory: "", checksumkind: CSK_MD5, checksum: "cfb73adf0f4bb6df3856d6eaf613e707")
!370 = !DINamespace(name: "FnOnce", scope: !371)
!371 = !DINamespace(name: "function", scope: !372)
!372 = !DINamespace(name: "ops", scope: !36)
!373 = !DISubroutineType(types: !374)
!374 = !{!173, !375}
!375 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::rt::lang_start::{closure_env#0}<()>", baseType: !14, size: 64, align: 64, dwarfAddressSpace: 0)
!376 = !{!377, !378}
!377 = !DILocalVariable(arg: 1, scope: !368, file: !369, line: 250, type: !375)
!378 = !DILocalVariable(arg: 2, scope: !368, file: !369, line: 250, type: !7)
!379 = !{!380, !381}
!380 = !DITemplateTypeParameter(name: "Self", type: !14)
!381 = !DITemplateTypeParameter(name: "Args", type: !7)
!382 = !DILocation(line: 250, column: 5, scope: !368)
!383 = distinct !DISubprogram(name: "call_once<fn(), ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17h4be82d35efb15529E", scope: !370, file: !369, line: 250, type: !122, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !387, retainedNodes: !384)
!384 = !{!385, !386}
!385 = !DILocalVariable(arg: 1, scope: !383, file: !369, line: 250, type: !20)
!386 = !DILocalVariable(arg: 2, scope: !383, file: !369, line: 250, type: !7)
!387 = !{!388, !381}
!388 = !DITemplateTypeParameter(name: "Self", type: !20)
!389 = !DILocation(line: 250, column: 5, scope: !383)
!390 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17h6ef1f59e18aba47cE", scope: !370, file: !369, line: 250, type: !391, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !379, retainedNodes: !393)
!391 = !DISubroutineType(types: !392)
!392 = !{!173, !14}
!393 = !{!394, !395}
!394 = !DILocalVariable(arg: 1, scope: !390, file: !369, line: 250, type: !14)
!395 = !DILocalVariable(arg: 2, scope: !390, file: !369, line: 250, type: !7)
!396 = !DILocation(line: 250, column: 5, scope: !390)
!397 = distinct !DISubprogram(name: "drop_in_place<alloc::boxed::Box<i32, alloc::alloc::Global>>", linkageName: "_ZN4core3ptr49drop_in_place$LT$alloc..boxed..Box$LT$i32$GT$$GT$17h4f37e5cc95bdf990E", scope: !45, file: !398, line: 497, type: !399, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !405, retainedNodes: !403)
!398 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "dfdd5a2e45dc68ca91fd8b633881a6d6")
!399 = !DISubroutineType(types: !400)
!400 = !{null, !401}
!401 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::boxed::Box<i32, alloc::alloc::Global>", baseType: !402, size: 64, align: 64, dwarfAddressSpace: 0)
!402 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "alloc::boxed::Box<i32, alloc::alloc::Global>", baseType: !173, size: 64, align: 64, dwarfAddressSpace: 0)
!403 = !{!404}
!404 = !DILocalVariable(arg: 1, scope: !397, file: !398, line: 497, type: !401)
!405 = !{!406}
!406 = !DITemplateTypeParameter(name: "T", type: !402)
!407 = !DILocation(line: 497, column: 1, scope: !397)
!408 = distinct !DISubprogram(name: "drop_in_place<std::rt::lang_start::{closure_env#0}<()>>", linkageName: "_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h77433f0fa67136e0E", scope: !45, file: !398, line: 497, type: !409, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !413, retainedNodes: !411)
!409 = !DISubroutineType(types: !410)
!410 = !{null, !375}
!411 = !{!412}
!412 = !DILocalVariable(arg: 1, scope: !408, file: !398, line: 497, type: !375)
!413 = !{!414}
!414 = !DITemplateTypeParameter(name: "T", type: !14)
!415 = !DILocation(line: 497, column: 1, scope: !408)
!416 = distinct !DISubprogram(name: "report", linkageName: "_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h001c07025abede19E", scope: !417, file: !182, line: 2252, type: !418, scopeLine: 2252, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !420)
!417 = !DINamespace(name: "{impl#53}", scope: !184)
!418 = !DISubroutineType(types: !419)
!419 = !{!183, !7}
!420 = !{!421, !422}
!421 = !DILocalVariable(name: "self", scope: !416, file: !182, line: 2252, type: !7, align: 1)
!422 = !DILocalVariable(arg: 1, scope: !416, file: !182, line: 2252, type: !7)
!423 = !DILocation(line: 2252, column: 15, scope: !416)
!424 = !DILocation(line: 2254, column: 6, scope: !416)
!425 = distinct !DISubprogram(name: "exchange_malloc", linkageName: "_ZN5alloc5alloc15exchange_malloc17hbdf60a65bac026eaE", scope: !427, file: !426, line: 328, type: !429, scopeLine: 328, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !432)
!426 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/alloc.rs", directory: "", checksumkind: CSK_MD5, checksum: "32e6a138584dd961a3642ece9b031484")
!427 = !DINamespace(name: "alloc", scope: !428)
!428 = !DINamespace(name: "alloc", scope: null)
!429 = !DISubroutineType(types: !430)
!430 = !{!431, !9, !9}
!431 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut u8", baseType: !37, size: 64, align: 64, dwarfAddressSpace: 0)
!432 = !{!433, !434, !435, !446}
!433 = !DILocalVariable(name: "size", arg: 1, scope: !425, file: !426, line: 328, type: !9)
!434 = !DILocalVariable(name: "align", arg: 2, scope: !425, file: !426, line: 328, type: !9)
!435 = !DILocalVariable(name: "layout", scope: !436, file: !426, line: 329, type: !437, align: 8)
!436 = distinct !DILexicalBlock(scope: !425, file: !426, line: 329, column: 5)
!437 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Layout", scope: !438, file: !2, size: 128, align: 64, elements: !440, templateParams: !23, identifier: "e572e2d8e4a66b3b4c62801a14a42022")
!438 = !DINamespace(name: "layout", scope: !439)
!439 = !DINamespace(name: "alloc", scope: !36)
!440 = !{!441, !442}
!441 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !437, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!442 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !437, file: !2, baseType: !443, size: 64, align: 64)
!443 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Alignment", scope: !44, file: !2, size: 64, align: 64, elements: !444, templateParams: !23, identifier: "53e7465057f5059f4d4815ecaef0aed4")
!444 = !{!445}
!445 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !443, file: !2, baseType: !43, size: 64, align: 64)
!446 = !DILocalVariable(name: "ptr", scope: !447, file: !426, line: 331, type: !448, align: 8)
!447 = distinct !DILexicalBlock(scope: !436, file: !426, line: 331, column: 9)
!448 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<[u8]>", scope: !449, file: !2, size: 128, align: 64, elements: !450, templateParams: !456, identifier: "ea95251820f559e0bdd42ec243da4f79")
!449 = !DINamespace(name: "non_null", scope: !45)
!450 = !{!451}
!451 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !448, file: !2, baseType: !452, size: 128, align: 64)
!452 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*const [u8]", file: !2, size: 128, align: 64, elements: !453, templateParams: !23, identifier: "a329dffc2f36de2e98a77091932cf429")
!453 = !{!454, !455}
!454 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !452, file: !2, baseType: !225, size: 64, align: 64)
!455 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !452, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!456 = !{!457}
!457 = !DITemplateTypeParameter(name: "T", type: !37)
!458 = !DILocation(line: 240, column: 17, scope: !459, inlinedAt: !485)
!459 = distinct !DISubprogram(name: "allocate", linkageName: "_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$8allocate17hdc062cb9c48ba1eeE", scope: !460, file: !426, line: 240, type: !461, scopeLine: 240, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !482)
!460 = !DINamespace(name: "{impl#1}", scope: !427)
!461 = !DISubroutineType(types: !462)
!462 = !{!463, !480, !437}
!463 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::ptr::non_null::NonNull<[u8]>, core::alloc::AllocError>", scope: !289, file: !2, size: 128, align: 64, elements: !464, templateParams: !23, identifier: "470de7d6de9fbee3663d1e141671a6e")
!464 = !{!465}
!465 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !463, file: !2, size: 128, align: 64, elements: !466, templateParams: !23, identifier: "51aed2fc79160140893dd6b7deb9b642", discriminator: !479)
!466 = !{!467, !475}
!467 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !465, file: !2, baseType: !468, size: 128, align: 64)
!468 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !463, file: !2, size: 128, align: 64, elements: !469, templateParams: !471, identifier: "5f970237e6f55a03c8a6d5e546051fe2")
!469 = !{!470}
!470 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !468, file: !2, baseType: !448, size: 128, align: 64)
!471 = !{!472, !473}
!472 = !DITemplateTypeParameter(name: "T", type: !448)
!473 = !DITemplateTypeParameter(name: "E", type: !474)
!474 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AllocError", scope: !439, file: !2, align: 8, elements: !23, identifier: "4a206373d5ca551dd28e3255f57855ed")
!475 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !465, file: !2, baseType: !476, size: 128, align: 64, extraData: i128 0)
!476 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !463, file: !2, size: 128, align: 64, elements: !477, templateParams: !471, identifier: "1daada0c240980d7c5e9605bf575cfcd")
!477 = !{!478}
!478 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !476, file: !2, baseType: !474, align: 8)
!479 = !DIDerivedType(tag: DW_TAG_member, scope: !463, file: !2, baseType: !46, size: 64, align: 64, flags: DIFlagArtificial)
!480 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::alloc::Global", baseType: !481, size: 64, align: 64, dwarfAddressSpace: 0)
!481 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Global", scope: !427, file: !2, align: 8, elements: !23, identifier: "88df75db01bbb9c13c65e01a4721ecc")
!482 = !{!483, !484}
!483 = !DILocalVariable(name: "self", scope: !459, file: !426, line: 240, type: !480, align: 8)
!484 = !DILocalVariable(name: "layout", arg: 2, scope: !459, file: !426, line: 240, type: !437)
!485 = !DILocation(line: 330, column: 18, scope: !436)
!486 = !DILocation(line: 328, column: 27, scope: !425)
!487 = !DILocalVariable(name: "size", arg: 1, scope: !488, file: !489, line: 118, type: !9)
!488 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h4029f0fc5e9a6f45E", scope: !437, file: !489, line: 118, type: !490, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !492, retainedNodes: !493)
!489 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/alloc/layout.rs", directory: "", checksumkind: CSK_MD5, checksum: "d613bdab018a93b8c272cd9c9695c075")
!490 = !DISubroutineType(types: !491)
!491 = !{!437, !9, !9}
!492 = !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h4029f0fc5e9a6f45E", scope: !437, file: !489, line: 118, type: !490, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!493 = !{!487, !494}
!494 = !DILocalVariable(name: "align", arg: 2, scope: !488, file: !489, line: 118, type: !9)
!495 = !DILocation(line: 118, column: 51, scope: !488, inlinedAt: !496)
!496 = !DILocation(line: 329, column: 27, scope: !425)
!497 = !DILocation(line: 328, column: 40, scope: !425)
!498 = !DILocation(line: 118, column: 64, scope: !488, inlinedAt: !496)
!499 = !DILocalVariable(name: "align", arg: 1, scope: !500, file: !501, line: 77, type: !9)
!500 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h08baf2f526d6e4c5E", scope: !443, file: !501, line: 77, type: !502, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !504, retainedNodes: !505)
!501 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/alignment.rs", directory: "", checksumkind: CSK_MD5, checksum: "09998dabf99f2d06bc79b524351f25b6")
!502 = !DISubroutineType(types: !503)
!503 = !{!443, !9}
!504 = !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h08baf2f526d6e4c5E", scope: !443, file: !501, line: 77, type: !502, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!505 = !{!499}
!506 = !DILocation(line: 77, column: 39, scope: !500, inlinedAt: !507)
!507 = !DILocation(line: 120, column: 40, scope: !488, inlinedAt: !496)
!508 = !DILocalVariable(name: "align", arg: 1, scope: !509, file: !501, line: 80, type: !9)
!509 = !DILexicalBlockFile(scope: !510, file: !501, discriminator: 0)
!510 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !512, file: !511, line: 2507, type: !514, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !516)
!511 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/intrinsics.rs", directory: "", checksumkind: CSK_MD5, checksum: "7539ce1ad5cc4da50c7ebea7f944cff0")
!512 = !DINamespace(name: "new_unchecked", scope: !513)
!513 = !DINamespace(name: "{impl#0}", scope: !44)
!514 = !DISubroutineType(types: !515)
!515 = !{null, !9}
!516 = !{!508}
!517 = !DILocation(line: 80, column: 13, scope: !509, inlinedAt: !518)
!518 = !DILocation(line: 2519, column: 13, scope: !519, inlinedAt: !507)
!519 = !DILexicalBlockFile(scope: !500, file: !511, discriminator: 0)
!520 = !DILocalVariable(name: "self", arg: 1, scope: !521, file: !522, line: 1267, type: !9)
!521 = !DILexicalBlockFile(scope: !523, file: !522, discriminator: 0)
!522 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "485b7f1260dde1d93a4b675baf0b06e5")
!523 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !525, file: !524, line: 2169, type: !527, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !530)
!524 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/uint_macros.rs", directory: "", checksumkind: CSK_MD5, checksum: "9f9a8c2611080e433b531f707b01187e")
!525 = !DINamespace(name: "{impl#11}", scope: !526)
!526 = !DINamespace(name: "num", scope: !36)
!527 = !DISubroutineType(types: !528)
!528 = !{!529, !9}
!529 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!530 = !{!520}
!531 = !DILocation(line: 1267, column: 5, scope: !521, inlinedAt: !532)
!532 = !DILocation(line: 82, column: 41, scope: !509, inlinedAt: !518)
!533 = !DILocalVariable(name: "self", arg: 1, scope: !534, file: !522, line: 1267, type: !9)
!534 = !DILexicalBlockFile(scope: !535, file: !522, discriminator: 0)
!535 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !525, file: !524, line: 106, type: !536, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !538)
!536 = !DISubroutineType(types: !537)
!537 = !{!249, !9}
!538 = !{!533}
!539 = !DILocation(line: 1267, column: 5, scope: !534, inlinedAt: !540)
!540 = !DILocation(line: 2170, column: 18, scope: !523, inlinedAt: !532)
!541 = !DILocation(line: 329, column: 9, scope: !436)
!542 = !DILocation(line: 240, column: 24, scope: !459, inlinedAt: !485)
!543 = !DILocalVariable(name: "self", arg: 1, scope: !544, file: !545, line: 325, type: !546)
!544 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h3dfa06c112a8c4d6E", scope: !546, file: !545, line: 325, type: !549, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !456, declaration: !551, retainedNodes: !552)
!545 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/non_null.rs", directory: "", checksumkind: CSK_MD5, checksum: "40b742b4ed978e8adca19e7a6eff23dc")
!546 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<u8>", scope: !449, file: !2, size: 64, align: 64, elements: !547, templateParams: !456, identifier: "90e58bc23055dca9c3925004006e86")
!547 = !{!548}
!548 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !546, file: !2, baseType: !153, size: 64, align: 64)
!549 = !DISubroutineType(types: !550)
!550 = !{!431, !546}
!551 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h3dfa06c112a8c4d6E", scope: !546, file: !545, line: 325, type: !549, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !456)
!552 = !{!543}
!553 = !DILocation(line: 325, column: 25, scope: !544, inlinedAt: !554)
!554 = !DILocation(line: 582, column: 32, scope: !555, inlinedAt: !561)
!555 = distinct !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$10as_mut_ptr17h5337dee98608c959E", scope: !448, file: !545, line: 581, type: !556, scopeLine: 581, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !456, declaration: !558, retainedNodes: !559)
!556 = !DISubroutineType(types: !557)
!557 = !{!431, !448}
!558 = !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$10as_mut_ptr17h5337dee98608c959E", scope: !448, file: !545, line: 581, type: !556, scopeLine: 581, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !456)
!559 = !{!560}
!560 = !DILocalVariable(name: "self", arg: 1, scope: !555, file: !545, line: 581, type: !448)
!561 = !DILocation(line: 331, column: 24, scope: !447)
!562 = !DILocation(line: 120, column: 18, scope: !488, inlinedAt: !496)
!563 = !DILocation(line: 241, column: 9, scope: !459, inlinedAt: !485)
!564 = !{i64 1, i64 -9223372036854775807}
!565 = !DILocation(line: 330, column: 11, scope: !436)
!566 = !DILocation(line: 330, column: 5, scope: !436)
!567 = !DILocation(line: 331, column: 12, scope: !436)
!568 = !DILocation(line: 331, column: 12, scope: !447)
!569 = !DILocation(line: 581, column: 29, scope: !555, inlinedAt: !561)
!570 = !DILocalVariable(name: "self", arg: 1, scope: !571, file: !545, line: 561, type: !448)
!571 = distinct !DISubprogram(name: "as_non_null_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$15as_non_null_ptr17hd706783b32e006a6E", scope: !448, file: !545, line: 561, type: !572, scopeLine: 561, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !456, declaration: !574, retainedNodes: !575)
!572 = !DISubroutineType(types: !573)
!573 = !{!546, !448}
!574 = !DISubprogram(name: "as_non_null_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$15as_non_null_ptr17hd706783b32e006a6E", scope: !448, file: !545, line: 561, type: !572, scopeLine: 561, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !456)
!575 = !{!570}
!576 = !DILocation(line: 561, column: 34, scope: !571, inlinedAt: !577)
!577 = !DILocation(line: 582, column: 14, scope: !555, inlinedAt: !561)
!578 = !DILocalVariable(name: "self", arg: 1, scope: !579, file: !545, line: 325, type: !448)
!579 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h2f45fa8162a4c7afE", scope: !448, file: !545, line: 325, type: !580, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !456, declaration: !586, retainedNodes: !587)
!580 = !DISubroutineType(types: !581)
!581 = !{!582, !448}
!582 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*mut [u8]", file: !2, size: 128, align: 64, elements: !583, templateParams: !23, identifier: "bd558e033735f213c244d7572860f8f0")
!583 = !{!584, !585}
!584 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !582, file: !2, baseType: !225, size: 64, align: 64)
!585 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !582, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!586 = !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h2f45fa8162a4c7afE", scope: !448, file: !545, line: 325, type: !580, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !456)
!587 = !{!578}
!588 = !DILocation(line: 325, column: 25, scope: !579, inlinedAt: !589)
!589 = !DILocation(line: 563, column: 46, scope: !571, inlinedAt: !577)
!590 = !DILocation(line: 326, column: 9, scope: !579, inlinedAt: !589)
!591 = !DILocalVariable(name: "self", arg: 1, scope: !592, file: !593, line: 2015, type: !582)
!592 = distinct !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr7mut_ptr41_$LT$impl$u20$$BP$mut$u20$$u5b$T$u5d$$GT$10as_mut_ptr17h17636a430f15f973E", scope: !594, file: !593, line: 2015, type: !596, scopeLine: 2015, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !456, retainedNodes: !598)
!593 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mut_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "eda7c59918c57fd8d0dc6c8dafe7fdbe")
!594 = !DINamespace(name: "{impl#1}", scope: !595)
!595 = !DINamespace(name: "mut_ptr", scope: !45)
!596 = !DISubroutineType(types: !597)
!597 = !{!431, !582}
!598 = !{!591}
!599 = !DILocation(line: 2015, column: 29, scope: !592, inlinedAt: !600)
!600 = !DILocation(line: 563, column: 55, scope: !571, inlinedAt: !577)
!601 = !DILocation(line: 2016, column: 9, scope: !592, inlinedAt: !600)
!602 = !DILocalVariable(name: "ptr", arg: 1, scope: !603, file: !545, line: 197, type: !431)
!603 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h44ea0b8acb069584E", scope: !546, file: !545, line: 197, type: !604, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !456, declaration: !606, retainedNodes: !607)
!604 = !DISubroutineType(types: !605)
!605 = !{!546, !431}
!606 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h44ea0b8acb069584E", scope: !546, file: !545, line: 197, type: !604, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !456)
!607 = !{!602}
!608 = !DILocation(line: 197, column: 39, scope: !603, inlinedAt: !609)
!609 = !DILocation(line: 563, column: 18, scope: !571, inlinedAt: !577)
!610 = !DILocalVariable(name: "ptr", arg: 1, scope: !611, file: !545, line: 200, type: !431)
!611 = !DILexicalBlockFile(scope: !612, file: !545, discriminator: 0)
!612 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h99c855ebd04c919bE", scope: !613, file: !511, line: 2507, type: !615, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !456, retainedNodes: !617)
!613 = !DINamespace(name: "new_unchecked", scope: !614)
!614 = !DINamespace(name: "{impl#3}", scope: !449)
!615 = !DISubroutineType(types: !616)
!616 = !{null, !431}
!617 = !{!610}
!618 = !DILocation(line: 200, column: 13, scope: !611, inlinedAt: !619)
!619 = !DILocation(line: 2519, column: 13, scope: !620, inlinedAt: !609)
!620 = !DILexicalBlockFile(scope: !603, file: !511, discriminator: 0)
!621 = !DILocalVariable(name: "self", arg: 1, scope: !622, file: !593, line: 34, type: !431)
!622 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h4c57e25c107950c4E", scope: !623, file: !593, line: 34, type: !624, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !456, retainedNodes: !626)
!623 = !DINamespace(name: "{impl#0}", scope: !595)
!624 = !DISubroutineType(types: !625)
!625 = !{!529, !431}
!626 = !{!621}
!627 = !DILocation(line: 34, column: 26, scope: !622, inlinedAt: !628)
!628 = !DILocation(line: 200, column: 138, scope: !611, inlinedAt: !619)
!629 = !DILocation(line: 201, column: 13, scope: !603, inlinedAt: !609)
!630 = !DILocation(line: 326, column: 9, scope: !544, inlinedAt: !554)
!631 = !DILocation(line: 334, column: 2, scope: !425)
!632 = !DILocation(line: 332, column: 19, scope: !436)
!633 = distinct !DISubprogram(name: "alloc_impl", linkageName: "_ZN5alloc5alloc6Global10alloc_impl17h84d23f5659828c4dE", scope: !481, file: !426, line: 176, type: !634, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !636, retainedNodes: !637)
!634 = !DISubroutineType(types: !635)
!635 = !{!463, !480, !437, !529}
!636 = !DISubprogram(name: "alloc_impl", linkageName: "_ZN5alloc5alloc6Global10alloc_impl17h84d23f5659828c4dE", scope: !481, file: !426, line: 176, type: !634, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!637 = !{!638, !639, !640, !641, !643, !645, !647, !667}
!638 = !DILocalVariable(name: "self", arg: 1, scope: !633, file: !426, line: 176, type: !480)
!639 = !DILocalVariable(name: "layout", arg: 2, scope: !633, file: !426, line: 176, type: !437)
!640 = !DILocalVariable(name: "zeroed", arg: 3, scope: !633, file: !426, line: 176, type: !529)
!641 = !DILocalVariable(name: "size", scope: !642, file: !426, line: 180, type: !9, align: 8)
!642 = distinct !DILexicalBlock(scope: !633, file: !426, line: 180, column: 13)
!643 = !DILocalVariable(name: "raw_ptr", scope: !644, file: !426, line: 181, type: !431, align: 8)
!644 = distinct !DILexicalBlock(scope: !642, file: !426, line: 181, column: 17)
!645 = !DILocalVariable(name: "ptr", scope: !646, file: !426, line: 182, type: !546, align: 8)
!646 = distinct !DILexicalBlock(scope: !644, file: !426, line: 182, column: 17)
!647 = !DILocalVariable(name: "residual", scope: !648, file: !426, line: 182, type: !649, align: 1)
!648 = distinct !DILexicalBlock(scope: !644, file: !426, line: 182, column: 66)
!649 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::convert::Infallible, core::alloc::AllocError>", scope: !289, file: !2, align: 8, elements: !650, templateParams: !23, identifier: "6483f73126044c05cc97441547ea288c")
!650 = !{!651}
!651 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !649, file: !2, align: 8, elements: !652, templateParams: !23, identifier: "eb2dad56da4c22ca433e9470ac3e399")
!652 = !{!653, !663}
!653 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !651, file: !2, baseType: !654, align: 8)
!654 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !649, file: !2, align: 8, elements: !655, templateParams: !661, identifier: "8aa4f10c78b59ee8dd356b443ef0272e")
!655 = !{!656}
!656 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !654, file: !2, baseType: !657, align: 8)
!657 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Infallible", scope: !658, file: !2, align: 8, elements: !659, templateParams: !23, identifier: "4b5e73032079eca1a92db1fdb16a024")
!658 = !DINamespace(name: "convert", scope: !36)
!659 = !{!660}
!660 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !657, file: !2, align: 8, elements: !23, identifier: "61f793cc911023eb491abdce4f35d471")
!661 = !{!662, !473}
!662 = !DITemplateTypeParameter(name: "T", type: !657)
!663 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !651, file: !2, baseType: !664, align: 8)
!664 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !649, file: !2, align: 8, elements: !665, templateParams: !661, identifier: "2d78e01b790a412d9e5db3ec421de039")
!665 = !{!666}
!666 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !664, file: !2, baseType: !474, align: 8)
!667 = !DILocalVariable(name: "val", scope: !668, file: !426, line: 182, type: !546, align: 8)
!668 = distinct !DILexicalBlock(scope: !644, file: !426, line: 182, column: 27)
!669 = !DILocation(line: 182, column: 66, scope: !648)
!670 = !DILocation(line: 517, column: 57, scope: !671, inlinedAt: !678)
!671 = distinct !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17hfb43f87288c2231eE", scope: !448, file: !545, line: 517, type: !672, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !456, declaration: !674, retainedNodes: !675)
!672 = !DISubroutineType(types: !673)
!673 = !{!448, !546, !9}
!674 = !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17hfb43f87288c2231eE", scope: !448, file: !545, line: 517, type: !672, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !456)
!675 = !{!676, !677}
!676 = !DILocalVariable(name: "data", arg: 1, scope: !671, file: !545, line: 517, type: !546)
!677 = !DILocalVariable(name: "len", scope: !671, file: !545, line: 517, type: !9, align: 8)
!678 = !DILocation(line: 178, column: 21, scope: !633)
!679 = !DILocation(line: 773, column: 56, scope: !680, inlinedAt: !686)
!680 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17hfff86ba76799d182E", scope: !45, file: !398, line: 773, type: !681, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !456, retainedNodes: !683)
!681 = !DISubroutineType(types: !682)
!682 = !{!582, !431, !9}
!683 = !{!684, !685}
!684 = !DILocalVariable(name: "data", arg: 1, scope: !680, file: !398, line: 773, type: !431)
!685 = !DILocalVariable(name: "len", scope: !680, file: !398, line: 773, type: !9, align: 8)
!686 = !DILocation(line: 519, column: 38, scope: !671, inlinedAt: !678)
!687 = !DILocation(line: 130, column: 5, scope: !688, inlinedAt: !697)
!688 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17h7afeefc087b95c24E", scope: !690, file: !689, line: 128, type: !691, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !456, retainedNodes: !694)
!689 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/metadata.rs", directory: "", checksumkind: CSK_MD5, checksum: "02a0aa93591cf45ea40bc18b5bf8fc0d")
!690 = !DINamespace(name: "metadata", scope: !45)
!691 = !DISubroutineType(types: !692)
!692 = !{!582, !693, !9}
!693 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut ()", baseType: !7, size: 64, align: 64, dwarfAddressSpace: 0)
!694 = !{!695, !696}
!695 = !DILocalVariable(name: "data_address", arg: 1, scope: !688, file: !689, line: 129, type: !693)
!696 = !DILocalVariable(name: "metadata", scope: !688, file: !689, line: 130, type: !9, align: 8)
!697 = !DILocation(line: 774, column: 5, scope: !680, inlinedAt: !686)
!698 = !DILocation(line: 1536, column: 32, scope: !699, inlinedAt: !704)
!699 = distinct !DISubprogram(name: "read_volatile<u8>", linkageName: "_ZN4core3ptr13read_volatile17h2880abb100592178E", scope: !45, file: !398, line: 1536, type: !700, scopeLine: 1536, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !456, retainedNodes: !702)
!700 = !DISubroutineType(types: !701)
!701 = !{!37, !153}
!702 = !{!703}
!703 = !DILocalVariable(name: "src", scope: !699, file: !398, line: 1536, type: !153, align: 8)
!704 = !DILocation(line: 96, column: 9, scope: !705, inlinedAt: !710)
!705 = distinct !DISubprogram(name: "alloc", linkageName: "_ZN5alloc5alloc5alloc17hede86e7077223464E", scope: !427, file: !426, line: 92, type: !706, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !708)
!706 = !DISubroutineType(types: !707)
!707 = !{!431, !437}
!708 = !{!709}
!709 = !DILocalVariable(name: "layout", scope: !705, file: !426, line: 92, type: !437, align: 8)
!710 = !DILocation(line: 181, column: 73, scope: !642)
!711 = !DILocalVariable(name: "err", scope: !712, file: !713, line: 1207, type: !474, align: 1)
!712 = distinct !DISubprogram(name: "ok_or<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN4core6option15Option$LT$T$GT$5ok_or17hfd700bd715983170E", scope: !714, file: !713, line: 1207, type: !727, scopeLine: 1207, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !737, declaration: !743, retainedNodes: !744)
!713 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/option.rs", directory: "", checksumkind: CSK_MD5, checksum: "e360d39c1fcd7b986ad585271cd47867")
!714 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<core::ptr::non_null::NonNull<u8>>", scope: !230, file: !2, size: 64, align: 64, elements: !715, templateParams: !23, identifier: "efa0cccd4852b06257c336f5346600bf")
!715 = !{!716}
!716 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !714, file: !2, size: 64, align: 64, elements: !717, templateParams: !23, identifier: "254745ba4b2e3a70cd1666d9d81e3510", discriminator: !726)
!717 = !{!718, !722}
!718 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !716, file: !2, baseType: !719, size: 64, align: 64, extraData: i128 0)
!719 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !714, file: !2, size: 64, align: 64, elements: !23, templateParams: !720, identifier: "153bcace1956b6211e8959704a624e41")
!720 = !{!721}
!721 = !DITemplateTypeParameter(name: "T", type: !546)
!722 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !716, file: !2, baseType: !723, size: 64, align: 64)
!723 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !714, file: !2, size: 64, align: 64, elements: !724, templateParams: !720, identifier: "7dd11dd161ed51293720a52a1a2243b")
!724 = !{!725}
!725 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !723, file: !2, baseType: !546, size: 64, align: 64)
!726 = !DIDerivedType(tag: DW_TAG_member, scope: !714, file: !2, baseType: !46, size: 64, align: 64, flags: DIFlagArtificial)
!727 = !DISubroutineType(types: !728)
!728 = !{!729, !714, !474}
!729 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", scope: !289, file: !2, size: 64, align: 64, elements: !730, templateParams: !23, identifier: "ae4735918fc9bc935c2013fc5a42782a")
!730 = !{!731}
!731 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !729, file: !2, size: 64, align: 64, elements: !732, templateParams: !23, identifier: "cb2abf5162d6c3c2a2199a679e57ef44", discriminator: !742)
!732 = !{!733, !738}
!733 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !731, file: !2, baseType: !734, size: 64, align: 64)
!734 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !729, file: !2, size: 64, align: 64, elements: !735, templateParams: !737, identifier: "16688262f6865a0167ebcfdabcbea8f8")
!735 = !{!736}
!736 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !734, file: !2, baseType: !546, size: 64, align: 64)
!737 = !{!721, !473}
!738 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !731, file: !2, baseType: !739, size: 64, align: 64, extraData: i128 0)
!739 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !729, file: !2, size: 64, align: 64, elements: !740, templateParams: !737, identifier: "8b0c006a701159c6ebc86ff402d6fa3b")
!740 = !{!741}
!741 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !739, file: !2, baseType: !474, align: 8)
!742 = !DIDerivedType(tag: DW_TAG_member, scope: !729, file: !2, baseType: !46, size: 64, align: 64, flags: DIFlagArtificial)
!743 = !DISubprogram(name: "ok_or<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN4core6option15Option$LT$T$GT$5ok_or17hfd700bd715983170E", scope: !714, file: !713, line: 1207, type: !727, scopeLine: 1207, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !737)
!744 = !{!745, !711, !746}
!745 = !DILocalVariable(name: "self", arg: 1, scope: !712, file: !713, line: 1207, type: !714)
!746 = !DILocalVariable(name: "v", scope: !747, file: !713, line: 1209, type: !546, align: 8)
!747 = distinct !DILexicalBlock(scope: !712, file: !713, line: 1209, column: 13)
!748 = !DILocation(line: 1207, column: 27, scope: !712, inlinedAt: !749)
!749 = !DILocation(line: 182, column: 49, scope: !644)
!750 = !DILocalVariable(name: "e", scope: !751, file: !752, line: 1950, type: !474, align: 1)
!751 = distinct !DILexicalBlock(scope: !753, file: !752, line: 1950, column: 13)
!752 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/result.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc5a60bd854808f064598d4193434956")
!753 = distinct !DISubprogram(name: "branch<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN79_$LT$core..result..Result$LT$T$C$E$GT$$u20$as$u20$core..ops..try_trait..Try$GT$6branch17hbe939504032cb778E", scope: !754, file: !752, line: 1947, type: !755, scopeLine: 1947, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !737, retainedNodes: !774)
!754 = !DINamespace(name: "{impl#26}", scope: !289)
!755 = !DISubroutineType(types: !756)
!756 = !{!757, !729}
!757 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ControlFlow<core::result::Result<core::convert::Infallible, core::alloc::AllocError>, core::ptr::non_null::NonNull<u8>>", scope: !758, file: !2, size: 64, align: 64, elements: !759, templateParams: !23, identifier: "2b1bc1f25ca4f7899b86e2e7039c4df9")
!758 = !DINamespace(name: "control_flow", scope: !372)
!759 = !{!760}
!760 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !757, file: !2, size: 64, align: 64, elements: !761, templateParams: !23, identifier: "fd1316eb2883f5ae608cf6f1ac568676", discriminator: !773)
!761 = !{!762, !769}
!762 = !DIDerivedType(tag: DW_TAG_member, name: "Continue", scope: !760, file: !2, baseType: !763, size: 64, align: 64)
!763 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Continue", scope: !757, file: !2, size: 64, align: 64, elements: !764, templateParams: !766, identifier: "e7ebe7feacb8f42da794555eb78a7240")
!764 = !{!765}
!765 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !763, file: !2, baseType: !546, size: 64, align: 64)
!766 = !{!767, !768}
!767 = !DITemplateTypeParameter(name: "B", type: !649)
!768 = !DITemplateTypeParameter(name: "C", type: !546)
!769 = !DIDerivedType(tag: DW_TAG_member, name: "Break", scope: !760, file: !2, baseType: !770, size: 64, align: 64, extraData: i128 0)
!770 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Break", scope: !757, file: !2, size: 64, align: 64, elements: !771, templateParams: !766, identifier: "99f79ef63e652b8dfab744ac31b0a50d")
!771 = !{!772}
!772 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !770, file: !2, baseType: !649, align: 8)
!773 = !DIDerivedType(tag: DW_TAG_member, scope: !757, file: !2, baseType: !46, size: 64, align: 64, flags: DIFlagArtificial)
!774 = !{!775, !776, !750}
!775 = !DILocalVariable(name: "self", arg: 1, scope: !753, file: !752, line: 1947, type: !729)
!776 = !DILocalVariable(name: "v", scope: !777, file: !752, line: 1949, type: !546, align: 8)
!777 = distinct !DILexicalBlock(scope: !753, file: !752, line: 1949, column: 13)
!778 = !DILocation(line: 1950, column: 17, scope: !751, inlinedAt: !779)
!779 = !DILocation(line: 182, column: 27, scope: !644)
!780 = !DILocalVariable(name: "residual", scope: !781, file: !752, line: 1959, type: !649, align: 1)
!781 = distinct !DISubprogram(name: "from_residual<core::ptr::non_null::NonNull<[u8]>, core::alloc::AllocError, core::alloc::AllocError>", linkageName: "_ZN153_$LT$core..result..Result$LT$T$C$F$GT$$u20$as$u20$core..ops..try_trait..FromResidual$LT$core..result..Result$LT$core..convert..Infallible$C$E$GT$$GT$$GT$13from_residual17h2b489daf4a3e6050E", scope: !782, file: !752, line: 1959, type: !783, scopeLine: 1959, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !796, retainedNodes: !793)
!782 = !DINamespace(name: "{impl#27}", scope: !289)
!783 = !DISubroutineType(types: !784)
!784 = !{!463, !649, !785}
!785 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::panic::location::Location", baseType: !786, size: 64, align: 64, dwarfAddressSpace: 0)
!786 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Location", scope: !787, file: !2, size: 192, align: 64, elements: !789, templateParams: !23, identifier: "f862a06a515bcb95b0a2474a4028877b")
!787 = !DINamespace(name: "location", scope: !788)
!788 = !DINamespace(name: "panic", scope: !36)
!789 = !{!790, !791, !792}
!790 = !DIDerivedType(tag: DW_TAG_member, name: "file", scope: !786, file: !2, baseType: !222, size: 128, align: 64)
!791 = !DIDerivedType(tag: DW_TAG_member, name: "line", scope: !786, file: !2, baseType: !249, size: 32, align: 32, offset: 128)
!792 = !DIDerivedType(tag: DW_TAG_member, name: "col", scope: !786, file: !2, baseType: !249, size: 32, align: 32, offset: 160)
!793 = !{!780, !794}
!794 = !DILocalVariable(name: "e", scope: !795, file: !752, line: 1961, type: !474, align: 1)
!795 = distinct !DILexicalBlock(scope: !781, file: !752, line: 1961, column: 13)
!796 = !{!472, !473, !797}
!797 = !DITemplateTypeParameter(name: "F", type: !474)
!798 = !DILocation(line: 1959, column: 22, scope: !781, inlinedAt: !799)
!799 = !DILocation(line: 182, column: 27, scope: !648)
!800 = !DILocation(line: 1961, column: 17, scope: !795, inlinedAt: !799)
!801 = !DILocalVariable(name: "t", scope: !802, file: !803, line: 725, type: !474, align: 1)
!802 = distinct !DISubprogram(name: "from<core::alloc::AllocError>", linkageName: "_ZN50_$LT$T$u20$as$u20$core..convert..From$LT$T$GT$$GT$4from17hde3c099205ba1d1aE", scope: !804, file: !803, line: 725, type: !805, scopeLine: 725, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !808, retainedNodes: !807)
!803 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/convert/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "531608a51cd1b9b3916a83566b62987f")
!804 = !DINamespace(name: "{impl#4}", scope: !658)
!805 = !DISubroutineType(types: !806)
!806 = !{null, !474}
!807 = !{!801}
!808 = !{!809}
!809 = !DITemplateTypeParameter(name: "T", type: !474)
!810 = !DILocation(line: 725, column: 13, scope: !802, inlinedAt: !811)
!811 = !DILocation(line: 1961, column: 27, scope: !795, inlinedAt: !799)
!812 = !DILocation(line: 176, column: 19, scope: !633)
!813 = !DILocation(line: 176, column: 26, scope: !633)
!814 = !DILocalVariable(name: "self", arg: 1, scope: !815, file: !489, line: 128, type: !821)
!815 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h1c8e84118421c186E", scope: !437, file: !489, line: 128, type: !816, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !819, retainedNodes: !820)
!816 = !DISubroutineType(types: !817)
!817 = !{!9, !818}
!818 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::alloc::layout::Layout", baseType: !437, size: 64, align: 64, dwarfAddressSpace: 0)
!819 = !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h1c8e84118421c186E", scope: !437, file: !489, line: 128, type: !816, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!820 = !{!814}
!821 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::alloc::layout::Layout", baseType: !437, size: 64, align: 64, dwarfAddressSpace: 0)
!822 = !DILocation(line: 128, column: 23, scope: !815, inlinedAt: !823)
!823 = !DILocation(line: 177, column: 22, scope: !633)
!824 = !DILocalVariable(name: "self", arg: 1, scope: !825, file: !489, line: 214, type: !821)
!825 = distinct !DISubprogram(name: "dangling", linkageName: "_ZN4core5alloc6layout6Layout8dangling17h2ad36444f0e5cf60E", scope: !437, file: !489, line: 214, type: !826, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !828, retainedNodes: !829)
!826 = !DISubroutineType(types: !827)
!827 = !{!546, !818}
!828 = !DISubprogram(name: "dangling", linkageName: "_ZN4core5alloc6layout6Layout8dangling17h2ad36444f0e5cf60E", scope: !437, file: !489, line: 214, type: !826, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!829 = !{!824}
!830 = !DILocation(line: 214, column: 27, scope: !825, inlinedAt: !831)
!831 = !DILocation(line: 178, column: 58, scope: !633)
!832 = !DILocalVariable(name: "self", arg: 1, scope: !833, file: !489, line: 139, type: !821)
!833 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17hd40535797ce37825E", scope: !437, file: !489, line: 139, type: !816, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !834, retainedNodes: !835)
!834 = !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17hd40535797ce37825E", scope: !437, file: !489, line: 139, type: !816, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!835 = !{!832}
!836 = !DILocation(line: 139, column: 24, scope: !833, inlinedAt: !837)
!837 = !DILocation(line: 216, column: 76, scope: !825, inlinedAt: !831)
!838 = !DILocation(line: 176, column: 42, scope: !633)
!839 = !DILocation(line: 517, column: 39, scope: !671, inlinedAt: !678)
!840 = !DILocalVariable(name: "self", arg: 1, scope: !841, file: !545, line: 325, type: !546)
!841 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h3dfa06c112a8c4d6E", scope: !546, file: !545, line: 325, type: !549, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !456, declaration: !551, retainedNodes: !842)
!842 = !{!840}
!843 = !DILocation(line: 325, column: 25, scope: !841, inlinedAt: !844)
!844 = !DILocation(line: 519, column: 75, scope: !671, inlinedAt: !678)
!845 = !DILocation(line: 181, column: 21, scope: !644)
!846 = !DILocation(line: 1947, column: 15, scope: !753, inlinedAt: !779)
!847 = !DILocation(line: 1207, column: 21, scope: !712, inlinedAt: !749)
!848 = !DILocation(line: 129, column: 9, scope: !815, inlinedAt: !823)
!849 = !DILocation(line: 180, column: 13, scope: !642)
!850 = !DILocalVariable(name: "len", arg: 2, scope: !851, file: !545, line: 517, type: !9)
!851 = distinct !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17hfb43f87288c2231eE", scope: !448, file: !545, line: 517, type: !672, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !456, declaration: !674, retainedNodes: !852)
!852 = !{!853, !850}
!853 = !DILocalVariable(name: "data", arg: 1, scope: !851, file: !545, line: 517, type: !546)
!854 = !DILocation(line: 517, column: 57, scope: !851, inlinedAt: !855)
!855 = !DILocation(line: 183, column: 20, scope: !646)
!856 = !DILocalVariable(name: "len", arg: 2, scope: !857, file: !398, line: 773, type: !9)
!857 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17hfff86ba76799d182E", scope: !45, file: !398, line: 773, type: !681, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !456, retainedNodes: !858)
!858 = !{!859, !856}
!859 = !DILocalVariable(name: "data", arg: 1, scope: !857, file: !398, line: 773, type: !431)
!860 = !DILocation(line: 773, column: 56, scope: !857, inlinedAt: !861)
!861 = !DILocation(line: 519, column: 38, scope: !851, inlinedAt: !855)
!862 = !DILocalVariable(name: "metadata", arg: 2, scope: !863, file: !689, line: 130, type: !9)
!863 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17h7afeefc087b95c24E", scope: !690, file: !689, line: 128, type: !691, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !456, retainedNodes: !864)
!864 = !{!865, !862}
!865 = !DILocalVariable(name: "data_address", arg: 1, scope: !863, file: !689, line: 129, type: !693)
!866 = !DILocation(line: 130, column: 5, scope: !863, inlinedAt: !867)
!867 = !DILocation(line: 774, column: 5, scope: !857, inlinedAt: !861)
!868 = !DILocation(line: 177, column: 9, scope: !633)
!869 = !DILocation(line: 140, column: 9, scope: !833, inlinedAt: !837)
!870 = !DILocalVariable(name: "self", arg: 1, scope: !871, file: !501, line: 95, type: !443)
!871 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h33064bb3cb2e5fa7E", scope: !443, file: !501, line: 95, type: !872, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !874, retainedNodes: !875)
!872 = !DISubroutineType(types: !873)
!873 = !{!9, !443}
!874 = !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h33064bb3cb2e5fa7E", scope: !443, file: !501, line: 95, type: !872, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!875 = !{!870}
!876 = !DILocation(line: 95, column: 27, scope: !871, inlinedAt: !877)
!877 = !DILocation(line: 140, column: 20, scope: !833, inlinedAt: !837)
!878 = !DILocation(line: 96, column: 9, scope: !871, inlinedAt: !877)
!879 = !DILocalVariable(name: "addr", arg: 1, scope: !880, file: !398, line: 600, type: !9)
!880 = distinct !DISubprogram(name: "invalid_mut<u8>", linkageName: "_ZN4core3ptr11invalid_mut17h7fbbc1d19ccac3bfE", scope: !45, file: !398, line: 600, type: !881, scopeLine: 600, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !456, retainedNodes: !883)
!881 = !DISubroutineType(types: !882)
!882 = !{!431, !9}
!883 = !{!879}
!884 = !DILocation(line: 600, column: 29, scope: !880, inlinedAt: !885)
!885 = !DILocation(line: 216, column: 41, scope: !825, inlinedAt: !831)
!886 = !DILocation(line: 606, column: 14, scope: !880, inlinedAt: !885)
!887 = !DILocalVariable(name: "ptr", arg: 1, scope: !888, file: !545, line: 197, type: !431)
!888 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h44ea0b8acb069584E", scope: !546, file: !545, line: 197, type: !604, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !456, declaration: !606, retainedNodes: !889)
!889 = !{!887}
!890 = !DILocation(line: 197, column: 39, scope: !888, inlinedAt: !891)
!891 = !DILocation(line: 216, column: 18, scope: !825, inlinedAt: !831)
!892 = !DILocalVariable(name: "ptr", arg: 1, scope: !893, file: !545, line: 200, type: !431)
!893 = !DILexicalBlockFile(scope: !894, file: !545, discriminator: 0)
!894 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h99c855ebd04c919bE", scope: !613, file: !511, line: 2507, type: !615, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !456, retainedNodes: !895)
!895 = !{!892}
!896 = !DILocation(line: 200, column: 13, scope: !893, inlinedAt: !897)
!897 = !DILocation(line: 2519, column: 13, scope: !898, inlinedAt: !891)
!898 = !DILexicalBlockFile(scope: !888, file: !511, discriminator: 0)
!899 = !DILocalVariable(name: "self", arg: 1, scope: !900, file: !593, line: 34, type: !431)
!900 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h4c57e25c107950c4E", scope: !623, file: !593, line: 34, type: !624, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !456, retainedNodes: !901)
!901 = !{!899}
!902 = !DILocation(line: 34, column: 26, scope: !900, inlinedAt: !903)
!903 = !DILocation(line: 200, column: 138, scope: !893, inlinedAt: !897)
!904 = !DILocation(line: 201, column: 13, scope: !888, inlinedAt: !891)
!905 = !DILocation(line: 326, column: 9, scope: !841, inlinedAt: !844)
!906 = !DILocation(line: 773, column: 42, scope: !680, inlinedAt: !686)
!907 = !DILocalVariable(name: "self", arg: 1, scope: !908, file: !593, line: 58, type: !431)
!908 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17hfe8642259fd4a4a3E", scope: !623, file: !593, line: 58, type: !909, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !912, retainedNodes: !911)
!909 = !DISubroutineType(types: !910)
!910 = !{!693, !431}
!911 = !{!907}
!912 = !{!457, !913}
!913 = !DITemplateTypeParameter(name: "U", type: !7)
!914 = !DILocation(line: 58, column: 26, scope: !908, inlinedAt: !915)
!915 = !DILocation(line: 774, column: 29, scope: !680, inlinedAt: !686)
!916 = !DILocation(line: 59, column: 9, scope: !908, inlinedAt: !915)
!917 = !DILocation(line: 129, column: 5, scope: !688, inlinedAt: !697)
!918 = !DILocation(line: 135, column: 36, scope: !688, inlinedAt: !697)
!919 = !DILocation(line: 135, column: 14, scope: !688, inlinedAt: !697)
!920 = !DILocalVariable(name: "ptr", arg: 1, scope: !921, file: !545, line: 197, type: !582)
!921 = distinct !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h455f820481c7be7fE", scope: !448, file: !545, line: 197, type: !922, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !456, declaration: !924, retainedNodes: !925)
!922 = !DISubroutineType(types: !923)
!923 = !{!448, !582}
!924 = !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h455f820481c7be7fE", scope: !448, file: !545, line: 197, type: !922, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !456)
!925 = !{!920}
!926 = !DILocation(line: 197, column: 39, scope: !921, inlinedAt: !927)
!927 = !DILocation(line: 519, column: 18, scope: !671, inlinedAt: !678)
!928 = !DILocalVariable(name: "ptr", arg: 1, scope: !929, file: !545, line: 200, type: !582)
!929 = !DILexicalBlockFile(scope: !930, file: !545, discriminator: 0)
!930 = distinct !DISubprogram(name: "runtime<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17ha376694190e99b15E", scope: !613, file: !511, line: 2507, type: !931, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !456, retainedNodes: !933)
!931 = !DISubroutineType(types: !932)
!932 = !{null, !582}
!933 = !{!928}
!934 = !DILocation(line: 200, column: 13, scope: !929, inlinedAt: !935)
!935 = !DILocation(line: 2519, column: 13, scope: !936, inlinedAt: !927)
!936 = !DILexicalBlockFile(scope: !921, file: !511, discriminator: 0)
!937 = !DILocalVariable(name: "self", arg: 1, scope: !938, file: !593, line: 34, type: !582)
!938 = distinct !DISubprogram(name: "is_null<[u8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17he651f391be46d6e6E", scope: !623, file: !593, line: 34, type: !939, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !456, retainedNodes: !941)
!939 = !DISubroutineType(types: !940)
!940 = !{!529, !582}
!941 = !{!937}
!942 = !DILocation(line: 34, column: 26, scope: !938, inlinedAt: !943)
!943 = !DILocation(line: 200, column: 138, scope: !929, inlinedAt: !935)
!944 = !DILocation(line: 201, column: 13, scope: !921, inlinedAt: !927)
!945 = !DILocation(line: 178, column: 18, scope: !633)
!946 = !DILocation(line: 178, column: 72, scope: !633)
!947 = !DILocation(line: 181, column: 34, scope: !642)
!948 = !DILocation(line: 186, column: 6, scope: !633)
!949 = !DILocation(line: 181, column: 79, scope: !642)
!950 = !DILocation(line: 92, column: 21, scope: !705, inlinedAt: !710)
!951 = !DILocalVariable(name: "self", scope: !952, file: !489, line: 128, type: !821, align: 8)
!952 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h1c8e84118421c186E", scope: !437, file: !489, line: 128, type: !816, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !819, retainedNodes: !953)
!953 = !{!951}
!954 = !DILocation(line: 128, column: 23, scope: !952, inlinedAt: !955)
!955 = !DILocation(line: 98, column: 29, scope: !705, inlinedAt: !710)
!956 = !DILocalVariable(name: "self", scope: !957, file: !489, line: 139, type: !821, align: 8)
!957 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17hd40535797ce37825E", scope: !437, file: !489, line: 139, type: !816, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !834, retainedNodes: !958)
!958 = !{!956}
!959 = !DILocation(line: 139, column: 24, scope: !957, inlinedAt: !960)
!960 = !DILocation(line: 98, column: 44, scope: !705, inlinedAt: !710)
!961 = !DILocalVariable(name: "self", arg: 1, scope: !962, file: !501, line: 95, type: !443)
!962 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h33064bb3cb2e5fa7E", scope: !443, file: !501, line: 95, type: !872, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !874, retainedNodes: !963)
!963 = !{!961}
!964 = !DILocation(line: 95, column: 27, scope: !962, inlinedAt: !965)
!965 = !DILocation(line: 140, column: 20, scope: !957, inlinedAt: !960)
!966 = !DILocation(line: 1543, column: 9, scope: !699, inlinedAt: !704)
!967 = !DILocation(line: 96, column: 9, scope: !962, inlinedAt: !965)
!968 = !DILocation(line: 98, column: 9, scope: !705, inlinedAt: !710)
!969 = !DILocation(line: 181, column: 31, scope: !642)
!970 = !DILocation(line: 181, column: 56, scope: !642)
!971 = !DILocalVariable(name: "layout", scope: !972, file: !426, line: 169, type: !437, align: 8)
!972 = distinct !DISubprogram(name: "alloc_zeroed", linkageName: "_ZN5alloc5alloc12alloc_zeroed17h3340e89410ed09ebE", scope: !427, file: !426, line: 169, type: !706, scopeLine: 169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !973)
!973 = !{!971}
!974 = !DILocation(line: 169, column: 28, scope: !972, inlinedAt: !975)
!975 = !DILocation(line: 181, column: 43, scope: !642)
!976 = !DILocalVariable(name: "self", scope: !977, file: !489, line: 128, type: !821, align: 8)
!977 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h1c8e84118421c186E", scope: !437, file: !489, line: 128, type: !816, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !819, retainedNodes: !978)
!978 = !{!976}
!979 = !DILocation(line: 128, column: 23, scope: !977, inlinedAt: !980)
!980 = !DILocation(line: 170, column: 41, scope: !972, inlinedAt: !975)
!981 = !DILocalVariable(name: "self", scope: !982, file: !489, line: 139, type: !821, align: 8)
!982 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17hd40535797ce37825E", scope: !437, file: !489, line: 139, type: !816, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !834, retainedNodes: !983)
!983 = !{!981}
!984 = !DILocation(line: 139, column: 24, scope: !982, inlinedAt: !985)
!985 = !DILocation(line: 170, column: 56, scope: !972, inlinedAt: !975)
!986 = !DILocalVariable(name: "self", arg: 1, scope: !987, file: !501, line: 95, type: !443)
!987 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h33064bb3cb2e5fa7E", scope: !443, file: !501, line: 95, type: !872, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !874, retainedNodes: !988)
!988 = !{!986}
!989 = !DILocation(line: 95, column: 27, scope: !987, inlinedAt: !990)
!990 = !DILocation(line: 140, column: 20, scope: !982, inlinedAt: !985)
!991 = !DILocation(line: 96, column: 9, scope: !987, inlinedAt: !990)
!992 = !DILocation(line: 170, column: 14, scope: !972, inlinedAt: !975)
!993 = !DILocation(line: 182, column: 40, scope: !644)
!994 = !DILocalVariable(name: "ptr", arg: 1, scope: !995, file: !545, line: 222, type: !431)
!995 = distinct !DISubprogram(name: "new<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$3new17h4259406c14566d23E", scope: !546, file: !545, line: 222, type: !996, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !456, declaration: !998, retainedNodes: !999)
!996 = !DISubroutineType(types: !997)
!997 = !{!714, !431}
!998 = !DISubprogram(name: "new<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$3new17h4259406c14566d23E", scope: !546, file: !545, line: 222, type: !996, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !456)
!999 = !{!994}
!1000 = !DILocation(line: 222, column: 22, scope: !995, inlinedAt: !779)
!1001 = !DILocalVariable(name: "self", arg: 1, scope: !1002, file: !593, line: 34, type: !431)
!1002 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h4c57e25c107950c4E", scope: !623, file: !593, line: 34, type: !624, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !456, retainedNodes: !1003)
!1003 = !{!1001}
!1004 = !DILocation(line: 34, column: 26, scope: !1002, inlinedAt: !1005)
!1005 = !DILocation(line: 223, column: 17, scope: !995, inlinedAt: !779)
!1006 = !DILocalVariable(name: "ptr", arg: 1, scope: !1007, file: !593, line: 36, type: !431)
!1007 = distinct !DISubprogram(name: "runtime_impl", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null12runtime_impl17he1ae232940302e32E", scope: !1008, file: !593, line: 36, type: !624, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1009)
!1008 = !DINamespace(name: "is_null", scope: !623)
!1009 = !{!1006}
!1010 = !DILocation(line: 36, column: 25, scope: !1007, inlinedAt: !1011)
!1011 = !DILocation(line: 51, column: 18, scope: !1002, inlinedAt: !1005)
!1012 = !DILocalVariable(name: "self", arg: 1, scope: !1013, file: !593, line: 210, type: !431)
!1013 = distinct !DISubprogram(name: "addr<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4addr17hc8bfa6286885fd61E", scope: !623, file: !593, line: 210, type: !1014, scopeLine: 210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !456, retainedNodes: !1016)
!1014 = !DISubroutineType(types: !1015)
!1015 = !{!9, !431}
!1016 = !{!1012}
!1017 = !DILocation(line: 210, column: 17, scope: !1013, inlinedAt: !1018)
!1018 = !DILocation(line: 37, column: 17, scope: !1007, inlinedAt: !1011)
!1019 = !DILocalVariable(name: "self", arg: 1, scope: !1020, file: !593, line: 58, type: !431)
!1020 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17hfe8642259fd4a4a3E", scope: !623, file: !593, line: 58, type: !909, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !912, retainedNodes: !1021)
!1021 = !{!1019}
!1022 = !DILocation(line: 58, column: 26, scope: !1020, inlinedAt: !1023)
!1023 = !DILocation(line: 214, column: 38, scope: !1013, inlinedAt: !1018)
!1024 = !DILocalVariable(name: "ptr", arg: 1, scope: !1025, file: !545, line: 197, type: !431)
!1025 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h44ea0b8acb069584E", scope: !546, file: !545, line: 197, type: !604, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !456, declaration: !606, retainedNodes: !1026)
!1026 = !{!1024}
!1027 = !DILocation(line: 197, column: 39, scope: !1025, inlinedAt: !1028)
!1028 = !DILocation(line: 225, column: 27, scope: !995, inlinedAt: !779)
!1029 = !DILocalVariable(name: "ptr", arg: 1, scope: !1030, file: !545, line: 200, type: !431)
!1030 = !DILexicalBlockFile(scope: !1031, file: !545, discriminator: 0)
!1031 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h99c855ebd04c919bE", scope: !613, file: !511, line: 2507, type: !615, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !456, retainedNodes: !1032)
!1032 = !{!1029}
!1033 = !DILocation(line: 200, column: 13, scope: !1030, inlinedAt: !1034)
!1034 = !DILocation(line: 2519, column: 13, scope: !1035, inlinedAt: !1028)
!1035 = !DILexicalBlockFile(scope: !1025, file: !511, discriminator: 0)
!1036 = !DILocalVariable(name: "self", arg: 1, scope: !1037, file: !593, line: 34, type: !431)
!1037 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h4c57e25c107950c4E", scope: !623, file: !593, line: 34, type: !624, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !456, retainedNodes: !1038)
!1038 = !{!1036}
!1039 = !DILocation(line: 34, column: 26, scope: !1037, inlinedAt: !1040)
!1040 = !DILocation(line: 200, column: 138, scope: !1030, inlinedAt: !1034)
!1041 = !DILocation(line: 214, column: 18, scope: !1013, inlinedAt: !1018)
!1042 = !DILocation(line: 37, column: 13, scope: !1007, inlinedAt: !1011)
!1043 = !DILocation(line: 223, column: 12, scope: !995, inlinedAt: !779)
!1044 = !DILocation(line: 227, column: 13, scope: !995, inlinedAt: !779)
!1045 = !DILocation(line: 223, column: 9, scope: !995, inlinedAt: !779)
!1046 = !DILocation(line: 201, column: 13, scope: !1025, inlinedAt: !1028)
!1047 = !DILocation(line: 225, column: 13, scope: !995, inlinedAt: !779)
!1048 = !DILocation(line: 1208, column: 15, scope: !712, inlinedAt: !749)
!1049 = !DILocation(line: 1208, column: 9, scope: !712, inlinedAt: !749)
!1050 = !DILocation(line: 1210, column: 21, scope: !712, inlinedAt: !749)
!1051 = !DILocation(line: 1210, column: 28, scope: !712, inlinedAt: !749)
!1052 = !DILocation(line: 1209, column: 18, scope: !712, inlinedAt: !749)
!1053 = !DILocation(line: 1209, column: 18, scope: !747, inlinedAt: !749)
!1054 = !DILocation(line: 1209, column: 24, scope: !747, inlinedAt: !749)
!1055 = !DILocation(line: 1209, column: 28, scope: !712, inlinedAt: !749)
!1056 = !DILocation(line: 1948, column: 15, scope: !753, inlinedAt: !779)
!1057 = !DILocation(line: 1948, column: 9, scope: !753, inlinedAt: !779)
!1058 = !DILocation(line: 1949, column: 16, scope: !753, inlinedAt: !779)
!1059 = !DILocation(line: 1949, column: 16, scope: !777, inlinedAt: !779)
!1060 = !DILocation(line: 1949, column: 22, scope: !777, inlinedAt: !779)
!1061 = !DILocation(line: 1949, column: 45, scope: !753, inlinedAt: !779)
!1062 = !DILocation(line: 1950, column: 23, scope: !751, inlinedAt: !779)
!1063 = !DILocation(line: 1950, column: 48, scope: !753, inlinedAt: !779)
!1064 = !DILocation(line: 182, column: 21, scope: !646)
!1065 = !DILocation(line: 182, column: 27, scope: !668)
!1066 = !DILocation(line: 517, column: 39, scope: !851, inlinedAt: !855)
!1067 = !DILocalVariable(name: "self", arg: 1, scope: !1068, file: !545, line: 325, type: !546)
!1068 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h3dfa06c112a8c4d6E", scope: !546, file: !545, line: 325, type: !549, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !456, declaration: !551, retainedNodes: !1069)
!1069 = !{!1067}
!1070 = !DILocation(line: 325, column: 25, scope: !1068, inlinedAt: !1071)
!1071 = !DILocation(line: 519, column: 75, scope: !851, inlinedAt: !855)
!1072 = !DILocation(line: 326, column: 9, scope: !1068, inlinedAt: !1071)
!1073 = !DILocation(line: 773, column: 42, scope: !857, inlinedAt: !861)
!1074 = !DILocalVariable(name: "self", arg: 1, scope: !1075, file: !593, line: 58, type: !431)
!1075 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17hfe8642259fd4a4a3E", scope: !623, file: !593, line: 58, type: !909, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !912, retainedNodes: !1076)
!1076 = !{!1074}
!1077 = !DILocation(line: 58, column: 26, scope: !1075, inlinedAt: !1078)
!1078 = !DILocation(line: 774, column: 29, scope: !857, inlinedAt: !861)
!1079 = !DILocation(line: 59, column: 9, scope: !1075, inlinedAt: !1078)
!1080 = !DILocation(line: 129, column: 5, scope: !863, inlinedAt: !867)
!1081 = !DILocation(line: 135, column: 36, scope: !863, inlinedAt: !867)
!1082 = !DILocation(line: 135, column: 14, scope: !863, inlinedAt: !867)
!1083 = !DILocalVariable(name: "ptr", arg: 1, scope: !1084, file: !545, line: 197, type: !582)
!1084 = distinct !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h455f820481c7be7fE", scope: !448, file: !545, line: 197, type: !922, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !456, declaration: !924, retainedNodes: !1085)
!1085 = !{!1083}
!1086 = !DILocation(line: 197, column: 39, scope: !1084, inlinedAt: !1087)
!1087 = !DILocation(line: 519, column: 18, scope: !851, inlinedAt: !855)
!1088 = !DILocalVariable(name: "ptr", arg: 1, scope: !1089, file: !545, line: 200, type: !582)
!1089 = !DILexicalBlockFile(scope: !1090, file: !545, discriminator: 0)
!1090 = distinct !DISubprogram(name: "runtime<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17ha376694190e99b15E", scope: !613, file: !511, line: 2507, type: !931, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !456, retainedNodes: !1091)
!1091 = !{!1088}
!1092 = !DILocation(line: 200, column: 13, scope: !1089, inlinedAt: !1093)
!1093 = !DILocation(line: 2519, column: 13, scope: !1094, inlinedAt: !1087)
!1094 = !DILexicalBlockFile(scope: !1084, file: !511, discriminator: 0)
!1095 = !DILocalVariable(name: "self", arg: 1, scope: !1096, file: !593, line: 34, type: !582)
!1096 = distinct !DISubprogram(name: "is_null<[u8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17he651f391be46d6e6E", scope: !623, file: !593, line: 34, type: !939, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !456, retainedNodes: !1097)
!1097 = !{!1095}
!1098 = !DILocation(line: 34, column: 26, scope: !1096, inlinedAt: !1099)
!1099 = !DILocation(line: 200, column: 138, scope: !1089, inlinedAt: !1093)
!1100 = !DILocation(line: 201, column: 13, scope: !1084, inlinedAt: !1087)
!1101 = !DILocation(line: 183, column: 17, scope: !646)
!1102 = !DILocation(line: 184, column: 13, scope: !633)
!1103 = !DILocation(line: 1961, column: 23, scope: !795, inlinedAt: !799)
!1104 = distinct !DISubprogram(name: "from_raw<i32>", linkageName: "_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17hd613a3af1f7719b5E", scope: !1106, file: !1105, line: 950, type: !1108, scopeLine: 950, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1113, retainedNodes: !1111)
!1105 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/boxed.rs", directory: "", checksumkind: CSK_MD5, checksum: "220b829ed773aa995e7e1275cc5f1b0b")
!1106 = !DINamespace(name: "{impl#6}", scope: !1107)
!1107 = !DINamespace(name: "boxed", scope: !428)
!1108 = !DISubroutineType(types: !1109)
!1109 = !{!402, !1110}
!1110 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut i32", baseType: !173, size: 64, align: 64, dwarfAddressSpace: 0)
!1111 = !{!1112}
!1112 = !DILocalVariable(name: "raw", arg: 1, scope: !1104, file: !1105, line: 950, type: !1110)
!1113 = !{!1114}
!1114 = !DITemplateTypeParameter(name: "T", type: !173)
!1115 = !DILocalVariable(name: "alloc", scope: !1116, file: !1105, line: 1006, type: !481, align: 1)
!1116 = distinct !DISubprogram(name: "from_raw_in<i32, alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$11from_raw_in17h9736712e6e076122E", scope: !1117, file: !1105, line: 1006, type: !1118, scopeLine: 1006, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1122, retainedNodes: !1120)
!1117 = !DINamespace(name: "{impl#7}", scope: !1107)
!1118 = !DISubroutineType(types: !1119)
!1119 = !{!402, !1110, !481}
!1120 = !{!1121, !1115}
!1121 = !DILocalVariable(name: "raw", arg: 1, scope: !1116, file: !1105, line: 1006, type: !1110)
!1122 = !{!1114, !1123}
!1123 = !DITemplateTypeParameter(name: "A", type: !481)
!1124 = !DILocation(line: 1006, column: 50, scope: !1116, inlinedAt: !1125)
!1125 = !DILocation(line: 951, column: 18, scope: !1104)
!1126 = !DILocation(line: 950, column: 28, scope: !1104)
!1127 = !DILocation(line: 1006, column: 37, scope: !1116, inlinedAt: !1125)
!1128 = !DILocalVariable(name: "ptr", arg: 1, scope: !1129, file: !1130, line: 88, type: !1110)
!1129 = distinct !DISubprogram(name: "new_unchecked<i32>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17he6330ec2faa41271E", scope: !1131, file: !1130, line: 88, type: !1142, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1113, declaration: !1144, retainedNodes: !1145)
!1130 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/unique.rs", directory: "", checksumkind: CSK_MD5, checksum: "b03d94b280bcfecff8d78a47d618956e")
!1131 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<i32>", scope: !1132, file: !2, size: 64, align: 64, elements: !1133, templateParams: !1113, identifier: "c222263e22048a972f7c18ab2c1d10f2")
!1132 = !DINamespace(name: "unique", scope: !45)
!1133 = !{!1134, !1139}
!1134 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !1131, file: !2, baseType: !1135, size: 64, align: 64)
!1135 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<i32>", scope: !449, file: !2, size: 64, align: 64, elements: !1136, templateParams: !1113, identifier: "8e222a0bc9027629c1cb3805649c2e9a")
!1136 = !{!1137}
!1137 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !1135, file: !2, baseType: !1138, size: 64, align: 64)
!1138 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const i32", baseType: !173, size: 64, align: 64, dwarfAddressSpace: 0)
!1139 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !1131, file: !2, baseType: !1140, align: 8)
!1140 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<i32>", scope: !1141, file: !2, align: 8, elements: !23, templateParams: !1113, identifier: "90d0a5a9d0f1bceed755af52530aff68")
!1141 = !DINamespace(name: "marker", scope: !36)
!1142 = !DISubroutineType(types: !1143)
!1143 = !{!1131, !1110}
!1144 = !DISubprogram(name: "new_unchecked<i32>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17he6330ec2faa41271E", scope: !1131, file: !1130, line: 88, type: !1142, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1113)
!1145 = !{!1128}
!1146 = !DILocation(line: 88, column: 39, scope: !1129, inlinedAt: !1147)
!1147 = !DILocation(line: 1007, column: 22, scope: !1116, inlinedAt: !1125)
!1148 = !DILocalVariable(name: "ptr", arg: 1, scope: !1149, file: !545, line: 197, type: !1110)
!1149 = distinct !DISubprogram(name: "new_unchecked<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h3d21aa2fbc249597E", scope: !1135, file: !545, line: 197, type: !1150, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1113, declaration: !1152, retainedNodes: !1153)
!1150 = !DISubroutineType(types: !1151)
!1151 = !{!1135, !1110}
!1152 = !DISubprogram(name: "new_unchecked<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h3d21aa2fbc249597E", scope: !1135, file: !545, line: 197, type: !1150, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1113)
!1153 = !{!1148}
!1154 = !DILocation(line: 197, column: 39, scope: !1149, inlinedAt: !1155)
!1155 = !DILocation(line: 90, column: 36, scope: !1129, inlinedAt: !1147)
!1156 = !DILocalVariable(name: "ptr", arg: 1, scope: !1157, file: !545, line: 200, type: !1110)
!1157 = !DILexicalBlockFile(scope: !1158, file: !545, discriminator: 0)
!1158 = distinct !DISubprogram(name: "runtime<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h35d3e2ff49926d63E", scope: !613, file: !511, line: 2507, type: !1159, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1113, retainedNodes: !1161)
!1159 = !DISubroutineType(types: !1160)
!1160 = !{null, !1110}
!1161 = !{!1156}
!1162 = !DILocation(line: 200, column: 13, scope: !1157, inlinedAt: !1163)
!1163 = !DILocation(line: 2519, column: 13, scope: !1164, inlinedAt: !1155)
!1164 = !DILexicalBlockFile(scope: !1149, file: !511, discriminator: 0)
!1165 = !DILocalVariable(name: "self", arg: 1, scope: !1166, file: !593, line: 34, type: !1110)
!1166 = distinct !DISubprogram(name: "is_null<i32>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h7e3bf3d60fa43668E", scope: !623, file: !593, line: 34, type: !1167, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1113, retainedNodes: !1169)
!1167 = !DISubroutineType(types: !1168)
!1168 = !{!529, !1110}
!1169 = !{!1165}
!1170 = !DILocation(line: 34, column: 26, scope: !1166, inlinedAt: !1171)
!1171 = !DILocation(line: 200, column: 138, scope: !1157, inlinedAt: !1163)
!1172 = !DILocation(line: 201, column: 13, scope: !1149, inlinedAt: !1155)
!1173 = !DILocation(line: 90, column: 18, scope: !1129, inlinedAt: !1147)
!1174 = !DILocation(line: 1007, column: 9, scope: !1116, inlinedAt: !1125)
!1175 = !DILocation(line: 952, column: 6, scope: !1104)
!1176 = !{i64 4}
!1177 = distinct !DISubprogram(name: "into_raw<i32, alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17h23b0bc9232f3c0dfE", scope: !1117, file: !1105, line: 1051, type: !1178, scopeLine: 1051, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1122, retainedNodes: !1180)
!1178 = !DISubroutineType(types: !1179)
!1179 = !{!1110, !402}
!1180 = !{!1181}
!1181 = !DILocalVariable(name: "b", arg: 1, scope: !1177, file: !1105, line: 1051, type: !402)
!1182 = !DILocation(line: 1051, column: 21, scope: !1177)
!1183 = !DILocalVariable(name: "b", arg: 1, scope: !1184, file: !1105, line: 1103, type: !402)
!1184 = distinct !DISubprogram(name: "into_raw_with_allocator<i32, alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$23into_raw_with_allocator17hea4e7c0de1c28383E", scope: !1117, file: !1105, line: 1103, type: !1185, scopeLine: 1103, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1122, retainedNodes: !1191)
!1185 = !DISubroutineType(types: !1186)
!1186 = !{!1187, !402}
!1187 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(*mut i32, alloc::alloc::Global)", file: !2, size: 64, align: 64, elements: !1188, templateParams: !23, identifier: "ec4664abec96e0dff10657b0f0b55f7a")
!1188 = !{!1189, !1190}
!1189 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !1187, file: !2, baseType: !1110, size: 64, align: 64)
!1190 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !1187, file: !2, baseType: !481, align: 8, offset: 64)
!1191 = !{!1183, !1192, !1194}
!1192 = !DILocalVariable(name: "leaked", scope: !1193, file: !1105, line: 1104, type: !1131, align: 8)
!1193 = distinct !DILexicalBlock(scope: !1184, file: !1105, line: 1104, column: 9)
!1194 = !DILocalVariable(name: "alloc", scope: !1193, file: !1105, line: 1104, type: !481, align: 1)
!1195 = !DILocation(line: 1103, column: 36, scope: !1184, inlinedAt: !1196)
!1196 = !DILocation(line: 1052, column: 9, scope: !1177)
!1197 = !DILocalVariable(name: "b", arg: 1, scope: !1198, file: !1105, line: 1115, type: !402)
!1198 = distinct !DISubprogram(name: "into_unique<i32, alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$11into_unique17h531c7444d4426cbbE", scope: !1117, file: !1105, line: 1115, type: !1199, scopeLine: 1115, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1122, retainedNodes: !1205)
!1199 = !DISubroutineType(types: !1200)
!1200 = !{!1201, !402}
!1201 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(core::ptr::unique::Unique<i32>, alloc::alloc::Global)", file: !2, size: 64, align: 64, elements: !1202, templateParams: !23, identifier: "f8a35558a19551e51a928a2551cb91a6")
!1202 = !{!1203, !1204}
!1203 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !1201, file: !2, baseType: !1131, size: 64, align: 64)
!1204 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !1201, file: !2, baseType: !481, align: 8, offset: 64)
!1205 = !{!1197, !1206}
!1206 = !DILocalVariable(name: "alloc", scope: !1207, file: !1105, line: 1121, type: !481, align: 1)
!1207 = distinct !DILexicalBlock(scope: !1198, file: !1105, line: 1121, column: 9)
!1208 = !DILocation(line: 1115, column: 24, scope: !1198, inlinedAt: !1209)
!1209 = !DILocation(line: 1104, column: 31, scope: !1184, inlinedAt: !1196)
!1210 = !DILocalVariable(name: "src", scope: !1211, file: !398, line: 1146, type: !1218, align: 8)
!1211 = distinct !DISubprogram(name: "read<alloc::alloc::Global>", linkageName: "_ZN4core3ptr4read17h61e318f3aeae5bb1E", scope: !45, file: !398, line: 1146, type: !1212, scopeLine: 1146, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1216, retainedNodes: !1215)
!1212 = !DISubroutineType(types: !1213)
!1213 = !{null, !1214}
!1214 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const alloc::alloc::Global", baseType: !481, size: 64, align: 64, dwarfAddressSpace: 0)
!1215 = !{!1210}
!1216 = !{!1217}
!1217 = !DITemplateTypeParameter(name: "T", type: !481)
!1218 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::alloc::Global", baseType: !481, size: 64, align: 64, dwarfAddressSpace: 0)
!1219 = !DILocation(line: 1146, column: 29, scope: !1211, inlinedAt: !1220)
!1220 = !DILocation(line: 1121, column: 30, scope: !1198, inlinedAt: !1209)
!1221 = !DILocalVariable(name: "b", arg: 1, scope: !1222, file: !1105, line: 1174, type: !402)
!1222 = distinct !DISubprogram(name: "leak<i32, alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$4leak17hf6b43c938f151c9dE", scope: !1117, file: !1105, line: 1174, type: !1223, scopeLine: 1174, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1122, retainedNodes: !1226)
!1223 = !DISubroutineType(types: !1224)
!1224 = !{!1225, !402}
!1225 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut i32", baseType: !173, size: 64, align: 64, dwarfAddressSpace: 0)
!1226 = !{!1221}
!1227 = !DILocation(line: 1174, column: 21, scope: !1222, inlinedAt: !1228)
!1228 = !DILocation(line: 1122, column: 23, scope: !1207, inlinedAt: !1209)
!1229 = !DILocalVariable(name: "value", arg: 1, scope: !1230, file: !1231, line: 70, type: !402)
!1230 = distinct !DISubprogram(name: "new<alloc::boxed::Box<i32, alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17h51a671eedd2131f5E", scope: !1232, file: !1231, line: 70, type: !1237, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !405, declaration: !1239, retainedNodes: !1240)
!1231 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/manually_drop.rs", directory: "", checksumkind: CSK_MD5, checksum: "757172e61d55c773a9468e6d26f74706")
!1232 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ManuallyDrop<alloc::boxed::Box<i32, alloc::alloc::Global>>", scope: !1233, file: !2, size: 64, align: 64, elements: !1235, templateParams: !405, identifier: "9661cb681c6e44777d7387ac1f3636")
!1233 = !DINamespace(name: "manually_drop", scope: !1234)
!1234 = !DINamespace(name: "mem", scope: !36)
!1235 = !{!1236}
!1236 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !1232, file: !2, baseType: !402, size: 64, align: 64)
!1237 = !DISubroutineType(types: !1238)
!1238 = !{!1232, !402}
!1239 = !DISubprogram(name: "new<alloc::boxed::Box<i32, alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17h51a671eedd2131f5E", scope: !1232, file: !1231, line: 70, type: !1237, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !405)
!1240 = !{!1229}
!1241 = !DILocation(line: 70, column: 22, scope: !1230, inlinedAt: !1242)
!1242 = !DILocation(line: 1178, column: 24, scope: !1222, inlinedAt: !1228)
!1243 = !DILocation(line: 1104, column: 22, scope: !1193, inlinedAt: !1196)
!1244 = !DILocation(line: 1121, column: 13, scope: !1207, inlinedAt: !1209)
!1245 = !DILocalVariable(name: "self", arg: 1, scope: !1246, file: !1231, line: 152, type: !1253)
!1246 = distinct !DISubprogram(name: "deref<alloc::boxed::Box<i32, alloc::alloc::Global>>", linkageName: "_ZN91_$LT$core..mem..manually_drop..ManuallyDrop$LT$T$GT$$u20$as$u20$core..ops..deref..Deref$GT$5deref17h2a814b99a8f2b8a0E", scope: !1247, file: !1231, line: 152, type: !1248, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !405, retainedNodes: !1252)
!1247 = !DINamespace(name: "{impl#2}", scope: !1233)
!1248 = !DISubroutineType(types: !1249)
!1249 = !{!1250, !1251}
!1250 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::boxed::Box<i32, alloc::alloc::Global>", baseType: !402, size: 64, align: 64, dwarfAddressSpace: 0)
!1251 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<i32, alloc::alloc::Global>>", baseType: !1232, size: 64, align: 64, dwarfAddressSpace: 0)
!1252 = !{!1245}
!1253 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<i32, alloc::alloc::Global>>", baseType: !1232, size: 64, align: 64, dwarfAddressSpace: 0)
!1254 = !DILocation(line: 152, column: 14, scope: !1246, inlinedAt: !1242)
!1255 = !DILocalVariable(name: "self", scope: !1256, file: !1130, line: 106, type: !1131, align: 8)
!1256 = distinct !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h2383ab913eeffad3E", scope: !1131, file: !1130, line: 106, type: !1257, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1113, declaration: !1259, retainedNodes: !1260)
!1257 = !DISubroutineType(types: !1258)
!1258 = !{!1110, !1131}
!1259 = !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h2383ab913eeffad3E", scope: !1131, file: !1130, line: 106, type: !1257, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1113)
!1260 = !{!1255}
!1261 = !DILocation(line: 106, column: 25, scope: !1256, inlinedAt: !1262)
!1262 = !DILocation(line: 1178, column: 52, scope: !1222, inlinedAt: !1228)
!1263 = !DILocation(line: 1104, column: 14, scope: !1193, inlinedAt: !1196)
!1264 = !DILocalVariable(name: "pointer", arg: 1, scope: !1265, file: !1130, line: 194, type: !1135)
!1265 = distinct !DISubprogram(name: "from<i32>", linkageName: "_ZN119_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..non_null..NonNull$LT$T$GT$$GT$$GT$4from17h40fc0dde69a75901E", scope: !1266, file: !1130, line: 194, type: !1267, scopeLine: 194, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1113, retainedNodes: !1269)
!1266 = !DINamespace(name: "{impl#11}", scope: !1132)
!1267 = !DISubroutineType(types: !1268)
!1268 = !{!1131, !1135}
!1269 = !{!1264}
!1270 = !DILocation(line: 194, column: 13, scope: !1265, inlinedAt: !1271)
!1271 = !DILocation(line: 184, column: 9, scope: !1272, inlinedAt: !1278)
!1272 = distinct !DISubprogram(name: "from<i32>", linkageName: "_ZN95_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17h725d59d617e113d0E", scope: !1273, file: !1130, line: 183, type: !1274, scopeLine: 183, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1113, retainedNodes: !1276)
!1273 = !DINamespace(name: "{impl#10}", scope: !1132)
!1274 = !DISubroutineType(types: !1275)
!1275 = !{!1131, !1225}
!1276 = !{!1277}
!1277 = !DILocalVariable(name: "reference", arg: 1, scope: !1272, file: !1130, line: 183, type: !1110)
!1278 = !DILocation(line: 1122, column: 10, scope: !1207, inlinedAt: !1209)
!1279 = !DILocalVariable(name: "self", scope: !1280, file: !1130, line: 106, type: !1131, align: 8)
!1280 = distinct !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h2383ab913eeffad3E", scope: !1131, file: !1130, line: 106, type: !1257, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1113, declaration: !1259, retainedNodes: !1281)
!1281 = !{!1279}
!1282 = !DILocation(line: 106, column: 25, scope: !1280, inlinedAt: !1283)
!1283 = !DILocation(line: 1105, column: 17, scope: !1193, inlinedAt: !1196)
!1284 = !DILocalVariable(name: "self", arg: 1, scope: !1285, file: !545, line: 325, type: !1135)
!1285 = distinct !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h6998dcc2165e205cE", scope: !1135, file: !545, line: 325, type: !1286, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1113, declaration: !1288, retainedNodes: !1289)
!1286 = !DISubroutineType(types: !1287)
!1287 = !{!1110, !1135}
!1288 = !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h6998dcc2165e205cE", scope: !1135, file: !545, line: 325, type: !1286, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1113)
!1289 = !{!1284}
!1290 = !DILocation(line: 325, column: 25, scope: !1285, inlinedAt: !1291)
!1291 = !DILocation(line: 107, column: 22, scope: !1280, inlinedAt: !1283)
!1292 = !DILocation(line: 71, column: 9, scope: !1230, inlinedAt: !1242)
!1293 = !DILocalVariable(name: "self", arg: 1, scope: !1294, file: !545, line: 325, type: !1135)
!1294 = distinct !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h6998dcc2165e205cE", scope: !1135, file: !545, line: 325, type: !1286, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1113, declaration: !1288, retainedNodes: !1295)
!1295 = !{!1293}
!1296 = !DILocation(line: 325, column: 25, scope: !1294, inlinedAt: !1297)
!1297 = !DILocation(line: 107, column: 22, scope: !1256, inlinedAt: !1262)
!1298 = !DILocation(line: 326, column: 9, scope: !1294, inlinedAt: !1297)
!1299 = !DILocation(line: 183, column: 13, scope: !1272, inlinedAt: !1278)
!1300 = !DILocalVariable(name: "reference", arg: 1, scope: !1301, file: !545, line: 809, type: !1110)
!1301 = distinct !DISubprogram(name: "from<i32>", linkageName: "_ZN98_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17h76e77a3d4a1db55fE", scope: !1302, file: !545, line: 809, type: !1303, scopeLine: 809, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1113, retainedNodes: !1305)
!1302 = !DINamespace(name: "{impl#17}", scope: !449)
!1303 = !DISubroutineType(types: !1304)
!1304 = !{!1135, !1225}
!1305 = !{!1300}
!1306 = !DILocation(line: 809, column: 13, scope: !1301, inlinedAt: !1307)
!1307 = !DILocation(line: 184, column: 20, scope: !1272, inlinedAt: !1278)
!1308 = !DILocation(line: 811, column: 18, scope: !1301, inlinedAt: !1307)
!1309 = !DILocation(line: 326, column: 9, scope: !1285, inlinedAt: !1291)
!1310 = !DILocation(line: 1105, column: 9, scope: !1193, inlinedAt: !1196)
!1311 = !DILocation(line: 1053, column: 6, scope: !1177)
!1312 = distinct !DISubprogram(name: "deallocate", linkageName: "_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17ha84c0695b5d9248dE", scope: !460, file: !426, line: 250, type: !1313, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1315)
!1313 = !DISubroutineType(types: !1314)
!1314 = !{null, !480, !546, !437}
!1315 = !{!1316, !1317, !1318}
!1316 = !DILocalVariable(name: "self", arg: 1, scope: !1312, file: !426, line: 250, type: !480)
!1317 = !DILocalVariable(name: "ptr", arg: 2, scope: !1312, file: !426, line: 250, type: !546)
!1318 = !DILocalVariable(name: "layout", arg: 3, scope: !1312, file: !426, line: 250, type: !437)
!1319 = !DILocation(line: 250, column: 26, scope: !1312)
!1320 = !DILocation(line: 250, column: 33, scope: !1312)
!1321 = !DILocalVariable(name: "self", arg: 1, scope: !1322, file: !545, line: 325, type: !546)
!1322 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h3dfa06c112a8c4d6E", scope: !546, file: !545, line: 325, type: !549, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !456, declaration: !551, retainedNodes: !1323)
!1323 = !{!1321}
!1324 = !DILocation(line: 325, column: 25, scope: !1322, inlinedAt: !1325)
!1325 = !DILocation(line: 254, column: 34, scope: !1312)
!1326 = !DILocation(line: 250, column: 51, scope: !1312)
!1327 = !DILocalVariable(name: "self", arg: 1, scope: !1328, file: !489, line: 128, type: !821)
!1328 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h1c8e84118421c186E", scope: !437, file: !489, line: 128, type: !816, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !819, retainedNodes: !1329)
!1329 = !{!1327}
!1330 = !DILocation(line: 128, column: 23, scope: !1328, inlinedAt: !1331)
!1331 = !DILocation(line: 251, column: 19, scope: !1312)
!1332 = !DILocation(line: 251, column: 12, scope: !1312)
!1333 = !DILocation(line: 251, column: 9, scope: !1312)
!1334 = !DILocation(line: 326, column: 9, scope: !1322, inlinedAt: !1325)
!1335 = !DILocalVariable(name: "ptr", arg: 1, scope: !1336, file: !426, line: 116, type: !431)
!1336 = distinct !DISubprogram(name: "dealloc", linkageName: "_ZN5alloc5alloc7dealloc17h5665b2388e68e811E", scope: !427, file: !426, line: 116, type: !1337, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1339)
!1337 = !DISubroutineType(types: !1338)
!1338 = !{null, !431, !437}
!1339 = !{!1335, !1340}
!1340 = !DILocalVariable(name: "layout", scope: !1336, file: !426, line: 116, type: !437, align: 8)
!1341 = !DILocation(line: 116, column: 23, scope: !1336, inlinedAt: !1342)
!1342 = !DILocation(line: 254, column: 22, scope: !1312)
!1343 = !DILocation(line: 254, column: 44, scope: !1312)
!1344 = !DILocation(line: 116, column: 37, scope: !1336, inlinedAt: !1342)
!1345 = !DILocalVariable(name: "self", scope: !1346, file: !489, line: 128, type: !821, align: 8)
!1346 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h1c8e84118421c186E", scope: !437, file: !489, line: 128, type: !816, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !819, retainedNodes: !1347)
!1347 = !{!1345}
!1348 = !DILocation(line: 128, column: 23, scope: !1346, inlinedAt: !1349)
!1349 = !DILocation(line: 117, column: 41, scope: !1336, inlinedAt: !1342)
!1350 = !DILocalVariable(name: "self", scope: !1351, file: !489, line: 139, type: !821, align: 8)
!1351 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17hd40535797ce37825E", scope: !437, file: !489, line: 139, type: !816, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !834, retainedNodes: !1352)
!1352 = !{!1350}
!1353 = !DILocation(line: 139, column: 24, scope: !1351, inlinedAt: !1354)
!1354 = !DILocation(line: 117, column: 56, scope: !1336, inlinedAt: !1342)
!1355 = !DILocalVariable(name: "self", arg: 1, scope: !1356, file: !501, line: 95, type: !443)
!1356 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h33064bb3cb2e5fa7E", scope: !443, file: !501, line: 95, type: !872, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !874, retainedNodes: !1357)
!1357 = !{!1355}
!1358 = !DILocation(line: 95, column: 27, scope: !1356, inlinedAt: !1359)
!1359 = !DILocation(line: 140, column: 20, scope: !1351, inlinedAt: !1354)
!1360 = !DILocation(line: 96, column: 9, scope: !1356, inlinedAt: !1359)
!1361 = !DILocation(line: 117, column: 14, scope: !1336, inlinedAt: !1342)
!1362 = !DILocation(line: 256, column: 6, scope: !1312)
!1363 = distinct !DISubprogram(name: "drop<i32, alloc::alloc::Global>", linkageName: "_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h416908a0579f086cE", scope: !1364, file: !1105, line: 1227, type: !1365, scopeLine: 1227, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1122, retainedNodes: !1368)
!1364 = !DINamespace(name: "{impl#8}", scope: !1107)
!1365 = !DISubroutineType(types: !1366)
!1366 = !{null, !1367}
!1367 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::boxed::Box<i32, alloc::alloc::Global>", baseType: !402, size: 64, align: 64, dwarfAddressSpace: 0)
!1368 = !{!1369, !1370, !1372}
!1369 = !DILocalVariable(name: "self", arg: 1, scope: !1363, file: !1105, line: 1227, type: !1367)
!1370 = !DILocalVariable(name: "ptr", scope: !1371, file: !1105, line: 1230, type: !1131, align: 8)
!1371 = distinct !DILexicalBlock(scope: !1363, file: !1105, line: 1230, column: 9)
!1372 = !DILocalVariable(name: "layout", scope: !1373, file: !1105, line: 1233, type: !437, align: 8)
!1373 = distinct !DILexicalBlock(scope: !1371, file: !1105, line: 1233, column: 13)
!1374 = !DILocation(line: 1227, column: 13, scope: !1363)
!1375 = !DILocation(line: 1233, column: 17, scope: !1373)
!1376 = !DILocalVariable(name: "self", arg: 1, scope: !1377, file: !489, line: 128, type: !821)
!1377 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h1c8e84118421c186E", scope: !437, file: !489, line: 128, type: !816, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !819, retainedNodes: !1378)
!1378 = !{!1376}
!1379 = !DILocation(line: 128, column: 23, scope: !1377, inlinedAt: !1380)
!1380 = !DILocation(line: 1234, column: 23, scope: !1373)
!1381 = !DILocalVariable(name: "self", arg: 1, scope: !1382, file: !545, line: 325, type: !546)
!1382 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h3dfa06c112a8c4d6E", scope: !546, file: !545, line: 325, type: !549, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !456, declaration: !551, retainedNodes: !1383)
!1383 = !{!1381}
!1384 = !DILocation(line: 325, column: 25, scope: !1382, inlinedAt: !1385)
!1385 = !DILocation(line: 142, column: 60, scope: !1386, inlinedAt: !1399)
!1386 = distinct !DISubprogram(name: "cast<i32, u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17h3cc041ac657766c0E", scope: !1131, file: !1130, line: 139, type: !1387, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1395, declaration: !1394, retainedNodes: !1397)
!1387 = !DISubroutineType(types: !1388)
!1388 = !{!1389, !1131}
!1389 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<u8>", scope: !1132, file: !2, size: 64, align: 64, elements: !1390, templateParams: !456, identifier: "9f4a21bc1f200edf4d7a824b1100c8dd")
!1390 = !{!1391, !1392}
!1391 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !1389, file: !2, baseType: !546, size: 64, align: 64)
!1392 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !1389, file: !2, baseType: !1393, align: 8)
!1393 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<u8>", scope: !1141, file: !2, align: 8, elements: !23, templateParams: !456, identifier: "74c925ef05305f202bb19a00dc87a715")
!1394 = !DISubprogram(name: "cast<i32, u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17h3cc041ac657766c0E", scope: !1131, file: !1130, line: 139, type: !1387, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1395)
!1395 = !{!1114, !1396}
!1396 = !DITemplateTypeParameter(name: "U", type: !37)
!1397 = !{!1398}
!1398 = !DILocalVariable(name: "self", scope: !1386, file: !1130, line: 139, type: !1131, align: 8)
!1399 = !DILocation(line: 1235, column: 50, scope: !1373)
!1400 = !DILocalVariable(name: "unique", scope: !1401, file: !545, line: 796, type: !1389, align: 8)
!1401 = distinct !DISubprogram(name: "from<u8>", linkageName: "_ZN119_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..unique..Unique$LT$T$GT$$GT$$GT$4from17h8966608fd57de7feE", scope: !1402, file: !545, line: 796, type: !1403, scopeLine: 796, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !456, retainedNodes: !1405)
!1402 = !DINamespace(name: "{impl#16}", scope: !449)
!1403 = !DISubroutineType(types: !1404)
!1404 = !{!546, !1389}
!1405 = !{!1400}
!1406 = !DILocation(line: 796, column: 13, scope: !1401, inlinedAt: !1407)
!1407 = !DILocation(line: 1235, column: 35, scope: !1373)
!1408 = !DILocalVariable(name: "self", scope: !1409, file: !1130, line: 106, type: !1389, align: 8)
!1409 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hd4bb5269a9e6c4deE", scope: !1389, file: !1130, line: 106, type: !1410, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !456, declaration: !1412, retainedNodes: !1413)
!1410 = !DISubroutineType(types: !1411)
!1411 = !{!431, !1389}
!1412 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hd4bb5269a9e6c4deE", scope: !1389, file: !1130, line: 106, type: !1410, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !456)
!1413 = !{!1408}
!1414 = !DILocation(line: 106, column: 25, scope: !1409, inlinedAt: !1415)
!1415 = !DILocation(line: 799, column: 48, scope: !1401, inlinedAt: !1407)
!1416 = !DILocalVariable(name: "self", arg: 1, scope: !1417, file: !545, line: 325, type: !546)
!1417 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h3dfa06c112a8c4d6E", scope: !546, file: !545, line: 325, type: !549, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !456, declaration: !551, retainedNodes: !1418)
!1418 = !{!1416}
!1419 = !DILocation(line: 325, column: 25, scope: !1417, inlinedAt: !1420)
!1420 = !DILocation(line: 107, column: 22, scope: !1409, inlinedAt: !1415)
!1421 = !DILocation(line: 1230, column: 13, scope: !1371)
!1422 = !DILocalVariable(name: "self", scope: !1423, file: !1130, line: 106, type: !1131, align: 8)
!1423 = distinct !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h2383ab913eeffad3E", scope: !1131, file: !1130, line: 106, type: !1257, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1113, declaration: !1259, retainedNodes: !1424)
!1424 = !{!1422}
!1425 = !DILocation(line: 106, column: 25, scope: !1423, inlinedAt: !1426)
!1426 = !DILocation(line: 1233, column: 52, scope: !1371)
!1427 = !DILocation(line: 139, column: 26, scope: !1386, inlinedAt: !1399)
!1428 = !DILocation(line: 1230, column: 19, scope: !1363)
!1429 = !DILocalVariable(name: "self", arg: 1, scope: !1430, file: !545, line: 325, type: !1135)
!1430 = distinct !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h6998dcc2165e205cE", scope: !1135, file: !545, line: 325, type: !1286, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1113, declaration: !1288, retainedNodes: !1431)
!1431 = !{!1429}
!1432 = !DILocation(line: 325, column: 25, scope: !1430, inlinedAt: !1433)
!1433 = !DILocation(line: 107, column: 22, scope: !1423, inlinedAt: !1426)
!1434 = !DILocalVariable(name: "self", arg: 1, scope: !1435, file: !545, line: 448, type: !1135)
!1435 = distinct !DISubprogram(name: "cast<i32, u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h7dcad3e89c6db34fE", scope: !1135, file: !545, line: 448, type: !1436, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1395, declaration: !1438, retainedNodes: !1439)
!1436 = !DISubroutineType(types: !1437)
!1437 = !{!546, !1135}
!1438 = !DISubprogram(name: "cast<i32, u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h7dcad3e89c6db34fE", scope: !1135, file: !545, line: 448, type: !1436, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1395)
!1439 = !{!1434}
!1440 = !DILocation(line: 448, column: 26, scope: !1435, inlinedAt: !1441)
!1441 = !DILocation(line: 142, column: 53, scope: !1386, inlinedAt: !1399)
!1442 = !DILocalVariable(name: "self", arg: 1, scope: !1443, file: !545, line: 325, type: !1135)
!1443 = distinct !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h6998dcc2165e205cE", scope: !1135, file: !545, line: 325, type: !1286, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1113, declaration: !1288, retainedNodes: !1444)
!1444 = !{!1442}
!1445 = !DILocation(line: 325, column: 25, scope: !1443, inlinedAt: !1446)
!1446 = !DILocation(line: 450, column: 46, scope: !1435, inlinedAt: !1441)
!1447 = !DILocation(line: 1233, column: 48, scope: !1371)
!1448 = !DILocalVariable(name: "t", arg: 1, scope: !1449, file: !489, line: 197, type: !1138)
!1449 = distinct !DISubprogram(name: "for_value_raw<i32>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17h3a1bdee3103af858E", scope: !437, file: !489, line: 197, type: !1450, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1113, declaration: !1452, retainedNodes: !1453)
!1450 = !DISubroutineType(types: !1451)
!1451 = !{!437, !1138}
!1452 = !DISubprogram(name: "for_value_raw<i32>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17h3a1bdee3103af858E", scope: !437, file: !489, line: 197, type: !1450, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1113)
!1453 = !{!1448, !1454, !1456}
!1454 = !DILocalVariable(name: "size", scope: !1455, file: !489, line: 199, type: !9, align: 8)
!1455 = distinct !DILexicalBlock(scope: !1449, file: !489, line: 199, column: 9)
!1456 = !DILocalVariable(name: "align", scope: !1455, file: !489, line: 199, type: !9, align: 8)
!1457 = !DILocation(line: 197, column: 50, scope: !1449, inlinedAt: !1458)
!1458 = !DILocation(line: 1233, column: 26, scope: !1371)
!1459 = !DILocalVariable(name: "val", arg: 1, scope: !1460, file: !1461, line: 392, type: !1138)
!1460 = distinct !DISubprogram(name: "size_of_val_raw<i32>", linkageName: "_ZN4core3mem15size_of_val_raw17h339d9b982f2f1855E", scope: !1234, file: !1461, line: 392, type: !1462, scopeLine: 392, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1113, retainedNodes: !1464)
!1461 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "649b5410b75659e664abe347c740dcc3")
!1462 = !DISubroutineType(types: !1463)
!1463 = !{!9, !1138}
!1464 = !{!1459}
!1465 = !DILocation(line: 392, column: 48, scope: !1460, inlinedAt: !1466)
!1466 = !DILocation(line: 199, column: 39, scope: !1449, inlinedAt: !1458)
!1467 = !DILocalVariable(name: "val", arg: 1, scope: !1468, file: !1461, line: 534, type: !1138)
!1468 = distinct !DISubprogram(name: "align_of_val_raw<i32>", linkageName: "_ZN4core3mem16align_of_val_raw17h1dae9025fab79638E", scope: !1234, file: !1461, line: 534, type: !1462, scopeLine: 534, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1113, retainedNodes: !1469)
!1469 = !{!1467}
!1470 = !DILocation(line: 534, column: 49, scope: !1468, inlinedAt: !1471)
!1471 = !DILocation(line: 199, column: 64, scope: !1449, inlinedAt: !1458)
!1472 = !DILocation(line: 394, column: 14, scope: !1460, inlinedAt: !1466)
!1473 = !DILocation(line: 536, column: 14, scope: !1468, inlinedAt: !1471)
!1474 = !DILocation(line: 199, column: 38, scope: !1449, inlinedAt: !1458)
!1475 = !DILocation(line: 199, column: 14, scope: !1455, inlinedAt: !1458)
!1476 = !DILocalVariable(name: "size", arg: 1, scope: !1477, file: !489, line: 118, type: !9)
!1477 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h4029f0fc5e9a6f45E", scope: !437, file: !489, line: 118, type: !490, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !492, retainedNodes: !1478)
!1478 = !{!1476, !1479}
!1479 = !DILocalVariable(name: "align", arg: 2, scope: !1477, file: !489, line: 118, type: !9)
!1480 = !DILocation(line: 118, column: 51, scope: !1477, inlinedAt: !1481)
!1481 = !DILocation(line: 201, column: 18, scope: !1455, inlinedAt: !1458)
!1482 = !DILocation(line: 199, column: 20, scope: !1455, inlinedAt: !1458)
!1483 = !DILocation(line: 118, column: 64, scope: !1477, inlinedAt: !1481)
!1484 = !DILocalVariable(name: "align", arg: 1, scope: !1485, file: !501, line: 77, type: !9)
!1485 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h08baf2f526d6e4c5E", scope: !443, file: !501, line: 77, type: !502, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !504, retainedNodes: !1486)
!1486 = !{!1484}
!1487 = !DILocation(line: 77, column: 39, scope: !1485, inlinedAt: !1488)
!1488 = !DILocation(line: 120, column: 40, scope: !1477, inlinedAt: !1481)
!1489 = !DILocalVariable(name: "align", arg: 1, scope: !1490, file: !501, line: 80, type: !9)
!1490 = !DILexicalBlockFile(scope: !1491, file: !501, discriminator: 0)
!1491 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !512, file: !511, line: 2507, type: !514, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1492)
!1492 = !{!1489}
!1493 = !DILocation(line: 80, column: 13, scope: !1490, inlinedAt: !1494)
!1494 = !DILocation(line: 2519, column: 13, scope: !1495, inlinedAt: !1488)
!1495 = !DILexicalBlockFile(scope: !1485, file: !511, discriminator: 0)
!1496 = !DILocalVariable(name: "self", arg: 1, scope: !1497, file: !522, line: 1267, type: !9)
!1497 = !DILexicalBlockFile(scope: !1498, file: !522, discriminator: 0)
!1498 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !525, file: !524, line: 2169, type: !527, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1499)
!1499 = !{!1496}
!1500 = !DILocation(line: 1267, column: 5, scope: !1497, inlinedAt: !1501)
!1501 = !DILocation(line: 82, column: 41, scope: !1490, inlinedAt: !1494)
!1502 = !DILocalVariable(name: "self", arg: 1, scope: !1503, file: !522, line: 1267, type: !9)
!1503 = !DILexicalBlockFile(scope: !1504, file: !522, discriminator: 0)
!1504 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !525, file: !524, line: 106, type: !536, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1505)
!1505 = !{!1502}
!1506 = !DILocation(line: 1267, column: 5, scope: !1503, inlinedAt: !1507)
!1507 = !DILocation(line: 2170, column: 18, scope: !1498, inlinedAt: !1501)
!1508 = !DILocation(line: 120, column: 18, scope: !1477, inlinedAt: !1481)
!1509 = !DILocation(line: 129, column: 9, scope: !1377, inlinedAt: !1380)
!1510 = !DILocation(line: 1234, column: 16, scope: !1373)
!1511 = !DILocation(line: 1234, column: 13, scope: !1373)
!1512 = !DILocation(line: 450, column: 41, scope: !1435, inlinedAt: !1441)
!1513 = !DILocalVariable(name: "ptr", arg: 1, scope: !1514, file: !545, line: 197, type: !431)
!1514 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h44ea0b8acb069584E", scope: !546, file: !545, line: 197, type: !604, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !456, declaration: !606, retainedNodes: !1515)
!1515 = !{!1513}
!1516 = !DILocation(line: 197, column: 39, scope: !1514, inlinedAt: !1517)
!1517 = !DILocation(line: 450, column: 18, scope: !1435, inlinedAt: !1441)
!1518 = !DILocalVariable(name: "ptr", arg: 1, scope: !1519, file: !545, line: 200, type: !431)
!1519 = !DILexicalBlockFile(scope: !1520, file: !545, discriminator: 0)
!1520 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h99c855ebd04c919bE", scope: !613, file: !511, line: 2507, type: !615, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !456, retainedNodes: !1521)
!1521 = !{!1518}
!1522 = !DILocation(line: 200, column: 13, scope: !1519, inlinedAt: !1523)
!1523 = !DILocation(line: 2519, column: 13, scope: !1524, inlinedAt: !1517)
!1524 = !DILexicalBlockFile(scope: !1514, file: !511, discriminator: 0)
!1525 = !DILocalVariable(name: "self", arg: 1, scope: !1526, file: !593, line: 34, type: !431)
!1526 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h4c57e25c107950c4E", scope: !623, file: !593, line: 34, type: !624, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !456, retainedNodes: !1527)
!1527 = !{!1525}
!1528 = !DILocation(line: 34, column: 26, scope: !1526, inlinedAt: !1529)
!1529 = !DILocation(line: 200, column: 138, scope: !1519, inlinedAt: !1523)
!1530 = !DILocation(line: 201, column: 13, scope: !1514, inlinedAt: !1517)
!1531 = !DILocation(line: 326, column: 9, scope: !1382, inlinedAt: !1385)
!1532 = !DILocalVariable(name: "ptr", arg: 1, scope: !1533, file: !1130, line: 88, type: !431)
!1533 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17hf188e6af1f939a0aE", scope: !1389, file: !1130, line: 88, type: !1534, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !456, declaration: !1536, retainedNodes: !1537)
!1534 = !DISubroutineType(types: !1535)
!1535 = !{!1389, !431}
!1536 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17hf188e6af1f939a0aE", scope: !1389, file: !1130, line: 88, type: !1534, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !456)
!1537 = !{!1532}
!1538 = !DILocation(line: 88, column: 39, scope: !1533, inlinedAt: !1539)
!1539 = !DILocation(line: 142, column: 18, scope: !1386, inlinedAt: !1399)
!1540 = !DILocalVariable(name: "ptr", arg: 1, scope: !1541, file: !545, line: 197, type: !431)
!1541 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h44ea0b8acb069584E", scope: !546, file: !545, line: 197, type: !604, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !456, declaration: !606, retainedNodes: !1542)
!1542 = !{!1540}
!1543 = !DILocation(line: 197, column: 39, scope: !1541, inlinedAt: !1544)
!1544 = !DILocation(line: 90, column: 36, scope: !1533, inlinedAt: !1539)
!1545 = !DILocalVariable(name: "ptr", arg: 1, scope: !1546, file: !545, line: 200, type: !431)
!1546 = !DILexicalBlockFile(scope: !1547, file: !545, discriminator: 0)
!1547 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h99c855ebd04c919bE", scope: !613, file: !511, line: 2507, type: !615, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !456, retainedNodes: !1548)
!1548 = !{!1545}
!1549 = !DILocation(line: 200, column: 13, scope: !1546, inlinedAt: !1550)
!1550 = !DILocation(line: 2519, column: 13, scope: !1551, inlinedAt: !1544)
!1551 = !DILexicalBlockFile(scope: !1541, file: !511, discriminator: 0)
!1552 = !DILocalVariable(name: "self", arg: 1, scope: !1553, file: !593, line: 34, type: !431)
!1553 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h4c57e25c107950c4E", scope: !623, file: !593, line: 34, type: !624, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !456, retainedNodes: !1554)
!1554 = !{!1552}
!1555 = !DILocation(line: 34, column: 26, scope: !1553, inlinedAt: !1556)
!1556 = !DILocation(line: 200, column: 138, scope: !1546, inlinedAt: !1550)
!1557 = !DILocation(line: 201, column: 13, scope: !1541, inlinedAt: !1544)
!1558 = !DILocation(line: 326, column: 9, scope: !1417, inlinedAt: !1420)
!1559 = !DILocalVariable(name: "ptr", arg: 1, scope: !1560, file: !545, line: 197, type: !431)
!1560 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h44ea0b8acb069584E", scope: !546, file: !545, line: 197, type: !604, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !456, declaration: !606, retainedNodes: !1561)
!1561 = !{!1559}
!1562 = !DILocation(line: 197, column: 39, scope: !1560, inlinedAt: !1563)
!1563 = !DILocation(line: 799, column: 18, scope: !1401, inlinedAt: !1407)
!1564 = !DILocalVariable(name: "ptr", arg: 1, scope: !1565, file: !545, line: 200, type: !431)
!1565 = !DILexicalBlockFile(scope: !1566, file: !545, discriminator: 0)
!1566 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h99c855ebd04c919bE", scope: !613, file: !511, line: 2507, type: !615, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !456, retainedNodes: !1567)
!1567 = !{!1564}
!1568 = !DILocation(line: 200, column: 13, scope: !1565, inlinedAt: !1569)
!1569 = !DILocation(line: 2519, column: 13, scope: !1570, inlinedAt: !1563)
!1570 = !DILexicalBlockFile(scope: !1560, file: !511, discriminator: 0)
!1571 = !DILocalVariable(name: "self", arg: 1, scope: !1572, file: !593, line: 34, type: !431)
!1572 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h4c57e25c107950c4E", scope: !623, file: !593, line: 34, type: !624, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !456, retainedNodes: !1573)
!1573 = !{!1571}
!1574 = !DILocation(line: 34, column: 26, scope: !1572, inlinedAt: !1575)
!1575 = !DILocation(line: 200, column: 138, scope: !1565, inlinedAt: !1569)
!1576 = !DILocation(line: 201, column: 13, scope: !1560, inlinedAt: !1563)
!1577 = !DILocation(line: 1235, column: 17, scope: !1373)
!1578 = !DILocation(line: 1238, column: 6, scope: !1363)
!1579 = distinct !DISubprogram(name: "main", linkageName: "_ZN13df_rand_cargo4main17h3595548dc31eacf2E", scope: !1581, file: !1580, line: 11, type: !21, scopeLine: 11, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !30, templateParams: !23, retainedNodes: !1582)
!1580 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "f9e9c1eefa4c32467b4b4c9b22dd4f34")
!1581 = !DINamespace(name: "df_rand_cargo", scope: null)
!1582 = !{!1583, !1585, !1588, !1590}
!1583 = !DILocalVariable(name: "z", scope: !1584, file: !1580, line: 12, type: !402, align: 8)
!1584 = distinct !DILexicalBlock(scope: !1579, file: !1580, line: 12, column: 5)
!1585 = !DILocalVariable(name: "z_raw", scope: !1586, file: !1580, line: 15, type: !1587, align: 8)
!1586 = distinct !DILexicalBlock(scope: !1584, file: !1580, line: 15, column: 5)
!1587 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::ffi::c_void", baseType: !112, size: 64, align: 64, dwarfAddressSpace: 0)
!1588 = !DILocalVariable(name: "num", scope: !1589, file: !1580, line: 21, type: !173, align: 4)
!1589 = distinct !DILexicalBlock(scope: !1586, file: !1580, line: 21, column: 9)
!1590 = !DILocalVariable(name: "_z_box", scope: !1591, file: !1580, line: 26, type: !402, align: 8)
!1591 = distinct !DILexicalBlock(scope: !1589, file: !1580, line: 26, column: 13)
!1592 = !DILocation(line: 21, column: 13, scope: !1589)
!1593 = !DILocation(line: 26, column: 17, scope: !1591)
!1594 = !DILocalVariable(name: "x", arg: 1, scope: !1595, file: !1105, line: 215, type: !173)
!1595 = distinct !DISubprogram(name: "new<i32>", linkageName: "_ZN5alloc5boxed12Box$LT$T$GT$3new17h47985e142d8c3b0eE", scope: !1596, file: !1105, line: 215, type: !1597, scopeLine: 215, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1113, retainedNodes: !1599)
!1596 = !DINamespace(name: "{impl#0}", scope: !1107)
!1597 = !DISubroutineType(types: !1598)
!1598 = !{!402, !173}
!1599 = !{!1594}
!1600 = !DILocation(line: 215, column: 16, scope: !1595, inlinedAt: !1601)
!1601 = distinct !DILocation(line: 12, column: 13, scope: !1579)
!1602 = !DILocation(line: 217, column: 9, scope: !1595, inlinedAt: !1601)
!1603 = !DILocation(line: 215, column: 5, scope: !1595, inlinedAt: !1601)
!1604 = !DILocation(line: 217, column: 18, scope: !1595, inlinedAt: !1601)
!1605 = !DILocation(line: 12, column: 13, scope: !1579)
!1606 = !DILocation(line: 12, column: 9, scope: !1584)
!1607 = !DILocation(line: 15, column: 30, scope: !1584)
!1608 = !DILocation(line: 15, column: 9, scope: !1586)
!1609 = !DILocation(line: 19, column: 9, scope: !1586)
!1610 = !DILocation(line: 21, column: 19, scope: !1586)
!1611 = !DILocalVariable(name: "x", arg: 1, scope: !1612, file: !1613, line: 96, type: !1616)
!1612 = distinct !DISubprogram(name: "new_display<i32>", linkageName: "_ZN4core3fmt2rt8Argument11new_display17h3813853261fe8d14E", scope: !278, file: !1613, line: 96, type: !1614, scopeLine: 96, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1113, declaration: !1617, retainedNodes: !1618)
!1613 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/fmt/rt.rs", directory: "", checksumkind: CSK_MD5, checksum: "31eddffc1303c18bd294e608e49a0de2")
!1614 = !DISubroutineType(types: !1615)
!1615 = !{!278, !1616}
!1616 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&i32", baseType: !173, size: 64, align: 64, dwarfAddressSpace: 0)
!1617 = !DISubprogram(name: "new_display<i32>", linkageName: "_ZN4core3fmt2rt8Argument11new_display17h3813853261fe8d14E", scope: !278, file: !1613, line: 96, type: !1614, scopeLine: 96, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1113)
!1618 = !{!1611}
!1619 = !DILocation(line: 96, column: 40, scope: !1612, inlinedAt: !1620)
!1620 = distinct !DILocation(line: 22, column: 9, scope: !1589)
!1621 = !DILocalVariable(name: "x", arg: 1, scope: !1622, file: !1613, line: 83, type: !1616)
!1622 = distinct !DISubprogram(name: "new<i32>", linkageName: "_ZN4core3fmt2rt8Argument3new17hf35083985a9fc154E", scope: !278, file: !1613, line: 83, type: !1623, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1113, declaration: !1628, retainedNodes: !1629)
!1623 = !DISubroutineType(types: !1624)
!1624 = !{!278, !1616, !1625}
!1625 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "fn(&i32, &mut core::fmt::Formatter) -> core::result::Result<(), core::fmt::Error>", baseType: !1626, size: 64, align: 64, dwarfAddressSpace: 0)
!1626 = !DISubroutineType(types: !1627)
!1627 = !{!288, !1616, !305}
!1628 = !DISubprogram(name: "new<i32>", linkageName: "_ZN4core3fmt2rt8Argument3new17hf35083985a9fc154E", scope: !278, file: !1613, line: 83, type: !1623, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1113)
!1629 = !{!1621, !1630}
!1630 = !DILocalVariable(name: "f", arg: 2, scope: !1622, file: !1613, line: 83, type: !1625)
!1631 = !DILocation(line: 83, column: 19, scope: !1622, inlinedAt: !1632)
!1632 = distinct !DILocation(line: 97, column: 9, scope: !1612, inlinedAt: !1620)
!1633 = !DILocation(line: 97, column: 22, scope: !1612, inlinedAt: !1620)
!1634 = !DILocation(line: 83, column: 29, scope: !1622, inlinedAt: !1632)
!1635 = !DILocation(line: 92, column: 18, scope: !1622, inlinedAt: !1632)
!1636 = !DILocation(line: 98, column: 6, scope: !1612, inlinedAt: !1620)
!1637 = !{i64 1}
!1638 = !DILocation(line: 22, column: 9, scope: !1589)
!1639 = !DILocation(line: 24, column: 12, scope: !1589)
!1640 = !DILocation(line: 31, column: 2, scope: !1579)
!1641 = !DILocation(line: 26, column: 26, scope: !1589)
!1642 = !DILocation(line: 27, column: 9, scope: !1589)
