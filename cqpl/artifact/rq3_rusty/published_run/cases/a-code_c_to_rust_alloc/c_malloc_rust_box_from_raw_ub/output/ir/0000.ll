; ModuleID = '/tmp/project/target/debug/deps/c_malloc_rust_box_from_raw_ub-cdf8859328098b51.ll'
source_filename = "d5za9jb0xdf90cn"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::fmt::Arguments<'_>" = type { { ptr, i64 }, { ptr, i64 }, { ptr, i64 } }
%"alloc::alloc::Global" = type {}
%"core::marker::PhantomData<i32>" = type {}
%"core::marker::PhantomData<u8>" = type {}

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hd3d2715f34e33ea3E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h7306ed4faebc98eeE", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h14ddc42e3412fb0eE", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h14ddc42e3412fb0eE" }>, align 8, !dbg !0
@alloc_91c7fa63c3cfeaa3c795652d5cf060e4 = private unnamed_addr constant <{ [12 x i8] }> <{ [12 x i8] c"invalid args" }>, align 1
@alloc_560206a49c61adca6f3f0639a12632eb = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_91c7fa63c3cfeaa3c795652d5cf060e4, [8 x i8] c"\0C\00\00\00\00\00\00\00" }>, align 8
@alloc_513570631223a12912d85da2bec3b15a = private unnamed_addr constant <{}> zeroinitializer, align 8
@alloc_33f8616dbd09cdbee3a04bcce5733bbd = private unnamed_addr constant <{ [75 x i8] }> <{ [75 x i8] c"/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/fmt/mod.rs" }>, align 1
@alloc_9045ad2aab67df252f84709a62d3063f = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_33f8616dbd09cdbee3a04bcce5733bbd, [16 x i8] c"K\00\00\00\00\00\00\005\01\00\00\0D\00\00\00" }>, align 8
@alloc_49a1e817e911805af64bbc7efb390101 = private unnamed_addr constant <{ [1 x i8] }> <{ [1 x i8] c"\0A" }>, align 1
@alloc_4ed11f17954caf7854f80f02ae34907e = private unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_513570631223a12912d85da2bec3b15a, [8 x i8] zeroinitializer, ptr @alloc_49a1e817e911805af64bbc7efb390101, [8 x i8] c"\01\00\00\00\00\00\00\00" }>, align 8
@alloc_3ba7eeeabd3d9c4a56f56d0cfe62277d = private unnamed_addr constant <{ [11 x i8] }> <{ [11 x i8] c"src/main.rs" }>, align 1
@alloc_427a6ab645ef5e56849b2581573adcfe = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_3ba7eeeabd3d9c4a56f56d0cfe62277d, [16 x i8] c"\0B\00\00\00\00\00\00\00\0C\00\00\00\09\00\00\00" }>, align 8
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: noinline nonlazybind uwtable
define internal void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h90b216b8de89e5a2E(ptr %f) unnamed_addr #0 !dbg !113 {
start:
  %result.dbg.spill = alloca {}, align 1
  %f.dbg.spill = alloca ptr, align 8
  %dummy.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !126, metadata !DIExpression()), !dbg !134
  store ptr %f, ptr %f.dbg.spill, align 8, !dbg !134
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !120, metadata !DIExpression()), !dbg !136
  call void @llvm.dbg.declare(metadata ptr %result.dbg.spill, metadata !121, metadata !DIExpression()), !dbg !137
  call void @_ZN4core3ops8function6FnOnce9call_once17h0e8ee378dbf61c71E(ptr %f), !dbg !138
  call void asm sideeffect "", "~{memory}"(), !dbg !139, !srcloc !140
  ret void, !dbg !141
}

; Function Attrs: nonlazybind uwtable
define hidden i64 @_ZN3std2rt10lang_start17h0de647cb1dad55fdE(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !dbg !142 {
start:
  %v.dbg.spill = alloca i64, align 8
  %sigpipe.dbg.spill = alloca i8, align 1
  %argv.dbg.spill = alloca ptr, align 8
  %argc.dbg.spill = alloca i64, align 8
  %main.dbg.spill = alloca ptr, align 8
  %_8 = alloca ptr, align 8
  %_5 = alloca i64, align 8
  store ptr %main, ptr %main.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %main.dbg.spill, metadata !150, metadata !DIExpression()), !dbg !156
  store i64 %argc, ptr %argc.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %argc.dbg.spill, metadata !151, metadata !DIExpression()), !dbg !157
  store ptr %argv, ptr %argv.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %argv.dbg.spill, metadata !152, metadata !DIExpression()), !dbg !158
  store i8 %sigpipe, ptr %sigpipe.dbg.spill, align 1
  call void @llvm.dbg.declare(metadata ptr %sigpipe.dbg.spill, metadata !153, metadata !DIExpression()), !dbg !159
  store ptr %main, ptr %_8, align 8, !dbg !160
  %0 = call i64 @_ZN3std2rt19lang_start_internal17h7a7eedd630d50e0eE(ptr align 1 %_8, ptr align 8 @vtable.0, i64 %argc, ptr %argv, i8 %sigpipe), !dbg !161
  store i64 %0, ptr %_5, align 8, !dbg !161
  %v = load i64, ptr %_5, align 8, !dbg !162, !noundef !23
  store i64 %v, ptr %v.dbg.spill, align 8, !dbg !162
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill, metadata !154, metadata !DIExpression()), !dbg !163
  ret i64 %v, !dbg !164
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h14ddc42e3412fb0eE"(ptr align 8 %_1) unnamed_addr #2 !dbg !165 {
start:
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca i8, align 1
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !171, metadata !DIExpression(DW_OP_deref)), !dbg !172
  %_4 = load ptr, ptr %_1, align 8, !dbg !173, !nonnull !23, !noundef !23
  call void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h90b216b8de89e5a2E(ptr %_4), !dbg !174
  %self = call i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h79dfa844ecab67a3E"(), !dbg !174
  store i8 %self, ptr %self.dbg.spill, align 1, !dbg !174
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !175, metadata !DIExpression()), !dbg !193
  store ptr %self.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !174
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !195, metadata !DIExpression()), !dbg !204
  %_0 = zext i8 %self to i32, !dbg !206
  ret i32 %_0, !dbg !207
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3fmt9Arguments6new_v117h23681bdb01b8afabE(ptr sret(%"core::fmt::Arguments<'_>") align 8 %_0, ptr align 8 %pieces.0, i64 %pieces.1, ptr align 8 %args.0, i64 %args.1) unnamed_addr #2 !dbg !208 {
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
  call void @llvm.dbg.declare(metadata ptr %pieces.dbg.spill, metadata !337, metadata !DIExpression()), !dbg !339
  %2 = getelementptr inbounds { ptr, i64 }, ptr %args.dbg.spill, i32 0, i32 0
  store ptr %args.0, ptr %2, align 8
  %3 = getelementptr inbounds { ptr, i64 }, ptr %args.dbg.spill, i32 0, i32 1
  store i64 %args.1, ptr %3, align 8
  call void @llvm.dbg.declare(metadata ptr %args.dbg.spill, metadata !338, metadata !DIExpression()), !dbg !340
  %_4 = icmp ult i64 %pieces.1, %args.1, !dbg !341
  br i1 %_4, label %bb1, label %bb2, !dbg !341

bb2:                                              ; preds = %start
  %_9 = add i64 %args.1, 1, !dbg !342
  %_7 = icmp ugt i64 %pieces.1, %_9, !dbg !343
  %4 = zext i1 %_7 to i8, !dbg !341
  store i8 %4, ptr %_3, align 1, !dbg !341
  br label %bb3, !dbg !341

bb1:                                              ; preds = %start
  store i8 1, ptr %_3, align 1, !dbg !341
  br label %bb3, !dbg !341

bb3:                                              ; preds = %bb1, %bb2
  %5 = load i8, ptr %_3, align 1, !dbg !341, !range !344, !noundef !23
  %6 = trunc i8 %5 to i1, !dbg !341
  br i1 %6, label %bb4, label %bb5, !dbg !341

bb5:                                              ; preds = %bb3
  store ptr null, ptr %_14, align 8, !dbg !345
  %7 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !346
  store ptr %pieces.0, ptr %7, align 8, !dbg !346
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !346
  store i64 %pieces.1, ptr %8, align 8, !dbg !346
  %9 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !346
  %10 = load ptr, ptr %9, align 8, !dbg !346, !align !347, !noundef !23
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !346
  %12 = load i64, ptr %11, align 8, !dbg !346
  %13 = getelementptr inbounds %"core::fmt::Arguments<'_>", ptr %_0, i32 0, i32 2, !dbg !346
  %14 = getelementptr inbounds { ptr, i64 }, ptr %13, i32 0, i32 0, !dbg !346
  store ptr %10, ptr %14, align 8, !dbg !346
  %15 = getelementptr inbounds { ptr, i64 }, ptr %13, i32 0, i32 1, !dbg !346
  store i64 %12, ptr %15, align 8, !dbg !346
  %16 = getelementptr inbounds %"core::fmt::Arguments<'_>", ptr %_0, i32 0, i32 1, !dbg !346
  %17 = getelementptr inbounds { ptr, i64 }, ptr %16, i32 0, i32 0, !dbg !346
  store ptr %args.0, ptr %17, align 8, !dbg !346
  %18 = getelementptr inbounds { ptr, i64 }, ptr %16, i32 0, i32 1, !dbg !346
  store i64 %args.1, ptr %18, align 8, !dbg !346
  ret void, !dbg !348

bb4:                                              ; preds = %bb3
  %19 = getelementptr inbounds { ptr, i64 }, ptr %pieces.dbg.spill1, i32 0, i32 0, !dbg !349
  store ptr @alloc_560206a49c61adca6f3f0639a12632eb, ptr %19, align 8, !dbg !349
  %20 = getelementptr inbounds { ptr, i64 }, ptr %pieces.dbg.spill1, i32 0, i32 1, !dbg !349
  store i64 1, ptr %20, align 8, !dbg !349
  call void @llvm.dbg.declare(metadata ptr %pieces.dbg.spill1, metadata !350, metadata !DIExpression()), !dbg !356
  store ptr null, ptr %_16, align 8, !dbg !360
  %21 = getelementptr inbounds { ptr, i64 }, ptr %_12, i32 0, i32 0, !dbg !361
  store ptr @alloc_560206a49c61adca6f3f0639a12632eb, ptr %21, align 8, !dbg !361
  %22 = getelementptr inbounds { ptr, i64 }, ptr %_12, i32 0, i32 1, !dbg !361
  store i64 1, ptr %22, align 8, !dbg !361
  %23 = getelementptr inbounds { ptr, i64 }, ptr %_16, i32 0, i32 0, !dbg !361
  %24 = load ptr, ptr %23, align 8, !dbg !361, !align !347, !noundef !23
  %25 = getelementptr inbounds { ptr, i64 }, ptr %_16, i32 0, i32 1, !dbg !361
  %26 = load i64, ptr %25, align 8, !dbg !361
  %27 = getelementptr inbounds %"core::fmt::Arguments<'_>", ptr %_12, i32 0, i32 2, !dbg !361
  %28 = getelementptr inbounds { ptr, i64 }, ptr %27, i32 0, i32 0, !dbg !361
  store ptr %24, ptr %28, align 8, !dbg !361
  %29 = getelementptr inbounds { ptr, i64 }, ptr %27, i32 0, i32 1, !dbg !361
  store i64 %26, ptr %29, align 8, !dbg !361
  %30 = getelementptr inbounds %"core::fmt::Arguments<'_>", ptr %_12, i32 0, i32 1, !dbg !361
  %31 = getelementptr inbounds { ptr, i64 }, ptr %30, i32 0, i32 0, !dbg !361
  store ptr @alloc_513570631223a12912d85da2bec3b15a, ptr %31, align 8, !dbg !361
  %32 = getelementptr inbounds { ptr, i64 }, ptr %30, i32 0, i32 1, !dbg !361
  store i64 0, ptr %32, align 8, !dbg !361
  call void @_ZN4core9panicking9panic_fmt17he18bda85bf9a5cefE(ptr align 8 %_12, ptr align 8 @alloc_9045ad2aab67df252f84709a62d3063f) #10, !dbg !362
  unreachable, !dbg !362
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h7306ed4faebc98eeE"(ptr %_1) unnamed_addr #2 !dbg !363 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !372, metadata !DIExpression()), !dbg !377
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !373, metadata !DIExpression()), !dbg !377
  %0 = load ptr, ptr %_1, align 8, !dbg !377, !nonnull !23, !noundef !23
  %_0 = call i32 @_ZN4core3ops8function6FnOnce9call_once17hb643f43753beb482E(ptr %0), !dbg !377
  ret i32 %_0, !dbg !377
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3ops8function6FnOnce9call_once17h0e8ee378dbf61c71E(ptr %_1) unnamed_addr #2 !dbg !378 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !380, metadata !DIExpression()), !dbg !384
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !381, metadata !DIExpression()), !dbg !384
  call void %_1(), !dbg !384
  ret void, !dbg !384
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_ZN4core3ops8function6FnOnce9call_once17hb643f43753beb482E(ptr %0) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !385 {
start:
  %1 = alloca { ptr, i32 }, align 8
  %_2 = alloca {}, align 1
  %_1 = alloca ptr, align 8
  store ptr %0, ptr %_1, align 8
  call void @llvm.dbg.declare(metadata ptr %_1, metadata !389, metadata !DIExpression()), !dbg !391
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !390, metadata !DIExpression()), !dbg !391
  %_0 = invoke i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h14ddc42e3412fb0eE"(ptr align 8 %_1)
          to label %bb1 unwind label %cleanup, !dbg !391

