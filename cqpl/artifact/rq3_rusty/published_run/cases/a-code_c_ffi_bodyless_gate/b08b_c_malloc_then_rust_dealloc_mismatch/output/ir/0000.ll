; ModuleID = '/tmp/project/target/debug/deps/b08b_c_malloc_then_rust_dealloc_mismatch-bc0662e4697021e2.ll'
source_filename = "15npr0ymbmngdh8m"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::alloc::layout::LayoutError" = type {}

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h103f8fae4715574bE", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h050be1259fc9998dE", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hc3e9287eb0c512d6E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hc3e9287eb0c512d6E" }>, align 8, !dbg !0
@alloc_00ae4b301f7fab8ac9617c03fcbd7274 = private unnamed_addr constant <{ [43 x i8] }> <{ [43 x i8] c"called `Result::unwrap()` on an `Err` value" }>, align 1
@vtable.1 = private constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr53drop_in_place$LT$core..alloc..layout..LayoutError$GT$17h3e2e15e05ecd1859E", [16 x i8] c"\00\00\00\00\00\00\00\00\01\00\00\00\00\00\00\00", ptr @"_ZN69_$LT$core..alloc..layout..LayoutError$u20$as$u20$core..fmt..Debug$GT$3fmt17h3d42fead4503bdf1E" }>, align 8, !dbg !24
@alloc_3ba7eeeabd3d9c4a56f56d0cfe62277d = private unnamed_addr constant <{ [11 x i8] }> <{ [11 x i8] c"src/main.rs" }>, align 1
@alloc_1a988eb911b990f16496bf6b12d60874 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_3ba7eeeabd3d9c4a56f56d0cfe62277d, [16 x i8] c"\0B\00\00\00\00\00\00\00\0E\00\00\005\00\00\00" }>, align 8
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: noinline nonlazybind uwtable
define internal void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17hf4d0efe2582db746E(ptr %f) unnamed_addr #0 !dbg !115 {
start:
  %result.dbg.spill = alloca {}, align 1
  %f.dbg.spill = alloca ptr, align 8
  %dummy.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !128, metadata !DIExpression()), !dbg !136
  store ptr %f, ptr %f.dbg.spill, align 8, !dbg !136
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !122, metadata !DIExpression()), !dbg !138
  call void @llvm.dbg.declare(metadata ptr %result.dbg.spill, metadata !123, metadata !DIExpression()), !dbg !139
  call void @_ZN4core3ops8function6FnOnce9call_once17h5f701835ab21d071E(ptr %f), !dbg !140
  call void asm sideeffect "", "~{memory}"(), !dbg !141, !srcloc !142
  ret void, !dbg !143
}

; Function Attrs: nonlazybind uwtable
define hidden i64 @_ZN3std2rt10lang_start17h6ae6b1a574bdc5d2E(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !dbg !144 {
start:
  %v.dbg.spill = alloca i64, align 8
  %sigpipe.dbg.spill = alloca i8, align 1
  %argv.dbg.spill = alloca ptr, align 8
  %argc.dbg.spill = alloca i64, align 8
  %main.dbg.spill = alloca ptr, align 8
  %_8 = alloca ptr, align 8
  %_5 = alloca i64, align 8
  store ptr %main, ptr %main.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %main.dbg.spill, metadata !153, metadata !DIExpression()), !dbg !159
  store i64 %argc, ptr %argc.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %argc.dbg.spill, metadata !154, metadata !DIExpression()), !dbg !160
  store ptr %argv, ptr %argv.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %argv.dbg.spill, metadata !155, metadata !DIExpression()), !dbg !161
  store i8 %sigpipe, ptr %sigpipe.dbg.spill, align 1
  call void @llvm.dbg.declare(metadata ptr %sigpipe.dbg.spill, metadata !156, metadata !DIExpression()), !dbg !162
  store ptr %main, ptr %_8, align 8, !dbg !163
  %0 = call i64 @_ZN3std2rt19lang_start_internal17h7a7eedd630d50e0eE(ptr align 1 %_8, ptr align 8 @vtable.0, i64 %argc, ptr %argv, i8 %sigpipe), !dbg !164
  store i64 %0, ptr %_5, align 8, !dbg !164
  %v = load i64, ptr %_5, align 8, !dbg !165, !noundef !23
  store i64 %v, ptr %v.dbg.spill, align 8, !dbg !165
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill, metadata !157, metadata !DIExpression()), !dbg !166
  ret i64 %v, !dbg !167
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hc3e9287eb0c512d6E"(ptr align 8 %_1) unnamed_addr #2 !dbg !168 {
start:
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca i8, align 1
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !174, metadata !DIExpression(DW_OP_deref)), !dbg !175
  %_4 = load ptr, ptr %_1, align 8, !dbg !176, !nonnull !23, !noundef !23
  call void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17hf4d0efe2582db746E(ptr %_4), !dbg !177
  %self = call i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h53093062fbc3a4caE"(), !dbg !177
  store i8 %self, ptr %self.dbg.spill, align 1, !dbg !177
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !178, metadata !DIExpression()), !dbg !196
  store ptr %self.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !177
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !198, metadata !DIExpression()), !dbg !207
  %_0 = zext i8 %self to i32, !dbg !209
  ret i32 %_0, !dbg !210
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h050be1259fc9998dE"(ptr %_1) unnamed_addr #2 !dbg !211 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !220, metadata !DIExpression()), !dbg !225
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !221, metadata !DIExpression()), !dbg !225
  %0 = load ptr, ptr %_1, align 8, !dbg !225, !nonnull !23, !noundef !23
  %_0 = call i32 @_ZN4core3ops8function6FnOnce9call_once17h0c6419061837932eE(ptr %0), !dbg !225
  ret i32 %_0, !dbg !225
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_ZN4core3ops8function6FnOnce9call_once17h0c6419061837932eE(ptr %0) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !226 {
start:
  %1 = alloca { ptr, i32 }, align 8
  %_2 = alloca {}, align 1
  %_1 = alloca ptr, align 8
  store ptr %0, ptr %_1, align 8
  call void @llvm.dbg.declare(metadata ptr %_1, metadata !230, metadata !DIExpression()), !dbg !232
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !231, metadata !DIExpression()), !dbg !232
  %_0 = invoke i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hc3e9287eb0c512d6E"(ptr align 8 %_1)
          to label %bb1 unwind label %cleanup, !dbg !232

bb3:                                              ; preds = %cleanup
  %2 = load ptr, ptr %1, align 8, !dbg !232, !noundef !23
  %3 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1, !dbg !232
  %4 = load i32, ptr %3, align 8, !dbg !232, !noundef !23
  %5 = insertvalue { ptr, i32 } poison, ptr %2, 0, !dbg !232
  %6 = insertvalue { ptr, i32 } %5, i32 %4, 1, !dbg !232
  resume { ptr, i32 } %6, !dbg !232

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
  ret i32 %_0, !dbg !232
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3ops8function6FnOnce9call_once17h5f701835ab21d071E(ptr %_1) unnamed_addr #2 !dbg !233 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !235, metadata !DIExpression()), !dbg !239
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !236, metadata !DIExpression()), !dbg !239
  call void %_1(), !dbg !239
  ret void, !dbg !239
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN4core3ptr53drop_in_place$LT$core..alloc..layout..LayoutError$GT$17h3e2e15e05ecd1859E"(ptr align 1 %_1) unnamed_addr #2 !dbg !240 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !246, metadata !DIExpression()), !dbg !249
  ret void, !dbg !249
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @"_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17he611c3f02e22058dE"(ptr %self) unnamed_addr #2 !dbg !250 {
start:
  %ptr.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !259, metadata !DIExpression()), !dbg !262
  store ptr %self, ptr %ptr.dbg.spill, align 8, !dbg !263
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !264, metadata !DIExpression()), !dbg !268
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !270, metadata !DIExpression()), !dbg !275
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !277, metadata !DIExpression()), !dbg !285
  %_3 = ptrtoint ptr %self to i64, !dbg !287
  %_0 = icmp eq i64 %_3, 0, !dbg !288
  ret i1 %_0, !dbg !289
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h103f8fae4715574bE"(ptr align 8 %_1) unnamed_addr #2 !dbg !290 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !294, metadata !DIExpression()), !dbg !297
  ret void, !dbg !297
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal { i64, i64 } @_ZN4core5alloc6layout6Layout15from_size_align17h761e76e869c51d3bE(i64 %size, i64 %align) unnamed_addr #2 !dbg !298 {
start:
  %align.dbg.spill1 = alloca i64, align 8
  %0 = alloca i64, align 8
  %align.dbg.spill = alloca i64, align 8
  %size.dbg.spill = alloca i64, align 8
  %_14 = alloca i64, align 8
  %_11 = alloca { i64, i64 }, align 8
  %_0 = alloca { i64, i64 }, align 8
  store i64 %size, ptr %size.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !328, metadata !DIExpression()), !dbg !330
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !331, metadata !DIExpression()), !dbg !338
  store i64 %align, ptr %align.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !329, metadata !DIExpression()), !dbg !340
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !341, metadata !DIExpression()), !dbg !351
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !353, metadata !DIExpression()), !dbg !360
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !362, metadata !DIExpression()), !dbg !369
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !371, metadata !DIExpression()), !dbg !380
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !383, metadata !DIExpression()), !dbg !387
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !389, metadata !DIExpression()), !dbg !393
  %1 = call i64 @llvm.ctpop.i64(i64 %align), !dbg !360
  store i64 %1, ptr %0, align 8, !dbg !360
  %_7 = load i64, ptr %0, align 8, !dbg !360, !noundef !23
  %_6 = trunc i64 %_7 to i32, !dbg !360
  %_4 = icmp eq i32 %_6, 1, !dbg !351
  %_3 = xor i1 %_4, true, !dbg !395
  br i1 %_3, label %bb1, label %bb2, !dbg !395

