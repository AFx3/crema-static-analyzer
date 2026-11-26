; ModuleID = '/tmp/project/target/debug/deps/c_malloc_rust_cstring_from_raw_ub-3b10fa1107373180.ll'
source_filename = "2lcecjf4lzmvbed6"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::fmt::Arguments<'_>" = type { { ptr, i64 }, { ptr, i64 }, { ptr, i64 } }
%"core::marker::PhantomData<[u8]>" = type {}
%"core::marker::PhantomData<u8>" = type {}

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h514b4ead88a5e60fE", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h3fe16771a7c33a29E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h59aa34aaefc81632E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h59aa34aaefc81632E" }>, align 8, !dbg !0
@alloc_91c7fa63c3cfeaa3c795652d5cf060e4 = private unnamed_addr constant <{ [12 x i8] }> <{ [12 x i8] c"invalid args" }>, align 1
@alloc_560206a49c61adca6f3f0639a12632eb = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_91c7fa63c3cfeaa3c795652d5cf060e4, [8 x i8] c"\0C\00\00\00\00\00\00\00" }>, align 8
@alloc_513570631223a12912d85da2bec3b15a = private unnamed_addr constant <{}> zeroinitializer, align 8
@alloc_33f8616dbd09cdbee3a04bcce5733bbd = private unnamed_addr constant <{ [75 x i8] }> <{ [75 x i8] c"/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/fmt/mod.rs" }>, align 1
@alloc_9045ad2aab67df252f84709a62d3063f = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_33f8616dbd09cdbee3a04bcce5733bbd, [16 x i8] c"K\00\00\00\00\00\00\005\01\00\00\0D\00\00\00" }>, align 8
@alloc_49a1e817e911805af64bbc7efb390101 = private unnamed_addr constant <{ [1 x i8] }> <{ [1 x i8] c"\0A" }>, align 1
@alloc_4ed11f17954caf7854f80f02ae34907e = private unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_513570631223a12912d85da2bec3b15a, [8 x i8] zeroinitializer, ptr @alloc_49a1e817e911805af64bbc7efb390101, [8 x i8] c"\01\00\00\00\00\00\00\00" }>, align 8
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: noinline nonlazybind uwtable
define internal void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17hb24e3d2aef9a7436E(ptr %f) unnamed_addr #0 !dbg !113 {
start:
  %result.dbg.spill = alloca {}, align 1
  %f.dbg.spill = alloca ptr, align 8
  %dummy.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !126, metadata !DIExpression()), !dbg !134
  store ptr %f, ptr %f.dbg.spill, align 8, !dbg !134
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !120, metadata !DIExpression()), !dbg !136
  call void @llvm.dbg.declare(metadata ptr %result.dbg.spill, metadata !121, metadata !DIExpression()), !dbg !137
  call void @_ZN4core3ops8function6FnOnce9call_once17h37d11b20e683aaccE(ptr %f), !dbg !138
  call void asm sideeffect "", "~{memory}"(), !dbg !139, !srcloc !140
  ret void, !dbg !141
}

; Function Attrs: nonlazybind uwtable
define hidden i64 @_ZN3std2rt10lang_start17hfe3f42c02f20dedbE(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !dbg !142 {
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
define internal i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h59aa34aaefc81632E"(ptr align 8 %_1) unnamed_addr #2 !dbg !165 {
start:
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca i8, align 1
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !171, metadata !DIExpression(DW_OP_deref)), !dbg !172
  %_4 = load ptr, ptr %_1, align 8, !dbg !173, !nonnull !23, !noundef !23
  call void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17hb24e3d2aef9a7436E(ptr %_4), !dbg !174
  %self = call i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17hafc83fc52a6d922dE"(), !dbg !174
  store i8 %self, ptr %self.dbg.spill, align 1, !dbg !174
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !175, metadata !DIExpression()), !dbg !193
  store ptr %self.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !174
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !195, metadata !DIExpression()), !dbg !204
  %_0 = zext i8 %self to i32, !dbg !206
  ret i32 %_0, !dbg !207
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3fmt9Arguments6new_v117he757da7b2d505e6dE(ptr sret(%"core::fmt::Arguments<'_>") align 8 %_0, ptr align 8 %pieces.0, i64 %pieces.1, ptr align 8 %args.0, i64 %args.1) unnamed_addr #2 !dbg !208 {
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
  call void @_ZN4core9panicking9panic_fmt17he18bda85bf9a5cefE(ptr align 8 %_12, ptr align 8 @alloc_9045ad2aab67df252f84709a62d3063f) #9, !dbg !362
  unreachable, !dbg !362
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h3fe16771a7c33a29E"(ptr %_1) unnamed_addr #2 !dbg !363 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !372, metadata !DIExpression()), !dbg !377
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !373, metadata !DIExpression()), !dbg !377
  %0 = load ptr, ptr %_1, align 8, !dbg !377, !nonnull !23, !noundef !23
  %_0 = call i32 @_ZN4core3ops8function6FnOnce9call_once17h2e3f85f9c4c07f2fE(ptr %0), !dbg !377
  ret i32 %_0, !dbg !377
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_ZN4core3ops8function6FnOnce9call_once17h2e3f85f9c4c07f2fE(ptr %0) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !378 {
start:
  %1 = alloca { ptr, i32 }, align 8
  %_2 = alloca {}, align 1
  %_1 = alloca ptr, align 8
  store ptr %0, ptr %_1, align 8
  call void @llvm.dbg.declare(metadata ptr %_1, metadata !382, metadata !DIExpression()), !dbg !384
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !383, metadata !DIExpression()), !dbg !384
  %_0 = invoke i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h59aa34aaefc81632E"(ptr align 8 %_1)
          to label %bb1 unwind label %cleanup, !dbg !384

bb3:                                              ; preds = %cleanup
  %2 = load ptr, ptr %1, align 8, !dbg !384, !noundef !23
  %3 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1, !dbg !384
  %4 = load i32, ptr %3, align 8, !dbg !384, !noundef !23
  %5 = insertvalue { ptr, i32 } poison, ptr %2, 0, !dbg !384
  %6 = insertvalue { ptr, i32 } %5, i32 %4, 1, !dbg !384
  resume { ptr, i32 } %6, !dbg !384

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
  ret i32 %_0, !dbg !384
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3ops8function6FnOnce9call_once17h37d11b20e683aaccE(ptr %_1) unnamed_addr #2 !dbg !385 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !387, metadata !DIExpression()), !dbg !391
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !388, metadata !DIExpression()), !dbg !391
  call void %_1(), !dbg !391
  ret void, !dbg !391
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr47drop_in_place$LT$alloc..ffi..c_str..CString$GT$17hcc920a4b7533e165E"(ptr align 8 %_1) unnamed_addr #1 personality ptr @rust_eh_personality !dbg !392 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !408, metadata !DIExpression()), !dbg !411
  invoke void @"_ZN68_$LT$alloc..ffi..c_str..CString$u20$as$u20$core..ops..drop..Drop$GT$4drop17h44532669ece1d5dfE"(ptr align 8 %_1)
          to label %bb4 unwind label %cleanup, !dbg !411

bb3:                                              ; preds = %cleanup
  invoke void @"_ZN4core3ptr58drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u5d$$GT$$GT$17h0544df4752c5cbdfE"(ptr align 8 %_1) #10
          to label %bb1 unwind label %terminate, !dbg !411

cleanup:                                          ; preds = %start
  %1 = landingpad { ptr, i32 }
          cleanup
  %2 = extractvalue { ptr, i32 } %1, 0
  %3 = extractvalue { ptr, i32 } %1, 1
  %4 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 0
  store ptr %2, ptr %4, align 8
  %5 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1
  store i32 %3, ptr %5, align 8
  br label %bb3

bb4:                                              ; preds = %start
  call void @"_ZN4core3ptr58drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u5d$$GT$$GT$17h0544df4752c5cbdfE"(ptr align 8 %_1), !dbg !411
  ret void, !dbg !411

terminate:                                        ; preds = %bb3
  %6 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %7 = extractvalue { ptr, i32 } %6, 0
  %8 = extractvalue { ptr, i32 } %6, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #11, !dbg !411
  unreachable, !dbg !411

bb1:                                              ; preds = %bb3
  %9 = load ptr, ptr %0, align 8, !dbg !411, !noundef !23
  %10 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !411
  %11 = load i32, ptr %10, align 8, !dbg !411, !noundef !23
  %12 = insertvalue { ptr, i32 } poison, ptr %9, 0, !dbg !411
  %13 = insertvalue { ptr, i32 } %12, i32 %11, 1, !dbg !411
  resume { ptr, i32 } %13, !dbg !411
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr58drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u5d$$GT$$GT$17h0544df4752c5cbdfE"(ptr align 8 %_1) unnamed_addr #1 personality ptr @rust_eh_personality !dbg !412 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !417, metadata !DIExpression()), !dbg !420
  %1 = getelementptr inbounds { ptr, i64 }, ptr %_1, i32 0, i32 0, !dbg !420
  %_6.0 = load ptr, ptr %1, align 8, !dbg !420, !noundef !23
  %2 = getelementptr inbounds { ptr, i64 }, ptr %_1, i32 0, i32 1, !dbg !420
  %_6.1 = load i64, ptr %2, align 8, !dbg !420, !noundef !23
  br label %bb3, !dbg !420

bb3:                                              ; preds = %start
  call void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h55f7326bf41d0ed1E"(ptr align 8 %_1), !dbg !420
  ret void, !dbg !420

bb4:                                              ; No predecessors!
  invoke void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h55f7326bf41d0ed1E"(ptr align 8 %_1) #10
          to label %bb1 unwind label %terminate, !dbg !420

terminate:                                        ; preds = %bb4
  %3 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %4 = extractvalue { ptr, i32 } %3, 0
  %5 = extractvalue { ptr, i32 } %3, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #11, !dbg !420
  unreachable, !dbg !420

bb1:                                              ; preds = %bb4
  %6 = load ptr, ptr %0, align 8, !dbg !420, !noundef !23
  %7 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !420
  %8 = load i32, ptr %7, align 8, !dbg !420, !noundef !23
  %9 = insertvalue { ptr, i32 } poison, ptr %6, 0, !dbg !420
  %10 = insertvalue { ptr, i32 } %9, i32 %8, 1, !dbg !420
  resume { ptr, i32 } %10, !dbg !420
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @"_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h660f5584f656ac7eE"(ptr %self) unnamed_addr #2 !dbg !421 {
start:
  %ptr.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !431, metadata !DIExpression()), !dbg !434
  store ptr %self, ptr %ptr.dbg.spill, align 8, !dbg !435
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !436, metadata !DIExpression()), !dbg !443
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !445, metadata !DIExpression()), !dbg !452
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !454, metadata !DIExpression()), !dbg !462
  %_3 = ptrtoint ptr %self to i64, !dbg !464
  %_0 = icmp eq i64 %_3, 0, !dbg !465
  ret i1 %_0, !dbg !466
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h514b4ead88a5e60fE"(ptr align 8 %_1) unnamed_addr #2 !dbg !467 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !471, metadata !DIExpression()), !dbg !474
  ret void, !dbg !474
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17hafc83fc52a6d922dE"() unnamed_addr #2 !dbg !475 {
start:
  %_1.dbg.spill = alloca {}, align 1
  %self.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !480, metadata !DIExpression()), !dbg !482
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !481, metadata !DIExpression()), !dbg !482
  ret i8 0, !dbg !483
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17hab8bd18cdb7f9112E"(ptr align 1 %self, ptr %ptr, i64 %layout.0, i64 %layout.1) unnamed_addr #2 !dbg !484 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !506, metadata !DIExpression()), !dbg !509
  store ptr %ptr, ptr %ptr.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !507, metadata !DIExpression()), !dbg !510
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !511, metadata !DIExpression()), !dbg !518
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0
  store i64 %layout.0, ptr %0, align 8
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1
  store i64 %layout.1, ptr %1, align 8
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !508, metadata !DIExpression()), !dbg !520
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !521, metadata !DIExpression()), !dbg !530
  %2 = icmp eq i64 %layout.1, 0, !dbg !532
  br i1 %2, label %bb2, label %bb1, !dbg !532

