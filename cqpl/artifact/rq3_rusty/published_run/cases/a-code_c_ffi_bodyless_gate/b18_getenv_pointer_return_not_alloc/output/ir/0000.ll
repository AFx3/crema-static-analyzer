; ModuleID = '/tmp/project/target/debug/deps/b18_getenv_pointer_return_not_alloc-642b69c314774dd8.ll'
source_filename = "5dzk2zr2vckmde1"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"alloc::ffi::c_str::NulError" = type { %"alloc::vec::Vec<u8>", i64 }
%"alloc::vec::Vec<u8>" = type { { ptr, i64 }, i64 }
%"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>::Ok" = type { [1 x i64], { ptr, i64 } }
%"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>" = type { ptr, [3 x i64] }
%"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>" = type { [1 x i64], i64, [1 x i64] }
%"core::marker::PhantomData<u8>" = type {}
%"core::ptr::metadata::PtrRepr<[u8]>" = type { [2 x i64] }
%"core::marker::PhantomData<[u8]>" = type {}

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h30fdc6659be5e2a3E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hb0a2862f0e974be9E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h9a791765c35d705bE", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h9a791765c35d705bE" }>, align 8, !dbg !0
@alloc_00ae4b301f7fab8ac9617c03fcbd7274 = private unnamed_addr constant <{ [43 x i8] }> <{ [43 x i8] c"called `Result::unwrap()` on an `Err` value" }>, align 1
@vtable.1 = private constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr48drop_in_place$LT$alloc..ffi..c_str..NulError$GT$17h682863e19f693c2cE", [16 x i8] c" \00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN64_$LT$alloc..ffi..c_str..NulError$u20$as$u20$core..fmt..Debug$GT$3fmt17hfa3fe58b0da03993E" }>, align 8, !dbg !24
@alloc_0961b107d08cfdc5d889c0427a765b76 = private unnamed_addr constant <{ [4 x i8] }> <{ [4 x i8] c"PATH" }>, align 1
@alloc_3ba7eeeabd3d9c4a56f56d0cfe62277d = private unnamed_addr constant <{ [11 x i8] }> <{ [11 x i8] c"src/main.rs" }>, align 1
@alloc_034f75c6803526516e493aa7489acbda = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_3ba7eeeabd3d9c4a56f56d0cfe62277d, [16 x i8] c"\0B\00\00\00\00\00\00\00\0A\00\00\00%\00\00\00" }>, align 8
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: noinline nonlazybind uwtable
define internal void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17haabdcf6294bffd9fE(ptr %f) unnamed_addr #0 !dbg !149 {
start:
  %result.dbg.spill = alloca {}, align 1
  %f.dbg.spill = alloca ptr, align 8
  %dummy.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !162, metadata !DIExpression()), !dbg !170
  store ptr %f, ptr %f.dbg.spill, align 8, !dbg !170
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !156, metadata !DIExpression()), !dbg !172
  call void @llvm.dbg.declare(metadata ptr %result.dbg.spill, metadata !157, metadata !DIExpression()), !dbg !173
  call void @_ZN4core3ops8function6FnOnce9call_once17h99d2e36aeaab433aE(ptr %f), !dbg !174
  call void asm sideeffect "", "~{memory}"(), !dbg !175, !srcloc !176
  ret void, !dbg !177
}

; Function Attrs: nonlazybind uwtable
define hidden i64 @_ZN3std2rt10lang_start17h98a6efca61649f1fE(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !dbg !178 {
start:
  %v.dbg.spill = alloca i64, align 8
  %sigpipe.dbg.spill = alloca i8, align 1
  %argv.dbg.spill = alloca ptr, align 8
  %argc.dbg.spill = alloca i64, align 8
  %main.dbg.spill = alloca ptr, align 8
  %_8 = alloca ptr, align 8
  %_5 = alloca i64, align 8
  store ptr %main, ptr %main.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %main.dbg.spill, metadata !185, metadata !DIExpression()), !dbg !191
  store i64 %argc, ptr %argc.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %argc.dbg.spill, metadata !186, metadata !DIExpression()), !dbg !192
  store ptr %argv, ptr %argv.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %argv.dbg.spill, metadata !187, metadata !DIExpression()), !dbg !193
  store i8 %sigpipe, ptr %sigpipe.dbg.spill, align 1
  call void @llvm.dbg.declare(metadata ptr %sigpipe.dbg.spill, metadata !188, metadata !DIExpression()), !dbg !194
  store ptr %main, ptr %_8, align 8, !dbg !195
  %0 = call i64 @_ZN3std2rt19lang_start_internal17h7a7eedd630d50e0eE(ptr align 1 %_8, ptr align 8 @vtable.0, i64 %argc, ptr %argv, i8 %sigpipe), !dbg !196
  store i64 %0, ptr %_5, align 8, !dbg !196
  %v = load i64, ptr %_5, align 8, !dbg !197, !noundef !23
  store i64 %v, ptr %v.dbg.spill, align 8, !dbg !197
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill, metadata !189, metadata !DIExpression()), !dbg !198
  ret i64 %v, !dbg !199
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h9a791765c35d705bE"(ptr align 8 %_1) unnamed_addr #2 !dbg !200 {
start:
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca i8, align 1
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !206, metadata !DIExpression(DW_OP_deref)), !dbg !207
  %_4 = load ptr, ptr %_1, align 8, !dbg !208, !nonnull !23, !noundef !23
  call void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17haabdcf6294bffd9fE(ptr %_4), !dbg !209
  %self = call i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17hde5ab289925a80afE"(), !dbg !209
  store i8 %self, ptr %self.dbg.spill, align 1, !dbg !209
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !210, metadata !DIExpression()), !dbg !228
  store ptr %self.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !209
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !230, metadata !DIExpression()), !dbg !239
  %_0 = zext i8 %self to i32, !dbg !241
  ret i32 %_0, !dbg !242
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @_ZN4core3ffi5c_str4CStr6as_ptr17hdf34f5b0d70248d8E(ptr align 1 %self.0, i64 %self.1) unnamed_addr #2 !dbg !243 {
start:
  %self.ref0.dbg.spill = alloca { ptr, i64 }, align 8
  %self.dbg.spill = alloca { ptr, i64 }, align 8
  %0 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill, i32 0, i32 0
  store ptr %self.0, ptr %0, align 8
  %1 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill, i32 0, i32 1
  store i64 %self.1, ptr %1, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !261, metadata !DIExpression()), !dbg !262
  %2 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill, i32 0, i32 0
  %3 = load ptr, ptr %2, align 8, !nonnull !23, !align !263, !noundef !23
  %4 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill, i32 0, i32 1
  %5 = load i64, ptr %4, align 8, !noundef !23
  store ptr %3, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !264, metadata !DIExpression()), !dbg !283
  ret ptr %self.0, !dbg !285
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hb0a2862f0e974be9E"(ptr %_1) unnamed_addr #2 !dbg !286 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !295, metadata !DIExpression()), !dbg !300
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !296, metadata !DIExpression()), !dbg !300
  %0 = load ptr, ptr %_1, align 8, !dbg !300, !nonnull !23, !noundef !23
  %_0 = call i32 @_ZN4core3ops8function6FnOnce9call_once17hca9084cf082729cbE(ptr %0), !dbg !300
  ret i32 %_0, !dbg !300
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3ops8function6FnOnce9call_once17h99d2e36aeaab433aE(ptr %_1) unnamed_addr #2 !dbg !301 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !303, metadata !DIExpression()), !dbg !307
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !304, metadata !DIExpression()), !dbg !307
  call void %_1(), !dbg !307
  ret void, !dbg !307
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_ZN4core3ops8function6FnOnce9call_once17hca9084cf082729cbE(ptr %0) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !308 {
start:
  %1 = alloca { ptr, i32 }, align 8
  %_2 = alloca {}, align 1
  %_1 = alloca ptr, align 8
  store ptr %0, ptr %_1, align 8
  call void @llvm.dbg.declare(metadata ptr %_1, metadata !312, metadata !DIExpression()), !dbg !314
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !313, metadata !DIExpression()), !dbg !314
  %_0 = invoke i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h9a791765c35d705bE"(ptr align 8 %_1)
          to label %bb1 unwind label %cleanup, !dbg !314

bb3:                                              ; preds = %cleanup
  %2 = load ptr, ptr %1, align 8, !dbg !314, !noundef !23
  %3 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1, !dbg !314
  %4 = load i32, ptr %3, align 8, !dbg !314, !noundef !23
  %5 = insertvalue { ptr, i32 } poison, ptr %2, 0, !dbg !314
  %6 = insertvalue { ptr, i32 } %5, i32 %4, 1, !dbg !314
  resume { ptr, i32 } %6, !dbg !314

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
  ret i32 %_0, !dbg !314
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr46drop_in_place$LT$alloc..vec..Vec$LT$u8$GT$$GT$17hcaae4e6076dd3879E"(ptr align 8 %_1) unnamed_addr #1 personality ptr @rust_eh_personality !dbg !315 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !321, metadata !DIExpression()), !dbg !324
  invoke void @"_ZN70_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hd88b4a51abe69151E"(ptr align 8 %_1)
          to label %bb4 unwind label %cleanup, !dbg !324

bb3:                                              ; preds = %cleanup
  invoke void @"_ZN4core3ptr53drop_in_place$LT$alloc..raw_vec..RawVec$LT$u8$GT$$GT$17h2c2d0267d301b368E"(ptr align 8 %_1) #10
          to label %bb1 unwind label %terminate, !dbg !324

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
  call void @"_ZN4core3ptr53drop_in_place$LT$alloc..raw_vec..RawVec$LT$u8$GT$$GT$17h2c2d0267d301b368E"(ptr align 8 %_1), !dbg !324
  ret void, !dbg !324

terminate:                                        ; preds = %bb3
  %6 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %7 = extractvalue { ptr, i32 } %6, 0
  %8 = extractvalue { ptr, i32 } %6, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #11, !dbg !324
  unreachable, !dbg !324

bb1:                                              ; preds = %bb3
  %9 = load ptr, ptr %0, align 8, !dbg !324, !noundef !23
  %10 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !324
  %11 = load i32, ptr %10, align 8, !dbg !324, !noundef !23
  %12 = insertvalue { ptr, i32 } poison, ptr %9, 0, !dbg !324
  %13 = insertvalue { ptr, i32 } %12, i32 %11, 1, !dbg !324
  resume { ptr, i32 } %13, !dbg !324
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr47drop_in_place$LT$alloc..ffi..c_str..CString$GT$17hc57fca5ed0d82878E"(ptr align 8 %_1) unnamed_addr #1 personality ptr @rust_eh_personality !dbg !325 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !338, metadata !DIExpression()), !dbg !341
  invoke void @"_ZN68_$LT$alloc..ffi..c_str..CString$u20$as$u20$core..ops..drop..Drop$GT$4drop17hba3fcd203fc75609E"(ptr align 8 %_1)
          to label %bb4 unwind label %cleanup, !dbg !341

bb3:                                              ; preds = %cleanup
  invoke void @"_ZN4core3ptr58drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u5d$$GT$$GT$17hce5f1c891576721cE"(ptr align 8 %_1) #10
          to label %bb1 unwind label %terminate, !dbg !341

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
  call void @"_ZN4core3ptr58drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u5d$$GT$$GT$17hce5f1c891576721cE"(ptr align 8 %_1), !dbg !341
  ret void, !dbg !341

terminate:                                        ; preds = %bb3
  %6 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %7 = extractvalue { ptr, i32 } %6, 0
  %8 = extractvalue { ptr, i32 } %6, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #11, !dbg !341
  unreachable, !dbg !341

bb1:                                              ; preds = %bb3
  %9 = load ptr, ptr %0, align 8, !dbg !341, !noundef !23
  %10 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !341
  %11 = load i32, ptr %10, align 8, !dbg !341, !noundef !23
  %12 = insertvalue { ptr, i32 } poison, ptr %9, 0, !dbg !341
  %13 = insertvalue { ptr, i32 } %12, i32 %11, 1, !dbg !341
  resume { ptr, i32 } %13, !dbg !341
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr48drop_in_place$LT$alloc..ffi..c_str..NulError$GT$17h682863e19f693c2cE"(ptr align 8 %_1) unnamed_addr #1 !dbg !342 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !347, metadata !DIExpression()), !dbg !350
  call void @"_ZN4core3ptr46drop_in_place$LT$alloc..vec..Vec$LT$u8$GT$$GT$17hcaae4e6076dd3879E"(ptr align 8 %_1), !dbg !350
  ret void, !dbg !350
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr53drop_in_place$LT$alloc..raw_vec..RawVec$LT$u8$GT$$GT$17h2c2d0267d301b368E"(ptr align 8 %_1) unnamed_addr #1 !dbg !351 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !356, metadata !DIExpression()), !dbg !359
  call void @"_ZN77_$LT$alloc..raw_vec..RawVec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h619c8024965cf6dfE"(ptr align 8 %_1), !dbg !359
  ret void, !dbg !359
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr58drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u5d$$GT$$GT$17hce5f1c891576721cE"(ptr align 8 %_1) unnamed_addr #1 personality ptr @rust_eh_personality !dbg !360 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !365, metadata !DIExpression()), !dbg !368
  %1 = getelementptr inbounds { ptr, i64 }, ptr %_1, i32 0, i32 0, !dbg !368
  %_6.0 = load ptr, ptr %1, align 8, !dbg !368, !noundef !23
  %2 = getelementptr inbounds { ptr, i64 }, ptr %_1, i32 0, i32 1, !dbg !368
  %_6.1 = load i64, ptr %2, align 8, !dbg !368, !noundef !23
  br label %bb3, !dbg !368

bb3:                                              ; preds = %start
  call void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hb50fe12eb0519fc2E"(ptr align 8 %_1), !dbg !368
  ret void, !dbg !368

bb4:                                              ; No predecessors!
  invoke void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hb50fe12eb0519fc2E"(ptr align 8 %_1) #10
          to label %bb1 unwind label %terminate, !dbg !368

terminate:                                        ; preds = %bb4
  %3 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %4 = extractvalue { ptr, i32 } %3, 0
  %5 = extractvalue { ptr, i32 } %3, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #11, !dbg !368
  unreachable, !dbg !368

bb1:                                              ; preds = %bb4
  %6 = load ptr, ptr %0, align 8, !dbg !368, !noundef !23
  %7 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !368
  %8 = load i32, ptr %7, align 8, !dbg !368, !noundef !23
  %9 = insertvalue { ptr, i32 } poison, ptr %6, 0, !dbg !368
  %10 = insertvalue { ptr, i32 } %9, i32 %8, 1, !dbg !368
  resume { ptr, i32 } %10, !dbg !368
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h30fdc6659be5e2a3E"(ptr align 8 %_1) unnamed_addr #2 !dbg !369 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !373, metadata !DIExpression()), !dbg !376
  ret void, !dbg !376
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @_ZN4core4hint9black_box17h7ec2ae62ab1f6fccE(ptr %dummy) unnamed_addr #2 !dbg !377 {
start:
  %0 = alloca ptr, align 8
  %dummy.dbg.spill = alloca ptr, align 8
  store ptr %dummy, ptr %dummy.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !382, metadata !DIExpression()), !dbg !385
  store ptr %dummy, ptr %0, align 8, !dbg !386
  call void asm sideeffect "", "r,~{memory}"(ptr %0), !dbg !386, !srcloc !176
  %_0 = load ptr, ptr %0, align 8, !dbg !386, !noundef !23
  ret ptr %_0, !dbg !387
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, i64 } @"_ZN4core6result19Result$LT$T$C$E$GT$6unwrap17h1532fce67359e7e6E"(ptr align 8 %self, ptr align 8 %0) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !388 {
start:
  %1 = alloca { ptr, i32 }, align 8
  %t.dbg.spill = alloca { ptr, i64 }, align 8
  %e = alloca %"alloc::ffi::c_str::NulError", align 8
  call void @llvm.dbg.declare(metadata ptr %self, metadata !423, metadata !DIExpression()), !dbg !428
  call void @llvm.dbg.declare(metadata ptr %e, metadata !426, metadata !DIExpression()), !dbg !429
  %2 = load ptr, ptr %self, align 8, !dbg !430, !noundef !23
  %3 = ptrtoint ptr %2 to i64, !dbg !430
  %4 = icmp eq i64 %3, 0, !dbg !430
  %_2 = select i1 %4, i64 0, i64 1, !dbg !430
  %5 = icmp eq i64 %_2, 0, !dbg !431
  br i1 %5, label %bb3, label %bb1, !dbg !431

bb3:                                              ; preds = %start
  %6 = getelementptr inbounds %"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>::Ok", ptr %self, i32 0, i32 1, !dbg !432
  %7 = getelementptr inbounds { ptr, i64 }, ptr %6, i32 0, i32 0, !dbg !432
  %t.0 = load ptr, ptr %7, align 8, !dbg !432, !nonnull !23, !align !263, !noundef !23
  %8 = getelementptr inbounds { ptr, i64 }, ptr %6, i32 0, i32 1, !dbg !432
  %t.1 = load i64, ptr %8, align 8, !dbg !432, !noundef !23
  %9 = getelementptr inbounds { ptr, i64 }, ptr %t.dbg.spill, i32 0, i32 0, !dbg !432
  store ptr %t.0, ptr %9, align 8, !dbg !432
  %10 = getelementptr inbounds { ptr, i64 }, ptr %t.dbg.spill, i32 0, i32 1, !dbg !432
  store i64 %t.1, ptr %10, align 8, !dbg !432
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !424, metadata !DIExpression()), !dbg !433
  %11 = insertvalue { ptr, i64 } poison, ptr %t.0, 0, !dbg !434
  %12 = insertvalue { ptr, i64 } %11, i64 %t.1, 1, !dbg !434
  ret { ptr, i64 } %12, !dbg !434

bb1:                                              ; preds = %start
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %e, ptr align 8 %self, i64 32, i1 false), !dbg !435
  invoke void @_ZN4core6result13unwrap_failed17h33339fab97dc5db7E(ptr align 1 @alloc_00ae4b301f7fab8ac9617c03fcbd7274, i64 43, ptr align 1 %e, ptr align 8 @vtable.1, ptr align 8 %0) #12
          to label %unreachable unwind label %cleanup, !dbg !436

bb4:                                              ; preds = %cleanup
  invoke void @"_ZN4core3ptr48drop_in_place$LT$alloc..ffi..c_str..NulError$GT$17h682863e19f693c2cE"(ptr align 8 %e) #10
          to label %bb5 unwind label %terminate, !dbg !437

cleanup:                                          ; preds = %bb1
  %13 = landingpad { ptr, i32 }
          cleanup
  %14 = extractvalue { ptr, i32 } %13, 0
  %15 = extractvalue { ptr, i32 } %13, 1
  %16 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 0
  store ptr %14, ptr %16, align 8
  %17 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1
  store i32 %15, ptr %17, align 8
  br label %bb4

unreachable:                                      ; preds = %bb1
  unreachable

terminate:                                        ; preds = %bb4
  %18 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %19 = extractvalue { ptr, i32 } %18, 0
  %20 = extractvalue { ptr, i32 } %18, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #11, !dbg !438
  unreachable, !dbg !438

bb5:                                              ; preds = %bb4
  %21 = load ptr, ptr %1, align 8, !dbg !438, !noundef !23
  %22 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1, !dbg !438
  %23 = load i32, ptr %22, align 8, !dbg !438, !noundef !23
  %24 = insertvalue { ptr, i32 } poison, ptr %21, 0, !dbg !438
  %25 = insertvalue { ptr, i32 } %24, i32 %23, 1, !dbg !438
  resume { ptr, i32 } %25, !dbg !438

