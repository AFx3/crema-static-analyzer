; ModuleID = '/tmp/project/target/debug/deps/c_malloc_rust_free_clean-bb3ac49641da6613.ll'
source_filename = "2xaeyaggcpwn1lh3"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::fmt::Arguments<'_>" = type { { ptr, i64 }, { ptr, i64 }, { ptr, i64 } }

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h8d2030dcb45788c2E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h692631d7d0fe6748E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hdf1ecb8663aa0ba8E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hdf1ecb8663aa0ba8E" }>, align 8, !dbg !0
@alloc_91c7fa63c3cfeaa3c795652d5cf060e4 = private unnamed_addr constant <{ [12 x i8] }> <{ [12 x i8] c"invalid args" }>, align 1
@alloc_560206a49c61adca6f3f0639a12632eb = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_91c7fa63c3cfeaa3c795652d5cf060e4, [8 x i8] c"\0C\00\00\00\00\00\00\00" }>, align 8
@alloc_513570631223a12912d85da2bec3b15a = private unnamed_addr constant <{}> zeroinitializer, align 8
@alloc_33f8616dbd09cdbee3a04bcce5733bbd = private unnamed_addr constant <{ [75 x i8] }> <{ [75 x i8] c"/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/fmt/mod.rs" }>, align 1
@alloc_9045ad2aab67df252f84709a62d3063f = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_33f8616dbd09cdbee3a04bcce5733bbd, [16 x i8] c"K\00\00\00\00\00\00\005\01\00\00\0D\00\00\00" }>, align 8
@alloc_49a1e817e911805af64bbc7efb390101 = private unnamed_addr constant <{ [1 x i8] }> <{ [1 x i8] c"\0A" }>, align 1
@alloc_4ed11f17954caf7854f80f02ae34907e = private unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_513570631223a12912d85da2bec3b15a, [8 x i8] zeroinitializer, ptr @alloc_49a1e817e911805af64bbc7efb390101, [8 x i8] c"\01\00\00\00\00\00\00\00" }>, align 8
@alloc_3ba7eeeabd3d9c4a56f56d0cfe62277d = private unnamed_addr constant <{ [11 x i8] }> <{ [11 x i8] c"src/main.rs" }>, align 1
@alloc_b0df4db645d10d11f30bdf425169a184 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_3ba7eeeabd3d9c4a56f56d0cfe62277d, [16 x i8] c"\0B\00\00\00\00\00\00\00\10\00\00\00\09\00\00\00" }>, align 8
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: noinline nonlazybind uwtable
define internal void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h52dc6502cd8efe4cE(ptr %f) unnamed_addr #0 !dbg !49 {
start:
  %result.dbg.spill = alloca {}, align 1
  %f.dbg.spill = alloca ptr, align 8
  %dummy.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !62, metadata !DIExpression()), !dbg !70
  store ptr %f, ptr %f.dbg.spill, align 8, !dbg !70
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !56, metadata !DIExpression()), !dbg !72
  call void @llvm.dbg.declare(metadata ptr %result.dbg.spill, metadata !57, metadata !DIExpression()), !dbg !73
  call void @_ZN4core3ops8function6FnOnce9call_once17hbb3d26336057da87E(ptr %f), !dbg !74
  call void asm sideeffect "", "~{memory}"(), !dbg !75, !srcloc !76
  ret void, !dbg !77
}

; Function Attrs: nonlazybind uwtable
define hidden i64 @_ZN3std2rt10lang_start17h63fb4394c9f4f674E(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !dbg !78 {
start:
  %v.dbg.spill = alloca i64, align 8
  %sigpipe.dbg.spill = alloca i8, align 1
  %argv.dbg.spill = alloca ptr, align 8
  %argc.dbg.spill = alloca i64, align 8
  %main.dbg.spill = alloca ptr, align 8
  %_8 = alloca ptr, align 8
  %_5 = alloca i64, align 8
  store ptr %main, ptr %main.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %main.dbg.spill, metadata !86, metadata !DIExpression()), !dbg !92
  store i64 %argc, ptr %argc.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %argc.dbg.spill, metadata !87, metadata !DIExpression()), !dbg !93
  store ptr %argv, ptr %argv.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %argv.dbg.spill, metadata !88, metadata !DIExpression()), !dbg !94
  store i8 %sigpipe, ptr %sigpipe.dbg.spill, align 1
  call void @llvm.dbg.declare(metadata ptr %sigpipe.dbg.spill, metadata !89, metadata !DIExpression()), !dbg !95
  store ptr %main, ptr %_8, align 8, !dbg !96
  %0 = call i64 @_ZN3std2rt19lang_start_internal17h7a7eedd630d50e0eE(ptr align 1 %_8, ptr align 8 @vtable.0, i64 %argc, ptr %argv, i8 %sigpipe), !dbg !97
  store i64 %0, ptr %_5, align 8, !dbg !97
  %v = load i64, ptr %_5, align 8, !dbg !98, !noundef !23
  store i64 %v, ptr %v.dbg.spill, align 8, !dbg !98
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill, metadata !90, metadata !DIExpression()), !dbg !99
  ret i64 %v, !dbg !100
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hdf1ecb8663aa0ba8E"(ptr align 8 %_1) unnamed_addr #2 !dbg !101 {
start:
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca i8, align 1
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !107, metadata !DIExpression(DW_OP_deref)), !dbg !108
  %_4 = load ptr, ptr %_1, align 8, !dbg !109, !nonnull !23, !noundef !23
  call void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h52dc6502cd8efe4cE(ptr %_4), !dbg !110
  %self = call i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17hf96cc9c924600f18E"(), !dbg !110
  store i8 %self, ptr %self.dbg.spill, align 1, !dbg !110
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !111, metadata !DIExpression()), !dbg !129
  store ptr %self.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !110
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !131, metadata !DIExpression()), !dbg !140
  %_0 = zext i8 %self to i32, !dbg !142
  ret i32 %_0, !dbg !143
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3fmt9Arguments6new_v117h8f45d04093e4b546E(ptr sret(%"core::fmt::Arguments<'_>") align 8 %_0, ptr align 8 %pieces.0, i64 %pieces.1, ptr align 8 %args.0, i64 %args.1) unnamed_addr #2 !dbg !144 {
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
  call void @llvm.dbg.declare(metadata ptr %pieces.dbg.spill, metadata !274, metadata !DIExpression()), !dbg !276
  %2 = getelementptr inbounds { ptr, i64 }, ptr %args.dbg.spill, i32 0, i32 0
  store ptr %args.0, ptr %2, align 8
  %3 = getelementptr inbounds { ptr, i64 }, ptr %args.dbg.spill, i32 0, i32 1
  store i64 %args.1, ptr %3, align 8
  call void @llvm.dbg.declare(metadata ptr %args.dbg.spill, metadata !275, metadata !DIExpression()), !dbg !277
  %_4 = icmp ult i64 %pieces.1, %args.1, !dbg !278
  br i1 %_4, label %bb1, label %bb2, !dbg !278

