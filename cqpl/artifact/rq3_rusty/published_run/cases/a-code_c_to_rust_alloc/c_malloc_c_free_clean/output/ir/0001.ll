; ModuleID = '/tmp/project/target/debug/deps/c_malloc_c_free_clean-337948932ef22c31.ll'
source_filename = "27irrr71sbj4nb7g"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::fmt::Arguments<'_>" = type { { ptr, i64 }, { ptr, i64 }, { ptr, i64 } }

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hfbc5c198adbc945eE", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h638d9bc240ed3684E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h3520cb52a8f76150E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h3520cb52a8f76150E" }>, align 8, !dbg !0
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
define internal void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17hd4733eefd8f68175E(ptr %f) unnamed_addr #0 !dbg !44 {
start:
  %result.dbg.spill = alloca {}, align 1
  %f.dbg.spill = alloca ptr, align 8
  %dummy.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !57, metadata !DIExpression()), !dbg !65
  store ptr %f, ptr %f.dbg.spill, align 8, !dbg !65
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !51, metadata !DIExpression()), !dbg !67
  call void @llvm.dbg.declare(metadata ptr %result.dbg.spill, metadata !52, metadata !DIExpression()), !dbg !68
  call void @_ZN4core3ops8function6FnOnce9call_once17h4f412caac0d8bcabE(ptr %f), !dbg !69
  call void asm sideeffect "", "~{memory}"(), !dbg !70, !srcloc !71
  ret void, !dbg !72
}

; Function Attrs: nonlazybind uwtable
define hidden i64 @_ZN3std2rt10lang_start17h886fe0fdc6a21ac8E(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !dbg !73 {
start:
  %v.dbg.spill = alloca i64, align 8
  %sigpipe.dbg.spill = alloca i8, align 1
  %argv.dbg.spill = alloca ptr, align 8
  %argc.dbg.spill = alloca i64, align 8
  %main.dbg.spill = alloca ptr, align 8
  %_8 = alloca ptr, align 8
  %_5 = alloca i64, align 8
  store ptr %main, ptr %main.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %main.dbg.spill, metadata !81, metadata !DIExpression()), !dbg !87
  store i64 %argc, ptr %argc.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %argc.dbg.spill, metadata !82, metadata !DIExpression()), !dbg !88
  store ptr %argv, ptr %argv.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %argv.dbg.spill, metadata !83, metadata !DIExpression()), !dbg !89
  store i8 %sigpipe, ptr %sigpipe.dbg.spill, align 1
  call void @llvm.dbg.declare(metadata ptr %sigpipe.dbg.spill, metadata !84, metadata !DIExpression()), !dbg !90
  store ptr %main, ptr %_8, align 8, !dbg !91
  %0 = call i64 @_ZN3std2rt19lang_start_internal17h7a7eedd630d50e0eE(ptr align 1 %_8, ptr align 8 @vtable.0, i64 %argc, ptr %argv, i8 %sigpipe), !dbg !92
  store i64 %0, ptr %_5, align 8, !dbg !92
  %v = load i64, ptr %_5, align 8, !dbg !93, !noundef !23
  store i64 %v, ptr %v.dbg.spill, align 8, !dbg !93
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill, metadata !85, metadata !DIExpression()), !dbg !94
  ret i64 %v, !dbg !95
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h3520cb52a8f76150E"(ptr align 8 %_1) unnamed_addr #2 !dbg !96 {
start:
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca i8, align 1
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !102, metadata !DIExpression(DW_OP_deref)), !dbg !103
  %_4 = load ptr, ptr %_1, align 8, !dbg !104, !nonnull !23, !noundef !23
  call void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17hd4733eefd8f68175E(ptr %_4), !dbg !105
  %self = call i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17he2e8aab4389d78b3E"(), !dbg !105
  store i8 %self, ptr %self.dbg.spill, align 1, !dbg !105
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !106, metadata !DIExpression()), !dbg !124
  store ptr %self.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !105
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !126, metadata !DIExpression()), !dbg !135
  %_0 = zext i8 %self to i32, !dbg !137
  ret i32 %_0, !dbg !138
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3fmt9Arguments6new_v117hf61bcb019e14ff89E(ptr sret(%"core::fmt::Arguments<'_>") align 8 %_0, ptr align 8 %pieces.0, i64 %pieces.1, ptr align 8 %args.0, i64 %args.1) unnamed_addr #2 !dbg !139 {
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
  call void @llvm.dbg.declare(metadata ptr %pieces.dbg.spill, metadata !269, metadata !DIExpression()), !dbg !271
  %2 = getelementptr inbounds { ptr, i64 }, ptr %args.dbg.spill, i32 0, i32 0
  store ptr %args.0, ptr %2, align 8
  %3 = getelementptr inbounds { ptr, i64 }, ptr %args.dbg.spill, i32 0, i32 1
  store i64 %args.1, ptr %3, align 8
  call void @llvm.dbg.declare(metadata ptr %args.dbg.spill, metadata !270, metadata !DIExpression()), !dbg !272
  %_4 = icmp ult i64 %pieces.1, %args.1, !dbg !273
  br i1 %_4, label %bb1, label %bb2, !dbg !273

bb2:                                              ; preds = %start
  %_9 = add i64 %args.1, 1, !dbg !274
  %_7 = icmp ugt i64 %pieces.1, %_9, !dbg !275
  %4 = zext i1 %_7 to i8, !dbg !273
  store i8 %4, ptr %_3, align 1, !dbg !273
  br label %bb3, !dbg !273

bb1:                                              ; preds = %start
  store i8 1, ptr %_3, align 1, !dbg !273
  br label %bb3, !dbg !273

bb3:                                              ; preds = %bb1, %bb2
  %5 = load i8, ptr %_3, align 1, !dbg !273, !range !276, !noundef !23
  %6 = trunc i8 %5 to i1, !dbg !273
  br i1 %6, label %bb4, label %bb5, !dbg !273

bb5:                                              ; preds = %bb3
  store ptr null, ptr %_14, align 8, !dbg !277
  %7 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !278
  store ptr %pieces.0, ptr %7, align 8, !dbg !278
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !278
  store i64 %pieces.1, ptr %8, align 8, !dbg !278
  %9 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !278
  %10 = load ptr, ptr %9, align 8, !dbg !278, !align !279, !noundef !23
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !278
  %12 = load i64, ptr %11, align 8, !dbg !278
  %13 = getelementptr inbounds %"core::fmt::Arguments<'_>", ptr %_0, i32 0, i32 2, !dbg !278
  %14 = getelementptr inbounds { ptr, i64 }, ptr %13, i32 0, i32 0, !dbg !278
  store ptr %10, ptr %14, align 8, !dbg !278
  %15 = getelementptr inbounds { ptr, i64 }, ptr %13, i32 0, i32 1, !dbg !278
  store i64 %12, ptr %15, align 8, !dbg !278
  %16 = getelementptr inbounds %"core::fmt::Arguments<'_>", ptr %_0, i32 0, i32 1, !dbg !278
  %17 = getelementptr inbounds { ptr, i64 }, ptr %16, i32 0, i32 0, !dbg !278
  store ptr %args.0, ptr %17, align 8, !dbg !278
  %18 = getelementptr inbounds { ptr, i64 }, ptr %16, i32 0, i32 1, !dbg !278
  store i64 %args.1, ptr %18, align 8, !dbg !278
  ret void, !dbg !280