bb2:                                              ; No predecessors!
  unreachable, !dbg !430
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17hde5ab289925a80afE"() unnamed_addr #2 !dbg !439 {
start:
  %_1.dbg.spill = alloca {}, align 1
  %self.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !444, metadata !DIExpression()), !dbg !446
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !445, metadata !DIExpression()), !dbg !446
  ret i8 0, !dbg !447
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN5alloc3ffi5c_str7CString3new17hc4f1be777991c2a3E(ptr sret(%"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>") align 8 %_0, ptr align 1 %t.0, i64 %t.1) unnamed_addr #1 !dbg !448 {
start:
  %t.dbg.spill = alloca { ptr, i64 }, align 8
  %0 = getelementptr inbounds { ptr, i64 }, ptr %t.dbg.spill, i32 0, i32 0
  store ptr %t.0, ptr %0, align 8
  %1 = getelementptr inbounds { ptr, i64 }, ptr %t.dbg.spill, i32 0, i32 1
  store i64 %t.1, ptr %1, align 8
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !456, metadata !DIExpression()), !dbg !457
  call void @"_ZN72_$LT$$RF$str$u20$as$u20$alloc..ffi..c_str..CString..new..SpecNewImpl$GT$13spec_new_impl17h881cfc9fee206543E"(ptr sret(%"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>") align 8 %_0, ptr align 1 %t.0, i64 %t.1), !dbg !458
  ret void, !dbg !459
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17hf9da7526b1b3eb3bE"(ptr sret(%"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>") align 8 %_0, ptr align 8 %self) unnamed_addr #1 !dbg !460 {
start:
  %ptr.dbg.spill10 = alloca ptr, align 8
  %ptr.dbg.spill9 = alloca ptr, align 8
  %ptr.dbg.spill = alloca ptr, align 8
  %self.dbg.spill8 = alloca ptr, align 8
  %size.dbg.spill = alloca i64, align 8
  %rhs.dbg.spill = alloca i64, align 8
  %self.dbg.spill6 = alloca i64, align 8
  %align.dbg.spill = alloca i64, align 8
  %self.dbg.spill5 = alloca %"core::marker::PhantomData<u8>", align 1
  %self.dbg.spill4 = alloca %"core::marker::PhantomData<u8>", align 1
  %self.dbg.spill3 = alloca %"core::marker::PhantomData<u8>", align 1
  %self.dbg.spill = alloca ptr, align 8
  %self2 = alloca ptr, align 8
  %self1 = alloca ptr, align 8
  %_11 = alloca ptr, align 8
  %_10 = alloca { ptr, { i64, i64 } }, align 8
  %layout = alloca { i64, i64 }, align 8
  %_2 = alloca i8, align 1
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !494, metadata !DIExpression()), !dbg !501
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !499, metadata !DIExpression()), !dbg !502
  call void @llvm.dbg.declare(metadata ptr %self1, metadata !503, metadata !DIExpression()), !dbg !511
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !523, metadata !DIExpression()), !dbg !534
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !536, metadata !DIExpression()), !dbg !540
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !542, metadata !DIExpression()), !dbg !548
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !550, metadata !DIExpression()), !dbg !553
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !542, metadata !DIExpression()), !dbg !548
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill4, metadata !523, metadata !DIExpression()), !dbg !534
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill4, metadata !536, metadata !DIExpression()), !dbg !540
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill5, metadata !521, metadata !DIExpression()), !dbg !555
  br i1 false, label %bb1, label %bb2, !dbg !556

bb2:                                              ; preds = %start
  %0 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !557
  %_4 = load i64, ptr %0, align 8, !dbg !557, !noundef !23
  %_3 = icmp eq i64 %_4, 0, !dbg !557
  %1 = zext i1 %_3 to i8, !dbg !556
  store i8 %1, ptr %_2, align 1, !dbg !556
  br label %bb3, !dbg !556

bb1:                                              ; preds = %start
  store i8 1, ptr %_2, align 1, !dbg !556
  br label %bb3, !dbg !556

bb3:                                              ; preds = %bb1, %bb2
  %2 = load i8, ptr %_2, align 1, !dbg !556, !range !558, !noundef !23
  %3 = trunc i8 %2 to i1, !dbg !556
  br i1 %3, label %bb4, label %bb5, !dbg !556

bb5:                                              ; preds = %bb3
  store i64 1, ptr %align.dbg.spill, align 8, !dbg !559
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !495, metadata !DIExpression()), !dbg !566
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !567, metadata !DIExpression()), !dbg !575
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !577, metadata !DIExpression()), !dbg !584
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !586, metadata !DIExpression()), !dbg !595
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !598, metadata !DIExpression()), !dbg !609
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !611, metadata !DIExpression()), !dbg !617
  store i64 1, ptr %self.dbg.spill6, align 8, !dbg !619
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill6, metadata !622, metadata !DIExpression()), !dbg !629
  %4 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !631
  %rhs = load i64, ptr %4, align 8, !dbg !631, !noundef !23
  store i64 %rhs, ptr %rhs.dbg.spill, align 8, !dbg !631
  call void @llvm.dbg.declare(metadata ptr %rhs.dbg.spill, metadata !628, metadata !DIExpression()), !dbg !629
  %size = mul nuw i64 1, %rhs, !dbg !629
  store i64 %size, ptr %size.dbg.spill, align 8, !dbg !629
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !497, metadata !DIExpression()), !dbg !632
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !574, metadata !DIExpression()), !dbg !633
  %5 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !634
  store i64 %size, ptr %5, align 8, !dbg !634
  store i64 1, ptr %layout, align 8, !dbg !634
  %self7 = load ptr, ptr %self, align 8, !dbg !635, !nonnull !23, !noundef !23
  store ptr %self7, ptr %self.dbg.spill8, align 8, !dbg !635
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !521, metadata !DIExpression()), !dbg !555
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !636, metadata !DIExpression()), !dbg !642
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !644, metadata !DIExpression()), !dbg !647
  store ptr %self7, ptr %ptr.dbg.spill, align 8, !dbg !649
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !650, metadata !DIExpression()), !dbg !656
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !658, metadata !DIExpression()), !dbg !666
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !669, metadata !DIExpression()), !dbg !677
  store ptr %self7, ptr %self1, align 8, !dbg !679
  %_20 = load ptr, ptr %self1, align 8, !dbg !680, !noundef !23
  store ptr %_20, ptr %ptr.dbg.spill9, align 8, !dbg !680
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !681, metadata !DIExpression()), !dbg !687
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !689, metadata !DIExpression()), !dbg !692
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !694, metadata !DIExpression()), !dbg !698
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !701, metadata !DIExpression()), !dbg !704
  store ptr %_20, ptr %self2, align 8, !dbg !706
  %_25 = load ptr, ptr %self2, align 8, !dbg !707, !noundef !23
  store ptr %_25, ptr %ptr.dbg.spill10, align 8, !dbg !707
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill10, metadata !708, metadata !DIExpression()), !dbg !711
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill10, metadata !713, metadata !DIExpression()), !dbg !717
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill10, metadata !720, metadata !DIExpression()), !dbg !723
  store ptr %_25, ptr %_11, align 8, !dbg !725
  %6 = load ptr, ptr %_11, align 8, !dbg !726, !nonnull !23, !noundef !23
  store ptr %6, ptr %_10, align 8, !dbg !726
  %7 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !726
  %8 = load i64, ptr %7, align 8, !dbg !726, !range !727, !noundef !23
  %9 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !726
  %10 = load i64, ptr %9, align 8, !dbg !726, !noundef !23
  %11 = getelementptr inbounds { ptr, { i64, i64 } }, ptr %_10, i32 0, i32 1, !dbg !726
  %12 = getelementptr inbounds { i64, i64 }, ptr %11, i32 0, i32 0, !dbg !726
  store i64 %8, ptr %12, align 8, !dbg !726
  %13 = getelementptr inbounds { i64, i64 }, ptr %11, i32 0, i32 1, !dbg !726
  store i64 %10, ptr %13, align 8, !dbg !726
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_10, i64 24, i1 false), !dbg !728
  br label %bb6, !dbg !729

bb4:                                              ; preds = %bb3
  %14 = getelementptr inbounds %"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", ptr %_0, i32 0, i32 1, !dbg !730
  store i64 0, ptr %14, align 8, !dbg !730
  br label %bb6, !dbg !729

bb6:                                              ; preds = %bb4, %bb5
  ret void, !dbg !731
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h4c9d41c6b1af94ecE"(ptr align 1 %self, ptr %ptr, i64 %layout.0, i64 %layout.1) unnamed_addr #2 !dbg !732 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !739, metadata !DIExpression()), !dbg !742
  store ptr %ptr, ptr %ptr.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !740, metadata !DIExpression()), !dbg !743
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !744, metadata !DIExpression()), !dbg !747
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0
  store i64 %layout.0, ptr %0, align 8
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1
  store i64 %layout.1, ptr %1, align 8
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !741, metadata !DIExpression()), !dbg !749
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !750, metadata !DIExpression()), !dbg !758
  %2 = icmp eq i64 %layout.1, 0, !dbg !760
  br i1 %2, label %bb2, label %bb1, !dbg !760

bb2:                                              ; preds = %start
  br label %bb3, !dbg !761

bb1:                                              ; preds = %start
  store ptr %ptr, ptr %ptr.dbg.spill1, align 8, !dbg !762
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill1, metadata !763, metadata !DIExpression()), !dbg !769
  store i64 %layout.1, ptr %layout.dbg.spill2, align 8, !dbg !771
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill2, metadata !768, metadata !DIExpression()), !dbg !772
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill3, align 8, !dbg !771
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill3, metadata !773, metadata !DIExpression()), !dbg !776
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill4, align 8, !dbg !771
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill4, metadata !778, metadata !DIExpression()), !dbg !782
  store i64 %layout.0, ptr %layout.dbg.spill5, align 8, !dbg !771
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !768, metadata !DIExpression()), !dbg !772
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill6, align 8, !dbg !771
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill6, metadata !773, metadata !DIExpression()), !dbg !776
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill7, align 8, !dbg !771
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill7, metadata !778, metadata !DIExpression()), !dbg !782
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !784, metadata !DIExpression()), !dbg !790
  store i64 %layout.0, ptr %_8, align 8, !dbg !792
  %_9 = load i64, ptr %_8, align 8, !dbg !792, !range !727, !noundef !23
  %_10 = icmp uge i64 %_9, 1, !dbg !792
  %_11 = icmp ule i64 %_9, -9223372036854775808, !dbg !792
  %_12 = and i1 %_10, %_11, !dbg !792
  call void @llvm.assume(i1 %_12), !dbg !792
  call void @__rust_dealloc(ptr %ptr, i64 %layout.1, i64 %_9) #13, !dbg !793
  br label %bb3, !dbg !761

bb3:                                              ; preds = %bb1, %bb2
  ret void, !dbg !794
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN68_$LT$alloc..ffi..c_str..CString$u20$as$u20$core..ops..drop..Drop$GT$4drop17hba3fcd203fc75609E"(ptr align 8 %self) unnamed_addr #2 !dbg !795 {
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
  store i64 0, ptr %index.dbg.spill, align 8, !dbg !802
  call void @llvm.dbg.declare(metadata ptr %index.dbg.spill, metadata !817, metadata !DIExpression()), !dbg !802
  store i64 0, ptr %self.dbg.spill, align 8, !dbg !821
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !833, metadata !DIExpression()), !dbg !821
  store i64 0, ptr %this.dbg.spill, align 8, !dbg !838
  call void @llvm.dbg.declare(metadata ptr %this.dbg.spill, metadata !835, metadata !DIExpression()), !dbg !838
  store i64 0, ptr %this.dbg.spill1, align 8, !dbg !839
  call void @llvm.dbg.declare(metadata ptr %this.dbg.spill1, metadata !846, metadata !DIExpression()), !dbg !839
  store i64 0, ptr %count.dbg.spill, align 8, !dbg !850
  call void @llvm.dbg.declare(metadata ptr %count.dbg.spill, metadata !856, metadata !DIExpression()), !dbg !850
  store ptr %self, ptr %self.dbg.spill2, align 8, !dbg !850
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !801, metadata !DIExpression()), !dbg !858
  %0 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 0, !dbg !859
  %_2.0 = load ptr, ptr %0, align 8, !dbg !859, !nonnull !23, !align !263, !noundef !23
  %1 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !859
  %_2.1 = load i64, ptr %1, align 8, !dbg !859, !noundef !23
  %2 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill3, i32 0, i32 0, !dbg !859
  store ptr %_2.0, ptr %2, align 8, !dbg !859
  %3 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill3, i32 0, i32 1, !dbg !859
  store i64 %_2.1, ptr %3, align 8, !dbg !859
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !812, metadata !DIExpression()), !dbg !860
  %4 = getelementptr inbounds { ptr, i64 }, ptr %slice.dbg.spill, i32 0, i32 0, !dbg !861
  store ptr %_2.0, ptr %4, align 8, !dbg !861
  %5 = getelementptr inbounds { ptr, i64 }, ptr %slice.dbg.spill, i32 0, i32 1, !dbg !861
  store i64 %_2.1, ptr %5, align 8, !dbg !861
  call void @llvm.dbg.declare(metadata ptr %slice.dbg.spill, metadata !834, metadata !DIExpression()), !dbg !862
  call void @llvm.dbg.declare(metadata ptr %slice.dbg.spill, metadata !847, metadata !DIExpression()), !dbg !839
  call void @llvm.dbg.declare(metadata ptr %slice.dbg.spill, metadata !863, metadata !DIExpression()), !dbg !869
  call void @llvm.dbg.declare(metadata ptr %slice.dbg.spill, metadata !871, metadata !DIExpression()), !dbg !876
  store ptr %_2.0, ptr %self.dbg.spill4, align 8, !dbg !878
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill4, metadata !855, metadata !DIExpression()), !dbg !879
  %_4 = getelementptr inbounds i8, ptr %_2.0, i64 0, !dbg !880
  store i8 0, ptr %_4, align 1, !dbg !881
  ret void, !dbg !882
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, i64 } @"_ZN70_$LT$alloc..ffi..c_str..CString$u20$as$u20$core..ops..deref..Deref$GT$5deref17h4d4cbdd8a89f12bcE"(ptr align 8 %self) unnamed_addr #2 !dbg !883 {
start:
  %bytes.dbg.spill = alloca { ptr, i64 }, align 8
  %self.dbg.spill = alloca ptr, align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !889, metadata !DIExpression()), !dbg !890
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !891, metadata !DIExpression()), !dbg !901
  %0 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 0, !dbg !903
  %_2.0 = load ptr, ptr %0, align 8, !dbg !903, !nonnull !23, !align !263, !noundef !23
  %1 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !903
  %_2.1 = load i64, ptr %1, align 8, !dbg !903, !noundef !23
  %2 = getelementptr inbounds { ptr, i64 }, ptr %bytes.dbg.spill, i32 0, i32 0, !dbg !903
  store ptr %_2.0, ptr %2, align 8, !dbg !903
  %3 = getelementptr inbounds { ptr, i64 }, ptr %bytes.dbg.spill, i32 0, i32 1, !dbg !903
  store i64 %_2.1, ptr %3, align 8, !dbg !903
  call void @llvm.dbg.declare(metadata ptr %bytes.dbg.spill, metadata !904, metadata !DIExpression()), !dbg !910
  call void @llvm.dbg.declare(metadata ptr %bytes.dbg.spill, metadata !912, metadata !DIExpression()), !dbg !917
  call void @llvm.dbg.declare(metadata ptr %bytes.dbg.spill, metadata !919, metadata !DIExpression()), !dbg !924
  %4 = insertvalue { ptr, i64 } poison, ptr %_2.0, 0, !dbg !926
  %5 = insertvalue { ptr, i64 } %4, i64 %_2.1, 1, !dbg !926
  ret { ptr, i64 } %5, !dbg !926
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN70_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hd88b4a51abe69151E"(ptr align 8 %self) unnamed_addr #1 !dbg !927 {
start:
  %data_address.dbg.spill = alloca ptr, align 8
  %len.dbg.spill = alloca i64, align 8
  %data.dbg.spill = alloca ptr, align 8
  %self.dbg.spill3 = alloca ptr, align 8
  %self.dbg.spill1 = alloca %"core::marker::PhantomData<u8>", align 1
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  %_10 = alloca { ptr, i64 }, align 8
  %_9 = alloca %"core::ptr::metadata::PtrRepr<[u8]>", align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !934, metadata !DIExpression()), !dbg !935
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !936, metadata !DIExpression()), !dbg !942
  %0 = load ptr, ptr %self.dbg.spill, align 8, !nonnull !23, !align !944, !noundef !23
  store ptr %0, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !945, metadata !DIExpression()), !dbg !951
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill1, metadata !953, metadata !DIExpression()), !dbg !956
  %self2 = load ptr, ptr %self, align 8, !dbg !958, !nonnull !23, !noundef !23
  store ptr %self2, ptr %self.dbg.spill3, align 8, !dbg !958
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !953, metadata !DIExpression()), !dbg !956
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !959, metadata !DIExpression()), !dbg !962
  store ptr %self2, ptr %data.dbg.spill, align 8, !dbg !964
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !965, metadata !DIExpression()), !dbg !971
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !973, metadata !DIExpression()), !dbg !981
  %1 = getelementptr inbounds %"alloc::vec::Vec<u8>", ptr %self, i32 0, i32 1, !dbg !983
  %len = load i64, ptr %1, align 8, !dbg !983, !noundef !23
  store i64 %len, ptr %len.dbg.spill, align 8, !dbg !983
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !970, metadata !DIExpression()), !dbg !984
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !985, metadata !DIExpression()), !dbg !993
  store ptr %self2, ptr %data_address.dbg.spill, align 8, !dbg !995
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill, metadata !992, metadata !DIExpression()), !dbg !996
  store ptr %self2, ptr %_10, align 8, !dbg !997
  %2 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 1, !dbg !997
  store i64 %len, ptr %2, align 8, !dbg !997
  %3 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 0, !dbg !998
  %4 = load ptr, ptr %3, align 8, !dbg !998, !noundef !23
  %5 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 1, !dbg !998
  %6 = load i64, ptr %5, align 8, !dbg !998, !noundef !23
  %7 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 0, !dbg !998
  store ptr %4, ptr %7, align 8, !dbg !998
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 1, !dbg !998
  store i64 %6, ptr %8, align 8, !dbg !998
  %9 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 0, !dbg !998
  %_2.0 = load ptr, ptr %9, align 8, !dbg !998, !noundef !23
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 1, !dbg !998
  %_2.1 = load i64, ptr %10, align 8, !dbg !998, !noundef !23
  ret void, !dbg !999
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hb50fe12eb0519fc2E"(ptr align 8 %self) unnamed_addr #2 !dbg !1000 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1008, metadata !DIExpression()), !dbg !1021
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !1019, metadata !DIExpression()), !dbg !1022
  store ptr %layout, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1023, metadata !DIExpression()), !dbg !1026
  call void @llvm.dbg.declare(metadata ptr %self1, metadata !1028, metadata !DIExpression()), !dbg !1031
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1040, metadata !DIExpression()), !dbg !1043
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1045, metadata !DIExpression()), !dbg !1048
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1050, metadata !DIExpression()), !dbg !1053
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1045, metadata !DIExpression()), !dbg !1048
  call void @llvm.dbg.declare(metadata ptr %unique.dbg.spill, metadata !1040, metadata !DIExpression()), !dbg !1043
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1009, metadata !DIExpression()), !dbg !1055
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1056, metadata !DIExpression()), !dbg !1062
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1038, metadata !DIExpression()), !dbg !1064
  %2 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 0, !dbg !1065
  %ptr.0 = load ptr, ptr %2, align 8, !dbg !1065, !nonnull !23, !noundef !23
  %3 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !1065
  %ptr.1 = load i64, ptr %3, align 8, !dbg !1065, !noundef !23
  %4 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill3, i32 0, i32 0, !dbg !1065
  store ptr %ptr.0, ptr %4, align 8, !dbg !1065
  %5 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill3, i32 0, i32 1, !dbg !1065
  store i64 %ptr.1, ptr %5, align 8, !dbg !1065
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1009, metadata !DIExpression()), !dbg !1055
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1056, metadata !DIExpression()), !dbg !1062
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1066, metadata !DIExpression()), !dbg !1072
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1038, metadata !DIExpression()), !dbg !1064
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1074, metadata !DIExpression()), !dbg !1080
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1082, metadata !DIExpression()), !dbg !1085
  %6 = getelementptr inbounds { ptr, i64 }, ptr %t.dbg.spill, i32 0, i32 0, !dbg !1087
  store ptr %ptr.0, ptr %6, align 8, !dbg !1087
  %7 = getelementptr inbounds { ptr, i64 }, ptr %t.dbg.spill, i32 0, i32 1, !dbg !1087
  store i64 %ptr.1, ptr %7, align 8, !dbg !1087
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1088, metadata !DIExpression()), !dbg !1097
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1099, metadata !DIExpression()), !dbg !1104
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1106, metadata !DIExpression()), !dbg !1109
  %8 = mul nsw i64 %ptr.1, 1, !dbg !1111
  store i64 %8, ptr %1, align 8, !dbg !1111
  %_10 = load i64, ptr %1, align 8, !dbg !1111, !noundef !23
  %9 = mul nsw i64 %ptr.1, 1, !dbg !1112
  store i64 1, ptr %0, align 8, !dbg !1112
  %_11 = load i64, ptr %0, align 8, !dbg !1112, !noundef !23
  store i64 %_10, ptr %size.dbg.spill, align 8, !dbg !1113
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1094, metadata !DIExpression()), !dbg !1114
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1115, metadata !DIExpression()), !dbg !1119
  store i64 %_11, ptr %align.dbg.spill, align 8, !dbg !1113
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1096, metadata !DIExpression()), !dbg !1121
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1118, metadata !DIExpression()), !dbg !1122
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1123, metadata !DIExpression()), !dbg !1126
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1128, metadata !DIExpression()), !dbg !1132
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1135, metadata !DIExpression()), !dbg !1139
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1141, metadata !DIExpression()), !dbg !1145
  %10 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1147
  store i64 %_10, ptr %10, align 8, !dbg !1147
  store i64 %_11, ptr %layout, align 8, !dbg !1147
  %11 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1148
  %_5 = load i64, ptr %11, align 8, !dbg !1148, !noundef !23
  %12 = icmp eq i64 %_5, 0, !dbg !1149
  br i1 %12, label %bb3, label %bb1, !dbg !1149