bb2:                                              ; preds = %start
  store i64 %align, ptr %align.dbg.spill1, align 8, !dbg !396
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill1, metadata !337, metadata !DIExpression()), !dbg !397
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill1, metadata !398, metadata !DIExpression()), !dbg !404
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill1, metadata !406, metadata !DIExpression()), !dbg !410
  store i64 %align, ptr %_14, align 8, !dbg !412
  %_15 = load i64, ptr %_14, align 8, !dbg !412, !range !413, !noundef !23
  %_16 = icmp uge i64 %_15, 1, !dbg !412
  %_17 = icmp ule i64 %_15, -9223372036854775808, !dbg !412
  %_18 = and i1 %_16, %_17, !dbg !412
  call void @llvm.assume(i1 %_18), !dbg !412
  %_12 = sub i64 %_15, 1, !dbg !414
  %_10 = sub i64 9223372036854775807, %_12, !dbg !415
  %_9 = icmp ugt i64 %size, %_10, !dbg !416
  br i1 %_9, label %bb6, label %bb7, !dbg !416

bb1:                                              ; preds = %start
  store i64 0, ptr %_0, align 8, !dbg !417
  br label %bb4, !dbg !418

bb7:                                              ; preds = %bb2
  %2 = getelementptr inbounds { i64, i64 }, ptr %_11, i32 0, i32 1, !dbg !419
  store i64 %size, ptr %2, align 8, !dbg !419
  store i64 %align, ptr %_11, align 8, !dbg !419
  %3 = getelementptr inbounds { i64, i64 }, ptr %_11, i32 0, i32 0, !dbg !420
  %4 = load i64, ptr %3, align 8, !dbg !420, !range !413, !noundef !23
  %5 = getelementptr inbounds { i64, i64 }, ptr %_11, i32 0, i32 1, !dbg !420
  %6 = load i64, ptr %5, align 8, !dbg !420, !noundef !23
  %7 = getelementptr inbounds { i64, i64 }, ptr %_0, i32 0, i32 0, !dbg !420
  store i64 %4, ptr %7, align 8, !dbg !420
  %8 = getelementptr inbounds { i64, i64 }, ptr %_0, i32 0, i32 1, !dbg !420
  store i64 %6, ptr %8, align 8, !dbg !420
  br label %bb3, !dbg !421

bb6:                                              ; preds = %bb2
  store i64 0, ptr %_0, align 8, !dbg !422
  br label %bb3, !dbg !421

bb3:                                              ; preds = %bb6, %bb7
  br label %bb4, !dbg !418

bb4:                                              ; preds = %bb3, %bb1
  %9 = getelementptr inbounds { i64, i64 }, ptr %_0, i32 0, i32 0, !dbg !418
  %10 = load i64, ptr %9, align 8, !dbg !418, !range !423, !noundef !23
  %11 = getelementptr inbounds { i64, i64 }, ptr %_0, i32 0, i32 1, !dbg !418
  %12 = load i64, ptr %11, align 8, !dbg !418
  %13 = insertvalue { i64, i64 } poison, i64 %10, 0, !dbg !418
  %14 = insertvalue { i64, i64 } %13, i64 %12, 1, !dbg !418
  ret { i64, i64 } %14, !dbg !418
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal { i64, i64 } @"_ZN4core6result19Result$LT$T$C$E$GT$6unwrap17h59f9c7ea499ad7f0E"(i64 %0, i64 %1, ptr align 8 %2) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !424 {
start:
  %3 = alloca { ptr, i32 }, align 8
  %t.dbg.spill = alloca { i64, i64 }, align 8
  %e = alloca %"core::alloc::layout::LayoutError", align 1
  %self = alloca { i64, i64 }, align 8
  %4 = getelementptr inbounds { i64, i64 }, ptr %self, i32 0, i32 0
  store i64 %0, ptr %4, align 8
  %5 = getelementptr inbounds { i64, i64 }, ptr %self, i32 0, i32 1
  store i64 %1, ptr %5, align 8
  call void @llvm.dbg.declare(metadata ptr %self, metadata !443, metadata !DIExpression()), !dbg !448
  call void @llvm.dbg.declare(metadata ptr %e, metadata !446, metadata !DIExpression()), !dbg !449
  %6 = load i64, ptr %self, align 8, !dbg !450, !range !423, !noundef !23
  %7 = icmp eq i64 %6, 0, !dbg !450
  %_2 = select i1 %7, i64 1, i64 0, !dbg !450
  %8 = icmp eq i64 %_2, 0, !dbg !451
  br i1 %8, label %bb3, label %bb1, !dbg !451

bb3:                                              ; preds = %start
  %9 = getelementptr inbounds { i64, i64 }, ptr %self, i32 0, i32 0, !dbg !452
  %t.0 = load i64, ptr %9, align 8, !dbg !452, !range !413, !noundef !23
  %10 = getelementptr inbounds { i64, i64 }, ptr %self, i32 0, i32 1, !dbg !452
  %t.1 = load i64, ptr %10, align 8, !dbg !452, !noundef !23
  %11 = getelementptr inbounds { i64, i64 }, ptr %t.dbg.spill, i32 0, i32 0, !dbg !452
  store i64 %t.0, ptr %11, align 8, !dbg !452
  %12 = getelementptr inbounds { i64, i64 }, ptr %t.dbg.spill, i32 0, i32 1, !dbg !452
  store i64 %t.1, ptr %12, align 8, !dbg !452
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !444, metadata !DIExpression()), !dbg !453
  %13 = insertvalue { i64, i64 } poison, i64 %t.0, 0, !dbg !454
  %14 = insertvalue { i64, i64 } %13, i64 %t.1, 1, !dbg !454
  ret { i64, i64 } %14, !dbg !454

bb1:                                              ; preds = %start
  invoke void @_ZN4core6result13unwrap_failed17h33339fab97dc5db7E(ptr align 1 @alloc_00ae4b301f7fab8ac9617c03fcbd7274, i64 43, ptr align 1 %e, ptr align 8 @vtable.1, ptr align 8 %2) #8
          to label %unreachable unwind label %cleanup, !dbg !455

bb4:                                              ; preds = %cleanup
  %15 = load ptr, ptr %3, align 8, !dbg !456, !noundef !23
  %16 = getelementptr inbounds { ptr, i32 }, ptr %3, i32 0, i32 1, !dbg !456
  %17 = load i32, ptr %16, align 8, !dbg !456, !noundef !23
  %18 = insertvalue { ptr, i32 } poison, ptr %15, 0, !dbg !456
  %19 = insertvalue { ptr, i32 } %18, i32 %17, 1, !dbg !456
  resume { ptr, i32 } %19, !dbg !456

cleanup:                                          ; preds = %bb1
  %20 = landingpad { ptr, i32 }
          cleanup
  %21 = extractvalue { ptr, i32 } %20, 0
  %22 = extractvalue { ptr, i32 } %20, 1
  %23 = getelementptr inbounds { ptr, i32 }, ptr %3, i32 0, i32 0
  store ptr %21, ptr %23, align 8
  %24 = getelementptr inbounds { ptr, i32 }, ptr %3, i32 0, i32 1
  store i32 %22, ptr %24, align 8
  br label %bb4

unreachable:                                      ; preds = %bb1
  unreachable

