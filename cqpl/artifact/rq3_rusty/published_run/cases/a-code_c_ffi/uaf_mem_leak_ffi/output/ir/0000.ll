; ModuleID = '/tmp/project/target/debug/deps/uafmulcargo-c7c517fb4531e03c.ll'
source_filename = "3vyrtz1wt5gcwzqs"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::fmt::Arguments<'_>" = type { { ptr, i64 }, { ptr, i64 }, { ptr, i64 } }
%"core::ptr::metadata::PtrRepr<[u8]>" = type { [2 x i64] }
%"core::alloc::AllocError" = type {}
%"core::result::Result<core::convert::Infallible, core::alloc::AllocError>::Err" = type { %"core::alloc::AllocError" }
%"core::marker::PhantomData<i32>" = type {}
%"alloc::alloc::Global" = type {}

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h59a13d263842d071E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hf39a11bc475e267cE", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h95cd74f0cfc86419E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h95cd74f0cfc86419E" }>, align 8, !dbg !0
@alloc_91c7fa63c3cfeaa3c795652d5cf060e4 = private unnamed_addr constant <{ [12 x i8] }> <{ [12 x i8] c"invalid args" }>, align 1
@alloc_560206a49c61adca6f3f0639a12632eb = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_91c7fa63c3cfeaa3c795652d5cf060e4, [8 x i8] c"\0C\00\00\00\00\00\00\00" }>, align 8
@alloc_513570631223a12912d85da2bec3b15a = private unnamed_addr constant <{}> zeroinitializer, align 8
@alloc_33f8616dbd09cdbee3a04bcce5733bbd = private unnamed_addr constant <{ [75 x i8] }> <{ [75 x i8] c"/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/fmt/mod.rs" }>, align 1
@alloc_9045ad2aab67df252f84709a62d3063f = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_33f8616dbd09cdbee3a04bcce5733bbd, [16 x i8] c"K\00\00\00\00\00\00\005\01\00\00\0D\00\00\00" }>, align 8
@__rust_no_alloc_shim_is_unstable = external global i8
@alloc_b4c1111126c7614a2aa6f2cc89cdb83a = private unnamed_addr constant <{ [27 x i8] }> <{ [27 x i8] c"Integer allocated in Rust: " }>, align 1
@alloc_49a1e817e911805af64bbc7efb390101 = private unnamed_addr constant <{ [1 x i8] }> <{ [1 x i8] c"\0A" }>, align 1
@alloc_e1084f21b87fdbfc37deb0f56f33fddc = private unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_b4c1111126c7614a2aa6f2cc89cdb83a, [8 x i8] c"\1B\00\00\00\00\00\00\00", ptr @alloc_49a1e817e911805af64bbc7efb390101, [8 x i8] c"\01\00\00\00\00\00\00\00" }>, align 8
@alloc_3ba7eeeabd3d9c4a56f56d0cfe62277d = private unnamed_addr constant <{ [11 x i8] }> <{ [11 x i8] c"src/main.rs" }>, align 1
@alloc_3afd95ee516997c4dfcfff5700726531 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_3ba7eeeabd3d9c4a56f56d0cfe62277d, [16 x i8] c"\0B\00\00\00\00\00\00\00\0B\00\00\008\00\00\00" }>, align 8
@alloc_a1c53b2cf2d7f229597fdf18af53aa4d = private unnamed_addr constant <{ [50 x i8] }> <{ [50 x i8] c"Integer ptr derefenced in Rust -> use-after-free: " }>, align 1
@alloc_1a6eb65b924b3c8c7f138bad3654a198 = private unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_a1c53b2cf2d7f229597fdf18af53aa4d, [8 x i8] c"2\00\00\00\00\00\00\00", ptr @alloc_49a1e817e911805af64bbc7efb390101, [8 x i8] c"\01\00\00\00\00\00\00\00" }>, align 8
@alloc_8ab1e04ccca9f6a20d23fa651171ef55 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_3ba7eeeabd3d9c4a56f56d0cfe62277d, [16 x i8] c"\0B\00\00\00\00\00\00\00\11\00\00\00\09\00\00\00" }>, align 8
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: noinline nonlazybind uwtable
define internal void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h0da30cf7159b7299E(ptr %f) unnamed_addr #0 !dbg !118 {
start:
  %result.dbg.spill = alloca {}, align 1
  %f.dbg.spill = alloca ptr, align 8
  %dummy.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !131, metadata !DIExpression()), !dbg !139
  store ptr %f, ptr %f.dbg.spill, align 8, !dbg !139
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !125, metadata !DIExpression()), !dbg !141
  call void @llvm.dbg.declare(metadata ptr %result.dbg.spill, metadata !126, metadata !DIExpression()), !dbg !142
  call void @_ZN4core3ops8function6FnOnce9call_once17h91106b57b1d36525E(ptr %f), !dbg !143
  call void asm sideeffect "", "~{memory}"(), !dbg !144, !srcloc !145
  ret void, !dbg !146
}

; Function Attrs: nonlazybind uwtable
define hidden i64 @_ZN3std2rt10lang_start17h79fa27dcb6265a59E(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !dbg !147 {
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
define internal i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h95cd74f0cfc86419E"(ptr align 8 %_1) unnamed_addr #2 !dbg !170 {
start:
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca i8, align 1
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !176, metadata !DIExpression(DW_OP_deref)), !dbg !177
  %_4 = load ptr, ptr %_1, align 8, !dbg !178, !nonnull !23, !noundef !23
  call void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h0da30cf7159b7299E(ptr %_4), !dbg !179
  %self = call i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17hfa72e1117fb129f6E"(), !dbg !179
  store i8 %self, ptr %self.dbg.spill, align 1, !dbg !179
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !180, metadata !DIExpression()), !dbg !198
  store ptr %self.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !179
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !200, metadata !DIExpression()), !dbg !209
  %_0 = zext i8 %self to i32, !dbg !211
  ret i32 %_0, !dbg !212
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3fmt9Arguments6new_v117h65d6ec0316a390d0E(ptr sret(%"core::fmt::Arguments<'_>") align 8 %_0, ptr align 8 %pieces.0, i64 %pieces.1, ptr align 8 %args.0, i64 %args.1) unnamed_addr #2 !dbg !213 {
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
  call void @_ZN4core9panicking9panic_fmt17he18bda85bf9a5cefE(ptr align 8 %_12, ptr align 8 @alloc_9045ad2aab67df252f84709a62d3063f) #12, !dbg !367
  unreachable, !dbg !367
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hf39a11bc475e267cE"(ptr %_1) unnamed_addr #2 !dbg !368 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !377, metadata !DIExpression()), !dbg !382
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !378, metadata !DIExpression()), !dbg !382
  %0 = load ptr, ptr %_1, align 8, !dbg !382, !nonnull !23, !noundef !23
  %_0 = call i32 @_ZN4core3ops8function6FnOnce9call_once17hc87e4e4ee342a844E(ptr %0), !dbg !382
  ret i32 %_0, !dbg !382
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3ops8function6FnOnce9call_once17h91106b57b1d36525E(ptr %_1) unnamed_addr #2 !dbg !383 {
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
define internal i32 @_ZN4core3ops8function6FnOnce9call_once17hc87e4e4ee342a844E(ptr %0) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !390 {
start:
  %1 = alloca { ptr, i32 }, align 8
  %_2 = alloca {}, align 1
  %_1 = alloca ptr, align 8
  store ptr %0, ptr %_1, align 8
  call void @llvm.dbg.declare(metadata ptr %_1, metadata !394, metadata !DIExpression()), !dbg !396
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !395, metadata !DIExpression()), !dbg !396
  %_0 = invoke i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h95cd74f0cfc86419E"(ptr align 8 %_1)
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

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h59a13d263842d071E"(ptr align 8 %_1) unnamed_addr #2 !dbg !397 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !402, metadata !DIExpression()), !dbg !405
  ret void, !dbg !405
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17hfa72e1117fb129f6E"() unnamed_addr #2 !dbg !406 {
start:
  %_1.dbg.spill = alloca {}, align 1
  %self.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !411, metadata !DIExpression()), !dbg !413
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !412, metadata !DIExpression()), !dbg !413
  ret i8 0, !dbg !414
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @_ZN5alloc5alloc15exchange_malloc17hf03b645f62887a4cE(i64 %size, i64 %align) unnamed_addr #2 !dbg !415 {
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
  store ptr @alloc_513570631223a12912d85da2bec3b15a, ptr %self.dbg.spill, align 8, !dbg !448
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !473, metadata !DIExpression()), !dbg !448
  store i64 %size, ptr %size.dbg.spill, align 8, !dbg !448
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !423, metadata !DIExpression()), !dbg !476
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !477, metadata !DIExpression()), !dbg !485
  store i64 %align, ptr %align.dbg.spill, align 8, !dbg !448
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !424, metadata !DIExpression()), !dbg !487
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !484, metadata !DIExpression()), !dbg !488
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !489, metadata !DIExpression()), !dbg !496
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !498, metadata !DIExpression()), !dbg !507
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !510, metadata !DIExpression()), !dbg !521
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !523, metadata !DIExpression()), !dbg !529
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !425, metadata !DIExpression()), !dbg !531
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !474, metadata !DIExpression()), !dbg !532
  call void @llvm.dbg.declare(metadata ptr %self, metadata !533, metadata !DIExpression()), !dbg !543
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !552
  store i64 %size, ptr %0, align 8, !dbg !552
  store i64 %align, ptr %layout, align 8, !dbg !552
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !553
  %2 = load i64, ptr %1, align 8, !dbg !553, !range !554, !noundef !23
  %3 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !553
  %4 = load i64, ptr %3, align 8, !dbg !553, !noundef !23
  %5 = call { ptr, i64 } @_ZN5alloc5alloc6Global10alloc_impl17h6dac06370dca59eaE(ptr align 1 @alloc_513570631223a12912d85da2bec3b15a, i64 %2, i64 %4, i1 zeroext false), !dbg !553
  store { ptr, i64 } %5, ptr %_4, align 8, !dbg !553
  %6 = load ptr, ptr %_4, align 8, !dbg !555, !noundef !23
  %7 = ptrtoint ptr %6 to i64, !dbg !555
  %8 = icmp eq i64 %7, 0, !dbg !555
  %_5 = select i1 %8, i64 1, i64 0, !dbg !555
  %9 = icmp eq i64 %_5, 0, !dbg !556
  br i1 %9, label %bb3, label %bb1, !dbg !556

bb3:                                              ; preds = %start
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_4, i32 0, i32 0, !dbg !557
  %ptr.0 = load ptr, ptr %10, align 8, !dbg !557, !nonnull !23, !noundef !23
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_4, i32 0, i32 1, !dbg !557
  %ptr.1 = load i64, ptr %11, align 8, !dbg !557, !noundef !23
  %12 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill, i32 0, i32 0, !dbg !557
  store ptr %ptr.0, ptr %12, align 8, !dbg !557
  %13 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill, i32 0, i32 1, !dbg !557
  store i64 %ptr.1, ptr %13, align 8, !dbg !557
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !436, metadata !DIExpression()), !dbg !558
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !550, metadata !DIExpression()), !dbg !559
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !560, metadata !DIExpression()), !dbg !566
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !568, metadata !DIExpression()), !dbg !578
  %14 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill1, i32 0, i32 0, !dbg !580
  store ptr %ptr.0, ptr %14, align 8, !dbg !580
  %15 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill1, i32 0, i32 1, !dbg !580
  store i64 %ptr.1, ptr %15, align 8, !dbg !580
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill1, metadata !581, metadata !DIExpression()), !dbg !589
  store ptr %ptr.0, ptr %ptr.dbg.spill2, align 8, !dbg !591
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !592, metadata !DIExpression()), !dbg !598
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !600, metadata !DIExpression()), !dbg !608
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !611, metadata !DIExpression()), !dbg !617
  store ptr %ptr.0, ptr %self, align 8, !dbg !619
  %_16 = load ptr, ptr %self, align 8, !dbg !620, !noundef !23
  ret ptr %_16, !dbg !621

bb1:                                              ; preds = %start
  %16 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !622
  %17 = load i64, ptr %16, align 8, !dbg !622, !range !554, !noundef !23
  %18 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !622
  %19 = load i64, ptr %18, align 8, !dbg !622, !noundef !23
  call void @_ZN5alloc5alloc18handle_alloc_error17h2f9582cde13fb799E(i64 %17, i64 %19) #12, !dbg !622
  unreachable, !dbg !622

bb2:                                              ; No predecessors!
  unreachable, !dbg !555
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, i64 } @_ZN5alloc5alloc6Global10alloc_impl17h6dac06370dca59eaE(ptr align 1 %self, i64 %layout.0, i64 %layout.1, i1 zeroext %zeroed) unnamed_addr #2 !dbg !623 {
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
  call void @llvm.dbg.declare(metadata ptr %residual.dbg.spill, metadata !637, metadata !DIExpression()), !dbg !659
  store i64 0, ptr %len.dbg.spill, align 8, !dbg !660
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !667, metadata !DIExpression()), !dbg !660
  store i64 0, ptr %len.dbg.spill1, align 8, !dbg !669
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill1, metadata !675, metadata !DIExpression()), !dbg !669
  store i64 0, ptr %metadata.dbg.spill, align 8, !dbg !677
  call void @llvm.dbg.declare(metadata ptr %metadata.dbg.spill, metadata !686, metadata !DIExpression()), !dbg !677
  store ptr @__rust_no_alloc_shim_is_unstable, ptr %src.dbg.spill, align 8, !dbg !688
  call void @llvm.dbg.declare(metadata ptr %src.dbg.spill, metadata !693, metadata !DIExpression()), !dbg !688
  call void @llvm.dbg.declare(metadata ptr %err.dbg.spill, metadata !701, metadata !DIExpression()), !dbg !738
  call void @llvm.dbg.declare(metadata ptr %e.dbg.spill, metadata !740, metadata !DIExpression()), !dbg !768
  call void @llvm.dbg.declare(metadata ptr %residual.dbg.spill2, metadata !770, metadata !DIExpression()), !dbg !788
  call void @llvm.dbg.declare(metadata ptr %e.dbg.spill3, metadata !784, metadata !DIExpression()), !dbg !790
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !791, metadata !DIExpression()), !dbg !800
  store ptr %self, ptr %self.dbg.spill, align 8, !dbg !800
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !628, metadata !DIExpression()), !dbg !802
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0, !dbg !800
  store i64 %layout.0, ptr %1, align 8, !dbg !800
  %2 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1, !dbg !800
  store i64 %layout.1, ptr %2, align 8, !dbg !800
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !629, metadata !DIExpression()), !dbg !803
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !800
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !804, metadata !DIExpression()), !dbg !812
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill4, align 8, !dbg !800
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill4, metadata !814, metadata !DIExpression()), !dbg !820
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill5, align 8, !dbg !800
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill5, metadata !822, metadata !DIExpression()), !dbg !826
  %3 = zext i1 %zeroed to i8, !dbg !800
  store i8 %3, ptr %zeroed.dbg.spill, align 1, !dbg !800
  call void @llvm.dbg.declare(metadata ptr %zeroed.dbg.spill, metadata !630, metadata !DIExpression()), !dbg !828
  call void @llvm.dbg.declare(metadata ptr %data, metadata !666, metadata !DIExpression()), !dbg !829
  call void @llvm.dbg.declare(metadata ptr %data, metadata !830, metadata !DIExpression()), !dbg !833
  call void @llvm.dbg.declare(metadata ptr %raw_ptr, metadata !633, metadata !DIExpression()), !dbg !835
  call void @llvm.dbg.declare(metadata ptr %self6, metadata !765, metadata !DIExpression()), !dbg !836
  call void @llvm.dbg.declare(metadata ptr %self7, metadata !735, metadata !DIExpression()), !dbg !837
  store i64 %layout.1, ptr %size.dbg.spill, align 8, !dbg !838
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !631, metadata !DIExpression()), !dbg !839
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !840, metadata !DIExpression()), !dbg !844
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !846, metadata !DIExpression()), !dbg !850
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !852, metadata !DIExpression()), !dbg !856
  %4 = icmp eq i64 %layout.1, 0, !dbg !858
  br i1 %4, label %bb2, label %bb1, !dbg !858

