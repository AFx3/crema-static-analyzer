; ModuleID = '/tmp/project/target/debug/deps/b17_loop_bodyless_malloc_site_reuse-fc9c462dc72ae85d.ll'
source_filename = "26kkds6vgvzko6h9"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h0bcdae498796edf8E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17he9ddb01b8ce4ac65E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hc127192dfe6d89a9E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hc127192dfe6d89a9E" }>, align 8, !dbg !0
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: noinline nonlazybind uwtable
define internal void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17haf69dc530fb0440eE(ptr %f) unnamed_addr #0 !dbg !41 {
start:
  %result.dbg.spill = alloca {}, align 1
  %f.dbg.spill = alloca ptr, align 8
  %dummy.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !54, metadata !DIExpression()), !dbg !62
  store ptr %f, ptr %f.dbg.spill, align 8, !dbg !62
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !48, metadata !DIExpression()), !dbg !64
  call void @llvm.dbg.declare(metadata ptr %result.dbg.spill, metadata !49, metadata !DIExpression()), !dbg !65
  call void @_ZN4core3ops8function6FnOnce9call_once17h401308595e6e080bE(ptr %f), !dbg !66
  call void asm sideeffect "", "~{memory}"(), !dbg !67, !srcloc !68
  ret void, !dbg !69
}

; Function Attrs: nonlazybind uwtable
define hidden i64 @_ZN3std2rt10lang_start17h11ed9576862dbfaeE(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !dbg !70 {
start:
  %v.dbg.spill = alloca i64, align 8
  %sigpipe.dbg.spill = alloca i8, align 1
  %argv.dbg.spill = alloca ptr, align 8
  %argc.dbg.spill = alloca i64, align 8
  %main.dbg.spill = alloca ptr, align 8
  %_8 = alloca ptr, align 8
  %_5 = alloca i64, align 8
  store ptr %main, ptr %main.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %main.dbg.spill, metadata !78, metadata !DIExpression()), !dbg !84
  store i64 %argc, ptr %argc.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %argc.dbg.spill, metadata !79, metadata !DIExpression()), !dbg !85
  store ptr %argv, ptr %argv.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %argv.dbg.spill, metadata !80, metadata !DIExpression()), !dbg !86
  store i8 %sigpipe, ptr %sigpipe.dbg.spill, align 1
  call void @llvm.dbg.declare(metadata ptr %sigpipe.dbg.spill, metadata !81, metadata !DIExpression()), !dbg !87
  store ptr %main, ptr %_8, align 8, !dbg !88
  %0 = call i64 @_ZN3std2rt19lang_start_internal17h7a7eedd630d50e0eE(ptr align 1 %_8, ptr align 8 @vtable.0, i64 %argc, ptr %argv, i8 %sigpipe), !dbg !89
  store i64 %0, ptr %_5, align 8, !dbg !89
  %v = load i64, ptr %_5, align 8, !dbg !90, !noundef !23
  store i64 %v, ptr %v.dbg.spill, align 8, !dbg !90
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill, metadata !82, metadata !DIExpression()), !dbg !91
  ret i64 %v, !dbg !92
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hc127192dfe6d89a9E"(ptr align 8 %_1) unnamed_addr #2 !dbg !93 {
start:
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca i8, align 1
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !99, metadata !DIExpression(DW_OP_deref)), !dbg !100
  %_4 = load ptr, ptr %_1, align 8, !dbg !101, !nonnull !23, !noundef !23
  call void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17haf69dc530fb0440eE(ptr %_4), !dbg !102
  %self = call i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h68893900488baac2E"(), !dbg !102
  store i8 %self, ptr %self.dbg.spill, align 1, !dbg !102
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !103, metadata !DIExpression()), !dbg !121
  store ptr %self.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !102
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !123, metadata !DIExpression()), !dbg !132
  %_0 = zext i8 %self to i32, !dbg !134
  ret i32 %_0, !dbg !135
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN47_$LT$i32$u20$as$u20$core..iter..range..Step$GT$17forward_unchecked17h5645c106c543f33fE"(i32 %start1, i64 %n) unnamed_addr #2 !dbg !136 {
start:
  %rhs.dbg.spill = alloca i32, align 4
  %n.dbg.spill = alloca i64, align 8
  %start.dbg.spill = alloca i32, align 4
  store i32 %start1, ptr %start.dbg.spill, align 4
  call void @llvm.dbg.declare(metadata ptr %start.dbg.spill, metadata !144, metadata !DIExpression()), !dbg !146
  call void @llvm.dbg.declare(metadata ptr %start.dbg.spill, metadata !147, metadata !DIExpression()), !dbg !158
  store i64 %n, ptr %n.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %n.dbg.spill, metadata !145, metadata !DIExpression()), !dbg !160
  %rhs = trunc i64 %n to i32, !dbg !161
  store i32 %rhs, ptr %rhs.dbg.spill, align 4, !dbg !161
  call void @llvm.dbg.declare(metadata ptr %rhs.dbg.spill, metadata !157, metadata !DIExpression()), !dbg !158
  %_0 = add nsw i32 %start1, %rhs, !dbg !158
  ret i32 %_0, !dbg !162
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17he9ddb01b8ce4ac65E"(ptr %_1) unnamed_addr #2 !dbg !163 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !172, metadata !DIExpression()), !dbg !177
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !173, metadata !DIExpression()), !dbg !177
  %0 = load ptr, ptr %_1, align 8, !dbg !177, !nonnull !23, !noundef !23
  %_0 = call i32 @_ZN4core3ops8function6FnOnce9call_once17h3593049c4181657bE(ptr %0), !dbg !177
  ret i32 %_0, !dbg !177
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_ZN4core3ops8function6FnOnce9call_once17h3593049c4181657bE(ptr %0) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !178 {
start:
  %1 = alloca { ptr, i32 }, align 8
  %_2 = alloca {}, align 1
  %_1 = alloca ptr, align 8
  store ptr %0, ptr %_1, align 8
  call void @llvm.dbg.declare(metadata ptr %_1, metadata !182, metadata !DIExpression()), !dbg !184
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !183, metadata !DIExpression()), !dbg !184
  %_0 = invoke i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hc127192dfe6d89a9E"(ptr align 8 %_1)
          to label %bb1 unwind label %cleanup, !dbg !184