bb2:                                              ; preds = %start
  %_9 = add i64 %args.1, 1, !dbg !279
  %_7 = icmp ugt i64 %pieces.1, %_9, !dbg !280
  %4 = zext i1 %_7 to i8, !dbg !278
  store i8 %4, ptr %_3, align 1, !dbg !278
  br label %bb3, !dbg !278

bb1:                                              ; preds = %start
  store i8 1, ptr %_3, align 1, !dbg !278
  br label %bb3, !dbg !278

bb3:                                              ; preds = %bb1, %bb2
  %5 = load i8, ptr %_3, align 1, !dbg !278, !range !281, !noundef !23
  %6 = trunc i8 %5 to i1, !dbg !278
  br i1 %6, label %bb4, label %bb5, !dbg !278

bb5:                                              ; preds = %bb3
  store ptr null, ptr %_14, align 8, !dbg !282
  %7 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !283
  store ptr %pieces.0, ptr %7, align 8, !dbg !283
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !283
  store i64 %pieces.1, ptr %8, align 8, !dbg !283
  %9 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !283
  %10 = load ptr, ptr %9, align 8, !dbg !283, !align !284, !noundef !23
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !283
  %12 = load i64, ptr %11, align 8, !dbg !283
  %13 = getelementptr inbounds %"core::fmt::Arguments<'_>", ptr %_0, i32 0, i32 2, !dbg !283
  %14 = getelementptr inbounds { ptr, i64 }, ptr %13, i32 0, i32 0, !dbg !283
  store ptr %10, ptr %14, align 8, !dbg !283
  %15 = getelementptr inbounds { ptr, i64 }, ptr %13, i32 0, i32 1, !dbg !283
  store i64 %12, ptr %15, align 8, !dbg !283
  %16 = getelementptr inbounds %"core::fmt::Arguments<'_>", ptr %_0, i32 0, i32 1, !dbg !283
  %17 = getelementptr inbounds { ptr, i64 }, ptr %16, i32 0, i32 0, !dbg !283
  store ptr %args.0, ptr %17, align 8, !dbg !283
  %18 = getelementptr inbounds { ptr, i64 }, ptr %16, i32 0, i32 1, !dbg !283
  store i64 %args.1, ptr %18, align 8, !dbg !283
  ret void, !dbg !285

bb4:                                              ; preds = %bb3
  %19 = getelementptr inbounds { ptr, i64 }, ptr %pieces.dbg.spill1, i32 0, i32 0, !dbg !286
  store ptr @alloc_560206a49c61adca6f3f0639a12632eb, ptr %19, align 8, !dbg !286
  %20 = getelementptr inbounds { ptr, i64 }, ptr %pieces.dbg.spill1, i32 0, i32 1, !dbg !286
  store i64 1, ptr %20, align 8, !dbg !286
  call void @llvm.dbg.declare(metadata ptr %pieces.dbg.spill1, metadata !287, metadata !DIExpression()), !dbg !293
  store ptr null, ptr %_16, align 8, !dbg !297
  %21 = getelementptr inbounds { ptr, i64 }, ptr %_12, i32 0, i32 0, !dbg !298
  store ptr @alloc_560206a49c61adca6f3f0639a12632eb, ptr %21, align 8, !dbg !298
  %22 = getelementptr inbounds { ptr, i64 }, ptr %_12, i32 0, i32 1, !dbg !298
  store i64 1, ptr %22, align 8, !dbg !298
  %23 = getelementptr inbounds { ptr, i64 }, ptr %_16, i32 0, i32 0, !dbg !298
  %24 = load ptr, ptr %23, align 8, !dbg !298, !align !284, !noundef !23
  %25 = getelementptr inbounds { ptr, i64 }, ptr %_16, i32 0, i32 1, !dbg !298
  %26 = load i64, ptr %25, align 8, !dbg !298
  %27 = getelementptr inbounds %"core::fmt::Arguments<'_>", ptr %_12, i32 0, i32 2, !dbg !298
  %28 = getelementptr inbounds { ptr, i64 }, ptr %27, i32 0, i32 0, !dbg !298
  store ptr %24, ptr %28, align 8, !dbg !298
  %29 = getelementptr inbounds { ptr, i64 }, ptr %27, i32 0, i32 1, !dbg !298
  store i64 %26, ptr %29, align 8, !dbg !298
  %30 = getelementptr inbounds %"core::fmt::Arguments<'_>", ptr %_12, i32 0, i32 1, !dbg !298
  %31 = getelementptr inbounds { ptr, i64 }, ptr %30, i32 0, i32 0, !dbg !298
  store ptr @alloc_513570631223a12912d85da2bec3b15a, ptr %31, align 8, !dbg !298
  %32 = getelementptr inbounds { ptr, i64 }, ptr %30, i32 0, i32 1, !dbg !298
  store i64 0, ptr %32, align 8, !dbg !298
  call void @_ZN4core9panicking9panic_fmt17he18bda85bf9a5cefE(ptr align 8 %_12, ptr align 8 @alloc_9045ad2aab67df252f84709a62d3063f) #8, !dbg !299
  unreachable, !dbg !299
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h692631d7d0fe6748E"(ptr %_1) unnamed_addr #2 !dbg !300 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !309, metadata !DIExpression()), !dbg !314
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !310, metadata !DIExpression()), !dbg !314
  %0 = load ptr, ptr %_1, align 8, !dbg !314, !nonnull !23, !noundef !23
  %_0 = call i32 @_ZN4core3ops8function6FnOnce9call_once17hb48460d773d44c1bE(ptr %0), !dbg !314
  ret i32 %_0, !dbg !314
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_ZN4core3ops8function6FnOnce9call_once17hb48460d773d44c1bE(ptr %0) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !315 {
start:
  %1 = alloca { ptr, i32 }, align 8
  %_2 = alloca {}, align 1
  %_1 = alloca ptr, align 8
  store ptr %0, ptr %_1, align 8
  call void @llvm.dbg.declare(metadata ptr %_1, metadata !319, metadata !DIExpression()), !dbg !321
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !320, metadata !DIExpression()), !dbg !321
  %_0 = invoke i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hdf1ecb8663aa0ba8E"(ptr align 8 %_1)
          to label %bb1 unwind label %cleanup, !dbg !321