bb2:                                              ; preds = %start
  br label %bb3, !dbg !533

bb1:                                              ; preds = %start
  store ptr %ptr, ptr %ptr.dbg.spill1, align 8, !dbg !534
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill1, metadata !535, metadata !DIExpression()), !dbg !541
  store i64 %layout.1, ptr %layout.dbg.spill2, align 8, !dbg !543
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill2, metadata !540, metadata !DIExpression()), !dbg !544
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill3, align 8, !dbg !543
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill3, metadata !545, metadata !DIExpression()), !dbg !548
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill4, align 8, !dbg !543
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill4, metadata !550, metadata !DIExpression()), !dbg !554
  store i64 %layout.0, ptr %layout.dbg.spill5, align 8, !dbg !543
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !540, metadata !DIExpression()), !dbg !544
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill6, align 8, !dbg !543
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill6, metadata !545, metadata !DIExpression()), !dbg !548
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill7, align 8, !dbg !543
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill7, metadata !550, metadata !DIExpression()), !dbg !554
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !556, metadata !DIExpression()), !dbg !563
  store i64 %layout.0, ptr %_8, align 8, !dbg !565
  %_9 = load i64, ptr %_8, align 8, !dbg !565, !range !566, !noundef !23
  %_10 = icmp uge i64 %_9, 1, !dbg !565
  %_11 = icmp ule i64 %_9, -9223372036854775808, !dbg !565
  %_12 = and i1 %_10, %_11, !dbg !565
  call void @llvm.assume(i1 %_12), !dbg !565
  call void @__rust_dealloc(ptr %ptr, i64 %layout.1, i64 %_9) #12, !dbg !567
  br label %bb3, !dbg !533

bb3:                                              ; preds = %bb1, %bb2
  ret void, !dbg !568
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN68_$LT$alloc..ffi..c_str..CString$u20$as$u20$core..ops..drop..Drop$GT$4drop17h44532669ece1d5dfE"(ptr align 8 %self) unnamed_addr #2 !dbg !569 {
start:
  %self.dbg.spill4 = alloca ptr, align 8
  %slice.dbg.spill = alloca { ptr, i64 }, align 8
  %self.dbg.spill3 = alloca { ptr, i64 }, align 8
  %self.dbg.spill2 = alloca ptr, align 8
  %count.dbg.spill = alloca i64, align 8
  %this.dbg.spill1 = alloca i64, align 8
  %this.dbg.spill = alloca i64, align 8
  %self.dbg.spill = alloca i64, align 8
  %index.dbg.spill = alloca i64, align 8
  store i64 0, ptr %index.dbg.spill, align 8, !dbg !577
  call void @llvm.dbg.declare(metadata ptr %index.dbg.spill, metadata !595, metadata !DIExpression()), !dbg !577
  store i64 0, ptr %self.dbg.spill, align 8, !dbg !599
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !611, metadata !DIExpression()), !dbg !599
  store i64 0, ptr %this.dbg.spill, align 8, !dbg !616
  call void @llvm.dbg.declare(metadata ptr %this.dbg.spill, metadata !613, metadata !DIExpression()), !dbg !616
  store i64 0, ptr %this.dbg.spill1, align 8, !dbg !617
  call void @llvm.dbg.declare(metadata ptr %this.dbg.spill1, metadata !625, metadata !DIExpression()), !dbg !617
  store i64 0, ptr %count.dbg.spill, align 8, !dbg !629
  call void @llvm.dbg.declare(metadata ptr %count.dbg.spill, metadata !635, metadata !DIExpression()), !dbg !629
  store ptr %self, ptr %self.dbg.spill2, align 8, !dbg !629
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !576, metadata !DIExpression()), !dbg !637
  %0 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 0, !dbg !638
  %_2.0 = load ptr, ptr %0, align 8, !dbg !638, !nonnull !23, !align !639, !noundef !23
  %1 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !638
  %_2.1 = load i64, ptr %1, align 8, !dbg !638, !noundef !23
  %2 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill3, i32 0, i32 0, !dbg !638
  store ptr %_2.0, ptr %2, align 8, !dbg !638
  %3 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill3, i32 0, i32 1, !dbg !638
  store i64 %_2.1, ptr %3, align 8, !dbg !638
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !590, metadata !DIExpression()), !dbg !640
  %4 = getelementptr inbounds { ptr, i64 }, ptr %slice.dbg.spill, i32 0, i32 0, !dbg !641
  store ptr %_2.0, ptr %4, align 8, !dbg !641
  %5 = getelementptr inbounds { ptr, i64 }, ptr %slice.dbg.spill, i32 0, i32 1, !dbg !641
  store i64 %_2.1, ptr %5, align 8, !dbg !641
  call void @llvm.dbg.declare(metadata ptr %slice.dbg.spill, metadata !612, metadata !DIExpression()), !dbg !642
  call void @llvm.dbg.declare(metadata ptr %slice.dbg.spill, metadata !626, metadata !DIExpression()), !dbg !617
  call void @llvm.dbg.declare(metadata ptr %slice.dbg.spill, metadata !643, metadata !DIExpression()), !dbg !649
  call void @llvm.dbg.declare(metadata ptr %slice.dbg.spill, metadata !651, metadata !DIExpression()), !dbg !656
  store ptr %_2.0, ptr %self.dbg.spill4, align 8, !dbg !658
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill4, metadata !634, metadata !DIExpression()), !dbg !659
  %_4 = getelementptr inbounds i8, ptr %_2.0, i64 0, !dbg !660
  store i8 0, ptr %_4, align 1, !dbg !661
  ret void, !dbg !662
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h55f7326bf41d0ed1E"(ptr align 8 %self) unnamed_addr #2 !dbg !663 {
start:
  %ptr.dbg.spill6 = alloca ptr, align 8
  %ptr.dbg.spill5 = alloca ptr, align 8
  %ptr.dbg.spill4 = alloca ptr, align 8
  %align.dbg.spill = alloca i64, align 8
  %size.dbg.spill = alloca i64, align 8
  %0 = alloca i64, align 8
  %1 = alloca i64, align 8
  %t.dbg.spill = alloca { ptr, i64 }, align 8
  %ptr.dbg.spill3 = alloca { ptr, i64 }, align 8
  %ptr.dbg.spill = alloca %"core::marker::PhantomData<[u8]>", align 1
  %unique.dbg.spill = alloca %"core::marker::PhantomData<u8>", align 1
  %self.dbg.spill2 = alloca %"core::marker::PhantomData<u8>", align 1
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  %unique = alloca ptr, align 8
  %self1 = alloca ptr, align 8
  %_8 = alloca ptr, align 8
  %layout = alloca { i64, i64 }, align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !671, metadata !DIExpression()), !dbg !688
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !684, metadata !DIExpression()), !dbg !689
  store ptr %layout, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !690, metadata !DIExpression()), !dbg !693
  call void @llvm.dbg.declare(metadata ptr %self1, metadata !695, metadata !DIExpression()), !dbg !698
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !715, metadata !DIExpression()), !dbg !721
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !723, metadata !DIExpression()), !dbg !729
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !731, metadata !DIExpression()), !dbg !734
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !723, metadata !DIExpression()), !dbg !729
  call void @llvm.dbg.declare(metadata ptr %unique.dbg.spill, metadata !715, metadata !DIExpression()), !dbg !721
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !672, metadata !DIExpression()), !dbg !736
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !737, metadata !DIExpression()), !dbg !743
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !713, metadata !DIExpression()), !dbg !745
  %2 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 0, !dbg !746
  %ptr.0 = load ptr, ptr %2, align 8, !dbg !746, !nonnull !23, !noundef !23
  %3 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !746
  %ptr.1 = load i64, ptr %3, align 8, !dbg !746, !noundef !23
  %4 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill3, i32 0, i32 0, !dbg !746
  store ptr %ptr.0, ptr %4, align 8, !dbg !746
  %5 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill3, i32 0, i32 1, !dbg !746
  store i64 %ptr.1, ptr %5, align 8, !dbg !746
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !672, metadata !DIExpression()), !dbg !736
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !737, metadata !DIExpression()), !dbg !743
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !747, metadata !DIExpression()), !dbg !753
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !713, metadata !DIExpression()), !dbg !745
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !755, metadata !DIExpression()), !dbg !761
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !763, metadata !DIExpression()), !dbg !766
  %6 = getelementptr inbounds { ptr, i64 }, ptr %t.dbg.spill, i32 0, i32 0, !dbg !768
  store ptr %ptr.0, ptr %6, align 8, !dbg !768
  %7 = getelementptr inbounds { ptr, i64 }, ptr %t.dbg.spill, i32 0, i32 1, !dbg !768
  store i64 %ptr.1, ptr %7, align 8, !dbg !768
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !769, metadata !DIExpression()), !dbg !778
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !780, metadata !DIExpression()), !dbg !787
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !789, metadata !DIExpression()), !dbg !792
  %8 = mul nsw i64 %ptr.1, 1, !dbg !794
  store i64 %8, ptr %1, align 8, !dbg !794
  %_10 = load i64, ptr %1, align 8, !dbg !794, !noundef !23
  %9 = mul nsw i64 %ptr.1, 1, !dbg !795
  store i64 1, ptr %0, align 8, !dbg !795
  %_11 = load i64, ptr %0, align 8, !dbg !795, !noundef !23
  store i64 %_10, ptr %size.dbg.spill, align 8, !dbg !796
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !775, metadata !DIExpression()), !dbg !797
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !798, metadata !DIExpression()), !dbg !805
  store i64 %_11, ptr %align.dbg.spill, align 8, !dbg !796
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !777, metadata !DIExpression()), !dbg !807
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !804, metadata !DIExpression()), !dbg !808
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !809, metadata !DIExpression()), !dbg !815
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !817, metadata !DIExpression()), !dbg !825
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !828, metadata !DIExpression()), !dbg !838
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !840, metadata !DIExpression()), !dbg !846
  %10 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !848
  store i64 %_10, ptr %10, align 8, !dbg !848
  store i64 %_11, ptr %layout, align 8, !dbg !848
  %11 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !849
  %_5 = load i64, ptr %11, align 8, !dbg !849, !noundef !23
  %12 = icmp eq i64 %_5, 0, !dbg !850
  br i1 %12, label %bb3, label %bb1, !dbg !850