bb3:                                              ; preds = %cleanup
  %2 = load ptr, ptr %1, align 8, !dbg !184, !noundef !23
  %3 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1, !dbg !184
  %4 = load i32, ptr %3, align 8, !dbg !184, !noundef !23
  %5 = insertvalue { ptr, i32 } poison, ptr %2, 0, !dbg !184
  %6 = insertvalue { ptr, i32 } %5, i32 %4, 1, !dbg !184
  resume { ptr, i32 } %6, !dbg !184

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
  ret i32 %_0, !dbg !184
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3ops8function6FnOnce9call_once17h401308595e6e080bE(ptr %_1) unnamed_addr #2 !dbg !185 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !187, metadata !DIExpression()), !dbg !191
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !188, metadata !DIExpression()), !dbg !191
  call void %_1(), !dbg !191
  ret void, !dbg !191
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @"_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h76d3ee52a4c461c1E"(ptr %self) unnamed_addr #2 !dbg !192 {
start:
  %ptr.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !202, metadata !DIExpression()), !dbg !205
  store ptr %self, ptr %ptr.dbg.spill, align 8, !dbg !206
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !207, metadata !DIExpression()), !dbg !214
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !216, metadata !DIExpression()), !dbg !223
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !225, metadata !DIExpression()), !dbg !233
  %_3 = ptrtoint ptr %self to i64, !dbg !235
  %_0 = icmp eq i64 %_3, 0, !dbg !236
  ret i1 %_0, !dbg !237
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h0bcdae498796edf8E"(ptr align 8 %_1) unnamed_addr #2 !dbg !238 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !243, metadata !DIExpression()), !dbg !246
  ret void, !dbg !246
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @_ZN4core4hint9black_box17hcd557568aa91f87dE(ptr %dummy) unnamed_addr #2 !dbg !247 {
start:
  %0 = alloca ptr, align 8
  %dummy.dbg.spill = alloca ptr, align 8
  store ptr %dummy, ptr %dummy.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !251, metadata !DIExpression()), !dbg !254
  store ptr %dummy, ptr %0, align 8, !dbg !255
  call void asm sideeffect "", "r,~{memory}"(ptr %0), !dbg !255, !srcloc !68
  %_0 = load ptr, ptr %0, align 8, !dbg !255, !noundef !23
  ret ptr %_0, !dbg !256
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal { i32, i32 } @"_ZN4core4iter5range101_$LT$impl$u20$core..iter..traits..iterator..Iterator$u20$for$u20$core..ops..range..Range$LT$A$GT$$GT$4next17h212d78dd1a5b6c31E"(ptr align 4 %self) unnamed_addr #2 !dbg !257 {
start:
  %self.dbg.spill = alloca ptr, align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !285, metadata !DIExpression()), !dbg !288
  %0 = call { i32, i32 } @"_ZN89_$LT$core..ops..range..Range$LT$T$GT$$u20$as$u20$core..iter..range..RangeIteratorImpl$GT$9spec_next17hd2765b3ee6d595a7E"(ptr align 4 %self), !dbg !289
  %_0.0 = extractvalue { i32, i32 } %0, 0, !dbg !289
  %_0.1 = extractvalue { i32, i32 } %0, 1, !dbg !289
  %1 = insertvalue { i32, i32 } poison, i32 %_0.0, 0, !dbg !290
  %2 = insertvalue { i32, i32 } %1, i32 %_0.1, 1, !dbg !290
  ret { i32, i32 } %2, !dbg !290
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h68893900488baac2E"() unnamed_addr #2 !dbg !291 {
start:
  %_1.dbg.spill = alloca {}, align 1
  %self.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !296, metadata !DIExpression()), !dbg !298
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !297, metadata !DIExpression()), !dbg !298
  ret i8 0, !dbg !299
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal { i32, i32 } @"_ZN63_$LT$I$u20$as$u20$core..iter..traits..collect..IntoIterator$GT$9into_iter17h77daf6dd7eddd808E"(i32 %self.0, i32 %self.1) unnamed_addr #2 !dbg !300 {
start:
  %self.dbg.spill = alloca { i32, i32 }, align 4
  %0 = getelementptr inbounds { i32, i32 }, ptr %self.dbg.spill, i32 0, i32 0
  store i32 %self.0, ptr %0, align 4
  %1 = getelementptr inbounds { i32, i32 }, ptr %self.dbg.spill, i32 0, i32 1
  store i32 %self.1, ptr %1, align 4
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !308, metadata !DIExpression()), !dbg !311
  %2 = insertvalue { i32, i32 } poison, i32 %self.0, 0, !dbg !312
  %3 = insertvalue { i32, i32 } %2, i32 %self.1, 1, !dbg !312
  ret { i32, i32 } %3, !dbg !312
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal { i32, i32 } @"_ZN89_$LT$core..ops..range..Range$LT$T$GT$$u20$as$u20$core..iter..range..RangeIteratorImpl$GT$9spec_next17hd2765b3ee6d595a7E"(ptr align 4 %self) unnamed_addr #2 !dbg !313 {
start:
  %other.dbg.spill.i = alloca ptr, align 8
  %self.dbg.spill.i = alloca ptr, align 8
  %old.dbg.spill = alloca i32, align 4
  %self.dbg.spill = alloca ptr, align 8
  %_0 = alloca { i32, i32 }, align 4
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !316, metadata !DIExpression()), !dbg !319
  %_4 = getelementptr inbounds { i32, i32 }, ptr %self, i32 0, i32 1, !dbg !320
  store ptr %self, ptr %self.dbg.spill.i, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill.i, metadata !321, metadata !DIExpression()), !dbg !332
  store ptr %_4, ptr %other.dbg.spill.i, align 8
  call void @llvm.dbg.declare(metadata ptr %other.dbg.spill.i, metadata !331, metadata !DIExpression()), !dbg !334
  %_3.i = load i32, ptr %self, align 4, !dbg !335, !noundef !23
  %_4.i = load i32, ptr %_4, align 4, !dbg !336, !noundef !23
  %_0.i = icmp slt i32 %_3.i, %_4.i, !dbg !335
  br i1 %_0.i, label %bb2, label %bb4, !dbg !337