bb4:                                              ; preds = %bb3
  %19 = getelementptr inbounds { ptr, i64 }, ptr %pieces.dbg.spill1, i32 0, i32 0, !dbg !281
  store ptr @alloc_560206a49c61adca6f3f0639a12632eb, ptr %19, align 8, !dbg !281
  %20 = getelementptr inbounds { ptr, i64 }, ptr %pieces.dbg.spill1, i32 0, i32 1, !dbg !281
  store i64 1, ptr %20, align 8, !dbg !281
  call void @llvm.dbg.declare(metadata ptr %pieces.dbg.spill1, metadata !282, metadata !DIExpression()), !dbg !288
  store ptr null, ptr %_16, align 8, !dbg !292
  %21 = getelementptr inbounds { ptr, i64 }, ptr %_12, i32 0, i32 0, !dbg !293
  store ptr @alloc_560206a49c61adca6f3f0639a12632eb, ptr %21, align 8, !dbg !293
  %22 = getelementptr inbounds { ptr, i64 }, ptr %_12, i32 0, i32 1, !dbg !293
  store i64 1, ptr %22, align 8, !dbg !293
  %23 = getelementptr inbounds { ptr, i64 }, ptr %_16, i32 0, i32 0, !dbg !293
  %24 = load ptr, ptr %23, align 8, !dbg !293, !align !279, !noundef !23
  %25 = getelementptr inbounds { ptr, i64 }, ptr %_16, i32 0, i32 1, !dbg !293
  %26 = load i64, ptr %25, align 8, !dbg !293
  %27 = getelementptr inbounds %"core::fmt::Arguments<'_>", ptr %_12, i32 0, i32 2, !dbg !293
  %28 = getelementptr inbounds { ptr, i64 }, ptr %27, i32 0, i32 0, !dbg !293
  store ptr %24, ptr %28, align 8, !dbg !293
  %29 = getelementptr inbounds { ptr, i64 }, ptr %27, i32 0, i32 1, !dbg !293
  store i64 %26, ptr %29, align 8, !dbg !293
  %30 = getelementptr inbounds %"core::fmt::Arguments<'_>", ptr %_12, i32 0, i32 1, !dbg !293
  %31 = getelementptr inbounds { ptr, i64 }, ptr %30, i32 0, i32 0, !dbg !293
  store ptr @alloc_513570631223a12912d85da2bec3b15a, ptr %31, align 8, !dbg !293
  %32 = getelementptr inbounds { ptr, i64 }, ptr %30, i32 0, i32 1, !dbg !293
  store i64 0, ptr %32, align 8, !dbg !293
  call void @_ZN4core9panicking9panic_fmt17he18bda85bf9a5cefE(ptr align 8 %_12, ptr align 8 @alloc_9045ad2aab67df252f84709a62d3063f) #8, !dbg !294
  unreachable, !dbg !294
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h638d9bc240ed3684E"(ptr %_1) unnamed_addr #2 !dbg !295 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !304, metadata !DIExpression()), !dbg !309
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !305, metadata !DIExpression()), !dbg !309
  %0 = load ptr, ptr %_1, align 8, !dbg !309, !nonnull !23, !noundef !23
  %_0 = call i32 @_ZN4core3ops8function6FnOnce9call_once17h50817bfd493d08f4E(ptr %0), !dbg !309
  ret i32 %_0, !dbg !309
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3ops8function6FnOnce9call_once17h4f412caac0d8bcabE(ptr %_1) unnamed_addr #2 !dbg !310 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !312, metadata !DIExpression()), !dbg !316
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !313, metadata !DIExpression()), !dbg !316
  call void %_1(), !dbg !316
  ret void, !dbg !316
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_ZN4core3ops8function6FnOnce9call_once17h50817bfd493d08f4E(ptr %0) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !317 {
start:
  %1 = alloca { ptr, i32 }, align 8
  %_2 = alloca {}, align 1
  %_1 = alloca ptr, align 8
  store ptr %0, ptr %_1, align 8
  call void @llvm.dbg.declare(metadata ptr %_1, metadata !321, metadata !DIExpression()), !dbg !323
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !322, metadata !DIExpression()), !dbg !323
  %_0 = invoke i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h3520cb52a8f76150E"(ptr align 8 %_1)
          to label %bb1 unwind label %cleanup, !dbg !323

bb3:                                              ; preds = %cleanup
  %2 = load ptr, ptr %1, align 8, !dbg !323, !noundef !23
  %3 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1, !dbg !323
  %4 = load i32, ptr %3, align 8, !dbg !323, !noundef !23
  %5 = insertvalue { ptr, i32 } poison, ptr %2, 0, !dbg !323
  %6 = insertvalue { ptr, i32 } %5, i32 %4, 1, !dbg !323
  resume { ptr, i32 } %6, !dbg !323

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
  ret i32 %_0, !dbg !323
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @"_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h3b7b168366e7a464E"(ptr %self) unnamed_addr #2 !dbg !324 {
start:
  %ptr.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !334, metadata !DIExpression()), !dbg !337
  store ptr %self, ptr %ptr.dbg.spill, align 8, !dbg !338
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !339, metadata !DIExpression()), !dbg !346
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !348, metadata !DIExpression()), !dbg !355
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !357, metadata !DIExpression()), !dbg !365
  %_3 = ptrtoint ptr %self to i64, !dbg !367
  %_0 = icmp eq i64 %_3, 0, !dbg !368
  ret i1 %_0, !dbg !369
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hfbc5c198adbc945eE"(ptr align 8 %_1) unnamed_addr #2 !dbg !370 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !375, metadata !DIExpression()), !dbg !378
  ret void, !dbg !378
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17he2e8aab4389d78b3E"() unnamed_addr #2 !dbg !379 {
start:
  %_1.dbg.spill = alloca {}, align 1
  %self.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !384, metadata !DIExpression()), !dbg !386
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !385, metadata !DIExpression()), !dbg !386
  ret i8 0, !dbg !387
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN21c_malloc_c_free_clean4main17hdf61a72c944e7618E() unnamed_addr #1 !dbg !388 {
start:
  %f.dbg.spill.i = alloca ptr, align 8
  %x.dbg.spill.i = alloca ptr, align 8
  %_0.i = alloca { ptr, ptr }, align 8
  %p.dbg.spill = alloca ptr, align 8
  %_9 = alloca [1 x { ptr, ptr }], align 8
  %_5 = alloca %"core::fmt::Arguments<'_>", align 8
  %p = call ptr @c_alloc_i32(i32 7), !dbg !394
  store ptr %p, ptr %p.dbg.spill, align 8, !dbg !394
  call void @llvm.dbg.declare(metadata ptr %p.dbg.spill, metadata !392, metadata !DIExpression()), !dbg !395
  %_2 = call zeroext i1 @"_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h3b7b168366e7a464E"(ptr %p), !dbg !396
  br i1 %_2, label %bb7, label %bb3, !dbg !396