bb3:                                              ; preds = %start
  br label %bb4, !dbg !1150

bb1:                                              ; preds = %start
  store ptr %ptr.0, ptr %ptr.dbg.spill4, align 8, !dbg !1151
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1152, metadata !DIExpression()), !dbg !1155
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1157, metadata !DIExpression()), !dbg !1161
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1164, metadata !DIExpression()), !dbg !1167
  store ptr %ptr.0, ptr %self1, align 8, !dbg !1169
  %_22 = load ptr, ptr %self1, align 8, !dbg !1170, !noundef !23
  store ptr %_22, ptr %ptr.dbg.spill5, align 8, !dbg !1170
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1171, metadata !DIExpression()), !dbg !1174
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1176, metadata !DIExpression()), !dbg !1179
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1181, metadata !DIExpression()), !dbg !1185
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1188, metadata !DIExpression()), !dbg !1191
  store ptr %_22, ptr %unique, align 8, !dbg !1193
  %_27 = load ptr, ptr %unique, align 8, !dbg !1194, !noundef !23
  store ptr %_27, ptr %ptr.dbg.spill6, align 8, !dbg !1194
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1195, metadata !DIExpression()), !dbg !1198
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1200, metadata !DIExpression()), !dbg !1204
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1207, metadata !DIExpression()), !dbg !1210
  store ptr %_27, ptr %_8, align 8, !dbg !1212
  %13 = load ptr, ptr %_8, align 8, !dbg !1213, !nonnull !23, !noundef !23
  %14 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !1213
  %15 = load i64, ptr %14, align 8, !dbg !1213, !range !727, !noundef !23
  %16 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1213
  %17 = load i64, ptr %16, align 8, !dbg !1213, !noundef !23
  call void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h4c9d41c6b1af94ecE"(ptr align 1 %self, ptr %13, i64 %15, i64 %17), !dbg !1213
  br label %bb4, !dbg !1150

bb4:                                              ; preds = %bb1, %bb3
  ret void, !dbg !1214
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN77_$LT$alloc..raw_vec..RawVec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h619c8024965cf6dfE"(ptr align 8 %self) unnamed_addr #1 !dbg !1215 {
start:
  %layout.dbg.spill = alloca { i64, i64 }, align 8
  %ptr.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  %_2 = alloca %"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1221, metadata !DIExpression()), !dbg !1225
  call void @"_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17hf9da7526b1b3eb3bE"(ptr sret(%"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>") align 8 %_2, ptr align 8 %self), !dbg !1226
  %0 = getelementptr inbounds %"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", ptr %_2, i32 0, i32 1, !dbg !1227
  %1 = load i64, ptr %0, align 8, !dbg !1227, !range !1228, !noundef !23
  %2 = icmp eq i64 %1, 0, !dbg !1227
  %_4 = select i1 %2, i64 0, i64 1, !dbg !1227
  %3 = icmp eq i64 %_4, 1, !dbg !1227
  br i1 %3, label %bb2, label %bb4, !dbg !1227

bb2:                                              ; preds = %start
  %ptr = load ptr, ptr %_2, align 8, !dbg !1229, !nonnull !23, !noundef !23
  store ptr %ptr, ptr %ptr.dbg.spill, align 8, !dbg !1229
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1222, metadata !DIExpression()), !dbg !1229
  %4 = getelementptr inbounds { ptr, { i64, i64 } }, ptr %_2, i32 0, i32 1, !dbg !1230
  %5 = getelementptr inbounds { i64, i64 }, ptr %4, i32 0, i32 0, !dbg !1230
  %layout.0 = load i64, ptr %5, align 8, !dbg !1230, !range !727, !noundef !23
  %6 = getelementptr inbounds { i64, i64 }, ptr %4, i32 0, i32 1, !dbg !1230
  %layout.1 = load i64, ptr %6, align 8, !dbg !1230, !noundef !23
  %7 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0, !dbg !1230
  store i64 %layout.0, ptr %7, align 8, !dbg !1230
  %8 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1, !dbg !1230
  store i64 %layout.1, ptr %8, align 8, !dbg !1230
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !1224, metadata !DIExpression()), !dbg !1230
  call void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h4c9d41c6b1af94ecE"(ptr align 1 %self, ptr %ptr, i64 %layout.0, i64 %layout.1), !dbg !1231
  br label %bb4, !dbg !1232

bb4:                                              ; preds = %bb2, %start
  ret void, !dbg !1233
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN35b18_getenv_pointer_return_not_alloc4main17h94a0a0a440d1b7f6E() unnamed_addr #1 personality ptr @rust_eh_personality !dbg !1234 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_2 = alloca %"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>", align 8
  %name = alloca { ptr, i64 }, align 8
  call void @llvm.dbg.declare(metadata ptr %name, metadata !1238, metadata !DIExpression()), !dbg !1240
  call void @_ZN5alloc3ffi5c_str7CString3new17hc4f1be777991c2a3E(ptr sret(%"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>") align 8 %_2, ptr align 1 @alloc_0961b107d08cfdc5d889c0427a765b76, i64 4), !dbg !1241
  %1 = call { ptr, i64 } @"_ZN4core6result19Result$LT$T$C$E$GT$6unwrap17h1532fce67359e7e6E"(ptr align 8 %_2, ptr align 8 @alloc_034f75c6803526516e493aa7489acbda), !dbg !1241
  store { ptr, i64 } %1, ptr %name, align 8, !dbg !1241
  %2 = invoke { ptr, i64 } @"_ZN70_$LT$alloc..ffi..c_str..CString$u20$as$u20$core..ops..deref..Deref$GT$5deref17h4d4cbdd8a89f12bcE"(ptr align 8 %name)
          to label %bb3 unwind label %cleanup, !dbg !1242

bb8:                                              ; preds = %cleanup
  invoke void @"_ZN4core3ptr47drop_in_place$LT$alloc..ffi..c_str..CString$GT$17hc57fca5ed0d82878E"(ptr align 8 %name) #10
          to label %bb9 unwind label %terminate, !dbg !1243

cleanup:                                          ; preds = %bb5, %bb4, %bb3, %start
  %3 = landingpad { ptr, i32 }
          cleanup
  %4 = extractvalue { ptr, i32 } %3, 0
  %5 = extractvalue { ptr, i32 } %3, 1
  %6 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 0
  store ptr %4, ptr %6, align 8
  %7 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1
  store i32 %5, ptr %7, align 8
  br label %bb8

bb3:                                              ; preds = %start
  %_7.0 = extractvalue { ptr, i64 } %2, 0, !dbg !1242
  %_7.1 = extractvalue { ptr, i64 } %2, 1, !dbg !1242
  %_5 = invoke ptr @_ZN4core3ffi5c_str4CStr6as_ptr17hdf34f5b0d70248d8E(ptr align 1 %_7.0, i64 %_7.1)
          to label %bb4 unwind label %cleanup, !dbg !1242

bb4:                                              ; preds = %bb3
  %_4 = invoke ptr @getenv(ptr %_5)
          to label %bb5 unwind label %cleanup, !dbg !1244

bb5:                                              ; preds = %bb4
  %_3 = invoke ptr @_ZN4core4hint9black_box17h7ec2ae62ab1f6fccE(ptr %_4)
          to label %bb6 unwind label %cleanup, !dbg !1245

bb6:                                              ; preds = %bb5
  call void @"_ZN4core3ptr47drop_in_place$LT$alloc..ffi..c_str..CString$GT$17hc57fca5ed0d82878E"(ptr align 8 %name), !dbg !1243
  ret void, !dbg !1246

terminate:                                        ; preds = %bb8
  %8 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %9 = extractvalue { ptr, i32 } %8, 0
  %10 = extractvalue { ptr, i32 } %8, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #11, !dbg !1247
  unreachable, !dbg !1247

bb9:                                              ; preds = %bb8
  %11 = load ptr, ptr %0, align 8, !dbg !1247, !noundef !23
  %12 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !1247
  %13 = load i32, ptr %12, align 8, !dbg !1247, !noundef !23
  %14 = insertvalue { ptr, i32 } poison, ptr %11, 0, !dbg !1247
  %15 = insertvalue { ptr, i32 } %14, i32 %13, 1, !dbg !1247
  resume { ptr, i32 } %15, !dbg !1247
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #3

; Function Attrs: nonlazybind uwtable
declare i64 @_ZN3std2rt19lang_start_internal17h7a7eedd630d50e0eE(ptr align 1, ptr align 8, i64, ptr, i8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #1

; Function Attrs: cold noinline noreturn nounwind nonlazybind uwtable
declare void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() unnamed_addr #4

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #5

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN64_$LT$alloc..ffi..c_str..NulError$u20$as$u20$core..fmt..Debug$GT$3fmt17hfa3fe58b0da03993E"(ptr align 8, ptr align 8) unnamed_addr #1

; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_ZN4core6result13unwrap_failed17h33339fab97dc5db7E(ptr align 1, i64, ptr align 1, ptr align 8, ptr align 8) unnamed_addr #6

; Function Attrs: nonlazybind uwtable
declare void @"_ZN72_$LT$$RF$str$u20$as$u20$alloc..ffi..c_str..CString..new..SpecNewImpl$GT$13spec_new_impl17h881cfc9fee206543E"(ptr sret(%"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>") align 8, ptr align 1, i64) unnamed_addr #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite)
declare void @llvm.assume(i1 noundef) #7

; Function Attrs: nounwind nonlazybind allockind("free") uwtable
declare void @__rust_dealloc(ptr allocptr, i64, i64) unnamed_addr #8

; Function Attrs: nonlazybind uwtable
declare ptr @getenv(ptr) unnamed_addr #1

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #9 {
top:
  %2 = load volatile i8, ptr @__rustc_debug_gdb_scripts_section__, align 1
  %3 = sext i32 %0 to i64
  %4 = call i64 @_ZN3std2rt10lang_start17h98a6efca61649f1fE(ptr @_ZN35b18_getenv_pointer_return_not_alloc4main17h94a0a0a440d1b7f6E, i64 %3, ptr %1, i8 0)
  %5 = trunc i64 %4 to i32
  ret i32 %5
}

attributes #0 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { cold noinline noreturn nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #5 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #6 = { cold noinline noreturn nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #7 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite) }
attributes #8 = { nounwind nonlazybind allockind("free") uwtable "alloc-family"="__rust_alloc" "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #9 = { nonlazybind "target-cpu"="x86-64" }
attributes #10 = { noinline }
attributes #11 = { noinline noreturn nounwind }
attributes #12 = { noreturn }
attributes #13 = { nounwind }