bb2:                                              ; preds = %start
  store i64 %layout.0, ptr %self.dbg.spill8, align 8, !dbg !859
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !860, metadata !DIExpression()), !dbg !866
  store i64 %layout.0, ptr %_18, align 8, !dbg !868
  %_19 = load i64, ptr %_18, align 8, !dbg !868, !range !554, !noundef !23
  %_20 = icmp uge i64 %_19, 1, !dbg !868
  %_21 = icmp ule i64 %_19, -9223372036854775808, !dbg !868
  %_22 = and i1 %_20, %_21, !dbg !868
  call void @llvm.assume(i1 %_22), !dbg !868
  store i64 %_19, ptr %addr.dbg.spill, align 8, !dbg !868
  call void @llvm.dbg.declare(metadata ptr %addr.dbg.spill, metadata !869, metadata !DIExpression()), !dbg !874
  %ptr = inttoptr i64 %_19 to ptr, !dbg !876
  store ptr %ptr, ptr %ptr.dbg.spill, align 8, !dbg !876
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !877, metadata !DIExpression()), !dbg !880
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !882, metadata !DIExpression()), !dbg !886
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !889, metadata !DIExpression()), !dbg !892
  store ptr %ptr, ptr %data, align 8, !dbg !894
  %_27 = load ptr, ptr %data, align 8, !dbg !895, !noundef !23
  store ptr %_27, ptr %data.dbg.spill, align 8, !dbg !895
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !674, metadata !DIExpression()), !dbg !896
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !897, metadata !DIExpression()), !dbg !904
  store ptr %_27, ptr %data_address.dbg.spill, align 8, !dbg !906
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill, metadata !685, metadata !DIExpression()), !dbg !907
  store ptr %_27, ptr %_30, align 8, !dbg !908
  %5 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 1, !dbg !908
  store i64 0, ptr %5, align 8, !dbg !908
  %6 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 0, !dbg !909
  %7 = load ptr, ptr %6, align 8, !dbg !909, !noundef !23
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 1, !dbg !909
  %9 = load i64, ptr %8, align 8, !dbg !909, !noundef !23
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 0, !dbg !909
  store ptr %7, ptr %10, align 8, !dbg !909
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 1, !dbg !909
  store i64 %9, ptr %11, align 8, !dbg !909
  %12 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 0, !dbg !909
  %ptr.0 = load ptr, ptr %12, align 8, !dbg !909, !noundef !23
  %13 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 1, !dbg !909
  %ptr.1 = load i64, ptr %13, align 8, !dbg !909, !noundef !23
  %14 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill9, i32 0, i32 0, !dbg !909
  store ptr %ptr.0, ptr %14, align 8, !dbg !909
  %15 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill9, i32 0, i32 1, !dbg !909
  store i64 %ptr.1, ptr %15, align 8, !dbg !909
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !910, metadata !DIExpression()), !dbg !916
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !918, metadata !DIExpression()), !dbg !924
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !927, metadata !DIExpression()), !dbg !932
  %16 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 0, !dbg !934
  store ptr %ptr.0, ptr %16, align 8, !dbg !934
  %17 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 1, !dbg !934
  store i64 %ptr.1, ptr %17, align 8, !dbg !934
  %18 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 0, !dbg !935
  %19 = load ptr, ptr %18, align 8, !dbg !935, !nonnull !23, !noundef !23
  %20 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 1, !dbg !935
  %21 = load i64, ptr %20, align 8, !dbg !935, !noundef !23
  %22 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !935
  store ptr %19, ptr %22, align 8, !dbg !935
  %23 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !935
  store i64 %21, ptr %23, align 8, !dbg !935
  br label %bb10, !dbg !936

bb1:                                              ; preds = %start
  br i1 %zeroed, label %bb3, label %bb4, !dbg !937

bb10:                                             ; preds = %bb9, %bb7, %bb2
  %24 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !938
  %25 = load ptr, ptr %24, align 8, !dbg !938, !noundef !23
  %26 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !938
  %27 = load i64, ptr %26, align 8, !dbg !938
  %28 = insertvalue { ptr, i64 } poison, ptr %25, 0, !dbg !938
  %29 = insertvalue { ptr, i64 } %28, i64 %27, 1, !dbg !938
  ret { ptr, i64 } %29, !dbg !938

bb4:                                              ; preds = %bb1
  store i64 %layout.1, ptr %layout.dbg.spill10, align 8, !dbg !939
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill10, metadata !699, metadata !DIExpression()), !dbg !940
  store ptr %layout.dbg.spill10, ptr %self.ref0.dbg.spill11, align 8, !dbg !939
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill11, metadata !941, metadata !DIExpression()), !dbg !944
  store ptr %layout.dbg.spill10, ptr %self.ref0.dbg.spill12, align 8, !dbg !939
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill12, metadata !946, metadata !DIExpression()), !dbg !949
  store i64 %layout.0, ptr %layout.dbg.spill13, align 8, !dbg !939
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill13, metadata !699, metadata !DIExpression()), !dbg !940
  store ptr %layout.dbg.spill13, ptr %self.ref0.dbg.spill14, align 8, !dbg !939
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill14, metadata !941, metadata !DIExpression()), !dbg !944
  store ptr %layout.dbg.spill13, ptr %self.ref0.dbg.spill15, align 8, !dbg !939
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill15, metadata !946, metadata !DIExpression()), !dbg !949
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill13, metadata !951, metadata !DIExpression()), !dbg !954
  %30 = load volatile i8, ptr @__rust_no_alloc_shim_is_unstable, align 1, !dbg !956
  store i8 %30, ptr %0, align 1, !dbg !956
  %_40 = load i8, ptr %0, align 1, !dbg !956, !noundef !23
  store i64 %layout.0, ptr %_44, align 8, !dbg !957
  %_45 = load i64, ptr %_44, align 8, !dbg !957, !range !554, !noundef !23
  %_46 = icmp uge i64 %_45, 1, !dbg !957
  %_47 = icmp ule i64 %_45, -9223372036854775808, !dbg !957
  %_48 = and i1 %_46, %_47, !dbg !957
  call void @llvm.assume(i1 %_48), !dbg !957
  %31 = call ptr @__rust_alloc(i64 %layout.1, i64 %_45) #13, !dbg !958
  store ptr %31, ptr %raw_ptr, align 8, !dbg !958
  br label %bb5, !dbg !959

bb3:                                              ; preds = %bb1
  store i64 %layout.1, ptr %layout.dbg.spill16, align 8, !dbg !960
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill16, metadata !961, metadata !DIExpression()), !dbg !964
  store ptr %layout.dbg.spill16, ptr %self.ref0.dbg.spill17, align 8, !dbg !960
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill17, metadata !966, metadata !DIExpression()), !dbg !969
  store ptr %layout.dbg.spill16, ptr %self.ref0.dbg.spill18, align 8, !dbg !960
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill18, metadata !971, metadata !DIExpression()), !dbg !974
  store i64 %layout.0, ptr %layout.dbg.spill19, align 8, !dbg !960
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill19, metadata !961, metadata !DIExpression()), !dbg !964
  store ptr %layout.dbg.spill19, ptr %self.ref0.dbg.spill20, align 8, !dbg !960
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill20, metadata !966, metadata !DIExpression()), !dbg !969
  store ptr %layout.dbg.spill19, ptr %self.ref0.dbg.spill21, align 8, !dbg !960
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill21, metadata !971, metadata !DIExpression()), !dbg !974
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill19, metadata !976, metadata !DIExpression()), !dbg !979
  store i64 %layout.0, ptr %_35, align 8, !dbg !981
  %_36 = load i64, ptr %_35, align 8, !dbg !981, !range !554, !noundef !23
  %_37 = icmp uge i64 %_36, 1, !dbg !981
  %_38 = icmp ule i64 %_36, -9223372036854775808, !dbg !981
  %_39 = and i1 %_37, %_38, !dbg !981
  call void @llvm.assume(i1 %_39), !dbg !981
  %32 = call ptr @__rust_alloc_zeroed(i64 %layout.1, i64 %_36) #13, !dbg !982
  store ptr %32, ptr %raw_ptr, align 8, !dbg !982
  br label %bb5, !dbg !959

bb5:                                              ; preds = %bb3, %bb4
  %ptr22 = load ptr, ptr %raw_ptr, align 8, !dbg !983, !noundef !23
  store ptr %ptr22, ptr %ptr.dbg.spill23, align 8, !dbg !983
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !984, metadata !DIExpression()), !dbg !990
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !991, metadata !DIExpression()), !dbg !994
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !996, metadata !DIExpression()), !dbg !1000
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !1002, metadata !DIExpression()), !dbg !1007
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !1009, metadata !DIExpression()), !dbg !1012
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !1014, metadata !DIExpression()), !dbg !1017
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !1019, metadata !DIExpression()), !dbg !1023
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !1026, metadata !DIExpression()), !dbg !1029
  %_52 = ptrtoint ptr %ptr22 to i64, !dbg !1031
  %_50 = icmp eq i64 %_52, 0, !dbg !1032
  %_49 = xor i1 %_50, true, !dbg !1033
  br i1 %_49, label %bb14, label %bb15, !dbg !1033

bb15:                                             ; preds = %bb5
  store ptr null, ptr %self7, align 8, !dbg !1034
  br label %bb16, !dbg !1035

bb14:                                             ; preds = %bb5
  store ptr %ptr22, ptr %_51, align 8, !dbg !1036
  %33 = load ptr, ptr %_51, align 8, !dbg !1037, !nonnull !23, !noundef !23
  store ptr %33, ptr %self7, align 8, !dbg !1037
  br label %bb16, !dbg !1035

bb16:                                             ; preds = %bb14, %bb15
  %34 = load ptr, ptr %self7, align 8, !dbg !1038, !noundef !23
  %35 = ptrtoint ptr %34 to i64, !dbg !1038
  %36 = icmp eq i64 %35, 0, !dbg !1038
  %_56 = select i1 %36, i64 0, i64 1, !dbg !1038
  %37 = icmp eq i64 %_56, 0, !dbg !1039
  br i1 %37, label %bb17, label %bb18, !dbg !1039

bb17:                                             ; preds = %bb16
  store ptr null, ptr %self6, align 8, !dbg !1040
  br label %bb19, !dbg !1041

bb18:                                             ; preds = %bb16
  %v = load ptr, ptr %self7, align 8, !dbg !1042, !nonnull !23, !noundef !23
  store ptr %v, ptr %v.dbg.spill, align 8, !dbg !1042
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill, metadata !736, metadata !DIExpression()), !dbg !1043
  store ptr %v, ptr %self6, align 8, !dbg !1044
  br label %bb19, !dbg !1045

bb19:                                             ; preds = %bb18, %bb17
  %38 = load ptr, ptr %self6, align 8, !dbg !1046, !noundef !23
  %39 = ptrtoint ptr %38 to i64, !dbg !1046
  %40 = icmp eq i64 %39, 0, !dbg !1046
  %_58 = select i1 %40, i64 1, i64 0, !dbg !1046
  %41 = icmp eq i64 %_58, 0, !dbg !1047
  br i1 %41, label %bb21, label %bb20, !dbg !1047

bb21:                                             ; preds = %bb19
  %v24 = load ptr, ptr %self6, align 8, !dbg !1048, !nonnull !23, !noundef !23
  store ptr %v24, ptr %v.dbg.spill25, align 8, !dbg !1048
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill25, metadata !766, metadata !DIExpression()), !dbg !1049
  store ptr %v24, ptr %_8, align 8, !dbg !1050
  br label %bb6, !dbg !1051

bb20:                                             ; preds = %bb19
  store ptr null, ptr %_8, align 8, !dbg !1052
  br label %bb6, !dbg !1053

bb6:                                              ; preds = %bb20, %bb21
  %42 = load ptr, ptr %_8, align 8, !dbg !769, !noundef !23
  %43 = ptrtoint ptr %42 to i64, !dbg !769
  %44 = icmp eq i64 %43, 0, !dbg !769
  %_12 = select i1 %44, i64 1, i64 0, !dbg !769
  %45 = icmp eq i64 %_12, 0, !dbg !769
  br i1 %45, label %bb7, label %bb9, !dbg !769

bb7:                                              ; preds = %bb6
  %ptr26 = load ptr, ptr %_8, align 8, !dbg !769, !nonnull !23, !noundef !23
  store ptr %ptr26, ptr %ptr.dbg.spill27, align 8, !dbg !769
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !635, metadata !DIExpression()), !dbg !1054
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !657, metadata !DIExpression()), !dbg !1055
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !843, metadata !DIExpression()), !dbg !1056
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !1057, metadata !DIExpression()), !dbg !1060
  store ptr %ptr26, ptr %data.dbg.spill28, align 8, !dbg !1062
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill28, metadata !849, metadata !DIExpression()), !dbg !1063
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill28, metadata !1064, metadata !DIExpression()), !dbg !1067
  store ptr %ptr26, ptr %data_address.dbg.spill29, align 8, !dbg !1069
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill29, metadata !855, metadata !DIExpression()), !dbg !1070
  store ptr %ptr26, ptr %_65, align 8, !dbg !1071
  %46 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 1, !dbg !1071
  store i64 %layout.1, ptr %46, align 8, !dbg !1071
  %47 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 0, !dbg !1072
  %48 = load ptr, ptr %47, align 8, !dbg !1072, !noundef !23
  %49 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 1, !dbg !1072
  %50 = load i64, ptr %49, align 8, !dbg !1072, !noundef !23
  %51 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 0, !dbg !1072
  store ptr %48, ptr %51, align 8, !dbg !1072
  %52 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 1, !dbg !1072
  store i64 %50, ptr %52, align 8, !dbg !1072
  %53 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 0, !dbg !1072
  %ptr.030 = load ptr, ptr %53, align 8, !dbg !1072, !noundef !23
  %54 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 1, !dbg !1072
  %ptr.131 = load i64, ptr %54, align 8, !dbg !1072, !noundef !23
  %55 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill32, i32 0, i32 0, !dbg !1072
  store ptr %ptr.030, ptr %55, align 8, !dbg !1072
  %56 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill32, i32 0, i32 1, !dbg !1072
  store i64 %ptr.131, ptr %56, align 8, !dbg !1072
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !1073, metadata !DIExpression()), !dbg !1076
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !1078, metadata !DIExpression()), !dbg !1082
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !1085, metadata !DIExpression()), !dbg !1088
  %57 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !1090
  store ptr %ptr.030, ptr %57, align 8, !dbg !1090
  %58 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !1090
  store i64 %ptr.131, ptr %58, align 8, !dbg !1090
  %59 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !1091
  %60 = load ptr, ptr %59, align 8, !dbg !1091, !nonnull !23, !noundef !23
  %61 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !1091
  %62 = load i64, ptr %61, align 8, !dbg !1091, !noundef !23
  %63 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !1091
  store ptr %60, ptr %63, align 8, !dbg !1091
  %64 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !1091
  store i64 %62, ptr %64, align 8, !dbg !1091
  br label %bb10, !dbg !1092

bb9:                                              ; preds = %bb6
  store ptr null, ptr %_0, align 8, !dbg !1093
  br label %bb10, !dbg !938

bb8:                                              ; No predecessors!
  unreachable, !dbg !769
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @"_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17h1cef01b4d4c7ffecE"(ptr align 4 %b) unnamed_addr #2 !dbg !1094 {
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
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1103, metadata !DIExpression()), !dbg !1107
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1108, metadata !DIExpression()), !dbg !1132
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1134, metadata !DIExpression()), !dbg !1145
  store ptr %b.dbg.spill, ptr %src.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %src.ref0.dbg.spill, metadata !1147, metadata !DIExpression()), !dbg !1156
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1158, metadata !DIExpression()), !dbg !1164
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1166, metadata !DIExpression()), !dbg !1180
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !1131, metadata !DIExpression()), !dbg !1182
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !1143, metadata !DIExpression()), !dbg !1183
  store ptr %self, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1184, metadata !DIExpression()), !dbg !1193
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1194, metadata !DIExpression()), !dbg !1201
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1117, metadata !DIExpression()), !dbg !1203
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1204, metadata !DIExpression()), !dbg !1210
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1219, metadata !DIExpression()), !dbg !1222
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1224, metadata !DIExpression()), !dbg !1230
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !1117, metadata !DIExpression()), !dbg !1203
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !1219, metadata !DIExpression()), !dbg !1222
  store ptr %b, ptr %self, align 8, !dbg !1232
  %self1 = load ptr, ptr %self, align 8, !dbg !1181, !nonnull !23, !noundef !23
  store ptr %self1, ptr %self.dbg.spill2, align 8, !dbg !1181
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1194, metadata !DIExpression()), !dbg !1201
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1233, metadata !DIExpression()), !dbg !1236
  store ptr %self1, ptr %reference.dbg.spill, align 8, !dbg !1238
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !1217, metadata !DIExpression()), !dbg !1239
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !1240, metadata !DIExpression()), !dbg !1246
  store ptr %self1, ptr %leaked, align 8, !dbg !1248
  %_13 = load ptr, ptr %leaked, align 8, !dbg !1249, !noundef !23
  store ptr %_13, ptr %_2, align 8, !dbg !1250
  %_0 = load ptr, ptr %_2, align 8, !dbg !1133, !noundef !23
  ret ptr %_0, !dbg !1251
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN11uafmulcargo4main17hd8c32d535cc7c2b9E() unnamed_addr #1 personality ptr @rust_eh_personality !dbg !1252 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %x.dbg.spill.i6 = alloca i32, align 4
  %1 = alloca { ptr, i32 }, align 8
  %x.dbg.spill.i5 = alloca i32, align 4
  %f.dbg.spill.i2 = alloca ptr, align 8
  %x.dbg.spill.i3 = alloca ptr, align 8
  %_0.i4 = alloca { ptr, ptr }, align 8
  %f.dbg.spill.i = alloca ptr, align 8
  %x.dbg.spill.i = alloca ptr, align 8
  %_0.i = alloca { ptr, ptr }, align 8
  %a.dbg.spill = alloca ptr, align 8
  %boxed.dbg.spill = alloca ptr, align 8
  %int_ptr.dbg.spill = alloca ptr, align 8
  %int_raw.dbg.spill = alloca ptr, align 8
  %boxed_int.dbg.spill = alloca ptr, align 8
  %_22 = alloca [1 x { ptr, ptr }], align 8
  %_18 = alloca %"core::fmt::Arguments<'_>", align 8
  %_13 = alloca i32, align 4
  %_10 = alloca [1 x { ptr, ptr }], align 8
  %_6 = alloca %"core::fmt::Arguments<'_>", align 8
  store i32 455, ptr %x.dbg.spill.i6, align 4
  call void @llvm.dbg.declare(metadata ptr %x.dbg.spill.i6, metadata !1267, metadata !DIExpression()), !dbg !1273
  %_4.i7 = invoke ptr @_ZN5alloc5alloc15exchange_malloc17hf03b645f62887a4cE(i64 4, i64 4)
          to label %"_ZN5alloc5boxed12Box$LT$T$GT$3new17hc3c73430fbc6202eE.exit9" unwind label %cleanup.i8, !dbg !1275