bb3:                                              ; preds = %cleanup
  %2 = load ptr, ptr %1, align 8, !dbg !321, !noundef !23
  %3 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1, !dbg !321
  %4 = load i32, ptr %3, align 8, !dbg !321, !noundef !23
  %5 = insertvalue { ptr, i32 } poison, ptr %2, 0, !dbg !321
  %6 = insertvalue { ptr, i32 } %5, i32 %4, 1, !dbg !321
  resume { ptr, i32 } %6, !dbg !321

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
  ret i32 %_0, !dbg !321
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3ops8function6FnOnce9call_once17hbb3d26336057da87E(ptr %_1) unnamed_addr #2 !dbg !322 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !324, metadata !DIExpression()), !dbg !328
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !325, metadata !DIExpression()), !dbg !328
  call void %_1(), !dbg !328
  ret void, !dbg !328
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @"_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h65f38860d72b78cdE"(ptr %self) unnamed_addr #2 !dbg !329 {
start:
  %ptr.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !339, metadata !DIExpression()), !dbg !342
  store ptr %self, ptr %ptr.dbg.spill, align 8, !dbg !343
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !344, metadata !DIExpression()), !dbg !351
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !353, metadata !DIExpression()), !dbg !360
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !362, metadata !DIExpression()), !dbg !370
  %_3 = ptrtoint ptr %self to i64, !dbg !372
  %_0 = icmp eq i64 %_3, 0, !dbg !373
  ret i1 %_0, !dbg !374
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h8d2030dcb45788c2E"(ptr align 8 %_1) unnamed_addr #2 !dbg !375 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !380, metadata !DIExpression()), !dbg !383
  ret void, !dbg !383
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17hf96cc9c924600f18E"() unnamed_addr #2 !dbg !384 {
start:
  %_1.dbg.spill = alloca {}, align 1
  %self.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !389, metadata !DIExpression()), !dbg !391
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !390, metadata !DIExpression()), !dbg !391
  ret i8 0, !dbg !392
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN24c_malloc_rust_free_clean4main17h63a41a934f717e7eE() unnamed_addr #1 !dbg !393 {
start:
  %self.dbg.spill.i = alloca ptr, align 8
  %f.dbg.spill.i = alloca ptr, align 8
  %x.dbg.spill.i = alloca ptr, align 8
  %_0.i = alloca { ptr, ptr }, align 8
  %p.dbg.spill = alloca ptr, align 8
  %_9 = alloca [1 x { ptr, ptr }], align 8
  %_5 = alloca %"core::fmt::Arguments<'_>", align 8
  %p = call ptr @c_alloc_i32(i32 7), !dbg !399
  store ptr %p, ptr %p.dbg.spill, align 8, !dbg !399
  call void @llvm.dbg.declare(metadata ptr %p.dbg.spill, metadata !397, metadata !DIExpression()), !dbg !400
  %_2 = call zeroext i1 @"_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h65f38860d72b78cdE"(ptr %p), !dbg !401
  br i1 %_2, label %bb8, label %bb3, !dbg !401

bb3:                                              ; preds = %start
  %_17 = ptrtoint ptr %p to i64, !dbg !402
  %_20 = and i64 %_17, 3, !dbg !402
  %_21 = icmp eq i64 %_20, 0, !dbg !402
  %0 = call i1 @llvm.expect.i1(i1 %_21, i1 true), !dbg !402
  br i1 %0, label %bb9, label %panic, !dbg !402

bb8:                                              ; preds = %bb9, %start
  ret void, !dbg !403

bb9:                                              ; preds = %bb3
  store ptr %p, ptr %x.dbg.spill.i, align 8
  call void @llvm.dbg.declare(metadata ptr %x.dbg.spill.i, metadata !404, metadata !DIExpression()), !dbg !412
  call void @llvm.dbg.declare(metadata ptr %x.dbg.spill.i, metadata !414, metadata !DIExpression()), !dbg !424
  store ptr @"_ZN4core3fmt3num3imp52_$LT$impl$u20$core..fmt..Display$u20$for$u20$i32$GT$3fmt17h0f19bf440c123f6dE", ptr %f.dbg.spill.i, align 8, !dbg !426
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill.i, metadata !423, metadata !DIExpression()), !dbg !427
  store ptr %p, ptr %_0.i, align 8, !dbg !428
  %1 = getelementptr inbounds { ptr, ptr }, ptr %_0.i, i32 0, i32 1, !dbg !428
  store ptr @"_ZN4core3fmt3num3imp52_$LT$impl$u20$core..fmt..Display$u20$for$u20$i32$GT$3fmt17h0f19bf440c123f6dE", ptr %1, align 8, !dbg !428
  %2 = load ptr, ptr %_0.i, align 8, !dbg !429, !nonnull !23, !align !430, !noundef !23
  %3 = getelementptr inbounds { ptr, ptr }, ptr %_0.i, i32 0, i32 1, !dbg !429
  %4 = load ptr, ptr %3, align 8, !dbg !429, !nonnull !23, !noundef !23
  %5 = insertvalue { ptr, ptr } poison, ptr %2, 0, !dbg !429
  %6 = insertvalue { ptr, ptr } %5, ptr %4, 1, !dbg !429
  %_10.0 = extractvalue { ptr, ptr } %6, 0, !dbg !402
  %_10.1 = extractvalue { ptr, ptr } %6, 1, !dbg !402
  %7 = getelementptr inbounds [1 x { ptr, ptr }], ptr %_9, i64 0, i64 0, !dbg !402
  %8 = getelementptr inbounds { ptr, ptr }, ptr %7, i32 0, i32 0, !dbg !402
  store ptr %_10.0, ptr %8, align 8, !dbg !402
  %9 = getelementptr inbounds { ptr, ptr }, ptr %7, i32 0, i32 1, !dbg !402
  store ptr %_10.1, ptr %9, align 8, !dbg !402
  call void @_ZN4core3fmt9Arguments6new_v117h8f45d04093e4b546E(ptr sret(%"core::fmt::Arguments<'_>") align 8 %_5, ptr align 8 @alloc_4ed11f17954caf7854f80f02ae34907e, i64 2, ptr align 8 %_9, i64 1), !dbg !402
  call void @_ZN3std2io5stdio6_print17hf964adb1e4cac88cE(ptr align 8 %_5), !dbg !402
  store ptr %p, ptr %self.dbg.spill.i, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill.i, metadata !431, metadata !DIExpression()), !dbg !439
  call void @free(ptr %p), !dbg !441
  br label %bb8, !dbg !441