bb3:                                              ; preds = %start
  br label %bb4, !dbg !851

bb1:                                              ; preds = %start
  store ptr %ptr.0, ptr %ptr.dbg.spill4, align 8, !dbg !852
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !853, metadata !DIExpression()), !dbg !859
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !861, metadata !DIExpression()), !dbg !869
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !872, metadata !DIExpression()), !dbg !875
  store ptr %ptr.0, ptr %self1, align 8, !dbg !877
  %_22 = load ptr, ptr %self1, align 8, !dbg !878, !noundef !23
  store ptr %_22, ptr %ptr.dbg.spill5, align 8, !dbg !878
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !879, metadata !DIExpression()), !dbg !885
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !887, metadata !DIExpression()), !dbg !890
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !892, metadata !DIExpression()), !dbg !896
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !899, metadata !DIExpression()), !dbg !902
  store ptr %_22, ptr %unique, align 8, !dbg !904
  %_27 = load ptr, ptr %unique, align 8, !dbg !905, !noundef !23
  store ptr %_27, ptr %ptr.dbg.spill6, align 8, !dbg !905
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !906, metadata !DIExpression()), !dbg !909
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !911, metadata !DIExpression()), !dbg !915
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !918, metadata !DIExpression()), !dbg !921
  store ptr %_27, ptr %_8, align 8, !dbg !923
  %13 = load ptr, ptr %_8, align 8, !dbg !924, !nonnull !23, !noundef !23
  %14 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !924
  %15 = load i64, ptr %14, align 8, !dbg !924, !range !566, !noundef !23
  %16 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !924
  %17 = load i64, ptr %16, align 8, !dbg !924, !noundef !23
  call void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17hab8bd18cdb7f9112E"(ptr align 1 %self, ptr %13, i64 %15, i64 %17), !dbg !924
  br label %bb4, !dbg !851

bb4:                                              ; preds = %bb1, %bb3
  ret void, !dbg !925
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN33c_malloc_rust_cstring_from_raw_ub4main17h604abe81e158151dE() unnamed_addr #1 personality ptr @rust_eh_personality !dbg !926 {
start:
  %f.dbg.spill.i = alloca ptr, align 8
  %x.dbg.spill.i = alloca ptr, align 8
  %_0.i = alloca { ptr, ptr }, align 8
  %0 = alloca { ptr, i32 }, align 8
  %p.dbg.spill = alloca ptr, align 8
  %_11 = alloca [1 x { ptr, ptr }], align 8
  %_7 = alloca %"core::fmt::Arguments<'_>", align 8
  %owned = alloca { ptr, i64 }, align 8
  call void @llvm.dbg.declare(metadata ptr %owned, metadata !932, metadata !DIExpression()), !dbg !934
  %p = call ptr @c_alloc_string(), !dbg !935
  store ptr %p, ptr %p.dbg.spill, align 8, !dbg !935
  call void @llvm.dbg.declare(metadata ptr %p.dbg.spill, metadata !930, metadata !DIExpression()), !dbg !936
  %_2 = call zeroext i1 @"_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h660f5584f656ac7eE"(ptr %p), !dbg !937
  br i1 %_2, label %bb8, label %bb3, !dbg !937

bb3:                                              ; preds = %start
  %1 = call { ptr, i64 } @_ZN5alloc3ffi5c_str7CString8from_raw17h4ea09e1ddaab47f4E(ptr %p), !dbg !938
  store { ptr, i64 } %1, ptr %owned, align 8, !dbg !938
  store ptr %owned, ptr %x.dbg.spill.i, align 8
  call void @llvm.dbg.declare(metadata ptr %x.dbg.spill.i, metadata !939, metadata !DIExpression()), !dbg !947
  call void @llvm.dbg.declare(metadata ptr %x.dbg.spill.i, metadata !949, metadata !DIExpression()), !dbg !959
  store ptr @"_ZN63_$LT$alloc..ffi..c_str..CString$u20$as$u20$core..fmt..Debug$GT$3fmt17h2c84f250b8948ae6E", ptr %f.dbg.spill.i, align 8, !dbg !961
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill.i, metadata !958, metadata !DIExpression()), !dbg !962
  store ptr %owned, ptr %_0.i, align 8, !dbg !963
  %2 = getelementptr inbounds { ptr, ptr }, ptr %_0.i, i32 0, i32 1, !dbg !963
  store ptr @"_ZN63_$LT$alloc..ffi..c_str..CString$u20$as$u20$core..fmt..Debug$GT$3fmt17h2c84f250b8948ae6E", ptr %2, align 8, !dbg !963
  %3 = load ptr, ptr %_0.i, align 8, !dbg !964, !nonnull !23, !align !639, !noundef !23
  %4 = getelementptr inbounds { ptr, ptr }, ptr %_0.i, i32 0, i32 1, !dbg !964
  %5 = load ptr, ptr %4, align 8, !dbg !964, !nonnull !23, !noundef !23
  %6 = insertvalue { ptr, ptr } poison, ptr %3, 0, !dbg !964
  %7 = insertvalue { ptr, ptr } %6, ptr %5, 1, !dbg !964
  br label %bb5, !dbg !964

bb8:                                              ; preds = %bb7, %start
  ret void, !dbg !965

bb9:                                              ; preds = %cleanup
  invoke void @"_ZN4core3ptr47drop_in_place$LT$alloc..ffi..c_str..CString$GT$17hcc920a4b7533e165E"(ptr align 8 %owned) #10
          to label %bb10 unwind label %terminate, !dbg !966

cleanup:                                          ; preds = %bb6, %bb5
  %8 = landingpad { ptr, i32 }
          cleanup
  %9 = extractvalue { ptr, i32 } %8, 0
  %10 = extractvalue { ptr, i32 } %8, 1
  %11 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 0
  store ptr %9, ptr %11, align 8
  %12 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1
  store i32 %10, ptr %12, align 8
  br label %bb9

bb5:                                              ; preds = %bb3
  %_12.0 = extractvalue { ptr, ptr } %7, 0, !dbg !967
  %_12.1 = extractvalue { ptr, ptr } %7, 1, !dbg !967
  %13 = getelementptr inbounds [1 x { ptr, ptr }], ptr %_11, i64 0, i64 0, !dbg !967
  %14 = getelementptr inbounds { ptr, ptr }, ptr %13, i32 0, i32 0, !dbg !967
  store ptr %_12.0, ptr %14, align 8, !dbg !967
  %15 = getelementptr inbounds { ptr, ptr }, ptr %13, i32 0, i32 1, !dbg !967
  store ptr %_12.1, ptr %15, align 8, !dbg !967
  invoke void @_ZN4core3fmt9Arguments6new_v117he757da7b2d505e6dE(ptr sret(%"core::fmt::Arguments<'_>") align 8 %_7, ptr align 8 @alloc_4ed11f17954caf7854f80f02ae34907e, i64 2, ptr align 8 %_11, i64 1)
          to label %bb6 unwind label %cleanup, !dbg !967

bb6:                                              ; preds = %bb5
  invoke void @_ZN3std2io5stdio6_print17hf964adb1e4cac88cE(ptr align 8 %_7)
          to label %bb7 unwind label %cleanup, !dbg !967

bb7:                                              ; preds = %bb6
  call void @"_ZN4core3ptr47drop_in_place$LT$alloc..ffi..c_str..CString$GT$17hcc920a4b7533e165E"(ptr align 8 %owned), !dbg !966
  br label %bb8, !dbg !966

terminate:                                        ; preds = %bb9
  %16 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %17 = extractvalue { ptr, i32 } %16, 0
  %18 = extractvalue { ptr, i32 } %16, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #11, !dbg !968
  unreachable, !dbg !968

bb10:                                             ; preds = %bb9
  %19 = load ptr, ptr %0, align 8, !dbg !968, !noundef !23
  %20 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !968
  %21 = load i32, ptr %20, align 8, !dbg !968, !noundef !23
  %22 = insertvalue { ptr, i32 } poison, ptr %19, 0, !dbg !968
  %23 = insertvalue { ptr, i32 } %22, i32 %21, 1, !dbg !968
  resume { ptr, i32 } %23, !dbg !968
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #3