bb4:                                              ; preds = %start
  store i32 0, ptr %_0, align 4, !dbg !338
  br label %bb5, !dbg !339

bb2:                                              ; preds = %start
  %old = load i32, ptr %self, align 4, !dbg !340, !noundef !23
  store i32 %old, ptr %old.dbg.spill, align 4, !dbg !340
  call void @llvm.dbg.declare(metadata ptr %old.dbg.spill, metadata !317, metadata !DIExpression()), !dbg !341
  %_6 = call i32 @"_ZN47_$LT$i32$u20$as$u20$core..iter..range..Step$GT$17forward_unchecked17h5645c106c543f33fE"(i32 %old, i64 1), !dbg !342
  store i32 %_6, ptr %self, align 4, !dbg !343
  %0 = getelementptr inbounds { i32, i32 }, ptr %_0, i32 0, i32 1, !dbg !344
  store i32 %old, ptr %0, align 4, !dbg !344
  store i32 1, ptr %_0, align 4, !dbg !344
  br label %bb5, !dbg !339

bb5:                                              ; preds = %bb2, %bb4
  %1 = getelementptr inbounds { i32, i32 }, ptr %_0, i32 0, i32 0, !dbg !345
  %2 = load i32, ptr %1, align 4, !dbg !345, !range !346, !noundef !23
  %3 = getelementptr inbounds { i32, i32 }, ptr %_0, i32 0, i32 1, !dbg !345
  %4 = load i32, ptr %3, align 4, !dbg !345
  %5 = insertvalue { i32, i32 } poison, i32 %2, 0, !dbg !345
  %6 = insertvalue { i32, i32 } %5, i32 %4, 1, !dbg !345
  ret { i32, i32 } %6, !dbg !345
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN35b17_loop_bodyless_malloc_site_reuse4main17h53413467c5489328E() unnamed_addr #1 !dbg !347 {
start:
  %p.dbg.spill = alloca ptr, align 8
  %_4 = alloca { i32, i32 }, align 4
  %iter = alloca { i32, i32 }, align 4
  %_2 = alloca { i32, i32 }, align 4
  call void @llvm.dbg.declare(metadata ptr %iter, metadata !351, metadata !DIExpression()), !dbg !355
  store i32 0, ptr %_2, align 4, !dbg !356
  %0 = getelementptr inbounds { i32, i32 }, ptr %_2, i32 0, i32 1, !dbg !356
  store i32 2, ptr %0, align 4, !dbg !356
  %1 = getelementptr inbounds { i32, i32 }, ptr %_2, i32 0, i32 0, !dbg !356
  %2 = load i32, ptr %1, align 4, !dbg !356, !noundef !23
  %3 = getelementptr inbounds { i32, i32 }, ptr %_2, i32 0, i32 1, !dbg !356
  %4 = load i32, ptr %3, align 4, !dbg !356, !noundef !23
  %5 = call { i32, i32 } @"_ZN63_$LT$I$u20$as$u20$core..iter..traits..collect..IntoIterator$GT$9into_iter17h77daf6dd7eddd808E"(i32 %2, i32 %4), !dbg !356
  %_1.0 = extractvalue { i32, i32 } %5, 0, !dbg !356
  %_1.1 = extractvalue { i32, i32 } %5, 1, !dbg !356
  %6 = getelementptr inbounds { i32, i32 }, ptr %iter, i32 0, i32 0, !dbg !356
  store i32 %_1.0, ptr %6, align 4, !dbg !356
  %7 = getelementptr inbounds { i32, i32 }, ptr %iter, i32 0, i32 1, !dbg !356
  store i32 %_1.1, ptr %7, align 4, !dbg !356
  br label %bb2, !dbg !357

bb2:                                              ; preds = %bb10, %bb4, %start
  %8 = call { i32, i32 } @"_ZN4core4iter5range101_$LT$impl$u20$core..iter..traits..iterator..Iterator$u20$for$u20$core..ops..range..Range$LT$A$GT$$GT$4next17h212d78dd1a5b6c31E"(ptr align 4 %iter), !dbg !355
  store { i32, i32 } %8, ptr %_4, align 4, !dbg !355
  %9 = load i32, ptr %_4, align 4, !dbg !355, !range !346, !noundef !23
  %_6 = zext i32 %9 to i64, !dbg !355
  %10 = icmp eq i64 %_6, 0, !dbg !355
  br i1 %10, label %bb6, label %bb4, !dbg !355

bb6:                                              ; preds = %bb2
  ret void, !dbg !358

bb4:                                              ; preds = %bb2
  %p = call ptr @malloc(i64 8), !dbg !359
  store ptr %p, ptr %p.dbg.spill, align 8, !dbg !359
  call void @llvm.dbg.declare(metadata ptr %p.dbg.spill, metadata !353, metadata !DIExpression()), !dbg !360
  %_8 = call ptr @_ZN4core4hint9black_box17hcd557568aa91f87dE(ptr %p), !dbg !361
  %_11 = call zeroext i1 @"_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h76d3ee52a4c461c1E"(ptr %p), !dbg !362
  %_10 = xor i1 %_11, true, !dbg !363
  br i1 %_10, label %bb10, label %bb2, !dbg !363

bb10:                                             ; preds = %bb4
  call void @free(ptr %p), !dbg !364
  br label %bb2, !dbg !364

bb5:                                              ; No predecessors!
  unreachable, !dbg !355
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #3