panic:                                            ; preds = %bb3
  call void @_ZN4core9panicking36panic_misaligned_pointer_dereference17h8add9e091ee42c03E(i64 4, i64 %_17, ptr align 8 @alloc_b0df4db645d10d11f30bdf425169a184) #9, !dbg !402
  unreachable, !dbg !402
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
declare void @free(ptr) unnamed_addr #1

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #7 {
top:
  %2 = load volatile i8, ptr @__rustc_debug_gdb_scripts_section__, align 1
  %3 = sext i32 %0 to i64
  %4 = call i64 @_ZN3std2rt10lang_start17h63fb4394c9f4f674E(ptr @_ZN24c_malloc_rust_free_clean4main17h63a41a934f717e7eE, i64 %3, ptr %1, i8 0)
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
!30 = distinct !DICompileUnit(language: DW_LANG_Rust, file: !31, producer: "clang LLVM (rustc version 1.73.0-nightly (0d95f9132 2023-07-26))", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !32, globals: !48, splitDebugInlining: false)
!31 = !DIFile(filename: "src/main.rs/@/2xaeyaggcpwn1lh3", directory: "/tmp/project")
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
!43 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "c_void", scope: !44, file: !2, baseType: !37, size: 8, align: 8, flags: DIFlagEnumClass, elements: !45)
!44 = !DINamespace(name: "ffi", scope: !36)
!45 = !{!46, !47}
!46 = !DIEnumerator(name: "__variant1", value: 0, isUnsigned: true)
!47 = !DIEnumerator(name: "__variant2", value: 1, isUnsigned: true)
!48 = !{!0}
!49 = distinct !DISubprogram(name: "__rust_begin_short_backtrace<fn(), ()>", linkageName: "_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h52dc6502cd8efe4cE", scope: !51, file: !50, line: 131, type: !53, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !59, retainedNodes: !55)
!50 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys_common/backtrace.rs", directory: "", checksumkind: CSK_MD5, checksum: "0553836ccb1e2c5bcd0b50f9a33399f2")
!51 = !DINamespace(name: "backtrace", scope: !52)
!52 = !DINamespace(name: "sys_common", scope: !17)
!53 = !DISubroutineType(types: !54)
!54 = !{null, !20}
!55 = !{!56, !57}
!56 = !DILocalVariable(name: "f", arg: 1, scope: !49, file: !50, line: 131, type: !20)
!57 = !DILocalVariable(name: "result", scope: !58, file: !50, line: 135, type: !7, align: 1)
!58 = distinct !DILexicalBlock(scope: !49, file: !50, line: 135, column: 5)
!59 = !{!60, !61}
!60 = !DITemplateTypeParameter(name: "F", type: !20)
!61 = !DITemplateTypeParameter(name: "T", type: !7)
!62 = !DILocalVariable(name: "dummy", scope: !63, file: !64, line: 292, type: !7, align: 1)
!63 = distinct !DISubprogram(name: "black_box<()>", linkageName: "_ZN4core4hint9black_box17h38183177c6f11477E", scope: !65, file: !64, line: 292, type: !66, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !69, retainedNodes: !68)
!64 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/hint.rs", directory: "", checksumkind: CSK_MD5, checksum: "abfb30215b829e2044a72c49db9551bc")
!65 = !DINamespace(name: "hint", scope: !36)
!66 = !DISubroutineType(types: !67)
!67 = !{null, !7}
!68 = !{!62}
!69 = !{!61}
!70 = !DILocation(line: 292, column: 27, scope: !63, inlinedAt: !71)
!71 = !DILocation(line: 138, column: 5, scope: !58)
!72 = !DILocation(line: 131, column: 43, scope: !49)
!73 = !DILocation(line: 135, column: 9, scope: !58)
!74 = !DILocation(line: 135, column: 18, scope: !49)
!75 = !DILocation(line: 293, column: 5, scope: !63, inlinedAt: !71)
!76 = !{i32 1704785}
!77 = !DILocation(line: 141, column: 2, scope: !49)
!78 = distinct !DISubprogram(name: "lang_start<()>", linkageName: "_ZN3std2rt10lang_start17h63fb4394c9f4f674E", scope: !16, file: !79, line: 159, type: !80, scopeLine: 159, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !69, retainedNodes: !85)
!79 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/rt.rs", directory: "", checksumkind: CSK_MD5, checksum: "cc84fb732e98226bd431c2a38372d049")
!80 = !DISubroutineType(types: !81)
!81 = !{!82, !20, !82, !83, !37}
!82 = !DIBasicType(name: "isize", size: 64, encoding: DW_ATE_signed)
!83 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const *const u8", baseType: !84, size: 64, align: 64, dwarfAddressSpace: 0)
!84 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const u8", baseType: !37, size: 64, align: 64, dwarfAddressSpace: 0)
!85 = !{!86, !87, !88, !89, !90}
!86 = !DILocalVariable(name: "main", arg: 1, scope: !78, file: !79, line: 160, type: !20)
!87 = !DILocalVariable(name: "argc", arg: 2, scope: !78, file: !79, line: 161, type: !82)
!88 = !DILocalVariable(name: "argv", arg: 3, scope: !78, file: !79, line: 162, type: !83)
!89 = !DILocalVariable(name: "sigpipe", arg: 4, scope: !78, file: !79, line: 163, type: !37)
!90 = !DILocalVariable(name: "v", scope: !91, file: !79, line: 165, type: !82, align: 8)
!91 = distinct !DILexicalBlock(scope: !78, file: !79, line: 165, column: 5)
!92 = !DILocation(line: 160, column: 5, scope: !78)
!93 = !DILocation(line: 161, column: 5, scope: !78)
!94 = !DILocation(line: 162, column: 5, scope: !78)
!95 = !DILocation(line: 163, column: 5, scope: !78)
!96 = !DILocation(line: 166, column: 10, scope: !78)
!97 = !DILocation(line: 165, column: 17, scope: !78)
!98 = !DILocation(line: 165, column: 12, scope: !78)
!99 = !DILocation(line: 165, column: 12, scope: !91)
!100 = !DILocation(line: 172, column: 2, scope: !78)
!101 = distinct !DISubprogram(name: "{closure#0}<()>", linkageName: "_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hdf1ecb8663aa0ba8E", scope: !15, file: !79, line: 166, type: !102, scopeLine: 166, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !69, retainedNodes: !106)
!102 = !DISubroutineType(types: !103)
!103 = !{!104, !105}
!104 = !DIBasicType(name: "i32", size: 32, encoding: DW_ATE_signed)
!105 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::rt::lang_start::{closure_env#0}<()>", baseType: !14, size: 64, align: 64, dwarfAddressSpace: 0)
!106 = !{!107}
!107 = !DILocalVariable(name: "main", scope: !101, file: !79, line: 160, type: !20, align: 8)
!108 = !DILocation(line: 160, column: 5, scope: !101)
!109 = !DILocation(line: 166, column: 77, scope: !101)
!110 = !DILocation(line: 166, column: 18, scope: !101)
!111 = !DILocalVariable(name: "self", arg: 1, scope: !112, file: !113, line: 1888, type: !114)
!112 = distinct !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217h6f9d12c49c881a7cE", scope: !114, file: !113, line: 1888, type: !125, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !127, retainedNodes: !128)
!113 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/process.rs", directory: "", checksumkind: CSK_MD5, checksum: "a3ab41e1c7072c6722e8fac9d4b59562")
!114 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ExitCode", scope: !115, file: !2, size: 8, align: 8, elements: !116, templateParams: !23, identifier: "8536e64df2e8277ae58e7b5ed6b0a094")
!115 = !DINamespace(name: "process", scope: !17)
!116 = !{!117}
!117 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !114, file: !2, baseType: !118, size: 8, align: 8)
!118 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ExitCode", scope: !119, file: !2, size: 8, align: 8, elements: !123, templateParams: !23, identifier: "66c6440b7a4854b9e0d43b251526d08f")
!119 = !DINamespace(name: "process_common", scope: !120)
!120 = !DINamespace(name: "process", scope: !121)
!121 = !DINamespace(name: "unix", scope: !122)
!122 = !DINamespace(name: "sys", scope: !17)
!123 = !{!124}
!124 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !118, file: !2, baseType: !37, size: 8, align: 8)
!125 = !DISubroutineType(types: !126)
!126 = !{!104, !114}
!127 = !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217h6f9d12c49c881a7cE", scope: !114, file: !113, line: 1888, type: !125, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!128 = !{!111}
!129 = !DILocation(line: 1888, column: 19, scope: !112, inlinedAt: !130)
!130 = !DILocation(line: 166, column: 92, scope: !101)
!131 = !DILocalVariable(name: "self", scope: !132, file: !133, line: 593, type: !139, align: 8)
!132 = distinct !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217hea32d9c5415ba1c1E", scope: !118, file: !133, line: 593, type: !134, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !137, retainedNodes: !138)
!133 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys/unix/process/process_common.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc99ea2d03ef7296b61bb7763bd7a561")
!134 = !DISubroutineType(types: !135)
!135 = !{!104, !136}
!136 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::sys::unix::process::process_common::ExitCode", baseType: !118, size: 64, align: 64, dwarfAddressSpace: 0)
!137 = !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217hea32d9c5415ba1c1E", scope: !118, file: !133, line: 593, type: !134, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!138 = !{!131}
!139 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::sys::unix::process::process_common::ExitCode", baseType: !118, size: 64, align: 64, dwarfAddressSpace: 0)
!140 = !DILocation(line: 593, column: 19, scope: !132, inlinedAt: !141)
!141 = !DILocation(line: 1889, column: 16, scope: !112, inlinedAt: !130)
!142 = !DILocation(line: 594, column: 9, scope: !132, inlinedAt: !141)
!143 = !DILocation(line: 166, column: 100, scope: !101)
!144 = distinct !DISubprogram(name: "new_v1", linkageName: "_ZN4core3fmt9Arguments6new_v117h8f45d04093e4b546E", scope: !146, file: !145, line: 307, type: !270, scopeLine: 307, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !272, retainedNodes: !273)
!145 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/fmt/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "1a732c99c57cb2d76a548fb6f43c5e00")
!146 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Arguments", scope: !35, file: !2, size: 384, align: 64, elements: !147, templateParams: !23, identifier: "97b9a7f61519717934f2a78eac135a00")
!147 = !{!148, !159, !205}
!148 = !DIDerivedType(tag: DW_TAG_member, name: "pieces", scope: !146, file: !2, baseType: !149, size: 128, align: 64)
!149 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[&str]", file: !2, size: 128, align: 64, elements: !150, templateParams: !23, identifier: "d76b83877ddcb5cca61caf6bdca727ac")
!150 = !{!151, !158}
!151 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !149, file: !2, baseType: !152, size: 64, align: 64)
!152 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !153, size: 64, align: 64, dwarfAddressSpace: 0)
!153 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&str", file: !2, size: 128, align: 64, elements: !154, templateParams: !23, identifier: "857c99401054bcaa39f98e6e0c6d74b")
!154 = !{!155, !157}
!155 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !153, file: !2, baseType: !156, size: 64, align: 64)
!156 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !37, size: 64, align: 64, dwarfAddressSpace: 0)
!157 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !153, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!158 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !149, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!159 = !DIDerivedType(tag: DW_TAG_member, name: "fmt", scope: !146, file: !2, baseType: !160, size: 128, align: 64, offset: 256)
!160 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<&[core::fmt::rt::Placeholder]>", scope: !161, file: !2, size: 128, align: 64, elements: !162, templateParams: !23, identifier: "e8e6609f47c1871a21c322ffde95a37")
!161 = !DINamespace(name: "option", scope: !36)
!162 = !{!163}
!163 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !160, file: !2, size: 128, align: 64, elements: !164, templateParams: !23, identifier: "37b3b7146198c84b29d3a1b4abdd20a2", discriminator: !204)
!164 = !{!165, !200}
!165 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !163, file: !2, baseType: !166, size: 128, align: 64, extraData: i128 0)
!166 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !160, file: !2, size: 128, align: 64, elements: !23, templateParams: !167, identifier: "af362d272fbf41cd531991b2065d863d")
!167 = !{!168}
!168 = !DITemplateTypeParameter(name: "T", type: !169)
!169 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[core::fmt::rt::Placeholder]", file: !2, size: 128, align: 64, elements: !170, templateParams: !23, identifier: "47fdf0c9a6c2dc8fccd0ffdf39b17f7f")
!170 = !{!171, !199}
!171 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !169, file: !2, baseType: !172, size: 64, align: 64)
!172 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !173, size: 64, align: 64, dwarfAddressSpace: 0)
!173 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Placeholder", scope: !34, file: !2, size: 448, align: 64, elements: !174, templateParams: !23, identifier: "f9e912545d29dfae6e1488e45c7f9b5f")
!174 = !{!175, !176, !178, !179, !181, !198}
!175 = !DIDerivedType(tag: DW_TAG_member, name: "position", scope: !173, file: !2, baseType: !9, size: 64, align: 64, offset: 256)
!176 = !DIDerivedType(tag: DW_TAG_member, name: "fill", scope: !173, file: !2, baseType: !177, size: 32, align: 32, offset: 320)
!177 = !DIBasicType(name: "char", size: 32, encoding: DW_ATE_UTF)
!178 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !173, file: !2, baseType: !33, size: 8, align: 8, offset: 384)
!179 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !173, file: !2, baseType: !180, size: 32, align: 32, offset: 352)
!180 = !DIBasicType(name: "u32", size: 32, encoding: DW_ATE_unsigned)
!181 = !DIDerivedType(tag: DW_TAG_member, name: "precision", scope: !173, file: !2, baseType: !182, size: 128, align: 64)
!182 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Count", scope: !34, file: !2, size: 128, align: 64, elements: !183, templateParams: !23, identifier: "3a9fb453b56e3f0161eaa2682fd5358")
!183 = !{!184}
!184 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !182, file: !2, size: 128, align: 64, elements: !185, templateParams: !23, identifier: "e94ed686e8e2b4d13253476cf17f01cf", discriminator: !196)
!185 = !{!186, !190, !194}
!186 = !DIDerivedType(tag: DW_TAG_member, name: "Is", scope: !184, file: !2, baseType: !187, size: 128, align: 64, extraData: i128 0)
!187 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Is", scope: !182, file: !2, size: 128, align: 64, elements: !188, templateParams: !23, identifier: "b7b8f5e9950d62d71f6841c76dc5d207")
!188 = !{!189}
!189 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !187, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!190 = !DIDerivedType(tag: DW_TAG_member, name: "Param", scope: !184, file: !2, baseType: !191, size: 128, align: 64, extraData: i128 1)
!191 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Param", scope: !182, file: !2, size: 128, align: 64, elements: !192, templateParams: !23, identifier: "72f32259ed65964d4422c58c671182e6")
!192 = !{!193}
!193 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !191, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!194 = !DIDerivedType(tag: DW_TAG_member, name: "Implied", scope: !184, file: !2, baseType: !195, size: 128, align: 64, extraData: i128 2)
!195 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Implied", scope: !182, file: !2, size: 128, align: 64, elements: !23, identifier: "9a8531e399a9185924d7ae905de3eaa5")
!196 = !DIDerivedType(tag: DW_TAG_member, scope: !182, file: !2, baseType: !197, size: 64, align: 64, flags: DIFlagArtificial)
!197 = !DIBasicType(name: "u64", size: 64, encoding: DW_ATE_unsigned)
!198 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !173, file: !2, baseType: !182, size: 128, align: 64, offset: 128)
!199 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !169, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!200 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !163, file: !2, baseType: !201, size: 128, align: 64)
!201 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !160, file: !2, size: 128, align: 64, elements: !202, templateParams: !167, identifier: "f7261d75e4e26656401509bb19c411a")
!202 = !{!203}
!203 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !201, file: !2, baseType: !169, size: 128, align: 64)
!204 = !DIDerivedType(tag: DW_TAG_member, scope: !160, file: !2, baseType: !197, size: 64, align: 64, flags: DIFlagArtificial)
!205 = !DIDerivedType(tag: DW_TAG_member, name: "args", scope: !146, file: !2, baseType: !206, size: 128, align: 64, offset: 128)
!206 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[core::fmt::rt::Argument]", file: !2, size: 128, align: 64, elements: !207, templateParams: !23, identifier: "bda6d359ceffb286718417715532258f")
!207 = !{!208, !269}
!208 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !206, file: !2, baseType: !209, size: 64, align: 64)
!209 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !210, size: 64, align: 64, dwarfAddressSpace: 0)
!210 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Argument", scope: !34, file: !2, size: 128, align: 64, elements: !211, templateParams: !23, identifier: "8d158269e4a7bd386dd968e9159c9787")
!211 = !{!212, !216}
!212 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !210, file: !2, baseType: !213, size: 64, align: 64)
!213 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::fmt::rt::{extern#0}::Opaque", baseType: !214, size: 64, align: 64, dwarfAddressSpace: 0)
!214 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Opaque", scope: !215, file: !2, align: 8, elements: !23, identifier: "8a9c2db0a12a902ebdcb0dbeb6c24f71")
!215 = !DINamespace(name: "{extern#0}", scope: !34)
!216 = !DIDerivedType(tag: DW_TAG_member, name: "formatter", scope: !210, file: !2, baseType: !217, size: 64, align: 64, offset: 64)
!217 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "fn(&core::fmt::rt::{extern#0}::Opaque, &mut core::fmt::Formatter) -> core::result::Result<(), core::fmt::Error>", baseType: !218, size: 64, align: 64, dwarfAddressSpace: 0)
!218 = !DISubroutineType(types: !219)
!219 = !{!220, !213, !237}
!220 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<(), core::fmt::Error>", scope: !221, file: !2, size: 8, align: 8, elements: !222, templateParams: !23, identifier: "c16cd1ddb2cfd6554219dea51577a2e8")
!221 = !DINamespace(name: "result", scope: !36)
!222 = !{!223}
!223 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !220, file: !2, size: 8, align: 8, elements: !224, templateParams: !23, identifier: "a4ecf398778c2e848e3c1220a4a76b61", discriminator: !236)
!224 = !{!225, !232}
!225 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !223, file: !2, baseType: !226, size: 8, align: 8, extraData: i128 0)
!226 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !220, file: !2, size: 8, align: 8, elements: !227, templateParams: !229, identifier: "3ffb1052c90972388064fd146e2f8322")
!227 = !{!228}
!228 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !226, file: !2, baseType: !7, align: 8, offset: 8)
!229 = !{!61, !230}
!230 = !DITemplateTypeParameter(name: "E", type: !231)
!231 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Error", scope: !35, file: !2, align: 8, elements: !23, identifier: "fabf462d593cb7323bab87c5ccae99e5")
!232 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !223, file: !2, baseType: !233, size: 8, align: 8, extraData: i128 1)
!233 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !220, file: !2, size: 8, align: 8, elements: !234, templateParams: !229, identifier: "31eded78ee8f6405b3f6b25230fcb7f2")
!234 = !{!235}
!235 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !233, file: !2, baseType: !231, align: 8, offset: 8)
!236 = !DIDerivedType(tag: DW_TAG_member, scope: !220, file: !2, baseType: !37, size: 8, align: 8, flags: DIFlagArtificial)
!237 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut core::fmt::Formatter", baseType: !238, size: 64, align: 64, dwarfAddressSpace: 0)
!238 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Formatter", scope: !35, file: !2, size: 512, align: 64, elements: !239, templateParams: !23, identifier: "24db6a957babfa7ad21e87b629d084b9")
!239 = !{!240, !241, !242, !243, !257, !258}
!240 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !238, file: !2, baseType: !180, size: 32, align: 32, offset: 416)
!241 = !DIDerivedType(tag: DW_TAG_member, name: "fill", scope: !238, file: !2, baseType: !177, size: 32, align: 32, offset: 384)
!242 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !238, file: !2, baseType: !33, size: 8, align: 8, offset: 448)
!243 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !238, file: !2, baseType: !244, size: 128, align: 64)
!244 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<usize>", scope: !161, file: !2, size: 128, align: 64, elements: !245, templateParams: !23, identifier: "373286e49741ea7212c919f559823729")
!245 = !{!246}
!246 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !244, file: !2, size: 128, align: 64, elements: !247, templateParams: !23, identifier: "27282f56e5ac35eac4208dca9d3e9750", discriminator: !256)
!247 = !{!248, !252}
!248 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !246, file: !2, baseType: !249, size: 128, align: 64, extraData: i128 0)
!249 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !244, file: !2, size: 128, align: 64, elements: !23, templateParams: !250, identifier: "940c2d1a2bf03f4fa2ded9c6cfa4dfdb")
!250 = !{!251}
!251 = !DITemplateTypeParameter(name: "T", type: !9)
!252 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !246, file: !2, baseType: !253, size: 128, align: 64, extraData: i128 1)
!253 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !244, file: !2, size: 128, align: 64, elements: !254, templateParams: !250, identifier: "2d2e55d78e19b5a1a3da181652619641")
!254 = !{!255}
!255 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !253, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!256 = !DIDerivedType(tag: DW_TAG_member, scope: !244, file: !2, baseType: !197, size: 64, align: 64, flags: DIFlagArtificial)
!257 = !DIDerivedType(tag: DW_TAG_member, name: "precision", scope: !238, file: !2, baseType: !244, size: 128, align: 64, offset: 128)
!258 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !238, file: !2, baseType: !259, size: 128, align: 64, offset: 256)
!259 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&mut dyn core::fmt::Write", file: !2, size: 128, align: 64, elements: !260, templateParams: !23, identifier: "2bb765ae47838f245a33dd12f32f1c80")
!260 = !{!261, !264}
!261 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !259, file: !2, baseType: !262, size: 64, align: 64)
!262 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !263, size: 64, align: 64, dwarfAddressSpace: 0)
!263 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "dyn core::fmt::Write", file: !2, align: 8, elements: !23, identifier: "14b68421bcc4d310326cdecd9e8b251b")
!264 = !DIDerivedType(tag: DW_TAG_member, name: "vtable", scope: !259, file: !2, baseType: !265, size: 64, align: 64, offset: 64)
!265 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&[usize; 3]", baseType: !266, size: 64, align: 64, dwarfAddressSpace: 0)
!266 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 192, align: 64, elements: !267)
!267 = !{!268}
!268 = !DISubrange(count: 3, lowerBound: 0)
!269 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !206, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!270 = !DISubroutineType(types: !271)
!271 = !{!146, !149, !206}
!272 = !DISubprogram(name: "new_v1", linkageName: "_ZN4core3fmt9Arguments6new_v117h8f45d04093e4b546E", scope: !146, file: !145, line: 307, type: !270, scopeLine: 307, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!273 = !{!274, !275}
!274 = !DILocalVariable(name: "pieces", arg: 1, scope: !144, file: !145, line: 307, type: !149)
!275 = !DILocalVariable(name: "args", arg: 2, scope: !144, file: !145, line: 307, type: !206)
!276 = !DILocation(line: 307, column: 19, scope: !144)
!277 = !DILocation(line: 307, column: 47, scope: !144)
!278 = !DILocation(line: 308, column: 12, scope: !144)
!279 = !DILocation(line: 308, column: 56, scope: !144)
!280 = !DILocation(line: 308, column: 41, scope: !144)
!281 = !{i8 0, i8 2}
!282 = !DILocation(line: 311, column: 34, scope: !144)
!283 = !DILocation(line: 311, column: 9, scope: !144)
!284 = !{i64 8}
!285 = !DILocation(line: 312, column: 6, scope: !144)
!286 = !DILocation(line: 309, column: 20, scope: !144)
!287 = !DILocalVariable(name: "pieces", arg: 1, scope: !288, file: !145, line: 297, type: !149)
!288 = distinct !DISubprogram(name: "new_const", linkageName: "_ZN4core3fmt9Arguments9new_const17h9fb91c6a8c3bc938E", scope: !146, file: !145, line: 297, type: !289, scopeLine: 297, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !291, retainedNodes: !292)
!289 = !DISubroutineType(types: !290)
!290 = !{!146, !149}
!291 = !DISubprogram(name: "new_const", linkageName: "_ZN4core3fmt9Arguments9new_const17h9fb91c6a8c3bc938E", scope: !146, file: !145, line: 297, type: !289, scopeLine: 297, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!292 = !{!287}
!293 = !DILocation(line: 297, column: 28, scope: !288, inlinedAt: !294)
!294 = !DILocation(line: 61, column: 38, scope: !295)
!295 = !DILexicalBlockFile(scope: !144, file: !296, discriminator: 0)
!296 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/panic.rs", directory: "", checksumkind: CSK_MD5, checksum: "0e4b0a839cf76d301cd91e0b8d8296bd")
!297 = !DILocation(line: 301, column: 34, scope: !288, inlinedAt: !294)
!298 = !DILocation(line: 301, column: 9, scope: !288, inlinedAt: !294)
!299 = !DILocation(line: 309, column: 13, scope: !144)
!300 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h692631d7d0fe6748E", scope: !302, file: !301, line: 250, type: !305, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !311, retainedNodes: !308)
!301 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ops/function.rs", directory: "", checksumkind: CSK_MD5, checksum: "cfb73adf0f4bb6df3856d6eaf613e707")
!302 = !DINamespace(name: "FnOnce", scope: !303)
!303 = !DINamespace(name: "function", scope: !304)
!304 = !DINamespace(name: "ops", scope: !36)
!305 = !DISubroutineType(types: !306)
!306 = !{!104, !307}
!307 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::rt::lang_start::{closure_env#0}<()>", baseType: !14, size: 64, align: 64, dwarfAddressSpace: 0)
!308 = !{!309, !310}
!309 = !DILocalVariable(arg: 1, scope: !300, file: !301, line: 250, type: !307)
!310 = !DILocalVariable(arg: 2, scope: !300, file: !301, line: 250, type: !7)
!311 = !{!312, !313}
!312 = !DITemplateTypeParameter(name: "Self", type: !14)
!313 = !DITemplateTypeParameter(name: "Args", type: !7)
!314 = !DILocation(line: 250, column: 5, scope: !300)
!315 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17hb48460d773d44c1bE", scope: !302, file: !301, line: 250, type: !316, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !311, retainedNodes: !318)
!316 = !DISubroutineType(types: !317)
!317 = !{!104, !14}
!318 = !{!319, !320}
!319 = !DILocalVariable(arg: 1, scope: !315, file: !301, line: 250, type: !14)
!320 = !DILocalVariable(arg: 2, scope: !315, file: !301, line: 250, type: !7)
!321 = !DILocation(line: 250, column: 5, scope: !315)
!322 = distinct !DISubprogram(name: "call_once<fn(), ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17hbb3d26336057da87E", scope: !302, file: !301, line: 250, type: !53, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !326, retainedNodes: !323)
!323 = !{!324, !325}
!324 = !DILocalVariable(arg: 1, scope: !322, file: !301, line: 250, type: !20)
!325 = !DILocalVariable(arg: 2, scope: !322, file: !301, line: 250, type: !7)
!326 = !{!327, !313}
!327 = !DITemplateTypeParameter(name: "Self", type: !20)
!328 = !DILocation(line: 250, column: 5, scope: !322)
!329 = distinct !DISubprogram(name: "is_null<i32>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h65f38860d72b78cdE", scope: !331, file: !330, line: 34, type: !334, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !340, retainedNodes: !338)
!330 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mut_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "eda7c59918c57fd8d0dc6c8dafe7fdbe")
!331 = !DINamespace(name: "{impl#0}", scope: !332)
!332 = !DINamespace(name: "mut_ptr", scope: !333)
!333 = !DINamespace(name: "ptr", scope: !36)
!334 = !DISubroutineType(types: !335)
!335 = !{!336, !337}
!336 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!337 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut i32", baseType: !104, size: 64, align: 64, dwarfAddressSpace: 0)
!338 = !{!339}
!339 = !DILocalVariable(name: "self", arg: 1, scope: !329, file: !330, line: 34, type: !337)
!340 = !{!341}
!341 = !DITemplateTypeParameter(name: "T", type: !104)
!342 = !DILocation(line: 34, column: 26, scope: !329)
!343 = !DILocation(line: 51, column: 37, scope: !329)
!344 = !DILocalVariable(name: "ptr", arg: 1, scope: !345, file: !330, line: 36, type: !349)
!345 = distinct !DISubprogram(name: "runtime_impl", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null12runtime_impl17h2c4e75d69d6d5855E", scope: !346, file: !330, line: 36, type: !347, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !350)
!346 = !DINamespace(name: "is_null", scope: !331)
!347 = !DISubroutineType(types: !348)
!348 = !{!336, !349}
!349 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut u8", baseType: !37, size: 64, align: 64, dwarfAddressSpace: 0)
!350 = !{!344}
!351 = !DILocation(line: 36, column: 25, scope: !345, inlinedAt: !352)
!352 = !DILocation(line: 51, column: 18, scope: !329)
!353 = !DILocalVariable(name: "self", arg: 1, scope: !354, file: !330, line: 210, type: !349)
!354 = distinct !DISubprogram(name: "addr<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4addr17h3ca759d4b227d2daE", scope: !331, file: !330, line: 210, type: !355, scopeLine: 210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !358, retainedNodes: !357)
!355 = !DISubroutineType(types: !356)
!356 = !{!9, !349}
!357 = !{!353}
!358 = !{!359}
!359 = !DITemplateTypeParameter(name: "T", type: !37)
!360 = !DILocation(line: 210, column: 17, scope: !354, inlinedAt: !361)
!361 = !DILocation(line: 37, column: 17, scope: !345, inlinedAt: !352)
!362 = !DILocalVariable(name: "self", arg: 1, scope: !363, file: !330, line: 58, type: !349)
!363 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17hb5b7c86ea2590f10E", scope: !331, file: !330, line: 58, type: !364, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !368, retainedNodes: !367)
!364 = !DISubroutineType(types: !365)
!365 = !{!366, !349}
!366 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut ()", baseType: !7, size: 64, align: 64, dwarfAddressSpace: 0)
!367 = !{!362}
!368 = !{!359, !369}
!369 = !DITemplateTypeParameter(name: "U", type: !7)
!370 = !DILocation(line: 58, column: 26, scope: !363, inlinedAt: !371)
!371 = !DILocation(line: 214, column: 38, scope: !354, inlinedAt: !361)
!372 = !DILocation(line: 214, column: 18, scope: !354, inlinedAt: !361)
!373 = !DILocation(line: 37, column: 13, scope: !345, inlinedAt: !352)
!374 = !DILocation(line: 52, column: 6, scope: !329)
!375 = distinct !DISubprogram(name: "drop_in_place<std::rt::lang_start::{closure_env#0}<()>>", linkageName: "_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h8d2030dcb45788c2E", scope: !333, file: !376, line: 497, type: !377, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !381, retainedNodes: !379)
!376 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "dfdd5a2e45dc68ca91fd8b633881a6d6")
!377 = !DISubroutineType(types: !378)
!378 = !{null, !307}
!379 = !{!380}
!380 = !DILocalVariable(arg: 1, scope: !375, file: !376, line: 497, type: !307)
!381 = !{!382}
!382 = !DITemplateTypeParameter(name: "T", type: !14)
!383 = !DILocation(line: 497, column: 1, scope: !375)
!384 = distinct !DISubprogram(name: "report", linkageName: "_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17hf96cc9c924600f18E", scope: !385, file: !113, line: 2252, type: !386, scopeLine: 2252, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !388)
!385 = !DINamespace(name: "{impl#53}", scope: !115)
!386 = !DISubroutineType(types: !387)
!387 = !{!114, !7}
!388 = !{!389, !390}
!389 = !DILocalVariable(name: "self", scope: !384, file: !113, line: 2252, type: !7, align: 1)
!390 = !DILocalVariable(arg: 1, scope: !384, file: !113, line: 2252, type: !7)
!391 = !DILocation(line: 2252, column: 15, scope: !384)
!392 = !DILocation(line: 2254, column: 6, scope: !384)
!393 = distinct !DISubprogram(name: "main", linkageName: "_ZN24c_malloc_rust_free_clean4main17h63a41a934f717e7eE", scope: !395, file: !394, line: 9, type: !21, scopeLine: 9, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !30, templateParams: !23, retainedNodes: !396)
!394 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "d778e93b1060c0c4a25176342b7bb42e")
!395 = !DINamespace(name: "c_malloc_rust_free_clean", scope: null)
!396 = !{!397}
!397 = !DILocalVariable(name: "p", scope: !398, file: !394, line: 11, type: !337, align: 8)
!398 = distinct !DILexicalBlock(scope: !393, file: !394, line: 11, column: 9)
!399 = !DILocation(line: 11, column: 17, scope: !393)
!400 = !DILocation(line: 11, column: 13, scope: !398)
!401 = !DILocation(line: 12, column: 12, scope: !398)
!402 = !DILocation(line: 16, column: 9, scope: !398)
!403 = !DILocation(line: 19, column: 2, scope: !393)
!404 = !DILocalVariable(name: "x", arg: 1, scope: !405, file: !406, line: 96, type: !409)
!405 = distinct !DISubprogram(name: "new_display<i32>", linkageName: "_ZN4core3fmt2rt8Argument11new_display17h47f971c043e8f1afE", scope: !210, file: !406, line: 96, type: !407, scopeLine: 96, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !340, declaration: !410, retainedNodes: !411)
!406 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/fmt/rt.rs", directory: "", checksumkind: CSK_MD5, checksum: "31eddffc1303c18bd294e608e49a0de2")
!407 = !DISubroutineType(types: !408)
!408 = !{!210, !409}
!409 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&i32", baseType: !104, size: 64, align: 64, dwarfAddressSpace: 0)
!410 = !DISubprogram(name: "new_display<i32>", linkageName: "_ZN4core3fmt2rt8Argument11new_display17h47f971c043e8f1afE", scope: !210, file: !406, line: 96, type: !407, scopeLine: 96, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !340)
!411 = !{!404}
!412 = !DILocation(line: 96, column: 40, scope: !405, inlinedAt: !413)
!413 = distinct !DILocation(line: 16, column: 9, scope: !398)
!414 = !DILocalVariable(name: "x", arg: 1, scope: !415, file: !406, line: 83, type: !409)
!415 = distinct !DISubprogram(name: "new<i32>", linkageName: "_ZN4core3fmt2rt8Argument3new17h4a1f950bbeb316e5E", scope: !210, file: !406, line: 83, type: !416, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !340, declaration: !421, retainedNodes: !422)
!416 = !DISubroutineType(types: !417)
!417 = !{!210, !409, !418}
!418 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "fn(&i32, &mut core::fmt::Formatter) -> core::result::Result<(), core::fmt::Error>", baseType: !419, size: 64, align: 64, dwarfAddressSpace: 0)
!419 = !DISubroutineType(types: !420)
!420 = !{!220, !409, !237}
!421 = !DISubprogram(name: "new<i32>", linkageName: "_ZN4core3fmt2rt8Argument3new17h4a1f950bbeb316e5E", scope: !210, file: !406, line: 83, type: !416, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !340)
!422 = !{!414, !423}
!423 = !DILocalVariable(name: "f", arg: 2, scope: !415, file: !406, line: 83, type: !418)
!424 = !DILocation(line: 83, column: 19, scope: !415, inlinedAt: !425)
!425 = distinct !DILocation(line: 97, column: 9, scope: !405, inlinedAt: !413)
!426 = !DILocation(line: 97, column: 22, scope: !405, inlinedAt: !413)
!427 = !DILocation(line: 83, column: 29, scope: !415, inlinedAt: !425)
!428 = !DILocation(line: 92, column: 18, scope: !415, inlinedAt: !425)
!429 = !DILocation(line: 98, column: 6, scope: !405, inlinedAt: !413)
!430 = !{i64 1}
!431 = !DILocalVariable(name: "self", arg: 1, scope: !432, file: !330, line: 58, type: !337)
!432 = distinct !DISubprogram(name: "cast<i32, core::ffi::c_void>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h1a59ead65cb5cdf9E", scope: !331, file: !330, line: 58, type: !433, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !437, retainedNodes: !436)
!433 = !DISubroutineType(types: !434)
!434 = !{!435, !337}
!435 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::ffi::c_void", baseType: !43, size: 64, align: 64, dwarfAddressSpace: 0)
!436 = !{!431}
!437 = !{!341, !438}
!438 = !DITemplateTypeParameter(name: "U", type: !43)
!439 = !DILocation(line: 58, column: 26, scope: !432, inlinedAt: !440)
!440 = distinct !DILocation(line: 17, column: 14, scope: !398)
!441 = !DILocation(line: 17, column: 9, scope: !398)