!llvm.module.flags = !{!71, !72, !73, !74, !75}
!llvm.ident = !{!76}
!llvm.dbg.cu = !{!77}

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
!25 = distinct !DIGlobalVariable(name: "<alloc::ffi::c_str::NulError as core::fmt::Debug>::{vtable}", scope: null, file: !2, type: !26, isLocal: true, isDefinition: true)
!26 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "<alloc::ffi::c_str::NulError as core::fmt::Debug>::{vtable_type}", file: !2, size: 256, align: 64, flags: DIFlagArtificial, elements: !27, vtableHolder: !32, templateParams: !23, identifier: "37458e2992b891afdfdea30919bf570c")
!27 = !{!28, !29, !30, !31}
!28 = !DIDerivedType(tag: DW_TAG_member, name: "drop_in_place", scope: !26, file: !2, baseType: !6, size: 64, align: 64)
!29 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !26, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!30 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !26, file: !2, baseType: !9, size: 64, align: 64, offset: 128)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "__method3", scope: !26, file: !2, baseType: !6, size: 64, align: 64, offset: 192)
!32 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NulError", scope: !33, file: !2, size: 256, align: 64, elements: !36, templateParams: !23, identifier: "57b79e9a6e948629e4b14dce24213cb6")
!33 = !DINamespace(name: "c_str", scope: !34)
!34 = !DINamespace(name: "ffi", scope: !35)
!35 = !DINamespace(name: "alloc", scope: null)
!36 = !{!37, !38}
!37 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !32, file: !2, baseType: !9, size: 64, align: 64, offset: 192)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !32, file: !2, baseType: !39, size: 192, align: 64)
!39 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec<u8, alloc::alloc::Global>", scope: !40, file: !2, size: 192, align: 64, elements: !41, templateParams: !68, identifier: "743f7d56f9ae89816a33cfc98125b0a9")
!40 = !DINamespace(name: "vec", scope: !35)
!41 = !{!42, !70}
!42 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !39, file: !2, baseType: !43, size: 128, align: 64)
!43 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "RawVec<u8, alloc::alloc::Global>", scope: !44, file: !2, size: 128, align: 64, elements: !45, templateParams: !68, identifier: "73c7dfeda5d19728c7779f6cb49a45e5")
!44 = !DINamespace(name: "raw_vec", scope: !35)
!45 = !{!46, !64, !65}
!46 = !DIDerivedType(tag: DW_TAG_member, name: "ptr", scope: !43, file: !2, baseType: !47, size: 64, align: 64)
!47 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<u8>", scope: !48, file: !2, size: 64, align: 64, elements: !51, templateParams: !59, identifier: "9f4a21bc1f200edf4d7a824b1100c8dd")
!48 = !DINamespace(name: "unique", scope: !49)
!49 = !DINamespace(name: "ptr", scope: !50)
!50 = !DINamespace(name: "core", scope: null)
!51 = !{!52, !61}
!52 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !47, file: !2, baseType: !53, size: 64, align: 64)
!53 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<u8>", scope: !54, file: !2, size: 64, align: 64, elements: !55, templateParams: !59, identifier: "90e58bc23055dca9c3925004006e86")
!54 = !DINamespace(name: "non_null", scope: !49)
!55 = !{!56}
!56 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !53, file: !2, baseType: !57, size: 64, align: 64)
!57 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const u8", baseType: !58, size: 64, align: 64, dwarfAddressSpace: 0)
!58 = !DIBasicType(name: "u8", size: 8, encoding: DW_ATE_unsigned)
!59 = !{!60}
!60 = !DITemplateTypeParameter(name: "T", type: !58)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !47, file: !2, baseType: !62, align: 8)
!62 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<u8>", scope: !63, file: !2, align: 8, elements: !23, templateParams: !59, identifier: "74c925ef05305f202bb19a00dc87a715")
!63 = !DINamespace(name: "marker", scope: !50)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "cap", scope: !43, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "alloc", scope: !43, file: !2, baseType: !66, align: 8)
!66 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Global", scope: !67, file: !2, align: 8, elements: !23, identifier: "88df75db01bbb9c13c65e01a4721ecc")
!67 = !DINamespace(name: "alloc", scope: !35)
!68 = !{!60, !69}
!69 = !DITemplateTypeParameter(name: "A", type: !66)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "len", scope: !39, file: !2, baseType: !9, size: 64, align: 64, offset: 128)
!71 = !{i32 8, !"PIC Level", i32 2}
!72 = !{i32 7, !"PIE Level", i32 2}
!73 = !{i32 2, !"RtLibUseGOT", i32 1}
!74 = !{i32 2, !"Dwarf Version", i32 4}
!75 = !{i32 2, !"Debug Info Version", i32 3}
!76 = !{!"rustc version 1.73.0-nightly (0d95f9132 2023-07-26)"}
!77 = distinct !DICompileUnit(language: DW_LANG_Rust, file: !78, producer: "clang LLVM (rustc version 1.73.0-nightly (0d95f9132 2023-07-26))", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !79, globals: !148, splitDebugInlining: false)
!78 = !DIFile(filename: "src/main.rs/@/5dzk2zr2vckmde1", directory: "/tmp/project")
!79 = !{!80}
!80 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "AlignmentEnum64", scope: !81, file: !2, baseType: !82, size: 64, align: 64, flags: DIFlagEnumClass, elements: !83)
!81 = !DINamespace(name: "alignment", scope: !49)
!82 = !DIBasicType(name: "u64", size: 64, encoding: DW_ATE_unsigned)
!83 = !{!84, !85, !86, !87, !88, !89, !90, !91, !92, !93, !94, !95, !96, !97, !98, !99, !100, !101, !102, !103, !104, !105, !106, !107, !108, !109, !110, !111, !112, !113, !114, !115, !116, !117, !118, !119, !120, !121, !122, !123, !124, !125, !126, !127, !128, !129, !130, !131, !132, !133, !134, !135, !136, !137, !138, !139, !140, !141, !142, !143, !144, !145, !146, !147}
!84 = !DIEnumerator(name: "_Align1Shl0", value: 1, isUnsigned: true)
!85 = !DIEnumerator(name: "_Align1Shl1", value: 2, isUnsigned: true)
!86 = !DIEnumerator(name: "_Align1Shl2", value: 4, isUnsigned: true)
!87 = !DIEnumerator(name: "_Align1Shl3", value: 8, isUnsigned: true)
!88 = !DIEnumerator(name: "_Align1Shl4", value: 16, isUnsigned: true)
!89 = !DIEnumerator(name: "_Align1Shl5", value: 32, isUnsigned: true)
!90 = !DIEnumerator(name: "_Align1Shl6", value: 64, isUnsigned: true)
!91 = !DIEnumerator(name: "_Align1Shl7", value: 128, isUnsigned: true)
!92 = !DIEnumerator(name: "_Align1Shl8", value: 256, isUnsigned: true)
!93 = !DIEnumerator(name: "_Align1Shl9", value: 512, isUnsigned: true)
!94 = !DIEnumerator(name: "_Align1Shl10", value: 1024, isUnsigned: true)
!95 = !DIEnumerator(name: "_Align1Shl11", value: 2048, isUnsigned: true)
!96 = !DIEnumerator(name: "_Align1Shl12", value: 4096, isUnsigned: true)
!97 = !DIEnumerator(name: "_Align1Shl13", value: 8192, isUnsigned: true)
!98 = !DIEnumerator(name: "_Align1Shl14", value: 16384, isUnsigned: true)
!99 = !DIEnumerator(name: "_Align1Shl15", value: 32768, isUnsigned: true)
!100 = !DIEnumerator(name: "_Align1Shl16", value: 65536, isUnsigned: true)
!101 = !DIEnumerator(name: "_Align1Shl17", value: 131072, isUnsigned: true)
!102 = !DIEnumerator(name: "_Align1Shl18", value: 262144, isUnsigned: true)
!103 = !DIEnumerator(name: "_Align1Shl19", value: 524288, isUnsigned: true)
!104 = !DIEnumerator(name: "_Align1Shl20", value: 1048576, isUnsigned: true)
!105 = !DIEnumerator(name: "_Align1Shl21", value: 2097152, isUnsigned: true)
!106 = !DIEnumerator(name: "_Align1Shl22", value: 4194304, isUnsigned: true)
!107 = !DIEnumerator(name: "_Align1Shl23", value: 8388608, isUnsigned: true)
!108 = !DIEnumerator(name: "_Align1Shl24", value: 16777216, isUnsigned: true)
!109 = !DIEnumerator(name: "_Align1Shl25", value: 33554432, isUnsigned: true)
!110 = !DIEnumerator(name: "_Align1Shl26", value: 67108864, isUnsigned: true)
!111 = !DIEnumerator(name: "_Align1Shl27", value: 134217728, isUnsigned: true)
!112 = !DIEnumerator(name: "_Align1Shl28", value: 268435456, isUnsigned: true)
!113 = !DIEnumerator(name: "_Align1Shl29", value: 536870912, isUnsigned: true)
!114 = !DIEnumerator(name: "_Align1Shl30", value: 1073741824, isUnsigned: true)
!115 = !DIEnumerator(name: "_Align1Shl31", value: 2147483648, isUnsigned: true)
!116 = !DIEnumerator(name: "_Align1Shl32", value: 4294967296, isUnsigned: true)
!117 = !DIEnumerator(name: "_Align1Shl33", value: 8589934592, isUnsigned: true)
!118 = !DIEnumerator(name: "_Align1Shl34", value: 17179869184, isUnsigned: true)
!119 = !DIEnumerator(name: "_Align1Shl35", value: 34359738368, isUnsigned: true)
!120 = !DIEnumerator(name: "_Align1Shl36", value: 68719476736, isUnsigned: true)
!121 = !DIEnumerator(name: "_Align1Shl37", value: 137438953472, isUnsigned: true)
!122 = !DIEnumerator(name: "_Align1Shl38", value: 274877906944, isUnsigned: true)
!123 = !DIEnumerator(name: "_Align1Shl39", value: 549755813888, isUnsigned: true)
!124 = !DIEnumerator(name: "_Align1Shl40", value: 1099511627776, isUnsigned: true)
!125 = !DIEnumerator(name: "_Align1Shl41", value: 2199023255552, isUnsigned: true)
!126 = !DIEnumerator(name: "_Align1Shl42", value: 4398046511104, isUnsigned: true)
!127 = !DIEnumerator(name: "_Align1Shl43", value: 8796093022208, isUnsigned: true)
!128 = !DIEnumerator(name: "_Align1Shl44", value: 17592186044416, isUnsigned: true)
!129 = !DIEnumerator(name: "_Align1Shl45", value: 35184372088832, isUnsigned: true)
!130 = !DIEnumerator(name: "_Align1Shl46", value: 70368744177664, isUnsigned: true)
!131 = !DIEnumerator(name: "_Align1Shl47", value: 140737488355328, isUnsigned: true)
!132 = !DIEnumerator(name: "_Align1Shl48", value: 281474976710656, isUnsigned: true)
!133 = !DIEnumerator(name: "_Align1Shl49", value: 562949953421312, isUnsigned: true)
!134 = !DIEnumerator(name: "_Align1Shl50", value: 1125899906842624, isUnsigned: true)
!135 = !DIEnumerator(name: "_Align1Shl51", value: 2251799813685248, isUnsigned: true)
!136 = !DIEnumerator(name: "_Align1Shl52", value: 4503599627370496, isUnsigned: true)
!137 = !DIEnumerator(name: "_Align1Shl53", value: 9007199254740992, isUnsigned: true)
!138 = !DIEnumerator(name: "_Align1Shl54", value: 18014398509481984, isUnsigned: true)
!139 = !DIEnumerator(name: "_Align1Shl55", value: 36028797018963968, isUnsigned: true)
!140 = !DIEnumerator(name: "_Align1Shl56", value: 72057594037927936, isUnsigned: true)
!141 = !DIEnumerator(name: "_Align1Shl57", value: 144115188075855872, isUnsigned: true)
!142 = !DIEnumerator(name: "_Align1Shl58", value: 288230376151711744, isUnsigned: true)
!143 = !DIEnumerator(name: "_Align1Shl59", value: 576460752303423488, isUnsigned: true)
!144 = !DIEnumerator(name: "_Align1Shl60", value: 1152921504606846976, isUnsigned: true)
!145 = !DIEnumerator(name: "_Align1Shl61", value: 2305843009213693952, isUnsigned: true)
!146 = !DIEnumerator(name: "_Align1Shl62", value: 4611686018427387904, isUnsigned: true)
!147 = !DIEnumerator(name: "_Align1Shl63", value: 9223372036854775808, isUnsigned: true)
!148 = !{!0, !24}
!149 = distinct !DISubprogram(name: "__rust_begin_short_backtrace<fn(), ()>", linkageName: "_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17haabdcf6294bffd9fE", scope: !151, file: !150, line: 131, type: !153, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !159, retainedNodes: !155)
!150 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys_common/backtrace.rs", directory: "", checksumkind: CSK_MD5, checksum: "0553836ccb1e2c5bcd0b50f9a33399f2")
!151 = !DINamespace(name: "backtrace", scope: !152)
!152 = !DINamespace(name: "sys_common", scope: !17)
!153 = !DISubroutineType(types: !154)
!154 = !{null, !20}
!155 = !{!156, !157}
!156 = !DILocalVariable(name: "f", arg: 1, scope: !149, file: !150, line: 131, type: !20)
!157 = !DILocalVariable(name: "result", scope: !158, file: !150, line: 135, type: !7, align: 1)
!158 = distinct !DILexicalBlock(scope: !149, file: !150, line: 135, column: 5)
!159 = !{!160, !161}
!160 = !DITemplateTypeParameter(name: "F", type: !20)
!161 = !DITemplateTypeParameter(name: "T", type: !7)
!162 = !DILocalVariable(name: "dummy", scope: !163, file: !164, line: 292, type: !7, align: 1)
!163 = distinct !DISubprogram(name: "black_box<()>", linkageName: "_ZN4core4hint9black_box17h9b7ac2c46701575dE", scope: !165, file: !164, line: 292, type: !166, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !169, retainedNodes: !168)
!164 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/hint.rs", directory: "", checksumkind: CSK_MD5, checksum: "abfb30215b829e2044a72c49db9551bc")
!165 = !DINamespace(name: "hint", scope: !50)
!166 = !DISubroutineType(types: !167)
!167 = !{null, !7}
!168 = !{!162}
!169 = !{!161}
!170 = !DILocation(line: 292, column: 27, scope: !163, inlinedAt: !171)
!171 = !DILocation(line: 138, column: 5, scope: !158)
!172 = !DILocation(line: 131, column: 43, scope: !149)
!173 = !DILocation(line: 135, column: 9, scope: !158)
!174 = !DILocation(line: 135, column: 18, scope: !149)
!175 = !DILocation(line: 293, column: 5, scope: !163, inlinedAt: !171)
!176 = !{i32 341802}
!177 = !DILocation(line: 141, column: 2, scope: !149)
!178 = distinct !DISubprogram(name: "lang_start<()>", linkageName: "_ZN3std2rt10lang_start17h98a6efca61649f1fE", scope: !16, file: !179, line: 159, type: !180, scopeLine: 159, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !169, retainedNodes: !184)
!179 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/rt.rs", directory: "", checksumkind: CSK_MD5, checksum: "cc84fb732e98226bd431c2a38372d049")
!180 = !DISubroutineType(types: !181)
!181 = !{!182, !20, !182, !183, !58}
!182 = !DIBasicType(name: "isize", size: 64, encoding: DW_ATE_signed)
!183 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const *const u8", baseType: !57, size: 64, align: 64, dwarfAddressSpace: 0)
!184 = !{!185, !186, !187, !188, !189}
!185 = !DILocalVariable(name: "main", arg: 1, scope: !178, file: !179, line: 160, type: !20)
!186 = !DILocalVariable(name: "argc", arg: 2, scope: !178, file: !179, line: 161, type: !182)
!187 = !DILocalVariable(name: "argv", arg: 3, scope: !178, file: !179, line: 162, type: !183)
!188 = !DILocalVariable(name: "sigpipe", arg: 4, scope: !178, file: !179, line: 163, type: !58)
!189 = !DILocalVariable(name: "v", scope: !190, file: !179, line: 165, type: !182, align: 8)
!190 = distinct !DILexicalBlock(scope: !178, file: !179, line: 165, column: 5)
!191 = !DILocation(line: 160, column: 5, scope: !178)
!192 = !DILocation(line: 161, column: 5, scope: !178)
!193 = !DILocation(line: 162, column: 5, scope: !178)
!194 = !DILocation(line: 163, column: 5, scope: !178)
!195 = !DILocation(line: 166, column: 10, scope: !178)
!196 = !DILocation(line: 165, column: 17, scope: !178)
!197 = !DILocation(line: 165, column: 12, scope: !178)
!198 = !DILocation(line: 165, column: 12, scope: !190)
!199 = !DILocation(line: 172, column: 2, scope: !178)
!200 = distinct !DISubprogram(name: "{closure#0}<()>", linkageName: "_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h9a791765c35d705bE", scope: !15, file: !179, line: 166, type: !201, scopeLine: 166, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !169, retainedNodes: !205)
!201 = !DISubroutineType(types: !202)
!202 = !{!203, !204}
!203 = !DIBasicType(name: "i32", size: 32, encoding: DW_ATE_signed)
!204 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::rt::lang_start::{closure_env#0}<()>", baseType: !14, size: 64, align: 64, dwarfAddressSpace: 0)
!205 = !{!206}
!206 = !DILocalVariable(name: "main", scope: !200, file: !179, line: 160, type: !20, align: 8)
!207 = !DILocation(line: 160, column: 5, scope: !200)
!208 = !DILocation(line: 166, column: 77, scope: !200)
!209 = !DILocation(line: 166, column: 18, scope: !200)
!210 = !DILocalVariable(name: "self", arg: 1, scope: !211, file: !212, line: 1888, type: !213)
!211 = distinct !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217h6134155a3d6a00afE", scope: !213, file: !212, line: 1888, type: !224, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !226, retainedNodes: !227)
!212 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/process.rs", directory: "", checksumkind: CSK_MD5, checksum: "a3ab41e1c7072c6722e8fac9d4b59562")
!213 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ExitCode", scope: !214, file: !2, size: 8, align: 8, elements: !215, templateParams: !23, identifier: "8536e64df2e8277ae58e7b5ed6b0a094")
!214 = !DINamespace(name: "process", scope: !17)
!215 = !{!216}
!216 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !213, file: !2, baseType: !217, size: 8, align: 8)
!217 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ExitCode", scope: !218, file: !2, size: 8, align: 8, elements: !222, templateParams: !23, identifier: "66c6440b7a4854b9e0d43b251526d08f")
!218 = !DINamespace(name: "process_common", scope: !219)
!219 = !DINamespace(name: "process", scope: !220)
!220 = !DINamespace(name: "unix", scope: !221)
!221 = !DINamespace(name: "sys", scope: !17)
!222 = !{!223}
!223 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !217, file: !2, baseType: !58, size: 8, align: 8)
!224 = !DISubroutineType(types: !225)
!225 = !{!203, !213}
!226 = !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217h6134155a3d6a00afE", scope: !213, file: !212, line: 1888, type: !224, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!227 = !{!210}
!228 = !DILocation(line: 1888, column: 19, scope: !211, inlinedAt: !229)
!229 = !DILocation(line: 166, column: 92, scope: !200)
!230 = !DILocalVariable(name: "self", scope: !231, file: !232, line: 593, type: !238, align: 8)
!231 = distinct !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217h4bf6c9f7e77e1705E", scope: !217, file: !232, line: 593, type: !233, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !236, retainedNodes: !237)
!232 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys/unix/process/process_common.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc99ea2d03ef7296b61bb7763bd7a561")
!233 = !DISubroutineType(types: !234)
!234 = !{!203, !235}
!235 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::sys::unix::process::process_common::ExitCode", baseType: !217, size: 64, align: 64, dwarfAddressSpace: 0)
!236 = !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217h4bf6c9f7e77e1705E", scope: !217, file: !232, line: 593, type: !233, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!237 = !{!230}
!238 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::sys::unix::process::process_common::ExitCode", baseType: !217, size: 64, align: 64, dwarfAddressSpace: 0)
!239 = !DILocation(line: 593, column: 19, scope: !231, inlinedAt: !240)
!240 = !DILocation(line: 1889, column: 16, scope: !211, inlinedAt: !229)
!241 = !DILocation(line: 594, column: 9, scope: !231, inlinedAt: !240)
!242 = !DILocation(line: 166, column: 100, scope: !200)
!243 = distinct !DISubprogram(name: "as_ptr", linkageName: "_ZN4core3ffi5c_str4CStr6as_ptr17hdf34f5b0d70248d8E", scope: !245, file: !244, line: 511, type: !251, scopeLine: 511, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !259, retainedNodes: !260)
!244 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ffi/c_str.rs", directory: "", checksumkind: CSK_MD5, checksum: "26fc1edcac913aa54f3d2a6511959cca")
!245 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "CStr", scope: !246, file: !2, align: 8, elements: !248, templateParams: !23, identifier: "33f12900fe7fc18d5015b3c09331f7f5")
!246 = !DINamespace(name: "c_str", scope: !247)
!247 = !DINamespace(name: "ffi", scope: !50)
!248 = !{!249}
!249 = !DIDerivedType(tag: DW_TAG_member, name: "inner", scope: !245, file: !2, baseType: !250, align: 8)
!250 = !DIBasicType(name: "i8", size: 8, encoding: DW_ATE_signed)
!251 = !DISubroutineType(types: !252)
!252 = !{!253, !254}
!253 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const i8", baseType: !250, size: 64, align: 64, dwarfAddressSpace: 0)
!254 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&core::ffi::c_str::CStr", file: !2, size: 128, align: 64, elements: !255, templateParams: !23, identifier: "94d0a5aa888e6e816065f472a4bd9296")
!255 = !{!256, !258}
!256 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !254, file: !2, baseType: !257, size: 64, align: 64)
!257 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !245, size: 64, align: 64, dwarfAddressSpace: 0)
!258 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !254, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!259 = !DISubprogram(name: "as_ptr", linkageName: "_ZN4core3ffi5c_str4CStr6as_ptr17hdf34f5b0d70248d8E", scope: !245, file: !244, line: 511, type: !251, scopeLine: 511, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!260 = !{!261}
!261 = !DILocalVariable(name: "self", arg: 1, scope: !243, file: !244, line: 511, type: !254)
!262 = !DILocation(line: 511, column: 25, scope: !243)
!263 = !{i64 1}
!264 = !DILocalVariable(name: "self", scope: !265, file: !266, line: 735, type: !279, align: 8)
!265 = distinct !DISubprogram(name: "as_ptr<i8>", linkageName: "_ZN4core5slice29_$LT$impl$u20$$u5b$T$u5d$$GT$6as_ptr17h018d59fe278c9fceE", scope: !267, file: !266, line: 735, type: !269, scopeLine: 735, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !277, retainedNodes: !276)
!266 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/slice/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "0e4d4565deba429279dd63f12c3964fc")
!267 = !DINamespace(name: "{impl#0}", scope: !268)
!268 = !DINamespace(name: "slice", scope: !50)
!269 = !DISubroutineType(types: !270)
!270 = !{!253, !271}
!271 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[i8]", file: !2, size: 128, align: 64, elements: !272, templateParams: !23, identifier: "48c794eb092151cccbcb9e68b1ce60bf")
!272 = !{!273, !275}
!273 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !271, file: !2, baseType: !274, size: 64, align: 64)
!274 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !250, size: 64, align: 64, dwarfAddressSpace: 0)
!275 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !271, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!276 = !{!264}
!277 = !{!278}
!278 = !DITemplateTypeParameter(name: "T", type: !250)
!279 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*mut [i8]", file: !2, size: 128, align: 64, elements: !280, templateParams: !23, identifier: "543a1a03d0e59fca807fc7e6ac3337da")
!280 = !{!281, !282}
!281 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !279, file: !2, baseType: !274, size: 64, align: 64)
!282 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !279, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!283 = !DILocation(line: 735, column: 25, scope: !265, inlinedAt: !284)
!284 = !DILocation(line: 512, column: 20, scope: !243)
!285 = !DILocation(line: 513, column: 6, scope: !243)
!286 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hb0a2862f0e974be9E", scope: !288, file: !287, line: 250, type: !291, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !297, retainedNodes: !294)
!287 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ops/function.rs", directory: "", checksumkind: CSK_MD5, checksum: "cfb73adf0f4bb6df3856d6eaf613e707")
!288 = !DINamespace(name: "FnOnce", scope: !289)
!289 = !DINamespace(name: "function", scope: !290)
!290 = !DINamespace(name: "ops", scope: !50)
!291 = !DISubroutineType(types: !292)
!292 = !{!203, !293}
!293 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::rt::lang_start::{closure_env#0}<()>", baseType: !14, size: 64, align: 64, dwarfAddressSpace: 0)
!294 = !{!295, !296}
!295 = !DILocalVariable(arg: 1, scope: !286, file: !287, line: 250, type: !293)
!296 = !DILocalVariable(arg: 2, scope: !286, file: !287, line: 250, type: !7)
!297 = !{!298, !299}
!298 = !DITemplateTypeParameter(name: "Self", type: !14)
!299 = !DITemplateTypeParameter(name: "Args", type: !7)
!300 = !DILocation(line: 250, column: 5, scope: !286)
!301 = distinct !DISubprogram(name: "call_once<fn(), ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17h99d2e36aeaab433aE", scope: !288, file: !287, line: 250, type: !153, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !305, retainedNodes: !302)
!302 = !{!303, !304}
!303 = !DILocalVariable(arg: 1, scope: !301, file: !287, line: 250, type: !20)
!304 = !DILocalVariable(arg: 2, scope: !301, file: !287, line: 250, type: !7)
!305 = !{!306, !299}
!306 = !DITemplateTypeParameter(name: "Self", type: !20)
!307 = !DILocation(line: 250, column: 5, scope: !301)
!308 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17hca9084cf082729cbE", scope: !288, file: !287, line: 250, type: !309, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !297, retainedNodes: !311)
!309 = !DISubroutineType(types: !310)
!310 = !{!203, !14}
!311 = !{!312, !313}
!312 = !DILocalVariable(arg: 1, scope: !308, file: !287, line: 250, type: !14)
!313 = !DILocalVariable(arg: 2, scope: !308, file: !287, line: 250, type: !7)
!314 = !DILocation(line: 250, column: 5, scope: !308)
!315 = distinct !DISubprogram(name: "drop_in_place<alloc::vec::Vec<u8, alloc::alloc::Global>>", linkageName: "_ZN4core3ptr46drop_in_place$LT$alloc..vec..Vec$LT$u8$GT$$GT$17hcaae4e6076dd3879E", scope: !49, file: !316, line: 497, type: !317, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !322, retainedNodes: !320)
!316 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "dfdd5a2e45dc68ca91fd8b633881a6d6")
!317 = !DISubroutineType(types: !318)
!318 = !{null, !319}
!319 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::vec::Vec<u8, alloc::alloc::Global>", baseType: !39, size: 64, align: 64, dwarfAddressSpace: 0)
!320 = !{!321}
!321 = !DILocalVariable(arg: 1, scope: !315, file: !316, line: 497, type: !319)
!322 = !{!323}
!323 = !DITemplateTypeParameter(name: "T", type: !39)
!324 = !DILocation(line: 497, column: 1, scope: !315)
!325 = distinct !DISubprogram(name: "drop_in_place<alloc::ffi::c_str::CString>", linkageName: "_ZN4core3ptr47drop_in_place$LT$alloc..ffi..c_str..CString$GT$17hc57fca5ed0d82878E", scope: !49, file: !316, line: 497, type: !326, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !339, retainedNodes: !337)
!326 = !DISubroutineType(types: !327)
!327 = !{null, !328}
!328 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::ffi::c_str::CString", baseType: !329, size: 64, align: 64, dwarfAddressSpace: 0)
!329 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "CString", scope: !33, file: !2, size: 128, align: 64, elements: !330, templateParams: !23, identifier: "cdd80e7eb770fcff1808e197e04751a5")
!330 = !{!331}
!331 = !DIDerivedType(tag: DW_TAG_member, name: "inner", scope: !329, file: !2, baseType: !332, size: 128, align: 64)
!332 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "alloc::boxed::Box<[u8], alloc::alloc::Global>", file: !2, size: 128, align: 64, elements: !333, templateParams: !23, identifier: "2ca82ea3b1346c39e151701fe478544c")
!333 = !{!334, !336}
!334 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !332, file: !2, baseType: !335, size: 64, align: 64)
!335 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !58, size: 64, align: 64, dwarfAddressSpace: 0)
!336 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !332, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!337 = !{!338}
!338 = !DILocalVariable(arg: 1, scope: !325, file: !316, line: 497, type: !328)
!339 = !{!340}
!340 = !DITemplateTypeParameter(name: "T", type: !329)
!341 = !DILocation(line: 497, column: 1, scope: !325)
!342 = distinct !DISubprogram(name: "drop_in_place<alloc::ffi::c_str::NulError>", linkageName: "_ZN4core3ptr48drop_in_place$LT$alloc..ffi..c_str..NulError$GT$17h682863e19f693c2cE", scope: !49, file: !316, line: 497, type: !343, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !348, retainedNodes: !346)
!343 = !DISubroutineType(types: !344)
!344 = !{null, !345}
!345 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::ffi::c_str::NulError", baseType: !32, size: 64, align: 64, dwarfAddressSpace: 0)
!346 = !{!347}
!347 = !DILocalVariable(arg: 1, scope: !342, file: !316, line: 497, type: !345)
!348 = !{!349}
!349 = !DITemplateTypeParameter(name: "T", type: !32)
!350 = !DILocation(line: 497, column: 1, scope: !342)
!351 = distinct !DISubprogram(name: "drop_in_place<alloc::raw_vec::RawVec<u8, alloc::alloc::Global>>", linkageName: "_ZN4core3ptr53drop_in_place$LT$alloc..raw_vec..RawVec$LT$u8$GT$$GT$17h2c2d0267d301b368E", scope: !49, file: !316, line: 497, type: !352, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !357, retainedNodes: !355)
!352 = !DISubroutineType(types: !353)
!353 = !{null, !354}
!354 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::raw_vec::RawVec<u8, alloc::alloc::Global>", baseType: !43, size: 64, align: 64, dwarfAddressSpace: 0)
!355 = !{!356}
!356 = !DILocalVariable(arg: 1, scope: !351, file: !316, line: 497, type: !354)
!357 = !{!358}
!358 = !DITemplateTypeParameter(name: "T", type: !43)
!359 = !DILocation(line: 497, column: 1, scope: !351)
!360 = distinct !DISubprogram(name: "drop_in_place<alloc::boxed::Box<[u8], alloc::alloc::Global>>", linkageName: "_ZN4core3ptr58drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u5d$$GT$$GT$17hce5f1c891576721cE", scope: !49, file: !316, line: 497, type: !361, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !366, retainedNodes: !364)
!361 = !DISubroutineType(types: !362)
!362 = !{null, !363}
!363 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::boxed::Box<[u8], alloc::alloc::Global>", baseType: !332, size: 64, align: 64, dwarfAddressSpace: 0)
!364 = !{!365}
!365 = !DILocalVariable(arg: 1, scope: !360, file: !316, line: 497, type: !363)
!366 = !{!367}
!367 = !DITemplateTypeParameter(name: "T", type: !332)
!368 = !DILocation(line: 497, column: 1, scope: !360)
!369 = distinct !DISubprogram(name: "drop_in_place<std::rt::lang_start::{closure_env#0}<()>>", linkageName: "_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h30fdc6659be5e2a3E", scope: !49, file: !316, line: 497, type: !370, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !374, retainedNodes: !372)
!370 = !DISubroutineType(types: !371)
!371 = !{null, !293}
!372 = !{!373}
!373 = !DILocalVariable(arg: 1, scope: !369, file: !316, line: 497, type: !293)
!374 = !{!375}
!375 = !DITemplateTypeParameter(name: "T", type: !14)
!376 = !DILocation(line: 497, column: 1, scope: !369)
!377 = distinct !DISubprogram(name: "black_box<*mut i8>", linkageName: "_ZN4core4hint9black_box17h7ec2ae62ab1f6fccE", scope: !165, file: !164, line: 292, type: !378, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !383, retainedNodes: !381)
!378 = !DISubroutineType(types: !379)
!379 = !{!380, !380}
!380 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut i8", baseType: !250, size: 64, align: 64, dwarfAddressSpace: 0)
!381 = !{!382}
!382 = !DILocalVariable(name: "dummy", arg: 1, scope: !377, file: !164, line: 292, type: !380)
!383 = !{!384}
!384 = !DITemplateTypeParameter(name: "T", type: !380)
!385 = !DILocation(line: 292, column: 27, scope: !377)
!386 = !DILocation(line: 293, column: 5, scope: !377)
!387 = !DILocation(line: 294, column: 2, scope: !377)
!388 = distinct !DISubprogram(name: "unwrap<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>", linkageName: "_ZN4core6result19Result$LT$T$C$E$GT$6unwrap17h1532fce67359e7e6E", scope: !390, file: !389, line: 1070, type: !406, scopeLine: 1070, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !399, declaration: !421, retainedNodes: !422)
!389 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/result.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc5a60bd854808f064598d4193434956")
!390 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>", scope: !391, file: !2, size: 256, align: 64, elements: !392, templateParams: !23, identifier: "279c08265fe148cabcc7b3e64f0d8abd")
!391 = !DINamespace(name: "result", scope: !50)
!392 = !{!393}
!393 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !390, file: !2, size: 256, align: 64, elements: !394, templateParams: !23, identifier: "f8f4a73ade9970f868299f66e8be0762", discriminator: !405)
!394 = !{!395, !401}
!395 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !393, file: !2, baseType: !396, size: 256, align: 64, extraData: i128 0)
!396 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !390, file: !2, size: 256, align: 64, elements: !397, templateParams: !399, identifier: "2a877efd991d226819b8faa0f7fe0501")
!397 = !{!398}
!398 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !396, file: !2, baseType: !329, size: 128, align: 64, offset: 64)
!399 = !{!340, !400}
!400 = !DITemplateTypeParameter(name: "E", type: !32)
!401 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !393, file: !2, baseType: !402, size: 256, align: 64)
!402 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !390, file: !2, size: 256, align: 64, elements: !403, templateParams: !399, identifier: "654d313ff24ca66f5f31aa631da7ede2")
!403 = !{!404}
!404 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !402, file: !2, baseType: !32, size: 256, align: 64)
!405 = !DIDerivedType(tag: DW_TAG_member, scope: !390, file: !2, baseType: !82, size: 64, align: 64, flags: DIFlagArtificial)
!406 = !DISubroutineType(types: !407)
!407 = !{!329, !390, !408}
!408 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::panic::location::Location", baseType: !409, size: 64, align: 64, dwarfAddressSpace: 0)
!409 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Location", scope: !410, file: !2, size: 192, align: 64, elements: !412, templateParams: !23, identifier: "f862a06a515bcb95b0a2474a4028877b")
!410 = !DINamespace(name: "location", scope: !411)
!411 = !DINamespace(name: "panic", scope: !50)
!412 = !{!413, !418, !420}
!413 = !DIDerivedType(tag: DW_TAG_member, name: "file", scope: !409, file: !2, baseType: !414, size: 128, align: 64)
!414 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&str", file: !2, size: 128, align: 64, elements: !415, templateParams: !23, identifier: "857c99401054bcaa39f98e6e0c6d74b")
!415 = !{!416, !417}
!416 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !414, file: !2, baseType: !335, size: 64, align: 64)
!417 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !414, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!418 = !DIDerivedType(tag: DW_TAG_member, name: "line", scope: !409, file: !2, baseType: !419, size: 32, align: 32, offset: 128)
!419 = !DIBasicType(name: "u32", size: 32, encoding: DW_ATE_unsigned)
!420 = !DIDerivedType(tag: DW_TAG_member, name: "col", scope: !409, file: !2, baseType: !419, size: 32, align: 32, offset: 160)
!421 = !DISubprogram(name: "unwrap<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>", linkageName: "_ZN4core6result19Result$LT$T$C$E$GT$6unwrap17h1532fce67359e7e6E", scope: !390, file: !389, line: 1070, type: !406, scopeLine: 1070, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !399)
!422 = !{!423, !424, !426}
!423 = !DILocalVariable(name: "self", arg: 1, scope: !388, file: !389, line: 1070, type: !390)
!424 = !DILocalVariable(name: "t", scope: !425, file: !389, line: 1075, type: !329, align: 8)
!425 = distinct !DILexicalBlock(scope: !388, file: !389, line: 1075, column: 13)
!426 = !DILocalVariable(name: "e", scope: !427, file: !389, line: 1076, type: !32, align: 8)
!427 = distinct !DILexicalBlock(scope: !388, file: !389, line: 1076, column: 13)
!428 = !DILocation(line: 1070, column: 19, scope: !388)
!429 = !DILocation(line: 1076, column: 17, scope: !427)
!430 = !DILocation(line: 1074, column: 15, scope: !388)
!431 = !DILocation(line: 1074, column: 9, scope: !388)
!432 = !DILocation(line: 1075, column: 16, scope: !388)
!433 = !DILocation(line: 1075, column: 16, scope: !425)
!434 = !DILocation(line: 1078, column: 6, scope: !388)
!435 = !DILocation(line: 1076, column: 17, scope: !388)
!436 = !DILocation(line: 1076, column: 23, scope: !427)
!437 = !DILocation(line: 1076, column: 86, scope: !388)
!438 = !DILocation(line: 1070, column: 5, scope: !388)
!439 = distinct !DISubprogram(name: "report", linkageName: "_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17hde5ab289925a80afE", scope: !440, file: !212, line: 2252, type: !441, scopeLine: 2252, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !443)
!440 = !DINamespace(name: "{impl#53}", scope: !214)
!441 = !DISubroutineType(types: !442)
!442 = !{!213, !7}
!443 = !{!444, !445}
!444 = !DILocalVariable(name: "self", scope: !439, file: !212, line: 2252, type: !7, align: 1)
!445 = !DILocalVariable(arg: 1, scope: !439, file: !212, line: 2252, type: !7)
!446 = !DILocation(line: 2252, column: 15, scope: !439)
!447 = !DILocation(line: 2254, column: 6, scope: !439)
!448 = distinct !DISubprogram(name: "new<&str>", linkageName: "_ZN5alloc3ffi5c_str7CString3new17hc4f1be777991c2a3E", scope: !329, file: !449, line: 261, type: !450, scopeLine: 261, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !453, declaration: !452, retainedNodes: !455)
!449 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/ffi/c_str.rs", directory: "", checksumkind: CSK_MD5, checksum: "6077afbc47f42db6dd4d4ab1ce5fcb00")
!450 = !DISubroutineType(types: !451)
!451 = !{!390, !414}
!452 = !DISubprogram(name: "new<&str>", linkageName: "_ZN5alloc3ffi5c_str7CString3new17hc4f1be777991c2a3E", scope: !329, file: !449, line: 261, type: !450, scopeLine: 261, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !453)
!453 = !{!454}
!454 = !DITemplateTypeParameter(name: "T", type: !414)
!455 = !{!456}
!456 = !DILocalVariable(name: "t", arg: 1, scope: !448, file: !449, line: 261, type: !414)
!457 = !DILocation(line: 261, column: 34, scope: !448)
!458 = !DILocation(line: 316, column: 9, scope: !448)
!459 = !DILocation(line: 317, column: 6, scope: !448)
!460 = distinct !DISubprogram(name: "current_memory<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17hf9da7526b1b3eb3bE", scope: !43, file: !461, line: 239, type: !462, scopeLine: 239, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, declaration: !492, retainedNodes: !493)
!461 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/raw_vec.rs", directory: "", checksumkind: CSK_MD5, checksum: "dce40d2691c2431814283227df63f19c")
!462 = !DISubroutineType(types: !463)
!463 = !{!464, !491}
!464 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", scope: !465, file: !2, size: 192, align: 64, elements: !466, templateParams: !23, identifier: "bf4a5aa4536ac0a161271718af690679")
!465 = !DINamespace(name: "option", scope: !50)
!466 = !{!467}
!467 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !464, file: !2, size: 192, align: 64, elements: !468, templateParams: !23, identifier: "dbdf213819c4f5819a52e25bf2e09802", discriminator: !490)
!468 = !{!469, !486}
!469 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !467, file: !2, baseType: !470, size: 192, align: 64, extraData: i128 0)
!470 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !464, file: !2, size: 192, align: 64, elements: !23, templateParams: !471, identifier: "76aff1edd37a2e7399295db92cd86fc5")
!471 = !{!472}
!472 = !DITemplateTypeParameter(name: "T", type: !473)
!473 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)", file: !2, size: 192, align: 64, elements: !474, templateParams: !23, identifier: "d2ce24c413d4a9348ee350c8b9bcb678")
!474 = !{!475, !476}
!475 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !473, file: !2, baseType: !53, size: 64, align: 64)
!476 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !473, file: !2, baseType: !477, size: 128, align: 64, offset: 64)
!477 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Layout", scope: !478, file: !2, size: 128, align: 64, elements: !480, templateParams: !23, identifier: "e572e2d8e4a66b3b4c62801a14a42022")
!478 = !DINamespace(name: "layout", scope: !479)
!479 = !DINamespace(name: "alloc", scope: !50)
!480 = !{!481, !482}
!481 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !477, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!482 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !477, file: !2, baseType: !483, size: 64, align: 64)
!483 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Alignment", scope: !81, file: !2, size: 64, align: 64, elements: !484, templateParams: !23, identifier: "53e7465057f5059f4d4815ecaef0aed4")
!484 = !{!485}
!485 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !483, file: !2, baseType: !80, size: 64, align: 64)
!486 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !467, file: !2, baseType: !487, size: 192, align: 64)
!487 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !464, file: !2, size: 192, align: 64, elements: !488, templateParams: !471, identifier: "f170977a7efbc917ea4f74f876590a03")
!488 = !{!489}
!489 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !487, file: !2, baseType: !473, size: 192, align: 64)
!490 = !DIDerivedType(tag: DW_TAG_member, scope: !464, file: !2, baseType: !82, size: 64, align: 64, offset: 64, flags: DIFlagArtificial)
!491 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::raw_vec::RawVec<u8, alloc::alloc::Global>", baseType: !43, size: 64, align: 64, dwarfAddressSpace: 0)
!492 = !DISubprogram(name: "current_memory<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17hf9da7526b1b3eb3bE", scope: !43, file: !461, line: 239, type: !462, scopeLine: 239, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !68)
!493 = !{!494, !495, !497, !499}
!494 = !DILocalVariable(name: "self", arg: 1, scope: !460, file: !461, line: 239, type: !491)
!495 = !DILocalVariable(name: "align", scope: !496, file: !461, line: 249, type: !9, align: 8)
!496 = distinct !DILexicalBlock(scope: !460, file: !461, line: 249, column: 17)
!497 = !DILocalVariable(name: "size", scope: !498, file: !461, line: 250, type: !9, align: 8)
!498 = distinct !DILexicalBlock(scope: !496, file: !461, line: 250, column: 17)
!499 = !DILocalVariable(name: "layout", scope: !500, file: !461, line: 251, type: !477, align: 8)
!500 = distinct !DILexicalBlock(scope: !498, file: !461, line: 251, column: 17)
!501 = !DILocation(line: 239, column: 23, scope: !460)
!502 = !DILocation(line: 251, column: 21, scope: !500)
!503 = !DILocalVariable(name: "self", arg: 1, scope: !504, file: !505, line: 325, type: !53)
!504 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h20bbbea263b0a695E", scope: !53, file: !505, line: 325, type: !506, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !509, retainedNodes: !510)
!505 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/non_null.rs", directory: "", checksumkind: CSK_MD5, checksum: "40b742b4ed978e8adca19e7a6eff23dc")
!506 = !DISubroutineType(types: !507)
!507 = !{!508, !53}
!508 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut u8", baseType: !58, size: 64, align: 64, dwarfAddressSpace: 0)
!509 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h20bbbea263b0a695E", scope: !53, file: !505, line: 325, type: !506, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!510 = !{!503}
!511 = !DILocation(line: 325, column: 25, scope: !504, inlinedAt: !512)
!512 = !DILocation(line: 142, column: 60, scope: !513, inlinedAt: !522)
!513 = distinct !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17hd48678e1e4fb9d76E", scope: !47, file: !514, line: 139, type: !515, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !518, declaration: !517, retainedNodes: !520)
!514 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/unique.rs", directory: "", checksumkind: CSK_MD5, checksum: "b03d94b280bcfecff8d78a47d618956e")
!515 = !DISubroutineType(types: !516)
!516 = !{!47, !47}
!517 = !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17hd48678e1e4fb9d76E", scope: !47, file: !514, line: 139, type: !515, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !518)
!518 = !{!60, !519}
!519 = !DITemplateTypeParameter(name: "U", type: !58)
!520 = !{!521}
!521 = !DILocalVariable(name: "self", scope: !513, file: !514, line: 139, type: !47, align: 8)
!522 = !DILocation(line: 252, column: 32, scope: !500)
!523 = !DILocalVariable(name: "self", scope: !524, file: !525, line: 715, type: !47, align: 8)
!524 = distinct !DISubprogram(name: "into<core::ptr::unique::Unique<u8>, core::ptr::non_null::NonNull<u8>>", linkageName: "_ZN50_$LT$T$u20$as$u20$core..convert..Into$LT$U$GT$$GT$4into17h02b6ffd638e322fcE", scope: !526, file: !525, line: 715, type: !528, scopeLine: 715, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !531, retainedNodes: !530)
!525 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/convert/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "531608a51cd1b9b3916a83566b62987f")
!526 = !DINamespace(name: "{impl#3}", scope: !527)
!527 = !DINamespace(name: "convert", scope: !50)
!528 = !DISubroutineType(types: !529)
!529 = !{!53, !47}
!530 = !{!523}
!531 = !{!532, !533}
!532 = !DITemplateTypeParameter(name: "T", type: !47)
!533 = !DITemplateTypeParameter(name: "U", type: !53)
!534 = !DILocation(line: 715, column: 13, scope: !524, inlinedAt: !535)
!535 = !DILocation(line: 252, column: 39, scope: !500)
!536 = !DILocalVariable(name: "unique", scope: !537, file: !505, line: 796, type: !47, align: 8)
!537 = distinct !DISubprogram(name: "from<u8>", linkageName: "_ZN119_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..unique..Unique$LT$T$GT$$GT$$GT$4from17hdd91dcad33ea0e17E", scope: !538, file: !505, line: 796, type: !528, scopeLine: 796, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !539)
!538 = !DINamespace(name: "{impl#16}", scope: !54)
!539 = !{!536}
!540 = !DILocation(line: 796, column: 13, scope: !537, inlinedAt: !541)
!541 = !DILocation(line: 716, column: 9, scope: !524, inlinedAt: !535)
!542 = !DILocalVariable(name: "self", scope: !543, file: !514, line: 106, type: !47, align: 8)
!543 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h59dc76242e5378bcE", scope: !47, file: !514, line: 106, type: !544, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !546, retainedNodes: !547)
!544 = !DISubroutineType(types: !545)
!545 = !{!508, !47}
!546 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h59dc76242e5378bcE", scope: !47, file: !514, line: 106, type: !544, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!547 = !{!542}
!548 = !DILocation(line: 106, column: 25, scope: !543, inlinedAt: !549)
!549 = !DILocation(line: 799, column: 48, scope: !537, inlinedAt: !541)
!550 = !DILocalVariable(name: "self", arg: 1, scope: !551, file: !505, line: 325, type: !53)
!551 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h20bbbea263b0a695E", scope: !53, file: !505, line: 325, type: !506, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !509, retainedNodes: !552)
!552 = !{!550}
!553 = !DILocation(line: 325, column: 25, scope: !551, inlinedAt: !554)
!554 = !DILocation(line: 107, column: 22, scope: !543, inlinedAt: !549)
!555 = !DILocation(line: 139, column: 26, scope: !513, inlinedAt: !522)
!556 = !DILocation(line: 240, column: 12, scope: !460)
!557 = !DILocation(line: 240, column: 25, scope: !460)
!558 = !{i8 0, i8 2}
!559 = !DILocation(line: 466, column: 5, scope: !560, inlinedAt: !565)
!560 = distinct !DISubprogram(name: "align_of<u8>", linkageName: "_ZN4core3mem8align_of17h05c3cd8a17691a75E", scope: !562, file: !561, line: 465, type: !563, scopeLine: 465, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !23)
!561 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "649b5410b75659e664abe347c740dcc3")
!562 = !DINamespace(name: "mem", scope: !50)
!563 = !DISubroutineType(types: !564)
!564 = !{!9}
!565 = !DILocation(line: 249, column: 29, scope: !460)
!566 = !DILocation(line: 249, column: 21, scope: !496)
!567 = !DILocalVariable(name: "align", arg: 2, scope: !568, file: !569, line: 118, type: !9)
!568 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17hb8f875d4f5873c67E", scope: !477, file: !569, line: 118, type: !570, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !572, retainedNodes: !573)
!569 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/alloc/layout.rs", directory: "", checksumkind: CSK_MD5, checksum: "d613bdab018a93b8c272cd9c9695c075")
!570 = !DISubroutineType(types: !571)
!571 = !{!477, !9, !9}
!572 = !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17hb8f875d4f5873c67E", scope: !477, file: !569, line: 118, type: !570, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!573 = !{!574, !567}
!574 = !DILocalVariable(name: "size", arg: 1, scope: !568, file: !569, line: 118, type: !9)
!575 = !DILocation(line: 118, column: 64, scope: !568, inlinedAt: !576)
!576 = !DILocation(line: 251, column: 30, scope: !498)
!577 = !DILocalVariable(name: "align", arg: 1, scope: !578, file: !579, line: 77, type: !9)
!578 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h4a7a4dbfe46a4075E", scope: !483, file: !579, line: 77, type: !580, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !582, retainedNodes: !583)
!579 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/alignment.rs", directory: "", checksumkind: CSK_MD5, checksum: "09998dabf99f2d06bc79b524351f25b6")
!580 = !DISubroutineType(types: !581)
!581 = !{!483, !9}
!582 = !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h4a7a4dbfe46a4075E", scope: !483, file: !579, line: 77, type: !580, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!583 = !{!577}
!584 = !DILocation(line: 77, column: 39, scope: !578, inlinedAt: !585)
!585 = !DILocation(line: 120, column: 40, scope: !568, inlinedAt: !576)
!586 = !DILocalVariable(name: "align", arg: 1, scope: !587, file: !579, line: 80, type: !9)
!587 = !DILexicalBlockFile(scope: !588, file: !579, discriminator: 0)
!588 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !590, file: !589, line: 2507, type: !592, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !594)
!589 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/intrinsics.rs", directory: "", checksumkind: CSK_MD5, checksum: "7539ce1ad5cc4da50c7ebea7f944cff0")
!590 = !DINamespace(name: "new_unchecked", scope: !591)
!591 = !DINamespace(name: "{impl#0}", scope: !81)
!592 = !DISubroutineType(types: !593)
!593 = !{null, !9}
!594 = !{!586}
!595 = !DILocation(line: 80, column: 13, scope: !587, inlinedAt: !596)
!596 = !DILocation(line: 2519, column: 13, scope: !597, inlinedAt: !585)
!597 = !DILexicalBlockFile(scope: !578, file: !589, discriminator: 0)
!598 = !DILocalVariable(name: "self", arg: 1, scope: !599, file: !600, line: 1267, type: !9)
!599 = !DILexicalBlockFile(scope: !601, file: !600, discriminator: 0)
!600 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "485b7f1260dde1d93a4b675baf0b06e5")
!601 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !603, file: !602, line: 2169, type: !605, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !608)
!602 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/uint_macros.rs", directory: "", checksumkind: CSK_MD5, checksum: "9f9a8c2611080e433b531f707b01187e")
!603 = !DINamespace(name: "{impl#11}", scope: !604)
!604 = !DINamespace(name: "num", scope: !50)
!605 = !DISubroutineType(types: !606)
!606 = !{!607, !9}
!607 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!608 = !{!598}
!609 = !DILocation(line: 1267, column: 5, scope: !599, inlinedAt: !610)
!610 = !DILocation(line: 82, column: 41, scope: !587, inlinedAt: !596)
!611 = !DILocalVariable(name: "self", arg: 1, scope: !612, file: !600, line: 1267, type: !9)
!612 = !DILexicalBlockFile(scope: !613, file: !600, discriminator: 0)
!613 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !603, file: !602, line: 106, type: !614, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !616)
!614 = !DISubroutineType(types: !615)
!615 = !{!419, !9}
!616 = !{!611}
!617 = !DILocation(line: 1267, column: 5, scope: !612, inlinedAt: !618)
!618 = !DILocation(line: 2170, column: 18, scope: !601, inlinedAt: !610)
!619 = !DILocation(line: 313, column: 5, scope: !620, inlinedAt: !621)
!620 = distinct !DISubprogram(name: "size_of<u8>", linkageName: "_ZN4core3mem7size_of17h2730450a043c5268E", scope: !562, file: !561, line: 312, type: !563, scopeLine: 312, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !23)
!621 = !DILocation(line: 250, column: 28, scope: !496)
!622 = !DILocalVariable(name: "self", arg: 1, scope: !623, file: !600, line: 1267, type: !9)
!623 = !DILexicalBlockFile(scope: !624, file: !600, discriminator: 0)
!624 = distinct !DISubprogram(name: "unchecked_mul", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$13unchecked_mul17haf38dc3cfb20641aE", scope: !603, file: !602, line: 601, type: !625, scopeLine: 601, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !627)
!625 = !DISubroutineType(types: !626)
!626 = !{!9, !9, !9}
!627 = !{!622, !628}
!628 = !DILocalVariable(name: "rhs", arg: 2, scope: !623, file: !600, line: 1267, type: !9)
!629 = !DILocation(line: 1267, column: 5, scope: !623, inlinedAt: !630)
!630 = !DILocation(line: 250, column: 48, scope: !496)
!631 = !DILocation(line: 250, column: 62, scope: !496)
!632 = !DILocation(line: 250, column: 21, scope: !498)
!633 = !DILocation(line: 118, column: 51, scope: !568, inlinedAt: !576)
!634 = !DILocation(line: 120, column: 18, scope: !568, inlinedAt: !576)
!635 = !DILocation(line: 252, column: 23, scope: !500)
!636 = !DILocalVariable(name: "self", arg: 1, scope: !637, file: !505, line: 448, type: !53)
!637 = distinct !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h45e4ea44acb4bd9fE", scope: !53, file: !505, line: 448, type: !638, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !518, declaration: !640, retainedNodes: !641)
!638 = !DISubroutineType(types: !639)
!639 = !{!53, !53}
!640 = !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h45e4ea44acb4bd9fE", scope: !53, file: !505, line: 448, type: !638, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !518)
!641 = !{!636}
!642 = !DILocation(line: 448, column: 26, scope: !637, inlinedAt: !643)
!643 = !DILocation(line: 142, column: 53, scope: !513, inlinedAt: !522)
!644 = !DILocalVariable(name: "self", arg: 1, scope: !645, file: !505, line: 325, type: !53)
!645 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h20bbbea263b0a695E", scope: !53, file: !505, line: 325, type: !506, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !509, retainedNodes: !646)
!646 = !{!644}
!647 = !DILocation(line: 325, column: 25, scope: !645, inlinedAt: !648)
!648 = !DILocation(line: 450, column: 46, scope: !637, inlinedAt: !643)
!649 = !DILocation(line: 450, column: 41, scope: !637, inlinedAt: !643)
!650 = !DILocalVariable(name: "ptr", arg: 1, scope: !651, file: !505, line: 197, type: !508)
!651 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17haede0da6d5fe3cdfE", scope: !53, file: !505, line: 197, type: !652, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !654, retainedNodes: !655)
!652 = !DISubroutineType(types: !653)
!653 = !{!53, !508}
!654 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17haede0da6d5fe3cdfE", scope: !53, file: !505, line: 197, type: !652, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!655 = !{!650}
!656 = !DILocation(line: 197, column: 39, scope: !651, inlinedAt: !657)
!657 = !DILocation(line: 450, column: 18, scope: !637, inlinedAt: !643)
!658 = !DILocalVariable(name: "ptr", arg: 1, scope: !659, file: !505, line: 200, type: !508)
!659 = !DILexicalBlockFile(scope: !660, file: !505, discriminator: 0)
!660 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h8e4c820001fcc96aE", scope: !661, file: !589, line: 2507, type: !663, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !665)
!661 = !DINamespace(name: "new_unchecked", scope: !662)
!662 = !DINamespace(name: "{impl#3}", scope: !54)
!663 = !DISubroutineType(types: !664)
!664 = !{null, !508}
!665 = !{!658}
!666 = !DILocation(line: 200, column: 13, scope: !659, inlinedAt: !667)
!667 = !DILocation(line: 2519, column: 13, scope: !668, inlinedAt: !657)
!668 = !DILexicalBlockFile(scope: !651, file: !589, discriminator: 0)
!669 = !DILocalVariable(name: "self", arg: 1, scope: !670, file: !671, line: 34, type: !508)
!670 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h7d1aa5f07a0450a3E", scope: !672, file: !671, line: 34, type: !674, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !676)
!671 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mut_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "eda7c59918c57fd8d0dc6c8dafe7fdbe")
!672 = !DINamespace(name: "{impl#0}", scope: !673)
!673 = !DINamespace(name: "mut_ptr", scope: !49)
!674 = !DISubroutineType(types: !675)
!675 = !{!607, !508}
!676 = !{!669}
!677 = !DILocation(line: 34, column: 26, scope: !670, inlinedAt: !678)
!678 = !DILocation(line: 200, column: 138, scope: !659, inlinedAt: !667)
!679 = !DILocation(line: 201, column: 13, scope: !651, inlinedAt: !657)
!680 = !DILocation(line: 326, column: 9, scope: !504, inlinedAt: !512)
!681 = !DILocalVariable(name: "ptr", arg: 1, scope: !682, file: !514, line: 88, type: !508)
!682 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h904359ff52d28daaE", scope: !47, file: !514, line: 88, type: !683, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !685, retainedNodes: !686)
!683 = !DISubroutineType(types: !684)
!684 = !{!47, !508}
!685 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h904359ff52d28daaE", scope: !47, file: !514, line: 88, type: !683, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!686 = !{!681}
!687 = !DILocation(line: 88, column: 39, scope: !682, inlinedAt: !688)
!688 = !DILocation(line: 142, column: 18, scope: !513, inlinedAt: !522)
!689 = !DILocalVariable(name: "ptr", arg: 1, scope: !690, file: !505, line: 197, type: !508)
!690 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17haede0da6d5fe3cdfE", scope: !53, file: !505, line: 197, type: !652, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !654, retainedNodes: !691)
!691 = !{!689}
!692 = !DILocation(line: 197, column: 39, scope: !690, inlinedAt: !693)
!693 = !DILocation(line: 90, column: 36, scope: !682, inlinedAt: !688)
!694 = !DILocalVariable(name: "ptr", arg: 1, scope: !695, file: !505, line: 200, type: !508)
!695 = !DILexicalBlockFile(scope: !696, file: !505, discriminator: 0)
!696 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h8e4c820001fcc96aE", scope: !661, file: !589, line: 2507, type: !663, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !697)
!697 = !{!694}
!698 = !DILocation(line: 200, column: 13, scope: !695, inlinedAt: !699)
!699 = !DILocation(line: 2519, column: 13, scope: !700, inlinedAt: !693)
!700 = !DILexicalBlockFile(scope: !690, file: !589, discriminator: 0)
!701 = !DILocalVariable(name: "self", arg: 1, scope: !702, file: !671, line: 34, type: !508)
!702 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h7d1aa5f07a0450a3E", scope: !672, file: !671, line: 34, type: !674, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !703)
!703 = !{!701}
!704 = !DILocation(line: 34, column: 26, scope: !702, inlinedAt: !705)
!705 = !DILocation(line: 200, column: 138, scope: !695, inlinedAt: !699)
!706 = !DILocation(line: 201, column: 13, scope: !690, inlinedAt: !693)
!707 = !DILocation(line: 326, column: 9, scope: !551, inlinedAt: !554)
!708 = !DILocalVariable(name: "ptr", arg: 1, scope: !709, file: !505, line: 197, type: !508)
!709 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17haede0da6d5fe3cdfE", scope: !53, file: !505, line: 197, type: !652, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !654, retainedNodes: !710)
!710 = !{!708}
!711 = !DILocation(line: 197, column: 39, scope: !709, inlinedAt: !712)
!712 = !DILocation(line: 799, column: 18, scope: !537, inlinedAt: !541)
!713 = !DILocalVariable(name: "ptr", arg: 1, scope: !714, file: !505, line: 200, type: !508)
!714 = !DILexicalBlockFile(scope: !715, file: !505, discriminator: 0)
!715 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h8e4c820001fcc96aE", scope: !661, file: !589, line: 2507, type: !663, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !716)
!716 = !{!713}
!717 = !DILocation(line: 200, column: 13, scope: !714, inlinedAt: !718)
!718 = !DILocation(line: 2519, column: 13, scope: !719, inlinedAt: !712)
!719 = !DILexicalBlockFile(scope: !709, file: !589, discriminator: 0)
!720 = !DILocalVariable(name: "self", arg: 1, scope: !721, file: !671, line: 34, type: !508)
!721 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h7d1aa5f07a0450a3E", scope: !672, file: !671, line: 34, type: !674, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !722)
!722 = !{!720}
!723 = !DILocation(line: 34, column: 26, scope: !721, inlinedAt: !724)
!724 = !DILocation(line: 200, column: 138, scope: !714, inlinedAt: !718)
!725 = !DILocation(line: 201, column: 13, scope: !709, inlinedAt: !712)
!726 = !DILocation(line: 252, column: 22, scope: !500)
!727 = !{i64 1, i64 -9223372036854775807}
!728 = !DILocation(line: 252, column: 17, scope: !500)
!729 = !DILocation(line: 240, column: 9, scope: !460)
!730 = !DILocation(line: 241, column: 13, scope: !460)
!731 = !DILocation(line: 255, column: 6, scope: !460)
!732 = distinct !DISubprogram(name: "deallocate", linkageName: "_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h4c9d41c6b1af94ecE", scope: !734, file: !733, line: 250, type: !735, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !738)
!733 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/alloc.rs", directory: "", checksumkind: CSK_MD5, checksum: "32e6a138584dd961a3642ece9b031484")
!734 = !DINamespace(name: "{impl#1}", scope: !67)
!735 = !DISubroutineType(types: !736)
!736 = !{null, !737, !53, !477}
!737 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::alloc::Global", baseType: !66, size: 64, align: 64, dwarfAddressSpace: 0)
!738 = !{!739, !740, !741}
!739 = !DILocalVariable(name: "self", arg: 1, scope: !732, file: !733, line: 250, type: !737)
!740 = !DILocalVariable(name: "ptr", arg: 2, scope: !732, file: !733, line: 250, type: !53)
!741 = !DILocalVariable(name: "layout", arg: 3, scope: !732, file: !733, line: 250, type: !477)
!742 = !DILocation(line: 250, column: 26, scope: !732)
!743 = !DILocation(line: 250, column: 33, scope: !732)
!744 = !DILocalVariable(name: "self", arg: 1, scope: !745, file: !505, line: 325, type: !53)
!745 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h20bbbea263b0a695E", scope: !53, file: !505, line: 325, type: !506, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !509, retainedNodes: !746)
!746 = !{!744}
!747 = !DILocation(line: 325, column: 25, scope: !745, inlinedAt: !748)
!748 = !DILocation(line: 254, column: 34, scope: !732)
!749 = !DILocation(line: 250, column: 51, scope: !732)
!750 = !DILocalVariable(name: "self", arg: 1, scope: !751, file: !569, line: 128, type: !757)
!751 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h47144f94626922edE", scope: !477, file: !569, line: 128, type: !752, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !755, retainedNodes: !756)
!752 = !DISubroutineType(types: !753)
!753 = !{!9, !754}
!754 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::alloc::layout::Layout", baseType: !477, size: 64, align: 64, dwarfAddressSpace: 0)
!755 = !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h47144f94626922edE", scope: !477, file: !569, line: 128, type: !752, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!756 = !{!750}
!757 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::alloc::layout::Layout", baseType: !477, size: 64, align: 64, dwarfAddressSpace: 0)
!758 = !DILocation(line: 128, column: 23, scope: !751, inlinedAt: !759)
!759 = !DILocation(line: 251, column: 19, scope: !732)
!760 = !DILocation(line: 251, column: 12, scope: !732)
!761 = !DILocation(line: 251, column: 9, scope: !732)
!762 = !DILocation(line: 326, column: 9, scope: !745, inlinedAt: !748)
!763 = !DILocalVariable(name: "ptr", arg: 1, scope: !764, file: !733, line: 116, type: !508)
!764 = distinct !DISubprogram(name: "dealloc", linkageName: "_ZN5alloc5alloc7dealloc17h84a9399eb80bad44E", scope: !67, file: !733, line: 116, type: !765, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !767)
!765 = !DISubroutineType(types: !766)
!766 = !{null, !508, !477}
!767 = !{!763, !768}
!768 = !DILocalVariable(name: "layout", scope: !764, file: !733, line: 116, type: !477, align: 8)
!769 = !DILocation(line: 116, column: 23, scope: !764, inlinedAt: !770)
!770 = !DILocation(line: 254, column: 22, scope: !732)
!771 = !DILocation(line: 254, column: 44, scope: !732)
!772 = !DILocation(line: 116, column: 37, scope: !764, inlinedAt: !770)
!773 = !DILocalVariable(name: "self", scope: !774, file: !569, line: 128, type: !757, align: 8)
!774 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h47144f94626922edE", scope: !477, file: !569, line: 128, type: !752, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !755, retainedNodes: !775)
!775 = !{!773}
!776 = !DILocation(line: 128, column: 23, scope: !774, inlinedAt: !777)
!777 = !DILocation(line: 117, column: 41, scope: !764, inlinedAt: !770)
!778 = !DILocalVariable(name: "self", scope: !779, file: !569, line: 139, type: !757, align: 8)
!779 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h86b5d918ef7bd703E", scope: !477, file: !569, line: 139, type: !752, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !780, retainedNodes: !781)
!780 = !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h86b5d918ef7bd703E", scope: !477, file: !569, line: 139, type: !752, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!781 = !{!778}
!782 = !DILocation(line: 139, column: 24, scope: !779, inlinedAt: !783)
!783 = !DILocation(line: 117, column: 56, scope: !764, inlinedAt: !770)
!784 = !DILocalVariable(name: "self", arg: 1, scope: !785, file: !579, line: 95, type: !483)
!785 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h3a6ab4c928078d22E", scope: !483, file: !579, line: 95, type: !786, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !788, retainedNodes: !789)
!786 = !DISubroutineType(types: !787)
!787 = !{!9, !483}
!788 = !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h3a6ab4c928078d22E", scope: !483, file: !579, line: 95, type: !786, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!789 = !{!784}
!790 = !DILocation(line: 95, column: 27, scope: !785, inlinedAt: !791)
!791 = !DILocation(line: 140, column: 20, scope: !779, inlinedAt: !783)
!792 = !DILocation(line: 96, column: 9, scope: !785, inlinedAt: !791)
!793 = !DILocation(line: 117, column: 14, scope: !764, inlinedAt: !770)
!794 = !DILocation(line: 256, column: 6, scope: !732)
!795 = distinct !DISubprogram(name: "drop", linkageName: "_ZN68_$LT$alloc..ffi..c_str..CString$u20$as$u20$core..ops..drop..Drop$GT$4drop17hba3fcd203fc75609E", scope: !796, file: !449, line: 701, type: !797, scopeLine: 701, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !800)
!796 = !DINamespace(name: "{impl#2}", scope: !33)
!797 = !DISubroutineType(types: !798)
!798 = !{null, !799}
!799 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::ffi::c_str::CString", baseType: !329, size: 64, align: 64, dwarfAddressSpace: 0)
!800 = !{!801}
!801 = !DILocalVariable(name: "self", arg: 1, scope: !795, file: !449, line: 701, type: !799)
!802 = !DILocation(line: 695, column: 51, scope: !803, inlinedAt: !820)
!803 = distinct !DISubprogram(name: "get_unchecked_mut<u8, usize>", linkageName: "_ZN4core5slice29_$LT$impl$u20$$u5b$T$u5d$$GT$17get_unchecked_mut17h96e3cd3360515302E", scope: !267, file: !266, line: 695, type: !804, scopeLine: 695, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !818, retainedNodes: !811)
!804 = !DISubroutineType(types: !805)
!805 = !{!806, !807, !9}
!806 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut u8", baseType: !58, size: 64, align: 64, dwarfAddressSpace: 0)
!807 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&mut [u8]", file: !2, size: 128, align: 64, elements: !808, templateParams: !23, identifier: "5acbf15c847666982b641ea58cf98317")
!808 = !{!809, !810}
!809 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !807, file: !2, baseType: !335, size: 64, align: 64)
!810 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !807, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!811 = !{!812, !817}
!812 = !DILocalVariable(name: "self", arg: 1, scope: !803, file: !266, line: 695, type: !813)
!813 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*const [u8]", file: !2, size: 128, align: 64, elements: !814, templateParams: !23, identifier: "a329dffc2f36de2e98a77091932cf429")
!814 = !{!815, !816}
!815 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !813, file: !2, baseType: !335, size: 64, align: 64)
!816 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !813, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!817 = !DILocalVariable(name: "index", scope: !803, file: !266, line: 695, type: !9, align: 8)
!818 = !{!60, !819}
!819 = !DITemplateTypeParameter(name: "I", type: !9)
!820 = !DILocation(line: 703, column: 25, scope: !795)
!821 = !DILocation(line: 246, column: 33, scope: !822, inlinedAt: !837)
!822 = distinct !DISubprogram(name: "get_unchecked_mut<u8>", linkageName: "_ZN75_$LT$usize$u20$as$u20$core..slice..index..SliceIndex$LT$$u5b$T$u5d$$GT$$GT$17get_unchecked_mut17h5eef051f86bde732E", scope: !824, file: !823, line: 246, type: !826, scopeLine: 246, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !832)
!823 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/slice/index.rs", directory: "", checksumkind: CSK_MD5, checksum: "2d8902f47e6e51d421a0aa3542006c3f")
!824 = !DINamespace(name: "{impl#2}", scope: !825)
!825 = !DINamespace(name: "index", scope: !268)
!826 = !DISubroutineType(types: !827)
!827 = !{!508, !9, !828}
!828 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*mut [u8]", file: !2, size: 128, align: 64, elements: !829, templateParams: !23, identifier: "bd558e033735f213c244d7572860f8f0")
!829 = !{!830, !831}
!830 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !828, file: !2, baseType: !335, size: 64, align: 64)
!831 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !828, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!832 = !{!833, !834, !835}
!833 = !DILocalVariable(name: "self", scope: !822, file: !823, line: 246, type: !9, align: 8)
!834 = !DILocalVariable(name: "slice", arg: 2, scope: !822, file: !823, line: 246, type: !828)
!835 = !DILocalVariable(name: "this", scope: !836, file: !823, line: 247, type: !9, align: 8)
!836 = distinct !DILexicalBlock(scope: !822, file: !823, line: 247, column: 9)
!837 = !DILocation(line: 702, column: 30, scope: !803, inlinedAt: !820)
!838 = !DILocation(line: 247, column: 13, scope: !836, inlinedAt: !837)
!839 = !DILocation(line: 250, column: 13, scope: !840, inlinedAt: !848)
!840 = !DILexicalBlockFile(scope: !841, file: !823, discriminator: 0)
!841 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN75_$LT$usize$u20$as$u20$core..slice..index..SliceIndex$LT$$u5b$T$u5d$$GT$$GT$17get_unchecked_mut7runtime17h6aa7663e74a5590eE", scope: !842, file: !589, line: 2507, type: !843, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !845)
!842 = !DINamespace(name: "get_unchecked_mut", scope: !824)
!843 = !DISubroutineType(types: !844)
!844 = !{null, !9, !828}
!845 = !{!846, !847}
!846 = !DILocalVariable(name: "this", scope: !840, file: !823, line: 250, type: !9, align: 8)
!847 = !DILocalVariable(name: "slice", arg: 2, scope: !840, file: !823, line: 250, type: !828)
!848 = !DILocation(line: 2519, column: 13, scope: !849, inlinedAt: !837)
!849 = !DILexicalBlockFile(scope: !836, file: !589, discriminator: 0)
!850 = !DILocation(line: 1016, column: 35, scope: !851, inlinedAt: !857)
!851 = distinct !DISubprogram(name: "add<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$3add17he5334b6d63c79532E", scope: !672, file: !671, line: 1016, type: !852, scopeLine: 1016, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !854)
!852 = !DISubroutineType(types: !853)
!853 = !{!508, !508, !9}
!854 = !{!855, !856}
!855 = !DILocalVariable(name: "self", arg: 1, scope: !851, file: !671, line: 1016, type: !508)
!856 = !DILocalVariable(name: "count", scope: !851, file: !671, line: 1016, type: !9, align: 8)
!857 = !DILocation(line: 254, column: 32, scope: !836, inlinedAt: !837)
!858 = !DILocation(line: 701, column: 13, scope: !795)
!859 = !DILocation(line: 703, column: 14, scope: !795)
!860 = !DILocation(line: 695, column: 40, scope: !803, inlinedAt: !820)
!861 = !DILocation(line: 702, column: 48, scope: !803, inlinedAt: !820)
!862 = !DILocation(line: 246, column: 39, scope: !822, inlinedAt: !837)
!863 = !DILocalVariable(name: "self", arg: 1, scope: !864, file: !671, line: 1879, type: !828)
!864 = distinct !DISubprogram(name: "len<u8>", linkageName: "_ZN4core3ptr7mut_ptr41_$LT$impl$u20$$BP$mut$u20$$u5b$T$u5d$$GT$3len17hd8f450b652f369efE", scope: !865, file: !671, line: 1879, type: !866, scopeLine: 1879, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !868)
!865 = !DINamespace(name: "{impl#1}", scope: !673)
!866 = !DISubroutineType(types: !867)
!867 = !{!9, !828}
!868 = !{!863}
!869 = !DILocation(line: 1879, column: 22, scope: !864, inlinedAt: !870)
!870 = !DILocation(line: 252, column: 67, scope: !840, inlinedAt: !848)
!871 = !DILocalVariable(name: "self", arg: 1, scope: !872, file: !671, line: 2015, type: !828)
!872 = distinct !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr7mut_ptr41_$LT$impl$u20$$BP$mut$u20$$u5b$T$u5d$$GT$10as_mut_ptr17h9e0c5ec751c8775dE", scope: !865, file: !671, line: 2015, type: !873, scopeLine: 2015, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !875)
!873 = !DISubroutineType(types: !874)
!874 = !{!508, !828}
!875 = !{!871}
!876 = !DILocation(line: 2015, column: 29, scope: !872, inlinedAt: !877)
!877 = !DILocation(line: 254, column: 19, scope: !836, inlinedAt: !837)
!878 = !DILocation(line: 2016, column: 9, scope: !872, inlinedAt: !877)
!879 = !DILocation(line: 1016, column: 29, scope: !851, inlinedAt: !857)
!880 = !DILocation(line: 1021, column: 18, scope: !851, inlinedAt: !857)
!881 = !DILocation(line: 703, column: 13, scope: !795)
!882 = !DILocation(line: 705, column: 6, scope: !795)
!883 = distinct !DISubprogram(name: "deref", linkageName: "_ZN70_$LT$alloc..ffi..c_str..CString$u20$as$u20$core..ops..deref..Deref$GT$5deref17h4d4cbdd8a89f12bcE", scope: !884, file: !449, line: 713, type: !885, scopeLine: 713, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !888)
!884 = !DINamespace(name: "{impl#3}", scope: !33)
!885 = !DISubroutineType(types: !886)
!886 = !{!254, !887}
!887 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::ffi::c_str::CString", baseType: !329, size: 64, align: 64, dwarfAddressSpace: 0)
!888 = !{!889}
!889 = !DILocalVariable(name: "self", arg: 1, scope: !883, file: !449, line: 713, type: !887)
!890 = !DILocation(line: 713, column: 14, scope: !883)
!891 = !DILocalVariable(name: "self", arg: 1, scope: !892, file: !449, line: 561, type: !887)
!892 = distinct !DISubprogram(name: "as_bytes_with_nul", linkageName: "_ZN5alloc3ffi5c_str7CString17as_bytes_with_nul17hd6f152e834251e69E", scope: !329, file: !449, line: 561, type: !893, scopeLine: 561, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !899, retainedNodes: !900)
!893 = !DISubroutineType(types: !894)
!894 = !{!895, !887}
!895 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[u8]", file: !2, size: 128, align: 64, elements: !896, templateParams: !23, identifier: "4f7d759e2003ffb713a77bd933fd0146")
!896 = !{!897, !898}
!897 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !895, file: !2, baseType: !335, size: 64, align: 64)
!898 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !895, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!899 = !DISubprogram(name: "as_bytes_with_nul", linkageName: "_ZN5alloc3ffi5c_str7CString17as_bytes_with_nul17hd6f152e834251e69E", scope: !329, file: !449, line: 561, type: !893, scopeLine: 561, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!900 = !{!891}
!901 = !DILocation(line: 561, column: 30, scope: !892, inlinedAt: !902)
!902 = !DILocation(line: 714, column: 59, scope: !883)
!903 = !DILocation(line: 562, column: 9, scope: !892, inlinedAt: !902)
!904 = !DILocalVariable(name: "bytes", arg: 1, scope: !905, file: !244, line: 419, type: !813)
!905 = distinct !DISubprogram(name: "from_bytes_with_nul_unchecked", linkageName: "_ZN4core3ffi5c_str4CStr29from_bytes_with_nul_unchecked17hd4c3d876f586db7aE", scope: !245, file: !244, line: 419, type: !906, scopeLine: 419, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !908, retainedNodes: !909)
!906 = !DISubroutineType(types: !907)
!907 = !{!254, !895}
!908 = !DISubprogram(name: "from_bytes_with_nul_unchecked", linkageName: "_ZN4core3ffi5c_str4CStr29from_bytes_with_nul_unchecked17hd4c3d876f586db7aE", scope: !245, file: !244, line: 419, type: !906, scopeLine: 419, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!909 = !{!904}
!910 = !DILocation(line: 419, column: 55, scope: !905, inlinedAt: !911)
!911 = !DILocation(line: 714, column: 18, scope: !883)
!912 = !DILocalVariable(name: "bytes", arg: 1, scope: !913, file: !244, line: 421, type: !813)
!913 = distinct !DISubprogram(name: "rt_impl", linkageName: "_ZN4core3ffi5c_str4CStr29from_bytes_with_nul_unchecked7rt_impl17h8ebda12a036a6355E", scope: !914, file: !244, line: 421, type: !906, scopeLine: 421, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !916)
!914 = !DINamespace(name: "from_bytes_with_nul_unchecked", scope: !915)
!915 = !DINamespace(name: "{impl#6}", scope: !246)
!916 = !{!912}
!917 = !DILocation(line: 421, column: 20, scope: !913, inlinedAt: !918)
!918 = !DILocation(line: 453, column: 18, scope: !905, inlinedAt: !911)
!919 = !DILocalVariable(name: "self", arg: 1, scope: !920, file: !266, line: 157, type: !813)
!920 = distinct !DISubprogram(name: "is_empty<u8>", linkageName: "_ZN4core5slice29_$LT$impl$u20$$u5b$T$u5d$$GT$8is_empty17h558b72653e636fa7E", scope: !267, file: !266, line: 157, type: !921, scopeLine: 157, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !923)
!921 = !DISubroutineType(types: !922)
!922 = !{!607, !895}
!923 = !{!919}
!924 = !DILocation(line: 157, column: 27, scope: !920, inlinedAt: !925)
!925 = !DILocation(line: 423, column: 34, scope: !913, inlinedAt: !918)
!926 = !DILocation(line: 715, column: 6, scope: !883)
!927 = distinct !DISubprogram(name: "drop<u8, alloc::alloc::Global>", linkageName: "_ZN70_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hd88b4a51abe69151E", scope: !929, file: !928, line: 3008, type: !930, scopeLine: 3008, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, retainedNodes: !933)
!928 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/vec/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "a88074f743962c5fca8d265b1ebd71bf")
!929 = !DINamespace(name: "{impl#24}", scope: !40)
!930 = !DISubroutineType(types: !931)
!931 = !{null, !932}
!932 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::vec::Vec<u8, alloc::alloc::Global>", baseType: !39, size: 64, align: 64, dwarfAddressSpace: 0)
!933 = !{!934}
!934 = !DILocalVariable(name: "self", arg: 1, scope: !927, file: !928, line: 3008, type: !932)
!935 = !DILocation(line: 3008, column: 13, scope: !927)
!936 = !DILocalVariable(name: "self", arg: 1, scope: !937, file: !928, line: 1270, type: !932)
!937 = distinct !DISubprogram(name: "as_mut_ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$10as_mut_ptr17hf300f7c58f477b7eE", scope: !39, file: !928, line: 1270, type: !938, scopeLine: 1270, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, declaration: !940, retainedNodes: !941)
!938 = !DISubroutineType(types: !939)
!939 = !{!508, !932}
!940 = !DISubprogram(name: "as_mut_ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$10as_mut_ptr17hf300f7c58f477b7eE", scope: !39, file: !928, line: 1270, type: !938, scopeLine: 1270, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !68)
!941 = !{!936}
!942 = !DILocation(line: 1270, column: 23, scope: !937, inlinedAt: !943)
!943 = !DILocation(line: 3013, column: 67, scope: !927)
!944 = !{i64 8}
!945 = !DILocalVariable(name: "self", scope: !946, file: !461, line: 222, type: !354, align: 8)
!946 = distinct !DISubprogram(name: "ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$3ptr17h9e746b00e61e628dE", scope: !43, file: !461, line: 222, type: !947, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, declaration: !949, retainedNodes: !950)
!947 = !DISubroutineType(types: !948)
!948 = !{!508, !491}
!949 = !DISubprogram(name: "ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$3ptr17h9e746b00e61e628dE", scope: !43, file: !461, line: 222, type: !947, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !68)
!950 = !{!945}
!951 = !DILocation(line: 222, column: 16, scope: !946, inlinedAt: !952)
!952 = !DILocation(line: 1273, column: 18, scope: !937, inlinedAt: !943)
!953 = !DILocalVariable(name: "self", scope: !954, file: !514, line: 106, type: !47, align: 8)
!954 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h59dc76242e5378bcE", scope: !47, file: !514, line: 106, type: !544, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !546, retainedNodes: !955)
!955 = !{!953}
!956 = !DILocation(line: 106, column: 25, scope: !954, inlinedAt: !957)
!957 = !DILocation(line: 223, column: 18, scope: !946, inlinedAt: !952)
!958 = !DILocation(line: 223, column: 9, scope: !946, inlinedAt: !952)
!959 = !DILocalVariable(name: "self", arg: 1, scope: !960, file: !505, line: 325, type: !53)
!960 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h20bbbea263b0a695E", scope: !53, file: !505, line: 325, type: !506, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !509, retainedNodes: !961)
!961 = !{!959}
!962 = !DILocation(line: 325, column: 25, scope: !960, inlinedAt: !963)
!963 = !DILocation(line: 107, column: 22, scope: !954, inlinedAt: !957)
!964 = !DILocation(line: 326, column: 9, scope: !960, inlinedAt: !963)
!965 = !DILocalVariable(name: "data", arg: 1, scope: !966, file: !316, line: 773, type: !508)
!966 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17h4bb43bcd890f9816E", scope: !49, file: !316, line: 773, type: !967, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !969)
!967 = !DISubroutineType(types: !968)
!968 = !{!828, !508, !9}
!969 = !{!965, !970}
!970 = !DILocalVariable(name: "len", arg: 2, scope: !966, file: !316, line: 773, type: !9)
!971 = !DILocation(line: 773, column: 42, scope: !966, inlinedAt: !972)
!972 = !DILocation(line: 3013, column: 32, scope: !927)
!973 = !DILocalVariable(name: "self", arg: 1, scope: !974, file: !671, line: 58, type: !508)
!974 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h5a097e05c2984697E", scope: !672, file: !671, line: 58, type: !975, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !979, retainedNodes: !978)
!975 = !DISubroutineType(types: !976)
!976 = !{!977, !508}
!977 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut ()", baseType: !7, size: 64, align: 64, dwarfAddressSpace: 0)
!978 = !{!973}
!979 = !{!60, !980}
!980 = !DITemplateTypeParameter(name: "U", type: !7)
!981 = !DILocation(line: 58, column: 26, scope: !974, inlinedAt: !982)
!982 = !DILocation(line: 774, column: 29, scope: !966, inlinedAt: !972)
!983 = !DILocation(line: 3013, column: 81, scope: !927)
!984 = !DILocation(line: 773, column: 56, scope: !966, inlinedAt: !972)
!985 = !DILocalVariable(name: "metadata", arg: 2, scope: !986, file: !987, line: 130, type: !9)
!986 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17h6401136fd28f3957E", scope: !988, file: !987, line: 128, type: !989, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !991)
!987 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/metadata.rs", directory: "", checksumkind: CSK_MD5, checksum: "02a0aa93591cf45ea40bc18b5bf8fc0d")
!988 = !DINamespace(name: "metadata", scope: !49)
!989 = !DISubroutineType(types: !990)
!990 = !{!828, !977, !9}
!991 = !{!992, !985}
!992 = !DILocalVariable(name: "data_address", arg: 1, scope: !986, file: !987, line: 129, type: !977)
!993 = !DILocation(line: 130, column: 5, scope: !986, inlinedAt: !994)
!994 = !DILocation(line: 774, column: 5, scope: !966, inlinedAt: !972)
!995 = !DILocation(line: 59, column: 9, scope: !974, inlinedAt: !982)
!996 = !DILocation(line: 129, column: 5, scope: !986, inlinedAt: !994)
!997 = !DILocation(line: 135, column: 36, scope: !986, inlinedAt: !994)
!998 = !DILocation(line: 135, column: 14, scope: !986, inlinedAt: !994)
!999 = !DILocation(line: 3016, column: 6, scope: !927)
!1000 = distinct !DISubprogram(name: "drop<[u8], alloc::alloc::Global>", linkageName: "_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hb50fe12eb0519fc2E", scope: !1002, file: !1001, line: 1227, type: !1004, scopeLine: 1227, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, retainedNodes: !1007)
!1001 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/boxed.rs", directory: "", checksumkind: CSK_MD5, checksum: "220b829ed773aa995e7e1275cc5f1b0b")
!1002 = !DINamespace(name: "{impl#8}", scope: !1003)
!1003 = !DINamespace(name: "boxed", scope: !35)
!1004 = !DISubroutineType(types: !1005)
!1005 = !{null, !1006}
!1006 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::boxed::Box<[u8], alloc::alloc::Global>", baseType: !332, size: 64, align: 64, dwarfAddressSpace: 0)
!1007 = !{!1008, !1009, !1019}
!1008 = !DILocalVariable(name: "self", arg: 1, scope: !1000, file: !1001, line: 1227, type: !1006)
!1009 = !DILocalVariable(name: "ptr", scope: !1010, file: !1001, line: 1230, type: !1011, align: 8)
!1010 = distinct !DILexicalBlock(scope: !1000, file: !1001, line: 1230, column: 9)
!1011 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<[u8]>", scope: !48, file: !2, size: 128, align: 64, elements: !1012, templateParams: !59, identifier: "988068c9b30508d1abe994f98ad2c9d2")
!1012 = !{!1013, !1017}
!1013 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !1011, file: !2, baseType: !1014, size: 128, align: 64)
!1014 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<[u8]>", scope: !54, file: !2, size: 128, align: 64, elements: !1015, templateParams: !59, identifier: "ea95251820f559e0bdd42ec243da4f79")
!1015 = !{!1016}
!1016 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !1014, file: !2, baseType: !813, size: 128, align: 64)
!1017 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !1011, file: !2, baseType: !1018, align: 8)
!1018 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<[u8]>", scope: !63, file: !2, align: 8, elements: !23, templateParams: !59, identifier: "15efd8fb975c51a9da858377d68720a6")
!1019 = !DILocalVariable(name: "layout", scope: !1020, file: !1001, line: 1233, type: !477, align: 8)
!1020 = distinct !DILexicalBlock(scope: !1010, file: !1001, line: 1233, column: 13)
!1021 = !DILocation(line: 1227, column: 13, scope: !1000)
!1022 = !DILocation(line: 1233, column: 17, scope: !1020)
!1023 = !DILocalVariable(name: "self", arg: 1, scope: !1024, file: !569, line: 128, type: !757)
!1024 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h47144f94626922edE", scope: !477, file: !569, line: 128, type: !752, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !755, retainedNodes: !1025)
!1025 = !{!1023}
!1026 = !DILocation(line: 128, column: 23, scope: !1024, inlinedAt: !1027)
!1027 = !DILocation(line: 1234, column: 23, scope: !1020)
!1028 = !DILocalVariable(name: "self", arg: 1, scope: !1029, file: !505, line: 325, type: !53)
!1029 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h20bbbea263b0a695E", scope: !53, file: !505, line: 325, type: !506, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !509, retainedNodes: !1030)
!1030 = !{!1028}
!1031 = !DILocation(line: 325, column: 25, scope: !1029, inlinedAt: !1032)
!1032 = !DILocation(line: 142, column: 60, scope: !1033, inlinedAt: !1039)
!1033 = distinct !DISubprogram(name: "cast<[u8], u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17h959e81eea6e5f63cE", scope: !1011, file: !514, line: 139, type: !1034, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !518, declaration: !1036, retainedNodes: !1037)
!1034 = !DISubroutineType(types: !1035)
!1035 = !{!47, !1011}
!1036 = !DISubprogram(name: "cast<[u8], u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17h959e81eea6e5f63cE", scope: !1011, file: !514, line: 139, type: !1034, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !518)
!1037 = !{!1038}
!1038 = !DILocalVariable(name: "self", scope: !1033, file: !514, line: 139, type: !1011, align: 8)
!1039 = !DILocation(line: 1235, column: 50, scope: !1020)
!1040 = !DILocalVariable(name: "unique", scope: !1041, file: !505, line: 796, type: !47, align: 8)
!1041 = distinct !DISubprogram(name: "from<u8>", linkageName: "_ZN119_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..unique..Unique$LT$T$GT$$GT$$GT$4from17hdd91dcad33ea0e17E", scope: !538, file: !505, line: 796, type: !528, scopeLine: 796, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1042)
!1042 = !{!1040}
!1043 = !DILocation(line: 796, column: 13, scope: !1041, inlinedAt: !1044)
!1044 = !DILocation(line: 1235, column: 35, scope: !1020)
!1045 = !DILocalVariable(name: "self", scope: !1046, file: !514, line: 106, type: !47, align: 8)
!1046 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h59dc76242e5378bcE", scope: !47, file: !514, line: 106, type: !544, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !546, retainedNodes: !1047)
!1047 = !{!1045}
!1048 = !DILocation(line: 106, column: 25, scope: !1046, inlinedAt: !1049)
!1049 = !DILocation(line: 799, column: 48, scope: !1041, inlinedAt: !1044)
!1050 = !DILocalVariable(name: "self", arg: 1, scope: !1051, file: !505, line: 325, type: !53)
!1051 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h20bbbea263b0a695E", scope: !53, file: !505, line: 325, type: !506, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !509, retainedNodes: !1052)
!1052 = !{!1050}
!1053 = !DILocation(line: 325, column: 25, scope: !1051, inlinedAt: !1054)
!1054 = !DILocation(line: 107, column: 22, scope: !1046, inlinedAt: !1049)
!1055 = !DILocation(line: 1230, column: 13, scope: !1010)
!1056 = !DILocalVariable(name: "self", scope: !1057, file: !514, line: 106, type: !1011, align: 8)
!1057 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h3d55bb2c3114536dE", scope: !1011, file: !514, line: 106, type: !1058, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !1060, retainedNodes: !1061)
!1058 = !DISubroutineType(types: !1059)
!1059 = !{!828, !1011}
!1060 = !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h3d55bb2c3114536dE", scope: !1011, file: !514, line: 106, type: !1058, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!1061 = !{!1056}
!1062 = !DILocation(line: 106, column: 25, scope: !1057, inlinedAt: !1063)
!1063 = !DILocation(line: 1233, column: 52, scope: !1010)
!1064 = !DILocation(line: 139, column: 26, scope: !1033, inlinedAt: !1039)
!1065 = !DILocation(line: 1230, column: 19, scope: !1000)
!1066 = !DILocalVariable(name: "self", arg: 1, scope: !1067, file: !505, line: 325, type: !1014)
!1067 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17ha51288bf29314cefE", scope: !1014, file: !505, line: 325, type: !1068, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !1070, retainedNodes: !1071)
!1068 = !DISubroutineType(types: !1069)
!1069 = !{!828, !1014}
!1070 = !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17ha51288bf29314cefE", scope: !1014, file: !505, line: 325, type: !1068, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!1071 = !{!1066}
!1072 = !DILocation(line: 325, column: 25, scope: !1067, inlinedAt: !1073)
!1073 = !DILocation(line: 107, column: 22, scope: !1057, inlinedAt: !1063)
!1074 = !DILocalVariable(name: "self", arg: 1, scope: !1075, file: !505, line: 448, type: !1014)
!1075 = distinct !DISubprogram(name: "cast<[u8], u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17hd9478a36b47fcb27E", scope: !1014, file: !505, line: 448, type: !1076, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !518, declaration: !1078, retainedNodes: !1079)
!1076 = !DISubroutineType(types: !1077)
!1077 = !{!53, !1014}
!1078 = !DISubprogram(name: "cast<[u8], u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17hd9478a36b47fcb27E", scope: !1014, file: !505, line: 448, type: !1076, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !518)
!1079 = !{!1074}
!1080 = !DILocation(line: 448, column: 26, scope: !1075, inlinedAt: !1081)
!1081 = !DILocation(line: 142, column: 53, scope: !1033, inlinedAt: !1039)
!1082 = !DILocalVariable(name: "self", arg: 1, scope: !1083, file: !505, line: 325, type: !1014)
!1083 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17ha51288bf29314cefE", scope: !1014, file: !505, line: 325, type: !1068, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !1070, retainedNodes: !1084)
!1084 = !{!1082}
!1085 = !DILocation(line: 325, column: 25, scope: !1083, inlinedAt: !1086)
!1086 = !DILocation(line: 450, column: 46, scope: !1075, inlinedAt: !1081)
!1087 = !DILocation(line: 1233, column: 48, scope: !1010)
!1088 = !DILocalVariable(name: "t", arg: 1, scope: !1089, file: !569, line: 197, type: !813)
!1089 = distinct !DISubprogram(name: "for_value_raw<[u8]>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17h5d834fb33b0021efE", scope: !477, file: !569, line: 197, type: !1090, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !1092, retainedNodes: !1093)
!1090 = !DISubroutineType(types: !1091)
!1091 = !{!477, !813}
!1092 = !DISubprogram(name: "for_value_raw<[u8]>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17h5d834fb33b0021efE", scope: !477, file: !569, line: 197, type: !1090, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!1093 = !{!1088, !1094, !1096}
!1094 = !DILocalVariable(name: "size", scope: !1095, file: !569, line: 199, type: !9, align: 8)
!1095 = distinct !DILexicalBlock(scope: !1089, file: !569, line: 199, column: 9)
!1096 = !DILocalVariable(name: "align", scope: !1095, file: !569, line: 199, type: !9, align: 8)
!1097 = !DILocation(line: 197, column: 50, scope: !1089, inlinedAt: !1098)
!1098 = !DILocation(line: 1233, column: 26, scope: !1010)
!1099 = !DILocalVariable(name: "val", arg: 1, scope: !1100, file: !561, line: 392, type: !813)
!1100 = distinct !DISubprogram(name: "size_of_val_raw<[u8]>", linkageName: "_ZN4core3mem15size_of_val_raw17h26c8fa68374dbc46E", scope: !562, file: !561, line: 392, type: !1101, scopeLine: 392, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1103)
!1101 = !DISubroutineType(types: !1102)
!1102 = !{!9, !813}
!1103 = !{!1099}
!1104 = !DILocation(line: 392, column: 48, scope: !1100, inlinedAt: !1105)
!1105 = !DILocation(line: 199, column: 39, scope: !1089, inlinedAt: !1098)
!1106 = !DILocalVariable(name: "val", arg: 1, scope: !1107, file: !561, line: 534, type: !813)
!1107 = distinct !DISubprogram(name: "align_of_val_raw<[u8]>", linkageName: "_ZN4core3mem16align_of_val_raw17hfb65467f2cb7dbb0E", scope: !562, file: !561, line: 534, type: !1101, scopeLine: 534, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1108)
!1108 = !{!1106}
!1109 = !DILocation(line: 534, column: 49, scope: !1107, inlinedAt: !1110)
!1110 = !DILocation(line: 199, column: 64, scope: !1089, inlinedAt: !1098)
!1111 = !DILocation(line: 394, column: 14, scope: !1100, inlinedAt: !1105)
!1112 = !DILocation(line: 536, column: 14, scope: !1107, inlinedAt: !1110)
!1113 = !DILocation(line: 199, column: 38, scope: !1089, inlinedAt: !1098)
!1114 = !DILocation(line: 199, column: 14, scope: !1095, inlinedAt: !1098)
!1115 = !DILocalVariable(name: "size", arg: 1, scope: !1116, file: !569, line: 118, type: !9)
!1116 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17hb8f875d4f5873c67E", scope: !477, file: !569, line: 118, type: !570, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !572, retainedNodes: !1117)
!1117 = !{!1115, !1118}
!1118 = !DILocalVariable(name: "align", arg: 2, scope: !1116, file: !569, line: 118, type: !9)
!1119 = !DILocation(line: 118, column: 51, scope: !1116, inlinedAt: !1120)
!1120 = !DILocation(line: 201, column: 18, scope: !1095, inlinedAt: !1098)
!1121 = !DILocation(line: 199, column: 20, scope: !1095, inlinedAt: !1098)
!1122 = !DILocation(line: 118, column: 64, scope: !1116, inlinedAt: !1120)
!1123 = !DILocalVariable(name: "align", arg: 1, scope: !1124, file: !579, line: 77, type: !9)
!1124 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h4a7a4dbfe46a4075E", scope: !483, file: !579, line: 77, type: !580, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !582, retainedNodes: !1125)
!1125 = !{!1123}
!1126 = !DILocation(line: 77, column: 39, scope: !1124, inlinedAt: !1127)
!1127 = !DILocation(line: 120, column: 40, scope: !1116, inlinedAt: !1120)
!1128 = !DILocalVariable(name: "align", arg: 1, scope: !1129, file: !579, line: 80, type: !9)
!1129 = !DILexicalBlockFile(scope: !1130, file: !579, discriminator: 0)
!1130 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !590, file: !589, line: 2507, type: !592, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1131)
!1131 = !{!1128}
!1132 = !DILocation(line: 80, column: 13, scope: !1129, inlinedAt: !1133)
!1133 = !DILocation(line: 2519, column: 13, scope: !1134, inlinedAt: !1127)
!1134 = !DILexicalBlockFile(scope: !1124, file: !589, discriminator: 0)
!1135 = !DILocalVariable(name: "self", arg: 1, scope: !1136, file: !600, line: 1267, type: !9)
!1136 = !DILexicalBlockFile(scope: !1137, file: !600, discriminator: 0)
!1137 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !603, file: !602, line: 2169, type: !605, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1138)
!1138 = !{!1135}
!1139 = !DILocation(line: 1267, column: 5, scope: !1136, inlinedAt: !1140)
!1140 = !DILocation(line: 82, column: 41, scope: !1129, inlinedAt: !1133)
!1141 = !DILocalVariable(name: "self", arg: 1, scope: !1142, file: !600, line: 1267, type: !9)
!1142 = !DILexicalBlockFile(scope: !1143, file: !600, discriminator: 0)
!1143 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !603, file: !602, line: 106, type: !614, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1144)
!1144 = !{!1141}
!1145 = !DILocation(line: 1267, column: 5, scope: !1142, inlinedAt: !1146)
!1146 = !DILocation(line: 2170, column: 18, scope: !1137, inlinedAt: !1140)
!1147 = !DILocation(line: 120, column: 18, scope: !1116, inlinedAt: !1120)
!1148 = !DILocation(line: 129, column: 9, scope: !1024, inlinedAt: !1027)
!1149 = !DILocation(line: 1234, column: 16, scope: !1020)
!1150 = !DILocation(line: 1234, column: 13, scope: !1020)
!1151 = !DILocation(line: 450, column: 41, scope: !1075, inlinedAt: !1081)
!1152 = !DILocalVariable(name: "ptr", arg: 1, scope: !1153, file: !505, line: 197, type: !508)
!1153 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17haede0da6d5fe3cdfE", scope: !53, file: !505, line: 197, type: !652, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !654, retainedNodes: !1154)
!1154 = !{!1152}
!1155 = !DILocation(line: 197, column: 39, scope: !1153, inlinedAt: !1156)
!1156 = !DILocation(line: 450, column: 18, scope: !1075, inlinedAt: !1081)
!1157 = !DILocalVariable(name: "ptr", arg: 1, scope: !1158, file: !505, line: 200, type: !508)
!1158 = !DILexicalBlockFile(scope: !1159, file: !505, discriminator: 0)
!1159 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h8e4c820001fcc96aE", scope: !661, file: !589, line: 2507, type: !663, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1160)
!1160 = !{!1157}
!1161 = !DILocation(line: 200, column: 13, scope: !1158, inlinedAt: !1162)
!1162 = !DILocation(line: 2519, column: 13, scope: !1163, inlinedAt: !1156)
!1163 = !DILexicalBlockFile(scope: !1153, file: !589, discriminator: 0)
!1164 = !DILocalVariable(name: "self", arg: 1, scope: !1165, file: !671, line: 34, type: !508)
!1165 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h7d1aa5f07a0450a3E", scope: !672, file: !671, line: 34, type: !674, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1166)
!1166 = !{!1164}
!1167 = !DILocation(line: 34, column: 26, scope: !1165, inlinedAt: !1168)
!1168 = !DILocation(line: 200, column: 138, scope: !1158, inlinedAt: !1162)
!1169 = !DILocation(line: 201, column: 13, scope: !1153, inlinedAt: !1156)
!1170 = !DILocation(line: 326, column: 9, scope: !1029, inlinedAt: !1032)
!1171 = !DILocalVariable(name: "ptr", arg: 1, scope: !1172, file: !514, line: 88, type: !508)
!1172 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h904359ff52d28daaE", scope: !47, file: !514, line: 88, type: !683, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !685, retainedNodes: !1173)
!1173 = !{!1171}
!1174 = !DILocation(line: 88, column: 39, scope: !1172, inlinedAt: !1175)
!1175 = !DILocation(line: 142, column: 18, scope: !1033, inlinedAt: !1039)
!1176 = !DILocalVariable(name: "ptr", arg: 1, scope: !1177, file: !505, line: 197, type: !508)
!1177 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17haede0da6d5fe3cdfE", scope: !53, file: !505, line: 197, type: !652, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !654, retainedNodes: !1178)
!1178 = !{!1176}
!1179 = !DILocation(line: 197, column: 39, scope: !1177, inlinedAt: !1180)
!1180 = !DILocation(line: 90, column: 36, scope: !1172, inlinedAt: !1175)
!1181 = !DILocalVariable(name: "ptr", arg: 1, scope: !1182, file: !505, line: 200, type: !508)
!1182 = !DILexicalBlockFile(scope: !1183, file: !505, discriminator: 0)
!1183 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h8e4c820001fcc96aE", scope: !661, file: !589, line: 2507, type: !663, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1184)
!1184 = !{!1181}
!1185 = !DILocation(line: 200, column: 13, scope: !1182, inlinedAt: !1186)
!1186 = !DILocation(line: 2519, column: 13, scope: !1187, inlinedAt: !1180)
!1187 = !DILexicalBlockFile(scope: !1177, file: !589, discriminator: 0)
!1188 = !DILocalVariable(name: "self", arg: 1, scope: !1189, file: !671, line: 34, type: !508)
!1189 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h7d1aa5f07a0450a3E", scope: !672, file: !671, line: 34, type: !674, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1190)
!1190 = !{!1188}
!1191 = !DILocation(line: 34, column: 26, scope: !1189, inlinedAt: !1192)
!1192 = !DILocation(line: 200, column: 138, scope: !1182, inlinedAt: !1186)
!1193 = !DILocation(line: 201, column: 13, scope: !1177, inlinedAt: !1180)
!1194 = !DILocation(line: 326, column: 9, scope: !1051, inlinedAt: !1054)
!1195 = !DILocalVariable(name: "ptr", arg: 1, scope: !1196, file: !505, line: 197, type: !508)
!1196 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17haede0da6d5fe3cdfE", scope: !53, file: !505, line: 197, type: !652, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !654, retainedNodes: !1197)
!1197 = !{!1195}
!1198 = !DILocation(line: 197, column: 39, scope: !1196, inlinedAt: !1199)
!1199 = !DILocation(line: 799, column: 18, scope: !1041, inlinedAt: !1044)
!1200 = !DILocalVariable(name: "ptr", arg: 1, scope: !1201, file: !505, line: 200, type: !508)
!1201 = !DILexicalBlockFile(scope: !1202, file: !505, discriminator: 0)
!1202 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h8e4c820001fcc96aE", scope: !661, file: !589, line: 2507, type: !663, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1203)
!1203 = !{!1200}
!1204 = !DILocation(line: 200, column: 13, scope: !1201, inlinedAt: !1205)
!1205 = !DILocation(line: 2519, column: 13, scope: !1206, inlinedAt: !1199)
!1206 = !DILexicalBlockFile(scope: !1196, file: !589, discriminator: 0)
!1207 = !DILocalVariable(name: "self", arg: 1, scope: !1208, file: !671, line: 34, type: !508)
!1208 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h7d1aa5f07a0450a3E", scope: !672, file: !671, line: 34, type: !674, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1209)
!1209 = !{!1207}
!1210 = !DILocation(line: 34, column: 26, scope: !1208, inlinedAt: !1211)
!1211 = !DILocation(line: 200, column: 138, scope: !1201, inlinedAt: !1205)
!1212 = !DILocation(line: 201, column: 13, scope: !1196, inlinedAt: !1199)
!1213 = !DILocation(line: 1235, column: 17, scope: !1020)
!1214 = !DILocation(line: 1238, column: 6, scope: !1000)
!1215 = distinct !DISubprogram(name: "drop<u8, alloc::alloc::Global>", linkageName: "_ZN77_$LT$alloc..raw_vec..RawVec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h619c8024965cf6dfE", scope: !1216, file: !461, line: 493, type: !1217, scopeLine: 493, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, retainedNodes: !1220)
!1216 = !DINamespace(name: "{impl#3}", scope: !44)
!1217 = !DISubroutineType(types: !1218)
!1218 = !{null, !1219}
!1219 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::raw_vec::RawVec<u8, alloc::alloc::Global>", baseType: !43, size: 64, align: 64, dwarfAddressSpace: 0)
!1220 = !{!1221, !1222, !1224}
!1221 = !DILocalVariable(name: "self", arg: 1, scope: !1215, file: !461, line: 493, type: !1219)
!1222 = !DILocalVariable(name: "ptr", scope: !1223, file: !461, line: 494, type: !53, align: 8)
!1223 = distinct !DILexicalBlock(scope: !1215, file: !461, line: 494, column: 60)
!1224 = !DILocalVariable(name: "layout", scope: !1223, file: !461, line: 494, type: !477, align: 8)
!1225 = !DILocation(line: 493, column: 13, scope: !1215)
!1226 = !DILocation(line: 494, column: 38, scope: !1223)
!1227 = !DILocation(line: 494, column: 16, scope: !1223)
!1228 = !{i64 0, i64 -9223372036854775807}
!1229 = !DILocation(line: 494, column: 22, scope: !1223)
!1230 = !DILocation(line: 494, column: 27, scope: !1223)
!1231 = !DILocation(line: 495, column: 22, scope: !1223)
!1232 = !DILocation(line: 494, column: 9, scope: !1215)
!1233 = !DILocation(line: 497, column: 6, scope: !1215)
!1234 = distinct !DISubprogram(name: "main", linkageName: "_ZN35b18_getenv_pointer_return_not_alloc4main17h94a0a0a440d1b7f6E", scope: !1236, file: !1235, line: 9, type: !21, scopeLine: 9, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !77, templateParams: !23, retainedNodes: !1237)
!1235 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "685efd2f9f5337d3ff418d319894c90c")
!1236 = !DINamespace(name: "b18_getenv_pointer_return_not_alloc", scope: null)
!1237 = !{!1238}
!1238 = !DILocalVariable(name: "name", scope: !1239, file: !1235, line: 10, type: !329, align: 8)
!1239 = distinct !DILexicalBlock(scope: !1234, file: !1235, line: 10, column: 5)
!1240 = !DILocation(line: 10, column: 9, scope: !1239)
!1241 = !DILocation(line: 10, column: 16, scope: !1234)
!1242 = !DILocation(line: 12, column: 26, scope: !1239)
!1243 = !DILocation(line: 14, column: 1, scope: !1234)
!1244 = !DILocation(line: 12, column: 19, scope: !1239)
!1245 = !DILocation(line: 12, column: 9, scope: !1239)
!1246 = !DILocation(line: 14, column: 2, scope: !1234)
!1247 = !DILocation(line: 9, column: 1, scope: !1234)