bb3:                                              ; preds = %cleanup
  %2 = load ptr, ptr %1, align 8, !dbg !391, !noundef !23
  %3 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1, !dbg !391
  %4 = load i32, ptr %3, align 8, !dbg !391, !noundef !23
  %5 = insertvalue { ptr, i32 } poison, ptr %2, 0, !dbg !391
  %6 = insertvalue { ptr, i32 } %5, i32 %4, 1, !dbg !391
  resume { ptr, i32 } %6, !dbg !391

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
  ret i32 %_0, !dbg !391
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr49drop_in_place$LT$alloc..boxed..Box$LT$i32$GT$$GT$17h53bf2b7856bcb475E"(ptr align 8 %_1) unnamed_addr #1 personality ptr @rust_eh_personality !dbg !392 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !399, metadata !DIExpression()), !dbg !402
  %_6 = load ptr, ptr %_1, align 8, !dbg !402, !noundef !23
  br label %bb3, !dbg !402

bb3:                                              ; preds = %start
  call void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h7cbe9bbf9d9a22a9E"(ptr align 8 %_1), !dbg !402
  ret void, !dbg !402

bb4:                                              ; No predecessors!
  invoke void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h7cbe9bbf9d9a22a9E"(ptr align 8 %_1) #11
          to label %bb1 unwind label %terminate, !dbg !402

terminate:                                        ; preds = %bb4
  %1 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %2 = extractvalue { ptr, i32 } %1, 0
  %3 = extractvalue { ptr, i32 } %1, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #12, !dbg !402
  unreachable, !dbg !402

bb1:                                              ; preds = %bb4
  %4 = load ptr, ptr %0, align 8, !dbg !402, !noundef !23
  %5 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !402
  %6 = load i32, ptr %5, align 8, !dbg !402, !noundef !23
  %7 = insertvalue { ptr, i32 } poison, ptr %4, 0, !dbg !402
  %8 = insertvalue { ptr, i32 } %7, i32 %6, 1, !dbg !402
  resume { ptr, i32 } %8, !dbg !402
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @"_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h451e687d8f32406dE"(ptr %self) unnamed_addr #2 !dbg !403 {
start:
  %ptr.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !412, metadata !DIExpression()), !dbg !415
  store ptr %self, ptr %ptr.dbg.spill, align 8, !dbg !416
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !417, metadata !DIExpression()), !dbg !424
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !426, metadata !DIExpression()), !dbg !433
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !435, metadata !DIExpression()), !dbg !443
  %_3 = ptrtoint ptr %self to i64, !dbg !445
  %_0 = icmp eq i64 %_3, 0, !dbg !446
  ret i1 %_0, !dbg !447
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hd3d2715f34e33ea3E"(ptr align 8 %_1) unnamed_addr #2 !dbg !448 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !452, metadata !DIExpression()), !dbg !455
  ret void, !dbg !455
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h79dfa844ecab67a3E"() unnamed_addr #2 !dbg !456 {
start:
  %_1.dbg.spill = alloca {}, align 1
  %self.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !461, metadata !DIExpression()), !dbg !463
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !462, metadata !DIExpression()), !dbg !463
  ret i8 0, !dbg !464
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal align 4 ptr @"_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17h76aa55bdb951810bE"(ptr %raw) unnamed_addr #2 !dbg !465 {
start:
  %raw.dbg.spill = alloca ptr, align 8
  %_3 = alloca ptr, align 8
  %_2 = alloca ptr, align 8
  %_0 = alloca ptr, align 8
  %alloc.dbg.spill = alloca %"alloc::alloc::Global", align 1
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !474, metadata !DIExpression()), !dbg !485
  store ptr %raw, ptr %raw.dbg.spill, align 8, !dbg !485
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !473, metadata !DIExpression()), !dbg !487
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !482, metadata !DIExpression()), !dbg !488
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !489, metadata !DIExpression()), !dbg !508
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !510, metadata !DIExpression()), !dbg !517
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !519, metadata !DIExpression()), !dbg !528
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !531, metadata !DIExpression()), !dbg !534
  store ptr %raw, ptr %_3, align 8, !dbg !536
  %0 = load ptr, ptr %_3, align 8, !dbg !537, !nonnull !23, !noundef !23
  store ptr %0, ptr %_2, align 8, !dbg !537
  %1 = load ptr, ptr %_2, align 8, !dbg !538, !nonnull !23, !noundef !23
  store ptr %1, ptr %_0, align 8, !dbg !538
  %2 = load ptr, ptr %_0, align 8, !dbg !539, !nonnull !23, !align !540, !noundef !23
  ret ptr %2, !dbg !539
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17hb51ee67335d12bbfE"(ptr align 1 %self, ptr %ptr, i64 %layout.0, i64 %layout.1) unnamed_addr #2 !dbg !541 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !560, metadata !DIExpression()), !dbg !563
  store ptr %ptr, ptr %ptr.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !561, metadata !DIExpression()), !dbg !564
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !565, metadata !DIExpression()), !dbg !571
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0
  store i64 %layout.0, ptr %0, align 8
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1
  store i64 %layout.1, ptr %1, align 8
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !562, metadata !DIExpression()), !dbg !573
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !574, metadata !DIExpression()), !dbg !583
  %2 = icmp eq i64 %layout.1, 0, !dbg !585
  br i1 %2, label %bb2, label %bb1, !dbg !585

bb2:                                              ; preds = %start
  br label %bb3, !dbg !586

bb1:                                              ; preds = %start
  store ptr %ptr, ptr %ptr.dbg.spill1, align 8, !dbg !587
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill1, metadata !588, metadata !DIExpression()), !dbg !594
  store i64 %layout.1, ptr %layout.dbg.spill2, align 8, !dbg !596
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill2, metadata !593, metadata !DIExpression()), !dbg !597
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill3, align 8, !dbg !596
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill3, metadata !598, metadata !DIExpression()), !dbg !601
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill4, align 8, !dbg !596
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill4, metadata !603, metadata !DIExpression()), !dbg !607
  store i64 %layout.0, ptr %layout.dbg.spill5, align 8, !dbg !596
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !593, metadata !DIExpression()), !dbg !597
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill6, align 8, !dbg !596
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill6, metadata !598, metadata !DIExpression()), !dbg !601
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill7, align 8, !dbg !596
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill7, metadata !603, metadata !DIExpression()), !dbg !607
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !609, metadata !DIExpression()), !dbg !616
  store i64 %layout.0, ptr %_8, align 8, !dbg !618
  %_9 = load i64, ptr %_8, align 8, !dbg !618, !range !619, !noundef !23
  %_10 = icmp uge i64 %_9, 1, !dbg !618
  %_11 = icmp ule i64 %_9, -9223372036854775808, !dbg !618
  %_12 = and i1 %_10, %_11, !dbg !618
  call void @llvm.assume(i1 %_12), !dbg !618
  call void @__rust_dealloc(ptr %ptr, i64 %layout.1, i64 %_9) #13, !dbg !620
  br label %bb3, !dbg !586

bb3:                                              ; preds = %bb1, %bb2
  ret void, !dbg !621
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h7cbe9bbf9d9a22a9E"(ptr align 8 %self) unnamed_addr #2 !dbg !622 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !628, metadata !DIExpression()), !dbg !633
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !631, metadata !DIExpression()), !dbg !634
  store ptr %layout, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !635, metadata !DIExpression()), !dbg !638
  call void @llvm.dbg.declare(metadata ptr %self1, metadata !640, metadata !DIExpression()), !dbg !643
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !659, metadata !DIExpression()), !dbg !665
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !667, metadata !DIExpression()), !dbg !673
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !675, metadata !DIExpression()), !dbg !678
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !667, metadata !DIExpression()), !dbg !673
  call void @llvm.dbg.declare(metadata ptr %unique.dbg.spill, metadata !659, metadata !DIExpression()), !dbg !665
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !629, metadata !DIExpression()), !dbg !680
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !681, metadata !DIExpression()), !dbg !687
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !657, metadata !DIExpression()), !dbg !689
  %ptr = load ptr, ptr %self, align 8, !dbg !690, !nonnull !23, !noundef !23
  store ptr %ptr, ptr %ptr.dbg.spill3, align 8, !dbg !690
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !629, metadata !DIExpression()), !dbg !680
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !681, metadata !DIExpression()), !dbg !687
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !691, metadata !DIExpression()), !dbg !697
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !657, metadata !DIExpression()), !dbg !689
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !699, metadata !DIExpression()), !dbg !705
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !707, metadata !DIExpression()), !dbg !710
  store ptr %ptr, ptr %t.dbg.spill, align 8, !dbg !712
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !713, metadata !DIExpression()), !dbg !722
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !724, metadata !DIExpression()), !dbg !731
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !733, metadata !DIExpression()), !dbg !736
  store i64 4, ptr %1, align 8, !dbg !738
  %_10 = load i64, ptr %1, align 8, !dbg !738, !noundef !23
  store i64 4, ptr %0, align 8, !dbg !739
  %_11 = load i64, ptr %0, align 8, !dbg !739, !noundef !23
  store i64 %_10, ptr %size.dbg.spill, align 8, !dbg !740
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !719, metadata !DIExpression()), !dbg !741
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !742, metadata !DIExpression()), !dbg !749
  store i64 %_11, ptr %align.dbg.spill, align 8, !dbg !740
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !721, metadata !DIExpression()), !dbg !751
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !748, metadata !DIExpression()), !dbg !752
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !753, metadata !DIExpression()), !dbg !759
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !761, metadata !DIExpression()), !dbg !769
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !772, metadata !DIExpression()), !dbg !782
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !784, metadata !DIExpression()), !dbg !790
  %2 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !792
  store i64 %_10, ptr %2, align 8, !dbg !792
  store i64 %_11, ptr %layout, align 8, !dbg !792
  %3 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !793
  %_5 = load i64, ptr %3, align 8, !dbg !793, !noundef !23
  %4 = icmp eq i64 %_5, 0, !dbg !794
  br i1 %4, label %bb3, label %bb1, !dbg !794

bb3:                                              ; preds = %start
  br label %bb4, !dbg !795

bb1:                                              ; preds = %start
  store ptr %ptr, ptr %ptr.dbg.spill4, align 8, !dbg !796
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !797, metadata !DIExpression()), !dbg !803
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !805, metadata !DIExpression()), !dbg !811
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !814, metadata !DIExpression()), !dbg !817
  store ptr %ptr, ptr %self1, align 8, !dbg !819
  %_22 = load ptr, ptr %self1, align 8, !dbg !820, !noundef !23
  store ptr %_22, ptr %ptr.dbg.spill5, align 8, !dbg !820
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !821, metadata !DIExpression()), !dbg !827
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !829, metadata !DIExpression()), !dbg !832
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !834, metadata !DIExpression()), !dbg !838
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !841, metadata !DIExpression()), !dbg !844
  store ptr %_22, ptr %unique, align 8, !dbg !846
  %_27 = load ptr, ptr %unique, align 8, !dbg !847, !noundef !23
  store ptr %_27, ptr %ptr.dbg.spill6, align 8, !dbg !847
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !848, metadata !DIExpression()), !dbg !851
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !853, metadata !DIExpression()), !dbg !857
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !860, metadata !DIExpression()), !dbg !863
  store ptr %_27, ptr %_8, align 8, !dbg !865
  %5 = load ptr, ptr %_8, align 8, !dbg !866, !nonnull !23, !noundef !23
  %6 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !866
  %7 = load i64, ptr %6, align 8, !dbg !866, !range !619, !noundef !23
  %8 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !866
  %9 = load i64, ptr %8, align 8, !dbg !866, !noundef !23
  call void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17hb51ee67335d12bbfE"(ptr align 1 %self, ptr %5, i64 %7, i64 %9), !dbg !866
  br label %bb4, !dbg !795

bb4:                                              ; preds = %bb1, %bb3
  ret void, !dbg !867
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN29c_malloc_rust_box_from_raw_ub4main17hc3649cc23bc35bd2E() unnamed_addr #1 personality ptr @rust_eh_personality !dbg !868 {
start:
  %f.dbg.spill.i = alloca ptr, align 8
  %x.dbg.spill.i = alloca ptr, align 8
  %_0.i = alloca { ptr, ptr }, align 8
  %0 = alloca { ptr, i32 }, align 8
  %p.dbg.spill = alloca ptr, align 8
  %_11 = alloca [1 x { ptr, ptr }], align 8
  %_7 = alloca %"core::fmt::Arguments<'_>", align 8
  %owned = alloca ptr, align 8
  call void @llvm.dbg.declare(metadata ptr %owned, metadata !874, metadata !DIExpression()), !dbg !876
  %p = call ptr @c_alloc_i32(i32 99), !dbg !877
  store ptr %p, ptr %p.dbg.spill, align 8, !dbg !877
  call void @llvm.dbg.declare(metadata ptr %p.dbg.spill, metadata !872, metadata !DIExpression()), !dbg !878
  %_2 = call zeroext i1 @"_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h451e687d8f32406dE"(ptr %p), !dbg !879
  br i1 %_2, label %bb8, label %bb3, !dbg !879