cleanup.i8:                                       ; preds = %start
  %2 = landingpad { ptr, i32 }
          cleanup
  %3 = extractvalue { ptr, i32 } %2, 0
  %4 = extractvalue { ptr, i32 } %2, 1
  store ptr %3, ptr %0, align 8
  %5 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1
  store i32 %4, ptr %5, align 8
  %6 = load ptr, ptr %0, align 8, !dbg !1276, !noundef !23
  %7 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !1276
  %8 = load i32, ptr %7, align 8, !dbg !1276, !noundef !23
  %9 = insertvalue { ptr, i32 } poison, ptr %6, 0, !dbg !1276
  %10 = insertvalue { ptr, i32 } %9, i32 %8, 1, !dbg !1276
  resume { ptr, i32 } %10, !dbg !1276

"_ZN5alloc5boxed12Box$LT$T$GT$3new17hc3c73430fbc6202eE.exit9": ; preds = %start
  store i32 455, ptr %_4.i7, align 4, !dbg !1277
  store ptr %_4.i7, ptr %boxed_int.dbg.spill, align 8, !dbg !1278
  call void @llvm.dbg.declare(metadata ptr %boxed_int.dbg.spill, metadata !1256, metadata !DIExpression()), !dbg !1279
  %_3 = call ptr @"_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17h1cef01b4d4c7ffecE"(ptr align 4 %_4.i7), !dbg !1280
  store ptr %_3, ptr %int_raw.dbg.spill, align 8, !dbg !1280
  call void @llvm.dbg.declare(metadata ptr %int_raw.dbg.spill, metadata !1258, metadata !DIExpression()), !dbg !1281
  %_37 = ptrtoint ptr %_3 to i64, !dbg !1282
  %_40 = and i64 %_37, 3, !dbg !1282
  %_41 = icmp eq i64 %_40, 0, !dbg !1282
  %11 = call i1 @llvm.expect.i1(i1 %_41, i1 true), !dbg !1282
  br i1 %11, label %bb13, label %panic, !dbg !1282

bb13:                                             ; preds = %"_ZN5alloc5boxed12Box$LT$T$GT$3new17hc3c73430fbc6202eE.exit9"
  %12 = load i32, ptr %_3, align 4, !dbg !1282, !noundef !23
  store i32 %12, ptr %_13, align 4, !dbg !1282
  store ptr %_13, ptr %x.dbg.spill.i3, align 8
  call void @llvm.dbg.declare(metadata ptr %x.dbg.spill.i3, metadata !1283, metadata !DIExpression()), !dbg !1291
  call void @llvm.dbg.declare(metadata ptr %x.dbg.spill.i3, metadata !1293, metadata !DIExpression()), !dbg !1303
  store ptr @"_ZN4core3fmt3num3imp52_$LT$impl$u20$core..fmt..Display$u20$for$u20$i32$GT$3fmt17h0f19bf440c123f6dE", ptr %f.dbg.spill.i2, align 8, !dbg !1305
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill.i2, metadata !1302, metadata !DIExpression()), !dbg !1306
  store ptr %_13, ptr %_0.i4, align 8, !dbg !1307
  %13 = getelementptr inbounds { ptr, ptr }, ptr %_0.i4, i32 0, i32 1, !dbg !1307
  store ptr @"_ZN4core3fmt3num3imp52_$LT$impl$u20$core..fmt..Display$u20$for$u20$i32$GT$3fmt17h0f19bf440c123f6dE", ptr %13, align 8, !dbg !1307
  %14 = load ptr, ptr %_0.i4, align 8, !dbg !1308, !nonnull !23, !align !1309, !noundef !23
  %15 = getelementptr inbounds { ptr, ptr }, ptr %_0.i4, i32 0, i32 1, !dbg !1308
  %16 = load ptr, ptr %15, align 8, !dbg !1308, !nonnull !23, !noundef !23
  %17 = insertvalue { ptr, ptr } poison, ptr %14, 0, !dbg !1308
  %18 = insertvalue { ptr, ptr } %17, ptr %16, 1, !dbg !1308
  %_11.0 = extractvalue { ptr, ptr } %18, 0, !dbg !1310
  %_11.1 = extractvalue { ptr, ptr } %18, 1, !dbg !1310
  %19 = getelementptr inbounds [1 x { ptr, ptr }], ptr %_10, i64 0, i64 0, !dbg !1310
  %20 = getelementptr inbounds { ptr, ptr }, ptr %19, i32 0, i32 0, !dbg !1310
  store ptr %_11.0, ptr %20, align 8, !dbg !1310
  %21 = getelementptr inbounds { ptr, ptr }, ptr %19, i32 0, i32 1, !dbg !1310
  store ptr %_11.1, ptr %21, align 8, !dbg !1310
  call void @_ZN4core3fmt9Arguments6new_v117h65d6ec0316a390d0E(ptr sret(%"core::fmt::Arguments<'_>") align 8 %_6, ptr align 8 @alloc_e1084f21b87fdbfc37deb0f56f33fddc, i64 2, ptr align 8 %_10, i64 1), !dbg !1310
  call void @_ZN3std2io5stdio6_print17hf964adb1e4cac88cE(ptr align 8 %_6), !dbg !1310
  call void @free_int(ptr %_3), !dbg !1311
  store ptr %_3, ptr %int_ptr.dbg.spill, align 8, !dbg !1312
  call void @llvm.dbg.declare(metadata ptr %int_ptr.dbg.spill, metadata !1261, metadata !DIExpression()), !dbg !1313
  %_31 = ptrtoint ptr %_3 to i64, !dbg !1314
  %_34 = and i64 %_31, 3, !dbg !1314
  %_35 = icmp eq i64 %_34, 0, !dbg !1314
  %22 = call i1 @llvm.expect.i1(i1 %_35, i1 true), !dbg !1314
  br i1 %22, label %bb12, label %panic1, !dbg !1314

panic:                                            ; preds = %"_ZN5alloc5boxed12Box$LT$T$GT$3new17hc3c73430fbc6202eE.exit9"
  call void @_ZN4core9panicking36panic_misaligned_pointer_dereference17h8add9e091ee42c03E(i64 4, i64 %_37, ptr align 8 @alloc_3afd95ee516997c4dfcfff5700726531) #14, !dbg !1282
  unreachable, !dbg !1282

bb12:                                             ; preds = %bb13
  store ptr %_3, ptr %x.dbg.spill.i, align 8
  call void @llvm.dbg.declare(metadata ptr %x.dbg.spill.i, metadata !1283, metadata !DIExpression()), !dbg !1315
  call void @llvm.dbg.declare(metadata ptr %x.dbg.spill.i, metadata !1293, metadata !DIExpression()), !dbg !1317
  store ptr @"_ZN4core3fmt3num3imp52_$LT$impl$u20$core..fmt..Display$u20$for$u20$i32$GT$3fmt17h0f19bf440c123f6dE", ptr %f.dbg.spill.i, align 8, !dbg !1319
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill.i, metadata !1302, metadata !DIExpression()), !dbg !1320
  store ptr %_3, ptr %_0.i, align 8, !dbg !1321
  %23 = getelementptr inbounds { ptr, ptr }, ptr %_0.i, i32 0, i32 1, !dbg !1321
  store ptr @"_ZN4core3fmt3num3imp52_$LT$impl$u20$core..fmt..Display$u20$for$u20$i32$GT$3fmt17h0f19bf440c123f6dE", ptr %23, align 8, !dbg !1321
  %24 = load ptr, ptr %_0.i, align 8, !dbg !1322, !nonnull !23, !align !1309, !noundef !23
  %25 = getelementptr inbounds { ptr, ptr }, ptr %_0.i, i32 0, i32 1, !dbg !1322
  %26 = load ptr, ptr %25, align 8, !dbg !1322, !nonnull !23, !noundef !23
  %27 = insertvalue { ptr, ptr } poison, ptr %24, 0, !dbg !1322
  %28 = insertvalue { ptr, ptr } %27, ptr %26, 1, !dbg !1322
  %_23.0 = extractvalue { ptr, ptr } %28, 0, !dbg !1314
  %_23.1 = extractvalue { ptr, ptr } %28, 1, !dbg !1314
  %29 = getelementptr inbounds [1 x { ptr, ptr }], ptr %_22, i64 0, i64 0, !dbg !1314
  %30 = getelementptr inbounds { ptr, ptr }, ptr %29, i32 0, i32 0, !dbg !1314
  store ptr %_23.0, ptr %30, align 8, !dbg !1314
  %31 = getelementptr inbounds { ptr, ptr }, ptr %29, i32 0, i32 1, !dbg !1314
  store ptr %_23.1, ptr %31, align 8, !dbg !1314
  call void @_ZN4core3fmt9Arguments6new_v117h65d6ec0316a390d0E(ptr sret(%"core::fmt::Arguments<'_>") align 8 %_18, ptr align 8 @alloc_1a6eb65b924b3c8c7f138bad3654a198, i64 2, ptr align 8 %_22, i64 1), !dbg !1314
  call void @_ZN3std2io5stdio6_print17hf964adb1e4cac88cE(ptr align 8 %_18), !dbg !1314
  store i32 98, ptr %x.dbg.spill.i5, align 4
  call void @llvm.dbg.declare(metadata ptr %x.dbg.spill.i5, metadata !1267, metadata !DIExpression()), !dbg !1323
  %_4.i = invoke ptr @_ZN5alloc5alloc15exchange_malloc17hf03b645f62887a4cE(i64 4, i64 4)
          to label %"_ZN5alloc5boxed12Box$LT$T$GT$3new17hc3c73430fbc6202eE.exit" unwind label %cleanup.i, !dbg !1325

cleanup.i:                                        ; preds = %bb12
  %32 = landingpad { ptr, i32 }
          cleanup
  %33 = extractvalue { ptr, i32 } %32, 0
  %34 = extractvalue { ptr, i32 } %32, 1
  store ptr %33, ptr %1, align 8
  %35 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1
  store i32 %34, ptr %35, align 8
  %36 = load ptr, ptr %1, align 8, !dbg !1326, !noundef !23
  %37 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1, !dbg !1326
  %38 = load i32, ptr %37, align 8, !dbg !1326, !noundef !23
  %39 = insertvalue { ptr, i32 } poison, ptr %36, 0, !dbg !1326
  %40 = insertvalue { ptr, i32 } %39, i32 %38, 1, !dbg !1326
  resume { ptr, i32 } %40, !dbg !1326

"_ZN5alloc5boxed12Box$LT$T$GT$3new17hc3c73430fbc6202eE.exit": ; preds = %bb12
  store i32 98, ptr %_4.i, align 4, !dbg !1327
  store ptr %_4.i, ptr %boxed.dbg.spill, align 8, !dbg !1328
  call void @llvm.dbg.declare(metadata ptr %boxed.dbg.spill, metadata !1263, metadata !DIExpression()), !dbg !1329
  %a = call ptr @"_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17h1cef01b4d4c7ffecE"(ptr align 4 %_4.i), !dbg !1330
  store ptr %a, ptr %a.dbg.spill, align 8, !dbg !1330
  call void @llvm.dbg.declare(metadata ptr %a.dbg.spill, metadata !1265, metadata !DIExpression()), !dbg !1331
  ret void, !dbg !1332

panic1:                                           ; preds = %bb13
  call void @_ZN4core9panicking36panic_misaligned_pointer_dereference17h8add9e091ee42c03E(i64 4, i64 %_31, ptr align 8 @alloc_8ab1e04ccca9f6a20d23fa651171ef55) #14, !dbg !1314
  unreachable, !dbg !1314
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

; Function Attrs: cold noreturn nonlazybind uwtable
declare void @_ZN5alloc5alloc18handle_alloc_error17h2f9582cde13fb799E(i64, i64) unnamed_addr #5

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite)
declare void @llvm.assume(i1 noundef) #6

; Function Attrs: nounwind nonlazybind allockind("alloc,uninitialized,aligned") allocsize(0) uwtable
declare noalias ptr @__rust_alloc(i64, i64 allocalign) unnamed_addr #7

; Function Attrs: nounwind nonlazybind allockind("alloc,zeroed,aligned") allocsize(0) uwtable
declare noalias ptr @__rust_alloc_zeroed(i64, i64 allocalign) unnamed_addr #8

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare i1 @llvm.expect.i1(i1, i1) #9

; Function Attrs: cold noinline noreturn nounwind nonlazybind uwtable
declare void @_ZN4core9panicking36panic_misaligned_pointer_dereference17h8add9e091ee42c03E(i64, i64, ptr align 8) unnamed_addr #10

; Function Attrs: nonlazybind uwtable
declare void @_ZN3std2io5stdio6_print17hf964adb1e4cac88cE(ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare void @free_int(ptr) unnamed_addr #1

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #11 {
top:
  %2 = load volatile i8, ptr @__rustc_debug_gdb_scripts_section__, align 1
  %3 = sext i32 %0 to i64
  %4 = call i64 @_ZN3std2rt10lang_start17h79fa27dcb6265a59E(ptr @_ZN11uafmulcargo4main17hd8c32d535cc7c2b9E, i64 %3, ptr %1, i8 0)
  %5 = trunc i64 %4 to i32
  ret i32 %5
}