bb3:                                              ; preds = %start
  %_16 = ptrtoint ptr %p to i64, !dbg !397
  %_19 = and i64 %_16, 3, !dbg !397
  %_20 = icmp eq i64 %_19, 0, !dbg !397
  %0 = call i1 @llvm.expect.i1(i1 %_20, i1 true), !dbg !397
  br i1 %0, label %bb8, label %panic, !dbg !397

bb7:                                              ; preds = %bb8, %start
  ret void, !dbg !398

bb8:                                              ; preds = %bb3
  store ptr %p, ptr %x.dbg.spill.i, align 8
  call void @llvm.dbg.declare(metadata ptr %x.dbg.spill.i, metadata !399, metadata !DIExpression()), !dbg !407
  call void @llvm.dbg.declare(metadata ptr %x.dbg.spill.i, metadata !409, metadata !DIExpression()), !dbg !419
  store ptr @"_ZN4core3fmt3num3imp52_$LT$impl$u20$core..fmt..Display$u20$for$u20$i32$GT$3fmt17h0f19bf440c123f6dE", ptr %f.dbg.spill.i, align 8, !dbg !421
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill.i, metadata !418, metadata !DIExpression()), !dbg !422
  store ptr %p, ptr %_0.i, align 8, !dbg !423
  %1 = getelementptr inbounds { ptr, ptr }, ptr %_0.i, i32 0, i32 1, !dbg !423
  store ptr @"_ZN4core3fmt3num3imp52_$LT$impl$u20$core..fmt..Display$u20$for$u20$i32$GT$3fmt17h0f19bf440c123f6dE", ptr %1, align 8, !dbg !423
  %2 = load ptr, ptr %_0.i, align 8, !dbg !424, !nonnull !23, !align !425, !noundef !23
  %3 = getelementptr inbounds { ptr, ptr }, ptr %_0.i, i32 0, i32 1, !dbg !424
  %4 = load ptr, ptr %3, align 8, !dbg !424, !nonnull !23, !noundef !23
  %5 = insertvalue { ptr, ptr } poison, ptr %2, 0, !dbg !424
  %6 = insertvalue { ptr, ptr } %5, ptr %4, 1, !dbg !424
  %_10.0 = extractvalue { ptr, ptr } %6, 0, !dbg !397
  %_10.1 = extractvalue { ptr, ptr } %6, 1, !dbg !397
  %7 = getelementptr inbounds [1 x { ptr, ptr }], ptr %_9, i64 0, i64 0, !dbg !397
  %8 = getelementptr inbounds { ptr, ptr }, ptr %7, i32 0, i32 0, !dbg !397
  store ptr %_10.0, ptr %8, align 8, !dbg !397
  %9 = getelementptr inbounds { ptr, ptr }, ptr %7, i32 0, i32 1, !dbg !397
  store ptr %_10.1, ptr %9, align 8, !dbg !397
  call void @_ZN4core3fmt9Arguments6new_v117hf61bcb019e14ff89E(ptr sret(%"core::fmt::Arguments<'_>") align 8 %_5, ptr align 8 @alloc_4ed11f17954caf7854f80f02ae34907e, i64 2, ptr align 8 %_9, i64 1), !dbg !397
  call void @_ZN3std2io5stdio6_print17hf964adb1e4cac88cE(ptr align 8 %_5), !dbg !397
  call void @c_free_i32(ptr %p), !dbg !426
  br label %bb7, !dbg !426

panic:                                            ; preds = %bb3
  call void @_ZN4core9panicking36panic_misaligned_pointer_dereference17h8add9e091ee42c03E(i64 4, i64 %_16, ptr align 8 @alloc_427a6ab645ef5e56849b2581573adcfe) #9, !dbg !397
  unreachable, !dbg !397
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

; Function Attrs: nonlazybind uwtable
declare ptr @c_alloc_i32(i32) unnamed_addr #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare i1 @llvm.expect.i1(i1, i1) #5

; Function Attrs: cold noinline noreturn nounwind nonlazybind uwtable
declare void @_ZN4core9panicking36panic_misaligned_pointer_dereference17h8add9e091ee42c03E(i64, i64, ptr align 8) unnamed_addr #6

; Function Attrs: nonlazybind uwtable
declare void @_ZN3std2io5stdio6_print17hf964adb1e4cac88cE(ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare void @c_free_i32(ptr) unnamed_addr #1

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #7 {
top:
  %2 = load volatile i8, ptr @__rustc_debug_gdb_scripts_section__, align 1
  %3 = sext i32 %0 to i64
  %4 = call i64 @_ZN3std2rt10lang_start17h886fe0fdc6a21ac8E(ptr @_ZN21c_malloc_c_free_clean4main17hdf61a72c944e7618E, i64 %3, ptr %1, i8 0)
  %5 = trunc i64 %4 to i32
  ret i32 %5
}