bb3:                                              ; preds = %start
  %1 = call align 4 ptr @"_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17h76aa55bdb951810bE"(ptr %p), !dbg !880
  store ptr %1, ptr %owned, align 8, !dbg !880
  %_15 = load ptr, ptr %owned, align 8, !dbg !881, !noundef !23
  %_17 = ptrtoint ptr %_15 to i64, !dbg !881
  %_20 = and i64 %_17, 3, !dbg !881
  %_21 = icmp eq i64 %_20, 0, !dbg !881
  %2 = call i1 @llvm.expect.i1(i1 %_21, i1 true), !dbg !881
  br i1 %2, label %bb11, label %panic, !dbg !881

bb8:                                              ; preds = %bb7, %start
  ret void, !dbg !882

bb11:                                             ; preds = %bb3
  store ptr %_15, ptr %x.dbg.spill.i, align 8
  call void @llvm.dbg.declare(metadata ptr %x.dbg.spill.i, metadata !883, metadata !DIExpression()), !dbg !891
  call void @llvm.dbg.declare(metadata ptr %x.dbg.spill.i, metadata !893, metadata !DIExpression()), !dbg !903
  store ptr @"_ZN4core3fmt3num3imp52_$LT$impl$u20$core..fmt..Display$u20$for$u20$i32$GT$3fmt17h0f19bf440c123f6dE", ptr %f.dbg.spill.i, align 8, !dbg !905
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill.i, metadata !902, metadata !DIExpression()), !dbg !906
  store ptr %_15, ptr %_0.i, align 8, !dbg !907
  %3 = getelementptr inbounds { ptr, ptr }, ptr %_0.i, i32 0, i32 1, !dbg !907
  store ptr @"_ZN4core3fmt3num3imp52_$LT$impl$u20$core..fmt..Display$u20$for$u20$i32$GT$3fmt17h0f19bf440c123f6dE", ptr %3, align 8, !dbg !907
  %4 = load ptr, ptr %_0.i, align 8, !dbg !908, !nonnull !23, !align !909, !noundef !23
  %5 = getelementptr inbounds { ptr, ptr }, ptr %_0.i, i32 0, i32 1, !dbg !908
  %6 = load ptr, ptr %5, align 8, !dbg !908, !nonnull !23, !noundef !23
  %7 = insertvalue { ptr, ptr } poison, ptr %4, 0, !dbg !908
  %8 = insertvalue { ptr, ptr } %7, ptr %6, 1, !dbg !908
  br label %bb5, !dbg !908

panic:                                            ; preds = %bb3
  call void @_ZN4core9panicking36panic_misaligned_pointer_dereference17h8add9e091ee42c03E(i64 4, i64 %_17, ptr align 8 @alloc_427a6ab645ef5e56849b2581573adcfe) #14, !dbg !881
  unreachable, !dbg !881

bb9:                                              ; preds = %cleanup
  invoke void @"_ZN4core3ptr49drop_in_place$LT$alloc..boxed..Box$LT$i32$GT$$GT$17h53bf2b7856bcb475E"(ptr align 8 %owned) #11
          to label %bb10 unwind label %terminate, !dbg !910

cleanup:                                          ; preds = %bb6, %bb5
  %9 = landingpad { ptr, i32 }
          cleanup
  %10 = extractvalue { ptr, i32 } %9, 0
  %11 = extractvalue { ptr, i32 } %9, 1
  %12 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 0
  store ptr %10, ptr %12, align 8
  %13 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1
  store i32 %11, ptr %13, align 8
  br label %bb9

bb5:                                              ; preds = %bb11
  %_12.0 = extractvalue { ptr, ptr } %8, 0, !dbg !881
  %_12.1 = extractvalue { ptr, ptr } %8, 1, !dbg !881
  %14 = getelementptr inbounds [1 x { ptr, ptr }], ptr %_11, i64 0, i64 0, !dbg !881
  %15 = getelementptr inbounds { ptr, ptr }, ptr %14, i32 0, i32 0, !dbg !881
  store ptr %_12.0, ptr %15, align 8, !dbg !881
  %16 = getelementptr inbounds { ptr, ptr }, ptr %14, i32 0, i32 1, !dbg !881
  store ptr %_12.1, ptr %16, align 8, !dbg !881
  invoke void @_ZN4core3fmt9Arguments6new_v117h23681bdb01b8afabE(ptr sret(%"core::fmt::Arguments<'_>") align 8 %_7, ptr align 8 @alloc_4ed11f17954caf7854f80f02ae34907e, i64 2, ptr align 8 %_11, i64 1)
          to label %bb6 unwind label %cleanup, !dbg !881

bb6:                                              ; preds = %bb5
  invoke void @_ZN3std2io5stdio6_print17hf964adb1e4cac88cE(ptr align 8 %_7)
          to label %bb7 unwind label %cleanup, !dbg !881

bb7:                                              ; preds = %bb6
  call void @"_ZN4core3ptr49drop_in_place$LT$alloc..boxed..Box$LT$i32$GT$$GT$17h53bf2b7856bcb475E"(ptr align 8 %owned), !dbg !910
  br label %bb8, !dbg !910

terminate:                                        ; preds = %bb9
  %17 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %18 = extractvalue { ptr, i32 } %17, 0
  %19 = extractvalue { ptr, i32 } %17, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #12, !dbg !911
  unreachable, !dbg !911

bb10:                                             ; preds = %bb9
  %20 = load ptr, ptr %0, align 8, !dbg !911, !noundef !23
  %21 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !911
  %22 = load i32, ptr %21, align 8, !dbg !911, !noundef !23
  %23 = insertvalue { ptr, i32 } poison, ptr %20, 0, !dbg !911
  %24 = insertvalue { ptr, i32 } %23, i32 %22, 1, !dbg !911
  resume { ptr, i32 } %24, !dbg !911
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

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite)
declare void @llvm.assume(i1 noundef) #6

; Function Attrs: nounwind nonlazybind allockind("free") uwtable
declare void @__rust_dealloc(ptr allocptr, i64, i64) unnamed_addr #7

; Function Attrs: nonlazybind uwtable
declare ptr @c_alloc_i32(i32) unnamed_addr #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare i1 @llvm.expect.i1(i1, i1) #8

; Function Attrs: cold noinline noreturn nounwind nonlazybind uwtable
declare void @_ZN4core9panicking36panic_misaligned_pointer_dereference17h8add9e091ee42c03E(i64, i64, ptr align 8) unnamed_addr #5

; Function Attrs: nonlazybind uwtable
declare void @_ZN3std2io5stdio6_print17hf964adb1e4cac88cE(ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #9 {
top:
  %2 = load volatile i8, ptr @__rustc_debug_gdb_scripts_section__, align 1
  %3 = sext i32 %0 to i64
  %4 = call i64 @_ZN3std2rt10lang_start17h0de647cb1dad55fdE(ptr @_ZN29c_malloc_rust_box_from_raw_ub4main17hc3649cc23bc35bd2E, i64 %3, ptr %1, i8 0)
  %5 = trunc i64 %4 to i32
  ret i32 %5
}