; Function Attrs: nonlazybind uwtable
declare i64 @_ZN3std2rt19lang_start_internal17h7a7eedd630d50e0eE(ptr align 1, ptr align 8, i64, ptr, i8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN63_$LT$alloc..ffi..c_str..CString$u20$as$u20$core..fmt..Debug$GT$3fmt17h2c84f250b8948ae6E"(ptr align 8, ptr align 8) unnamed_addr #1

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
declare ptr @c_alloc_string() unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare { ptr, i64 } @_ZN5alloc3ffi5c_str7CString8from_raw17h4ea09e1ddaab47f4E(ptr) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare void @_ZN3std2io5stdio6_print17hf964adb1e4cac88cE(ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #8 {
top:
  %2 = load volatile i8, ptr @__rustc_debug_gdb_scripts_section__, align 1
  %3 = sext i32 %0 to i64
  %4 = call i64 @_ZN3std2rt10lang_start17hfe3f42c02f20dedbE(ptr @_ZN33c_malloc_rust_cstring_from_raw_ub4main17h604abe81e158151dE, i64 %3, ptr %1, i8 0)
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
attributes #8 = { nonlazybind "target-cpu"="x86-64" }
attributes #9 = { noreturn }
attributes #10 = { noinline }
attributes #11 = { noinline noreturn nounwind }
attributes #12 = { nounwind }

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
!31 = !DIFile(filename: "src/main.rs/@/2lcecjf4lzmvbed6", directory: "/tmp/project")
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
!113 = distinct !DISubprogram(name: "__rust_begin_short_backtrace<fn(), ()>", linkageName: "_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17hb24e3d2aef9a7436E", scope: !115, file: !114, line: 131, type: !117, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !123, retainedNodes: !119)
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
!127 = distinct !DISubprogram(name: "black_box<()>", linkageName: "_ZN4core4hint9black_box17h2a498fcddaf25378E", scope: !129, file: !128, line: 292, type: !130, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !133, retainedNodes: !132)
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
!140 = !{i32 2383394}
!141 = !DILocation(line: 141, column: 2, scope: !113)
!142 = distinct !DISubprogram(name: "lang_start<()>", linkageName: "_ZN3std2rt10lang_start17hfe3f42c02f20dedbE", scope: !16, file: !143, line: 159, type: !144, scopeLine: 159, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !133, retainedNodes: !149)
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
!165 = distinct !DISubprogram(name: "{closure#0}<()>", linkageName: "_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h59aa34aaefc81632E", scope: !15, file: !143, line: 166, type: !166, scopeLine: 166, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !133, retainedNodes: !170)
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
!176 = distinct !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217he65cb9f0ffeadf5bE", scope: !178, file: !177, line: 1888, type: !189, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !191, retainedNodes: !192)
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
!191 = !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217he65cb9f0ffeadf5bE", scope: !178, file: !177, line: 1888, type: !189, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!192 = !{!175}
!193 = !DILocation(line: 1888, column: 19, scope: !176, inlinedAt: !194)
!194 = !DILocation(line: 166, column: 92, scope: !165)
!195 = !DILocalVariable(name: "self", scope: !196, file: !197, line: 593, type: !203, align: 8)
!196 = distinct !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217h92996cecfcb742deE", scope: !182, file: !197, line: 593, type: !198, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !201, retainedNodes: !202)
!197 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys/unix/process/process_common.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc99ea2d03ef7296b61bb7763bd7a561")
!198 = !DISubroutineType(types: !199)
!199 = !{!168, !200}
!200 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::sys::unix::process::process_common::ExitCode", baseType: !182, size: 64, align: 64, dwarfAddressSpace: 0)
!201 = !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217h92996cecfcb742deE", scope: !182, file: !197, line: 593, type: !198, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!202 = !{!195}
!203 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::sys::unix::process::process_common::ExitCode", baseType: !182, size: 64, align: 64, dwarfAddressSpace: 0)
!204 = !DILocation(line: 593, column: 19, scope: !196, inlinedAt: !205)
!205 = !DILocation(line: 1889, column: 16, scope: !176, inlinedAt: !194)
!206 = !DILocation(line: 594, column: 9, scope: !196, inlinedAt: !205)
!207 = !DILocation(line: 166, column: 100, scope: !165)
!208 = distinct !DISubprogram(name: "new_v1", linkageName: "_ZN4core3fmt9Arguments6new_v117he757da7b2d505e6dE", scope: !210, file: !209, line: 307, type: !333, scopeLine: 307, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !335, retainedNodes: !336)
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
!335 = !DISubprogram(name: "new_v1", linkageName: "_ZN4core3fmt9Arguments6new_v117he757da7b2d505e6dE", scope: !210, file: !209, line: 307, type: !333, scopeLine: 307, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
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
!351 = distinct !DISubprogram(name: "new_const", linkageName: "_ZN4core3fmt9Arguments9new_const17h6907734853dd5e1aE", scope: !210, file: !209, line: 297, type: !352, scopeLine: 297, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !354, retainedNodes: !355)
!352 = !DISubroutineType(types: !353)
!353 = !{!210, !213}
!354 = !DISubprogram(name: "new_const", linkageName: "_ZN4core3fmt9Arguments9new_const17h6907734853dd5e1aE", scope: !210, file: !209, line: 297, type: !352, scopeLine: 297, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!355 = !{!350}
!356 = !DILocation(line: 297, column: 28, scope: !351, inlinedAt: !357)
!357 = !DILocation(line: 61, column: 38, scope: !358)
!358 = !DILexicalBlockFile(scope: !208, file: !359, discriminator: 0)
!359 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/panic.rs", directory: "", checksumkind: CSK_MD5, checksum: "0e4b0a839cf76d301cd91e0b8d8296bd")
!360 = !DILocation(line: 301, column: 34, scope: !351, inlinedAt: !357)
!361 = !DILocation(line: 301, column: 9, scope: !351, inlinedAt: !357)
!362 = !DILocation(line: 309, column: 13, scope: !208)
!363 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h3fe16771a7c33a29E", scope: !365, file: !364, line: 250, type: !368, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !374, retainedNodes: !371)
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
!378 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17h2e3f85f9c4c07f2fE", scope: !365, file: !364, line: 250, type: !379, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !374, retainedNodes: !381)
!379 = !DISubroutineType(types: !380)
!380 = !{!168, !14}
!381 = !{!382, !383}
!382 = !DILocalVariable(arg: 1, scope: !378, file: !364, line: 250, type: !14)
!383 = !DILocalVariable(arg: 2, scope: !378, file: !364, line: 250, type: !7)
!384 = !DILocation(line: 250, column: 5, scope: !378)
!385 = distinct !DISubprogram(name: "call_once<fn(), ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17h37d11b20e683aaccE", scope: !365, file: !364, line: 250, type: !117, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !389, retainedNodes: !386)
!386 = !{!387, !388}
!387 = !DILocalVariable(arg: 1, scope: !385, file: !364, line: 250, type: !20)
!388 = !DILocalVariable(arg: 2, scope: !385, file: !364, line: 250, type: !7)
!389 = !{!390, !376}
!390 = !DITemplateTypeParameter(name: "Self", type: !20)
!391 = !DILocation(line: 250, column: 5, scope: !385)
!392 = distinct !DISubprogram(name: "drop_in_place<alloc::ffi::c_str::CString>", linkageName: "_ZN4core3ptr47drop_in_place$LT$alloc..ffi..c_str..CString$GT$17hcc920a4b7533e165E", scope: !45, file: !393, line: 497, type: !394, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !409, retainedNodes: !407)
!393 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "dfdd5a2e45dc68ca91fd8b633881a6d6")
!394 = !DISubroutineType(types: !395)
!395 = !{null, !396}
!396 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::ffi::c_str::CString", baseType: !397, size: 64, align: 64, dwarfAddressSpace: 0)
!397 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "CString", scope: !398, file: !2, size: 128, align: 64, elements: !401, templateParams: !23, identifier: "cdd80e7eb770fcff1808e197e04751a5")
!398 = !DINamespace(name: "c_str", scope: !399)
!399 = !DINamespace(name: "ffi", scope: !400)
!400 = !DINamespace(name: "alloc", scope: null)
!401 = !{!402}
!402 = !DIDerivedType(tag: DW_TAG_member, name: "inner", scope: !397, file: !2, baseType: !403, size: 128, align: 64)
!403 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "alloc::boxed::Box<[u8], alloc::alloc::Global>", file: !2, size: 128, align: 64, elements: !404, templateParams: !23, identifier: "2ca82ea3b1346c39e151701fe478544c")
!404 = !{!405, !406}
!405 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !403, file: !2, baseType: !220, size: 64, align: 64)
!406 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !403, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!407 = !{!408}
!408 = !DILocalVariable(arg: 1, scope: !392, file: !393, line: 497, type: !396)
!409 = !{!410}
!410 = !DITemplateTypeParameter(name: "T", type: !397)
!411 = !DILocation(line: 497, column: 1, scope: !392)
!412 = distinct !DISubprogram(name: "drop_in_place<alloc::boxed::Box<[u8], alloc::alloc::Global>>", linkageName: "_ZN4core3ptr58drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u5d$$GT$$GT$17h0544df4752c5cbdfE", scope: !45, file: !393, line: 497, type: !413, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !418, retainedNodes: !416)
!413 = !DISubroutineType(types: !414)
!414 = !{null, !415}
!415 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::boxed::Box<[u8], alloc::alloc::Global>", baseType: !403, size: 64, align: 64, dwarfAddressSpace: 0)
!416 = !{!417}
!417 = !DILocalVariable(arg: 1, scope: !412, file: !393, line: 497, type: !415)
!418 = !{!419}
!419 = !DITemplateTypeParameter(name: "T", type: !403)
!420 = !DILocation(line: 497, column: 1, scope: !412)
!421 = distinct !DISubprogram(name: "is_null<i8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h660f5584f656ac7eE", scope: !423, file: !422, line: 34, type: !425, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !432, retainedNodes: !430)
!422 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mut_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "eda7c59918c57fd8d0dc6c8dafe7fdbe")
!423 = !DINamespace(name: "{impl#0}", scope: !424)
!424 = !DINamespace(name: "mut_ptr", scope: !45)
!425 = !DISubroutineType(types: !426)
!426 = !{!427, !428}
!427 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!428 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut i8", baseType: !429, size: 64, align: 64, dwarfAddressSpace: 0)
!429 = !DIBasicType(name: "i8", size: 8, encoding: DW_ATE_signed)
!430 = !{!431}
!431 = !DILocalVariable(name: "self", arg: 1, scope: !421, file: !422, line: 34, type: !428)
!432 = !{!433}
!433 = !DITemplateTypeParameter(name: "T", type: !429)
!434 = !DILocation(line: 34, column: 26, scope: !421)
!435 = !DILocation(line: 51, column: 37, scope: !421)
!436 = !DILocalVariable(name: "ptr", arg: 1, scope: !437, file: !422, line: 36, type: !441)
!437 = distinct !DISubprogram(name: "runtime_impl", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null12runtime_impl17h27d8ad3fd457990dE", scope: !438, file: !422, line: 36, type: !439, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !442)
!438 = !DINamespace(name: "is_null", scope: !423)
!439 = !DISubroutineType(types: !440)
!440 = !{!427, !441}
!441 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut u8", baseType: !37, size: 64, align: 64, dwarfAddressSpace: 0)
!442 = !{!436}
!443 = !DILocation(line: 36, column: 25, scope: !437, inlinedAt: !444)
!444 = !DILocation(line: 51, column: 18, scope: !421)
!445 = !DILocalVariable(name: "self", arg: 1, scope: !446, file: !422, line: 210, type: !441)
!446 = distinct !DISubprogram(name: "addr<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4addr17h42e0b3ea24e04704E", scope: !423, file: !422, line: 210, type: !447, scopeLine: 210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !450, retainedNodes: !449)
!447 = !DISubroutineType(types: !448)
!448 = !{!9, !441}
!449 = !{!445}
!450 = !{!451}
!451 = !DITemplateTypeParameter(name: "T", type: !37)
!452 = !DILocation(line: 210, column: 17, scope: !446, inlinedAt: !453)
!453 = !DILocation(line: 37, column: 17, scope: !437, inlinedAt: !444)
!454 = !DILocalVariable(name: "self", arg: 1, scope: !455, file: !422, line: 58, type: !441)
!455 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17hceb50bb593ecbe92E", scope: !423, file: !422, line: 58, type: !456, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !460, retainedNodes: !459)
!456 = !DISubroutineType(types: !457)
!457 = !{!458, !441}
!458 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut ()", baseType: !7, size: 64, align: 64, dwarfAddressSpace: 0)
!459 = !{!454}
!460 = !{!451, !461}
!461 = !DITemplateTypeParameter(name: "U", type: !7)
!462 = !DILocation(line: 58, column: 26, scope: !455, inlinedAt: !463)
!463 = !DILocation(line: 214, column: 38, scope: !446, inlinedAt: !453)
!464 = !DILocation(line: 214, column: 18, scope: !446, inlinedAt: !453)
!465 = !DILocation(line: 37, column: 13, scope: !437, inlinedAt: !444)
!466 = !DILocation(line: 52, column: 6, scope: !421)
!467 = distinct !DISubprogram(name: "drop_in_place<std::rt::lang_start::{closure_env#0}<()>>", linkageName: "_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h514b4ead88a5e60fE", scope: !45, file: !393, line: 497, type: !468, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !472, retainedNodes: !470)
!468 = !DISubroutineType(types: !469)
!469 = !{null, !370}
!470 = !{!471}
!471 = !DILocalVariable(arg: 1, scope: !467, file: !393, line: 497, type: !370)
!472 = !{!473}
!473 = !DITemplateTypeParameter(name: "T", type: !14)
!474 = !DILocation(line: 497, column: 1, scope: !467)
!475 = distinct !DISubprogram(name: "report", linkageName: "_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17hafc83fc52a6d922dE", scope: !476, file: !177, line: 2252, type: !477, scopeLine: 2252, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !479)
!476 = !DINamespace(name: "{impl#53}", scope: !179)
!477 = !DISubroutineType(types: !478)
!478 = !{!178, !7}
!479 = !{!480, !481}
!480 = !DILocalVariable(name: "self", scope: !475, file: !177, line: 2252, type: !7, align: 1)
!481 = !DILocalVariable(arg: 1, scope: !475, file: !177, line: 2252, type: !7)
!482 = !DILocation(line: 2252, column: 15, scope: !475)
!483 = !DILocation(line: 2254, column: 6, scope: !475)
!484 = distinct !DISubprogram(name: "deallocate", linkageName: "_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17hab8bd18cdb7f9112E", scope: !486, file: !485, line: 250, type: !488, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !505)
!485 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/alloc.rs", directory: "", checksumkind: CSK_MD5, checksum: "32e6a138584dd961a3642ece9b031484")
!486 = !DINamespace(name: "{impl#1}", scope: !487)
!487 = !DINamespace(name: "alloc", scope: !400)
!488 = !DISubroutineType(types: !489)
!489 = !{null, !490, !492, !496}
!490 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::alloc::Global", baseType: !491, size: 64, align: 64, dwarfAddressSpace: 0)
!491 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Global", scope: !487, file: !2, align: 8, elements: !23, identifier: "88df75db01bbb9c13c65e01a4721ecc")
!492 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<u8>", scope: !493, file: !2, size: 64, align: 64, elements: !494, templateParams: !450, identifier: "90e58bc23055dca9c3925004006e86")
!493 = !DINamespace(name: "non_null", scope: !45)
!494 = !{!495}
!495 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !492, file: !2, baseType: !148, size: 64, align: 64)
!496 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Layout", scope: !497, file: !2, size: 128, align: 64, elements: !499, templateParams: !23, identifier: "e572e2d8e4a66b3b4c62801a14a42022")
!497 = !DINamespace(name: "layout", scope: !498)
!498 = !DINamespace(name: "alloc", scope: !36)
!499 = !{!500, !501}
!500 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !496, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!501 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !496, file: !2, baseType: !502, size: 64, align: 64)
!502 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Alignment", scope: !44, file: !2, size: 64, align: 64, elements: !503, templateParams: !23, identifier: "53e7465057f5059f4d4815ecaef0aed4")
!503 = !{!504}
!504 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !502, file: !2, baseType: !43, size: 64, align: 64)
!505 = !{!506, !507, !508}
!506 = !DILocalVariable(name: "self", arg: 1, scope: !484, file: !485, line: 250, type: !490)
!507 = !DILocalVariable(name: "ptr", arg: 2, scope: !484, file: !485, line: 250, type: !492)
!508 = !DILocalVariable(name: "layout", arg: 3, scope: !484, file: !485, line: 250, type: !496)
!509 = !DILocation(line: 250, column: 26, scope: !484)
!510 = !DILocation(line: 250, column: 33, scope: !484)
!511 = !DILocalVariable(name: "self", arg: 1, scope: !512, file: !513, line: 325, type: !492)
!512 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hfe823377ef58957cE", scope: !492, file: !513, line: 325, type: !514, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !450, declaration: !516, retainedNodes: !517)
!513 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/non_null.rs", directory: "", checksumkind: CSK_MD5, checksum: "40b742b4ed978e8adca19e7a6eff23dc")
!514 = !DISubroutineType(types: !515)
!515 = !{!441, !492}
!516 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hfe823377ef58957cE", scope: !492, file: !513, line: 325, type: !514, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !450)
!517 = !{!511}
!518 = !DILocation(line: 325, column: 25, scope: !512, inlinedAt: !519)
!519 = !DILocation(line: 254, column: 34, scope: !484)
!520 = !DILocation(line: 250, column: 51, scope: !484)
!521 = !DILocalVariable(name: "self", arg: 1, scope: !522, file: !523, line: 128, type: !529)
!522 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h76c6d8eef66d94f1E", scope: !496, file: !523, line: 128, type: !524, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !527, retainedNodes: !528)
!523 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/alloc/layout.rs", directory: "", checksumkind: CSK_MD5, checksum: "d613bdab018a93b8c272cd9c9695c075")
!524 = !DISubroutineType(types: !525)
!525 = !{!9, !526}
!526 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::alloc::layout::Layout", baseType: !496, size: 64, align: 64, dwarfAddressSpace: 0)
!527 = !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h76c6d8eef66d94f1E", scope: !496, file: !523, line: 128, type: !524, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!528 = !{!521}
!529 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::alloc::layout::Layout", baseType: !496, size: 64, align: 64, dwarfAddressSpace: 0)
!530 = !DILocation(line: 128, column: 23, scope: !522, inlinedAt: !531)
!531 = !DILocation(line: 251, column: 19, scope: !484)
!532 = !DILocation(line: 251, column: 12, scope: !484)
!533 = !DILocation(line: 251, column: 9, scope: !484)
!534 = !DILocation(line: 326, column: 9, scope: !512, inlinedAt: !519)
!535 = !DILocalVariable(name: "ptr", arg: 1, scope: !536, file: !485, line: 116, type: !441)
!536 = distinct !DISubprogram(name: "dealloc", linkageName: "_ZN5alloc5alloc7dealloc17h81e6b9c6248ca533E", scope: !487, file: !485, line: 116, type: !537, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !539)
!537 = !DISubroutineType(types: !538)
!538 = !{null, !441, !496}
!539 = !{!535, !540}
!540 = !DILocalVariable(name: "layout", scope: !536, file: !485, line: 116, type: !496, align: 8)
!541 = !DILocation(line: 116, column: 23, scope: !536, inlinedAt: !542)
!542 = !DILocation(line: 254, column: 22, scope: !484)
!543 = !DILocation(line: 254, column: 44, scope: !484)
!544 = !DILocation(line: 116, column: 37, scope: !536, inlinedAt: !542)
!545 = !DILocalVariable(name: "self", scope: !546, file: !523, line: 128, type: !529, align: 8)
!546 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h76c6d8eef66d94f1E", scope: !496, file: !523, line: 128, type: !524, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !527, retainedNodes: !547)
!547 = !{!545}
!548 = !DILocation(line: 128, column: 23, scope: !546, inlinedAt: !549)
!549 = !DILocation(line: 117, column: 41, scope: !536, inlinedAt: !542)
!550 = !DILocalVariable(name: "self", scope: !551, file: !523, line: 139, type: !529, align: 8)
!551 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h31f5a959b30ce9e3E", scope: !496, file: !523, line: 139, type: !524, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !552, retainedNodes: !553)
!552 = !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h31f5a959b30ce9e3E", scope: !496, file: !523, line: 139, type: !524, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!553 = !{!550}
!554 = !DILocation(line: 139, column: 24, scope: !551, inlinedAt: !555)
!555 = !DILocation(line: 117, column: 56, scope: !536, inlinedAt: !542)
!556 = !DILocalVariable(name: "self", arg: 1, scope: !557, file: !558, line: 95, type: !502)
!557 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17he8a7d962a1625e8fE", scope: !502, file: !558, line: 95, type: !559, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !561, retainedNodes: !562)
!558 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/alignment.rs", directory: "", checksumkind: CSK_MD5, checksum: "09998dabf99f2d06bc79b524351f25b6")
!559 = !DISubroutineType(types: !560)
!560 = !{!9, !502}
!561 = !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17he8a7d962a1625e8fE", scope: !502, file: !558, line: 95, type: !559, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!562 = !{!556}
!563 = !DILocation(line: 95, column: 27, scope: !557, inlinedAt: !564)
!564 = !DILocation(line: 140, column: 20, scope: !551, inlinedAt: !555)
!565 = !DILocation(line: 96, column: 9, scope: !557, inlinedAt: !564)
!566 = !{i64 1, i64 -9223372036854775807}
!567 = !DILocation(line: 117, column: 14, scope: !536, inlinedAt: !542)
!568 = !DILocation(line: 256, column: 6, scope: !484)
!569 = distinct !DISubprogram(name: "drop", linkageName: "_ZN68_$LT$alloc..ffi..c_str..CString$u20$as$u20$core..ops..drop..Drop$GT$4drop17h44532669ece1d5dfE", scope: !571, file: !570, line: 701, type: !572, scopeLine: 701, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !575)
!570 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/ffi/c_str.rs", directory: "", checksumkind: CSK_MD5, checksum: "6077afbc47f42db6dd4d4ab1ce5fcb00")
!571 = !DINamespace(name: "{impl#2}", scope: !398)
!572 = !DISubroutineType(types: !573)
!573 = !{null, !574}
!574 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::ffi::c_str::CString", baseType: !397, size: 64, align: 64, dwarfAddressSpace: 0)
!575 = !{!576}
!576 = !DILocalVariable(name: "self", arg: 1, scope: !569, file: !570, line: 701, type: !574)
!577 = !DILocation(line: 695, column: 51, scope: !578, inlinedAt: !598)
!578 = distinct !DISubprogram(name: "get_unchecked_mut<u8, usize>", linkageName: "_ZN4core5slice29_$LT$impl$u20$$u5b$T$u5d$$GT$17get_unchecked_mut17h06e11115ea138570E", scope: !580, file: !579, line: 695, type: !582, scopeLine: 695, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !596, retainedNodes: !589)
!579 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/slice/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "0e4d4565deba429279dd63f12c3964fc")
!580 = !DINamespace(name: "{impl#0}", scope: !581)
!581 = !DINamespace(name: "slice", scope: !36)
!582 = !DISubroutineType(types: !583)
!583 = !{!584, !585, !9}
!584 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut u8", baseType: !37, size: 64, align: 64, dwarfAddressSpace: 0)
!585 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&mut [u8]", file: !2, size: 128, align: 64, elements: !586, templateParams: !23, identifier: "5acbf15c847666982b641ea58cf98317")
!586 = !{!587, !588}
!587 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !585, file: !2, baseType: !220, size: 64, align: 64)
!588 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !585, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!589 = !{!590, !595}
!590 = !DILocalVariable(name: "self", arg: 1, scope: !578, file: !579, line: 695, type: !591)
!591 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*const [u8]", file: !2, size: 128, align: 64, elements: !592, templateParams: !23, identifier: "a329dffc2f36de2e98a77091932cf429")
!592 = !{!593, !594}
!593 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !591, file: !2, baseType: !220, size: 64, align: 64)
!594 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !591, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!595 = !DILocalVariable(name: "index", scope: !578, file: !579, line: 695, type: !9, align: 8)
!596 = !{!451, !597}
!597 = !DITemplateTypeParameter(name: "I", type: !9)
!598 = !DILocation(line: 703, column: 25, scope: !569)
!599 = !DILocation(line: 246, column: 33, scope: !600, inlinedAt: !615)
!600 = distinct !DISubprogram(name: "get_unchecked_mut<u8>", linkageName: "_ZN75_$LT$usize$u20$as$u20$core..slice..index..SliceIndex$LT$$u5b$T$u5d$$GT$$GT$17get_unchecked_mut17h365eac9eda635743E", scope: !602, file: !601, line: 246, type: !604, scopeLine: 246, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !450, retainedNodes: !610)
!601 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/slice/index.rs", directory: "", checksumkind: CSK_MD5, checksum: "2d8902f47e6e51d421a0aa3542006c3f")
!602 = !DINamespace(name: "{impl#2}", scope: !603)
!603 = !DINamespace(name: "index", scope: !581)
!604 = !DISubroutineType(types: !605)
!605 = !{!441, !9, !606}
!606 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*mut [u8]", file: !2, size: 128, align: 64, elements: !607, templateParams: !23, identifier: "bd558e033735f213c244d7572860f8f0")
!607 = !{!608, !609}
!608 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !606, file: !2, baseType: !220, size: 64, align: 64)
!609 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !606, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!610 = !{!611, !612, !613}
!611 = !DILocalVariable(name: "self", scope: !600, file: !601, line: 246, type: !9, align: 8)
!612 = !DILocalVariable(name: "slice", arg: 2, scope: !600, file: !601, line: 246, type: !606)
!613 = !DILocalVariable(name: "this", scope: !614, file: !601, line: 247, type: !9, align: 8)
!614 = distinct !DILexicalBlock(scope: !600, file: !601, line: 247, column: 9)
!615 = !DILocation(line: 702, column: 30, scope: !578, inlinedAt: !598)
!616 = !DILocation(line: 247, column: 13, scope: !614, inlinedAt: !615)
!617 = !DILocation(line: 250, column: 13, scope: !618, inlinedAt: !627)
!618 = !DILexicalBlockFile(scope: !619, file: !601, discriminator: 0)
!619 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN75_$LT$usize$u20$as$u20$core..slice..index..SliceIndex$LT$$u5b$T$u5d$$GT$$GT$17get_unchecked_mut7runtime17hda4b2e43f85b5bc0E", scope: !621, file: !620, line: 2507, type: !622, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !450, retainedNodes: !624)
!620 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/intrinsics.rs", directory: "", checksumkind: CSK_MD5, checksum: "7539ce1ad5cc4da50c7ebea7f944cff0")
!621 = !DINamespace(name: "get_unchecked_mut", scope: !602)
!622 = !DISubroutineType(types: !623)
!623 = !{null, !9, !606}
!624 = !{!625, !626}
!625 = !DILocalVariable(name: "this", scope: !618, file: !601, line: 250, type: !9, align: 8)
!626 = !DILocalVariable(name: "slice", arg: 2, scope: !618, file: !601, line: 250, type: !606)
!627 = !DILocation(line: 2519, column: 13, scope: !628, inlinedAt: !615)
!628 = !DILexicalBlockFile(scope: !614, file: !620, discriminator: 0)
!629 = !DILocation(line: 1016, column: 35, scope: !630, inlinedAt: !636)
!630 = distinct !DISubprogram(name: "add<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$3add17ha2854d15bee5c2b0E", scope: !423, file: !422, line: 1016, type: !631, scopeLine: 1016, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !450, retainedNodes: !633)
!631 = !DISubroutineType(types: !632)
!632 = !{!441, !441, !9}
!633 = !{!634, !635}
!634 = !DILocalVariable(name: "self", arg: 1, scope: !630, file: !422, line: 1016, type: !441)
!635 = !DILocalVariable(name: "count", scope: !630, file: !422, line: 1016, type: !9, align: 8)
!636 = !DILocation(line: 254, column: 32, scope: !614, inlinedAt: !615)
!637 = !DILocation(line: 701, column: 13, scope: !569)
!638 = !DILocation(line: 703, column: 14, scope: !569)
!639 = !{i64 1}
!640 = !DILocation(line: 695, column: 40, scope: !578, inlinedAt: !598)
!641 = !DILocation(line: 702, column: 48, scope: !578, inlinedAt: !598)
!642 = !DILocation(line: 246, column: 39, scope: !600, inlinedAt: !615)
!643 = !DILocalVariable(name: "self", arg: 1, scope: !644, file: !422, line: 1879, type: !606)
!644 = distinct !DISubprogram(name: "len<u8>", linkageName: "_ZN4core3ptr7mut_ptr41_$LT$impl$u20$$BP$mut$u20$$u5b$T$u5d$$GT$3len17h7d490c59063e0185E", scope: !645, file: !422, line: 1879, type: !646, scopeLine: 1879, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !450, retainedNodes: !648)
!645 = !DINamespace(name: "{impl#1}", scope: !424)
!646 = !DISubroutineType(types: !647)
!647 = !{!9, !606}
!648 = !{!643}
!649 = !DILocation(line: 1879, column: 22, scope: !644, inlinedAt: !650)
!650 = !DILocation(line: 252, column: 67, scope: !618, inlinedAt: !627)
!651 = !DILocalVariable(name: "self", arg: 1, scope: !652, file: !422, line: 2015, type: !606)
!652 = distinct !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr7mut_ptr41_$LT$impl$u20$$BP$mut$u20$$u5b$T$u5d$$GT$10as_mut_ptr17heabd2ebe1d59492dE", scope: !645, file: !422, line: 2015, type: !653, scopeLine: 2015, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !450, retainedNodes: !655)
!653 = !DISubroutineType(types: !654)
!654 = !{!441, !606}
!655 = !{!651}
!656 = !DILocation(line: 2015, column: 29, scope: !652, inlinedAt: !657)
!657 = !DILocation(line: 254, column: 19, scope: !614, inlinedAt: !615)
!658 = !DILocation(line: 2016, column: 9, scope: !652, inlinedAt: !657)
!659 = !DILocation(line: 1016, column: 29, scope: !630, inlinedAt: !636)
!660 = !DILocation(line: 1021, column: 18, scope: !630, inlinedAt: !636)
!661 = !DILocation(line: 703, column: 13, scope: !569)
!662 = !DILocation(line: 705, column: 6, scope: !569)
!663 = distinct !DISubprogram(name: "drop<[u8], alloc::alloc::Global>", linkageName: "_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h55f7326bf41d0ed1E", scope: !665, file: !664, line: 1227, type: !667, scopeLine: 1227, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !686, retainedNodes: !670)
!664 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/boxed.rs", directory: "", checksumkind: CSK_MD5, checksum: "220b829ed773aa995e7e1275cc5f1b0b")
!665 = !DINamespace(name: "{impl#8}", scope: !666)
!666 = !DINamespace(name: "boxed", scope: !400)
!667 = !DISubroutineType(types: !668)
!668 = !{null, !669}
!669 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::boxed::Box<[u8], alloc::alloc::Global>", baseType: !403, size: 64, align: 64, dwarfAddressSpace: 0)
!670 = !{!671, !672, !684}
!671 = !DILocalVariable(name: "self", arg: 1, scope: !663, file: !664, line: 1227, type: !669)
!672 = !DILocalVariable(name: "ptr", scope: !673, file: !664, line: 1230, type: !674, align: 8)
!673 = distinct !DILexicalBlock(scope: !663, file: !664, line: 1230, column: 9)
!674 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<[u8]>", scope: !675, file: !2, size: 128, align: 64, elements: !676, templateParams: !450, identifier: "988068c9b30508d1abe994f98ad2c9d2")
!675 = !DINamespace(name: "unique", scope: !45)
!676 = !{!677, !681}
!677 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !674, file: !2, baseType: !678, size: 128, align: 64)
!678 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<[u8]>", scope: !493, file: !2, size: 128, align: 64, elements: !679, templateParams: !450, identifier: "ea95251820f559e0bdd42ec243da4f79")
!679 = !{!680}
!680 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !678, file: !2, baseType: !591, size: 128, align: 64)
!681 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !674, file: !2, baseType: !682, align: 8)
!682 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<[u8]>", scope: !683, file: !2, align: 8, elements: !23, templateParams: !450, identifier: "15efd8fb975c51a9da858377d68720a6")
!683 = !DINamespace(name: "marker", scope: !36)
!684 = !DILocalVariable(name: "layout", scope: !685, file: !664, line: 1233, type: !496, align: 8)
!685 = distinct !DILexicalBlock(scope: !673, file: !664, line: 1233, column: 13)
!686 = !{!451, !687}
!687 = !DITemplateTypeParameter(name: "A", type: !491)
!688 = !DILocation(line: 1227, column: 13, scope: !663)
!689 = !DILocation(line: 1233, column: 17, scope: !685)
!690 = !DILocalVariable(name: "self", arg: 1, scope: !691, file: !523, line: 128, type: !529)
!691 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h76c6d8eef66d94f1E", scope: !496, file: !523, line: 128, type: !524, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !527, retainedNodes: !692)
!692 = !{!690}
!693 = !DILocation(line: 128, column: 23, scope: !691, inlinedAt: !694)
!694 = !DILocation(line: 1234, column: 23, scope: !685)
!695 = !DILocalVariable(name: "self", arg: 1, scope: !696, file: !513, line: 325, type: !492)
!696 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hfe823377ef58957cE", scope: !492, file: !513, line: 325, type: !514, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !450, declaration: !516, retainedNodes: !697)
!697 = !{!695}
!698 = !DILocation(line: 325, column: 25, scope: !696, inlinedAt: !699)
!699 = !DILocation(line: 142, column: 60, scope: !700, inlinedAt: !714)
!700 = distinct !DISubprogram(name: "cast<[u8], u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17hdbd251fc3ab6025bE", scope: !674, file: !701, line: 139, type: !702, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !710, declaration: !709, retainedNodes: !712)
!701 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/unique.rs", directory: "", checksumkind: CSK_MD5, checksum: "b03d94b280bcfecff8d78a47d618956e")
!702 = !DISubroutineType(types: !703)
!703 = !{!704, !674}
!704 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<u8>", scope: !675, file: !2, size: 64, align: 64, elements: !705, templateParams: !450, identifier: "9f4a21bc1f200edf4d7a824b1100c8dd")
!705 = !{!706, !707}
!706 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !704, file: !2, baseType: !492, size: 64, align: 64)
!707 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !704, file: !2, baseType: !708, align: 8)
!708 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<u8>", scope: !683, file: !2, align: 8, elements: !23, templateParams: !450, identifier: "74c925ef05305f202bb19a00dc87a715")
!709 = !DISubprogram(name: "cast<[u8], u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17hdbd251fc3ab6025bE", scope: !674, file: !701, line: 139, type: !702, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !710)
!710 = !{!451, !711}
!711 = !DITemplateTypeParameter(name: "U", type: !37)
!712 = !{!713}
!713 = !DILocalVariable(name: "self", scope: !700, file: !701, line: 139, type: !674, align: 8)
!714 = !DILocation(line: 1235, column: 50, scope: !685)
!715 = !DILocalVariable(name: "unique", scope: !716, file: !513, line: 796, type: !704, align: 8)
!716 = distinct !DISubprogram(name: "from<u8>", linkageName: "_ZN119_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..unique..Unique$LT$T$GT$$GT$$GT$4from17hc1654917f53019ccE", scope: !717, file: !513, line: 796, type: !718, scopeLine: 796, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !450, retainedNodes: !720)
!717 = !DINamespace(name: "{impl#16}", scope: !493)
!718 = !DISubroutineType(types: !719)
!719 = !{!492, !704}
!720 = !{!715}
!721 = !DILocation(line: 796, column: 13, scope: !716, inlinedAt: !722)
!722 = !DILocation(line: 1235, column: 35, scope: !685)
!723 = !DILocalVariable(name: "self", scope: !724, file: !701, line: 106, type: !704, align: 8)
!724 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h187d8e569b963acbE", scope: !704, file: !701, line: 106, type: !725, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !450, declaration: !727, retainedNodes: !728)
!725 = !DISubroutineType(types: !726)
!726 = !{!441, !704}
!727 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h187d8e569b963acbE", scope: !704, file: !701, line: 106, type: !725, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !450)
!728 = !{!723}
!729 = !DILocation(line: 106, column: 25, scope: !724, inlinedAt: !730)
!730 = !DILocation(line: 799, column: 48, scope: !716, inlinedAt: !722)
!731 = !DILocalVariable(name: "self", arg: 1, scope: !732, file: !513, line: 325, type: !492)
!732 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hfe823377ef58957cE", scope: !492, file: !513, line: 325, type: !514, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !450, declaration: !516, retainedNodes: !733)
!733 = !{!731}
!734 = !DILocation(line: 325, column: 25, scope: !732, inlinedAt: !735)
!735 = !DILocation(line: 107, column: 22, scope: !724, inlinedAt: !730)
!736 = !DILocation(line: 1230, column: 13, scope: !673)
!737 = !DILocalVariable(name: "self", scope: !738, file: !701, line: 106, type: !674, align: 8)
!738 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h18c7af698d1d884eE", scope: !674, file: !701, line: 106, type: !739, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !450, declaration: !741, retainedNodes: !742)
!739 = !DISubroutineType(types: !740)
!740 = !{!606, !674}
!741 = !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h18c7af698d1d884eE", scope: !674, file: !701, line: 106, type: !739, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !450)
!742 = !{!737}
!743 = !DILocation(line: 106, column: 25, scope: !738, inlinedAt: !744)
!744 = !DILocation(line: 1233, column: 52, scope: !673)
!745 = !DILocation(line: 139, column: 26, scope: !700, inlinedAt: !714)
!746 = !DILocation(line: 1230, column: 19, scope: !663)
!747 = !DILocalVariable(name: "self", arg: 1, scope: !748, file: !513, line: 325, type: !678)
!748 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h3f5e5382018675a8E", scope: !678, file: !513, line: 325, type: !749, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !450, declaration: !751, retainedNodes: !752)
!749 = !DISubroutineType(types: !750)
!750 = !{!606, !678}
!751 = !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h3f5e5382018675a8E", scope: !678, file: !513, line: 325, type: !749, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !450)
!752 = !{!747}
!753 = !DILocation(line: 325, column: 25, scope: !748, inlinedAt: !754)
!754 = !DILocation(line: 107, column: 22, scope: !738, inlinedAt: !744)
!755 = !DILocalVariable(name: "self", arg: 1, scope: !756, file: !513, line: 448, type: !678)
!756 = distinct !DISubprogram(name: "cast<[u8], u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h237b9062a16606c8E", scope: !678, file: !513, line: 448, type: !757, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !710, declaration: !759, retainedNodes: !760)
!757 = !DISubroutineType(types: !758)
!758 = !{!492, !678}
!759 = !DISubprogram(name: "cast<[u8], u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h237b9062a16606c8E", scope: !678, file: !513, line: 448, type: !757, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !710)
!760 = !{!755}
!761 = !DILocation(line: 448, column: 26, scope: !756, inlinedAt: !762)
!762 = !DILocation(line: 142, column: 53, scope: !700, inlinedAt: !714)
!763 = !DILocalVariable(name: "self", arg: 1, scope: !764, file: !513, line: 325, type: !678)
!764 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h3f5e5382018675a8E", scope: !678, file: !513, line: 325, type: !749, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !450, declaration: !751, retainedNodes: !765)
!765 = !{!763}
!766 = !DILocation(line: 325, column: 25, scope: !764, inlinedAt: !767)
!767 = !DILocation(line: 450, column: 46, scope: !756, inlinedAt: !762)
!768 = !DILocation(line: 1233, column: 48, scope: !673)
!769 = !DILocalVariable(name: "t", arg: 1, scope: !770, file: !523, line: 197, type: !591)
!770 = distinct !DISubprogram(name: "for_value_raw<[u8]>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17h92af88f7cb9b5a09E", scope: !496, file: !523, line: 197, type: !771, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !450, declaration: !773, retainedNodes: !774)
!771 = !DISubroutineType(types: !772)
!772 = !{!496, !591}
!773 = !DISubprogram(name: "for_value_raw<[u8]>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17h92af88f7cb9b5a09E", scope: !496, file: !523, line: 197, type: !771, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !450)
!774 = !{!769, !775, !777}
!775 = !DILocalVariable(name: "size", scope: !776, file: !523, line: 199, type: !9, align: 8)
!776 = distinct !DILexicalBlock(scope: !770, file: !523, line: 199, column: 9)
!777 = !DILocalVariable(name: "align", scope: !776, file: !523, line: 199, type: !9, align: 8)
!778 = !DILocation(line: 197, column: 50, scope: !770, inlinedAt: !779)
!779 = !DILocation(line: 1233, column: 26, scope: !673)
!780 = !DILocalVariable(name: "val", arg: 1, scope: !781, file: !782, line: 392, type: !591)
!781 = distinct !DISubprogram(name: "size_of_val_raw<[u8]>", linkageName: "_ZN4core3mem15size_of_val_raw17hf25b2aa32e9244e4E", scope: !783, file: !782, line: 392, type: !784, scopeLine: 392, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !450, retainedNodes: !786)
!782 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "649b5410b75659e664abe347c740dcc3")
!783 = !DINamespace(name: "mem", scope: !36)
!784 = !DISubroutineType(types: !785)
!785 = !{!9, !591}
!786 = !{!780}
!787 = !DILocation(line: 392, column: 48, scope: !781, inlinedAt: !788)
!788 = !DILocation(line: 199, column: 39, scope: !770, inlinedAt: !779)
!789 = !DILocalVariable(name: "val", arg: 1, scope: !790, file: !782, line: 534, type: !591)
!790 = distinct !DISubprogram(name: "align_of_val_raw<[u8]>", linkageName: "_ZN4core3mem16align_of_val_raw17hf057b29fac24734dE", scope: !783, file: !782, line: 534, type: !784, scopeLine: 534, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !450, retainedNodes: !791)
!791 = !{!789}
!792 = !DILocation(line: 534, column: 49, scope: !790, inlinedAt: !793)
!793 = !DILocation(line: 199, column: 64, scope: !770, inlinedAt: !779)
!794 = !DILocation(line: 394, column: 14, scope: !781, inlinedAt: !788)
!795 = !DILocation(line: 536, column: 14, scope: !790, inlinedAt: !793)
!796 = !DILocation(line: 199, column: 38, scope: !770, inlinedAt: !779)
!797 = !DILocation(line: 199, column: 14, scope: !776, inlinedAt: !779)
!798 = !DILocalVariable(name: "size", arg: 1, scope: !799, file: !523, line: 118, type: !9)
!799 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17he1e29b4096aa2315E", scope: !496, file: !523, line: 118, type: !800, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !802, retainedNodes: !803)
!800 = !DISubroutineType(types: !801)
!801 = !{!496, !9, !9}
!802 = !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17he1e29b4096aa2315E", scope: !496, file: !523, line: 118, type: !800, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!803 = !{!798, !804}
!804 = !DILocalVariable(name: "align", arg: 2, scope: !799, file: !523, line: 118, type: !9)
!805 = !DILocation(line: 118, column: 51, scope: !799, inlinedAt: !806)
!806 = !DILocation(line: 201, column: 18, scope: !776, inlinedAt: !779)
!807 = !DILocation(line: 199, column: 20, scope: !776, inlinedAt: !779)
!808 = !DILocation(line: 118, column: 64, scope: !799, inlinedAt: !806)
!809 = !DILocalVariable(name: "align", arg: 1, scope: !810, file: !558, line: 77, type: !9)
!810 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h408e64e4a1e7e98dE", scope: !502, file: !558, line: 77, type: !811, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !813, retainedNodes: !814)
!811 = !DISubroutineType(types: !812)
!812 = !{!502, !9}
!813 = !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h408e64e4a1e7e98dE", scope: !502, file: !558, line: 77, type: !811, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!814 = !{!809}
!815 = !DILocation(line: 77, column: 39, scope: !810, inlinedAt: !816)
!816 = !DILocation(line: 120, column: 40, scope: !799, inlinedAt: !806)
!817 = !DILocalVariable(name: "align", arg: 1, scope: !818, file: !558, line: 80, type: !9)
!818 = !DILexicalBlockFile(scope: !819, file: !558, discriminator: 0)
!819 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !820, file: !620, line: 2507, type: !822, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !824)
!820 = !DINamespace(name: "new_unchecked", scope: !821)
!821 = !DINamespace(name: "{impl#0}", scope: !44)
!822 = !DISubroutineType(types: !823)
!823 = !{null, !9}
!824 = !{!817}
!825 = !DILocation(line: 80, column: 13, scope: !818, inlinedAt: !826)
!826 = !DILocation(line: 2519, column: 13, scope: !827, inlinedAt: !816)
!827 = !DILexicalBlockFile(scope: !810, file: !620, discriminator: 0)
!828 = !DILocalVariable(name: "self", arg: 1, scope: !829, file: !830, line: 1267, type: !9)
!829 = !DILexicalBlockFile(scope: !831, file: !830, discriminator: 0)
!830 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "485b7f1260dde1d93a4b675baf0b06e5")
!831 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !833, file: !832, line: 2169, type: !835, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !837)
!832 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/uint_macros.rs", directory: "", checksumkind: CSK_MD5, checksum: "9f9a8c2611080e433b531f707b01187e")
!833 = !DINamespace(name: "{impl#11}", scope: !834)
!834 = !DINamespace(name: "num", scope: !36)
!835 = !DISubroutineType(types: !836)
!836 = !{!427, !9}
!837 = !{!828}
!838 = !DILocation(line: 1267, column: 5, scope: !829, inlinedAt: !839)
!839 = !DILocation(line: 82, column: 41, scope: !818, inlinedAt: !826)
!840 = !DILocalVariable(name: "self", arg: 1, scope: !841, file: !830, line: 1267, type: !9)
!841 = !DILexicalBlockFile(scope: !842, file: !830, discriminator: 0)
!842 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !833, file: !832, line: 106, type: !843, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !845)
!843 = !DISubroutineType(types: !844)
!844 = !{!244, !9}
!845 = !{!840}
!846 = !DILocation(line: 1267, column: 5, scope: !841, inlinedAt: !847)
!847 = !DILocation(line: 2170, column: 18, scope: !831, inlinedAt: !839)
!848 = !DILocation(line: 120, column: 18, scope: !799, inlinedAt: !806)
!849 = !DILocation(line: 129, column: 9, scope: !691, inlinedAt: !694)
!850 = !DILocation(line: 1234, column: 16, scope: !685)
!851 = !DILocation(line: 1234, column: 13, scope: !685)
!852 = !DILocation(line: 450, column: 41, scope: !756, inlinedAt: !762)
!853 = !DILocalVariable(name: "ptr", arg: 1, scope: !854, file: !513, line: 197, type: !441)
!854 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hf688ac50c9d65ff0E", scope: !492, file: !513, line: 197, type: !855, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !450, declaration: !857, retainedNodes: !858)
!855 = !DISubroutineType(types: !856)
!856 = !{!492, !441}
!857 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hf688ac50c9d65ff0E", scope: !492, file: !513, line: 197, type: !855, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !450)
!858 = !{!853}
!859 = !DILocation(line: 197, column: 39, scope: !854, inlinedAt: !860)
!860 = !DILocation(line: 450, column: 18, scope: !756, inlinedAt: !762)
!861 = !DILocalVariable(name: "ptr", arg: 1, scope: !862, file: !513, line: 200, type: !441)
!862 = !DILexicalBlockFile(scope: !863, file: !513, discriminator: 0)
!863 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h975cd37571507e03E", scope: !864, file: !620, line: 2507, type: !866, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !450, retainedNodes: !868)
!864 = !DINamespace(name: "new_unchecked", scope: !865)
!865 = !DINamespace(name: "{impl#3}", scope: !493)
!866 = !DISubroutineType(types: !867)
!867 = !{null, !441}
!868 = !{!861}
!869 = !DILocation(line: 200, column: 13, scope: !862, inlinedAt: !870)
!870 = !DILocation(line: 2519, column: 13, scope: !871, inlinedAt: !860)
!871 = !DILexicalBlockFile(scope: !854, file: !620, discriminator: 0)
!872 = !DILocalVariable(name: "self", arg: 1, scope: !873, file: !422, line: 34, type: !441)
!873 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hfcac78b6c8071d20E", scope: !423, file: !422, line: 34, type: !439, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !450, retainedNodes: !874)
!874 = !{!872}
!875 = !DILocation(line: 34, column: 26, scope: !873, inlinedAt: !876)
!876 = !DILocation(line: 200, column: 138, scope: !862, inlinedAt: !870)
!877 = !DILocation(line: 201, column: 13, scope: !854, inlinedAt: !860)
!878 = !DILocation(line: 326, column: 9, scope: !696, inlinedAt: !699)
!879 = !DILocalVariable(name: "ptr", arg: 1, scope: !880, file: !701, line: 88, type: !441)
!880 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h115de02613de3811E", scope: !704, file: !701, line: 88, type: !881, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !450, declaration: !883, retainedNodes: !884)
!881 = !DISubroutineType(types: !882)
!882 = !{!704, !441}
!883 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h115de02613de3811E", scope: !704, file: !701, line: 88, type: !881, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !450)
!884 = !{!879}
!885 = !DILocation(line: 88, column: 39, scope: !880, inlinedAt: !886)
!886 = !DILocation(line: 142, column: 18, scope: !700, inlinedAt: !714)
!887 = !DILocalVariable(name: "ptr", arg: 1, scope: !888, file: !513, line: 197, type: !441)
!888 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hf688ac50c9d65ff0E", scope: !492, file: !513, line: 197, type: !855, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !450, declaration: !857, retainedNodes: !889)
!889 = !{!887}
!890 = !DILocation(line: 197, column: 39, scope: !888, inlinedAt: !891)
!891 = !DILocation(line: 90, column: 36, scope: !880, inlinedAt: !886)
!892 = !DILocalVariable(name: "ptr", arg: 1, scope: !893, file: !513, line: 200, type: !441)
!893 = !DILexicalBlockFile(scope: !894, file: !513, discriminator: 0)
!894 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h975cd37571507e03E", scope: !864, file: !620, line: 2507, type: !866, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !450, retainedNodes: !895)
!895 = !{!892}
!896 = !DILocation(line: 200, column: 13, scope: !893, inlinedAt: !897)
!897 = !DILocation(line: 2519, column: 13, scope: !898, inlinedAt: !891)
!898 = !DILexicalBlockFile(scope: !888, file: !620, discriminator: 0)
!899 = !DILocalVariable(name: "self", arg: 1, scope: !900, file: !422, line: 34, type: !441)
!900 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hfcac78b6c8071d20E", scope: !423, file: !422, line: 34, type: !439, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !450, retainedNodes: !901)
!901 = !{!899}
!902 = !DILocation(line: 34, column: 26, scope: !900, inlinedAt: !903)
!903 = !DILocation(line: 200, column: 138, scope: !893, inlinedAt: !897)
!904 = !DILocation(line: 201, column: 13, scope: !888, inlinedAt: !891)
!905 = !DILocation(line: 326, column: 9, scope: !732, inlinedAt: !735)
!906 = !DILocalVariable(name: "ptr", arg: 1, scope: !907, file: !513, line: 197, type: !441)
!907 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hf688ac50c9d65ff0E", scope: !492, file: !513, line: 197, type: !855, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !450, declaration: !857, retainedNodes: !908)
!908 = !{!906}
!909 = !DILocation(line: 197, column: 39, scope: !907, inlinedAt: !910)
!910 = !DILocation(line: 799, column: 18, scope: !716, inlinedAt: !722)
!911 = !DILocalVariable(name: "ptr", arg: 1, scope: !912, file: !513, line: 200, type: !441)
!912 = !DILexicalBlockFile(scope: !913, file: !513, discriminator: 0)
!913 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h975cd37571507e03E", scope: !864, file: !620, line: 2507, type: !866, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !450, retainedNodes: !914)
!914 = !{!911}
!915 = !DILocation(line: 200, column: 13, scope: !912, inlinedAt: !916)
!916 = !DILocation(line: 2519, column: 13, scope: !917, inlinedAt: !910)
!917 = !DILexicalBlockFile(scope: !907, file: !620, discriminator: 0)
!918 = !DILocalVariable(name: "self", arg: 1, scope: !919, file: !422, line: 34, type: !441)
!919 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hfcac78b6c8071d20E", scope: !423, file: !422, line: 34, type: !439, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !450, retainedNodes: !920)
!920 = !{!918}
!921 = !DILocation(line: 34, column: 26, scope: !919, inlinedAt: !922)
!922 = !DILocation(line: 200, column: 138, scope: !912, inlinedAt: !916)
!923 = !DILocation(line: 201, column: 13, scope: !907, inlinedAt: !910)
!924 = !DILocation(line: 1235, column: 17, scope: !685)
!925 = !DILocation(line: 1238, column: 6, scope: !663)
!926 = distinct !DISubprogram(name: "main", linkageName: "_ZN33c_malloc_rust_cstring_from_raw_ub4main17h604abe81e158151dE", scope: !928, file: !927, line: 8, type: !21, scopeLine: 8, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !30, templateParams: !23, retainedNodes: !929)
!927 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "ef9f3af59ff3d724abc2964d4bb06936")
!928 = !DINamespace(name: "c_malloc_rust_cstring_from_raw_ub", scope: null)
!929 = !{!930, !932}
!930 = !DILocalVariable(name: "p", scope: !931, file: !927, line: 10, type: !428, align: 8)
!931 = distinct !DILexicalBlock(scope: !926, file: !927, line: 10, column: 9)
!932 = !DILocalVariable(name: "owned", scope: !933, file: !927, line: 12, type: !397, align: 8)
!933 = distinct !DILexicalBlock(scope: !931, file: !927, line: 12, column: 9)
!934 = !DILocation(line: 12, column: 13, scope: !933)
!935 = !DILocation(line: 10, column: 17, scope: !926)
!936 = !DILocation(line: 10, column: 13, scope: !931)
!937 = !DILocation(line: 11, column: 12, scope: !931)
!938 = !DILocation(line: 12, column: 21, scope: !931)
!939 = !DILocalVariable(name: "x", arg: 1, scope: !940, file: !941, line: 100, type: !944)
!940 = distinct !DISubprogram(name: "new_debug<alloc::ffi::c_str::CString>", linkageName: "_ZN4core3fmt2rt8Argument9new_debug17h9171d563a8a2156dE", scope: !273, file: !941, line: 100, type: !942, scopeLine: 100, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !409, declaration: !945, retainedNodes: !946)
!941 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/fmt/rt.rs", directory: "", checksumkind: CSK_MD5, checksum: "31eddffc1303c18bd294e608e49a0de2")
!942 = !DISubroutineType(types: !943)
!943 = !{!273, !944}
!944 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::ffi::c_str::CString", baseType: !397, size: 64, align: 64, dwarfAddressSpace: 0)
!945 = !DISubprogram(name: "new_debug<alloc::ffi::c_str::CString>", linkageName: "_ZN4core3fmt2rt8Argument9new_debug17h9171d563a8a2156dE", scope: !273, file: !941, line: 100, type: !942, scopeLine: 100, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !409)
!946 = !{!939}
!947 = !DILocation(line: 100, column: 36, scope: !940, inlinedAt: !948)
!948 = distinct !DILocation(line: 13, column: 9, scope: !933)
!949 = !DILocalVariable(name: "x", arg: 1, scope: !950, file: !941, line: 83, type: !944)
!950 = distinct !DISubprogram(name: "new<alloc::ffi::c_str::CString>", linkageName: "_ZN4core3fmt2rt8Argument3new17hba885689dd3d6bc9E", scope: !273, file: !941, line: 83, type: !951, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !409, declaration: !956, retainedNodes: !957)
!951 = !DISubroutineType(types: !952)
!952 = !{!273, !944, !953}
!953 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "fn(&alloc::ffi::c_str::CString, &mut core::fmt::Formatter) -> core::result::Result<(), core::fmt::Error>", baseType: !954, size: 64, align: 64, dwarfAddressSpace: 0)
!954 = !DISubroutineType(types: !955)
!955 = !{!283, !944, !300}
!956 = !DISubprogram(name: "new<alloc::ffi::c_str::CString>", linkageName: "_ZN4core3fmt2rt8Argument3new17hba885689dd3d6bc9E", scope: !273, file: !941, line: 83, type: !951, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !409)
!957 = !{!949, !958}
!958 = !DILocalVariable(name: "f", arg: 2, scope: !950, file: !941, line: 83, type: !953)
!959 = !DILocation(line: 83, column: 19, scope: !950, inlinedAt: !960)
!960 = distinct !DILocation(line: 101, column: 9, scope: !940, inlinedAt: !948)
!961 = !DILocation(line: 101, column: 22, scope: !940, inlinedAt: !948)
!962 = !DILocation(line: 83, column: 29, scope: !950, inlinedAt: !960)
!963 = !DILocation(line: 92, column: 18, scope: !950, inlinedAt: !960)
!964 = !DILocation(line: 102, column: 6, scope: !940, inlinedAt: !948)
!965 = !DILocation(line: 15, column: 2, scope: !926)
!966 = !DILocation(line: 14, column: 5, scope: !931)
!967 = !DILocation(line: 13, column: 9, scope: !933)
!968 = !DILocation(line: 8, column: 1, scope: !926)