attributes #0 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { cold noinline noreturn nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #5 = { nocallback nofree nosync nounwind willreturn memory(none) }
attributes #6 = { cold noinline noreturn nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #7 = { nonlazybind "target-cpu"="x86-64" }
attributes #8 = { noreturn }
attributes #9 = { noreturn nounwind }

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
!30 = distinct !DICompileUnit(language: DW_LANG_Rust, file: !31, producer: "clang LLVM (rustc version 1.73.0-nightly (0d95f9132 2023-07-26))", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !32, globals: !43, splitDebugInlining: false)
!31 = !DIFile(filename: "src/main.rs/@/27irrr71sbj4nb7g", directory: "/tmp/project")
!32 = !{!33}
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
!43 = !{!0}
!44 = distinct !DISubprogram(name: "__rust_begin_short_backtrace<fn(), ()>", linkageName: "_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17hd4733eefd8f68175E", scope: !46, file: !45, line: 131, type: !48, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !54, retainedNodes: !50)
!45 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys_common/backtrace.rs", directory: "", checksumkind: CSK_MD5, checksum: "0553836ccb1e2c5bcd0b50f9a33399f2")
!46 = !DINamespace(name: "backtrace", scope: !47)
!47 = !DINamespace(name: "sys_common", scope: !17)
!48 = !DISubroutineType(types: !49)
!49 = !{null, !20}
!50 = !{!51, !52}
!51 = !DILocalVariable(name: "f", arg: 1, scope: !44, file: !45, line: 131, type: !20)
!52 = !DILocalVariable(name: "result", scope: !53, file: !45, line: 135, type: !7, align: 1)
!53 = distinct !DILexicalBlock(scope: !44, file: !45, line: 135, column: 5)
!54 = !{!55, !56}
!55 = !DITemplateTypeParameter(name: "F", type: !20)
!56 = !DITemplateTypeParameter(name: "T", type: !7)
!57 = !DILocalVariable(name: "dummy", scope: !58, file: !59, line: 292, type: !7, align: 1)
!58 = distinct !DISubprogram(name: "black_box<()>", linkageName: "_ZN4core4hint9black_box17h6ea2fdfbbbafb3cbE", scope: !60, file: !59, line: 292, type: !61, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !64, retainedNodes: !63)
!59 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/hint.rs", directory: "", checksumkind: CSK_MD5, checksum: "abfb30215b829e2044a72c49db9551bc")
!60 = !DINamespace(name: "hint", scope: !36)
!61 = !DISubroutineType(types: !62)
!62 = !{null, !7}
!63 = !{!57}
!64 = !{!56}
!65 = !DILocation(line: 292, column: 27, scope: !58, inlinedAt: !66)
!66 = !DILocation(line: 138, column: 5, scope: !53)
!67 = !DILocation(line: 131, column: 43, scope: !44)
!68 = !DILocation(line: 135, column: 9, scope: !53)
!69 = !DILocation(line: 135, column: 18, scope: !44)
!70 = !DILocation(line: 293, column: 5, scope: !58, inlinedAt: !66)
!71 = !{i32 1674299}
!72 = !DILocation(line: 141, column: 2, scope: !44)
!73 = distinct !DISubprogram(name: "lang_start<()>", linkageName: "_ZN3std2rt10lang_start17h886fe0fdc6a21ac8E", scope: !16, file: !74, line: 159, type: !75, scopeLine: 159, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !64, retainedNodes: !80)
!74 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/rt.rs", directory: "", checksumkind: CSK_MD5, checksum: "cc84fb732e98226bd431c2a38372d049")
!75 = !DISubroutineType(types: !76)
!76 = !{!77, !20, !77, !78, !37}
!77 = !DIBasicType(name: "isize", size: 64, encoding: DW_ATE_signed)
!78 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const *const u8", baseType: !79, size: 64, align: 64, dwarfAddressSpace: 0)
!79 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const u8", baseType: !37, size: 64, align: 64, dwarfAddressSpace: 0)
!80 = !{!81, !82, !83, !84, !85}
!81 = !DILocalVariable(name: "main", arg: 1, scope: !73, file: !74, line: 160, type: !20)
!82 = !DILocalVariable(name: "argc", arg: 2, scope: !73, file: !74, line: 161, type: !77)
!83 = !DILocalVariable(name: "argv", arg: 3, scope: !73, file: !74, line: 162, type: !78)
!84 = !DILocalVariable(name: "sigpipe", arg: 4, scope: !73, file: !74, line: 163, type: !37)
!85 = !DILocalVariable(name: "v", scope: !86, file: !74, line: 165, type: !77, align: 8)
!86 = distinct !DILexicalBlock(scope: !73, file: !74, line: 165, column: 5)
!87 = !DILocation(line: 160, column: 5, scope: !73)
!88 = !DILocation(line: 161, column: 5, scope: !73)
!89 = !DILocation(line: 162, column: 5, scope: !73)
!90 = !DILocation(line: 163, column: 5, scope: !73)
!91 = !DILocation(line: 166, column: 10, scope: !73)
!92 = !DILocation(line: 165, column: 17, scope: !73)
!93 = !DILocation(line: 165, column: 12, scope: !73)
!94 = !DILocation(line: 165, column: 12, scope: !86)
!95 = !DILocation(line: 172, column: 2, scope: !73)
!96 = distinct !DISubprogram(name: "{closure#0}<()>", linkageName: "_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h3520cb52a8f76150E", scope: !15, file: !74, line: 166, type: !97, scopeLine: 166, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !64, retainedNodes: !101)
!97 = !DISubroutineType(types: !98)
!98 = !{!99, !100}
!99 = !DIBasicType(name: "i32", size: 32, encoding: DW_ATE_signed)
!100 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::rt::lang_start::{closure_env#0}<()>", baseType: !14, size: 64, align: 64, dwarfAddressSpace: 0)
!101 = !{!102}
!102 = !DILocalVariable(name: "main", scope: !96, file: !74, line: 160, type: !20, align: 8)
!103 = !DILocation(line: 160, column: 5, scope: !96)
!104 = !DILocation(line: 166, column: 77, scope: !96)
!105 = !DILocation(line: 166, column: 18, scope: !96)
!106 = !DILocalVariable(name: "self", arg: 1, scope: !107, file: !108, line: 1888, type: !109)
!107 = distinct !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217h7c221e90e2d4ff40E", scope: !109, file: !108, line: 1888, type: !120, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !122, retainedNodes: !123)
!108 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/process.rs", directory: "", checksumkind: CSK_MD5, checksum: "a3ab41e1c7072c6722e8fac9d4b59562")
!109 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ExitCode", scope: !110, file: !2, size: 8, align: 8, elements: !111, templateParams: !23, identifier: "8536e64df2e8277ae58e7b5ed6b0a094")
!110 = !DINamespace(name: "process", scope: !17)
!111 = !{!112}
!112 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !109, file: !2, baseType: !113, size: 8, align: 8)
!113 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ExitCode", scope: !114, file: !2, size: 8, align: 8, elements: !118, templateParams: !23, identifier: "66c6440b7a4854b9e0d43b251526d08f")
!114 = !DINamespace(name: "process_common", scope: !115)
!115 = !DINamespace(name: "process", scope: !116)
!116 = !DINamespace(name: "unix", scope: !117)
!117 = !DINamespace(name: "sys", scope: !17)
!118 = !{!119}
!119 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !113, file: !2, baseType: !37, size: 8, align: 8)
!120 = !DISubroutineType(types: !121)
!121 = !{!99, !109}
!122 = !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217h7c221e90e2d4ff40E", scope: !109, file: !108, line: 1888, type: !120, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!123 = !{!106}
!124 = !DILocation(line: 1888, column: 19, scope: !107, inlinedAt: !125)
!125 = !DILocation(line: 166, column: 92, scope: !96)
!126 = !DILocalVariable(name: "self", scope: !127, file: !128, line: 593, type: !134, align: 8)
!127 = distinct !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217h0174c90decafb649E", scope: !113, file: !128, line: 593, type: !129, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !132, retainedNodes: !133)
!128 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys/unix/process/process_common.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc99ea2d03ef7296b61bb7763bd7a561")
!129 = !DISubroutineType(types: !130)
!130 = !{!99, !131}
!131 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::sys::unix::process::process_common::ExitCode", baseType: !113, size: 64, align: 64, dwarfAddressSpace: 0)
!132 = !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217h0174c90decafb649E", scope: !113, file: !128, line: 593, type: !129, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!133 = !{!126}
!134 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::sys::unix::process::process_common::ExitCode", baseType: !113, size: 64, align: 64, dwarfAddressSpace: 0)
!135 = !DILocation(line: 593, column: 19, scope: !127, inlinedAt: !136)
!136 = !DILocation(line: 1889, column: 16, scope: !107, inlinedAt: !125)
!137 = !DILocation(line: 594, column: 9, scope: !127, inlinedAt: !136)
!138 = !DILocation(line: 166, column: 100, scope: !96)
!139 = distinct !DISubprogram(name: "new_v1", linkageName: "_ZN4core3fmt9Arguments6new_v117hf61bcb019e14ff89E", scope: !141, file: !140, line: 307, type: !265, scopeLine: 307, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !267, retainedNodes: !268)
!140 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/fmt/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "1a732c99c57cb2d76a548fb6f43c5e00")
!141 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Arguments", scope: !35, file: !2, size: 384, align: 64, elements: !142, templateParams: !23, identifier: "97b9a7f61519717934f2a78eac135a00")
!142 = !{!143, !154, !200}
!143 = !DIDerivedType(tag: DW_TAG_member, name: "pieces", scope: !141, file: !2, baseType: !144, size: 128, align: 64)
!144 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[&str]", file: !2, size: 128, align: 64, elements: !145, templateParams: !23, identifier: "d76b83877ddcb5cca61caf6bdca727ac")
!145 = !{!146, !153}
!146 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !144, file: !2, baseType: !147, size: 64, align: 64)
!147 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !148, size: 64, align: 64, dwarfAddressSpace: 0)
!148 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&str", file: !2, size: 128, align: 64, elements: !149, templateParams: !23, identifier: "857c99401054bcaa39f98e6e0c6d74b")
!149 = !{!150, !152}
!150 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !148, file: !2, baseType: !151, size: 64, align: 64)
!151 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !37, size: 64, align: 64, dwarfAddressSpace: 0)
!152 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !148, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!153 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !144, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!154 = !DIDerivedType(tag: DW_TAG_member, name: "fmt", scope: !141, file: !2, baseType: !155, size: 128, align: 64, offset: 256)
!155 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<&[core::fmt::rt::Placeholder]>", scope: !156, file: !2, size: 128, align: 64, elements: !157, templateParams: !23, identifier: "e8e6609f47c1871a21c322ffde95a37")
!156 = !DINamespace(name: "option", scope: !36)
!157 = !{!158}
!158 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !155, file: !2, size: 128, align: 64, elements: !159, templateParams: !23, identifier: "37b3b7146198c84b29d3a1b4abdd20a2", discriminator: !199)
!159 = !{!160, !195}
!160 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !158, file: !2, baseType: !161, size: 128, align: 64, extraData: i128 0)
!161 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !155, file: !2, size: 128, align: 64, elements: !23, templateParams: !162, identifier: "af362d272fbf41cd531991b2065d863d")
!162 = !{!163}
!163 = !DITemplateTypeParameter(name: "T", type: !164)
!164 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[core::fmt::rt::Placeholder]", file: !2, size: 128, align: 64, elements: !165, templateParams: !23, identifier: "47fdf0c9a6c2dc8fccd0ffdf39b17f7f")
!165 = !{!166, !194}
!166 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !164, file: !2, baseType: !167, size: 64, align: 64)
!167 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !168, size: 64, align: 64, dwarfAddressSpace: 0)
!168 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Placeholder", scope: !34, file: !2, size: 448, align: 64, elements: !169, templateParams: !23, identifier: "f9e912545d29dfae6e1488e45c7f9b5f")
!169 = !{!170, !171, !173, !174, !176, !193}
!170 = !DIDerivedType(tag: DW_TAG_member, name: "position", scope: !168, file: !2, baseType: !9, size: 64, align: 64, offset: 256)
!171 = !DIDerivedType(tag: DW_TAG_member, name: "fill", scope: !168, file: !2, baseType: !172, size: 32, align: 32, offset: 320)
!172 = !DIBasicType(name: "char", size: 32, encoding: DW_ATE_UTF)
!173 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !168, file: !2, baseType: !33, size: 8, align: 8, offset: 384)
!174 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !168, file: !2, baseType: !175, size: 32, align: 32, offset: 352)
!175 = !DIBasicType(name: "u32", size: 32, encoding: DW_ATE_unsigned)
!176 = !DIDerivedType(tag: DW_TAG_member, name: "precision", scope: !168, file: !2, baseType: !177, size: 128, align: 64)
!177 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Count", scope: !34, file: !2, size: 128, align: 64, elements: !178, templateParams: !23, identifier: "3a9fb453b56e3f0161eaa2682fd5358")
!178 = !{!179}
!179 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !177, file: !2, size: 128, align: 64, elements: !180, templateParams: !23, identifier: "e94ed686e8e2b4d13253476cf17f01cf", discriminator: !191)
!180 = !{!181, !185, !189}
!181 = !DIDerivedType(tag: DW_TAG_member, name: "Is", scope: !179, file: !2, baseType: !182, size: 128, align: 64, extraData: i128 0)
!182 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Is", scope: !177, file: !2, size: 128, align: 64, elements: !183, templateParams: !23, identifier: "b7b8f5e9950d62d71f6841c76dc5d207")
!183 = !{!184}
!184 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !182, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!185 = !DIDerivedType(tag: DW_TAG_member, name: "Param", scope: !179, file: !2, baseType: !186, size: 128, align: 64, extraData: i128 1)
!186 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Param", scope: !177, file: !2, size: 128, align: 64, elements: !187, templateParams: !23, identifier: "72f32259ed65964d4422c58c671182e6")
!187 = !{!188}
!188 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !186, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!189 = !DIDerivedType(tag: DW_TAG_member, name: "Implied", scope: !179, file: !2, baseType: !190, size: 128, align: 64, extraData: i128 2)
!190 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Implied", scope: !177, file: !2, size: 128, align: 64, elements: !23, identifier: "9a8531e399a9185924d7ae905de3eaa5")
!191 = !DIDerivedType(tag: DW_TAG_member, scope: !177, file: !2, baseType: !192, size: 64, align: 64, flags: DIFlagArtificial)
!192 = !DIBasicType(name: "u64", size: 64, encoding: DW_ATE_unsigned)
!193 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !168, file: !2, baseType: !177, size: 128, align: 64, offset: 128)
!194 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !164, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!195 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !158, file: !2, baseType: !196, size: 128, align: 64)
!196 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !155, file: !2, size: 128, align: 64, elements: !197, templateParams: !162, identifier: "f7261d75e4e26656401509bb19c411a")
!197 = !{!198}
!198 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !196, file: !2, baseType: !164, size: 128, align: 64)
!199 = !DIDerivedType(tag: DW_TAG_member, scope: !155, file: !2, baseType: !192, size: 64, align: 64, flags: DIFlagArtificial)
!200 = !DIDerivedType(tag: DW_TAG_member, name: "args", scope: !141, file: !2, baseType: !201, size: 128, align: 64, offset: 128)
!201 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[core::fmt::rt::Argument]", file: !2, size: 128, align: 64, elements: !202, templateParams: !23, identifier: "bda6d359ceffb286718417715532258f")
!202 = !{!203, !264}
!203 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !201, file: !2, baseType: !204, size: 64, align: 64)
!204 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !205, size: 64, align: 64, dwarfAddressSpace: 0)
!205 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Argument", scope: !34, file: !2, size: 128, align: 64, elements: !206, templateParams: !23, identifier: "8d158269e4a7bd386dd968e9159c9787")
!206 = !{!207, !211}
!207 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !205, file: !2, baseType: !208, size: 64, align: 64)
!208 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::fmt::rt::{extern#0}::Opaque", baseType: !209, size: 64, align: 64, dwarfAddressSpace: 0)
!209 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Opaque", scope: !210, file: !2, align: 8, elements: !23, identifier: "8a9c2db0a12a902ebdcb0dbeb6c24f71")
!210 = !DINamespace(name: "{extern#0}", scope: !34)
!211 = !DIDerivedType(tag: DW_TAG_member, name: "formatter", scope: !205, file: !2, baseType: !212, size: 64, align: 64, offset: 64)
!212 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "fn(&core::fmt::rt::{extern#0}::Opaque, &mut core::fmt::Formatter) -> core::result::Result<(), core::fmt::Error>", baseType: !213, size: 64, align: 64, dwarfAddressSpace: 0)
!213 = !DISubroutineType(types: !214)
!214 = !{!215, !208, !232}
!215 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<(), core::fmt::Error>", scope: !216, file: !2, size: 8, align: 8, elements: !217, templateParams: !23, identifier: "c16cd1ddb2cfd6554219dea51577a2e8")
!216 = !DINamespace(name: "result", scope: !36)
!217 = !{!218}
!218 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !215, file: !2, size: 8, align: 8, elements: !219, templateParams: !23, identifier: "a4ecf398778c2e848e3c1220a4a76b61", discriminator: !231)
!219 = !{!220, !227}
!220 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !218, file: !2, baseType: !221, size: 8, align: 8, extraData: i128 0)
!221 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !215, file: !2, size: 8, align: 8, elements: !222, templateParams: !224, identifier: "3ffb1052c90972388064fd146e2f8322")
!222 = !{!223}
!223 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !221, file: !2, baseType: !7, align: 8, offset: 8)
!224 = !{!56, !225}
!225 = !DITemplateTypeParameter(name: "E", type: !226)
!226 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Error", scope: !35, file: !2, align: 8, elements: !23, identifier: "fabf462d593cb7323bab87c5ccae99e5")
!227 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !218, file: !2, baseType: !228, size: 8, align: 8, extraData: i128 1)
!228 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !215, file: !2, size: 8, align: 8, elements: !229, templateParams: !224, identifier: "31eded78ee8f6405b3f6b25230fcb7f2")
!229 = !{!230}
!230 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !228, file: !2, baseType: !226, align: 8, offset: 8)
!231 = !DIDerivedType(tag: DW_TAG_member, scope: !215, file: !2, baseType: !37, size: 8, align: 8, flags: DIFlagArtificial)
!232 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut core::fmt::Formatter", baseType: !233, size: 64, align: 64, dwarfAddressSpace: 0)
!233 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Formatter", scope: !35, file: !2, size: 512, align: 64, elements: !234, templateParams: !23, identifier: "24db6a957babfa7ad21e87b629d084b9")
!234 = !{!235, !236, !237, !238, !252, !253}
!235 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !233, file: !2, baseType: !175, size: 32, align: 32, offset: 416)
!236 = !DIDerivedType(tag: DW_TAG_member, name: "fill", scope: !233, file: !2, baseType: !172, size: 32, align: 32, offset: 384)
!237 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !233, file: !2, baseType: !33, size: 8, align: 8, offset: 448)
!238 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !233, file: !2, baseType: !239, size: 128, align: 64)
!239 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<usize>", scope: !156, file: !2, size: 128, align: 64, elements: !240, templateParams: !23, identifier: "373286e49741ea7212c919f559823729")
!240 = !{!241}
!241 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !239, file: !2, size: 128, align: 64, elements: !242, templateParams: !23, identifier: "27282f56e5ac35eac4208dca9d3e9750", discriminator: !251)
!242 = !{!243, !247}
!243 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !241, file: !2, baseType: !244, size: 128, align: 64, extraData: i128 0)
!244 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !239, file: !2, size: 128, align: 64, elements: !23, templateParams: !245, identifier: "940c2d1a2bf03f4fa2ded9c6cfa4dfdb")
!245 = !{!246}
!246 = !DITemplateTypeParameter(name: "T", type: !9)
!247 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !241, file: !2, baseType: !248, size: 128, align: 64, extraData: i128 1)
!248 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !239, file: !2, size: 128, align: 64, elements: !249, templateParams: !245, identifier: "2d2e55d78e19b5a1a3da181652619641")
!249 = !{!250}
!250 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !248, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!251 = !DIDerivedType(tag: DW_TAG_member, scope: !239, file: !2, baseType: !192, size: 64, align: 64, flags: DIFlagArtificial)
!252 = !DIDerivedType(tag: DW_TAG_member, name: "precision", scope: !233, file: !2, baseType: !239, size: 128, align: 64, offset: 128)
!253 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !233, file: !2, baseType: !254, size: 128, align: 64, offset: 256)
!254 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&mut dyn core::fmt::Write", file: !2, size: 128, align: 64, elements: !255, templateParams: !23, identifier: "2bb765ae47838f245a33dd12f32f1c80")
!255 = !{!256, !259}
!256 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !254, file: !2, baseType: !257, size: 64, align: 64)
!257 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !258, size: 64, align: 64, dwarfAddressSpace: 0)
!258 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "dyn core::fmt::Write", file: !2, align: 8, elements: !23, identifier: "14b68421bcc4d310326cdecd9e8b251b")
!259 = !DIDerivedType(tag: DW_TAG_member, name: "vtable", scope: !254, file: !2, baseType: !260, size: 64, align: 64, offset: 64)
!260 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&[usize; 3]", baseType: !261, size: 64, align: 64, dwarfAddressSpace: 0)
!261 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 192, align: 64, elements: !262)
!262 = !{!263}
!263 = !DISubrange(count: 3, lowerBound: 0)
!264 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !201, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!265 = !DISubroutineType(types: !266)
!266 = !{!141, !144, !201}
!267 = !DISubprogram(name: "new_v1", linkageName: "_ZN4core3fmt9Arguments6new_v117hf61bcb019e14ff89E", scope: !141, file: !140, line: 307, type: !265, scopeLine: 307, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!268 = !{!269, !270}
!269 = !DILocalVariable(name: "pieces", arg: 1, scope: !139, file: !140, line: 307, type: !144)
!270 = !DILocalVariable(name: "args", arg: 2, scope: !139, file: !140, line: 307, type: !201)
!271 = !DILocation(line: 307, column: 19, scope: !139)
!272 = !DILocation(line: 307, column: 47, scope: !139)
!273 = !DILocation(line: 308, column: 12, scope: !139)
!274 = !DILocation(line: 308, column: 56, scope: !139)
!275 = !DILocation(line: 308, column: 41, scope: !139)
!276 = !{i8 0, i8 2}
!277 = !DILocation(line: 311, column: 34, scope: !139)
!278 = !DILocation(line: 311, column: 9, scope: !139)
!279 = !{i64 8}
!280 = !DILocation(line: 312, column: 6, scope: !139)
!281 = !DILocation(line: 309, column: 20, scope: !139)
!282 = !DILocalVariable(name: "pieces", arg: 1, scope: !283, file: !140, line: 297, type: !144)
!283 = distinct !DISubprogram(name: "new_const", linkageName: "_ZN4core3fmt9Arguments9new_const17hcf60425d0cc4404fE", scope: !141, file: !140, line: 297, type: !284, scopeLine: 297, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !286, retainedNodes: !287)
!284 = !DISubroutineType(types: !285)
!285 = !{!141, !144}
!286 = !DISubprogram(name: "new_const", linkageName: "_ZN4core3fmt9Arguments9new_const17hcf60425d0cc4404fE", scope: !141, file: !140, line: 297, type: !284, scopeLine: 297, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!287 = !{!282}
!288 = !DILocation(line: 297, column: 28, scope: !283, inlinedAt: !289)
!289 = !DILocation(line: 61, column: 38, scope: !290)
!290 = !DILexicalBlockFile(scope: !139, file: !291, discriminator: 0)
!291 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/panic.rs", directory: "", checksumkind: CSK_MD5, checksum: "0e4b0a839cf76d301cd91e0b8d8296bd")
!292 = !DILocation(line: 301, column: 34, scope: !283, inlinedAt: !289)
!293 = !DILocation(line: 301, column: 9, scope: !283, inlinedAt: !289)
!294 = !DILocation(line: 309, column: 13, scope: !139)
!295 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h638d9bc240ed3684E", scope: !297, file: !296, line: 250, type: !300, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !306, retainedNodes: !303)
!296 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ops/function.rs", directory: "", checksumkind: CSK_MD5, checksum: "cfb73adf0f4bb6df3856d6eaf613e707")
!297 = !DINamespace(name: "FnOnce", scope: !298)
!298 = !DINamespace(name: "function", scope: !299)
!299 = !DINamespace(name: "ops", scope: !36)
!300 = !DISubroutineType(types: !301)
!301 = !{!99, !302}
!302 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::rt::lang_start::{closure_env#0}<()>", baseType: !14, size: 64, align: 64, dwarfAddressSpace: 0)
!303 = !{!304, !305}
!304 = !DILocalVariable(arg: 1, scope: !295, file: !296, line: 250, type: !302)
!305 = !DILocalVariable(arg: 2, scope: !295, file: !296, line: 250, type: !7)
!306 = !{!307, !308}
!307 = !DITemplateTypeParameter(name: "Self", type: !14)
!308 = !DITemplateTypeParameter(name: "Args", type: !7)
!309 = !DILocation(line: 250, column: 5, scope: !295)
!310 = distinct !DISubprogram(name: "call_once<fn(), ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17h4f412caac0d8bcabE", scope: !297, file: !296, line: 250, type: !48, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !314, retainedNodes: !311)
!311 = !{!312, !313}
!312 = !DILocalVariable(arg: 1, scope: !310, file: !296, line: 250, type: !20)
!313 = !DILocalVariable(arg: 2, scope: !310, file: !296, line: 250, type: !7)
!314 = !{!315, !308}
!315 = !DITemplateTypeParameter(name: "Self", type: !20)
!316 = !DILocation(line: 250, column: 5, scope: !310)
!317 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17h50817bfd493d08f4E", scope: !297, file: !296, line: 250, type: !318, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !306, retainedNodes: !320)
!318 = !DISubroutineType(types: !319)
!319 = !{!99, !14}
!320 = !{!321, !322}
!321 = !DILocalVariable(arg: 1, scope: !317, file: !296, line: 250, type: !14)
!322 = !DILocalVariable(arg: 2, scope: !317, file: !296, line: 250, type: !7)
!323 = !DILocation(line: 250, column: 5, scope: !317)
!324 = distinct !DISubprogram(name: "is_null<i32>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h3b7b168366e7a464E", scope: !326, file: !325, line: 34, type: !329, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !335, retainedNodes: !333)
!325 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mut_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "eda7c59918c57fd8d0dc6c8dafe7fdbe")
!326 = !DINamespace(name: "{impl#0}", scope: !327)
!327 = !DINamespace(name: "mut_ptr", scope: !328)
!328 = !DINamespace(name: "ptr", scope: !36)
!329 = !DISubroutineType(types: !330)
!330 = !{!331, !332}
!331 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!332 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut i32", baseType: !99, size: 64, align: 64, dwarfAddressSpace: 0)
!333 = !{!334}
!334 = !DILocalVariable(name: "self", arg: 1, scope: !324, file: !325, line: 34, type: !332)
!335 = !{!336}
!336 = !DITemplateTypeParameter(name: "T", type: !99)
!337 = !DILocation(line: 34, column: 26, scope: !324)
!338 = !DILocation(line: 51, column: 37, scope: !324)
!339 = !DILocalVariable(name: "ptr", arg: 1, scope: !340, file: !325, line: 36, type: !344)
!340 = distinct !DISubprogram(name: "runtime_impl", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null12runtime_impl17h9d452eb50514c72cE", scope: !341, file: !325, line: 36, type: !342, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !345)
!341 = !DINamespace(name: "is_null", scope: !326)
!342 = !DISubroutineType(types: !343)
!343 = !{!331, !344}
!344 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut u8", baseType: !37, size: 64, align: 64, dwarfAddressSpace: 0)
!345 = !{!339}
!346 = !DILocation(line: 36, column: 25, scope: !340, inlinedAt: !347)
!347 = !DILocation(line: 51, column: 18, scope: !324)
!348 = !DILocalVariable(name: "self", arg: 1, scope: !349, file: !325, line: 210, type: !344)
!349 = distinct !DISubprogram(name: "addr<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4addr17h93c5cb348149c950E", scope: !326, file: !325, line: 210, type: !350, scopeLine: 210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !353, retainedNodes: !352)
!350 = !DISubroutineType(types: !351)
!351 = !{!9, !344}
!352 = !{!348}
!353 = !{!354}
!354 = !DITemplateTypeParameter(name: "T", type: !37)
!355 = !DILocation(line: 210, column: 17, scope: !349, inlinedAt: !356)
!356 = !DILocation(line: 37, column: 17, scope: !340, inlinedAt: !347)
!357 = !DILocalVariable(name: "self", arg: 1, scope: !358, file: !325, line: 58, type: !344)
!358 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17hcd8ec24449dceeb0E", scope: !326, file: !325, line: 58, type: !359, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !363, retainedNodes: !362)
!359 = !DISubroutineType(types: !360)
!360 = !{!361, !344}
!361 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut ()", baseType: !7, size: 64, align: 64, dwarfAddressSpace: 0)
!362 = !{!357}
!363 = !{!354, !364}
!364 = !DITemplateTypeParameter(name: "U", type: !7)
!365 = !DILocation(line: 58, column: 26, scope: !358, inlinedAt: !366)
!366 = !DILocation(line: 214, column: 38, scope: !349, inlinedAt: !356)
!367 = !DILocation(line: 214, column: 18, scope: !349, inlinedAt: !356)
!368 = !DILocation(line: 37, column: 13, scope: !340, inlinedAt: !347)
!369 = !DILocation(line: 52, column: 6, scope: !324)
!370 = distinct !DISubprogram(name: "drop_in_place<std::rt::lang_start::{closure_env#0}<()>>", linkageName: "_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hfbc5c198adbc945eE", scope: !328, file: !371, line: 497, type: !372, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !376, retainedNodes: !374)
!371 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "dfdd5a2e45dc68ca91fd8b633881a6d6")
!372 = !DISubroutineType(types: !373)
!373 = !{null, !302}
!374 = !{!375}
!375 = !DILocalVariable(arg: 1, scope: !370, file: !371, line: 497, type: !302)
!376 = !{!377}
!377 = !DITemplateTypeParameter(name: "T", type: !14)
!378 = !DILocation(line: 497, column: 1, scope: !370)
!379 = distinct !DISubprogram(name: "report", linkageName: "_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17he2e8aab4389d78b3E", scope: !380, file: !108, line: 2252, type: !381, scopeLine: 2252, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !383)
!380 = !DINamespace(name: "{impl#53}", scope: !110)
!381 = !DISubroutineType(types: !382)
!382 = !{!109, !7}
!383 = !{!384, !385}
!384 = !DILocalVariable(name: "self", scope: !379, file: !108, line: 2252, type: !7, align: 1)
!385 = !DILocalVariable(arg: 1, scope: !379, file: !108, line: 2252, type: !7)
!386 = !DILocation(line: 2252, column: 15, scope: !379)
!387 = !DILocation(line: 2254, column: 6, scope: !379)
!388 = distinct !DISubprogram(name: "main", linkageName: "_ZN21c_malloc_c_free_clean4main17hdf61a72c944e7618E", scope: !390, file: !389, line: 8, type: !21, scopeLine: 8, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !30, templateParams: !23, retainedNodes: !391)
!389 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "dacf74ca1ab16841d8dff017c6366dfa")
!390 = !DINamespace(name: "c_malloc_c_free_clean", scope: null)
!391 = !{!392}
!392 = !DILocalVariable(name: "p", scope: !393, file: !389, line: 10, type: !332, align: 8)
!393 = distinct !DILexicalBlock(scope: !388, file: !389, line: 10, column: 9)
!394 = !DILocation(line: 10, column: 17, scope: !388)
!395 = !DILocation(line: 10, column: 13, scope: !393)
!396 = !DILocation(line: 11, column: 12, scope: !393)
!397 = !DILocation(line: 12, column: 9, scope: !393)
!398 = !DILocation(line: 15, column: 2, scope: !388)
!399 = !DILocalVariable(name: "x", arg: 1, scope: !400, file: !401, line: 96, type: !404)
!400 = distinct !DISubprogram(name: "new_display<i32>", linkageName: "_ZN4core3fmt2rt8Argument11new_display17h631e611799f31415E", scope: !205, file: !401, line: 96, type: !402, scopeLine: 96, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !335, declaration: !405, retainedNodes: !406)
!401 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/fmt/rt.rs", directory: "", checksumkind: CSK_MD5, checksum: "31eddffc1303c18bd294e608e49a0de2")
!402 = !DISubroutineType(types: !403)
!403 = !{!205, !404}
!404 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&i32", baseType: !99, size: 64, align: 64, dwarfAddressSpace: 0)
!405 = !DISubprogram(name: "new_display<i32>", linkageName: "_ZN4core3fmt2rt8Argument11new_display17h631e611799f31415E", scope: !205, file: !401, line: 96, type: !402, scopeLine: 96, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !335)
!406 = !{!399}
!407 = !DILocation(line: 96, column: 40, scope: !400, inlinedAt: !408)
!408 = distinct !DILocation(line: 12, column: 9, scope: !393)
!409 = !DILocalVariable(name: "x", arg: 1, scope: !410, file: !401, line: 83, type: !404)
!410 = distinct !DISubprogram(name: "new<i32>", linkageName: "_ZN4core3fmt2rt8Argument3new17h79393040a0601227E", scope: !205, file: !401, line: 83, type: !411, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !335, declaration: !416, retainedNodes: !417)
!411 = !DISubroutineType(types: !412)
!412 = !{!205, !404, !413}
!413 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "fn(&i32, &mut core::fmt::Formatter) -> core::result::Result<(), core::fmt::Error>", baseType: !414, size: 64, align: 64, dwarfAddressSpace: 0)
!414 = !DISubroutineType(types: !415)
!415 = !{!215, !404, !232}
!416 = !DISubprogram(name: "new<i32>", linkageName: "_ZN4core3fmt2rt8Argument3new17h79393040a0601227E", scope: !205, file: !401, line: 83, type: !411, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !335)
!417 = !{!409, !418}
!418 = !DILocalVariable(name: "f", arg: 2, scope: !410, file: !401, line: 83, type: !413)
!419 = !DILocation(line: 83, column: 19, scope: !410, inlinedAt: !420)
!420 = distinct !DILocation(line: 97, column: 9, scope: !400, inlinedAt: !408)
!421 = !DILocation(line: 97, column: 22, scope: !400, inlinedAt: !408)
!422 = !DILocation(line: 83, column: 29, scope: !410, inlinedAt: !420)
!423 = !DILocation(line: 92, column: 18, scope: !410, inlinedAt: !420)
!424 = !DILocation(line: 98, column: 6, scope: !400, inlinedAt: !408)
!425 = !{i64 1}
!426 = !DILocation(line: 13, column: 9, scope: !393)