attributes #0 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { cold noinline noreturn nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #5 = { cold noinline noreturn nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #6 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite) }
attributes #7 = { nounwind nonlazybind allockind("free") uwtable "alloc-family"="__rust_alloc" "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #8 = { nocallback nofree nosync nounwind willreturn memory(none) }
attributes #9 = { nonlazybind "target-cpu"="x86-64" }
attributes #10 = { noreturn }
attributes #11 = { noinline }
attributes #12 = { noinline noreturn nounwind }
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
!30 = distinct !DICompileUnit(language: DW_LANG_Rust, file: !31, producer: "clang LLVM (rustc version 1.73.0-nightly (0d95f9132 2023-07-26))", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !32, globals: !112, splitDebugInlining: false)
!31 = !DIFile(filename: "src/main.rs/@/d5za9jb0xdf90cn", directory: "/tmp/project")
!32 = !{!33, !43}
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
!112 = !{!0}
!113 = distinct !DISubprogram(name: "__rust_begin_short_backtrace<fn(), ()>", linkageName: "_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h90b216b8de89e5a2E", scope: !115, file: !114, line: 131, type: !117, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !123, retainedNodes: !119)
!114 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys_common/backtrace.rs", directory: "", checksumkind: CSK_MD5, checksum: "0553836ccb1e2c5bcd0b50f9a33399f2")
!115 = !DINamespace(name: "backtrace", scope: !116)
!116 = !DINamespace(name: "sys_common", scope: !17)
!117 = !DISubroutineType(types: !118)
!118 = !{null, !20}
!119 = !{!120, !121}
!120 = !DILocalVariable(name: "f", arg: 1, scope: !113, file: !114, line: 131, type: !20)
!121 = !DILocalVariable(name: "result", scope: !122, file: !114, line: 135, type: !7, align: 1)
!122 = distinct !DILexicalBlock(scope: !113, file: !114, line: 135, column: 5)
!123 = !{!124, !125}
!124 = !DITemplateTypeParameter(name: "F", type: !20)
!125 = !DITemplateTypeParameter(name: "T", type: !7)
!126 = !DILocalVariable(name: "dummy", scope: !127, file: !128, line: 292, type: !7, align: 1)
!127 = distinct !DISubprogram(name: "black_box<()>", linkageName: "_ZN4core4hint9black_box17h7fd2c4d44cfdc403E", scope: !129, file: !128, line: 292, type: !130, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !133, retainedNodes: !132)
!128 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/hint.rs", directory: "", checksumkind: CSK_MD5, checksum: "abfb30215b829e2044a72c49db9551bc")
!129 = !DINamespace(name: "hint", scope: !36)
!130 = !DISubroutineType(types: !131)
!131 = !{null, !7}
!132 = !{!126}
!133 = !{!125}
!134 = !DILocation(line: 292, column: 27, scope: !127, inlinedAt: !135)
!135 = !DILocation(line: 138, column: 5, scope: !122)
!136 = !DILocation(line: 131, column: 43, scope: !113)
!137 = !DILocation(line: 135, column: 9, scope: !122)
!138 = !DILocation(line: 135, column: 18, scope: !113)
!139 = !DILocation(line: 293, column: 5, scope: !127, inlinedAt: !135)
!140 = !{i32 2142593}
!141 = !DILocation(line: 141, column: 2, scope: !113)
!142 = distinct !DISubprogram(name: "lang_start<()>", linkageName: "_ZN3std2rt10lang_start17h0de647cb1dad55fdE", scope: !16, file: !143, line: 159, type: !144, scopeLine: 159, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !133, retainedNodes: !149)
!143 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/rt.rs", directory: "", checksumkind: CSK_MD5, checksum: "cc84fb732e98226bd431c2a38372d049")
!144 = !DISubroutineType(types: !145)
!145 = !{!146, !20, !146, !147, !37}
!146 = !DIBasicType(name: "isize", size: 64, encoding: DW_ATE_signed)
!147 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const *const u8", baseType: !148, size: 64, align: 64, dwarfAddressSpace: 0)
!148 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const u8", baseType: !37, size: 64, align: 64, dwarfAddressSpace: 0)
!149 = !{!150, !151, !152, !153, !154}
!150 = !DILocalVariable(name: "main", arg: 1, scope: !142, file: !143, line: 160, type: !20)
!151 = !DILocalVariable(name: "argc", arg: 2, scope: !142, file: !143, line: 161, type: !146)
!152 = !DILocalVariable(name: "argv", arg: 3, scope: !142, file: !143, line: 162, type: !147)
!153 = !DILocalVariable(name: "sigpipe", arg: 4, scope: !142, file: !143, line: 163, type: !37)
!154 = !DILocalVariable(name: "v", scope: !155, file: !143, line: 165, type: !146, align: 8)
!155 = distinct !DILexicalBlock(scope: !142, file: !143, line: 165, column: 5)
!156 = !DILocation(line: 160, column: 5, scope: !142)
!157 = !DILocation(line: 161, column: 5, scope: !142)
!158 = !DILocation(line: 162, column: 5, scope: !142)
!159 = !DILocation(line: 163, column: 5, scope: !142)
!160 = !DILocation(line: 166, column: 10, scope: !142)
!161 = !DILocation(line: 165, column: 17, scope: !142)
!162 = !DILocation(line: 165, column: 12, scope: !142)
!163 = !DILocation(line: 165, column: 12, scope: !155)
!164 = !DILocation(line: 172, column: 2, scope: !142)
!165 = distinct !DISubprogram(name: "{closure#0}<()>", linkageName: "_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h14ddc42e3412fb0eE", scope: !15, file: !143, line: 166, type: !166, scopeLine: 166, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !133, retainedNodes: !170)
!166 = !DISubroutineType(types: !167)
!167 = !{!168, !169}
!168 = !DIBasicType(name: "i32", size: 32, encoding: DW_ATE_signed)
!169 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::rt::lang_start::{closure_env#0}<()>", baseType: !14, size: 64, align: 64, dwarfAddressSpace: 0)
!170 = !{!171}
!171 = !DILocalVariable(name: "main", scope: !165, file: !143, line: 160, type: !20, align: 8)
!172 = !DILocation(line: 160, column: 5, scope: !165)
!173 = !DILocation(line: 166, column: 77, scope: !165)
!174 = !DILocation(line: 166, column: 18, scope: !165)
!175 = !DILocalVariable(name: "self", arg: 1, scope: !176, file: !177, line: 1888, type: !178)
!176 = distinct !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217h7bb405ffc3d31623E", scope: !178, file: !177, line: 1888, type: !189, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !191, retainedNodes: !192)
!177 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/process.rs", directory: "", checksumkind: CSK_MD5, checksum: "a3ab41e1c7072c6722e8fac9d4b59562")
!178 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ExitCode", scope: !179, file: !2, size: 8, align: 8, elements: !180, templateParams: !23, identifier: "8536e64df2e8277ae58e7b5ed6b0a094")
!179 = !DINamespace(name: "process", scope: !17)
!180 = !{!181}
!181 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !178, file: !2, baseType: !182, size: 8, align: 8)
!182 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ExitCode", scope: !183, file: !2, size: 8, align: 8, elements: !187, templateParams: !23, identifier: "66c6440b7a4854b9e0d43b251526d08f")
!183 = !DINamespace(name: "process_common", scope: !184)
!184 = !DINamespace(name: "process", scope: !185)
!185 = !DINamespace(name: "unix", scope: !186)
!186 = !DINamespace(name: "sys", scope: !17)
!187 = !{!188}
!188 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !182, file: !2, baseType: !37, size: 8, align: 8)
!189 = !DISubroutineType(types: !190)
!190 = !{!168, !178}
!191 = !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217h7bb405ffc3d31623E", scope: !178, file: !177, line: 1888, type: !189, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!192 = !{!175}
!193 = !DILocation(line: 1888, column: 19, scope: !176, inlinedAt: !194)
!194 = !DILocation(line: 166, column: 92, scope: !165)
!195 = !DILocalVariable(name: "self", scope: !196, file: !197, line: 593, type: !203, align: 8)
!196 = distinct !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217h374d8aa89bc7c621E", scope: !182, file: !197, line: 593, type: !198, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !201, retainedNodes: !202)
!197 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys/unix/process/process_common.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc99ea2d03ef7296b61bb7763bd7a561")
!198 = !DISubroutineType(types: !199)
!199 = !{!168, !200}
!200 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::sys::unix::process::process_common::ExitCode", baseType: !182, size: 64, align: 64, dwarfAddressSpace: 0)
!201 = !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217h374d8aa89bc7c621E", scope: !182, file: !197, line: 593, type: !198, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!202 = !{!195}
!203 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::sys::unix::process::process_common::ExitCode", baseType: !182, size: 64, align: 64, dwarfAddressSpace: 0)
!204 = !DILocation(line: 593, column: 19, scope: !196, inlinedAt: !205)
!205 = !DILocation(line: 1889, column: 16, scope: !176, inlinedAt: !194)
!206 = !DILocation(line: 594, column: 9, scope: !196, inlinedAt: !205)
!207 = !DILocation(line: 166, column: 100, scope: !165)
!208 = distinct !DISubprogram(name: "new_v1", linkageName: "_ZN4core3fmt9Arguments6new_v117h23681bdb01b8afabE", scope: !210, file: !209, line: 307, type: !333, scopeLine: 307, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !335, retainedNodes: !336)
!209 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/fmt/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "1a732c99c57cb2d76a548fb6f43c5e00")
!210 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Arguments", scope: !35, file: !2, size: 384, align: 64, elements: !211, templateParams: !23, identifier: "97b9a7f61519717934f2a78eac135a00")
!211 = !{!212, !223, !268}
!212 = !DIDerivedType(tag: DW_TAG_member, name: "pieces", scope: !210, file: !2, baseType: !213, size: 128, align: 64)
!213 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[&str]", file: !2, size: 128, align: 64, elements: !214, templateParams: !23, identifier: "d76b83877ddcb5cca61caf6bdca727ac")
!214 = !{!215, !222}
!215 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !213, file: !2, baseType: !216, size: 64, align: 64)
!216 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !217, size: 64, align: 64, dwarfAddressSpace: 0)
!217 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&str", file: !2, size: 128, align: 64, elements: !218, templateParams: !23, identifier: "857c99401054bcaa39f98e6e0c6d74b")
!218 = !{!219, !221}
!219 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !217, file: !2, baseType: !220, size: 64, align: 64)
!220 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !37, size: 64, align: 64, dwarfAddressSpace: 0)
!221 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !217, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!222 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !213, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!223 = !DIDerivedType(tag: DW_TAG_member, name: "fmt", scope: !210, file: !2, baseType: !224, size: 128, align: 64, offset: 256)
!224 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<&[core::fmt::rt::Placeholder]>", scope: !225, file: !2, size: 128, align: 64, elements: !226, templateParams: !23, identifier: "e8e6609f47c1871a21c322ffde95a37")
!225 = !DINamespace(name: "option", scope: !36)
!226 = !{!227}
!227 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !224, file: !2, size: 128, align: 64, elements: !228, templateParams: !23, identifier: "37b3b7146198c84b29d3a1b4abdd20a2", discriminator: !267)
!228 = !{!229, !263}
!229 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !227, file: !2, baseType: !230, size: 128, align: 64, extraData: i128 0)
!230 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !224, file: !2, size: 128, align: 64, elements: !23, templateParams: !231, identifier: "af362d272fbf41cd531991b2065d863d")
!231 = !{!232}
!232 = !DITemplateTypeParameter(name: "T", type: !233)
!233 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[core::fmt::rt::Placeholder]", file: !2, size: 128, align: 64, elements: !234, templateParams: !23, identifier: "47fdf0c9a6c2dc8fccd0ffdf39b17f7f")
!234 = !{!235, !262}
!235 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !233, file: !2, baseType: !236, size: 64, align: 64)
!236 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !237, size: 64, align: 64, dwarfAddressSpace: 0)
!237 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Placeholder", scope: !34, file: !2, size: 448, align: 64, elements: !238, templateParams: !23, identifier: "f9e912545d29dfae6e1488e45c7f9b5f")
!238 = !{!239, !240, !242, !243, !245, !261}
!239 = !DIDerivedType(tag: DW_TAG_member, name: "position", scope: !237, file: !2, baseType: !9, size: 64, align: 64, offset: 256)
!240 = !DIDerivedType(tag: DW_TAG_member, name: "fill", scope: !237, file: !2, baseType: !241, size: 32, align: 32, offset: 320)
!241 = !DIBasicType(name: "char", size: 32, encoding: DW_ATE_UTF)
!242 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !237, file: !2, baseType: !33, size: 8, align: 8, offset: 384)
!243 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !237, file: !2, baseType: !244, size: 32, align: 32, offset: 352)
!244 = !DIBasicType(name: "u32", size: 32, encoding: DW_ATE_unsigned)
!245 = !DIDerivedType(tag: DW_TAG_member, name: "precision", scope: !237, file: !2, baseType: !246, size: 128, align: 64)
!246 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Count", scope: !34, file: !2, size: 128, align: 64, elements: !247, templateParams: !23, identifier: "3a9fb453b56e3f0161eaa2682fd5358")
!247 = !{!248}
!248 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !246, file: !2, size: 128, align: 64, elements: !249, templateParams: !23, identifier: "e94ed686e8e2b4d13253476cf17f01cf", discriminator: !260)
!249 = !{!250, !254, !258}
!250 = !DIDerivedType(tag: DW_TAG_member, name: "Is", scope: !248, file: !2, baseType: !251, size: 128, align: 64, extraData: i128 0)
!251 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Is", scope: !246, file: !2, size: 128, align: 64, elements: !252, templateParams: !23, identifier: "b7b8f5e9950d62d71f6841c76dc5d207")
!252 = !{!253}
!253 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !251, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!254 = !DIDerivedType(tag: DW_TAG_member, name: "Param", scope: !248, file: !2, baseType: !255, size: 128, align: 64, extraData: i128 1)
!255 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Param", scope: !246, file: !2, size: 128, align: 64, elements: !256, templateParams: !23, identifier: "72f32259ed65964d4422c58c671182e6")
!256 = !{!257}
!257 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !255, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!258 = !DIDerivedType(tag: DW_TAG_member, name: "Implied", scope: !248, file: !2, baseType: !259, size: 128, align: 64, extraData: i128 2)
!259 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Implied", scope: !246, file: !2, size: 128, align: 64, elements: !23, identifier: "9a8531e399a9185924d7ae905de3eaa5")
!260 = !DIDerivedType(tag: DW_TAG_member, scope: !246, file: !2, baseType: !46, size: 64, align: 64, flags: DIFlagArtificial)
!261 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !237, file: !2, baseType: !246, size: 128, align: 64, offset: 128)
!262 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !233, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!263 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !227, file: !2, baseType: !264, size: 128, align: 64)
!264 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !224, file: !2, size: 128, align: 64, elements: !265, templateParams: !231, identifier: "f7261d75e4e26656401509bb19c411a")
!265 = !{!266}
!266 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !264, file: !2, baseType: !233, size: 128, align: 64)
!267 = !DIDerivedType(tag: DW_TAG_member, scope: !224, file: !2, baseType: !46, size: 64, align: 64, flags: DIFlagArtificial)
!268 = !DIDerivedType(tag: DW_TAG_member, name: "args", scope: !210, file: !2, baseType: !269, size: 128, align: 64, offset: 128)
!269 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[core::fmt::rt::Argument]", file: !2, size: 128, align: 64, elements: !270, templateParams: !23, identifier: "bda6d359ceffb286718417715532258f")
!270 = !{!271, !332}
!271 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !269, file: !2, baseType: !272, size: 64, align: 64)
!272 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !273, size: 64, align: 64, dwarfAddressSpace: 0)
!273 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Argument", scope: !34, file: !2, size: 128, align: 64, elements: !274, templateParams: !23, identifier: "8d158269e4a7bd386dd968e9159c9787")
!274 = !{!275, !279}
!275 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !273, file: !2, baseType: !276, size: 64, align: 64)
!276 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::fmt::rt::{extern#0}::Opaque", baseType: !277, size: 64, align: 64, dwarfAddressSpace: 0)
!277 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Opaque", scope: !278, file: !2, align: 8, elements: !23, identifier: "8a9c2db0a12a902ebdcb0dbeb6c24f71")
!278 = !DINamespace(name: "{extern#0}", scope: !34)
!279 = !DIDerivedType(tag: DW_TAG_member, name: "formatter", scope: !273, file: !2, baseType: !280, size: 64, align: 64, offset: 64)
!280 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "fn(&core::fmt::rt::{extern#0}::Opaque, &mut core::fmt::Formatter) -> core::result::Result<(), core::fmt::Error>", baseType: !281, size: 64, align: 64, dwarfAddressSpace: 0)
!281 = !DISubroutineType(types: !282)
!282 = !{!283, !276, !300}
!283 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<(), core::fmt::Error>", scope: !284, file: !2, size: 8, align: 8, elements: !285, templateParams: !23, identifier: "c16cd1ddb2cfd6554219dea51577a2e8")
!284 = !DINamespace(name: "result", scope: !36)
!285 = !{!286}
!286 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !283, file: !2, size: 8, align: 8, elements: !287, templateParams: !23, identifier: "a4ecf398778c2e848e3c1220a4a76b61", discriminator: !299)
!287 = !{!288, !295}
!288 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !286, file: !2, baseType: !289, size: 8, align: 8, extraData: i128 0)
!289 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !283, file: !2, size: 8, align: 8, elements: !290, templateParams: !292, identifier: "3ffb1052c90972388064fd146e2f8322")
!290 = !{!291}
!291 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !289, file: !2, baseType: !7, align: 8, offset: 8)
!292 = !{!125, !293}
!293 = !DITemplateTypeParameter(name: "E", type: !294)
!294 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Error", scope: !35, file: !2, align: 8, elements: !23, identifier: "fabf462d593cb7323bab87c5ccae99e5")
!295 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !286, file: !2, baseType: !296, size: 8, align: 8, extraData: i128 1)
!296 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !283, file: !2, size: 8, align: 8, elements: !297, templateParams: !292, identifier: "31eded78ee8f6405b3f6b25230fcb7f2")
!297 = !{!298}
!298 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !296, file: !2, baseType: !294, align: 8, offset: 8)
!299 = !DIDerivedType(tag: DW_TAG_member, scope: !283, file: !2, baseType: !37, size: 8, align: 8, flags: DIFlagArtificial)
!300 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut core::fmt::Formatter", baseType: !301, size: 64, align: 64, dwarfAddressSpace: 0)
!301 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Formatter", scope: !35, file: !2, size: 512, align: 64, elements: !302, templateParams: !23, identifier: "24db6a957babfa7ad21e87b629d084b9")
!302 = !{!303, !304, !305, !306, !320, !321}
!303 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !301, file: !2, baseType: !244, size: 32, align: 32, offset: 416)
!304 = !DIDerivedType(tag: DW_TAG_member, name: "fill", scope: !301, file: !2, baseType: !241, size: 32, align: 32, offset: 384)
!305 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !301, file: !2, baseType: !33, size: 8, align: 8, offset: 448)
!306 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !301, file: !2, baseType: !307, size: 128, align: 64)
!307 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<usize>", scope: !225, file: !2, size: 128, align: 64, elements: !308, templateParams: !23, identifier: "373286e49741ea7212c919f559823729")
!308 = !{!309}
!309 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !307, file: !2, size: 128, align: 64, elements: !310, templateParams: !23, identifier: "27282f56e5ac35eac4208dca9d3e9750", discriminator: !319)
!310 = !{!311, !315}
!311 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !309, file: !2, baseType: !312, size: 128, align: 64, extraData: i128 0)
!312 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !307, file: !2, size: 128, align: 64, elements: !23, templateParams: !313, identifier: "940c2d1a2bf03f4fa2ded9c6cfa4dfdb")
!313 = !{!314}
!314 = !DITemplateTypeParameter(name: "T", type: !9)
!315 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !309, file: !2, baseType: !316, size: 128, align: 64, extraData: i128 1)
!316 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !307, file: !2, size: 128, align: 64, elements: !317, templateParams: !313, identifier: "2d2e55d78e19b5a1a3da181652619641")
!317 = !{!318}
!318 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !316, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!319 = !DIDerivedType(tag: DW_TAG_member, scope: !307, file: !2, baseType: !46, size: 64, align: 64, flags: DIFlagArtificial)
!320 = !DIDerivedType(tag: DW_TAG_member, name: "precision", scope: !301, file: !2, baseType: !307, size: 128, align: 64, offset: 128)
!321 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !301, file: !2, baseType: !322, size: 128, align: 64, offset: 256)
!322 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&mut dyn core::fmt::Write", file: !2, size: 128, align: 64, elements: !323, templateParams: !23, identifier: "2bb765ae47838f245a33dd12f32f1c80")
!323 = !{!324, !327}
!324 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !322, file: !2, baseType: !325, size: 64, align: 64)
!325 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !326, size: 64, align: 64, dwarfAddressSpace: 0)
!326 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "dyn core::fmt::Write", file: !2, align: 8, elements: !23, identifier: "14b68421bcc4d310326cdecd9e8b251b")
!327 = !DIDerivedType(tag: DW_TAG_member, name: "vtable", scope: !322, file: !2, baseType: !328, size: 64, align: 64, offset: 64)
!328 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&[usize; 3]", baseType: !329, size: 64, align: 64, dwarfAddressSpace: 0)
!329 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 192, align: 64, elements: !330)
!330 = !{!331}
!331 = !DISubrange(count: 3, lowerBound: 0)
!332 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !269, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!333 = !DISubroutineType(types: !334)
!334 = !{!210, !213, !269}
!335 = !DISubprogram(name: "new_v1", linkageName: "_ZN4core3fmt9Arguments6new_v117h23681bdb01b8afabE", scope: !210, file: !209, line: 307, type: !333, scopeLine: 307, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!336 = !{!337, !338}
!337 = !DILocalVariable(name: "pieces", arg: 1, scope: !208, file: !209, line: 307, type: !213)
!338 = !DILocalVariable(name: "args", arg: 2, scope: !208, file: !209, line: 307, type: !269)
!339 = !DILocation(line: 307, column: 19, scope: !208)
!340 = !DILocation(line: 307, column: 47, scope: !208)
!341 = !DILocation(line: 308, column: 12, scope: !208)
!342 = !DILocation(line: 308, column: 56, scope: !208)
!343 = !DILocation(line: 308, column: 41, scope: !208)
!344 = !{i8 0, i8 2}
!345 = !DILocation(line: 311, column: 34, scope: !208)
!346 = !DILocation(line: 311, column: 9, scope: !208)
!347 = !{i64 8}
!348 = !DILocation(line: 312, column: 6, scope: !208)
!349 = !DILocation(line: 309, column: 20, scope: !208)
!350 = !DILocalVariable(name: "pieces", arg: 1, scope: !351, file: !209, line: 297, type: !213)
!351 = distinct !DISubprogram(name: "new_const", linkageName: "_ZN4core3fmt9Arguments9new_const17ha10a3bcba66aa5f9E", scope: !210, file: !209, line: 297, type: !352, scopeLine: 297, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !354, retainedNodes: !355)
!352 = !DISubroutineType(types: !353)
!353 = !{!210, !213}
!354 = !DISubprogram(name: "new_const", linkageName: "_ZN4core3fmt9Arguments9new_const17ha10a3bcba66aa5f9E", scope: !210, file: !209, line: 297, type: !352, scopeLine: 297, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!355 = !{!350}
!356 = !DILocation(line: 297, column: 28, scope: !351, inlinedAt: !357)
!357 = !DILocation(line: 61, column: 38, scope: !358)
!358 = !DILexicalBlockFile(scope: !208, file: !359, discriminator: 0)
!359 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/panic.rs", directory: "", checksumkind: CSK_MD5, checksum: "0e4b0a839cf76d301cd91e0b8d8296bd")
!360 = !DILocation(line: 301, column: 34, scope: !351, inlinedAt: !357)
!361 = !DILocation(line: 301, column: 9, scope: !351, inlinedAt: !357)
!362 = !DILocation(line: 309, column: 13, scope: !208)
!363 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h7306ed4faebc98eeE", scope: !365, file: !364, line: 250, type: !368, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !374, retainedNodes: !371)
!364 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ops/function.rs", directory: "", checksumkind: CSK_MD5, checksum: "cfb73adf0f4bb6df3856d6eaf613e707")
!365 = !DINamespace(name: "FnOnce", scope: !366)
!366 = !DINamespace(name: "function", scope: !367)
!367 = !DINamespace(name: "ops", scope: !36)
!368 = !DISubroutineType(types: !369)
!369 = !{!168, !370}
!370 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::rt::lang_start::{closure_env#0}<()>", baseType: !14, size: 64, align: 64, dwarfAddressSpace: 0)
!371 = !{!372, !373}
!372 = !DILocalVariable(arg: 1, scope: !363, file: !364, line: 250, type: !370)
!373 = !DILocalVariable(arg: 2, scope: !363, file: !364, line: 250, type: !7)
!374 = !{!375, !376}
!375 = !DITemplateTypeParameter(name: "Self", type: !14)
!376 = !DITemplateTypeParameter(name: "Args", type: !7)
!377 = !DILocation(line: 250, column: 5, scope: !363)
!378 = distinct !DISubprogram(name: "call_once<fn(), ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17h0e8ee378dbf61c71E", scope: !365, file: !364, line: 250, type: !117, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !382, retainedNodes: !379)
!379 = !{!380, !381}
!380 = !DILocalVariable(arg: 1, scope: !378, file: !364, line: 250, type: !20)
!381 = !DILocalVariable(arg: 2, scope: !378, file: !364, line: 250, type: !7)
!382 = !{!383, !376}
!383 = !DITemplateTypeParameter(name: "Self", type: !20)
!384 = !DILocation(line: 250, column: 5, scope: !378)
!385 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17hb643f43753beb482E", scope: !365, file: !364, line: 250, type: !386, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !374, retainedNodes: !388)
!386 = !DISubroutineType(types: !387)
!387 = !{!168, !14}
!388 = !{!389, !390}
!389 = !DILocalVariable(arg: 1, scope: !385, file: !364, line: 250, type: !14)
!390 = !DILocalVariable(arg: 2, scope: !385, file: !364, line: 250, type: !7)
!391 = !DILocation(line: 250, column: 5, scope: !385)
!392 = distinct !DISubprogram(name: "drop_in_place<alloc::boxed::Box<i32, alloc::alloc::Global>>", linkageName: "_ZN4core3ptr49drop_in_place$LT$alloc..boxed..Box$LT$i32$GT$$GT$17h53bf2b7856bcb475E", scope: !45, file: !393, line: 497, type: !394, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !400, retainedNodes: !398)
!393 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "dfdd5a2e45dc68ca91fd8b633881a6d6")
!394 = !DISubroutineType(types: !395)
!395 = !{null, !396}
!396 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::boxed::Box<i32, alloc::alloc::Global>", baseType: !397, size: 64, align: 64, dwarfAddressSpace: 0)
!397 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "alloc::boxed::Box<i32, alloc::alloc::Global>", baseType: !168, size: 64, align: 64, dwarfAddressSpace: 0)
!398 = !{!399}
!399 = !DILocalVariable(arg: 1, scope: !392, file: !393, line: 497, type: !396)
!400 = !{!401}
!401 = !DITemplateTypeParameter(name: "T", type: !397)
!402 = !DILocation(line: 497, column: 1, scope: !392)
!403 = distinct !DISubprogram(name: "is_null<i32>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h451e687d8f32406dE", scope: !405, file: !404, line: 34, type: !407, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !413, retainedNodes: !411)
!404 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mut_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "eda7c59918c57fd8d0dc6c8dafe7fdbe")
!405 = !DINamespace(name: "{impl#0}", scope: !406)
!406 = !DINamespace(name: "mut_ptr", scope: !45)
!407 = !DISubroutineType(types: !408)
!408 = !{!409, !410}
!409 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!410 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut i32", baseType: !168, size: 64, align: 64, dwarfAddressSpace: 0)
!411 = !{!412}
!412 = !DILocalVariable(name: "self", arg: 1, scope: !403, file: !404, line: 34, type: !410)
!413 = !{!414}
!414 = !DITemplateTypeParameter(name: "T", type: !168)
!415 = !DILocation(line: 34, column: 26, scope: !403)
!416 = !DILocation(line: 51, column: 37, scope: !403)
!417 = !DILocalVariable(name: "ptr", arg: 1, scope: !418, file: !404, line: 36, type: !422)
!418 = distinct !DISubprogram(name: "runtime_impl", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null12runtime_impl17h579b69fe0e2d367cE", scope: !419, file: !404, line: 36, type: !420, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !423)
!419 = !DINamespace(name: "is_null", scope: !405)
!420 = !DISubroutineType(types: !421)
!421 = !{!409, !422}
!422 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut u8", baseType: !37, size: 64, align: 64, dwarfAddressSpace: 0)
!423 = !{!417}
!424 = !DILocation(line: 36, column: 25, scope: !418, inlinedAt: !425)
!425 = !DILocation(line: 51, column: 18, scope: !403)
!426 = !DILocalVariable(name: "self", arg: 1, scope: !427, file: !404, line: 210, type: !422)
!427 = distinct !DISubprogram(name: "addr<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4addr17h646027a353ee3ebdE", scope: !405, file: !404, line: 210, type: !428, scopeLine: 210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !431, retainedNodes: !430)
!428 = !DISubroutineType(types: !429)
!429 = !{!9, !422}
!430 = !{!426}
!431 = !{!432}
!432 = !DITemplateTypeParameter(name: "T", type: !37)
!433 = !DILocation(line: 210, column: 17, scope: !427, inlinedAt: !434)
!434 = !DILocation(line: 37, column: 17, scope: !418, inlinedAt: !425)
!435 = !DILocalVariable(name: "self", arg: 1, scope: !436, file: !404, line: 58, type: !422)
!436 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h999b1c7df93b8aa3E", scope: !405, file: !404, line: 58, type: !437, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !441, retainedNodes: !440)
!437 = !DISubroutineType(types: !438)
!438 = !{!439, !422}
!439 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut ()", baseType: !7, size: 64, align: 64, dwarfAddressSpace: 0)
!440 = !{!435}
!441 = !{!432, !442}
!442 = !DITemplateTypeParameter(name: "U", type: !7)
!443 = !DILocation(line: 58, column: 26, scope: !436, inlinedAt: !444)
!444 = !DILocation(line: 214, column: 38, scope: !427, inlinedAt: !434)
!445 = !DILocation(line: 214, column: 18, scope: !427, inlinedAt: !434)
!446 = !DILocation(line: 37, column: 13, scope: !418, inlinedAt: !425)
!447 = !DILocation(line: 52, column: 6, scope: !403)
!448 = distinct !DISubprogram(name: "drop_in_place<std::rt::lang_start::{closure_env#0}<()>>", linkageName: "_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hd3d2715f34e33ea3E", scope: !45, file: !393, line: 497, type: !449, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !453, retainedNodes: !451)
!449 = !DISubroutineType(types: !450)
!450 = !{null, !370}
!451 = !{!452}
!452 = !DILocalVariable(arg: 1, scope: !448, file: !393, line: 497, type: !370)
!453 = !{!454}
!454 = !DITemplateTypeParameter(name: "T", type: !14)
!455 = !DILocation(line: 497, column: 1, scope: !448)
!456 = distinct !DISubprogram(name: "report", linkageName: "_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h79dfa844ecab67a3E", scope: !457, file: !177, line: 2252, type: !458, scopeLine: 2252, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !460)
!457 = !DINamespace(name: "{impl#53}", scope: !179)
!458 = !DISubroutineType(types: !459)
!459 = !{!178, !7}
!460 = !{!461, !462}
!461 = !DILocalVariable(name: "self", scope: !456, file: !177, line: 2252, type: !7, align: 1)
!462 = !DILocalVariable(arg: 1, scope: !456, file: !177, line: 2252, type: !7)
!463 = !DILocation(line: 2252, column: 15, scope: !456)
!464 = !DILocation(line: 2254, column: 6, scope: !456)
!465 = distinct !DISubprogram(name: "from_raw<i32>", linkageName: "_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17h76aa55bdb951810bE", scope: !467, file: !466, line: 950, type: !470, scopeLine: 950, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !413, retainedNodes: !472)
!466 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/boxed.rs", directory: "", checksumkind: CSK_MD5, checksum: "220b829ed773aa995e7e1275cc5f1b0b")
!467 = !DINamespace(name: "{impl#6}", scope: !468)
!468 = !DINamespace(name: "boxed", scope: !469)
!469 = !DINamespace(name: "alloc", scope: null)
!470 = !DISubroutineType(types: !471)
!471 = !{!397, !410}
!472 = !{!473}
!473 = !DILocalVariable(name: "raw", arg: 1, scope: !465, file: !466, line: 950, type: !410)
!474 = !DILocalVariable(name: "alloc", scope: !475, file: !466, line: 1006, type: !479, align: 1)
!475 = distinct !DISubprogram(name: "from_raw_in<i32, alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$11from_raw_in17hebe697c19335f1b0E", scope: !476, file: !466, line: 1006, type: !477, scopeLine: 1006, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !483, retainedNodes: !481)
!476 = !DINamespace(name: "{impl#7}", scope: !468)
!477 = !DISubroutineType(types: !478)
!478 = !{!397, !410, !479}
!479 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Global", scope: !480, file: !2, align: 8, elements: !23, identifier: "88df75db01bbb9c13c65e01a4721ecc")
!480 = !DINamespace(name: "alloc", scope: !469)
!481 = !{!482, !474}
!482 = !DILocalVariable(name: "raw", arg: 1, scope: !475, file: !466, line: 1006, type: !410)
!483 = !{!414, !484}
!484 = !DITemplateTypeParameter(name: "A", type: !479)
!485 = !DILocation(line: 1006, column: 50, scope: !475, inlinedAt: !486)
!486 = !DILocation(line: 951, column: 18, scope: !465)
!487 = !DILocation(line: 950, column: 28, scope: !465)
!488 = !DILocation(line: 1006, column: 37, scope: !475, inlinedAt: !486)
!489 = !DILocalVariable(name: "ptr", arg: 1, scope: !490, file: !491, line: 88, type: !410)
!490 = distinct !DISubprogram(name: "new_unchecked<i32>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h166545d51a7467f2E", scope: !492, file: !491, line: 88, type: !504, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !413, declaration: !506, retainedNodes: !507)
!491 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/unique.rs", directory: "", checksumkind: CSK_MD5, checksum: "b03d94b280bcfecff8d78a47d618956e")
!492 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<i32>", scope: !493, file: !2, size: 64, align: 64, elements: !494, templateParams: !413, identifier: "c222263e22048a972f7c18ab2c1d10f2")
!493 = !DINamespace(name: "unique", scope: !45)
!494 = !{!495, !501}
!495 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !492, file: !2, baseType: !496, size: 64, align: 64)
!496 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<i32>", scope: !497, file: !2, size: 64, align: 64, elements: !498, templateParams: !413, identifier: "8e222a0bc9027629c1cb3805649c2e9a")
!497 = !DINamespace(name: "non_null", scope: !45)
!498 = !{!499}
!499 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !496, file: !2, baseType: !500, size: 64, align: 64)
!500 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const i32", baseType: !168, size: 64, align: 64, dwarfAddressSpace: 0)
!501 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !492, file: !2, baseType: !502, align: 8)
!502 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<i32>", scope: !503, file: !2, align: 8, elements: !23, templateParams: !413, identifier: "90d0a5a9d0f1bceed755af52530aff68")
!503 = !DINamespace(name: "marker", scope: !36)
!504 = !DISubroutineType(types: !505)
!505 = !{!492, !410}
!506 = !DISubprogram(name: "new_unchecked<i32>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h166545d51a7467f2E", scope: !492, file: !491, line: 88, type: !504, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !413)
!507 = !{!489}
!508 = !DILocation(line: 88, column: 39, scope: !490, inlinedAt: !509)
!509 = !DILocation(line: 1007, column: 22, scope: !475, inlinedAt: !486)
!510 = !DILocalVariable(name: "ptr", arg: 1, scope: !511, file: !512, line: 197, type: !410)
!511 = distinct !DISubprogram(name: "new_unchecked<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h12229e0beaab66e9E", scope: !496, file: !512, line: 197, type: !513, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !413, declaration: !515, retainedNodes: !516)
!512 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/non_null.rs", directory: "", checksumkind: CSK_MD5, checksum: "40b742b4ed978e8adca19e7a6eff23dc")
!513 = !DISubroutineType(types: !514)
!514 = !{!496, !410}
!515 = !DISubprogram(name: "new_unchecked<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h12229e0beaab66e9E", scope: !496, file: !512, line: 197, type: !513, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !413)
!516 = !{!510}
!517 = !DILocation(line: 197, column: 39, scope: !511, inlinedAt: !518)
!518 = !DILocation(line: 90, column: 36, scope: !490, inlinedAt: !509)
!519 = !DILocalVariable(name: "ptr", arg: 1, scope: !520, file: !512, line: 200, type: !410)
!520 = !DILexicalBlockFile(scope: !521, file: !512, discriminator: 0)
!521 = distinct !DISubprogram(name: "runtime<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h6ef44c143fca7ca8E", scope: !523, file: !522, line: 2507, type: !525, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !413, retainedNodes: !527)
!522 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/intrinsics.rs", directory: "", checksumkind: CSK_MD5, checksum: "7539ce1ad5cc4da50c7ebea7f944cff0")
!523 = !DINamespace(name: "new_unchecked", scope: !524)
!524 = !DINamespace(name: "{impl#3}", scope: !497)
!525 = !DISubroutineType(types: !526)
!526 = !{null, !410}
!527 = !{!519}
!528 = !DILocation(line: 200, column: 13, scope: !520, inlinedAt: !529)
!529 = !DILocation(line: 2519, column: 13, scope: !530, inlinedAt: !518)
!530 = !DILexicalBlockFile(scope: !511, file: !522, discriminator: 0)
!531 = !DILocalVariable(name: "self", arg: 1, scope: !532, file: !404, line: 34, type: !410)
!532 = distinct !DISubprogram(name: "is_null<i32>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h451e687d8f32406dE", scope: !405, file: !404, line: 34, type: !407, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !413, retainedNodes: !533)
!533 = !{!531}
!534 = !DILocation(line: 34, column: 26, scope: !532, inlinedAt: !535)
!535 = !DILocation(line: 200, column: 138, scope: !520, inlinedAt: !529)
!536 = !DILocation(line: 201, column: 13, scope: !511, inlinedAt: !518)
!537 = !DILocation(line: 90, column: 18, scope: !490, inlinedAt: !509)
!538 = !DILocation(line: 1007, column: 9, scope: !475, inlinedAt: !486)
!539 = !DILocation(line: 952, column: 6, scope: !465)
!540 = !{i64 4}
!541 = distinct !DISubprogram(name: "deallocate", linkageName: "_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17hb51ee67335d12bbfE", scope: !543, file: !542, line: 250, type: !544, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !559)
!542 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/alloc.rs", directory: "", checksumkind: CSK_MD5, checksum: "32e6a138584dd961a3642ece9b031484")
!543 = !DINamespace(name: "{impl#1}", scope: !480)
!544 = !DISubroutineType(types: !545)
!545 = !{null, !546, !547, !550}
!546 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::alloc::Global", baseType: !479, size: 64, align: 64, dwarfAddressSpace: 0)
!547 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<u8>", scope: !497, file: !2, size: 64, align: 64, elements: !548, templateParams: !431, identifier: "90e58bc23055dca9c3925004006e86")
!548 = !{!549}
!549 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !547, file: !2, baseType: !148, size: 64, align: 64)
!550 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Layout", scope: !551, file: !2, size: 128, align: 64, elements: !553, templateParams: !23, identifier: "e572e2d8e4a66b3b4c62801a14a42022")
!551 = !DINamespace(name: "layout", scope: !552)
!552 = !DINamespace(name: "alloc", scope: !36)
!553 = !{!554, !555}
!554 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !550, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!555 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !550, file: !2, baseType: !556, size: 64, align: 64)
!556 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Alignment", scope: !44, file: !2, size: 64, align: 64, elements: !557, templateParams: !23, identifier: "53e7465057f5059f4d4815ecaef0aed4")
!557 = !{!558}
!558 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !556, file: !2, baseType: !43, size: 64, align: 64)
!559 = !{!560, !561, !562}
!560 = !DILocalVariable(name: "self", arg: 1, scope: !541, file: !542, line: 250, type: !546)
!561 = !DILocalVariable(name: "ptr", arg: 2, scope: !541, file: !542, line: 250, type: !547)
!562 = !DILocalVariable(name: "layout", arg: 3, scope: !541, file: !542, line: 250, type: !550)
!563 = !DILocation(line: 250, column: 26, scope: !541)
!564 = !DILocation(line: 250, column: 33, scope: !541)
!565 = !DILocalVariable(name: "self", arg: 1, scope: !566, file: !512, line: 325, type: !547)
!566 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h2bb085256d42f1e2E", scope: !547, file: !512, line: 325, type: !567, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !431, declaration: !569, retainedNodes: !570)
!567 = !DISubroutineType(types: !568)
!568 = !{!422, !547}
!569 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h2bb085256d42f1e2E", scope: !547, file: !512, line: 325, type: !567, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !431)
!570 = !{!565}
!571 = !DILocation(line: 325, column: 25, scope: !566, inlinedAt: !572)
!572 = !DILocation(line: 254, column: 34, scope: !541)
!573 = !DILocation(line: 250, column: 51, scope: !541)
!574 = !DILocalVariable(name: "self", arg: 1, scope: !575, file: !576, line: 128, type: !582)
!575 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h57a86ad9677d27deE", scope: !550, file: !576, line: 128, type: !577, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !580, retainedNodes: !581)
!576 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/alloc/layout.rs", directory: "", checksumkind: CSK_MD5, checksum: "d613bdab018a93b8c272cd9c9695c075")
!577 = !DISubroutineType(types: !578)
!578 = !{!9, !579}
!579 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::alloc::layout::Layout", baseType: !550, size: 64, align: 64, dwarfAddressSpace: 0)
!580 = !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h57a86ad9677d27deE", scope: !550, file: !576, line: 128, type: !577, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!581 = !{!574}
!582 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::alloc::layout::Layout", baseType: !550, size: 64, align: 64, dwarfAddressSpace: 0)
!583 = !DILocation(line: 128, column: 23, scope: !575, inlinedAt: !584)
!584 = !DILocation(line: 251, column: 19, scope: !541)
!585 = !DILocation(line: 251, column: 12, scope: !541)
!586 = !DILocation(line: 251, column: 9, scope: !541)
!587 = !DILocation(line: 326, column: 9, scope: !566, inlinedAt: !572)
!588 = !DILocalVariable(name: "ptr", arg: 1, scope: !589, file: !542, line: 116, type: !422)
!589 = distinct !DISubprogram(name: "dealloc", linkageName: "_ZN5alloc5alloc7dealloc17h77fe069c3afb56ffE", scope: !480, file: !542, line: 116, type: !590, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !592)
!590 = !DISubroutineType(types: !591)
!591 = !{null, !422, !550}
!592 = !{!588, !593}
!593 = !DILocalVariable(name: "layout", scope: !589, file: !542, line: 116, type: !550, align: 8)
!594 = !DILocation(line: 116, column: 23, scope: !589, inlinedAt: !595)
!595 = !DILocation(line: 254, column: 22, scope: !541)
!596 = !DILocation(line: 254, column: 44, scope: !541)
!597 = !DILocation(line: 116, column: 37, scope: !589, inlinedAt: !595)
!598 = !DILocalVariable(name: "self", scope: !599, file: !576, line: 128, type: !582, align: 8)
!599 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h57a86ad9677d27deE", scope: !550, file: !576, line: 128, type: !577, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !580, retainedNodes: !600)
!600 = !{!598}
!601 = !DILocation(line: 128, column: 23, scope: !599, inlinedAt: !602)
!602 = !DILocation(line: 117, column: 41, scope: !589, inlinedAt: !595)
!603 = !DILocalVariable(name: "self", scope: !604, file: !576, line: 139, type: !582, align: 8)
!604 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17hb16aae8a8ef61300E", scope: !550, file: !576, line: 139, type: !577, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !605, retainedNodes: !606)
!605 = !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17hb16aae8a8ef61300E", scope: !550, file: !576, line: 139, type: !577, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!606 = !{!603}
!607 = !DILocation(line: 139, column: 24, scope: !604, inlinedAt: !608)
!608 = !DILocation(line: 117, column: 56, scope: !589, inlinedAt: !595)
!609 = !DILocalVariable(name: "self", arg: 1, scope: !610, file: !611, line: 95, type: !556)
!610 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h4f760aeb15f91639E", scope: !556, file: !611, line: 95, type: !612, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !614, retainedNodes: !615)
!611 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/alignment.rs", directory: "", checksumkind: CSK_MD5, checksum: "09998dabf99f2d06bc79b524351f25b6")
!612 = !DISubroutineType(types: !613)
!613 = !{!9, !556}
!614 = !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h4f760aeb15f91639E", scope: !556, file: !611, line: 95, type: !612, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!615 = !{!609}
!616 = !DILocation(line: 95, column: 27, scope: !610, inlinedAt: !617)
!617 = !DILocation(line: 140, column: 20, scope: !604, inlinedAt: !608)
!618 = !DILocation(line: 96, column: 9, scope: !610, inlinedAt: !617)
!619 = !{i64 1, i64 -9223372036854775807}
!620 = !DILocation(line: 117, column: 14, scope: !589, inlinedAt: !595)
!621 = !DILocation(line: 256, column: 6, scope: !541)
!622 = distinct !DISubprogram(name: "drop<i32, alloc::alloc::Global>", linkageName: "_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h7cbe9bbf9d9a22a9E", scope: !623, file: !466, line: 1227, type: !624, scopeLine: 1227, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !483, retainedNodes: !627)
!623 = !DINamespace(name: "{impl#8}", scope: !468)
!624 = !DISubroutineType(types: !625)
!625 = !{null, !626}
!626 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::boxed::Box<i32, alloc::alloc::Global>", baseType: !397, size: 64, align: 64, dwarfAddressSpace: 0)
!627 = !{!628, !629, !631}
!628 = !DILocalVariable(name: "self", arg: 1, scope: !622, file: !466, line: 1227, type: !626)
!629 = !DILocalVariable(name: "ptr", scope: !630, file: !466, line: 1230, type: !492, align: 8)
!630 = distinct !DILexicalBlock(scope: !622, file: !466, line: 1230, column: 9)
!631 = !DILocalVariable(name: "layout", scope: !632, file: !466, line: 1233, type: !550, align: 8)
!632 = distinct !DILexicalBlock(scope: !630, file: !466, line: 1233, column: 13)
!633 = !DILocation(line: 1227, column: 13, scope: !622)
!634 = !DILocation(line: 1233, column: 17, scope: !632)
!635 = !DILocalVariable(name: "self", arg: 1, scope: !636, file: !576, line: 128, type: !582)
!636 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h57a86ad9677d27deE", scope: !550, file: !576, line: 128, type: !577, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !580, retainedNodes: !637)
!637 = !{!635}
!638 = !DILocation(line: 128, column: 23, scope: !636, inlinedAt: !639)
!639 = !DILocation(line: 1234, column: 23, scope: !632)
!640 = !DILocalVariable(name: "self", arg: 1, scope: !641, file: !512, line: 325, type: !547)
!641 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h2bb085256d42f1e2E", scope: !547, file: !512, line: 325, type: !567, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !431, declaration: !569, retainedNodes: !642)
!642 = !{!640}
!643 = !DILocation(line: 325, column: 25, scope: !641, inlinedAt: !644)
!644 = !DILocation(line: 142, column: 60, scope: !645, inlinedAt: !658)
!645 = distinct !DISubprogram(name: "cast<i32, u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17hb47e54ed8912ccf4E", scope: !492, file: !491, line: 139, type: !646, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !654, declaration: !653, retainedNodes: !656)
!646 = !DISubroutineType(types: !647)
!647 = !{!648, !492}
!648 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<u8>", scope: !493, file: !2, size: 64, align: 64, elements: !649, templateParams: !431, identifier: "9f4a21bc1f200edf4d7a824b1100c8dd")
!649 = !{!650, !651}
!650 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !648, file: !2, baseType: !547, size: 64, align: 64)
!651 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !648, file: !2, baseType: !652, align: 8)
!652 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<u8>", scope: !503, file: !2, align: 8, elements: !23, templateParams: !431, identifier: "74c925ef05305f202bb19a00dc87a715")
!653 = !DISubprogram(name: "cast<i32, u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17hb47e54ed8912ccf4E", scope: !492, file: !491, line: 139, type: !646, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !654)
!654 = !{!414, !655}
!655 = !DITemplateTypeParameter(name: "U", type: !37)
!656 = !{!657}
!657 = !DILocalVariable(name: "self", scope: !645, file: !491, line: 139, type: !492, align: 8)
!658 = !DILocation(line: 1235, column: 50, scope: !632)
!659 = !DILocalVariable(name: "unique", scope: !660, file: !512, line: 796, type: !648, align: 8)
!660 = distinct !DISubprogram(name: "from<u8>", linkageName: "_ZN119_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..unique..Unique$LT$T$GT$$GT$$GT$4from17h842ca77cf6ecc7faE", scope: !661, file: !512, line: 796, type: !662, scopeLine: 796, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !431, retainedNodes: !664)
!661 = !DINamespace(name: "{impl#16}", scope: !497)
!662 = !DISubroutineType(types: !663)
!663 = !{!547, !648}
!664 = !{!659}
!665 = !DILocation(line: 796, column: 13, scope: !660, inlinedAt: !666)
!666 = !DILocation(line: 1235, column: 35, scope: !632)
!667 = !DILocalVariable(name: "self", scope: !668, file: !491, line: 106, type: !648, align: 8)
!668 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h588a765b1f0ec723E", scope: !648, file: !491, line: 106, type: !669, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !431, declaration: !671, retainedNodes: !672)
!669 = !DISubroutineType(types: !670)
!670 = !{!422, !648}
!671 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h588a765b1f0ec723E", scope: !648, file: !491, line: 106, type: !669, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !431)
!672 = !{!667}
!673 = !DILocation(line: 106, column: 25, scope: !668, inlinedAt: !674)
!674 = !DILocation(line: 799, column: 48, scope: !660, inlinedAt: !666)
!675 = !DILocalVariable(name: "self", arg: 1, scope: !676, file: !512, line: 325, type: !547)
!676 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h2bb085256d42f1e2E", scope: !547, file: !512, line: 325, type: !567, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !431, declaration: !569, retainedNodes: !677)
!677 = !{!675}
!678 = !DILocation(line: 325, column: 25, scope: !676, inlinedAt: !679)
!679 = !DILocation(line: 107, column: 22, scope: !668, inlinedAt: !674)
!680 = !DILocation(line: 1230, column: 13, scope: !630)
!681 = !DILocalVariable(name: "self", scope: !682, file: !491, line: 106, type: !492, align: 8)
!682 = distinct !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hf171215def1eb6e7E", scope: !492, file: !491, line: 106, type: !683, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !413, declaration: !685, retainedNodes: !686)
!683 = !DISubroutineType(types: !684)
!684 = !{!410, !492}
!685 = !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hf171215def1eb6e7E", scope: !492, file: !491, line: 106, type: !683, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !413)
!686 = !{!681}
!687 = !DILocation(line: 106, column: 25, scope: !682, inlinedAt: !688)
!688 = !DILocation(line: 1233, column: 52, scope: !630)
!689 = !DILocation(line: 139, column: 26, scope: !645, inlinedAt: !658)
!690 = !DILocation(line: 1230, column: 19, scope: !622)
!691 = !DILocalVariable(name: "self", arg: 1, scope: !692, file: !512, line: 325, type: !496)
!692 = distinct !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h57ce7d23a5bb564eE", scope: !496, file: !512, line: 325, type: !693, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !413, declaration: !695, retainedNodes: !696)
!693 = !DISubroutineType(types: !694)
!694 = !{!410, !496}
!695 = !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h57ce7d23a5bb564eE", scope: !496, file: !512, line: 325, type: !693, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !413)
!696 = !{!691}
!697 = !DILocation(line: 325, column: 25, scope: !692, inlinedAt: !698)
!698 = !DILocation(line: 107, column: 22, scope: !682, inlinedAt: !688)
!699 = !DILocalVariable(name: "self", arg: 1, scope: !700, file: !512, line: 448, type: !496)
!700 = distinct !DISubprogram(name: "cast<i32, u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h613285e1a5a7ec93E", scope: !496, file: !512, line: 448, type: !701, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !654, declaration: !703, retainedNodes: !704)
!701 = !DISubroutineType(types: !702)
!702 = !{!547, !496}
!703 = !DISubprogram(name: "cast<i32, u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h613285e1a5a7ec93E", scope: !496, file: !512, line: 448, type: !701, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !654)
!704 = !{!699}
!705 = !DILocation(line: 448, column: 26, scope: !700, inlinedAt: !706)
!706 = !DILocation(line: 142, column: 53, scope: !645, inlinedAt: !658)
!707 = !DILocalVariable(name: "self", arg: 1, scope: !708, file: !512, line: 325, type: !496)
!708 = distinct !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h57ce7d23a5bb564eE", scope: !496, file: !512, line: 325, type: !693, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !413, declaration: !695, retainedNodes: !709)
!709 = !{!707}
!710 = !DILocation(line: 325, column: 25, scope: !708, inlinedAt: !711)
!711 = !DILocation(line: 450, column: 46, scope: !700, inlinedAt: !706)
!712 = !DILocation(line: 1233, column: 48, scope: !630)
!713 = !DILocalVariable(name: "t", arg: 1, scope: !714, file: !576, line: 197, type: !500)
!714 = distinct !DISubprogram(name: "for_value_raw<i32>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17hc61d82228cc41393E", scope: !550, file: !576, line: 197, type: !715, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !413, declaration: !717, retainedNodes: !718)
!715 = !DISubroutineType(types: !716)
!716 = !{!550, !500}
!717 = !DISubprogram(name: "for_value_raw<i32>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17hc61d82228cc41393E", scope: !550, file: !576, line: 197, type: !715, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !413)
!718 = !{!713, !719, !721}
!719 = !DILocalVariable(name: "size", scope: !720, file: !576, line: 199, type: !9, align: 8)
!720 = distinct !DILexicalBlock(scope: !714, file: !576, line: 199, column: 9)
!721 = !DILocalVariable(name: "align", scope: !720, file: !576, line: 199, type: !9, align: 8)
!722 = !DILocation(line: 197, column: 50, scope: !714, inlinedAt: !723)
!723 = !DILocation(line: 1233, column: 26, scope: !630)
!724 = !DILocalVariable(name: "val", arg: 1, scope: !725, file: !726, line: 392, type: !500)
!725 = distinct !DISubprogram(name: "size_of_val_raw<i32>", linkageName: "_ZN4core3mem15size_of_val_raw17h601084368ac6a081E", scope: !727, file: !726, line: 392, type: !728, scopeLine: 392, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !413, retainedNodes: !730)
!726 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "649b5410b75659e664abe347c740dcc3")
!727 = !DINamespace(name: "mem", scope: !36)
!728 = !DISubroutineType(types: !729)
!729 = !{!9, !500}
!730 = !{!724}
!731 = !DILocation(line: 392, column: 48, scope: !725, inlinedAt: !732)
!732 = !DILocation(line: 199, column: 39, scope: !714, inlinedAt: !723)
!733 = !DILocalVariable(name: "val", arg: 1, scope: !734, file: !726, line: 534, type: !500)
!734 = distinct !DISubprogram(name: "align_of_val_raw<i32>", linkageName: "_ZN4core3mem16align_of_val_raw17h78c0ace71c1b2fc8E", scope: !727, file: !726, line: 534, type: !728, scopeLine: 534, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !413, retainedNodes: !735)
!735 = !{!733}
!736 = !DILocation(line: 534, column: 49, scope: !734, inlinedAt: !737)
!737 = !DILocation(line: 199, column: 64, scope: !714, inlinedAt: !723)
!738 = !DILocation(line: 394, column: 14, scope: !725, inlinedAt: !732)
!739 = !DILocation(line: 536, column: 14, scope: !734, inlinedAt: !737)
!740 = !DILocation(line: 199, column: 38, scope: !714, inlinedAt: !723)
!741 = !DILocation(line: 199, column: 14, scope: !720, inlinedAt: !723)
!742 = !DILocalVariable(name: "size", arg: 1, scope: !743, file: !576, line: 118, type: !9)
!743 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h1039e3c97d2fbe5cE", scope: !550, file: !576, line: 118, type: !744, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !746, retainedNodes: !747)
!744 = !DISubroutineType(types: !745)
!745 = !{!550, !9, !9}
!746 = !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h1039e3c97d2fbe5cE", scope: !550, file: !576, line: 118, type: !744, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!747 = !{!742, !748}
!748 = !DILocalVariable(name: "align", arg: 2, scope: !743, file: !576, line: 118, type: !9)
!749 = !DILocation(line: 118, column: 51, scope: !743, inlinedAt: !750)
!750 = !DILocation(line: 201, column: 18, scope: !720, inlinedAt: !723)
!751 = !DILocation(line: 199, column: 20, scope: !720, inlinedAt: !723)
!752 = !DILocation(line: 118, column: 64, scope: !743, inlinedAt: !750)
!753 = !DILocalVariable(name: "align", arg: 1, scope: !754, file: !611, line: 77, type: !9)
!754 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h89baa15261b3e47aE", scope: !556, file: !611, line: 77, type: !755, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !757, retainedNodes: !758)
!755 = !DISubroutineType(types: !756)
!756 = !{!556, !9}
!757 = !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h89baa15261b3e47aE", scope: !556, file: !611, line: 77, type: !755, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!758 = !{!753}
!759 = !DILocation(line: 77, column: 39, scope: !754, inlinedAt: !760)
!760 = !DILocation(line: 120, column: 40, scope: !743, inlinedAt: !750)
!761 = !DILocalVariable(name: "align", arg: 1, scope: !762, file: !611, line: 80, type: !9)
!762 = !DILexicalBlockFile(scope: !763, file: !611, discriminator: 0)
!763 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !764, file: !522, line: 2507, type: !766, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !768)
!764 = !DINamespace(name: "new_unchecked", scope: !765)
!765 = !DINamespace(name: "{impl#0}", scope: !44)
!766 = !DISubroutineType(types: !767)
!767 = !{null, !9}
!768 = !{!761}
!769 = !DILocation(line: 80, column: 13, scope: !762, inlinedAt: !770)
!770 = !DILocation(line: 2519, column: 13, scope: !771, inlinedAt: !760)
!771 = !DILexicalBlockFile(scope: !754, file: !522, discriminator: 0)
!772 = !DILocalVariable(name: "self", arg: 1, scope: !773, file: !774, line: 1267, type: !9)
!773 = !DILexicalBlockFile(scope: !775, file: !774, discriminator: 0)
!774 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "485b7f1260dde1d93a4b675baf0b06e5")
!775 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !777, file: !776, line: 2169, type: !779, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !781)
!776 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/uint_macros.rs", directory: "", checksumkind: CSK_MD5, checksum: "9f9a8c2611080e433b531f707b01187e")
!777 = !DINamespace(name: "{impl#11}", scope: !778)
!778 = !DINamespace(name: "num", scope: !36)
!779 = !DISubroutineType(types: !780)
!780 = !{!409, !9}
!781 = !{!772}
!782 = !DILocation(line: 1267, column: 5, scope: !773, inlinedAt: !783)
!783 = !DILocation(line: 82, column: 41, scope: !762, inlinedAt: !770)
!784 = !DILocalVariable(name: "self", arg: 1, scope: !785, file: !774, line: 1267, type: !9)
!785 = !DILexicalBlockFile(scope: !786, file: !774, discriminator: 0)
!786 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !777, file: !776, line: 106, type: !787, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !789)
!787 = !DISubroutineType(types: !788)
!788 = !{!244, !9}
!789 = !{!784}
!790 = !DILocation(line: 1267, column: 5, scope: !785, inlinedAt: !791)
!791 = !DILocation(line: 2170, column: 18, scope: !775, inlinedAt: !783)
!792 = !DILocation(line: 120, column: 18, scope: !743, inlinedAt: !750)
!793 = !DILocation(line: 129, column: 9, scope: !636, inlinedAt: !639)
!794 = !DILocation(line: 1234, column: 16, scope: !632)
!795 = !DILocation(line: 1234, column: 13, scope: !632)
!796 = !DILocation(line: 450, column: 41, scope: !700, inlinedAt: !706)
!797 = !DILocalVariable(name: "ptr", arg: 1, scope: !798, file: !512, line: 197, type: !422)
!798 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h8e3a13b914cd3545E", scope: !547, file: !512, line: 197, type: !799, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !431, declaration: !801, retainedNodes: !802)
!799 = !DISubroutineType(types: !800)
!800 = !{!547, !422}
!801 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h8e3a13b914cd3545E", scope: !547, file: !512, line: 197, type: !799, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !431)
!802 = !{!797}
!803 = !DILocation(line: 197, column: 39, scope: !798, inlinedAt: !804)
!804 = !DILocation(line: 450, column: 18, scope: !700, inlinedAt: !706)
!805 = !DILocalVariable(name: "ptr", arg: 1, scope: !806, file: !512, line: 200, type: !422)
!806 = !DILexicalBlockFile(scope: !807, file: !512, discriminator: 0)
!807 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17hc2b1b485c082dc08E", scope: !523, file: !522, line: 2507, type: !808, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !431, retainedNodes: !810)
!808 = !DISubroutineType(types: !809)
!809 = !{null, !422}
!810 = !{!805}
!811 = !DILocation(line: 200, column: 13, scope: !806, inlinedAt: !812)
!812 = !DILocation(line: 2519, column: 13, scope: !813, inlinedAt: !804)
!813 = !DILexicalBlockFile(scope: !798, file: !522, discriminator: 0)
!814 = !DILocalVariable(name: "self", arg: 1, scope: !815, file: !404, line: 34, type: !422)
!815 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h688a66c77445ebe0E", scope: !405, file: !404, line: 34, type: !420, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !431, retainedNodes: !816)
!816 = !{!814}
!817 = !DILocation(line: 34, column: 26, scope: !815, inlinedAt: !818)
!818 = !DILocation(line: 200, column: 138, scope: !806, inlinedAt: !812)
!819 = !DILocation(line: 201, column: 13, scope: !798, inlinedAt: !804)
!820 = !DILocation(line: 326, column: 9, scope: !641, inlinedAt: !644)
!821 = !DILocalVariable(name: "ptr", arg: 1, scope: !822, file: !491, line: 88, type: !422)
!822 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h9e0d772bed6ef834E", scope: !648, file: !491, line: 88, type: !823, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !431, declaration: !825, retainedNodes: !826)
!823 = !DISubroutineType(types: !824)
!824 = !{!648, !422}
!825 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h9e0d772bed6ef834E", scope: !648, file: !491, line: 88, type: !823, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !431)
!826 = !{!821}
!827 = !DILocation(line: 88, column: 39, scope: !822, inlinedAt: !828)
!828 = !DILocation(line: 142, column: 18, scope: !645, inlinedAt: !658)
!829 = !DILocalVariable(name: "ptr", arg: 1, scope: !830, file: !512, line: 197, type: !422)
!830 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h8e3a13b914cd3545E", scope: !547, file: !512, line: 197, type: !799, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !431, declaration: !801, retainedNodes: !831)
!831 = !{!829}
!832 = !DILocation(line: 197, column: 39, scope: !830, inlinedAt: !833)
!833 = !DILocation(line: 90, column: 36, scope: !822, inlinedAt: !828)
!834 = !DILocalVariable(name: "ptr", arg: 1, scope: !835, file: !512, line: 200, type: !422)
!835 = !DILexicalBlockFile(scope: !836, file: !512, discriminator: 0)
!836 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17hc2b1b485c082dc08E", scope: !523, file: !522, line: 2507, type: !808, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !431, retainedNodes: !837)
!837 = !{!834}
!838 = !DILocation(line: 200, column: 13, scope: !835, inlinedAt: !839)
!839 = !DILocation(line: 2519, column: 13, scope: !840, inlinedAt: !833)
!840 = !DILexicalBlockFile(scope: !830, file: !522, discriminator: 0)
!841 = !DILocalVariable(name: "self", arg: 1, scope: !842, file: !404, line: 34, type: !422)
!842 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h688a66c77445ebe0E", scope: !405, file: !404, line: 34, type: !420, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !431, retainedNodes: !843)
!843 = !{!841}
!844 = !DILocation(line: 34, column: 26, scope: !842, inlinedAt: !845)
!845 = !DILocation(line: 200, column: 138, scope: !835, inlinedAt: !839)
!846 = !DILocation(line: 201, column: 13, scope: !830, inlinedAt: !833)
!847 = !DILocation(line: 326, column: 9, scope: !676, inlinedAt: !679)
!848 = !DILocalVariable(name: "ptr", arg: 1, scope: !849, file: !512, line: 197, type: !422)
!849 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h8e3a13b914cd3545E", scope: !547, file: !512, line: 197, type: !799, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !431, declaration: !801, retainedNodes: !850)
!850 = !{!848}
!851 = !DILocation(line: 197, column: 39, scope: !849, inlinedAt: !852)
!852 = !DILocation(line: 799, column: 18, scope: !660, inlinedAt: !666)
!853 = !DILocalVariable(name: "ptr", arg: 1, scope: !854, file: !512, line: 200, type: !422)
!854 = !DILexicalBlockFile(scope: !855, file: !512, discriminator: 0)
!855 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17hc2b1b485c082dc08E", scope: !523, file: !522, line: 2507, type: !808, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !431, retainedNodes: !856)
!856 = !{!853}
!857 = !DILocation(line: 200, column: 13, scope: !854, inlinedAt: !858)
!858 = !DILocation(line: 2519, column: 13, scope: !859, inlinedAt: !852)
!859 = !DILexicalBlockFile(scope: !849, file: !522, discriminator: 0)
!860 = !DILocalVariable(name: "self", arg: 1, scope: !861, file: !404, line: 34, type: !422)
!861 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h688a66c77445ebe0E", scope: !405, file: !404, line: 34, type: !420, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !431, retainedNodes: !862)
!862 = !{!860}
!863 = !DILocation(line: 34, column: 26, scope: !861, inlinedAt: !864)
!864 = !DILocation(line: 200, column: 138, scope: !854, inlinedAt: !858)
!865 = !DILocation(line: 201, column: 13, scope: !849, inlinedAt: !852)
!866 = !DILocation(line: 1235, column: 17, scope: !632)
!867 = !DILocation(line: 1238, column: 6, scope: !622)
!868 = distinct !DISubprogram(name: "main", linkageName: "_ZN29c_malloc_rust_box_from_raw_ub4main17hc3649cc23bc35bd2E", scope: !870, file: !869, line: 7, type: !21, scopeLine: 7, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !30, templateParams: !23, retainedNodes: !871)
!869 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "abe076955923a5e4b6c35cc0bec34056")
!870 = !DINamespace(name: "c_malloc_rust_box_from_raw_ub", scope: null)
!871 = !{!872, !874}
!872 = !DILocalVariable(name: "p", scope: !873, file: !869, line: 9, type: !410, align: 8)
!873 = distinct !DILexicalBlock(scope: !868, file: !869, line: 9, column: 9)
!874 = !DILocalVariable(name: "owned", scope: !875, file: !869, line: 11, type: !397, align: 8)
!875 = distinct !DILexicalBlock(scope: !873, file: !869, line: 11, column: 9)
!876 = !DILocation(line: 11, column: 13, scope: !875)
!877 = !DILocation(line: 9, column: 17, scope: !868)
!878 = !DILocation(line: 9, column: 13, scope: !873)
!879 = !DILocation(line: 10, column: 12, scope: !873)
!880 = !DILocation(line: 11, column: 21, scope: !873)
!881 = !DILocation(line: 12, column: 9, scope: !875)
!882 = !DILocation(line: 14, column: 2, scope: !868)
!883 = !DILocalVariable(name: "x", arg: 1, scope: !884, file: !885, line: 96, type: !888)
!884 = distinct !DISubprogram(name: "new_display<i32>", linkageName: "_ZN4core3fmt2rt8Argument11new_display17he53f2d581843169cE", scope: !273, file: !885, line: 96, type: !886, scopeLine: 96, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !413, declaration: !889, retainedNodes: !890)
!885 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/fmt/rt.rs", directory: "", checksumkind: CSK_MD5, checksum: "31eddffc1303c18bd294e608e49a0de2")
!886 = !DISubroutineType(types: !887)
!887 = !{!273, !888}
!888 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&i32", baseType: !168, size: 64, align: 64, dwarfAddressSpace: 0)
!889 = !DISubprogram(name: "new_display<i32>", linkageName: "_ZN4core3fmt2rt8Argument11new_display17he53f2d581843169cE", scope: !273, file: !885, line: 96, type: !886, scopeLine: 96, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !413)
!890 = !{!883}
!891 = !DILocation(line: 96, column: 40, scope: !884, inlinedAt: !892)
!892 = distinct !DILocation(line: 12, column: 9, scope: !875)
!893 = !DILocalVariable(name: "x", arg: 1, scope: !894, file: !885, line: 83, type: !888)
!894 = distinct !DISubprogram(name: "new<i32>", linkageName: "_ZN4core3fmt2rt8Argument3new17hc9b2523be28b3e35E", scope: !273, file: !885, line: 83, type: !895, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !413, declaration: !900, retainedNodes: !901)
!895 = !DISubroutineType(types: !896)
!896 = !{!273, !888, !897}
!897 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "fn(&i32, &mut core::fmt::Formatter) -> core::result::Result<(), core::fmt::Error>", baseType: !898, size: 64, align: 64, dwarfAddressSpace: 0)
!898 = !DISubroutineType(types: !899)
!899 = !{!283, !888, !300}
!900 = !DISubprogram(name: "new<i32>", linkageName: "_ZN4core3fmt2rt8Argument3new17hc9b2523be28b3e35E", scope: !273, file: !885, line: 83, type: !895, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !413)
!901 = !{!893, !902}
!902 = !DILocalVariable(name: "f", arg: 2, scope: !894, file: !885, line: 83, type: !897)
!903 = !DILocation(line: 83, column: 19, scope: !894, inlinedAt: !904)
!904 = distinct !DILocation(line: 97, column: 9, scope: !884, inlinedAt: !892)
!905 = !DILocation(line: 97, column: 22, scope: !884, inlinedAt: !892)
!906 = !DILocation(line: 83, column: 29, scope: !894, inlinedAt: !904)
!907 = !DILocation(line: 92, column: 18, scope: !894, inlinedAt: !904)
!908 = !DILocation(line: 98, column: 6, scope: !884, inlinedAt: !892)
!909 = !{i64 1}
!910 = !DILocation(line: 13, column: 5, scope: !873)
!911 = !DILocation(line: 7, column: 1, scope: !868)