; Function Attrs: nonlazybind uwtable
declare i64 @_ZN3std2rt19lang_start_internal17h7a7eedd630d50e0eE(ptr align 1, ptr align 8, i64, ptr, i8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare ptr @malloc(i64) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare void @free(ptr) unnamed_addr #1

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #4 {
top:
  %2 = load volatile i8, ptr @__rustc_debug_gdb_scripts_section__, align 1
  %3 = sext i32 %0 to i64
  %4 = call i64 @_ZN3std2rt10lang_start17h11ed9576862dbfaeE(ptr @_ZN35b17_loop_bodyless_malloc_site_reuse4main17h53413467c5489328E, i64 %3, ptr %1, i8 0)
  %5 = trunc i64 %4 to i32
  ret i32 %5
}

attributes #0 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { nonlazybind "target-cpu"="x86-64" }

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
!30 = distinct !DICompileUnit(language: DW_LANG_Rust, file: !31, producer: "clang LLVM (rustc version 1.73.0-nightly (0d95f9132 2023-07-26))", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !32, globals: !40, splitDebugInlining: false)
!31 = !DIFile(filename: "src/main.rs/@/26kkds6vgvzko6h9", directory: "/tmp/project")
!32 = !{!33}
!33 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "c_void", scope: !34, file: !2, baseType: !36, size: 8, align: 8, flags: DIFlagEnumClass, elements: !37)
!34 = !DINamespace(name: "ffi", scope: !35)
!35 = !DINamespace(name: "core", scope: null)
!36 = !DIBasicType(name: "u8", size: 8, encoding: DW_ATE_unsigned)
!37 = !{!38, !39}
!38 = !DIEnumerator(name: "__variant1", value: 0, isUnsigned: true)
!39 = !DIEnumerator(name: "__variant2", value: 1, isUnsigned: true)
!40 = !{!0}
!41 = distinct !DISubprogram(name: "__rust_begin_short_backtrace<fn(), ()>", linkageName: "_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17haf69dc530fb0440eE", scope: !43, file: !42, line: 131, type: !45, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !51, retainedNodes: !47)
!42 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys_common/backtrace.rs", directory: "", checksumkind: CSK_MD5, checksum: "0553836ccb1e2c5bcd0b50f9a33399f2")
!43 = !DINamespace(name: "backtrace", scope: !44)
!44 = !DINamespace(name: "sys_common", scope: !17)
!45 = !DISubroutineType(types: !46)
!46 = !{null, !20}
!47 = !{!48, !49}
!48 = !DILocalVariable(name: "f", arg: 1, scope: !41, file: !42, line: 131, type: !20)
!49 = !DILocalVariable(name: "result", scope: !50, file: !42, line: 135, type: !7, align: 1)
!50 = distinct !DILexicalBlock(scope: !41, file: !42, line: 135, column: 5)
!51 = !{!52, !53}
!52 = !DITemplateTypeParameter(name: "F", type: !20)
!53 = !DITemplateTypeParameter(name: "T", type: !7)
!54 = !DILocalVariable(name: "dummy", scope: !55, file: !56, line: 292, type: !7, align: 1)
!55 = distinct !DISubprogram(name: "black_box<()>", linkageName: "_ZN4core4hint9black_box17ha9fc86938463114bE", scope: !57, file: !56, line: 292, type: !58, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !61, retainedNodes: !60)
!56 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/hint.rs", directory: "", checksumkind: CSK_MD5, checksum: "abfb30215b829e2044a72c49db9551bc")
!57 = !DINamespace(name: "hint", scope: !35)
!58 = !DISubroutineType(types: !59)
!59 = !{null, !7}
!60 = !{!54}
!61 = !{!53}
!62 = !DILocation(line: 292, column: 27, scope: !55, inlinedAt: !63)
!63 = !DILocation(line: 138, column: 5, scope: !50)
!64 = !DILocation(line: 131, column: 43, scope: !41)
!65 = !DILocation(line: 135, column: 9, scope: !50)
!66 = !DILocation(line: 135, column: 18, scope: !41)
!67 = !DILocation(line: 293, column: 5, scope: !55, inlinedAt: !63)
!68 = !{i32 337306}
!69 = !DILocation(line: 141, column: 2, scope: !41)
!70 = distinct !DISubprogram(name: "lang_start<()>", linkageName: "_ZN3std2rt10lang_start17h11ed9576862dbfaeE", scope: !16, file: !71, line: 159, type: !72, scopeLine: 159, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !61, retainedNodes: !77)
!71 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/rt.rs", directory: "", checksumkind: CSK_MD5, checksum: "cc84fb732e98226bd431c2a38372d049")
!72 = !DISubroutineType(types: !73)
!73 = !{!74, !20, !74, !75, !36}
!74 = !DIBasicType(name: "isize", size: 64, encoding: DW_ATE_signed)
!75 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const *const u8", baseType: !76, size: 64, align: 64, dwarfAddressSpace: 0)
!76 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const u8", baseType: !36, size: 64, align: 64, dwarfAddressSpace: 0)
!77 = !{!78, !79, !80, !81, !82}
!78 = !DILocalVariable(name: "main", arg: 1, scope: !70, file: !71, line: 160, type: !20)
!79 = !DILocalVariable(name: "argc", arg: 2, scope: !70, file: !71, line: 161, type: !74)
!80 = !DILocalVariable(name: "argv", arg: 3, scope: !70, file: !71, line: 162, type: !75)
!81 = !DILocalVariable(name: "sigpipe", arg: 4, scope: !70, file: !71, line: 163, type: !36)
!82 = !DILocalVariable(name: "v", scope: !83, file: !71, line: 165, type: !74, align: 8)
!83 = distinct !DILexicalBlock(scope: !70, file: !71, line: 165, column: 5)
!84 = !DILocation(line: 160, column: 5, scope: !70)
!85 = !DILocation(line: 161, column: 5, scope: !70)
!86 = !DILocation(line: 162, column: 5, scope: !70)
!87 = !DILocation(line: 163, column: 5, scope: !70)
!88 = !DILocation(line: 166, column: 10, scope: !70)
!89 = !DILocation(line: 165, column: 17, scope: !70)
!90 = !DILocation(line: 165, column: 12, scope: !70)
!91 = !DILocation(line: 165, column: 12, scope: !83)
!92 = !DILocation(line: 172, column: 2, scope: !70)
!93 = distinct !DISubprogram(name: "{closure#0}<()>", linkageName: "_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hc127192dfe6d89a9E", scope: !15, file: !71, line: 166, type: !94, scopeLine: 166, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !61, retainedNodes: !98)
!94 = !DISubroutineType(types: !95)
!95 = !{!96, !97}
!96 = !DIBasicType(name: "i32", size: 32, encoding: DW_ATE_signed)
!97 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::rt::lang_start::{closure_env#0}<()>", baseType: !14, size: 64, align: 64, dwarfAddressSpace: 0)
!98 = !{!99}
!99 = !DILocalVariable(name: "main", scope: !93, file: !71, line: 160, type: !20, align: 8)
!100 = !DILocation(line: 160, column: 5, scope: !93)
!101 = !DILocation(line: 166, column: 77, scope: !93)
!102 = !DILocation(line: 166, column: 18, scope: !93)
!103 = !DILocalVariable(name: "self", arg: 1, scope: !104, file: !105, line: 1888, type: !106)
!104 = distinct !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217h7a1ca0b409f7ebf8E", scope: !106, file: !105, line: 1888, type: !117, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !119, retainedNodes: !120)
!105 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/process.rs", directory: "", checksumkind: CSK_MD5, checksum: "a3ab41e1c7072c6722e8fac9d4b59562")
!106 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ExitCode", scope: !107, file: !2, size: 8, align: 8, elements: !108, templateParams: !23, identifier: "8536e64df2e8277ae58e7b5ed6b0a094")
!107 = !DINamespace(name: "process", scope: !17)
!108 = !{!109}
!109 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !106, file: !2, baseType: !110, size: 8, align: 8)
!110 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ExitCode", scope: !111, file: !2, size: 8, align: 8, elements: !115, templateParams: !23, identifier: "66c6440b7a4854b9e0d43b251526d08f")
!111 = !DINamespace(name: "process_common", scope: !112)
!112 = !DINamespace(name: "process", scope: !113)
!113 = !DINamespace(name: "unix", scope: !114)
!114 = !DINamespace(name: "sys", scope: !17)
!115 = !{!116}
!116 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !110, file: !2, baseType: !36, size: 8, align: 8)
!117 = !DISubroutineType(types: !118)
!118 = !{!96, !106}
!119 = !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217h7a1ca0b409f7ebf8E", scope: !106, file: !105, line: 1888, type: !117, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!120 = !{!103}
!121 = !DILocation(line: 1888, column: 19, scope: !104, inlinedAt: !122)
!122 = !DILocation(line: 166, column: 92, scope: !93)
!123 = !DILocalVariable(name: "self", scope: !124, file: !125, line: 593, type: !131, align: 8)
!124 = distinct !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217hd0a4e94e757900fdE", scope: !110, file: !125, line: 593, type: !126, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !129, retainedNodes: !130)
!125 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys/unix/process/process_common.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc99ea2d03ef7296b61bb7763bd7a561")
!126 = !DISubroutineType(types: !127)
!127 = !{!96, !128}
!128 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::sys::unix::process::process_common::ExitCode", baseType: !110, size: 64, align: 64, dwarfAddressSpace: 0)
!129 = !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217hd0a4e94e757900fdE", scope: !110, file: !125, line: 593, type: !126, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!130 = !{!123}
!131 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::sys::unix::process::process_common::ExitCode", baseType: !110, size: 64, align: 64, dwarfAddressSpace: 0)
!132 = !DILocation(line: 593, column: 19, scope: !124, inlinedAt: !133)
!133 = !DILocation(line: 1889, column: 16, scope: !104, inlinedAt: !122)
!134 = !DILocation(line: 594, column: 9, scope: !124, inlinedAt: !133)
!135 = !DILocation(line: 166, column: 100, scope: !93)
!136 = distinct !DISubprogram(name: "forward_unchecked", linkageName: "_ZN47_$LT$i32$u20$as$u20$core..iter..range..Step$GT$17forward_unchecked17h5645c106c543f33fE", scope: !138, file: !137, line: 189, type: !141, scopeLine: 189, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !143)
!137 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/iter/range.rs", directory: "", checksumkind: CSK_MD5, checksum: "40834ac64a502814424ba775f1b13b88")
!138 = !DINamespace(name: "{impl#34}", scope: !139)
!139 = !DINamespace(name: "range", scope: !140)
!140 = !DINamespace(name: "iter", scope: !35)
!141 = !DISubroutineType(types: !142)
!142 = !{!96, !96, !9}
!143 = !{!144, !145}
!144 = !DILocalVariable(name: "start", arg: 1, scope: !136, file: !137, line: 189, type: !96)
!145 = !DILocalVariable(name: "n", arg: 2, scope: !136, file: !137, line: 189, type: !9)
!146 = !DILocation(line: 189, column: 37, scope: !136)
!147 = !DILocalVariable(name: "self", arg: 1, scope: !148, file: !149, line: 336, type: !96)
!148 = !DILexicalBlockFile(scope: !150, file: !149, discriminator: 0)
!149 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "485b7f1260dde1d93a4b675baf0b06e5")
!150 = distinct !DISubprogram(name: "unchecked_add", linkageName: "_ZN4core3num21_$LT$impl$u20$i32$GT$13unchecked_add17h276ba68ce113d957E", scope: !152, file: !151, line: 477, type: !154, scopeLine: 477, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !156)
!151 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/int_macros.rs", directory: "", checksumkind: CSK_MD5, checksum: "23ceb05c6800027a4fae0d744182cf22")
!152 = !DINamespace(name: "{impl#2}", scope: !153)
!153 = !DINamespace(name: "num", scope: !35)
!154 = !DISubroutineType(types: !155)
!155 = !{!96, !96, !96}
!156 = !{!147, !157}
!157 = !DILocalVariable(name: "rhs", arg: 2, scope: !148, file: !149, line: 336, type: !96)
!158 = !DILocation(line: 336, column: 5, scope: !148, inlinedAt: !159)
!159 = !DILocation(line: 191, column: 28, scope: !136)
!160 = !DILocation(line: 189, column: 50, scope: !136)
!161 = !DILocation(line: 191, column: 42, scope: !136)
!162 = !DILocation(line: 192, column: 10, scope: !136)
!163 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17he9ddb01b8ce4ac65E", scope: !165, file: !164, line: 250, type: !168, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !174, retainedNodes: !171)
!164 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ops/function.rs", directory: "", checksumkind: CSK_MD5, checksum: "cfb73adf0f4bb6df3856d6eaf613e707")
!165 = !DINamespace(name: "FnOnce", scope: !166)
!166 = !DINamespace(name: "function", scope: !167)
!167 = !DINamespace(name: "ops", scope: !35)
!168 = !DISubroutineType(types: !169)
!169 = !{!96, !170}
!170 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::rt::lang_start::{closure_env#0}<()>", baseType: !14, size: 64, align: 64, dwarfAddressSpace: 0)
!171 = !{!172, !173}
!172 = !DILocalVariable(arg: 1, scope: !163, file: !164, line: 250, type: !170)
!173 = !DILocalVariable(arg: 2, scope: !163, file: !164, line: 250, type: !7)
!174 = !{!175, !176}
!175 = !DITemplateTypeParameter(name: "Self", type: !14)
!176 = !DITemplateTypeParameter(name: "Args", type: !7)
!177 = !DILocation(line: 250, column: 5, scope: !163)
!178 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17h3593049c4181657bE", scope: !165, file: !164, line: 250, type: !179, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !174, retainedNodes: !181)
!179 = !DISubroutineType(types: !180)
!180 = !{!96, !14}
!181 = !{!182, !183}
!182 = !DILocalVariable(arg: 1, scope: !178, file: !164, line: 250, type: !14)
!183 = !DILocalVariable(arg: 2, scope: !178, file: !164, line: 250, type: !7)
!184 = !DILocation(line: 250, column: 5, scope: !178)
!185 = distinct !DISubprogram(name: "call_once<fn(), ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17h401308595e6e080bE", scope: !165, file: !164, line: 250, type: !45, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !189, retainedNodes: !186)
!186 = !{!187, !188}
!187 = !DILocalVariable(arg: 1, scope: !185, file: !164, line: 250, type: !20)
!188 = !DILocalVariable(arg: 2, scope: !185, file: !164, line: 250, type: !7)
!189 = !{!190, !176}
!190 = !DITemplateTypeParameter(name: "Self", type: !20)
!191 = !DILocation(line: 250, column: 5, scope: !185)
!192 = distinct !DISubprogram(name: "is_null<core::ffi::c_void>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h76d3ee52a4c461c1E", scope: !194, file: !193, line: 34, type: !197, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !203, retainedNodes: !201)
!193 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mut_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "eda7c59918c57fd8d0dc6c8dafe7fdbe")
!194 = !DINamespace(name: "{impl#0}", scope: !195)
!195 = !DINamespace(name: "mut_ptr", scope: !196)
!196 = !DINamespace(name: "ptr", scope: !35)
!197 = !DISubroutineType(types: !198)
!198 = !{!199, !200}
!199 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!200 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::ffi::c_void", baseType: !33, size: 64, align: 64, dwarfAddressSpace: 0)
!201 = !{!202}
!202 = !DILocalVariable(name: "self", arg: 1, scope: !192, file: !193, line: 34, type: !200)
!203 = !{!204}
!204 = !DITemplateTypeParameter(name: "T", type: !33)
!205 = !DILocation(line: 34, column: 26, scope: !192)
!206 = !DILocation(line: 51, column: 37, scope: !192)
!207 = !DILocalVariable(name: "ptr", arg: 1, scope: !208, file: !193, line: 36, type: !212)
!208 = distinct !DISubprogram(name: "runtime_impl", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null12runtime_impl17h3b2369c7091cf9f4E", scope: !209, file: !193, line: 36, type: !210, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !213)
!209 = !DINamespace(name: "is_null", scope: !194)
!210 = !DISubroutineType(types: !211)
!211 = !{!199, !212}
!212 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut u8", baseType: !36, size: 64, align: 64, dwarfAddressSpace: 0)
!213 = !{!207}
!214 = !DILocation(line: 36, column: 25, scope: !208, inlinedAt: !215)
!215 = !DILocation(line: 51, column: 18, scope: !192)
!216 = !DILocalVariable(name: "self", arg: 1, scope: !217, file: !193, line: 210, type: !212)
!217 = distinct !DISubprogram(name: "addr<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4addr17h1514a9c8723b0c6aE", scope: !194, file: !193, line: 210, type: !218, scopeLine: 210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !221, retainedNodes: !220)
!218 = !DISubroutineType(types: !219)
!219 = !{!9, !212}
!220 = !{!216}
!221 = !{!222}
!222 = !DITemplateTypeParameter(name: "T", type: !36)
!223 = !DILocation(line: 210, column: 17, scope: !217, inlinedAt: !224)
!224 = !DILocation(line: 37, column: 17, scope: !208, inlinedAt: !215)
!225 = !DILocalVariable(name: "self", arg: 1, scope: !226, file: !193, line: 58, type: !212)
!226 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17hcfa006497e9353d2E", scope: !194, file: !193, line: 58, type: !227, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !231, retainedNodes: !230)
!227 = !DISubroutineType(types: !228)
!228 = !{!229, !212}
!229 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut ()", baseType: !7, size: 64, align: 64, dwarfAddressSpace: 0)
!230 = !{!225}
!231 = !{!222, !232}
!232 = !DITemplateTypeParameter(name: "U", type: !7)
!233 = !DILocation(line: 58, column: 26, scope: !226, inlinedAt: !234)
!234 = !DILocation(line: 214, column: 38, scope: !217, inlinedAt: !224)
!235 = !DILocation(line: 214, column: 18, scope: !217, inlinedAt: !224)
!236 = !DILocation(line: 37, column: 13, scope: !208, inlinedAt: !215)
!237 = !DILocation(line: 52, column: 6, scope: !192)
!238 = distinct !DISubprogram(name: "drop_in_place<std::rt::lang_start::{closure_env#0}<()>>", linkageName: "_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h0bcdae498796edf8E", scope: !196, file: !239, line: 497, type: !240, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !244, retainedNodes: !242)
!239 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "dfdd5a2e45dc68ca91fd8b633881a6d6")
!240 = !DISubroutineType(types: !241)
!241 = !{null, !170}
!242 = !{!243}
!243 = !DILocalVariable(arg: 1, scope: !238, file: !239, line: 497, type: !170)
!244 = !{!245}
!245 = !DITemplateTypeParameter(name: "T", type: !14)
!246 = !DILocation(line: 497, column: 1, scope: !238)
!247 = distinct !DISubprogram(name: "black_box<*mut core::ffi::c_void>", linkageName: "_ZN4core4hint9black_box17hcd557568aa91f87dE", scope: !57, file: !56, line: 292, type: !248, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !252, retainedNodes: !250)
!248 = !DISubroutineType(types: !249)
!249 = !{!200, !200}
!250 = !{!251}
!251 = !DILocalVariable(name: "dummy", arg: 1, scope: !247, file: !56, line: 292, type: !200)
!252 = !{!253}
!253 = !DITemplateTypeParameter(name: "T", type: !200)
!254 = !DILocation(line: 292, column: 27, scope: !247)
!255 = !DILocation(line: 293, column: 5, scope: !247)
!256 = !DILocation(line: 294, column: 2, scope: !247)
!257 = distinct !DISubprogram(name: "next<i32>", linkageName: "_ZN4core4iter5range101_$LT$impl$u20$core..iter..traits..iterator..Iterator$u20$for$u20$core..ops..range..Range$LT$A$GT$$GT$4next17h212d78dd1a5b6c31E", scope: !258, file: !137, line: 711, type: !259, scopeLine: 711, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !286, retainedNodes: !284)
!258 = !DINamespace(name: "{impl#3}", scope: !139)
!259 = !DISubroutineType(types: !260)
!260 = !{!261, !276}
!261 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<i32>", scope: !262, file: !2, size: 64, align: 32, elements: !263, templateParams: !23, identifier: "bca101c2cb58f2755dcc372ab369dc72")
!262 = !DINamespace(name: "option", scope: !35)
!263 = !{!264}
!264 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !261, file: !2, size: 64, align: 32, elements: !265, templateParams: !23, identifier: "d543613e5e00c02914417933e331ed14", discriminator: !274)
!265 = !{!266, !270}
!266 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !264, file: !2, baseType: !267, size: 64, align: 32, extraData: i128 0)
!267 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !261, file: !2, size: 64, align: 32, elements: !23, templateParams: !268, identifier: "2abd3c0847d8f85ec5687e22f7440de8")
!268 = !{!269}
!269 = !DITemplateTypeParameter(name: "T", type: !96)
!270 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !264, file: !2, baseType: !271, size: 64, align: 32, extraData: i128 1)
!271 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !261, file: !2, size: 64, align: 32, elements: !272, templateParams: !268, identifier: "91cdeb30d21b0380848f74624c85d95")
!272 = !{!273}
!273 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !271, file: !2, baseType: !96, size: 32, align: 32, offset: 32)
!274 = !DIDerivedType(tag: DW_TAG_member, scope: !261, file: !2, baseType: !275, size: 32, align: 32, flags: DIFlagArtificial)
!275 = !DIBasicType(name: "u32", size: 32, encoding: DW_ATE_unsigned)
!276 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut core::ops::range::Range<i32>", baseType: !277, size: 64, align: 64, dwarfAddressSpace: 0)
!277 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Range<i32>", scope: !278, file: !2, size: 64, align: 32, elements: !279, templateParams: !282, identifier: "eaa061def2377fc0327326f7ace1d8b3")
!278 = !DINamespace(name: "range", scope: !167)
!279 = !{!280, !281}
!280 = !DIDerivedType(tag: DW_TAG_member, name: "start", scope: !277, file: !2, baseType: !96, size: 32, align: 32)
!281 = !DIDerivedType(tag: DW_TAG_member, name: "end", scope: !277, file: !2, baseType: !96, size: 32, align: 32, offset: 32)
!282 = !{!283}
!283 = !DITemplateTypeParameter(name: "Idx", type: !96)
!284 = !{!285}
!285 = !DILocalVariable(name: "self", arg: 1, scope: !257, file: !137, line: 711, type: !276)
!286 = !{!287}
!287 = !DITemplateTypeParameter(name: "A", type: !96)
!288 = !DILocation(line: 711, column: 13, scope: !257)
!289 = !DILocation(line: 712, column: 9, scope: !257)
!290 = !DILocation(line: 713, column: 6, scope: !257)
!291 = distinct !DISubprogram(name: "report", linkageName: "_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h68893900488baac2E", scope: !292, file: !105, line: 2252, type: !293, scopeLine: 2252, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !295)
!292 = !DINamespace(name: "{impl#53}", scope: !107)
!293 = !DISubroutineType(types: !294)
!294 = !{!106, !7}
!295 = !{!296, !297}
!296 = !DILocalVariable(name: "self", scope: !291, file: !105, line: 2252, type: !7, align: 1)
!297 = !DILocalVariable(arg: 1, scope: !291, file: !105, line: 2252, type: !7)
!298 = !DILocation(line: 2252, column: 15, scope: !291)
!299 = !DILocation(line: 2254, column: 6, scope: !291)
!300 = distinct !DISubprogram(name: "into_iter<core::ops::range::Range<i32>>", linkageName: "_ZN63_$LT$I$u20$as$u20$core..iter..traits..collect..IntoIterator$GT$9into_iter17h77daf6dd7eddd808E", scope: !302, file: !301, line: 277, type: !305, scopeLine: 277, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !309, retainedNodes: !307)
!301 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/iter/traits/collect.rs", directory: "", checksumkind: CSK_MD5, checksum: "5321cc69cc12a2341ec52ada9d8b2ec7")
!302 = !DINamespace(name: "{impl#0}", scope: !303)
!303 = !DINamespace(name: "collect", scope: !304)
!304 = !DINamespace(name: "traits", scope: !140)
!305 = !DISubroutineType(types: !306)
!306 = !{!277, !277}
!307 = !{!308}
!308 = !DILocalVariable(name: "self", arg: 1, scope: !300, file: !301, line: 277, type: !277)
!309 = !{!310}
!310 = !DITemplateTypeParameter(name: "I", type: !277)
!311 = !DILocation(line: 277, column: 18, scope: !300)
!312 = !DILocation(line: 279, column: 6, scope: !300)
!313 = distinct !DISubprogram(name: "spec_next<i32>", linkageName: "_ZN89_$LT$core..ops..range..Range$LT$T$GT$$u20$as$u20$core..iter..range..RangeIteratorImpl$GT$9spec_next17hd2765b3ee6d595a7E", scope: !314, file: !137, line: 620, type: !259, scopeLine: 620, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !268, retainedNodes: !315)
!314 = !DINamespace(name: "{impl#2}", scope: !139)
!315 = !{!316, !317}
!316 = !DILocalVariable(name: "self", arg: 1, scope: !313, file: !137, line: 620, type: !276)
!317 = !DILocalVariable(name: "old", scope: !318, file: !137, line: 622, type: !96, align: 4)
!318 = distinct !DILexicalBlock(scope: !313, file: !137, line: 622, column: 13)
!319 = !DILocation(line: 620, column: 18, scope: !313)
!320 = !DILocation(line: 621, column: 25, scope: !313)
!321 = !DILocalVariable(name: "self", arg: 1, scope: !322, file: !323, line: 1363, type: !329)
!322 = distinct !DISubprogram(name: "lt", linkageName: "_ZN4core3cmp5impls55_$LT$impl$u20$core..cmp..PartialOrd$u20$for$u20$i32$GT$2lt17h69e40f0b1f14f044E", scope: !324, file: !323, line: 1363, type: !327, scopeLine: 1363, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !330)
!323 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/cmp.rs", directory: "", checksumkind: CSK_MD5, checksum: "e53eeb584156365c2c500b4010ad6081")
!324 = !DINamespace(name: "{impl#72}", scope: !325)
!325 = !DINamespace(name: "impls", scope: !326)
!326 = !DINamespace(name: "cmp", scope: !35)
!327 = !DISubroutineType(types: !328)
!328 = !{!199, !329, !329}
!329 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&i32", baseType: !96, size: 64, align: 64, dwarfAddressSpace: 0)
!330 = !{!321, !331}
!331 = !DILocalVariable(name: "other", arg: 2, scope: !322, file: !323, line: 1363, type: !329)
!332 = !DILocation(line: 1363, column: 23, scope: !322, inlinedAt: !333)
!333 = distinct !DILocation(line: 621, column: 12, scope: !313)
!334 = !DILocation(line: 1363, column: 30, scope: !322, inlinedAt: !333)
!335 = !DILocation(line: 1363, column: 52, scope: !322, inlinedAt: !333)
!336 = !DILocation(line: 1363, column: 62, scope: !322, inlinedAt: !333)
!337 = !DILocation(line: 621, column: 12, scope: !313)
!338 = !DILocation(line: 627, column: 13, scope: !313)
!339 = !DILocation(line: 621, column: 9, scope: !313)
!340 = !DILocation(line: 622, column: 23, scope: !313)
!341 = !DILocation(line: 622, column: 17, scope: !318)
!342 = !DILocation(line: 624, column: 35, scope: !318)
!343 = !DILocation(line: 624, column: 13, scope: !318)
!344 = !DILocation(line: 625, column: 13, scope: !318)
!345 = !DILocation(line: 629, column: 6, scope: !313)
!346 = !{i32 0, i32 2}
!347 = distinct !DISubprogram(name: "main", linkageName: "_ZN35b17_loop_bodyless_malloc_site_reuse4main17h53413467c5489328E", scope: !349, file: !348, line: 10, type: !21, scopeLine: 10, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !30, templateParams: !23, retainedNodes: !350)
!348 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "e126ad9258ed67a86b07a19e9ea8ed1a")
!349 = !DINamespace(name: "b17_loop_bodyless_malloc_site_reuse", scope: null)
!350 = !{!351, !353}
!351 = !DILocalVariable(name: "iter", scope: !352, file: !348, line: 11, type: !277, align: 4)
!352 = distinct !DILexicalBlock(scope: !347, file: !348, line: 11, column: 5)
!353 = !DILocalVariable(name: "p", scope: !354, file: !348, line: 13, type: !200, align: 8)
!354 = distinct !DILexicalBlock(scope: !352, file: !348, line: 13, column: 13)
!355 = !DILocation(line: 11, column: 14, scope: !352)
!356 = !DILocation(line: 11, column: 14, scope: !347)
!357 = !DILocation(line: 11, column: 5, scope: !352)
!358 = !DILocation(line: 18, column: 2, scope: !347)
!359 = !DILocation(line: 13, column: 21, scope: !352)
!360 = !DILocation(line: 13, column: 17, scope: !354)
!361 = !DILocation(line: 14, column: 13, scope: !354)
!362 = !DILocation(line: 15, column: 17, scope: !354)
!363 = !DILocation(line: 15, column: 16, scope: !354)
!364 = !DILocation(line: 15, column: 31, scope: !354)