bb2:                                              ; No predecessors!
  unreachable, !dbg !450
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h53093062fbc3a4caE"() unnamed_addr #2 !dbg !457 {
start:
  %_1.dbg.spill = alloca {}, align 1
  %self.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !462, metadata !DIExpression()), !dbg !464
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !463, metadata !DIExpression()), !dbg !464
  ret i8 0, !dbg !465
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN5alloc5alloc7dealloc17ha094e84fa281a91fE(ptr %ptr, i64 %layout.0, i64 %layout.1) unnamed_addr #2 !dbg !466 {
start:
  %self.dbg.spill = alloca i64, align 8
  %self.ref0.dbg.spill1 = alloca ptr, align 8
  %self.ref0.dbg.spill = alloca ptr, align 8
  %layout.dbg.spill = alloca { i64, i64 }, align 8
  %ptr.dbg.spill = alloca ptr, align 8
  %_6 = alloca i64, align 8
  store ptr %ptr, ptr %ptr.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !473, metadata !DIExpression()), !dbg !475
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0
  store i64 %layout.0, ptr %0, align 8
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1
  store i64 %layout.1, ptr %1, align 8
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !474, metadata !DIExpression()), !dbg !476
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !477, metadata !DIExpression()), !dbg !485
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill1, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill1, metadata !487, metadata !DIExpression()), !dbg !491
  store i64 %layout.0, ptr %self.dbg.spill, align 8, !dbg !493
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !494, metadata !DIExpression()), !dbg !497
  store i64 %layout.0, ptr %_6, align 8, !dbg !499
  %_7 = load i64, ptr %_6, align 8, !dbg !499, !range !413, !noundef !23
  %_8 = icmp uge i64 %_7, 1, !dbg !499
  %_9 = icmp ule i64 %_7, -9223372036854775808, !dbg !499
  %_10 = and i1 %_8, %_9, !dbg !499
  call void @llvm.assume(i1 %_10), !dbg !499
  call void @__rust_dealloc(ptr %ptr, i64 %layout.1, i64 %_7) #9, !dbg !500
  ret void, !dbg !501
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN40b08b_c_malloc_then_rust_dealloc_mismatch4main17h84a0b570cafcf7f8E() unnamed_addr #1 !dbg !502 {
start:
  %layout.dbg.spill = alloca { i64, i64 }, align 8, !dbg !510
  %p.dbg.spill = alloca ptr, align 8, !dbg !510
  %_2 = call ptr @malloc(i64 32), !dbg !510
  store ptr %_2, ptr %p.dbg.spill, align 8, !dbg !510
  call void @llvm.dbg.declare(metadata ptr %p.dbg.spill, metadata !506, metadata !DIExpression()), !dbg !511
  %_3 = call zeroext i1 @"_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17he611c3f02e22058dE"(ptr %_2), !dbg !512
  br i1 %_3, label %bb6, label %bb3, !dbg !512

bb3:                                              ; preds = %start
  %0 = call { i64, i64 } @_ZN4core5alloc6layout6Layout15from_size_align17h761e76e869c51d3bE(i64 32, i64 8), !dbg !513
  %_5.0 = extractvalue { i64, i64 } %0, 0, !dbg !513
  %_5.1 = extractvalue { i64, i64 } %0, 1, !dbg !513
  %1 = call { i64, i64 } @"_ZN4core6result19Result$LT$T$C$E$GT$6unwrap17h59f9c7ea499ad7f0E"(i64 %_5.0, i64 %_5.1, ptr align 8 @alloc_1a988eb911b990f16496bf6b12d60874), !dbg !513
  %layout.0 = extractvalue { i64, i64 } %1, 0, !dbg !513
  %layout.1 = extractvalue { i64, i64 } %1, 1, !dbg !513
  %2 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0, !dbg !513
  store i64 %layout.0, ptr %2, align 8, !dbg !513
  %3 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1, !dbg !513
  store i64 %layout.1, ptr %3, align 8, !dbg !513
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !508, metadata !DIExpression()), !dbg !514
  call void @_ZN5alloc5alloc7dealloc17ha094e84fa281a91fE(ptr %_2, i64 %layout.0, i64 %layout.1), !dbg !515
  br label %bb6, !dbg !515

bb6:                                              ; preds = %bb3, %start
  ret void, !dbg !516
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #3

; Function Attrs: nonlazybind uwtable
declare i64 @_ZN3std2rt19lang_start_internal17h7a7eedd630d50e0eE(ptr align 1, ptr align 8, i64, ptr, i8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.ctpop.i64(i64) #3

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite)
declare void @llvm.assume(i1 noundef) #4

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN69_$LT$core..alloc..layout..LayoutError$u20$as$u20$core..fmt..Debug$GT$3fmt17h3d42fead4503bdf1E"(ptr align 1, ptr align 8) unnamed_addr #1

; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_ZN4core6result13unwrap_failed17h33339fab97dc5db7E(ptr align 1, i64, ptr align 1, ptr align 8, ptr align 8) unnamed_addr #5

; Function Attrs: nounwind nonlazybind allockind("free") uwtable
declare void @__rust_dealloc(ptr allocptr, i64, i64) unnamed_addr #6

; Function Attrs: nonlazybind uwtable
declare ptr @malloc(i64) unnamed_addr #1

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #7 {
top:
  %2 = load volatile i8, ptr @__rustc_debug_gdb_scripts_section__, align 1
  %3 = sext i32 %0 to i64
  %4 = call i64 @_ZN3std2rt10lang_start17h6ae6b1a574bdc5d2E(ptr @_ZN40b08b_c_malloc_then_rust_dealloc_mismatch4main17h84a0b570cafcf7f8E, i64 %3, ptr %1, i8 0)
  %5 = trunc i64 %4 to i32
  ret i32 %5
}

attributes #0 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite) }
attributes #5 = { cold noinline noreturn nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #6 = { nounwind nonlazybind allockind("free") uwtable "alloc-family"="__rust_alloc" "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #7 = { nonlazybind "target-cpu"="x86-64" }
attributes #8 = { noreturn }
attributes #9 = { nounwind }