attributes #0 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { cold noinline noreturn nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #5 = { cold noreturn nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #6 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite) }
attributes #7 = { nounwind nonlazybind allockind("alloc,uninitialized,aligned") allocsize(0) uwtable "alloc-family"="__rust_alloc" "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #8 = { nounwind nonlazybind allockind("alloc,zeroed,aligned") allocsize(0) uwtable "alloc-family"="__rust_alloc" "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #9 = { nocallback nofree nosync nounwind willreturn memory(none) }
attributes #10 = { cold noinline noreturn nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #11 = { nonlazybind "target-cpu"="x86-64" }
attributes #12 = { noreturn }
attributes #13 = { nounwind }
attributes #14 = { noreturn nounwind }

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
!31 = !DIFile(filename: "src/main.rs/@/3vyrtz1wt5gcwzqs", directory: "/tmp/project")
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
!118 = distinct !DISubprogram(name: "__rust_begin_short_backtrace<fn(), ()>", linkageName: "_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h0da30cf7159b7299E", scope: !120, file: !119, line: 131, type: !122, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !128, retainedNodes: !124)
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
!132 = distinct !DISubprogram(name: "black_box<()>", linkageName: "_ZN4core4hint9black_box17h03f0d159606cd5a8E", scope: !134, file: !133, line: 292, type: !135, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !138, retainedNodes: !137)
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
!145 = !{i32 2238772}
!146 = !DILocation(line: 141, column: 2, scope: !118)
!147 = distinct !DISubprogram(name: "lang_start<()>", linkageName: "_ZN3std2rt10lang_start17h79fa27dcb6265a59E", scope: !16, file: !148, line: 159, type: !149, scopeLine: 159, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !138, retainedNodes: !154)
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
!170 = distinct !DISubprogram(name: "{closure#0}<()>", linkageName: "_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h95cd74f0cfc86419E", scope: !15, file: !148, line: 166, type: !171, scopeLine: 166, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !138, retainedNodes: !175)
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
!181 = distinct !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217h9d151a8f1ecaf7f1E", scope: !183, file: !182, line: 1888, type: !194, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !196, retainedNodes: !197)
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
!196 = !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217h9d151a8f1ecaf7f1E", scope: !183, file: !182, line: 1888, type: !194, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!197 = !{!180}
!198 = !DILocation(line: 1888, column: 19, scope: !181, inlinedAt: !199)
!199 = !DILocation(line: 166, column: 92, scope: !170)
!200 = !DILocalVariable(name: "self", scope: !201, file: !202, line: 593, type: !208, align: 8)
!201 = distinct !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217hb6f0af675073526dE", scope: !187, file: !202, line: 593, type: !203, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !206, retainedNodes: !207)
!202 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys/unix/process/process_common.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc99ea2d03ef7296b61bb7763bd7a561")
!203 = !DISubroutineType(types: !204)
!204 = !{!173, !205}
!205 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::sys::unix::process::process_common::ExitCode", baseType: !187, size: 64, align: 64, dwarfAddressSpace: 0)
!206 = !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217hb6f0af675073526dE", scope: !187, file: !202, line: 593, type: !203, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!207 = !{!200}
!208 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::sys::unix::process::process_common::ExitCode", baseType: !187, size: 64, align: 64, dwarfAddressSpace: 0)
!209 = !DILocation(line: 593, column: 19, scope: !201, inlinedAt: !210)
!210 = !DILocation(line: 1889, column: 16, scope: !181, inlinedAt: !199)
!211 = !DILocation(line: 594, column: 9, scope: !201, inlinedAt: !210)
!212 = !DILocation(line: 166, column: 100, scope: !170)
!213 = distinct !DISubprogram(name: "new_v1", linkageName: "_ZN4core3fmt9Arguments6new_v117h65d6ec0316a390d0E", scope: !215, file: !214, line: 307, type: !338, scopeLine: 307, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !340, retainedNodes: !341)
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
!340 = !DISubprogram(name: "new_v1", linkageName: "_ZN4core3fmt9Arguments6new_v117h65d6ec0316a390d0E", scope: !215, file: !214, line: 307, type: !338, scopeLine: 307, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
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
!356 = distinct !DISubprogram(name: "new_const", linkageName: "_ZN4core3fmt9Arguments9new_const17h215cdee4b8f25faeE", scope: !215, file: !214, line: 297, type: !357, scopeLine: 297, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !359, retainedNodes: !360)
!357 = !DISubroutineType(types: !358)
!358 = !{!215, !218}
!359 = !DISubprogram(name: "new_const", linkageName: "_ZN4core3fmt9Arguments9new_const17h215cdee4b8f25faeE", scope: !215, file: !214, line: 297, type: !357, scopeLine: 297, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!360 = !{!355}
!361 = !DILocation(line: 297, column: 28, scope: !356, inlinedAt: !362)
!362 = !DILocation(line: 61, column: 38, scope: !363)
!363 = !DILexicalBlockFile(scope: !213, file: !364, discriminator: 0)
!364 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/panic.rs", directory: "", checksumkind: CSK_MD5, checksum: "0e4b0a839cf76d301cd91e0b8d8296bd")
!365 = !DILocation(line: 301, column: 34, scope: !356, inlinedAt: !362)
!366 = !DILocation(line: 301, column: 9, scope: !356, inlinedAt: !362)
!367 = !DILocation(line: 309, column: 13, scope: !213)
!368 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hf39a11bc475e267cE", scope: !370, file: !369, line: 250, type: !373, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !379, retainedNodes: !376)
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
!383 = distinct !DISubprogram(name: "call_once<fn(), ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17h91106b57b1d36525E", scope: !370, file: !369, line: 250, type: !122, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !387, retainedNodes: !384)
!384 = !{!385, !386}
!385 = !DILocalVariable(arg: 1, scope: !383, file: !369, line: 250, type: !20)
!386 = !DILocalVariable(arg: 2, scope: !383, file: !369, line: 250, type: !7)
!387 = !{!388, !381}
!388 = !DITemplateTypeParameter(name: "Self", type: !20)
!389 = !DILocation(line: 250, column: 5, scope: !383)
!390 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17hc87e4e4ee342a844E", scope: !370, file: !369, line: 250, type: !391, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !379, retainedNodes: !393)
!391 = !DISubroutineType(types: !392)
!392 = !{!173, !14}
!393 = !{!394, !395}
!394 = !DILocalVariable(arg: 1, scope: !390, file: !369, line: 250, type: !14)
!395 = !DILocalVariable(arg: 2, scope: !390, file: !369, line: 250, type: !7)
!396 = !DILocation(line: 250, column: 5, scope: !390)
!397 = distinct !DISubprogram(name: "drop_in_place<std::rt::lang_start::{closure_env#0}<()>>", linkageName: "_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h59a13d263842d071E", scope: !45, file: !398, line: 497, type: !399, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !403, retainedNodes: !401)
!398 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "dfdd5a2e45dc68ca91fd8b633881a6d6")
!399 = !DISubroutineType(types: !400)
!400 = !{null, !375}
!401 = !{!402}
!402 = !DILocalVariable(arg: 1, scope: !397, file: !398, line: 497, type: !375)
!403 = !{!404}
!404 = !DITemplateTypeParameter(name: "T", type: !14)
!405 = !DILocation(line: 497, column: 1, scope: !397)
!406 = distinct !DISubprogram(name: "report", linkageName: "_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17hfa72e1117fb129f6E", scope: !407, file: !182, line: 2252, type: !408, scopeLine: 2252, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !410)
!407 = !DINamespace(name: "{impl#53}", scope: !184)
!408 = !DISubroutineType(types: !409)
!409 = !{!183, !7}
!410 = !{!411, !412}
!411 = !DILocalVariable(name: "self", scope: !406, file: !182, line: 2252, type: !7, align: 1)
!412 = !DILocalVariable(arg: 1, scope: !406, file: !182, line: 2252, type: !7)
!413 = !DILocation(line: 2252, column: 15, scope: !406)
!414 = !DILocation(line: 2254, column: 6, scope: !406)
!415 = distinct !DISubprogram(name: "exchange_malloc", linkageName: "_ZN5alloc5alloc15exchange_malloc17hf03b645f62887a4cE", scope: !417, file: !416, line: 328, type: !419, scopeLine: 328, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !422)
!416 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/alloc.rs", directory: "", checksumkind: CSK_MD5, checksum: "32e6a138584dd961a3642ece9b031484")
!417 = !DINamespace(name: "alloc", scope: !418)
!418 = !DINamespace(name: "alloc", scope: null)
!419 = !DISubroutineType(types: !420)
!420 = !{!421, !9, !9}
!421 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut u8", baseType: !37, size: 64, align: 64, dwarfAddressSpace: 0)
!422 = !{!423, !424, !425, !436}
!423 = !DILocalVariable(name: "size", arg: 1, scope: !415, file: !416, line: 328, type: !9)
!424 = !DILocalVariable(name: "align", arg: 2, scope: !415, file: !416, line: 328, type: !9)
!425 = !DILocalVariable(name: "layout", scope: !426, file: !416, line: 329, type: !427, align: 8)
!426 = distinct !DILexicalBlock(scope: !415, file: !416, line: 329, column: 5)
!427 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Layout", scope: !428, file: !2, size: 128, align: 64, elements: !430, templateParams: !23, identifier: "e572e2d8e4a66b3b4c62801a14a42022")
!428 = !DINamespace(name: "layout", scope: !429)
!429 = !DINamespace(name: "alloc", scope: !36)
!430 = !{!431, !432}
!431 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !427, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!432 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !427, file: !2, baseType: !433, size: 64, align: 64)
!433 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Alignment", scope: !44, file: !2, size: 64, align: 64, elements: !434, templateParams: !23, identifier: "53e7465057f5059f4d4815ecaef0aed4")
!434 = !{!435}
!435 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !433, file: !2, baseType: !43, size: 64, align: 64)
!436 = !DILocalVariable(name: "ptr", scope: !437, file: !416, line: 331, type: !438, align: 8)
!437 = distinct !DILexicalBlock(scope: !426, file: !416, line: 331, column: 9)
!438 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<[u8]>", scope: !439, file: !2, size: 128, align: 64, elements: !440, templateParams: !446, identifier: "ea95251820f559e0bdd42ec243da4f79")
!439 = !DINamespace(name: "non_null", scope: !45)
!440 = !{!441}
!441 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !438, file: !2, baseType: !442, size: 128, align: 64)
!442 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*const [u8]", file: !2, size: 128, align: 64, elements: !443, templateParams: !23, identifier: "a329dffc2f36de2e98a77091932cf429")
!443 = !{!444, !445}
!444 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !442, file: !2, baseType: !225, size: 64, align: 64)
!445 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !442, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!446 = !{!447}
!447 = !DITemplateTypeParameter(name: "T", type: !37)
!448 = !DILocation(line: 240, column: 17, scope: !449, inlinedAt: !475)
!449 = distinct !DISubprogram(name: "allocate", linkageName: "_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$8allocate17hc71d893e16e6e250E", scope: !450, file: !416, line: 240, type: !451, scopeLine: 240, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !472)
!450 = !DINamespace(name: "{impl#1}", scope: !417)
!451 = !DISubroutineType(types: !452)
!452 = !{!453, !470, !427}
!453 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::ptr::non_null::NonNull<[u8]>, core::alloc::AllocError>", scope: !289, file: !2, size: 128, align: 64, elements: !454, templateParams: !23, identifier: "470de7d6de9fbee3663d1e141671a6e")
!454 = !{!455}
!455 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !453, file: !2, size: 128, align: 64, elements: !456, templateParams: !23, identifier: "51aed2fc79160140893dd6b7deb9b642", discriminator: !469)
!456 = !{!457, !465}
!457 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !455, file: !2, baseType: !458, size: 128, align: 64)
!458 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !453, file: !2, size: 128, align: 64, elements: !459, templateParams: !461, identifier: "5f970237e6f55a03c8a6d5e546051fe2")
!459 = !{!460}
!460 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !458, file: !2, baseType: !438, size: 128, align: 64)
!461 = !{!462, !463}
!462 = !DITemplateTypeParameter(name: "T", type: !438)
!463 = !DITemplateTypeParameter(name: "E", type: !464)
!464 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AllocError", scope: !429, file: !2, align: 8, elements: !23, identifier: "4a206373d5ca551dd28e3255f57855ed")
!465 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !455, file: !2, baseType: !466, size: 128, align: 64, extraData: i128 0)
!466 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !453, file: !2, size: 128, align: 64, elements: !467, templateParams: !461, identifier: "1daada0c240980d7c5e9605bf575cfcd")
!467 = !{!468}
!468 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !466, file: !2, baseType: !464, align: 8)
!469 = !DIDerivedType(tag: DW_TAG_member, scope: !453, file: !2, baseType: !46, size: 64, align: 64, flags: DIFlagArtificial)
!470 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::alloc::Global", baseType: !471, size: 64, align: 64, dwarfAddressSpace: 0)
!471 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Global", scope: !417, file: !2, align: 8, elements: !23, identifier: "88df75db01bbb9c13c65e01a4721ecc")
!472 = !{!473, !474}
!473 = !DILocalVariable(name: "self", scope: !449, file: !416, line: 240, type: !470, align: 8)
!474 = !DILocalVariable(name: "layout", arg: 2, scope: !449, file: !416, line: 240, type: !427)
!475 = !DILocation(line: 330, column: 18, scope: !426)
!476 = !DILocation(line: 328, column: 27, scope: !415)
!477 = !DILocalVariable(name: "size", arg: 1, scope: !478, file: !479, line: 118, type: !9)
!478 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17ha9d18bb5aaced6eaE", scope: !427, file: !479, line: 118, type: !480, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !482, retainedNodes: !483)
!479 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/alloc/layout.rs", directory: "", checksumkind: CSK_MD5, checksum: "d613bdab018a93b8c272cd9c9695c075")
!480 = !DISubroutineType(types: !481)
!481 = !{!427, !9, !9}
!482 = !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17ha9d18bb5aaced6eaE", scope: !427, file: !479, line: 118, type: !480, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!483 = !{!477, !484}
!484 = !DILocalVariable(name: "align", arg: 2, scope: !478, file: !479, line: 118, type: !9)
!485 = !DILocation(line: 118, column: 51, scope: !478, inlinedAt: !486)
!486 = !DILocation(line: 329, column: 27, scope: !415)
!487 = !DILocation(line: 328, column: 40, scope: !415)
!488 = !DILocation(line: 118, column: 64, scope: !478, inlinedAt: !486)
!489 = !DILocalVariable(name: "align", arg: 1, scope: !490, file: !491, line: 77, type: !9)
!490 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h86543c96f5b29da3E", scope: !433, file: !491, line: 77, type: !492, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !494, retainedNodes: !495)
!491 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/alignment.rs", directory: "", checksumkind: CSK_MD5, checksum: "09998dabf99f2d06bc79b524351f25b6")
!492 = !DISubroutineType(types: !493)
!493 = !{!433, !9}
!494 = !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h86543c96f5b29da3E", scope: !433, file: !491, line: 77, type: !492, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!495 = !{!489}
!496 = !DILocation(line: 77, column: 39, scope: !490, inlinedAt: !497)
!497 = !DILocation(line: 120, column: 40, scope: !478, inlinedAt: !486)
!498 = !DILocalVariable(name: "align", arg: 1, scope: !499, file: !491, line: 80, type: !9)
!499 = !DILexicalBlockFile(scope: !500, file: !491, discriminator: 0)
!500 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !502, file: !501, line: 2507, type: !504, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !506)
!501 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/intrinsics.rs", directory: "", checksumkind: CSK_MD5, checksum: "7539ce1ad5cc4da50c7ebea7f944cff0")
!502 = !DINamespace(name: "new_unchecked", scope: !503)
!503 = !DINamespace(name: "{impl#0}", scope: !44)
!504 = !DISubroutineType(types: !505)
!505 = !{null, !9}
!506 = !{!498}
!507 = !DILocation(line: 80, column: 13, scope: !499, inlinedAt: !508)
!508 = !DILocation(line: 2519, column: 13, scope: !509, inlinedAt: !497)
!509 = !DILexicalBlockFile(scope: !490, file: !501, discriminator: 0)
!510 = !DILocalVariable(name: "self", arg: 1, scope: !511, file: !512, line: 1267, type: !9)
!511 = !DILexicalBlockFile(scope: !513, file: !512, discriminator: 0)
!512 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "485b7f1260dde1d93a4b675baf0b06e5")
!513 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !515, file: !514, line: 2169, type: !517, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !520)
!514 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/uint_macros.rs", directory: "", checksumkind: CSK_MD5, checksum: "9f9a8c2611080e433b531f707b01187e")
!515 = !DINamespace(name: "{impl#11}", scope: !516)
!516 = !DINamespace(name: "num", scope: !36)
!517 = !DISubroutineType(types: !518)
!518 = !{!519, !9}
!519 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!520 = !{!510}
!521 = !DILocation(line: 1267, column: 5, scope: !511, inlinedAt: !522)
!522 = !DILocation(line: 82, column: 41, scope: !499, inlinedAt: !508)
!523 = !DILocalVariable(name: "self", arg: 1, scope: !524, file: !512, line: 1267, type: !9)
!524 = !DILexicalBlockFile(scope: !525, file: !512, discriminator: 0)
!525 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !515, file: !514, line: 106, type: !526, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !528)
!526 = !DISubroutineType(types: !527)
!527 = !{!249, !9}
!528 = !{!523}
!529 = !DILocation(line: 1267, column: 5, scope: !524, inlinedAt: !530)
!530 = !DILocation(line: 2170, column: 18, scope: !513, inlinedAt: !522)
!531 = !DILocation(line: 329, column: 9, scope: !426)
!532 = !DILocation(line: 240, column: 24, scope: !449, inlinedAt: !475)
!533 = !DILocalVariable(name: "self", arg: 1, scope: !534, file: !535, line: 325, type: !536)
!534 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hac9e7f2a304419d7E", scope: !536, file: !535, line: 325, type: !539, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !446, declaration: !541, retainedNodes: !542)
!535 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/non_null.rs", directory: "", checksumkind: CSK_MD5, checksum: "40b742b4ed978e8adca19e7a6eff23dc")
!536 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<u8>", scope: !439, file: !2, size: 64, align: 64, elements: !537, templateParams: !446, identifier: "90e58bc23055dca9c3925004006e86")
!537 = !{!538}
!538 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !536, file: !2, baseType: !153, size: 64, align: 64)
!539 = !DISubroutineType(types: !540)
!540 = !{!421, !536}
!541 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hac9e7f2a304419d7E", scope: !536, file: !535, line: 325, type: !539, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !446)
!542 = !{!533}
!543 = !DILocation(line: 325, column: 25, scope: !534, inlinedAt: !544)
!544 = !DILocation(line: 582, column: 32, scope: !545, inlinedAt: !551)
!545 = distinct !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$10as_mut_ptr17hf1969b7a4598ef8dE", scope: !438, file: !535, line: 581, type: !546, scopeLine: 581, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !446, declaration: !548, retainedNodes: !549)
!546 = !DISubroutineType(types: !547)
!547 = !{!421, !438}
!548 = !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$10as_mut_ptr17hf1969b7a4598ef8dE", scope: !438, file: !535, line: 581, type: !546, scopeLine: 581, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !446)
!549 = !{!550}
!550 = !DILocalVariable(name: "self", arg: 1, scope: !545, file: !535, line: 581, type: !438)
!551 = !DILocation(line: 331, column: 24, scope: !437)
!552 = !DILocation(line: 120, column: 18, scope: !478, inlinedAt: !486)
!553 = !DILocation(line: 241, column: 9, scope: !449, inlinedAt: !475)
!554 = !{i64 1, i64 -9223372036854775807}
!555 = !DILocation(line: 330, column: 11, scope: !426)
!556 = !DILocation(line: 330, column: 5, scope: !426)
!557 = !DILocation(line: 331, column: 12, scope: !426)
!558 = !DILocation(line: 331, column: 12, scope: !437)
!559 = !DILocation(line: 581, column: 29, scope: !545, inlinedAt: !551)
!560 = !DILocalVariable(name: "self", arg: 1, scope: !561, file: !535, line: 561, type: !438)
!561 = distinct !DISubprogram(name: "as_non_null_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$15as_non_null_ptr17hdbe32a2d9eebd8faE", scope: !438, file: !535, line: 561, type: !562, scopeLine: 561, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !446, declaration: !564, retainedNodes: !565)
!562 = !DISubroutineType(types: !563)
!563 = !{!536, !438}
!564 = !DISubprogram(name: "as_non_null_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$15as_non_null_ptr17hdbe32a2d9eebd8faE", scope: !438, file: !535, line: 561, type: !562, scopeLine: 561, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !446)
!565 = !{!560}
!566 = !DILocation(line: 561, column: 34, scope: !561, inlinedAt: !567)
!567 = !DILocation(line: 582, column: 14, scope: !545, inlinedAt: !551)
!568 = !DILocalVariable(name: "self", arg: 1, scope: !569, file: !535, line: 325, type: !438)
!569 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hd49c77578b2eb9a1E", scope: !438, file: !535, line: 325, type: !570, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !446, declaration: !576, retainedNodes: !577)
!570 = !DISubroutineType(types: !571)
!571 = !{!572, !438}
!572 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*mut [u8]", file: !2, size: 128, align: 64, elements: !573, templateParams: !23, identifier: "bd558e033735f213c244d7572860f8f0")
!573 = !{!574, !575}
!574 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !572, file: !2, baseType: !225, size: 64, align: 64)
!575 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !572, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!576 = !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hd49c77578b2eb9a1E", scope: !438, file: !535, line: 325, type: !570, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !446)
!577 = !{!568}
!578 = !DILocation(line: 325, column: 25, scope: !569, inlinedAt: !579)
!579 = !DILocation(line: 563, column: 46, scope: !561, inlinedAt: !567)
!580 = !DILocation(line: 326, column: 9, scope: !569, inlinedAt: !579)
!581 = !DILocalVariable(name: "self", arg: 1, scope: !582, file: !583, line: 2015, type: !572)
!582 = distinct !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr7mut_ptr41_$LT$impl$u20$$BP$mut$u20$$u5b$T$u5d$$GT$10as_mut_ptr17h4357228d648709caE", scope: !584, file: !583, line: 2015, type: !586, scopeLine: 2015, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !446, retainedNodes: !588)
!583 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mut_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "eda7c59918c57fd8d0dc6c8dafe7fdbe")
!584 = !DINamespace(name: "{impl#1}", scope: !585)
!585 = !DINamespace(name: "mut_ptr", scope: !45)
!586 = !DISubroutineType(types: !587)
!587 = !{!421, !572}
!588 = !{!581}
!589 = !DILocation(line: 2015, column: 29, scope: !582, inlinedAt: !590)
!590 = !DILocation(line: 563, column: 55, scope: !561, inlinedAt: !567)
!591 = !DILocation(line: 2016, column: 9, scope: !582, inlinedAt: !590)
!592 = !DILocalVariable(name: "ptr", arg: 1, scope: !593, file: !535, line: 197, type: !421)
!593 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h31a62e27d0239a68E", scope: !536, file: !535, line: 197, type: !594, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !446, declaration: !596, retainedNodes: !597)
!594 = !DISubroutineType(types: !595)
!595 = !{!536, !421}
!596 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h31a62e27d0239a68E", scope: !536, file: !535, line: 197, type: !594, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !446)
!597 = !{!592}
!598 = !DILocation(line: 197, column: 39, scope: !593, inlinedAt: !599)
!599 = !DILocation(line: 563, column: 18, scope: !561, inlinedAt: !567)
!600 = !DILocalVariable(name: "ptr", arg: 1, scope: !601, file: !535, line: 200, type: !421)
!601 = !DILexicalBlockFile(scope: !602, file: !535, discriminator: 0)
!602 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17hb6c940f2b738dc63E", scope: !603, file: !501, line: 2507, type: !605, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !446, retainedNodes: !607)
!603 = !DINamespace(name: "new_unchecked", scope: !604)
!604 = !DINamespace(name: "{impl#3}", scope: !439)
!605 = !DISubroutineType(types: !606)
!606 = !{null, !421}
!607 = !{!600}
!608 = !DILocation(line: 200, column: 13, scope: !601, inlinedAt: !609)
!609 = !DILocation(line: 2519, column: 13, scope: !610, inlinedAt: !599)
!610 = !DILexicalBlockFile(scope: !593, file: !501, discriminator: 0)
!611 = !DILocalVariable(name: "self", arg: 1, scope: !612, file: !583, line: 34, type: !421)
!612 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h6524155f7a524926E", scope: !613, file: !583, line: 34, type: !614, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !446, retainedNodes: !616)
!613 = !DINamespace(name: "{impl#0}", scope: !585)
!614 = !DISubroutineType(types: !615)
!615 = !{!519, !421}
!616 = !{!611}
!617 = !DILocation(line: 34, column: 26, scope: !612, inlinedAt: !618)
!618 = !DILocation(line: 200, column: 138, scope: !601, inlinedAt: !609)
!619 = !DILocation(line: 201, column: 13, scope: !593, inlinedAt: !599)
!620 = !DILocation(line: 326, column: 9, scope: !534, inlinedAt: !544)
!621 = !DILocation(line: 334, column: 2, scope: !415)
!622 = !DILocation(line: 332, column: 19, scope: !426)
!623 = distinct !DISubprogram(name: "alloc_impl", linkageName: "_ZN5alloc5alloc6Global10alloc_impl17h6dac06370dca59eaE", scope: !471, file: !416, line: 176, type: !624, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !626, retainedNodes: !627)
!624 = !DISubroutineType(types: !625)
!625 = !{!453, !470, !427, !519}
!626 = !DISubprogram(name: "alloc_impl", linkageName: "_ZN5alloc5alloc6Global10alloc_impl17h6dac06370dca59eaE", scope: !471, file: !416, line: 176, type: !624, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!627 = !{!628, !629, !630, !631, !633, !635, !637, !657}
!628 = !DILocalVariable(name: "self", arg: 1, scope: !623, file: !416, line: 176, type: !470)
!629 = !DILocalVariable(name: "layout", arg: 2, scope: !623, file: !416, line: 176, type: !427)
!630 = !DILocalVariable(name: "zeroed", arg: 3, scope: !623, file: !416, line: 176, type: !519)
!631 = !DILocalVariable(name: "size", scope: !632, file: !416, line: 180, type: !9, align: 8)
!632 = distinct !DILexicalBlock(scope: !623, file: !416, line: 180, column: 13)
!633 = !DILocalVariable(name: "raw_ptr", scope: !634, file: !416, line: 181, type: !421, align: 8)
!634 = distinct !DILexicalBlock(scope: !632, file: !416, line: 181, column: 17)
!635 = !DILocalVariable(name: "ptr", scope: !636, file: !416, line: 182, type: !536, align: 8)
!636 = distinct !DILexicalBlock(scope: !634, file: !416, line: 182, column: 17)
!637 = !DILocalVariable(name: "residual", scope: !638, file: !416, line: 182, type: !639, align: 1)
!638 = distinct !DILexicalBlock(scope: !634, file: !416, line: 182, column: 66)
!639 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::convert::Infallible, core::alloc::AllocError>", scope: !289, file: !2, align: 8, elements: !640, templateParams: !23, identifier: "6483f73126044c05cc97441547ea288c")
!640 = !{!641}
!641 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !639, file: !2, align: 8, elements: !642, templateParams: !23, identifier: "eb2dad56da4c22ca433e9470ac3e399")
!642 = !{!643, !653}
!643 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !641, file: !2, baseType: !644, align: 8)
!644 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !639, file: !2, align: 8, elements: !645, templateParams: !651, identifier: "8aa4f10c78b59ee8dd356b443ef0272e")
!645 = !{!646}
!646 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !644, file: !2, baseType: !647, align: 8)
!647 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Infallible", scope: !648, file: !2, align: 8, elements: !649, templateParams: !23, identifier: "4b5e73032079eca1a92db1fdb16a024")
!648 = !DINamespace(name: "convert", scope: !36)
!649 = !{!650}
!650 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !647, file: !2, align: 8, elements: !23, identifier: "61f793cc911023eb491abdce4f35d471")
!651 = !{!652, !463}
!652 = !DITemplateTypeParameter(name: "T", type: !647)
!653 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !641, file: !2, baseType: !654, align: 8)
!654 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !639, file: !2, align: 8, elements: !655, templateParams: !651, identifier: "2d78e01b790a412d9e5db3ec421de039")
!655 = !{!656}
!656 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !654, file: !2, baseType: !464, align: 8)
!657 = !DILocalVariable(name: "val", scope: !658, file: !416, line: 182, type: !536, align: 8)
!658 = distinct !DILexicalBlock(scope: !634, file: !416, line: 182, column: 27)
!659 = !DILocation(line: 182, column: 66, scope: !638)
!660 = !DILocation(line: 517, column: 57, scope: !661, inlinedAt: !668)
!661 = distinct !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17ha23f97b36b4c4c77E", scope: !438, file: !535, line: 517, type: !662, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !446, declaration: !664, retainedNodes: !665)
!662 = !DISubroutineType(types: !663)
!663 = !{!438, !536, !9}
!664 = !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17ha23f97b36b4c4c77E", scope: !438, file: !535, line: 517, type: !662, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !446)
!665 = !{!666, !667}
!666 = !DILocalVariable(name: "data", arg: 1, scope: !661, file: !535, line: 517, type: !536)
!667 = !DILocalVariable(name: "len", scope: !661, file: !535, line: 517, type: !9, align: 8)
!668 = !DILocation(line: 178, column: 21, scope: !623)
!669 = !DILocation(line: 773, column: 56, scope: !670, inlinedAt: !676)
!670 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17h312e32f779f9b54eE", scope: !45, file: !398, line: 773, type: !671, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !446, retainedNodes: !673)
!671 = !DISubroutineType(types: !672)
!672 = !{!572, !421, !9}
!673 = !{!674, !675}
!674 = !DILocalVariable(name: "data", arg: 1, scope: !670, file: !398, line: 773, type: !421)
!675 = !DILocalVariable(name: "len", scope: !670, file: !398, line: 773, type: !9, align: 8)
!676 = !DILocation(line: 519, column: 38, scope: !661, inlinedAt: !668)
!677 = !DILocation(line: 130, column: 5, scope: !678, inlinedAt: !687)
!678 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17h8a2da992c3b71981E", scope: !680, file: !679, line: 128, type: !681, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !446, retainedNodes: !684)
!679 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/metadata.rs", directory: "", checksumkind: CSK_MD5, checksum: "02a0aa93591cf45ea40bc18b5bf8fc0d")
!680 = !DINamespace(name: "metadata", scope: !45)
!681 = !DISubroutineType(types: !682)
!682 = !{!572, !683, !9}
!683 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut ()", baseType: !7, size: 64, align: 64, dwarfAddressSpace: 0)
!684 = !{!685, !686}
!685 = !DILocalVariable(name: "data_address", arg: 1, scope: !678, file: !679, line: 129, type: !683)
!686 = !DILocalVariable(name: "metadata", scope: !678, file: !679, line: 130, type: !9, align: 8)
!687 = !DILocation(line: 774, column: 5, scope: !670, inlinedAt: !676)
!688 = !DILocation(line: 1536, column: 32, scope: !689, inlinedAt: !694)
!689 = distinct !DISubprogram(name: "read_volatile<u8>", linkageName: "_ZN4core3ptr13read_volatile17h7551a33ce10cc7cdE", scope: !45, file: !398, line: 1536, type: !690, scopeLine: 1536, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !446, retainedNodes: !692)
!690 = !DISubroutineType(types: !691)
!691 = !{!37, !153}
!692 = !{!693}
!693 = !DILocalVariable(name: "src", scope: !689, file: !398, line: 1536, type: !153, align: 8)
!694 = !DILocation(line: 96, column: 9, scope: !695, inlinedAt: !700)
!695 = distinct !DISubprogram(name: "alloc", linkageName: "_ZN5alloc5alloc5alloc17h409ddeb69d686fe4E", scope: !417, file: !416, line: 92, type: !696, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !698)
!696 = !DISubroutineType(types: !697)
!697 = !{!421, !427}
!698 = !{!699}
!699 = !DILocalVariable(name: "layout", scope: !695, file: !416, line: 92, type: !427, align: 8)
!700 = !DILocation(line: 181, column: 73, scope: !632)
!701 = !DILocalVariable(name: "err", scope: !702, file: !703, line: 1207, type: !464, align: 1)
!702 = distinct !DISubprogram(name: "ok_or<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN4core6option15Option$LT$T$GT$5ok_or17h7c399a4403e8bdfaE", scope: !704, file: !703, line: 1207, type: !717, scopeLine: 1207, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !727, declaration: !733, retainedNodes: !734)
!703 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/option.rs", directory: "", checksumkind: CSK_MD5, checksum: "e360d39c1fcd7b986ad585271cd47867")
!704 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<core::ptr::non_null::NonNull<u8>>", scope: !230, file: !2, size: 64, align: 64, elements: !705, templateParams: !23, identifier: "efa0cccd4852b06257c336f5346600bf")
!705 = !{!706}
!706 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !704, file: !2, size: 64, align: 64, elements: !707, templateParams: !23, identifier: "254745ba4b2e3a70cd1666d9d81e3510", discriminator: !716)
!707 = !{!708, !712}
!708 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !706, file: !2, baseType: !709, size: 64, align: 64, extraData: i128 0)
!709 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !704, file: !2, size: 64, align: 64, elements: !23, templateParams: !710, identifier: "153bcace1956b6211e8959704a624e41")
!710 = !{!711}
!711 = !DITemplateTypeParameter(name: "T", type: !536)
!712 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !706, file: !2, baseType: !713, size: 64, align: 64)
!713 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !704, file: !2, size: 64, align: 64, elements: !714, templateParams: !710, identifier: "7dd11dd161ed51293720a52a1a2243b")
!714 = !{!715}
!715 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !713, file: !2, baseType: !536, size: 64, align: 64)
!716 = !DIDerivedType(tag: DW_TAG_member, scope: !704, file: !2, baseType: !46, size: 64, align: 64, flags: DIFlagArtificial)
!717 = !DISubroutineType(types: !718)
!718 = !{!719, !704, !464}
!719 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", scope: !289, file: !2, size: 64, align: 64, elements: !720, templateParams: !23, identifier: "ae4735918fc9bc935c2013fc5a42782a")
!720 = !{!721}
!721 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !719, file: !2, size: 64, align: 64, elements: !722, templateParams: !23, identifier: "cb2abf5162d6c3c2a2199a679e57ef44", discriminator: !732)
!722 = !{!723, !728}
!723 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !721, file: !2, baseType: !724, size: 64, align: 64)
!724 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !719, file: !2, size: 64, align: 64, elements: !725, templateParams: !727, identifier: "16688262f6865a0167ebcfdabcbea8f8")
!725 = !{!726}
!726 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !724, file: !2, baseType: !536, size: 64, align: 64)
!727 = !{!711, !463}
!728 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !721, file: !2, baseType: !729, size: 64, align: 64, extraData: i128 0)
!729 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !719, file: !2, size: 64, align: 64, elements: !730, templateParams: !727, identifier: "8b0c006a701159c6ebc86ff402d6fa3b")
!730 = !{!731}
!731 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !729, file: !2, baseType: !464, align: 8)
!732 = !DIDerivedType(tag: DW_TAG_member, scope: !719, file: !2, baseType: !46, size: 64, align: 64, flags: DIFlagArtificial)
!733 = !DISubprogram(name: "ok_or<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN4core6option15Option$LT$T$GT$5ok_or17h7c399a4403e8bdfaE", scope: !704, file: !703, line: 1207, type: !717, scopeLine: 1207, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !727)
!734 = !{!735, !701, !736}
!735 = !DILocalVariable(name: "self", arg: 1, scope: !702, file: !703, line: 1207, type: !704)
!736 = !DILocalVariable(name: "v", scope: !737, file: !703, line: 1209, type: !536, align: 8)
!737 = distinct !DILexicalBlock(scope: !702, file: !703, line: 1209, column: 13)
!738 = !DILocation(line: 1207, column: 27, scope: !702, inlinedAt: !739)
!739 = !DILocation(line: 182, column: 49, scope: !634)
!740 = !DILocalVariable(name: "e", scope: !741, file: !742, line: 1950, type: !464, align: 1)
!741 = distinct !DILexicalBlock(scope: !743, file: !742, line: 1950, column: 13)
!742 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/result.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc5a60bd854808f064598d4193434956")
!743 = distinct !DISubprogram(name: "branch<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN79_$LT$core..result..Result$LT$T$C$E$GT$$u20$as$u20$core..ops..try_trait..Try$GT$6branch17h570d988f3d6bd765E", scope: !744, file: !742, line: 1947, type: !745, scopeLine: 1947, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !727, retainedNodes: !764)
!744 = !DINamespace(name: "{impl#26}", scope: !289)
!745 = !DISubroutineType(types: !746)
!746 = !{!747, !719}
!747 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ControlFlow<core::result::Result<core::convert::Infallible, core::alloc::AllocError>, core::ptr::non_null::NonNull<u8>>", scope: !748, file: !2, size: 64, align: 64, elements: !749, templateParams: !23, identifier: "2b1bc1f25ca4f7899b86e2e7039c4df9")
!748 = !DINamespace(name: "control_flow", scope: !372)
!749 = !{!750}
!750 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !747, file: !2, size: 64, align: 64, elements: !751, templateParams: !23, identifier: "fd1316eb2883f5ae608cf6f1ac568676", discriminator: !763)
!751 = !{!752, !759}
!752 = !DIDerivedType(tag: DW_TAG_member, name: "Continue", scope: !750, file: !2, baseType: !753, size: 64, align: 64)
!753 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Continue", scope: !747, file: !2, size: 64, align: 64, elements: !754, templateParams: !756, identifier: "e7ebe7feacb8f42da794555eb78a7240")
!754 = !{!755}
!755 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !753, file: !2, baseType: !536, size: 64, align: 64)
!756 = !{!757, !758}
!757 = !DITemplateTypeParameter(name: "B", type: !639)
!758 = !DITemplateTypeParameter(name: "C", type: !536)
!759 = !DIDerivedType(tag: DW_TAG_member, name: "Break", scope: !750, file: !2, baseType: !760, size: 64, align: 64, extraData: i128 0)
!760 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Break", scope: !747, file: !2, size: 64, align: 64, elements: !761, templateParams: !756, identifier: "99f79ef63e652b8dfab744ac31b0a50d")
!761 = !{!762}
!762 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !760, file: !2, baseType: !639, align: 8)
!763 = !DIDerivedType(tag: DW_TAG_member, scope: !747, file: !2, baseType: !46, size: 64, align: 64, flags: DIFlagArtificial)
!764 = !{!765, !766, !740}
!765 = !DILocalVariable(name: "self", arg: 1, scope: !743, file: !742, line: 1947, type: !719)
!766 = !DILocalVariable(name: "v", scope: !767, file: !742, line: 1949, type: !536, align: 8)
!767 = distinct !DILexicalBlock(scope: !743, file: !742, line: 1949, column: 13)
!768 = !DILocation(line: 1950, column: 17, scope: !741, inlinedAt: !769)
!769 = !DILocation(line: 182, column: 27, scope: !634)
!770 = !DILocalVariable(name: "residual", scope: !771, file: !742, line: 1959, type: !639, align: 1)
!771 = distinct !DISubprogram(name: "from_residual<core::ptr::non_null::NonNull<[u8]>, core::alloc::AllocError, core::alloc::AllocError>", linkageName: "_ZN153_$LT$core..result..Result$LT$T$C$F$GT$$u20$as$u20$core..ops..try_trait..FromResidual$LT$core..result..Result$LT$core..convert..Infallible$C$E$GT$$GT$$GT$13from_residual17h2284205fca8eecd3E", scope: !772, file: !742, line: 1959, type: !773, scopeLine: 1959, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !786, retainedNodes: !783)
!772 = !DINamespace(name: "{impl#27}", scope: !289)
!773 = !DISubroutineType(types: !774)
!774 = !{!453, !639, !775}
!775 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::panic::location::Location", baseType: !776, size: 64, align: 64, dwarfAddressSpace: 0)
!776 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Location", scope: !777, file: !2, size: 192, align: 64, elements: !779, templateParams: !23, identifier: "f862a06a515bcb95b0a2474a4028877b")
!777 = !DINamespace(name: "location", scope: !778)
!778 = !DINamespace(name: "panic", scope: !36)
!779 = !{!780, !781, !782}
!780 = !DIDerivedType(tag: DW_TAG_member, name: "file", scope: !776, file: !2, baseType: !222, size: 128, align: 64)
!781 = !DIDerivedType(tag: DW_TAG_member, name: "line", scope: !776, file: !2, baseType: !249, size: 32, align: 32, offset: 128)
!782 = !DIDerivedType(tag: DW_TAG_member, name: "col", scope: !776, file: !2, baseType: !249, size: 32, align: 32, offset: 160)
!783 = !{!770, !784}
!784 = !DILocalVariable(name: "e", scope: !785, file: !742, line: 1961, type: !464, align: 1)
!785 = distinct !DILexicalBlock(scope: !771, file: !742, line: 1961, column: 13)
!786 = !{!462, !463, !787}
!787 = !DITemplateTypeParameter(name: "F", type: !464)
!788 = !DILocation(line: 1959, column: 22, scope: !771, inlinedAt: !789)
!789 = !DILocation(line: 182, column: 27, scope: !638)
!790 = !DILocation(line: 1961, column: 17, scope: !785, inlinedAt: !789)
!791 = !DILocalVariable(name: "t", scope: !792, file: !793, line: 725, type: !464, align: 1)
!792 = distinct !DISubprogram(name: "from<core::alloc::AllocError>", linkageName: "_ZN50_$LT$T$u20$as$u20$core..convert..From$LT$T$GT$$GT$4from17h1f75698da1c528c6E", scope: !794, file: !793, line: 725, type: !795, scopeLine: 725, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !798, retainedNodes: !797)
!793 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/convert/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "531608a51cd1b9b3916a83566b62987f")
!794 = !DINamespace(name: "{impl#4}", scope: !648)
!795 = !DISubroutineType(types: !796)
!796 = !{null, !464}
!797 = !{!791}
!798 = !{!799}
!799 = !DITemplateTypeParameter(name: "T", type: !464)
!800 = !DILocation(line: 725, column: 13, scope: !792, inlinedAt: !801)
!801 = !DILocation(line: 1961, column: 27, scope: !785, inlinedAt: !789)
!802 = !DILocation(line: 176, column: 19, scope: !623)
!803 = !DILocation(line: 176, column: 26, scope: !623)
!804 = !DILocalVariable(name: "self", arg: 1, scope: !805, file: !479, line: 128, type: !811)
!805 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hecd392f3873f5fe2E", scope: !427, file: !479, line: 128, type: !806, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !809, retainedNodes: !810)
!806 = !DISubroutineType(types: !807)
!807 = !{!9, !808}
!808 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::alloc::layout::Layout", baseType: !427, size: 64, align: 64, dwarfAddressSpace: 0)
!809 = !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hecd392f3873f5fe2E", scope: !427, file: !479, line: 128, type: !806, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!810 = !{!804}
!811 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::alloc::layout::Layout", baseType: !427, size: 64, align: 64, dwarfAddressSpace: 0)
!812 = !DILocation(line: 128, column: 23, scope: !805, inlinedAt: !813)
!813 = !DILocation(line: 177, column: 22, scope: !623)
!814 = !DILocalVariable(name: "self", arg: 1, scope: !815, file: !479, line: 214, type: !811)
!815 = distinct !DISubprogram(name: "dangling", linkageName: "_ZN4core5alloc6layout6Layout8dangling17h942f37c6b12b35dcE", scope: !427, file: !479, line: 214, type: !816, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !818, retainedNodes: !819)
!816 = !DISubroutineType(types: !817)
!817 = !{!536, !808}
!818 = !DISubprogram(name: "dangling", linkageName: "_ZN4core5alloc6layout6Layout8dangling17h942f37c6b12b35dcE", scope: !427, file: !479, line: 214, type: !816, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!819 = !{!814}
!820 = !DILocation(line: 214, column: 27, scope: !815, inlinedAt: !821)
!821 = !DILocation(line: 178, column: 58, scope: !623)
!822 = !DILocalVariable(name: "self", arg: 1, scope: !823, file: !479, line: 139, type: !811)
!823 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h21255a738a3dfde9E", scope: !427, file: !479, line: 139, type: !806, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !824, retainedNodes: !825)
!824 = !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h21255a738a3dfde9E", scope: !427, file: !479, line: 139, type: !806, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!825 = !{!822}
!826 = !DILocation(line: 139, column: 24, scope: !823, inlinedAt: !827)
!827 = !DILocation(line: 216, column: 76, scope: !815, inlinedAt: !821)
!828 = !DILocation(line: 176, column: 42, scope: !623)
!829 = !DILocation(line: 517, column: 39, scope: !661, inlinedAt: !668)
!830 = !DILocalVariable(name: "self", arg: 1, scope: !831, file: !535, line: 325, type: !536)
!831 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hac9e7f2a304419d7E", scope: !536, file: !535, line: 325, type: !539, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !446, declaration: !541, retainedNodes: !832)
!832 = !{!830}
!833 = !DILocation(line: 325, column: 25, scope: !831, inlinedAt: !834)
!834 = !DILocation(line: 519, column: 75, scope: !661, inlinedAt: !668)
!835 = !DILocation(line: 181, column: 21, scope: !634)
!836 = !DILocation(line: 1947, column: 15, scope: !743, inlinedAt: !769)
!837 = !DILocation(line: 1207, column: 21, scope: !702, inlinedAt: !739)
!838 = !DILocation(line: 129, column: 9, scope: !805, inlinedAt: !813)
!839 = !DILocation(line: 180, column: 13, scope: !632)
!840 = !DILocalVariable(name: "len", arg: 2, scope: !841, file: !535, line: 517, type: !9)
!841 = distinct !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17ha23f97b36b4c4c77E", scope: !438, file: !535, line: 517, type: !662, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !446, declaration: !664, retainedNodes: !842)
!842 = !{!843, !840}
!843 = !DILocalVariable(name: "data", arg: 1, scope: !841, file: !535, line: 517, type: !536)
!844 = !DILocation(line: 517, column: 57, scope: !841, inlinedAt: !845)
!845 = !DILocation(line: 183, column: 20, scope: !636)
!846 = !DILocalVariable(name: "len", arg: 2, scope: !847, file: !398, line: 773, type: !9)
!847 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17h312e32f779f9b54eE", scope: !45, file: !398, line: 773, type: !671, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !446, retainedNodes: !848)
!848 = !{!849, !846}
!849 = !DILocalVariable(name: "data", arg: 1, scope: !847, file: !398, line: 773, type: !421)
!850 = !DILocation(line: 773, column: 56, scope: !847, inlinedAt: !851)
!851 = !DILocation(line: 519, column: 38, scope: !841, inlinedAt: !845)
!852 = !DILocalVariable(name: "metadata", arg: 2, scope: !853, file: !679, line: 130, type: !9)
!853 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17h8a2da992c3b71981E", scope: !680, file: !679, line: 128, type: !681, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !446, retainedNodes: !854)
!854 = !{!855, !852}
!855 = !DILocalVariable(name: "data_address", arg: 1, scope: !853, file: !679, line: 129, type: !683)
!856 = !DILocation(line: 130, column: 5, scope: !853, inlinedAt: !857)
!857 = !DILocation(line: 774, column: 5, scope: !847, inlinedAt: !851)
!858 = !DILocation(line: 177, column: 9, scope: !623)
!859 = !DILocation(line: 140, column: 9, scope: !823, inlinedAt: !827)
!860 = !DILocalVariable(name: "self", arg: 1, scope: !861, file: !491, line: 95, type: !433)
!861 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17hcc0d5a75ded51c28E", scope: !433, file: !491, line: 95, type: !862, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !864, retainedNodes: !865)
!862 = !DISubroutineType(types: !863)
!863 = !{!9, !433}
!864 = !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17hcc0d5a75ded51c28E", scope: !433, file: !491, line: 95, type: !862, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!865 = !{!860}
!866 = !DILocation(line: 95, column: 27, scope: !861, inlinedAt: !867)
!867 = !DILocation(line: 140, column: 20, scope: !823, inlinedAt: !827)
!868 = !DILocation(line: 96, column: 9, scope: !861, inlinedAt: !867)
!869 = !DILocalVariable(name: "addr", arg: 1, scope: !870, file: !398, line: 600, type: !9)
!870 = distinct !DISubprogram(name: "invalid_mut<u8>", linkageName: "_ZN4core3ptr11invalid_mut17hbc3f021c90cba25fE", scope: !45, file: !398, line: 600, type: !871, scopeLine: 600, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !446, retainedNodes: !873)
!871 = !DISubroutineType(types: !872)
!872 = !{!421, !9}
!873 = !{!869}
!874 = !DILocation(line: 600, column: 29, scope: !870, inlinedAt: !875)
!875 = !DILocation(line: 216, column: 41, scope: !815, inlinedAt: !821)
!876 = !DILocation(line: 606, column: 14, scope: !870, inlinedAt: !875)
!877 = !DILocalVariable(name: "ptr", arg: 1, scope: !878, file: !535, line: 197, type: !421)
!878 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h31a62e27d0239a68E", scope: !536, file: !535, line: 197, type: !594, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !446, declaration: !596, retainedNodes: !879)
!879 = !{!877}
!880 = !DILocation(line: 197, column: 39, scope: !878, inlinedAt: !881)
!881 = !DILocation(line: 216, column: 18, scope: !815, inlinedAt: !821)
!882 = !DILocalVariable(name: "ptr", arg: 1, scope: !883, file: !535, line: 200, type: !421)
!883 = !DILexicalBlockFile(scope: !884, file: !535, discriminator: 0)
!884 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17hb6c940f2b738dc63E", scope: !603, file: !501, line: 2507, type: !605, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !446, retainedNodes: !885)
!885 = !{!882}
!886 = !DILocation(line: 200, column: 13, scope: !883, inlinedAt: !887)
!887 = !DILocation(line: 2519, column: 13, scope: !888, inlinedAt: !881)
!888 = !DILexicalBlockFile(scope: !878, file: !501, discriminator: 0)
!889 = !DILocalVariable(name: "self", arg: 1, scope: !890, file: !583, line: 34, type: !421)
!890 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h6524155f7a524926E", scope: !613, file: !583, line: 34, type: !614, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !446, retainedNodes: !891)
!891 = !{!889}
!892 = !DILocation(line: 34, column: 26, scope: !890, inlinedAt: !893)
!893 = !DILocation(line: 200, column: 138, scope: !883, inlinedAt: !887)
!894 = !DILocation(line: 201, column: 13, scope: !878, inlinedAt: !881)
!895 = !DILocation(line: 326, column: 9, scope: !831, inlinedAt: !834)
!896 = !DILocation(line: 773, column: 42, scope: !670, inlinedAt: !676)
!897 = !DILocalVariable(name: "self", arg: 1, scope: !898, file: !583, line: 58, type: !421)
!898 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h266a80ebc42f7986E", scope: !613, file: !583, line: 58, type: !899, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !902, retainedNodes: !901)
!899 = !DISubroutineType(types: !900)
!900 = !{!683, !421}
!901 = !{!897}
!902 = !{!447, !903}
!903 = !DITemplateTypeParameter(name: "U", type: !7)
!904 = !DILocation(line: 58, column: 26, scope: !898, inlinedAt: !905)
!905 = !DILocation(line: 774, column: 29, scope: !670, inlinedAt: !676)
!906 = !DILocation(line: 59, column: 9, scope: !898, inlinedAt: !905)
!907 = !DILocation(line: 129, column: 5, scope: !678, inlinedAt: !687)
!908 = !DILocation(line: 135, column: 36, scope: !678, inlinedAt: !687)
!909 = !DILocation(line: 135, column: 14, scope: !678, inlinedAt: !687)
!910 = !DILocalVariable(name: "ptr", arg: 1, scope: !911, file: !535, line: 197, type: !572)
!911 = distinct !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hd07fa1b554b55403E", scope: !438, file: !535, line: 197, type: !912, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !446, declaration: !914, retainedNodes: !915)
!912 = !DISubroutineType(types: !913)
!913 = !{!438, !572}
!914 = !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hd07fa1b554b55403E", scope: !438, file: !535, line: 197, type: !912, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !446)
!915 = !{!910}
!916 = !DILocation(line: 197, column: 39, scope: !911, inlinedAt: !917)
!917 = !DILocation(line: 519, column: 18, scope: !661, inlinedAt: !668)
!918 = !DILocalVariable(name: "ptr", arg: 1, scope: !919, file: !535, line: 200, type: !572)
!919 = !DILexicalBlockFile(scope: !920, file: !535, discriminator: 0)
!920 = distinct !DISubprogram(name: "runtime<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h2fc65eaea9df00f9E", scope: !603, file: !501, line: 2507, type: !921, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !446, retainedNodes: !923)
!921 = !DISubroutineType(types: !922)
!922 = !{null, !572}
!923 = !{!918}
!924 = !DILocation(line: 200, column: 13, scope: !919, inlinedAt: !925)
!925 = !DILocation(line: 2519, column: 13, scope: !926, inlinedAt: !917)
!926 = !DILexicalBlockFile(scope: !911, file: !501, discriminator: 0)
!927 = !DILocalVariable(name: "self", arg: 1, scope: !928, file: !583, line: 34, type: !572)
!928 = distinct !DISubprogram(name: "is_null<[u8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hc988c02fe4babf73E", scope: !613, file: !583, line: 34, type: !929, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !446, retainedNodes: !931)
!929 = !DISubroutineType(types: !930)
!930 = !{!519, !572}
!931 = !{!927}
!932 = !DILocation(line: 34, column: 26, scope: !928, inlinedAt: !933)
!933 = !DILocation(line: 200, column: 138, scope: !919, inlinedAt: !925)
!934 = !DILocation(line: 201, column: 13, scope: !911, inlinedAt: !917)
!935 = !DILocation(line: 178, column: 18, scope: !623)
!936 = !DILocation(line: 178, column: 72, scope: !623)
!937 = !DILocation(line: 181, column: 34, scope: !632)
!938 = !DILocation(line: 186, column: 6, scope: !623)
!939 = !DILocation(line: 181, column: 79, scope: !632)
!940 = !DILocation(line: 92, column: 21, scope: !695, inlinedAt: !700)
!941 = !DILocalVariable(name: "self", scope: !942, file: !479, line: 128, type: !811, align: 8)
!942 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hecd392f3873f5fe2E", scope: !427, file: !479, line: 128, type: !806, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !809, retainedNodes: !943)
!943 = !{!941}
!944 = !DILocation(line: 128, column: 23, scope: !942, inlinedAt: !945)
!945 = !DILocation(line: 98, column: 29, scope: !695, inlinedAt: !700)
!946 = !DILocalVariable(name: "self", scope: !947, file: !479, line: 139, type: !811, align: 8)
!947 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h21255a738a3dfde9E", scope: !427, file: !479, line: 139, type: !806, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !824, retainedNodes: !948)
!948 = !{!946}
!949 = !DILocation(line: 139, column: 24, scope: !947, inlinedAt: !950)
!950 = !DILocation(line: 98, column: 44, scope: !695, inlinedAt: !700)
!951 = !DILocalVariable(name: "self", arg: 1, scope: !952, file: !491, line: 95, type: !433)
!952 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17hcc0d5a75ded51c28E", scope: !433, file: !491, line: 95, type: !862, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !864, retainedNodes: !953)
!953 = !{!951}
!954 = !DILocation(line: 95, column: 27, scope: !952, inlinedAt: !955)
!955 = !DILocation(line: 140, column: 20, scope: !947, inlinedAt: !950)
!956 = !DILocation(line: 1543, column: 9, scope: !689, inlinedAt: !694)
!957 = !DILocation(line: 96, column: 9, scope: !952, inlinedAt: !955)
!958 = !DILocation(line: 98, column: 9, scope: !695, inlinedAt: !700)
!959 = !DILocation(line: 181, column: 31, scope: !632)
!960 = !DILocation(line: 181, column: 56, scope: !632)
!961 = !DILocalVariable(name: "layout", scope: !962, file: !416, line: 169, type: !427, align: 8)
!962 = distinct !DISubprogram(name: "alloc_zeroed", linkageName: "_ZN5alloc5alloc12alloc_zeroed17h714a7ce275006819E", scope: !417, file: !416, line: 169, type: !696, scopeLine: 169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !963)
!963 = !{!961}
!964 = !DILocation(line: 169, column: 28, scope: !962, inlinedAt: !965)
!965 = !DILocation(line: 181, column: 43, scope: !632)
!966 = !DILocalVariable(name: "self", scope: !967, file: !479, line: 128, type: !811, align: 8)
!967 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hecd392f3873f5fe2E", scope: !427, file: !479, line: 128, type: !806, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !809, retainedNodes: !968)
!968 = !{!966}
!969 = !DILocation(line: 128, column: 23, scope: !967, inlinedAt: !970)
!970 = !DILocation(line: 170, column: 41, scope: !962, inlinedAt: !965)
!971 = !DILocalVariable(name: "self", scope: !972, file: !479, line: 139, type: !811, align: 8)
!972 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h21255a738a3dfde9E", scope: !427, file: !479, line: 139, type: !806, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !824, retainedNodes: !973)
!973 = !{!971}
!974 = !DILocation(line: 139, column: 24, scope: !972, inlinedAt: !975)
!975 = !DILocation(line: 170, column: 56, scope: !962, inlinedAt: !965)
!976 = !DILocalVariable(name: "self", arg: 1, scope: !977, file: !491, line: 95, type: !433)
!977 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17hcc0d5a75ded51c28E", scope: !433, file: !491, line: 95, type: !862, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !864, retainedNodes: !978)
!978 = !{!976}
!979 = !DILocation(line: 95, column: 27, scope: !977, inlinedAt: !980)
!980 = !DILocation(line: 140, column: 20, scope: !972, inlinedAt: !975)
!981 = !DILocation(line: 96, column: 9, scope: !977, inlinedAt: !980)
!982 = !DILocation(line: 170, column: 14, scope: !962, inlinedAt: !965)
!983 = !DILocation(line: 182, column: 40, scope: !634)
!984 = !DILocalVariable(name: "ptr", arg: 1, scope: !985, file: !535, line: 222, type: !421)
!985 = distinct !DISubprogram(name: "new<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$3new17hf771f70f4988db0dE", scope: !536, file: !535, line: 222, type: !986, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !446, declaration: !988, retainedNodes: !989)
!986 = !DISubroutineType(types: !987)
!987 = !{!704, !421}
!988 = !DISubprogram(name: "new<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$3new17hf771f70f4988db0dE", scope: !536, file: !535, line: 222, type: !986, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !446)
!989 = !{!984}
!990 = !DILocation(line: 222, column: 22, scope: !985, inlinedAt: !769)
!991 = !DILocalVariable(name: "self", arg: 1, scope: !992, file: !583, line: 34, type: !421)
!992 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h6524155f7a524926E", scope: !613, file: !583, line: 34, type: !614, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !446, retainedNodes: !993)
!993 = !{!991}
!994 = !DILocation(line: 34, column: 26, scope: !992, inlinedAt: !995)
!995 = !DILocation(line: 223, column: 17, scope: !985, inlinedAt: !769)
!996 = !DILocalVariable(name: "ptr", arg: 1, scope: !997, file: !583, line: 36, type: !421)
!997 = distinct !DISubprogram(name: "runtime_impl", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null12runtime_impl17h2e434a0a03e13aceE", scope: !998, file: !583, line: 36, type: !614, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !999)
!998 = !DINamespace(name: "is_null", scope: !613)
!999 = !{!996}
!1000 = !DILocation(line: 36, column: 25, scope: !997, inlinedAt: !1001)
!1001 = !DILocation(line: 51, column: 18, scope: !992, inlinedAt: !995)
!1002 = !DILocalVariable(name: "self", arg: 1, scope: !1003, file: !583, line: 210, type: !421)
!1003 = distinct !DISubprogram(name: "addr<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4addr17hcbc6eaa5d16d6355E", scope: !613, file: !583, line: 210, type: !1004, scopeLine: 210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !446, retainedNodes: !1006)
!1004 = !DISubroutineType(types: !1005)
!1005 = !{!9, !421}
!1006 = !{!1002}
!1007 = !DILocation(line: 210, column: 17, scope: !1003, inlinedAt: !1008)
!1008 = !DILocation(line: 37, column: 17, scope: !997, inlinedAt: !1001)
!1009 = !DILocalVariable(name: "self", arg: 1, scope: !1010, file: !583, line: 58, type: !421)
!1010 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h266a80ebc42f7986E", scope: !613, file: !583, line: 58, type: !899, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !902, retainedNodes: !1011)
!1011 = !{!1009}
!1012 = !DILocation(line: 58, column: 26, scope: !1010, inlinedAt: !1013)
!1013 = !DILocation(line: 214, column: 38, scope: !1003, inlinedAt: !1008)
!1014 = !DILocalVariable(name: "ptr", arg: 1, scope: !1015, file: !535, line: 197, type: !421)
!1015 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h31a62e27d0239a68E", scope: !536, file: !535, line: 197, type: !594, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !446, declaration: !596, retainedNodes: !1016)
!1016 = !{!1014}
!1017 = !DILocation(line: 197, column: 39, scope: !1015, inlinedAt: !1018)
!1018 = !DILocation(line: 225, column: 27, scope: !985, inlinedAt: !769)
!1019 = !DILocalVariable(name: "ptr", arg: 1, scope: !1020, file: !535, line: 200, type: !421)
!1020 = !DILexicalBlockFile(scope: !1021, file: !535, discriminator: 0)
!1021 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17hb6c940f2b738dc63E", scope: !603, file: !501, line: 2507, type: !605, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !446, retainedNodes: !1022)
!1022 = !{!1019}
!1023 = !DILocation(line: 200, column: 13, scope: !1020, inlinedAt: !1024)
!1024 = !DILocation(line: 2519, column: 13, scope: !1025, inlinedAt: !1018)
!1025 = !DILexicalBlockFile(scope: !1015, file: !501, discriminator: 0)
!1026 = !DILocalVariable(name: "self", arg: 1, scope: !1027, file: !583, line: 34, type: !421)
!1027 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h6524155f7a524926E", scope: !613, file: !583, line: 34, type: !614, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !446, retainedNodes: !1028)
!1028 = !{!1026}
!1029 = !DILocation(line: 34, column: 26, scope: !1027, inlinedAt: !1030)
!1030 = !DILocation(line: 200, column: 138, scope: !1020, inlinedAt: !1024)
!1031 = !DILocation(line: 214, column: 18, scope: !1003, inlinedAt: !1008)
!1032 = !DILocation(line: 37, column: 13, scope: !997, inlinedAt: !1001)
!1033 = !DILocation(line: 223, column: 12, scope: !985, inlinedAt: !769)
!1034 = !DILocation(line: 227, column: 13, scope: !985, inlinedAt: !769)
!1035 = !DILocation(line: 223, column: 9, scope: !985, inlinedAt: !769)
!1036 = !DILocation(line: 201, column: 13, scope: !1015, inlinedAt: !1018)
!1037 = !DILocation(line: 225, column: 13, scope: !985, inlinedAt: !769)
!1038 = !DILocation(line: 1208, column: 15, scope: !702, inlinedAt: !739)
!1039 = !DILocation(line: 1208, column: 9, scope: !702, inlinedAt: !739)
!1040 = !DILocation(line: 1210, column: 21, scope: !702, inlinedAt: !739)
!1041 = !DILocation(line: 1210, column: 28, scope: !702, inlinedAt: !739)
!1042 = !DILocation(line: 1209, column: 18, scope: !702, inlinedAt: !739)
!1043 = !DILocation(line: 1209, column: 18, scope: !737, inlinedAt: !739)
!1044 = !DILocation(line: 1209, column: 24, scope: !737, inlinedAt: !739)
!1045 = !DILocation(line: 1209, column: 28, scope: !702, inlinedAt: !739)
!1046 = !DILocation(line: 1948, column: 15, scope: !743, inlinedAt: !769)
!1047 = !DILocation(line: 1948, column: 9, scope: !743, inlinedAt: !769)
!1048 = !DILocation(line: 1949, column: 16, scope: !743, inlinedAt: !769)
!1049 = !DILocation(line: 1949, column: 16, scope: !767, inlinedAt: !769)
!1050 = !DILocation(line: 1949, column: 22, scope: !767, inlinedAt: !769)
!1051 = !DILocation(line: 1949, column: 45, scope: !743, inlinedAt: !769)
!1052 = !DILocation(line: 1950, column: 23, scope: !741, inlinedAt: !769)
!1053 = !DILocation(line: 1950, column: 48, scope: !743, inlinedAt: !769)
!1054 = !DILocation(line: 182, column: 21, scope: !636)
!1055 = !DILocation(line: 182, column: 27, scope: !658)
!1056 = !DILocation(line: 517, column: 39, scope: !841, inlinedAt: !845)
!1057 = !DILocalVariable(name: "self", arg: 1, scope: !1058, file: !535, line: 325, type: !536)
!1058 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hac9e7f2a304419d7E", scope: !536, file: !535, line: 325, type: !539, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !446, declaration: !541, retainedNodes: !1059)
!1059 = !{!1057}
!1060 = !DILocation(line: 325, column: 25, scope: !1058, inlinedAt: !1061)
!1061 = !DILocation(line: 519, column: 75, scope: !841, inlinedAt: !845)
!1062 = !DILocation(line: 326, column: 9, scope: !1058, inlinedAt: !1061)
!1063 = !DILocation(line: 773, column: 42, scope: !847, inlinedAt: !851)
!1064 = !DILocalVariable(name: "self", arg: 1, scope: !1065, file: !583, line: 58, type: !421)
!1065 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h266a80ebc42f7986E", scope: !613, file: !583, line: 58, type: !899, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !902, retainedNodes: !1066)
!1066 = !{!1064}
!1067 = !DILocation(line: 58, column: 26, scope: !1065, inlinedAt: !1068)
!1068 = !DILocation(line: 774, column: 29, scope: !847, inlinedAt: !851)
!1069 = !DILocation(line: 59, column: 9, scope: !1065, inlinedAt: !1068)
!1070 = !DILocation(line: 129, column: 5, scope: !853, inlinedAt: !857)
!1071 = !DILocation(line: 135, column: 36, scope: !853, inlinedAt: !857)
!1072 = !DILocation(line: 135, column: 14, scope: !853, inlinedAt: !857)
!1073 = !DILocalVariable(name: "ptr", arg: 1, scope: !1074, file: !535, line: 197, type: !572)
!1074 = distinct !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hd07fa1b554b55403E", scope: !438, file: !535, line: 197, type: !912, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !446, declaration: !914, retainedNodes: !1075)
!1075 = !{!1073}
!1076 = !DILocation(line: 197, column: 39, scope: !1074, inlinedAt: !1077)
!1077 = !DILocation(line: 519, column: 18, scope: !841, inlinedAt: !845)
!1078 = !DILocalVariable(name: "ptr", arg: 1, scope: !1079, file: !535, line: 200, type: !572)
!1079 = !DILexicalBlockFile(scope: !1080, file: !535, discriminator: 0)
!1080 = distinct !DISubprogram(name: "runtime<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h2fc65eaea9df00f9E", scope: !603, file: !501, line: 2507, type: !921, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !446, retainedNodes: !1081)
!1081 = !{!1078}
!1082 = !DILocation(line: 200, column: 13, scope: !1079, inlinedAt: !1083)
!1083 = !DILocation(line: 2519, column: 13, scope: !1084, inlinedAt: !1077)
!1084 = !DILexicalBlockFile(scope: !1074, file: !501, discriminator: 0)
!1085 = !DILocalVariable(name: "self", arg: 1, scope: !1086, file: !583, line: 34, type: !572)
!1086 = distinct !DISubprogram(name: "is_null<[u8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hc988c02fe4babf73E", scope: !613, file: !583, line: 34, type: !929, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !446, retainedNodes: !1087)
!1087 = !{!1085}
!1088 = !DILocation(line: 34, column: 26, scope: !1086, inlinedAt: !1089)
!1089 = !DILocation(line: 200, column: 138, scope: !1079, inlinedAt: !1083)
!1090 = !DILocation(line: 201, column: 13, scope: !1074, inlinedAt: !1077)
!1091 = !DILocation(line: 183, column: 17, scope: !636)
!1092 = !DILocation(line: 184, column: 13, scope: !623)
!1093 = !DILocation(line: 1961, column: 23, scope: !785, inlinedAt: !789)
!1094 = distinct !DISubprogram(name: "into_raw<i32, alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17h1cef01b4d4c7ffecE", scope: !1096, file: !1095, line: 1051, type: !1098, scopeLine: 1051, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1104, retainedNodes: !1102)
!1095 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/boxed.rs", directory: "", checksumkind: CSK_MD5, checksum: "220b829ed773aa995e7e1275cc5f1b0b")
!1096 = !DINamespace(name: "{impl#7}", scope: !1097)
!1097 = !DINamespace(name: "boxed", scope: !418)
!1098 = !DISubroutineType(types: !1099)
!1099 = !{!1100, !1101}
!1100 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut i32", baseType: !173, size: 64, align: 64, dwarfAddressSpace: 0)
!1101 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "alloc::boxed::Box<i32, alloc::alloc::Global>", baseType: !173, size: 64, align: 64, dwarfAddressSpace: 0)
!1102 = !{!1103}
!1103 = !DILocalVariable(name: "b", arg: 1, scope: !1094, file: !1095, line: 1051, type: !1101)
!1104 = !{!1105, !1106}
!1105 = !DITemplateTypeParameter(name: "T", type: !173)
!1106 = !DITemplateTypeParameter(name: "A", type: !471)
!1107 = !DILocation(line: 1051, column: 21, scope: !1094)
!1108 = !DILocalVariable(name: "b", arg: 1, scope: !1109, file: !1095, line: 1103, type: !1101)
!1109 = distinct !DISubprogram(name: "into_raw_with_allocator<i32, alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$23into_raw_with_allocator17h1a3cafcc9bd7ab11E", scope: !1096, file: !1095, line: 1103, type: !1110, scopeLine: 1103, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1104, retainedNodes: !1116)
!1110 = !DISubroutineType(types: !1111)
!1111 = !{!1112, !1101}
!1112 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(*mut i32, alloc::alloc::Global)", file: !2, size: 64, align: 64, elements: !1113, templateParams: !23, identifier: "ec4664abec96e0dff10657b0f0b55f7a")
!1113 = !{!1114, !1115}
!1114 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !1112, file: !2, baseType: !1100, size: 64, align: 64)
!1115 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !1112, file: !2, baseType: !471, align: 8, offset: 64)
!1116 = !{!1108, !1117, !1131}
!1117 = !DILocalVariable(name: "leaked", scope: !1118, file: !1095, line: 1104, type: !1119, align: 8)
!1118 = distinct !DILexicalBlock(scope: !1109, file: !1095, line: 1104, column: 9)
!1119 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<i32>", scope: !1120, file: !2, size: 64, align: 64, elements: !1121, templateParams: !1127, identifier: "c222263e22048a972f7c18ab2c1d10f2")
!1120 = !DINamespace(name: "unique", scope: !45)
!1121 = !{!1122, !1128}
!1122 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !1119, file: !2, baseType: !1123, size: 64, align: 64)
!1123 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<i32>", scope: !439, file: !2, size: 64, align: 64, elements: !1124, templateParams: !1127, identifier: "8e222a0bc9027629c1cb3805649c2e9a")
!1124 = !{!1125}
!1125 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !1123, file: !2, baseType: !1126, size: 64, align: 64)
!1126 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const i32", baseType: !173, size: 64, align: 64, dwarfAddressSpace: 0)
!1127 = !{!1105}
!1128 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !1119, file: !2, baseType: !1129, align: 8)
!1129 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<i32>", scope: !1130, file: !2, align: 8, elements: !23, templateParams: !1127, identifier: "90d0a5a9d0f1bceed755af52530aff68")
!1130 = !DINamespace(name: "marker", scope: !36)
!1131 = !DILocalVariable(name: "alloc", scope: !1118, file: !1095, line: 1104, type: !471, align: 1)
!1132 = !DILocation(line: 1103, column: 36, scope: !1109, inlinedAt: !1133)
!1133 = !DILocation(line: 1052, column: 9, scope: !1094)
!1134 = !DILocalVariable(name: "b", arg: 1, scope: !1135, file: !1095, line: 1115, type: !1101)
!1135 = distinct !DISubprogram(name: "into_unique<i32, alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$11into_unique17h2ab158e95f0c11bfE", scope: !1096, file: !1095, line: 1115, type: !1136, scopeLine: 1115, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1104, retainedNodes: !1142)
!1136 = !DISubroutineType(types: !1137)
!1137 = !{!1138, !1101}
!1138 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(core::ptr::unique::Unique<i32>, alloc::alloc::Global)", file: !2, size: 64, align: 64, elements: !1139, templateParams: !23, identifier: "f8a35558a19551e51a928a2551cb91a6")
!1139 = !{!1140, !1141}
!1140 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !1138, file: !2, baseType: !1119, size: 64, align: 64)
!1141 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !1138, file: !2, baseType: !471, align: 8, offset: 64)
!1142 = !{!1134, !1143}
!1143 = !DILocalVariable(name: "alloc", scope: !1144, file: !1095, line: 1121, type: !471, align: 1)
!1144 = distinct !DILexicalBlock(scope: !1135, file: !1095, line: 1121, column: 9)
!1145 = !DILocation(line: 1115, column: 24, scope: !1135, inlinedAt: !1146)
!1146 = !DILocation(line: 1104, column: 31, scope: !1109, inlinedAt: !1133)
!1147 = !DILocalVariable(name: "src", scope: !1148, file: !398, line: 1146, type: !1155, align: 8)
!1148 = distinct !DISubprogram(name: "read<alloc::alloc::Global>", linkageName: "_ZN4core3ptr4read17he85045d14d59c640E", scope: !45, file: !398, line: 1146, type: !1149, scopeLine: 1146, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1153, retainedNodes: !1152)
!1149 = !DISubroutineType(types: !1150)
!1150 = !{null, !1151}
!1151 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const alloc::alloc::Global", baseType: !471, size: 64, align: 64, dwarfAddressSpace: 0)
!1152 = !{!1147}
!1153 = !{!1154}
!1154 = !DITemplateTypeParameter(name: "T", type: !471)
!1155 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::alloc::Global", baseType: !471, size: 64, align: 64, dwarfAddressSpace: 0)
!1156 = !DILocation(line: 1146, column: 29, scope: !1148, inlinedAt: !1157)
!1157 = !DILocation(line: 1121, column: 30, scope: !1135, inlinedAt: !1146)
!1158 = !DILocalVariable(name: "b", arg: 1, scope: !1159, file: !1095, line: 1174, type: !1101)
!1159 = distinct !DISubprogram(name: "leak<i32, alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$4leak17h5f4cd0b947cc42c1E", scope: !1096, file: !1095, line: 1174, type: !1160, scopeLine: 1174, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1104, retainedNodes: !1163)
!1160 = !DISubroutineType(types: !1161)
!1161 = !{!1162, !1101}
!1162 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut i32", baseType: !173, size: 64, align: 64, dwarfAddressSpace: 0)
!1163 = !{!1158}
!1164 = !DILocation(line: 1174, column: 21, scope: !1159, inlinedAt: !1165)
!1165 = !DILocation(line: 1122, column: 23, scope: !1144, inlinedAt: !1146)
!1166 = !DILocalVariable(name: "value", arg: 1, scope: !1167, file: !1168, line: 70, type: !1101)
!1167 = distinct !DISubprogram(name: "new<alloc::boxed::Box<i32, alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17h3fa6d55e04ec1740E", scope: !1169, file: !1168, line: 70, type: !1176, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1174, declaration: !1178, retainedNodes: !1179)
!1168 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/manually_drop.rs", directory: "", checksumkind: CSK_MD5, checksum: "757172e61d55c773a9468e6d26f74706")
!1169 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ManuallyDrop<alloc::boxed::Box<i32, alloc::alloc::Global>>", scope: !1170, file: !2, size: 64, align: 64, elements: !1172, templateParams: !1174, identifier: "9661cb681c6e44777d7387ac1f3636")
!1170 = !DINamespace(name: "manually_drop", scope: !1171)
!1171 = !DINamespace(name: "mem", scope: !36)
!1172 = !{!1173}
!1173 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !1169, file: !2, baseType: !1101, size: 64, align: 64)
!1174 = !{!1175}
!1175 = !DITemplateTypeParameter(name: "T", type: !1101)
!1176 = !DISubroutineType(types: !1177)
!1177 = !{!1169, !1101}
!1178 = !DISubprogram(name: "new<alloc::boxed::Box<i32, alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17h3fa6d55e04ec1740E", scope: !1169, file: !1168, line: 70, type: !1176, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1174)
!1179 = !{!1166}
!1180 = !DILocation(line: 70, column: 22, scope: !1167, inlinedAt: !1181)
!1181 = !DILocation(line: 1178, column: 24, scope: !1159, inlinedAt: !1165)
!1182 = !DILocation(line: 1104, column: 22, scope: !1118, inlinedAt: !1133)
!1183 = !DILocation(line: 1121, column: 13, scope: !1144, inlinedAt: !1146)
!1184 = !DILocalVariable(name: "self", arg: 1, scope: !1185, file: !1168, line: 152, type: !1192)
!1185 = distinct !DISubprogram(name: "deref<alloc::boxed::Box<i32, alloc::alloc::Global>>", linkageName: "_ZN91_$LT$core..mem..manually_drop..ManuallyDrop$LT$T$GT$$u20$as$u20$core..ops..deref..Deref$GT$5deref17h6051d0ea2db1da39E", scope: !1186, file: !1168, line: 152, type: !1187, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1174, retainedNodes: !1191)
!1186 = !DINamespace(name: "{impl#2}", scope: !1170)
!1187 = !DISubroutineType(types: !1188)
!1188 = !{!1189, !1190}
!1189 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::boxed::Box<i32, alloc::alloc::Global>", baseType: !1101, size: 64, align: 64, dwarfAddressSpace: 0)
!1190 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<i32, alloc::alloc::Global>>", baseType: !1169, size: 64, align: 64, dwarfAddressSpace: 0)
!1191 = !{!1184}
!1192 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<i32, alloc::alloc::Global>>", baseType: !1169, size: 64, align: 64, dwarfAddressSpace: 0)
!1193 = !DILocation(line: 152, column: 14, scope: !1185, inlinedAt: !1181)
!1194 = !DILocalVariable(name: "self", scope: !1195, file: !1196, line: 106, type: !1119, align: 8)
!1195 = distinct !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h36cfb4f95f377802E", scope: !1119, file: !1196, line: 106, type: !1197, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1127, declaration: !1199, retainedNodes: !1200)
!1196 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/unique.rs", directory: "", checksumkind: CSK_MD5, checksum: "b03d94b280bcfecff8d78a47d618956e")
!1197 = !DISubroutineType(types: !1198)
!1198 = !{!1100, !1119}
!1199 = !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h36cfb4f95f377802E", scope: !1119, file: !1196, line: 106, type: !1197, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1127)
!1200 = !{!1194}
!1201 = !DILocation(line: 106, column: 25, scope: !1195, inlinedAt: !1202)
!1202 = !DILocation(line: 1178, column: 52, scope: !1159, inlinedAt: !1165)
!1203 = !DILocation(line: 1104, column: 14, scope: !1118, inlinedAt: !1133)
!1204 = !DILocalVariable(name: "pointer", arg: 1, scope: !1205, file: !1196, line: 194, type: !1123)
!1205 = distinct !DISubprogram(name: "from<i32>", linkageName: "_ZN119_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..non_null..NonNull$LT$T$GT$$GT$$GT$4from17h74d0b6017460e831E", scope: !1206, file: !1196, line: 194, type: !1207, scopeLine: 194, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1127, retainedNodes: !1209)
!1206 = !DINamespace(name: "{impl#11}", scope: !1120)
!1207 = !DISubroutineType(types: !1208)
!1208 = !{!1119, !1123}
!1209 = !{!1204}
!1210 = !DILocation(line: 194, column: 13, scope: !1205, inlinedAt: !1211)
!1211 = !DILocation(line: 184, column: 9, scope: !1212, inlinedAt: !1218)
!1212 = distinct !DISubprogram(name: "from<i32>", linkageName: "_ZN95_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17ha5a484e96e1503f2E", scope: !1213, file: !1196, line: 183, type: !1214, scopeLine: 183, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1127, retainedNodes: !1216)
!1213 = !DINamespace(name: "{impl#10}", scope: !1120)
!1214 = !DISubroutineType(types: !1215)
!1215 = !{!1119, !1162}
!1216 = !{!1217}
!1217 = !DILocalVariable(name: "reference", arg: 1, scope: !1212, file: !1196, line: 183, type: !1100)
!1218 = !DILocation(line: 1122, column: 10, scope: !1144, inlinedAt: !1146)
!1219 = !DILocalVariable(name: "self", scope: !1220, file: !1196, line: 106, type: !1119, align: 8)
!1220 = distinct !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h36cfb4f95f377802E", scope: !1119, file: !1196, line: 106, type: !1197, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1127, declaration: !1199, retainedNodes: !1221)
!1221 = !{!1219}
!1222 = !DILocation(line: 106, column: 25, scope: !1220, inlinedAt: !1223)
!1223 = !DILocation(line: 1105, column: 17, scope: !1118, inlinedAt: !1133)
!1224 = !DILocalVariable(name: "self", arg: 1, scope: !1225, file: !535, line: 325, type: !1123)
!1225 = distinct !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h7d265d14eb51aa4fE", scope: !1123, file: !535, line: 325, type: !1226, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1127, declaration: !1228, retainedNodes: !1229)
!1226 = !DISubroutineType(types: !1227)
!1227 = !{!1100, !1123}
!1228 = !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h7d265d14eb51aa4fE", scope: !1123, file: !535, line: 325, type: !1226, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1127)
!1229 = !{!1224}
!1230 = !DILocation(line: 325, column: 25, scope: !1225, inlinedAt: !1231)
!1231 = !DILocation(line: 107, column: 22, scope: !1220, inlinedAt: !1223)
!1232 = !DILocation(line: 71, column: 9, scope: !1167, inlinedAt: !1181)
!1233 = !DILocalVariable(name: "self", arg: 1, scope: !1234, file: !535, line: 325, type: !1123)
!1234 = distinct !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h7d265d14eb51aa4fE", scope: !1123, file: !535, line: 325, type: !1226, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1127, declaration: !1228, retainedNodes: !1235)
!1235 = !{!1233}
!1236 = !DILocation(line: 325, column: 25, scope: !1234, inlinedAt: !1237)
!1237 = !DILocation(line: 107, column: 22, scope: !1195, inlinedAt: !1202)
!1238 = !DILocation(line: 326, column: 9, scope: !1234, inlinedAt: !1237)
!1239 = !DILocation(line: 183, column: 13, scope: !1212, inlinedAt: !1218)
!1240 = !DILocalVariable(name: "reference", arg: 1, scope: !1241, file: !535, line: 809, type: !1100)
!1241 = distinct !DISubprogram(name: "from<i32>", linkageName: "_ZN98_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17h91e2c1fbe99e786aE", scope: !1242, file: !535, line: 809, type: !1243, scopeLine: 809, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1127, retainedNodes: !1245)
!1242 = !DINamespace(name: "{impl#17}", scope: !439)
!1243 = !DISubroutineType(types: !1244)
!1244 = !{!1123, !1162}
!1245 = !{!1240}
!1246 = !DILocation(line: 809, column: 13, scope: !1241, inlinedAt: !1247)
!1247 = !DILocation(line: 184, column: 20, scope: !1212, inlinedAt: !1218)
!1248 = !DILocation(line: 811, column: 18, scope: !1241, inlinedAt: !1247)
!1249 = !DILocation(line: 326, column: 9, scope: !1225, inlinedAt: !1231)
!1250 = !DILocation(line: 1105, column: 9, scope: !1118, inlinedAt: !1133)
!1251 = !DILocation(line: 1053, column: 6, scope: !1094)
!1252 = distinct !DISubprogram(name: "main", linkageName: "_ZN11uafmulcargo4main17hd8c32d535cc7c2b9E", scope: !1254, file: !1253, line: 7, type: !21, scopeLine: 7, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !30, templateParams: !23, retainedNodes: !1255)
!1253 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "5bd12e31fbfddb2be7ffd856f280df2f")
!1254 = !DINamespace(name: "uafmulcargo", scope: null)
!1255 = !{!1256, !1258, !1261, !1263, !1265}
!1256 = !DILocalVariable(name: "boxed_int", scope: !1257, file: !1253, line: 9, type: !1101, align: 8)
!1257 = distinct !DILexicalBlock(scope: !1252, file: !1253, line: 9, column: 5)
!1258 = !DILocalVariable(name: "int_raw", scope: !1259, file: !1253, line: 10, type: !1260, align: 8)
!1259 = distinct !DILexicalBlock(scope: !1257, file: !1253, line: 10, column: 5)
!1260 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::ffi::c_void", baseType: !112, size: 64, align: 64, dwarfAddressSpace: 0)
!1261 = !DILocalVariable(name: "int_ptr", scope: !1262, file: !1253, line: 16, type: !1100, align: 8)
!1262 = distinct !DILexicalBlock(scope: !1259, file: !1253, line: 16, column: 9)
!1263 = !DILocalVariable(name: "boxed", scope: !1264, file: !1253, line: 19, type: !1101, align: 8)
!1264 = distinct !DILexicalBlock(scope: !1259, file: !1253, line: 19, column: 5)
!1265 = !DILocalVariable(name: "a", scope: !1266, file: !1253, line: 20, type: !1100, align: 8)
!1266 = distinct !DILexicalBlock(scope: !1264, file: !1253, line: 20, column: 5)
!1267 = !DILocalVariable(name: "x", arg: 1, scope: !1268, file: !1095, line: 215, type: !173)
!1268 = distinct !DISubprogram(name: "new<i32>", linkageName: "_ZN5alloc5boxed12Box$LT$T$GT$3new17hc3c73430fbc6202eE", scope: !1269, file: !1095, line: 215, type: !1270, scopeLine: 215, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1127, retainedNodes: !1272)
!1269 = !DINamespace(name: "{impl#0}", scope: !1097)
!1270 = !DISubroutineType(types: !1271)
!1271 = !{!1101, !173}
!1272 = !{!1267}
!1273 = !DILocation(line: 215, column: 16, scope: !1268, inlinedAt: !1274)
!1274 = distinct !DILocation(line: 9, column: 21, scope: !1252)
!1275 = !DILocation(line: 217, column: 9, scope: !1268, inlinedAt: !1274)
!1276 = !DILocation(line: 215, column: 5, scope: !1268, inlinedAt: !1274)
!1277 = !DILocation(line: 217, column: 18, scope: !1268, inlinedAt: !1274)
!1278 = !DILocation(line: 9, column: 21, scope: !1252)
!1279 = !DILocation(line: 9, column: 9, scope: !1257)
!1280 = !DILocation(line: 10, column: 32, scope: !1257)
!1281 = !DILocation(line: 10, column: 9, scope: !1259)
!1282 = !DILocation(line: 11, column: 56, scope: !1259)
!1283 = !DILocalVariable(name: "x", arg: 1, scope: !1284, file: !1285, line: 96, type: !1288)
!1284 = distinct !DISubprogram(name: "new_display<i32>", linkageName: "_ZN4core3fmt2rt8Argument11new_display17h9b8f2895b33fa882E", scope: !278, file: !1285, line: 96, type: !1286, scopeLine: 96, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1127, declaration: !1289, retainedNodes: !1290)
!1285 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/fmt/rt.rs", directory: "", checksumkind: CSK_MD5, checksum: "31eddffc1303c18bd294e608e49a0de2")
!1286 = !DISubroutineType(types: !1287)
!1287 = !{!278, !1288}
!1288 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&i32", baseType: !173, size: 64, align: 64, dwarfAddressSpace: 0)
!1289 = !DISubprogram(name: "new_display<i32>", linkageName: "_ZN4core3fmt2rt8Argument11new_display17h9b8f2895b33fa882E", scope: !278, file: !1285, line: 96, type: !1286, scopeLine: 96, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1127)
!1290 = !{!1283}
!1291 = !DILocation(line: 96, column: 40, scope: !1284, inlinedAt: !1292)
!1292 = distinct !DILocation(line: 11, column: 5, scope: !1259)
!1293 = !DILocalVariable(name: "x", arg: 1, scope: !1294, file: !1285, line: 83, type: !1288)
!1294 = distinct !DISubprogram(name: "new<i32>", linkageName: "_ZN4core3fmt2rt8Argument3new17h489baa7c42c6bf70E", scope: !278, file: !1285, line: 83, type: !1295, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1127, declaration: !1300, retainedNodes: !1301)
!1295 = !DISubroutineType(types: !1296)
!1296 = !{!278, !1288, !1297}
!1297 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "fn(&i32, &mut core::fmt::Formatter) -> core::result::Result<(), core::fmt::Error>", baseType: !1298, size: 64, align: 64, dwarfAddressSpace: 0)
!1298 = !DISubroutineType(types: !1299)
!1299 = !{!288, !1288, !305}
!1300 = !DISubprogram(name: "new<i32>", linkageName: "_ZN4core3fmt2rt8Argument3new17h489baa7c42c6bf70E", scope: !278, file: !1285, line: 83, type: !1295, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1127)
!1301 = !{!1293, !1302}
!1302 = !DILocalVariable(name: "f", arg: 2, scope: !1294, file: !1285, line: 83, type: !1297)
!1303 = !DILocation(line: 83, column: 19, scope: !1294, inlinedAt: !1304)
!1304 = distinct !DILocation(line: 97, column: 9, scope: !1284, inlinedAt: !1292)
!1305 = !DILocation(line: 97, column: 22, scope: !1284, inlinedAt: !1292)
!1306 = !DILocation(line: 83, column: 29, scope: !1294, inlinedAt: !1304)
!1307 = !DILocation(line: 92, column: 18, scope: !1294, inlinedAt: !1304)
!1308 = !DILocation(line: 98, column: 6, scope: !1284, inlinedAt: !1292)
!1309 = !{i64 1}
!1310 = !DILocation(line: 11, column: 5, scope: !1259)
!1311 = !DILocation(line: 14, column: 9, scope: !1259)
!1312 = !DILocation(line: 16, column: 23, scope: !1259)
!1313 = !DILocation(line: 16, column: 13, scope: !1262)
!1314 = !DILocation(line: 17, column: 9, scope: !1262)
!1315 = !DILocation(line: 96, column: 40, scope: !1284, inlinedAt: !1316)
!1316 = distinct !DILocation(line: 17, column: 9, scope: !1262)
!1317 = !DILocation(line: 83, column: 19, scope: !1294, inlinedAt: !1318)
!1318 = distinct !DILocation(line: 97, column: 9, scope: !1284, inlinedAt: !1316)
!1319 = !DILocation(line: 97, column: 22, scope: !1284, inlinedAt: !1316)
!1320 = !DILocation(line: 83, column: 29, scope: !1294, inlinedAt: !1318)
!1321 = !DILocation(line: 92, column: 18, scope: !1294, inlinedAt: !1318)
!1322 = !DILocation(line: 98, column: 6, scope: !1284, inlinedAt: !1316)
!1323 = !DILocation(line: 215, column: 16, scope: !1268, inlinedAt: !1324)
!1324 = distinct !DILocation(line: 19, column: 17, scope: !1259)
!1325 = !DILocation(line: 217, column: 9, scope: !1268, inlinedAt: !1324)
!1326 = !DILocation(line: 215, column: 5, scope: !1268, inlinedAt: !1324)
!1327 = !DILocation(line: 217, column: 18, scope: !1268, inlinedAt: !1324)
!1328 = !DILocation(line: 19, column: 17, scope: !1259)
!1329 = !DILocation(line: 19, column: 9, scope: !1264)
!1330 = !DILocation(line: 20, column: 13, scope: !1264)
!1331 = !DILocation(line: 20, column: 9, scope: !1266)
!1332 = !DILocation(line: 54, column: 2, scope: !1252)