!llvm.module.flags = !{!36, !37, !38, !39, !40}
!llvm.ident = !{!41}
!llvm.dbg.cu = !{!42}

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
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(name: "<core::alloc::layout::LayoutError as core::fmt::Debug>::{vtable}", scope: null, file: !2, type: !26, isLocal: true, isDefinition: true)
!26 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "<core::alloc::layout::LayoutError as core::fmt::Debug>::{vtable_type}", file: !2, size: 256, align: 64, flags: DIFlagArtificial, elements: !27, vtableHolder: !32, templateParams: !23, identifier: "64023ae5311699947524c49cce21907a")
!27 = !{!28, !29, !30, !31}
!28 = !DIDerivedType(tag: DW_TAG_member, name: "drop_in_place", scope: !26, file: !2, baseType: !6, size: 64, align: 64)
!29 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !26, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!30 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !26, file: !2, baseType: !9, size: 64, align: 64, offset: 128)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "__method3", scope: !26, file: !2, baseType: !6, size: 64, align: 64, offset: 192)
!32 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "LayoutError", scope: !33, file: !2, align: 8, elements: !23, identifier: "6229fe9a6e5a83ffc298cb404e7346bd")
!33 = !DINamespace(name: "layout", scope: !34)
!34 = !DINamespace(name: "alloc", scope: !35)
!35 = !DINamespace(name: "core", scope: null)
!36 = !{i32 8, !"PIC Level", i32 2}
!37 = !{i32 7, !"PIE Level", i32 2}
!38 = !{i32 2, !"RtLibUseGOT", i32 1}
!39 = !{i32 2, !"Dwarf Version", i32 4}
!40 = !{i32 2, !"Debug Info Version", i32 3}
!41 = !{!"rustc version 1.73.0-nightly (0d95f9132 2023-07-26)"}
!42 = distinct !DICompileUnit(language: DW_LANG_Rust, file: !43, producer: "clang LLVM (rustc version 1.73.0-nightly (0d95f9132 2023-07-26))", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !44, globals: !114, splitDebugInlining: false)
!43 = !DIFile(filename: "src/main.rs/@/15npr0ymbmngdh8m", directory: "/tmp/project")
!44 = !{!45}
!45 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "AlignmentEnum64", scope: !46, file: !2, baseType: !48, size: 64, align: 64, flags: DIFlagEnumClass, elements: !49)
!46 = !DINamespace(name: "alignment", scope: !47)
!47 = !DINamespace(name: "ptr", scope: !35)
!48 = !DIBasicType(name: "u64", size: 64, encoding: DW_ATE_unsigned)
!49 = !{!50, !51, !52, !53, !54, !55, !56, !57, !58, !59, !60, !61, !62, !63, !64, !65, !66, !67, !68, !69, !70, !71, !72, !73, !74, !75, !76, !77, !78, !79, !80, !81, !82, !83, !84, !85, !86, !87, !88, !89, !90, !91, !92, !93, !94, !95, !96, !97, !98, !99, !100, !101, !102, !103, !104, !105, !106, !107, !108, !109, !110, !111, !112, !113}
!50 = !DIEnumerator(name: "_Align1Shl0", value: 1, isUnsigned: true)
!51 = !DIEnumerator(name: "_Align1Shl1", value: 2, isUnsigned: true)
!52 = !DIEnumerator(name: "_Align1Shl2", value: 4, isUnsigned: true)
!53 = !DIEnumerator(name: "_Align1Shl3", value: 8, isUnsigned: true)
!54 = !DIEnumerator(name: "_Align1Shl4", value: 16, isUnsigned: true)
!55 = !DIEnumerator(name: "_Align1Shl5", value: 32, isUnsigned: true)
!56 = !DIEnumerator(name: "_Align1Shl6", value: 64, isUnsigned: true)
!57 = !DIEnumerator(name: "_Align1Shl7", value: 128, isUnsigned: true)
!58 = !DIEnumerator(name: "_Align1Shl8", value: 256, isUnsigned: true)
!59 = !DIEnumerator(name: "_Align1Shl9", value: 512, isUnsigned: true)
!60 = !DIEnumerator(name: "_Align1Shl10", value: 1024, isUnsigned: true)
!61 = !DIEnumerator(name: "_Align1Shl11", value: 2048, isUnsigned: true)
!62 = !DIEnumerator(name: "_Align1Shl12", value: 4096, isUnsigned: true)
!63 = !DIEnumerator(name: "_Align1Shl13", value: 8192, isUnsigned: true)
!64 = !DIEnumerator(name: "_Align1Shl14", value: 16384, isUnsigned: true)
!65 = !DIEnumerator(name: "_Align1Shl15", value: 32768, isUnsigned: true)
!66 = !DIEnumerator(name: "_Align1Shl16", value: 65536, isUnsigned: true)
!67 = !DIEnumerator(name: "_Align1Shl17", value: 131072, isUnsigned: true)
!68 = !DIEnumerator(name: "_Align1Shl18", value: 262144, isUnsigned: true)
!69 = !DIEnumerator(name: "_Align1Shl19", value: 524288, isUnsigned: true)
!70 = !DIEnumerator(name: "_Align1Shl20", value: 1048576, isUnsigned: true)
!71 = !DIEnumerator(name: "_Align1Shl21", value: 2097152, isUnsigned: true)
!72 = !DIEnumerator(name: "_Align1Shl22", value: 4194304, isUnsigned: true)
!73 = !DIEnumerator(name: "_Align1Shl23", value: 8388608, isUnsigned: true)
!74 = !DIEnumerator(name: "_Align1Shl24", value: 16777216, isUnsigned: true)
!75 = !DIEnumerator(name: "_Align1Shl25", value: 33554432, isUnsigned: true)
!76 = !DIEnumerator(name: "_Align1Shl26", value: 67108864, isUnsigned: true)
!77 = !DIEnumerator(name: "_Align1Shl27", value: 134217728, isUnsigned: true)
!78 = !DIEnumerator(name: "_Align1Shl28", value: 268435456, isUnsigned: true)
!79 = !DIEnumerator(name: "_Align1Shl29", value: 536870912, isUnsigned: true)
!80 = !DIEnumerator(name: "_Align1Shl30", value: 1073741824, isUnsigned: true)
!81 = !DIEnumerator(name: "_Align1Shl31", value: 2147483648, isUnsigned: true)
!82 = !DIEnumerator(name: "_Align1Shl32", value: 4294967296, isUnsigned: true)
!83 = !DIEnumerator(name: "_Align1Shl33", value: 8589934592, isUnsigned: true)
!84 = !DIEnumerator(name: "_Align1Shl34", value: 17179869184, isUnsigned: true)
!85 = !DIEnumerator(name: "_Align1Shl35", value: 34359738368, isUnsigned: true)
!86 = !DIEnumerator(name: "_Align1Shl36", value: 68719476736, isUnsigned: true)
!87 = !DIEnumerator(name: "_Align1Shl37", value: 137438953472, isUnsigned: true)
!88 = !DIEnumerator(name: "_Align1Shl38", value: 274877906944, isUnsigned: true)
!89 = !DIEnumerator(name: "_Align1Shl39", value: 549755813888, isUnsigned: true)
!90 = !DIEnumerator(name: "_Align1Shl40", value: 1099511627776, isUnsigned: true)
!91 = !DIEnumerator(name: "_Align1Shl41", value: 2199023255552, isUnsigned: true)
!92 = !DIEnumerator(name: "_Align1Shl42", value: 4398046511104, isUnsigned: true)
!93 = !DIEnumerator(name: "_Align1Shl43", value: 8796093022208, isUnsigned: true)
!94 = !DIEnumerator(name: "_Align1Shl44", value: 17592186044416, isUnsigned: true)
!95 = !DIEnumerator(name: "_Align1Shl45", value: 35184372088832, isUnsigned: true)
!96 = !DIEnumerator(name: "_Align1Shl46", value: 70368744177664, isUnsigned: true)
!97 = !DIEnumerator(name: "_Align1Shl47", value: 140737488355328, isUnsigned: true)
!98 = !DIEnumerator(name: "_Align1Shl48", value: 281474976710656, isUnsigned: true)
!99 = !DIEnumerator(name: "_Align1Shl49", value: 562949953421312, isUnsigned: true)
!100 = !DIEnumerator(name: "_Align1Shl50", value: 1125899906842624, isUnsigned: true)
!101 = !DIEnumerator(name: "_Align1Shl51", value: 2251799813685248, isUnsigned: true)
!102 = !DIEnumerator(name: "_Align1Shl52", value: 4503599627370496, isUnsigned: true)
!103 = !DIEnumerator(name: "_Align1Shl53", value: 9007199254740992, isUnsigned: true)
!104 = !DIEnumerator(name: "_Align1Shl54", value: 18014398509481984, isUnsigned: true)
!105 = !DIEnumerator(name: "_Align1Shl55", value: 36028797018963968, isUnsigned: true)
!106 = !DIEnumerator(name: "_Align1Shl56", value: 72057594037927936, isUnsigned: true)
!107 = !DIEnumerator(name: "_Align1Shl57", value: 144115188075855872, isUnsigned: true)
!108 = !DIEnumerator(name: "_Align1Shl58", value: 288230376151711744, isUnsigned: true)
!109 = !DIEnumerator(name: "_Align1Shl59", value: 576460752303423488, isUnsigned: true)
!110 = !DIEnumerator(name: "_Align1Shl60", value: 1152921504606846976, isUnsigned: true)
!111 = !DIEnumerator(name: "_Align1Shl61", value: 2305843009213693952, isUnsigned: true)
!112 = !DIEnumerator(name: "_Align1Shl62", value: 4611686018427387904, isUnsigned: true)
!113 = !DIEnumerator(name: "_Align1Shl63", value: 9223372036854775808, isUnsigned: true)
!114 = !{!0, !24}
!115 = distinct !DISubprogram(name: "__rust_begin_short_backtrace<fn(), ()>", linkageName: "_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17hf4d0efe2582db746E", scope: !117, file: !116, line: 131, type: !119, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !42, templateParams: !125, retainedNodes: !121)
!116 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys_common/backtrace.rs", directory: "", checksumkind: CSK_MD5, checksum: "0553836ccb1e2c5bcd0b50f9a33399f2")
!117 = !DINamespace(name: "backtrace", scope: !118)
!118 = !DINamespace(name: "sys_common", scope: !17)
!119 = !DISubroutineType(types: !120)
!120 = !{null, !20}
!121 = !{!122, !123}
!122 = !DILocalVariable(name: "f", arg: 1, scope: !115, file: !116, line: 131, type: !20)
!123 = !DILocalVariable(name: "result", scope: !124, file: !116, line: 135, type: !7, align: 1)
!124 = distinct !DILexicalBlock(scope: !115, file: !116, line: 135, column: 5)
!125 = !{!126, !127}
!126 = !DITemplateTypeParameter(name: "F", type: !20)
!127 = !DITemplateTypeParameter(name: "T", type: !7)
!128 = !DILocalVariable(name: "dummy", scope: !129, file: !130, line: 292, type: !7, align: 1)
!129 = distinct !DISubprogram(name: "black_box<()>", linkageName: "_ZN4core4hint9black_box17h367f176df77cdf5fE", scope: !131, file: !130, line: 292, type: !132, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !42, templateParams: !135, retainedNodes: !134)
!130 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/hint.rs", directory: "", checksumkind: CSK_MD5, checksum: "abfb30215b829e2044a72c49db9551bc")
!131 = !DINamespace(name: "hint", scope: !35)
!132 = !DISubroutineType(types: !133)
!133 = !{null, !7}
!134 = !{!128}
!135 = !{!127}
!136 = !DILocation(line: 292, column: 27, scope: !129, inlinedAt: !137)
!137 = !DILocation(line: 138, column: 5, scope: !124)
!138 = !DILocation(line: 131, column: 43, scope: !115)
!139 = !DILocation(line: 135, column: 9, scope: !124)
!140 = !DILocation(line: 135, column: 18, scope: !115)
!141 = !DILocation(line: 293, column: 5, scope: !129, inlinedAt: !137)
!142 = !{i32 2061231}
!143 = !DILocation(line: 141, column: 2, scope: !115)
!144 = distinct !DISubprogram(name: "lang_start<()>", linkageName: "_ZN3std2rt10lang_start17h6ae6b1a574bdc5d2E", scope: !16, file: !145, line: 159, type: !146, scopeLine: 159, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !42, templateParams: !135, retainedNodes: !152)
!145 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/rt.rs", directory: "", checksumkind: CSK_MD5, checksum: "cc84fb732e98226bd431c2a38372d049")
!146 = !DISubroutineType(types: !147)
!147 = !{!148, !20, !148, !149, !151}
!148 = !DIBasicType(name: "isize", size: 64, encoding: DW_ATE_signed)
!149 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const *const u8", baseType: !150, size: 64, align: 64, dwarfAddressSpace: 0)
!150 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const u8", baseType: !151, size: 64, align: 64, dwarfAddressSpace: 0)
!151 = !DIBasicType(name: "u8", size: 8, encoding: DW_ATE_unsigned)
!152 = !{!153, !154, !155, !156, !157}
!153 = !DILocalVariable(name: "main", arg: 1, scope: !144, file: !145, line: 160, type: !20)
!154 = !DILocalVariable(name: "argc", arg: 2, scope: !144, file: !145, line: 161, type: !148)
!155 = !DILocalVariable(name: "argv", arg: 3, scope: !144, file: !145, line: 162, type: !149)
!156 = !DILocalVariable(name: "sigpipe", arg: 4, scope: !144, file: !145, line: 163, type: !151)
!157 = !DILocalVariable(name: "v", scope: !158, file: !145, line: 165, type: !148, align: 8)
!158 = distinct !DILexicalBlock(scope: !144, file: !145, line: 165, column: 5)
!159 = !DILocation(line: 160, column: 5, scope: !144)
!160 = !DILocation(line: 161, column: 5, scope: !144)
!161 = !DILocation(line: 162, column: 5, scope: !144)
!162 = !DILocation(line: 163, column: 5, scope: !144)
!163 = !DILocation(line: 166, column: 10, scope: !144)
!164 = !DILocation(line: 165, column: 17, scope: !144)
!165 = !DILocation(line: 165, column: 12, scope: !144)
!166 = !DILocation(line: 165, column: 12, scope: !158)
!167 = !DILocation(line: 172, column: 2, scope: !144)
!168 = distinct !DISubprogram(name: "{closure#0}<()>", linkageName: "_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hc3e9287eb0c512d6E", scope: !15, file: !145, line: 166, type: !169, scopeLine: 166, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !42, templateParams: !135, retainedNodes: !173)
!169 = !DISubroutineType(types: !170)
!170 = !{!171, !172}
!171 = !DIBasicType(name: "i32", size: 32, encoding: DW_ATE_signed)
!172 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::rt::lang_start::{closure_env#0}<()>", baseType: !14, size: 64, align: 64, dwarfAddressSpace: 0)
!173 = !{!174}
!174 = !DILocalVariable(name: "main", scope: !168, file: !145, line: 160, type: !20, align: 8)
!175 = !DILocation(line: 160, column: 5, scope: !168)
!176 = !DILocation(line: 166, column: 77, scope: !168)
!177 = !DILocation(line: 166, column: 18, scope: !168)
!178 = !DILocalVariable(name: "self", arg: 1, scope: !179, file: !180, line: 1888, type: !181)
!179 = distinct !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217h60c12e5131df65adE", scope: !181, file: !180, line: 1888, type: !192, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !42, templateParams: !23, declaration: !194, retainedNodes: !195)
!180 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/process.rs", directory: "", checksumkind: CSK_MD5, checksum: "a3ab41e1c7072c6722e8fac9d4b59562")
!181 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ExitCode", scope: !182, file: !2, size: 8, align: 8, elements: !183, templateParams: !23, identifier: "8536e64df2e8277ae58e7b5ed6b0a094")
!182 = !DINamespace(name: "process", scope: !17)
!183 = !{!184}
!184 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !181, file: !2, baseType: !185, size: 8, align: 8)
!185 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ExitCode", scope: !186, file: !2, size: 8, align: 8, elements: !190, templateParams: !23, identifier: "66c6440b7a4854b9e0d43b251526d08f")
!186 = !DINamespace(name: "process_common", scope: !187)
!187 = !DINamespace(name: "process", scope: !188)
!188 = !DINamespace(name: "unix", scope: !189)
!189 = !DINamespace(name: "sys", scope: !17)
!190 = !{!191}
!191 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !185, file: !2, baseType: !151, size: 8, align: 8)
!192 = !DISubroutineType(types: !193)
!193 = !{!171, !181}
!194 = !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217h60c12e5131df65adE", scope: !181, file: !180, line: 1888, type: !192, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!195 = !{!178}
!196 = !DILocation(line: 1888, column: 19, scope: !179, inlinedAt: !197)
!197 = !DILocation(line: 166, column: 92, scope: !168)
!198 = !DILocalVariable(name: "self", scope: !199, file: !200, line: 593, type: !206, align: 8)
!199 = distinct !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217h5436f83a0b36efeaE", scope: !185, file: !200, line: 593, type: !201, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !42, templateParams: !23, declaration: !204, retainedNodes: !205)
!200 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys/unix/process/process_common.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc99ea2d03ef7296b61bb7763bd7a561")
!201 = !DISubroutineType(types: !202)
!202 = !{!171, !203}
!203 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::sys::unix::process::process_common::ExitCode", baseType: !185, size: 64, align: 64, dwarfAddressSpace: 0)
!204 = !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217h5436f83a0b36efeaE", scope: !185, file: !200, line: 593, type: !201, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!205 = !{!198}
!206 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::sys::unix::process::process_common::ExitCode", baseType: !185, size: 64, align: 64, dwarfAddressSpace: 0)
!207 = !DILocation(line: 593, column: 19, scope: !199, inlinedAt: !208)
!208 = !DILocation(line: 1889, column: 16, scope: !179, inlinedAt: !197)
!209 = !DILocation(line: 594, column: 9, scope: !199, inlinedAt: !208)
!210 = !DILocation(line: 166, column: 100, scope: !168)
!211 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h050be1259fc9998dE", scope: !213, file: !212, line: 250, type: !216, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !42, templateParams: !222, retainedNodes: !219)
!212 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ops/function.rs", directory: "", checksumkind: CSK_MD5, checksum: "cfb73adf0f4bb6df3856d6eaf613e707")
!213 = !DINamespace(name: "FnOnce", scope: !214)
!214 = !DINamespace(name: "function", scope: !215)
!215 = !DINamespace(name: "ops", scope: !35)
!216 = !DISubroutineType(types: !217)
!217 = !{!171, !218}
!218 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::rt::lang_start::{closure_env#0}<()>", baseType: !14, size: 64, align: 64, dwarfAddressSpace: 0)
!219 = !{!220, !221}
!220 = !DILocalVariable(arg: 1, scope: !211, file: !212, line: 250, type: !218)
!221 = !DILocalVariable(arg: 2, scope: !211, file: !212, line: 250, type: !7)
!222 = !{!223, !224}
!223 = !DITemplateTypeParameter(name: "Self", type: !14)
!224 = !DITemplateTypeParameter(name: "Args", type: !7)
!225 = !DILocation(line: 250, column: 5, scope: !211)
!226 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17h0c6419061837932eE", scope: !213, file: !212, line: 250, type: !227, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !42, templateParams: !222, retainedNodes: !229)
!227 = !DISubroutineType(types: !228)
!228 = !{!171, !14}
!229 = !{!230, !231}
!230 = !DILocalVariable(arg: 1, scope: !226, file: !212, line: 250, type: !14)
!231 = !DILocalVariable(arg: 2, scope: !226, file: !212, line: 250, type: !7)
!232 = !DILocation(line: 250, column: 5, scope: !226)
!233 = distinct !DISubprogram(name: "call_once<fn(), ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17h5f701835ab21d071E", scope: !213, file: !212, line: 250, type: !119, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !42, templateParams: !237, retainedNodes: !234)
!234 = !{!235, !236}
!235 = !DILocalVariable(arg: 1, scope: !233, file: !212, line: 250, type: !20)
!236 = !DILocalVariable(arg: 2, scope: !233, file: !212, line: 250, type: !7)
!237 = !{!238, !224}
!238 = !DITemplateTypeParameter(name: "Self", type: !20)
!239 = !DILocation(line: 250, column: 5, scope: !233)
!240 = distinct !DISubprogram(name: "drop_in_place<core::alloc::layout::LayoutError>", linkageName: "_ZN4core3ptr53drop_in_place$LT$core..alloc..layout..LayoutError$GT$17h3e2e15e05ecd1859E", scope: !47, file: !241, line: 497, type: !242, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !42, templateParams: !247, retainedNodes: !245)
!241 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "dfdd5a2e45dc68ca91fd8b633881a6d6")
!242 = !DISubroutineType(types: !243)
!243 = !{null, !244}
!244 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::alloc::layout::LayoutError", baseType: !32, size: 64, align: 64, dwarfAddressSpace: 0)
!245 = !{!246}
!246 = !DILocalVariable(arg: 1, scope: !240, file: !241, line: 497, type: !244)
!247 = !{!248}
!248 = !DITemplateTypeParameter(name: "T", type: !32)
!249 = !DILocation(line: 497, column: 1, scope: !240)
!250 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17he611c3f02e22058dE", scope: !252, file: !251, line: 34, type: !254, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !42, templateParams: !260, retainedNodes: !258)
!251 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mut_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "eda7c59918c57fd8d0dc6c8dafe7fdbe")
!252 = !DINamespace(name: "{impl#0}", scope: !253)
!253 = !DINamespace(name: "mut_ptr", scope: !47)
!254 = !DISubroutineType(types: !255)
!255 = !{!256, !257}
!256 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!257 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut u8", baseType: !151, size: 64, align: 64, dwarfAddressSpace: 0)
!258 = !{!259}
!259 = !DILocalVariable(name: "self", arg: 1, scope: !250, file: !251, line: 34, type: !257)
!260 = !{!261}
!261 = !DITemplateTypeParameter(name: "T", type: !151)
!262 = !DILocation(line: 34, column: 26, scope: !250)
!263 = !DILocation(line: 51, column: 37, scope: !250)
!264 = !DILocalVariable(name: "ptr", arg: 1, scope: !265, file: !251, line: 36, type: !257)
!265 = distinct !DISubprogram(name: "runtime_impl", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null12runtime_impl17ha4fcb6e91b260a36E", scope: !266, file: !251, line: 36, type: !254, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !42, templateParams: !23, retainedNodes: !267)
!266 = !DINamespace(name: "is_null", scope: !252)
!267 = !{!264}
!268 = !DILocation(line: 36, column: 25, scope: !265, inlinedAt: !269)
!269 = !DILocation(line: 51, column: 18, scope: !250)
!270 = !DILocalVariable(name: "self", arg: 1, scope: !271, file: !251, line: 210, type: !257)
!271 = distinct !DISubprogram(name: "addr<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4addr17hf37326515fbb0988E", scope: !252, file: !251, line: 210, type: !272, scopeLine: 210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !42, templateParams: !260, retainedNodes: !274)
!272 = !DISubroutineType(types: !273)
!273 = !{!9, !257}
!274 = !{!270}
!275 = !DILocation(line: 210, column: 17, scope: !271, inlinedAt: !276)
!276 = !DILocation(line: 37, column: 17, scope: !265, inlinedAt: !269)
!277 = !DILocalVariable(name: "self", arg: 1, scope: !278, file: !251, line: 58, type: !257)
!278 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h14b905b009f18358E", scope: !252, file: !251, line: 58, type: !279, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !42, templateParams: !283, retainedNodes: !282)
!279 = !DISubroutineType(types: !280)
!280 = !{!281, !257}
!281 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut ()", baseType: !7, size: 64, align: 64, dwarfAddressSpace: 0)
!282 = !{!277}
!283 = !{!261, !284}
!284 = !DITemplateTypeParameter(name: "U", type: !7)
!285 = !DILocation(line: 58, column: 26, scope: !278, inlinedAt: !286)
!286 = !DILocation(line: 214, column: 38, scope: !271, inlinedAt: !276)
!287 = !DILocation(line: 214, column: 18, scope: !271, inlinedAt: !276)
!288 = !DILocation(line: 37, column: 13, scope: !265, inlinedAt: !269)
!289 = !DILocation(line: 52, column: 6, scope: !250)
!290 = distinct !DISubprogram(name: "drop_in_place<std::rt::lang_start::{closure_env#0}<()>>", linkageName: "_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h103f8fae4715574bE", scope: !47, file: !241, line: 497, type: !291, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !42, templateParams: !295, retainedNodes: !293)
!291 = !DISubroutineType(types: !292)
!292 = !{null, !218}
!293 = !{!294}
!294 = !DILocalVariable(arg: 1, scope: !290, file: !241, line: 497, type: !218)
!295 = !{!296}
!296 = !DITemplateTypeParameter(name: "T", type: !14)
!297 = !DILocation(line: 497, column: 1, scope: !290)
!298 = distinct !DISubprogram(name: "from_size_align", linkageName: "_ZN4core5alloc6layout6Layout15from_size_align17h761e76e869c51d3bE", scope: !300, file: !299, line: 68, type: !307, scopeLine: 68, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !42, templateParams: !23, declaration: !326, retainedNodes: !327)
!299 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/alloc/layout.rs", directory: "", checksumkind: CSK_MD5, checksum: "d613bdab018a93b8c272cd9c9695c075")
!300 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Layout", scope: !33, file: !2, size: 128, align: 64, elements: !301, templateParams: !23, identifier: "e572e2d8e4a66b3b4c62801a14a42022")
!301 = !{!302, !303}
!302 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !300, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!303 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !300, file: !2, baseType: !304, size: 64, align: 64)
!304 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Alignment", scope: !46, file: !2, size: 64, align: 64, elements: !305, templateParams: !23, identifier: "53e7465057f5059f4d4815ecaef0aed4")
!305 = !{!306}
!306 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !304, file: !2, baseType: !45, size: 64, align: 64)
!307 = !DISubroutineType(types: !308)
!308 = !{!309, !9, !9}
!309 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::alloc::layout::Layout, core::alloc::layout::LayoutError>", scope: !310, file: !2, size: 128, align: 64, elements: !311, templateParams: !23, identifier: "b3cbf4306a49439ad6f91bba204a58af")
!310 = !DINamespace(name: "result", scope: !35)
!311 = !{!312}
!312 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !309, file: !2, size: 128, align: 64, elements: !313, templateParams: !23, identifier: "a40bcfb4ab5fc9371f0a5357025af3d5", discriminator: !325)
!313 = !{!314, !321}
!314 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !312, file: !2, baseType: !315, size: 128, align: 64)
!315 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !309, file: !2, size: 128, align: 64, elements: !316, templateParams: !318, identifier: "b3aab0220ae359441c38335bc4c0538")
!316 = !{!317}
!317 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !315, file: !2, baseType: !300, size: 128, align: 64)
!318 = !{!319, !320}
!319 = !DITemplateTypeParameter(name: "T", type: !300)
!320 = !DITemplateTypeParameter(name: "E", type: !32)
!321 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !312, file: !2, baseType: !322, size: 128, align: 64, extraData: i128 0)
!322 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !309, file: !2, size: 128, align: 64, elements: !323, templateParams: !318, identifier: "c0555c2b29c2bf27f8149df713097e0a")
!323 = !{!324}
!324 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !322, file: !2, baseType: !32, align: 8)
!325 = !DIDerivedType(tag: DW_TAG_member, scope: !309, file: !2, baseType: !48, size: 64, align: 64, flags: DIFlagArtificial)
!326 = !DISubprogram(name: "from_size_align", linkageName: "_ZN4core5alloc6layout6Layout15from_size_align17h761e76e869c51d3bE", scope: !300, file: !299, line: 68, type: !307, scopeLine: 68, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!327 = !{!328, !329}
!328 = !DILocalVariable(name: "size", arg: 1, scope: !298, file: !299, line: 68, type: !9)
!329 = !DILocalVariable(name: "align", arg: 2, scope: !298, file: !299, line: 68, type: !9)
!330 = !DILocation(line: 68, column: 34, scope: !298)
!331 = !DILocalVariable(name: "size", arg: 1, scope: !332, file: !299, line: 98, type: !9)
!332 = distinct !DISubprogram(name: "from_size_alignment", linkageName: "_ZN4core5alloc6layout6Layout19from_size_alignment17h224e5f7859f1ed41E", scope: !300, file: !299, line: 98, type: !333, scopeLine: 98, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !42, templateParams: !23, declaration: !335, retainedNodes: !336)
!333 = !DISubroutineType(types: !334)
!334 = !{!309, !9, !304}
!335 = !DISubprogram(name: "from_size_alignment", linkageName: "_ZN4core5alloc6layout6Layout19from_size_alignment17h224e5f7859f1ed41E", scope: !300, file: !299, line: 98, type: !333, scopeLine: 98, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!336 = !{!331, !337}
!337 = !DILocalVariable(name: "align", arg: 2, scope: !332, file: !299, line: 98, type: !304)
!338 = !DILocation(line: 98, column: 34, scope: !332, inlinedAt: !339)
!339 = !DILocation(line: 74, column: 9, scope: !298)
!340 = !DILocation(line: 68, column: 47, scope: !298)
!341 = !DILocalVariable(name: "self", arg: 1, scope: !342, file: !343, line: 1267, type: !9)
!342 = !DILexicalBlockFile(scope: !344, file: !343, discriminator: 0)
!343 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "485b7f1260dde1d93a4b675baf0b06e5")
!344 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !346, file: !345, line: 2169, type: !348, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !42, templateParams: !23, retainedNodes: !350)
!345 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/uint_macros.rs", directory: "", checksumkind: CSK_MD5, checksum: "9f9a8c2611080e433b531f707b01187e")
!346 = !DINamespace(name: "{impl#11}", scope: !347)
!347 = !DINamespace(name: "num", scope: !35)
!348 = !DISubroutineType(types: !349)
!349 = !{!256, !9}
!350 = !{!341}
!351 = !DILocation(line: 1267, column: 5, scope: !342, inlinedAt: !352)
!352 = !DILocation(line: 69, column: 19, scope: !298)
!353 = !DILocalVariable(name: "self", arg: 1, scope: !354, file: !343, line: 1267, type: !9)
!354 = !DILexicalBlockFile(scope: !355, file: !343, discriminator: 0)
!355 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !346, file: !345, line: 106, type: !356, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !42, templateParams: !23, retainedNodes: !359)
!356 = !DISubroutineType(types: !357)
!357 = !{!358, !9}
!358 = !DIBasicType(name: "u32", size: 32, encoding: DW_ATE_unsigned)
!359 = !{!353}
!360 = !DILocation(line: 1267, column: 5, scope: !354, inlinedAt: !361)
!361 = !DILocation(line: 2170, column: 18, scope: !344, inlinedAt: !352)
!362 = !DILocalVariable(name: "align", arg: 1, scope: !363, file: !364, line: 77, type: !9)
!363 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h1a445bb5ba0024d3E", scope: !304, file: !364, line: 77, type: !365, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !42, templateParams: !23, declaration: !367, retainedNodes: !368)
!364 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/alignment.rs", directory: "", checksumkind: CSK_MD5, checksum: "09998dabf99f2d06bc79b524351f25b6")
!365 = !DISubroutineType(types: !366)
!366 = !{!304, !9}
!367 = !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h1a445bb5ba0024d3E", scope: !304, file: !364, line: 77, type: !365, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!368 = !{!362}
!369 = !DILocation(line: 77, column: 39, scope: !363, inlinedAt: !370)
!370 = !DILocation(line: 74, column: 52, scope: !298)
!371 = !DILocalVariable(name: "align", arg: 1, scope: !372, file: !364, line: 80, type: !9)
!372 = !DILexicalBlockFile(scope: !373, file: !364, discriminator: 0)
!373 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !375, file: !374, line: 2507, type: !377, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !42, templateParams: !23, retainedNodes: !379)
!374 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/intrinsics.rs", directory: "", checksumkind: CSK_MD5, checksum: "7539ce1ad5cc4da50c7ebea7f944cff0")
!375 = !DINamespace(name: "new_unchecked", scope: !376)
!376 = !DINamespace(name: "{impl#0}", scope: !46)
!377 = !DISubroutineType(types: !378)
!378 = !{null, !9}
!379 = !{!371}
!380 = !DILocation(line: 80, column: 13, scope: !372, inlinedAt: !381)
!381 = !DILocation(line: 2519, column: 13, scope: !382, inlinedAt: !370)
!382 = !DILexicalBlockFile(scope: !363, file: !374, discriminator: 0)
!383 = !DILocalVariable(name: "self", arg: 1, scope: !384, file: !343, line: 1267, type: !9)
!384 = !DILexicalBlockFile(scope: !385, file: !343, discriminator: 0)
!385 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !346, file: !345, line: 2169, type: !348, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !42, templateParams: !23, retainedNodes: !386)
!386 = !{!383}
!387 = !DILocation(line: 1267, column: 5, scope: !384, inlinedAt: !388)
!388 = !DILocation(line: 82, column: 41, scope: !372, inlinedAt: !381)
!389 = !DILocalVariable(name: "self", arg: 1, scope: !390, file: !343, line: 1267, type: !9)
!390 = !DILexicalBlockFile(scope: !391, file: !343, discriminator: 0)
!391 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !346, file: !345, line: 106, type: !356, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !42, templateParams: !23, retainedNodes: !392)
!392 = !{!389}
!393 = !DILocation(line: 1267, column: 5, scope: !390, inlinedAt: !394)
!394 = !DILocation(line: 2170, column: 18, scope: !385, inlinedAt: !388)
!395 = !DILocation(line: 69, column: 12, scope: !298)
!396 = !DILocation(line: 88, column: 18, scope: !363, inlinedAt: !370)
!397 = !DILocation(line: 98, column: 47, scope: !332, inlinedAt: !339)
!398 = !DILocalVariable(name: "align", arg: 1, scope: !399, file: !299, line: 78, type: !304)
!399 = distinct !DISubprogram(name: "max_size_for_align", linkageName: "_ZN4core5alloc6layout6Layout18max_size_for_align17hd5fb5c1959c1501aE", scope: !300, file: !299, line: 78, type: !400, scopeLine: 78, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !42, templateParams: !23, declaration: !402, retainedNodes: !403)
!400 = !DISubroutineType(types: !401)
!401 = !{!9, !304}
!402 = !DISubprogram(name: "max_size_for_align", linkageName: "_ZN4core5alloc6layout6Layout18max_size_for_align17hd5fb5c1959c1501aE", scope: !300, file: !299, line: 78, type: !400, scopeLine: 78, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!403 = !{!398}
!404 = !DILocation(line: 78, column: 33, scope: !399, inlinedAt: !405)
!405 = !DILocation(line: 99, column: 19, scope: !332, inlinedAt: !339)
!406 = !DILocalVariable(name: "self", arg: 1, scope: !407, file: !364, line: 95, type: !304)
!407 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17hdd9e716aeddd5e25E", scope: !304, file: !364, line: 95, type: !400, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !42, templateParams: !23, declaration: !408, retainedNodes: !409)
!408 = !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17hdd9e716aeddd5e25E", scope: !304, file: !364, line: 95, type: !400, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!409 = !{!406}
!410 = !DILocation(line: 95, column: 27, scope: !407, inlinedAt: !411)
!411 = !DILocation(line: 93, column: 38, scope: !399, inlinedAt: !405)
!412 = !DILocation(line: 96, column: 9, scope: !407, inlinedAt: !411)
!413 = !{i64 1, i64 -9223372036854775807}
!414 = !DILocation(line: 93, column: 31, scope: !399, inlinedAt: !405)
!415 = !DILocation(line: 93, column: 9, scope: !399, inlinedAt: !405)
!416 = !DILocation(line: 99, column: 12, scope: !332, inlinedAt: !339)
!417 = !DILocation(line: 70, column: 20, scope: !298)
!418 = !DILocation(line: 75, column: 6, scope: !298)
!419 = !DILocation(line: 104, column: 12, scope: !332, inlinedAt: !339)
!420 = !DILocation(line: 104, column: 9, scope: !332, inlinedAt: !339)
!421 = !DILocation(line: 105, column: 6, scope: !332, inlinedAt: !339)
!422 = !DILocation(line: 100, column: 20, scope: !332, inlinedAt: !339)
!423 = !{i64 0, i64 -9223372036854775807}
!424 = distinct !DISubprogram(name: "unwrap<core::alloc::layout::Layout, core::alloc::layout::LayoutError>", linkageName: "_ZN4core6result19Result$LT$T$C$E$GT$6unwrap17h59f9c7ea499ad7f0E", scope: !309, file: !425, line: 1070, type: !426, scopeLine: 1070, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !42, templateParams: !318, declaration: !441, retainedNodes: !442)
!425 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/result.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc5a60bd854808f064598d4193434956")
!426 = !DISubroutineType(types: !427)
!427 = !{!300, !309, !428}
!428 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::panic::location::Location", baseType: !429, size: 64, align: 64, dwarfAddressSpace: 0)
!429 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Location", scope: !430, file: !2, size: 192, align: 64, elements: !432, templateParams: !23, identifier: "f862a06a515bcb95b0a2474a4028877b")
!430 = !DINamespace(name: "location", scope: !431)
!431 = !DINamespace(name: "panic", scope: !35)
!432 = !{!433, !439, !440}
!433 = !DIDerivedType(tag: DW_TAG_member, name: "file", scope: !429, file: !2, baseType: !434, size: 128, align: 64)
!434 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&str", file: !2, size: 128, align: 64, elements: !435, templateParams: !23, identifier: "857c99401054bcaa39f98e6e0c6d74b")
!435 = !{!436, !438}
!436 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !434, file: !2, baseType: !437, size: 64, align: 64)
!437 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !151, size: 64, align: 64, dwarfAddressSpace: 0)
!438 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !434, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!439 = !DIDerivedType(tag: DW_TAG_member, name: "line", scope: !429, file: !2, baseType: !358, size: 32, align: 32, offset: 128)
!440 = !DIDerivedType(tag: DW_TAG_member, name: "col", scope: !429, file: !2, baseType: !358, size: 32, align: 32, offset: 160)
!441 = !DISubprogram(name: "unwrap<core::alloc::layout::Layout, core::alloc::layout::LayoutError>", linkageName: "_ZN4core6result19Result$LT$T$C$E$GT$6unwrap17h59f9c7ea499ad7f0E", scope: !309, file: !425, line: 1070, type: !426, scopeLine: 1070, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !318)
!442 = !{!443, !444, !446}
!443 = !DILocalVariable(name: "self", arg: 1, scope: !424, file: !425, line: 1070, type: !309)
!444 = !DILocalVariable(name: "t", scope: !445, file: !425, line: 1075, type: !300, align: 8)
!445 = distinct !DILexicalBlock(scope: !424, file: !425, line: 1075, column: 13)
!446 = !DILocalVariable(name: "e", scope: !447, file: !425, line: 1076, type: !32, align: 1)
!447 = distinct !DILexicalBlock(scope: !424, file: !425, line: 1076, column: 13)
!448 = !DILocation(line: 1070, column: 19, scope: !424)
!449 = !DILocation(line: 1076, column: 17, scope: !447)
!450 = !DILocation(line: 1074, column: 15, scope: !424)
!451 = !DILocation(line: 1074, column: 9, scope: !424)
!452 = !DILocation(line: 1075, column: 16, scope: !424)
!453 = !DILocation(line: 1075, column: 16, scope: !445)
!454 = !DILocation(line: 1078, column: 6, scope: !424)
!455 = !DILocation(line: 1076, column: 23, scope: !447)
!456 = !DILocation(line: 1070, column: 5, scope: !424)
!457 = distinct !DISubprogram(name: "report", linkageName: "_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h53093062fbc3a4caE", scope: !458, file: !180, line: 2252, type: !459, scopeLine: 2252, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !42, templateParams: !23, retainedNodes: !461)
!458 = !DINamespace(name: "{impl#53}", scope: !182)
!459 = !DISubroutineType(types: !460)
!460 = !{!181, !7}
!461 = !{!462, !463}
!462 = !DILocalVariable(name: "self", scope: !457, file: !180, line: 2252, type: !7, align: 1)
!463 = !DILocalVariable(arg: 1, scope: !457, file: !180, line: 2252, type: !7)
!464 = !DILocation(line: 2252, column: 15, scope: !457)
!465 = !DILocation(line: 2254, column: 6, scope: !457)
!466 = distinct !DISubprogram(name: "dealloc", linkageName: "_ZN5alloc5alloc7dealloc17ha094e84fa281a91fE", scope: !468, file: !467, line: 116, type: !470, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !42, templateParams: !23, retainedNodes: !472)
!467 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/alloc.rs", directory: "", checksumkind: CSK_MD5, checksum: "32e6a138584dd961a3642ece9b031484")
!468 = !DINamespace(name: "alloc", scope: !469)
!469 = !DINamespace(name: "alloc", scope: null)
!470 = !DISubroutineType(types: !471)
!471 = !{null, !257, !300}
!472 = !{!473, !474}
!473 = !DILocalVariable(name: "ptr", arg: 1, scope: !466, file: !467, line: 116, type: !257)
!474 = !DILocalVariable(name: "layout", arg: 2, scope: !466, file: !467, line: 116, type: !300)
!475 = !DILocation(line: 116, column: 23, scope: !466)
!476 = !DILocation(line: 116, column: 37, scope: !466)
!477 = !DILocalVariable(name: "self", arg: 1, scope: !478, file: !299, line: 128, type: !484)
!478 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hdcb587bd7305a165E", scope: !300, file: !299, line: 128, type: !479, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !42, templateParams: !23, declaration: !482, retainedNodes: !483)
!479 = !DISubroutineType(types: !480)
!480 = !{!9, !481}
!481 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::alloc::layout::Layout", baseType: !300, size: 64, align: 64, dwarfAddressSpace: 0)
!482 = !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hdcb587bd7305a165E", scope: !300, file: !299, line: 128, type: !479, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!483 = !{!477}
!484 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::alloc::layout::Layout", baseType: !300, size: 64, align: 64, dwarfAddressSpace: 0)
!485 = !DILocation(line: 128, column: 23, scope: !478, inlinedAt: !486)
!486 = !DILocation(line: 117, column: 41, scope: !466)
!487 = !DILocalVariable(name: "self", arg: 1, scope: !488, file: !299, line: 139, type: !484)
!488 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h6b174238841e099bE", scope: !300, file: !299, line: 139, type: !479, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !42, templateParams: !23, declaration: !489, retainedNodes: !490)
!489 = !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h6b174238841e099bE", scope: !300, file: !299, line: 139, type: !479, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!490 = !{!487}
!491 = !DILocation(line: 139, column: 24, scope: !488, inlinedAt: !492)
!492 = !DILocation(line: 117, column: 56, scope: !466)
!493 = !DILocation(line: 140, column: 9, scope: !488, inlinedAt: !492)
!494 = !DILocalVariable(name: "self", arg: 1, scope: !495, file: !364, line: 95, type: !304)
!495 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17hdd9e716aeddd5e25E", scope: !304, file: !364, line: 95, type: !400, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !42, templateParams: !23, declaration: !408, retainedNodes: !496)
!496 = !{!494}
!497 = !DILocation(line: 95, column: 27, scope: !495, inlinedAt: !498)
!498 = !DILocation(line: 140, column: 20, scope: !488, inlinedAt: !492)
!499 = !DILocation(line: 96, column: 9, scope: !495, inlinedAt: !498)
!500 = !DILocation(line: 117, column: 14, scope: !466)
!501 = !DILocation(line: 118, column: 2, scope: !466)
!502 = distinct !DISubprogram(name: "main", linkageName: "_ZN40b08b_c_malloc_then_rust_dealloc_mismatch4main17h84a0b570cafcf7f8E", scope: !504, file: !503, line: 8, type: !21, scopeLine: 8, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !42, templateParams: !23, retainedNodes: !505)
!503 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "0b016e0901924548afbfa6e9af53b71e")
!504 = !DINamespace(name: "b08b_c_malloc_then_rust_dealloc_mismatch", scope: null)
!505 = !{!506, !508}
!506 = !DILocalVariable(name: "p", scope: !507, file: !503, line: 10, type: !257, align: 8)
!507 = distinct !DILexicalBlock(scope: !502, file: !503, line: 10, column: 9)
!508 = !DILocalVariable(name: "layout", scope: !509, file: !503, line: 14, type: !300, align: 8)
!509 = distinct !DILexicalBlock(scope: !507, file: !503, line: 14, column: 9)
!510 = !DILocation(line: 10, column: 17, scope: !502)
!511 = !DILocation(line: 10, column: 13, scope: !507)
!512 = !DILocation(line: 11, column: 12, scope: !507)
!513 = !DILocation(line: 14, column: 22, scope: !507)
!514 = !DILocation(line: 14, column: 13, scope: !509)
!515 = !DILocation(line: 15, column: 9, scope: !509)
!516 = !DILocation(line: 17, column: 2, scope: !502)
